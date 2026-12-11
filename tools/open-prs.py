#!/usr/bin/env python3
"""List the open pull requests of Tau Ceti that touch what this repository uses.

Usage, from the root of the checkout: python3 tools/open-prs.py

It finds the Tau Ceti modules that GLCinLean imports, directly or through other Tau Ceti modules,
from the `import` lines of the source at the pin. It reads the open pull requests of the upstream
repository (the url of Tau Ceti in lake-manifest.json) and the files that each changes, with
`gh api` GET requests only; it never writes to GitHub. It prints each pull request that changes an
imported file, or that adds a declaration whose last name component is that of a declaration of
GLCinLean: the number, the title, and those names and files. The pull requests that add such a name
come first, then those that change more files that GLCinLean imports directly, then those that
change more imported files. The files of each pull request are kept in .lake/open-prs-cache.json by
its head commit, so a second run fetches only the pull requests that changed. The first run makes
one request per open pull request (about 1600). A request that fails is reported and skipped, the
cache keeps what was fetched, and the tool exits with code 1 so that a second run fetches the rest.
"""

import json, re, subprocess, sys
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
CACHE = ROOT / ".lake" / "open-prs-cache.json"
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


def imported_files(tauceti: Path) -> tuple[set[str], set[str]]:
    """The files TauCeti/….lean of the Tau Ceti modules that GLCinLean imports transitively, and
    of those that the files of GLCinLean import directly."""
    def imports(p: Path) -> set[str]:
        return {f for m in IMPORT.findall(p.read_text(encoding="utf-8")) if m.startswith("TauCeti.")
                if (tauceti / (f := m.replace(".", "/") + ".lean")).exists()}
    direct = set().union(*map(imports, [*ROOT.glob("GLCinLean/**/*.lean"), ROOT / "GLCinLean.lean"]))
    seen, todo = set(direct), list(direct)
    while todo:
        new = imports(tauceti / todo.pop()) - seen
        seen |= new
        todo += new
    return seen, direct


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
    files, direct = imported_files(ROOT / ".lake" / "packages" / "TauCeti")
    ours = our_names()
    prs = gh(f"repos/{repo}/pulls?state=open&per_page=100")
    if prs is None:
        sys.exit("open-prs: cannot list the open pull requests")
    cache = json.loads(CACHE.read_text()) if CACHE.exists() else {}
    todo = [p for p in prs if cache.get(str(p["number"]), {}).get("sha") != p["head"]["sha"]]
    print(f"{repo}: {len(prs)} open pull requests, {len(todo)} to fetch; GLCinLean imports "
          f"{len(files)} Tau Ceti files, {len(direct)} directly", file=sys.stderr)

    def fetch(p):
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
        n_direct = sum(f in direct for _, f in touched)
        if touched or named:
            found.append(((-len(named), -n_direct, -len(touched), p["number"]), p, touched, named))
    for _, p, touched, named in sorted(found, key=lambda x: x[0]):
        print(f"#{p['number']}  {p['title']}")
        for n in named:
            print(f"    adds {n}, named like a declaration of GLCinLean")
        for s, f in sorted(touched, key=lambda t: t[1] not in direct):
            print(f"    {s:<9} {f}{'  (imported directly)' if f in direct else ''}")
    print(f"{len(found)} of {len(prs)} open pull requests touch what GLCinLean uses.")
    if failed:
        sys.exit(f"open-prs: the files of {len(failed)} pull requests could not be read: "
                 f"{', '.join(sorted(failed, key=int))}; run again to fetch them")


if __name__ == "__main__":
    main()
