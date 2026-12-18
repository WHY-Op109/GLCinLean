#!/usr/bin/env python3
"""List the open pull requests of Tau Ceti that touch what this repository uses.

Usage, from the root of the checkout: python3 tools/open-prs.py

It finds the Tau Ceti modules that GLCinLean imports directly, from its `import` lines. It reads the open pull requests of the upstream
repository (the url of Tau Ceti in lake-manifest.json) and the files that each changes, with
`gh api` GET requests only, and those of Tau Ceti's Forgejo (FORGEJO, shown as `forgejo!N`), with
public GET requests; it never writes to either. It prints each pull request that changes an
imported file, or that adds a declaration whose last name component is that of a declaration of
GLCinLean: the number, the title, and those names and files. The pull requests that add such a name
come first, then those that change more imported files. The files of each pull request are kept in .lake/open-prs-cache.json by
its head commit, so a second run fetches only the pull requests that changed. The first run makes
one request per open pull request (about 1600). A request that fails is reported and skipped, the
cache keeps what was fetched, and the tool exits with code 1 so that a second run fetches the rest.
"""

import json, re, subprocess, sys, time, urllib.request
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
CACHE = ROOT / ".lake" / "open-prs-cache.json"
FORGEJO = "https://git.taucetiproject.org"
IMPORT = re.compile(r"^(?:public\s+)?(?:meta\s+)?import\s+(?:all\s+)?(\S+)", re.M)
DECL = re.compile(r"^(?:@\[.*\]\s*)?(?:(?:private|protected|public|noncomputable|nonrec)\s+)*"
                  r"(?:theorem|lemma|def|abbrev|instance|structure|class|inductive)\s+([^\s:({\[]+)", re.M)


def gh(path: str) -> list | None:
    """The items of a GET request to the GitHub API, over all pages; None if the request fails."""
    r = subprocess.run(["gh", "api", "-X", "GET", "--paginate", path, "--jq", ".[] | @json"],
                       capture_output=True, text=True)
    if r.returncode:
        print(f"open-prs: gh api {path} failed: {r.stderr.strip()}", file=sys.stderr)
        return None
    return [json.loads(l) for l in r.stdout.splitlines() if l]


def get(url: str) -> bytes | None:
    """The body of a public GET request, after up to three tries; None if all fail."""
    for attempt in range(3):
        try:
            with urllib.request.urlopen(url, timeout=60) as response:
                return response.read()
        except Exception as e:
            error = e
            time.sleep(5 * (attempt + 1))
    print(f"open-prs: {url} failed: {error}", file=sys.stderr)
    return None


def forgejo_prs(repo: str) -> list | None:
    """The open pull requests of `repo` on Forgejo, as {number, title, head: {sha}}; None if a page fails."""
    out, page = [], 1
    while True:
        body = get(f"{FORGEJO}/api/v1/repos/{repo}/pulls?state=open&limit=50&page={page}")
        if body is None:
            return None
        items = json.loads(body)
        if not items:
            return out
        out += [{"number": f"forgejo!{p['number']}", "title": p["title"], "head": {"sha": p["head"]["sha"]},
                 "diff": p["diff_url"], "files": f"{FORGEJO}/api/v1/repos/{repo}/pulls/{p['number']}/files"}
                for p in items]
        page += 1


def diff_files(diff: str) -> list[dict]:
    """The changed files of a unified diff, as GitHub's API gives them: filename, status,
    previous_filename and the added lines as `patch`."""
    files = []
    for block in re.split(r"(?m)^diff --git ", diff)[1:]:
        m = re.match(r"a/(\S+) b/(\S+)", block)
        if not m:
            continue
        status = ("added" if "\nnew file mode" in block else "removed" if "\ndeleted file mode" in block
                  else "renamed" if m.group(1) != m.group(2) else "modified")
        files.append({"filename": m.group(2), "status": status,
                      "previous_filename": m.group(1) if status == "renamed" else None,
                      "patch": "\n".join(l for l in block.splitlines() if l.startswith("+") and not l.startswith("+++"))})
    return files


def imported_files() -> set[str]:
    """The files TauCeti/….lean of the Tau Ceti modules that the files of GLCinLean import."""
    return {m.replace(".", "/") + ".lean" for p in [*ROOT.glob("GLCinLean/**/*.lean"), ROOT / "GLCinLean.lean"]
            for m in IMPORT.findall(p.read_text(encoding="utf-8")) if m.startswith("TauCeti.")}


def our_names() -> set[str]:
    """The last name components of the declarations of GLCinLean that are specific enough to
    compare: those with `_` or of at least twenty characters."""
    names = set()
    for p in ROOT.glob("GLCinLean/**/*.lean"):
        for n in DECL.findall(p.read_text(encoding="utf-8")):
            last = n.rsplit(".", 1)[-1]
            if "_" in last.strip("_") or len(last) >= 20:
                names.add(last)
    return names


def main() -> None:
    manifest = json.loads((ROOT / "lake-manifest.json").read_text())
    url = next(p["url"] for p in manifest["packages"] if p["name"] == "TauCeti")
    repo = re.sub(r"(\.git)?/?$", "", url.split("github.com/", 1)[1])
    files = imported_files()
    ours = our_names()
    prs = gh(f"repos/{repo}/pulls?state=open&per_page=100")
    if prs is None:
        sys.exit("open-prs: cannot list the open pull requests")
    on_forgejo = forgejo_prs(repo)
    if on_forgejo is None:
        sys.exit("open-prs: cannot list the open pull requests on Forgejo")
    prs += on_forgejo
    cache = json.loads(CACHE.read_text()) if CACHE.exists() else {}
    todo = [p for p in prs if cache.get(str(p["number"]), {}).get("sha") != p["head"]["sha"]]
    print(f"{repo}: {len(prs)} open pull requests, {len(todo)} to fetch; GLCinLean imports "
          f"{len(files)} Tau Ceti files", file=sys.stderr)

    def fetch(p):
        if "diff" in p:
            # Forgejo's `.diff` also shows changes that main made since the pull request's base, so
            # the changed files come from its files API, and the diff gives only their added lines.
            names, page = {}, 1
            while True:
                listing = get(f"{p['files']}?limit=50&page={page}")
                if listing is None:
                    return str(p["number"]), None
                rows = json.loads(listing)
                if not rows:
                    break
                names.update({f["filename"]: f for f in rows})
                page += 1
            body = get(p["diff"])
            if body is None:
                return str(p["number"]), None
            patches = {f["filename"]: f["patch"] for f in diff_files(body.decode("utf-8", "replace"))}
            status = {"changed": "modified", "deleted": "removed"}
            changed = [{"filename": n, "status": status.get(f.get("status"), f.get("status")),
                        "previous_filename": f.get("previous_filename"), "patch": patches.get(n, "")}
                       for n, f in names.items()]
        else:
            changed = gh(f"repos/{repo}/pulls/{p['number']}/files?per_page=100")
        if changed is None:
            return str(p["number"]), None
        added = {m for f in changed for m in DECL.findall(
            "\n".join(l[1:] for l in (f.get("patch") or "").splitlines() if l.startswith("+")))}
        return str(p["number"]), {"sha": p["head"]["sha"], "added": sorted(added),
                                  "files": [[f["status"], f["filename"], f.get("previous_filename")]
                                            for f in changed]}

    failed = set()
    try:
        with ThreadPoolExecutor(8) as pool:
            for k, v in pool.map(fetch, todo):
                if v is None:
                    failed.add(k)
                else:
                    cache[k] = v
    finally:  # keep what was fetched, also when the run stops part way
        open_now = {str(p["number"]) for p in prs}
        CACHE.write_text(json.dumps({k: v for k, v in cache.items() if k in open_now}))
    found = []
    for p in prs:
        if str(p["number"]) in failed:
            continue
        c = cache[str(p["number"])]
        touched = [(s, f) for s, f, old in c["files"] if f in files or old in files]
        named = [n for n in c["added"] if n.rsplit(".", 1)[-1] in ours]
        if touched or named:
            found.append(((-len(named), -len(touched), str(p["number"])), p, touched, named))
    for _, p, touched, named in sorted(found, key=lambda x: x[0]):
        print(f"{'' if str(p['number']).startswith('forgejo') else '#'}{p['number']}  {p['title']}")
        for n in named:
            print(f"    adds {n}, named like a declaration of GLCinLean")
        for s, f in touched:
            print(f"    {s:<9} {f}")
    print(f"{len(found)} of {len(prs)} open pull requests touch what GLCinLean uses.")
    if failed:
        sys.exit(f"open-prs: the files of {len(failed)} pull requests could not be read: "
                 f"{', '.join(sorted(failed, key=str))}; run again to fetch them")


if __name__ == "__main__":
    main()
