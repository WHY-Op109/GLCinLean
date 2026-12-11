#!/usr/bin/env python3
"""Search the declarations of the pinned Mathlib and Tau Ceti, and scan a new revision of them.

Usage, from the root of a built checkout:
  python3 tools/search-decls.py build              make the index (a few minutes)
  python3 tools/search-decls.py name <words>       declarations whose names contain the words
  python3 tools/search-decls.py sig <text>         declarations whose signatures contain the
                                                   symbols and identifiers of the text
  python3 tools/search-decls.py dir <folder or module prefix>
                                                   the modules of a folder and their declarations
  python3 tools/search-decls.py scan <mathlib|TauCeti> <revision>
                                                   the declarations that are new at the revision,
                                                   and those that look like ours
Option: --index DIR reads or writes the index in DIR instead of .lake/search-index/.

The index holds every declaration of Mathlib and Tau Ceti at the pins of lake-manifest.json: its
name, kind, module, file and line (under .lake/packages/<package>/), and its signature, the text of
the header up to `:=` or `where`, on one line. It reads the declarations as written from the source
text, with the declarations of `mutual` blocks and each `alias`, which gets the signature of its
target; a declaration from the source text is searched with the binders of the `variable` commands
in scope that its signature uses, as Lean adds them. It adds the names that Lean generates
(structure fields, constructors, `to_additive` and `simps` lemmas, anonymous instances) with their
types from `tools/dump-env.lean`, for the Mathlib and Tau Ceti modules that GLCinLean imports;
`build` runs that file with these modules as its imports, so GLCinLean itself need not be built. The
index stores the two revisions and the version of its layout; a query refuses an index whose
revisions differ from lake-manifest.json, an index of an older layout, or a missing index, and
prints the command that rebuilds it.

`name` splits names into words at `.`, `_` and capital letters. Its score is the number of query
words found in the name plus the number of whole parts of the name (the text between `.` and `_`)
that one or more consecutive parts of the query make up, over the number of query words plus the
number of query parts: the query `action left equiv of iso` makes up the part
`actionLeftEquivOfIso`. `sig` weighs each symbol or identifier by how rare it is; its score is the
weighted geometric mean, with weights 2/3 and 1/3, of the part of the query's weight that the
declaration matches and the part of the declaration's weight that the query matches, so that a long
type from Lean does not win by its length alone. Both scores lie between 0 and 1. Both print at most
the ten best, one per line: the score with two decimals, name, kind, module, file:line, signature.
They stop at a score below 0.45; when the best score is below 0.45, they print `no strong match` and
the three best. A lemma that Lean generates from another declaration (a name that ends in words
such as `_assoc`, `_apply`, `_hom_app` added to the name of a declaration of the index, from
`reassoc`, `elementwise` or `simps`) is folded into that declaration, at the place of the better of
the two; the line ends with `also: …_assoc`.

In the index and in the query, an isomorphism is read as its morphism. In signatures, `≪≫` and
`trans` count as `≫`, `⊗ᵢ` as `⊗ₘ`, `mapIso` as `map`, `μIso` and `δ` as `μ`, `εIso` and `η` as
`ε`, and `symm`, `hom`, `inv` and `iso` are left out, as are variables: a single letter of any
alphabet, with digits or primes (`X`, `f₁`, `g'`, `τ`, `φ`), except the notations `ε`, `μ`, `η`,
`δ`, `π`, `ℕ`, `ℤ`, `ℚ`, `ℝ` and `ℂ` (`λ_`, `ρ_`, `β_` are not single letters and stay). In names,
`δ` counts as `μ`, `η` as `ε` and `trans` as `comp`, and `symm`, `hom` and `inv` are left out.
Nothing else is unfolded: a statement that uses a definition such as `mapTensorIsoUnit` matches its
unfolded form only through the other words.

`scan` reads the package's source at the revision with `git diff` against the pin, without moving
the checkout. A revision that is not a commit hash is first fetched from `origin` as a branch, so
`main` and `origin/main` both mean the upstream `main`; a commit missing locally is fetched. The
revision must contain the pin. The scan writes the new declarations to a file in the index folder
(and prints them when there are at most 100), prints their count by folder, and for each declaration
of GLCinLean/ prints the new upstream declarations that share at least two name words and whose
similarity reaches 0.75, at most five, most similar first. The similarity is the larger of the
similarity of the name words and that of the signature tokens, each the weight of the shared ones
over the weight of all, a rare word weighing more. The scan reads only source text: a declaration
that Lean generates (a structure field, a constructor, a `simps` or `to_additive` lemma) is not
seen, nor is one whose name does not share two words with ours.
"""

import json, math, os, re, sqlite3, subprocess, sys
from array import array
from collections import Counter, defaultdict
from multiprocessing import Pool
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
PKGS = {"mathlib": "Mathlib", "TauCeti": "TauCeti"}  # package name -> source folder
INDEX = ROOT / ".lake" / "search-index"
THRESHOLD = 0.75  # the similarity, from 0 to 1, from which the scan prints a pair
FLOOR = 0.45  # the score, from 0 to 1, below which `name` and `sig` print no result
FORMAT = 2  # the version of the layout of the index
SIG_MIX = 1 / 3  # in `sig`, the weight in the score of the part of the declaration that the query matches

# ---- reading Lean source text ----

SPACE = re.compile(r"\s*")
SPECIAL = re.compile(r'--|/-|"|\'')
BLOCK = re.compile(r"/-|-/")
STRING = re.compile(r'"(?:[^"\\]|\\.)*"', re.S)
CHAR = re.compile(r"'(?:\\.[^']*|[^\\'\n])'")
ATTR_OR_MOD = re.compile(r"\s*(?:(?:private|protected|public|meta|noncomputable|nonrec|partial|unsafe|"
                         r"scoped|local)\b)")
KEYWORD = re.compile(r"\s*(theorem|lemma|def|abbrev|instance|structure|class\s+inductive|class\s+abbrev|"
                     r"class|inductive|coinductive|opaque|axiom|irreducible_def|alias)\s")
PREFIX_IN = re.compile(r"(?:open|set_option|variable|include|omit)\b[^\n]*?\bin\s+")
NAME = re.compile(r"(?:«[^»]*»|[^\s(){}\[\]⦃⦄:,⟨⟩«])+")
ALIAS = re.compile(r"\s*(⟨[^⟩]*⟩|[^\s:⟨]+)\s*:=\s*(\S+)")
HEAD_END = re.compile(r":=|\bwhere\b|\n\s*\||[()\[\]{}⟨⟩⦃⦄]")
OPEN, CLOSE = "([{⟨⦃", ")]}⟩⦄"
MARK = "\x00"  # the signature of an alias until its target is found: MARK namespace MARK target


def strip(text: str) -> str:
    """Remove comments and doc comments, keeping the newlines, so that line numbers stay."""
    out, i, n = [], 0, len(text)
    while (m := SPECIAL.search(text, i)):
        j, t = m.start(), m.group()
        if t == "--":
            k = text.find("\n", j)
            k = n if k < 0 else k
        elif t == "/-":
            depth, k = 1, j + 2
            while depth and (m2 := BLOCK.search(text, k)):
                k, depth = m2.end(), depth + (1 if m2.group() == "/-" else -1)
            k = n if depth else k
        else:
            lit = STRING.match(text, j) if t == '"' else (
                None if j and (text[j - 1].isalnum() or text[j - 1] in "_'!?") else CHAR.match(text, j))
            k = lit.end() if lit else j + 1
            out.append(text[i:k]); i = k
            continue
        out.append(text[i:j]); out.append("\n" * text.count("\n", j, k)); i = k
    out.append(text[i:])
    return "".join(out)


def skip_bracket(s: str, i: int) -> int:
    """The position after the bracket group that opens at `s[i]`."""
    depth = 0
    for k in range(i, len(s)):
        depth += (s[k] in OPEN) - (s[k] in CLOSE)
        if depth == 0:
            return k + 1
    return len(s)


def head(s: str):
    """Split a command into its attributes and modifiers, and the rest."""
    i, attrs = 0, ""
    while True:
        i = SPACE.match(s, i).end()
        if s.startswith("@[", i):
            j = skip_bracket(s, i + 1); attrs += s[i:j]; i = j
        elif (m := ATTR_OR_MOD.match(s, i)):
            attrs += m.group(); i = m.end()
        else:
            return attrs, s[i:]


def commands(lines: list[str]):
    """The commands, as (index of the first line, text): a command starts at column 0, and the
    declarations of a `mutual` block start at the indentation of its first line."""
    starts = [k for k, l in enumerate(lines) if l and not l[0].isspace()] + [len(lines)]
    indent = lambda k: SPACE.match(lines[k]).end()
    for a, b in zip(starts, starts[1:]):
        cut = [a, b]
        if re.match(r"mutual\b", lines[a]):
            inner = [k for k in range(a + 1, b) if lines[k].strip()]
            cut[1:1] = [k for k in inner if indent(k) == indent(inner[0])]
        for c, d in zip(cut, cut[1:]):
            yield c, "\n".join(lines[c:d])


def binders(s: str) -> list[str]:
    """The bracket groups at the start of `s`, such as the binders of a `variable` command."""
    out, i = [], SPACE.match(s).end()
    while i < len(s) and s[i] in OPEN:
        j = skip_bracket(s, i); out.append(" ".join(s[i:j].split())); i = SPACE.match(s, j).end()
    return out


def context(groups: list[str], sig: str) -> str:
    """The `variable` binders that a declaration with signature `sig` uses, as Lean includes them: a
    binder whose variable it names, then those that the types of these binders name, and an instance
    binder that names one of these variables."""
    def names(g):  # the variables that a binder group binds; none for an instance binder
        return set() if g.startswith("[") else set(IDENT.findall(g.split(":")[0]))
    bound = set().union(*map(names, groups)) if groups else set()
    used, todo, out = set(IDENT.findall(sig)), list(groups), []
    while True:
        new = [g for g in todo if (names(g) or set(IDENT.findall(g)) & bound) & used]
        if not new:
            return " ".join(out)
        for g in new:
            todo.remove(g); out.append(g); used |= set(IDENT.findall(g))


def parse(text: str):
    """The declarations of a Lean file, as (name, kind, line, signature, deprecated, context): the
    context is the text of the `variable` binders in scope that the signature uses."""
    ns: list[list[str]] = []
    scopes: list[list[str]] = [[]]  # the binders of the `variable` commands of each open scope
    out, pending = [], ""
    for a, block in commands(strip(text).split("\n")):
        attrs, rest = head(pending + block)
        if not rest.strip():
            pending += block + "\n"  # attributes alone on their lines belong to the next command
            continue
        pending = ""
        if (m := re.match(r"namespace\s+(\S+)", rest)):
            ns.append(m.group(1).split(".")); scopes.append([])
        elif re.match(r"(section|mutual)\b", rest):
            ns.append([]); scopes.append([])
        elif re.match(r"end\b", rest):
            if ns:
                ns.pop(); scopes.pop()
        elif re.match(r"variable\b", rest) and not PREFIX_IN.match(rest):
            scopes[-1] += binders(rest[len("variable"):])
        else:
            local = []
            while (m := PREFIX_IN.match(rest)):
                if m.group().startswith("variable"):
                    local += binders(m.group()[len("variable"):])
                attrs2, rest = head(rest[m.end():]); attrs += attrs2
            if (m := KEYWORD.match(rest)) and not re.search(r"\bprivate\b", attrs):
                groups = [g for sc in scopes for g in sc] + local
                out += [(n, k, a + 1, sig, "deprecated" in attrs, context(groups, sig))
                        for n, k, sig in declaration(rest, m, [p for part in ns for p in part])]
    return out


def qualify(name: str, ns: list[str]) -> str:
    name = name.replace("«", "").replace("»", "")
    return name[len("_root_."):] if name.startswith("_root_.") else ".".join(ns + [name])


def declaration(s: str, m, ns: list[str]) -> list:
    """The declarations, as (name, kind, signature), of the command `s` whose keyword `m` matched."""
    kw = m.group(1).split()[-1]
    if kw == "alias":  # `alias a := t` or `alias ⟨mp, mpr⟩ := t`: theorems with the statement of t
        a = ALIAS.match(s, m.end())
        names = a.group(1).strip("⟨⟩").split(",") if a else []
        return [(qualify(n.strip(), ns), "theorem", MARK + ".".join(ns) + MARK + a.group(2))
                for n in names if n.strip() not in ("", "_")]
    kind = {"lemma": "theorem", "irreducible_def": "def", "coinductive": "inductive"}.get(kw, kw)
    kind = "class" if m.group(1).startswith("class") else kind
    i = SPACE.match(s, m.end()).end()
    if kw == "instance" and s.startswith("(priority", i):
        i = SPACE.match(s, skip_bracket(s, i)).end()
    nm = NAME.match(s, i)
    if not nm or nm.group().startswith(":"):
        return []  # an anonymous instance: Lean generates its name
    name, i = nm.group(), nm.end()
    if name.endswith(".") and s.startswith("{", i):
        name, i = name[:-1], skip_bracket(s, i)
    depth, end = 0, len(s)
    for h in HEAD_END.finditer(s, i):
        t = h.group()
        if t in OPEN or t in CLOSE:
            depth += 1 if t in OPEN else -1
        elif depth == 0:
            end = h.start()
            break
    return [(qualify(name, ns), kind, " ".join(s[i:end].split())[:1000])]


def alias_sig(sig: str, sig_of) -> str:
    """The signature of an alias: that of its target, looked up from the alias's namespace outward."""
    if not sig.startswith(MARK):
        return sig
    _, ns, target = sig.split(MARK)
    parts = ns.split(".") if ns else []
    names = [target[len("_root_."):]] if target.startswith("_root_.") else \
        [".".join(parts[:k] + [target]) for k in range(len(parts), -1, -1)]
    return next((s for n in names if (s := sig_of(n)) and not s.startswith(MARK)), ":= " + target)


def parse_file(args):
    path, base = args
    rel = path.relative_to(base).as_posix()
    try:
        text = path.read_text(encoding="utf-8")
    except (OSError, UnicodeDecodeError):
        return []
    return [(n, k, rel[:-len(".lean")].replace("/", "."), rel, l, sig, dep, ctx)
            for n, k, l, sig, dep, ctx in parse(text)]


# ---- words of names and signatures ----

WORD = re.compile(r"[A-Z]+(?![a-z])|[A-Z]?[a-z]+|\d+|[^\x00-\x7f]+")
IDENT = re.compile(r"(?:[^\W\d]|𝟙)[\w'!?]*")
SYMBOL = re.compile(r"[^\w\s()\[\]{}⟨⟩⦃⦄,.:;\"'`@]+[ₐ-ₜᵢ-ᵪ¹]*")
SIG_TOKEN = re.compile(IDENT.pattern + "|" + SYMBOL.pattern)
# An isomorphism counts as its morphism (see the docstring); in names, `trans` counts as `comp`.
SAME = {"≪≫": "≫", "trans": "≫", "⊗ᵢ": "⊗ₘ", "mapiso": "map", "μiso": "μ", "δ": "μ",
        "εiso": "ε", "η": "ε"}
SAME_WORD = {"δ": "μ", "η": "ε", "trans": "comp"}
WRAPPERS = {"symm", "hom", "inv"}
DROP = {"_", "type", "sort", "prop", "fun", "by", "let", "have", "u", "v", "w", "iso"} | WRAPPERS
# a variable: one letter of any alphabet, with digits or primes, or an instance binder of a type from Lean
VARIABLE = re.compile(r"[^\W\d_][\d'₀-₉]*|inst(_\d+)?|self")
OPERATORS = set("εμπℕℤℚℝℂ")  # letters that are notation, not variables (`δ` counts as `μ`, `η` as `ε`)
# the words of the suffix by which Lean names a lemma that it generates from another declaration
# (`reassoc`, `elementwise`, `simps`), such as `_assoc`, `_apply`, `_hom_app`
VARIANT = {"assoc", "apply", "symm", "coe", "hom", "inv", "app", "obj", "map"}


def name_words(name: str) -> list[str]:
    words = (SAME_WORD.get(w.lower(), w.lower()) for part in re.split(r"[._]", name) for w in WORD.findall(part))
    return [w for w in words if w not in WRAPPERS]


def part_words(part: str) -> tuple:
    """The words of a part of a name or of a query, in order, with `symm`, `hom` and `inv` kept."""
    return tuple(SAME_WORD.get(w.lower(), w.lower()) for w in WORD.findall(part))


def whole_parts(name: str, query: list[tuple]) -> int:
    """The number of distinct parts of the name that one or more consecutive parts of the query make
    up; a part is the text between spaces, `.` and `_`. The part `refl` of a name matches the query
    part `refl`, and `actionLeftEquivOfIso` the query parts `action left equiv of iso` as well as
    `actionLeft equivOfIso`."""
    def made_up(pw):
        for j in range(len(query)):
            run, k = (), j
            while k < len(query) and len(run) < len(pw):
                run += query[k]; k += 1
            if run == pw:
                return True
        return False
    return sum(map(made_up, {part_words(p) for p in re.split(r"[._]", name)} - {()}))


def sig_tokens(sig: str) -> set[str]:
    toks = {SAME.get(t, t) for t in map(str.lower, SIG_TOKEN.findall(sig))}
    # leave out a variable such as `X`, `f₁`, `g'` or `τ`, and an instance binder of a type from Lean
    return {t for t in toks if t not in DROP and (t in OPERATORS or not VARIABLE.fullmatch(t))}


# ---- the index ----

def manifest_revs() -> dict:
    pkgs = json.loads((ROOT / "lake-manifest.json").read_text())["packages"]
    return {p["name"]: p["rev"] for p in pkgs if p["name"] in PKGS}


def git(pkg: str, *args, check=True):
    """The output of a git command in the package; on failure, exit, or None if not `check`."""
    r = subprocess.run(["git", "-C", str(ROOT / ".lake" / "packages" / pkg), *args], capture_output=True, text=True)
    if r.returncode and check:
        sys.exit(f"search-decls: git {' '.join(args)} failed: {r.stderr.strip()}")
    return None if r.returncode else r.stdout


def upstream_imports() -> list[str]:
    """The Mathlib and Tau Ceti modules that the files of GLCinLean import directly."""
    mods = set()
    for p in [ROOT / "GLCinLean.lean", *(ROOT / "GLCinLean").rglob("*.lean")]:
        mods.update(re.findall(r"^(?:public\s+)?(?:meta\s+)?import\s+(?:all\s+)?((?:Mathlib|TauCeti)\b\S*)",
                               p.read_text(encoding="utf-8"), re.M))
    return sorted(mods)


def build(index: Path) -> None:
    revs = manifest_revs()
    for pkg, rev in revs.items():
        if git(pkg, "rev-parse", "HEAD").strip() != rev:
            sys.exit(f"search-decls: .lake/packages/{pkg} is not at the pin {rev}; run `lake build` first")
    index.mkdir(parents=True, exist_ok=True)
    (index / "meta.json").unlink(missing_ok=True)  # until the new index is complete, queries refuse
    jobs = [(p, ROOT / ".lake" / "packages" / pkg) for pkg, src in PKGS.items()
            for p in sorted((ROOT / ".lake" / "packages" / pkg / src).rglob("*.lean"))]
    with Pool() as pool:
        rows = [r for rs in pool.imap(parse_file, jobs, chunksize=64) for r in rs]
    print(f"read {len(jobs)} files: {len(rows)} declarations in the source text", flush=True)
    skip = index / "source-names.txt"
    skip.write_text("\n".join(r[0] for r in rows) + "\n")
    seen = {r[0] for r in rows}
    rows = [r[:6] + (1, r[7]) for r in rows if not r[6]]
    dump = index / "dump-env.lean"
    dump.write_text("".join(f"import {m}\n" for m in upstream_imports()) +
                    re.sub(r"^import GLCinLean\n", "", (ROOT / "tools" / "dump-env.lean").read_text()))
    env = dict(os.environ, SEARCH_DECLS_SKIP=str(skip))
    env.setdefault("LAKE_CONFIG", str(ROOT / ".lake-config" / "lake-config.toml"))
    env.setdefault("LAKE_CACHE_DIR", str(ROOT / ".lake" / "cache"))
    out = subprocess.run(["lake", "env", "lean", str(dump)], cwd=ROOT, env=env, capture_output=True, text=True)
    if out.returncode:
        sys.exit(f"search-decls: tools/dump-env.lean failed:\n{out.stderr[-2000:]}{out.stdout[-2000:]}")
    generated = 0
    for f in (l.split("\t") for l in out.stdout.splitlines()):
        if len(f) == 5 and f[0] not in seen:
            seen.add(f[0]); generated += 1
            rows.append((f[0], f[1], f[2], f[2].replace(".", "/") + ".lean", int(f[3]), ": " + f[4], 0, ""))
    print(f"Lean generated {generated} more declarations", flush=True)
    sigs = {r[0]: r[5] for r in rows}
    rows = [r[:5] + (alias_sig(r[5], sigs.get),) + r[6:] for r in rows]
    tmp = index / "decls.sqlite.tmp"
    tmp.unlink(missing_ok=True)
    db = sqlite3.connect(tmp)
    db.execute("CREATE TABLE decls (id INTEGER PRIMARY KEY, name, kind, module, file, line, sig, src, ctx, wsum)")
    db.execute("CREATE TABLE post (kind, tok, ids BLOB, PRIMARY KEY (kind, tok))")
    wsum = []
    for kind, words in (("n", lambda r: set(name_words(r[0]))), ("s", lambda r: sig_tokens(r[7] + " " + r[5]))):
        post, toks = defaultdict(lambda: array("I")), [words(r) for r in rows]
        for i, ts in enumerate(toks):
            for t in ts:
                post[t].append(i)
        db.executemany("INSERT INTO post VALUES (?,?,?)", ((kind, t, a.tobytes()) for t, a in post.items()))
        wsum = [sum(idf(len(rows), len(post[t])) for t in ts) for ts in toks]  # kept for "s"
    db.executemany("INSERT INTO decls VALUES (?,?,?,?,?,?,?,?,?,?)", ((i, *r, w) for i, (r, w) in
                                                                       enumerate(zip(rows, wsum))))
    db.execute("CREATE INDEX decls_module ON decls (module)")
    db.execute("CREATE INDEX decls_name ON decls (name)")
    db.commit(); db.close()
    os.replace(tmp, index / "decls.sqlite")
    (index / "meta.json").write_text(json.dumps({**revs, "format": FORMAT, "declarations": len(rows)}, indent=1)
                                     + "\n")
    print(f"index: {len(rows)} declarations in {index / 'decls.sqlite'}")


def open_index(index: Path) -> sqlite3.Connection:
    """The index, after checking that it is complete and that its revisions are the pins."""
    meta_path, db_path = index / "meta.json", index / "decls.sqlite"
    if not meta_path.exists():
        sys.exit("search-decls: no index; build it: python3 tools/search-decls.py build")
    meta, revs = json.loads(meta_path.read_text()), manifest_revs()
    stale = [f"{p} {meta.get(p, '?')[:12]} (pin {r[:12]})" for p, r in revs.items() if meta.get(p) != r]
    if meta.get("format") != FORMAT:
        stale.append("an older layout")
    if stale:
        print(f"search-decls: the index is stale: {', '.join(stale)}. Rebuild it: "
              f"python3 tools/search-decls.py build", file=sys.stderr)
        sys.exit(2)
    if not db_path.exists():
        sys.exit("search-decls: the index is incomplete; build it: python3 tools/search-decls.py build")
    return sqlite3.connect(db_path.resolve().as_uri() + "?mode=ro", uri=True)


def postings(db, kind: str, tok: str) -> array:
    a = array("I")
    row = db.execute("SELECT ids FROM post WHERE kind=? AND tok=?", (kind, tok)).fetchone()
    if row:
        a.frombytes(row[0])
    return a


def idf(n_docs: int, df: int) -> float:
    return math.log((n_docs + 1) / (df + 1))


def rows_by_id(db, ids) -> dict:
    out, ids = {}, list(ids)
    for k in range(0, len(ids), 900):
        chunk = ids[k:k + 900]
        q = f"SELECT id, name, kind, module, file, line, sig, src, wsum FROM decls WHERE id IN ({','.join('?' * len(chunk))})"
        out.update({r[0]: r[1:] for r in db.execute(q, chunk)})
    return out


def show(r, width=150) -> str:
    name, kind, module, file, line, sig = r[:6]
    if sig.startswith(": ∀ "):  # a type from Lean: show its conclusion after the binders
        i = 4
        while i < len(sig) and sig[i] in OPEN:
            i = skip_bracket(sig, i)
            while sig.startswith(" ", i):
                i += 1
        if sig.startswith(",", i):
            sig = ": ∀ …," + sig[i + 1:]
    sig = sig if len(sig) <= width else sig[:width - 1] + "…"
    return f"{name}  [{kind}]  {module}  {file}:{line}  {sig}"


def search(db, kind: str, text: str, top=10) -> list:
    """The best declarations, as (name, kind, module, file, line, signature, score, variants): the
    variants are the names that Lean generated from the declaration and that are folded into it."""
    toks = set(name_words(text)) if kind == "n" else sig_tokens(text)
    if not toks:
        sys.exit(f"search-decls: no words to search in {text!r}")
    n_docs = db.execute("SELECT count(*) FROM decls").fetchone()[0]
    count, weight, total = Counter(), Counter(), 0.0
    for t in toks:
        ids = postings(db, kind, t)
        w = idf(n_docs, len(ids)); total += w
        for i in ids:
            count[i] += 1; weight[i] += w
    key = (lambda i: count[i]) if kind == "n" else (lambda i: weight[i])
    best = sorted(count, key=lambda i: (key(i), weight[i]), reverse=True)[:3000]
    rows, query = rows_by_id(db, best), [w for p in re.split(r"[._\s]+", text) if (w := part_words(p))]
    if kind == "n":  # the words matched, and the whole parts of the name that the query makes up
        score = {i: min(1, (count[i] + whole_parts(rows[i][0], query)) / (len(toks) + len(query))) for i in best}
    else:  # the weight of the query matched, lowered a little for a long signature
        score = {i: (weight[i] / total) ** (1 - SIG_MIX) * (weight[i] / max(rows[i][7], weight[i])) ** SIG_MIX
                 for i in best}
    order = sorted(best, key=lambda i: (-score[i], -weight[i], len(rows[i][0 if kind == "n" else 5])))
    return fold(db, order, rows, score)[:top]


def variant_bases(name: str) -> list[str]:
    """The names of which `name` is a variant that Lean generates, longest first: `f_hom_assoc`
    gives `f_hom` and `f`."""
    parts = name.split("_")
    out = []
    for k in range(len(parts) - 1, 0, -1):
        if parts[k] not in VARIANT:
            break
        out.append("_".join(parts[:k]))
    return out


def fold(db, order: list, rows: dict, score: dict) -> list:
    """The declarations in `order`, each generated variant folded into the declaration it comes from,
    at the place of the best of them."""
    bases = sorted({b for i in order if rows[i][6] == 0 for b in variant_bases(rows[i][0])})
    known = {}
    for k in range(0, len(bases), 900):
        chunk = bases[k:k + 900]
        known.update({n: (i, src) for i, n, src in db.execute(
            f"SELECT id, name, src FROM decls WHERE name IN ({','.join('?' * len(chunk))})", chunk)})
    def root(name):
        while (b := next((b for b in variant_bases(name) if b in known), None)) is not None:
            name = b
            if known[b][1]:
                break
        return name
    groups = {}  # the name of the base -> [id of the base, best score, variants]
    for i in order:
        name = rows[i][0]
        base = root(name) if rows[i][6] == 0 else name
        g = groups.setdefault(base, [known[base][0] if base != name else i, score[i], []])
        if base != name:
            g[2].append(name)
    missing = [g[0] for g in groups.values() if g[0] not in rows]
    rows = {**rows, **rows_by_id(db, missing)}
    return [rows[i][:6] + (sc, also) for i, sc, also in groups.values()]


def result(r) -> str:
    """A result as one line: the score, the declaration and the variants folded into it."""
    also = "  also: " + ", ".join("…" + n[len(r[0]):] for n in r[7]) if r[7] else ""
    return f"{r[6]:.2f}  {show(r)}{also}"


def directory(db, arg: str) -> None:
    prefix = re.sub(r"\.lean$", "", re.sub(r"^.*\.lake/packages/[^/]+/", "", arg.rstrip("/"))).replace("/", ".")
    mods = defaultdict(list)
    # the module itself and those that start with `prefix.`: '/' is the character after '.'
    for module, name in db.execute("SELECT module, name FROM decls WHERE module=? OR (module>? AND module<?) "
                                   "ORDER BY src DESC, id", (prefix, prefix + ".", prefix + "/")):
        mods[module].append(name)
    if not mods:
        sys.exit(f"search-decls: no module {prefix} or {prefix}.*")
    if len(mods) > 60:
        groups = defaultdict(lambda: [0, 0])
        for m, names in mods.items():
            g = groups[".".join(m.split(".")[:prefix.count(".") + 2])]
            g[0] += 1; g[1] += len(names)
        print(f"{prefix}: {len(mods)} modules; by folder:")
        for g, (nm, nd) in sorted(groups.items()):
            print(f"  {g}: {nm} modules, {nd} declarations")
        return
    for m in sorted(mods):
        names = ", ".join(n.rsplit(".", 1)[-1] for n in mods[m])
        print(f"{m} ({len(mods[m])}): {names[:200] + '…' if len(names) > 200 else names}")


# ---- the scan of a new revision ----

def read_changed(pkg: str, src: str, old: str, new: str):
    """The text at `new` of each Lean file that differs from `old`: from a full-context `git diff`,
    which fetches the missing file contents of a partial clone in one batch."""
    p = subprocess.Popen(["git", "-C", str(ROOT / ".lake" / "packages" / pkg), "-c", "core.quotePath=false",
                          "diff", "-U100000000", "--no-renames", "--no-color", "--diff-filter=AM", old, new,
                          "--", f"{src}/*.lean"], stdout=subprocess.PIPE, text=True, encoding="utf-8",
                         errors="replace")
    path, buf, body = None, [], False
    for l in p.stdout:
        if l.startswith("diff --git "):
            if path:
                yield path, "".join(buf)
            path, buf, body = None, [], False
        elif not body and l.startswith("+++ b/"):
            path = l[len("+++ b/"):].rstrip("\n").rstrip("\t")
        elif l.startswith("@@"):
            body = True
        elif body and l[:1] in " +":
            buf.append(l[1:])
    if path:
        yield path, "".join(buf)
    if p.wait():
        sys.exit("search-decls: git diff failed")


def revision(pkg: str, rev: str, pin: str) -> str:
    """The commit of `rev`, fetched as a branch of `origin` unless it is a commit hash, after
    checking that it contains the pin."""
    branch = rev[len("origin/"):] if rev.startswith("origin/") else rev
    if not re.fullmatch(r"[0-9a-f]{7,40}", branch) and \
            git(pkg, "fetch", "-q", "origin", branch, check=False) is not None:
        rev = "FETCH_HEAD"
    elif git(pkg, "rev-parse", "--verify", "--quiet", rev + "^{commit}", check=False) is None:
        git(pkg, "fetch", "-q", "origin", rev)  # a commit that is not fetched yet
    new = git(pkg, "rev-parse", "--verify", rev + "^{commit}").strip()
    if git(pkg, "merge-base", "--is-ancestor", pin, new, check=False) is None:
        sys.exit(f"search-decls: {new[:12]} does not contain the pin {pin[:12]}; the scan needs a later revision")
    return new


def scan(db, index: Path, pkg: str, rev: str) -> None:
    pkg = {k.lower(): k for k in PKGS}.get(pkg.lower()) or sys.exit(f"search-decls: no package {pkg}")
    src, pin = PKGS[pkg], manifest_revs()[pkg]
    new = revision(pkg, rev, pin)
    known = {r[0] for r in db.execute("SELECT name FROM decls")}
    fresh = []
    for path, text in read_changed(pkg, src, pin, new):
        module = path[:-len(".lean")].replace("/", ".")
        fresh += [(n, k, module, path, l, sig) for n, k, l, sig, dep, _ in parse(text) if not dep and n not in known]
    sigs = {r[0]: r[5] for r in fresh}
    def sig_of(n):
        return sigs.get(n) or (db.execute("SELECT sig FROM decls WHERE name=?", (n,)).fetchone() or [None])[0]
    fresh = [r[:5] + (alias_sig(r[5], sig_of),) for r in fresh]
    out = index / f"scan-{pkg}-{new[:12]}.txt"
    out.write_text("".join(show(r, 10 ** 6) + "\n" for r in fresh))
    print(f"{pkg} {pin[:12]} (pin) -> {new[:12]}: {len(fresh)} new declarations, listed in {out}")
    if len(fresh) <= 100:
        print("".join(f"  {show(r, 110)}\n" for r in fresh), end="")
    by_dir = Counter(".".join(r[2].split(".")[:2]) for r in fresh)
    if by_dir:
        print("  by folder: " + ", ".join(f"{d} {c}" for d, c in by_dir.most_common()))
    n_docs, cache = len(known), {}
    def weights(kind, toks):
        return {t: cache.get((kind, t)) or cache.setdefault((kind, t), idf(n_docs, len(postings(db, kind, t))))
                for t in toks}
    def features(name, sig):
        return weights("n", set(name_words(name.rsplit(".", 1)[-1]))), weights("s", sig_tokens(sig))
    feats = [features(r[0], r[5]) for r in fresh]
    by_word = defaultdict(list)
    for j, (nw, _) in enumerate(feats):
        for t in nw:
            by_word[t].append(j)
    hits = 0
    for n, k, module, rel, line, sig, dep, _ in (r for p in sorted((ROOT / "GLCinLean").rglob("*.lean"))
                                                 for r in parse_file((p, ROOT))):
        f = features(n, alias_sig(sig, lambda _: None))
        shared = Counter(j for t in f[0] for j in by_word.get(t, ()))
        found = sorted(((s, fresh[j]) for j, c in shared.items() if c >= 2
                        if (s := similarity(f, feats[j])) >= THRESHOLD), key=lambda x: -x[0])[:5]
        if found:
            print(f"\n{n}  ({rel}:{line})")
            print("".join(f"  {s:.2f}  {show(r, 110)}\n" for s, r in found), end="")
            hits += len(found)
    print(f"\n{hits} similar pairs.")


def similarity(f: tuple, g: tuple) -> float:
    """The larger of the similarities of the name words and of the signature tokens, each the
    weight of the shared words over the weight of all."""
    def one(a: dict, b: dict) -> float:
        inter = sum(w for t, w in a.items() if t in b)
        return inter / (sum(a.values()) + sum(w for t, w in b.items() if t not in a) or 1)
    return max(one(f[0], g[0]), one(f[1], g[1]))


def main() -> None:
    args, index = sys.argv[1:], INDEX
    if "--index" in args[:-1]:
        k = args.index("--index"); index = Path(args[k + 1]); del args[k:k + 2]
    cmd, rest = (args[0], args[1:]) if args else ("", [])
    if cmd == "build":
        return build(index)
    if not ((cmd in ("name", "sig") and rest) or (cmd == "dir" and len(rest) == 1)
            or (cmd == "scan" and len(rest) == 2)):
        sys.exit(__doc__)
    db = open_index(index)
    if cmd == "dir":
        directory(db, rest[0])
    elif cmd == "scan":
        scan(db, index, *rest)
    else:
        res = search(db, cmd[0], " ".join(rest))
        strong = [r for r in res if r[6] >= FLOOR]
        if not strong:
            print(f"no strong match: the best score is {res[0][6] if res else 0:.2f}, below {FLOOR:.2f}"
                  + ("; the three best:" if res else ""))
        print("".join(result(r) + "\n" for r in strong or res[:3]), end="")


if __name__ == "__main__":
    main()
