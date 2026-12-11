#!/usr/bin/env python3
"""Print the API of a Lean file without its proofs.

Usage: python3 tools/read-lean.py [--lines] [--decl NAME] <file.lean | Module.Name> [...]

A module name is looked up in this repository and in `.lake/packages/*/`, so it reaches Mathlib and
Tau Ceti at the pin. The output keeps the imports, the module doc comment, the doc comments, the
`namespace`, `section`, `open`, `variable` and `end` lines, the attributes, the signature of every
declaration, and the body of every definition, structure, class, inductive type and instance. It
replaces the proof of each theorem and lemma by `:= …`, unless the proof is one line of at most
60 characters (`rfl`, `by simp`, `Iso.refl _`), which it keeps; it replaces each proof argument
`(by …)` inside a body by `(by …)`, and leaves out ordinary comments. It reads the text and does
not run Lean, so a declaration written in an unusual form may show more or less than this.

Options:
  --lines       begin each printed line with its line number in the file.
  --decl NAME   print only the declaration NAME (its full name or a final part of it, such as
                its last component), with its doc comment and attributes.
"""

import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
PROOF_KEYWORDS = {"theorem", "lemma", "example"}
SHORT_PROOF = 60  # a one-line proof of at most this many characters stays visible
MODIFIERS = r"(?:@\[[^\]]*\]\s*)*(?:(?:private|protected|noncomputable|nonrec|partial|unsafe)\s+)*"
DECL = re.compile(r"^" + MODIFIERS + r"(theorem|lemma|example|def|abbrev|instance|structure|class|"
                  r"inductive|opaque|axiom)\b\s*(?:\(priority[^)]*\)\s*)?([^\s:({\[⦃]*)")
# Removed newlines are marked by GONE, so that each line keeps its line number in the file.
GONE = "\x00"


def resolve(arg: str) -> Path:
    """The file of a path or of a module name."""
    p = Path(arg)
    if p.suffix == ".lean" and p.exists():
        return p
    rel = Path(*arg.split(".")).with_suffix(".lean")
    for base in [ROOT, *sorted((ROOT / ".lake" / "packages").glob("*"))]:
        if (base / rel).exists():
            return base / rel
    sys.exit(f"read-lean: no file for {arg}")


def strip_comments(text: str) -> str:
    """Remove ordinary comments and keep doc comments (`/--`, `/-!`). Each newline of a removed
    comment becomes GONE."""
    out, i, n = [], 0, len(text)
    while i < n:
        if text.startswith("/-", i) and not text.startswith(("/--", "/-!"), i):
            depth, start, i = 1, i, i + 2
            while i < n and depth:
                if text.startswith("/-", i):
                    depth, i = depth + 1, i + 2
                elif text.startswith("-/", i):
                    depth, i = depth - 1, i + 2
                else:
                    i += 1
            out.append(GONE * text.count("\n", start, i))
        elif text.startswith("--", i):
            while i < n and text[i] != "\n":
                i += 1
        elif text.startswith(("/--", "/-!"), i):
            j = text.find("-/", i + 3)
            j = n if j < 0 else j + 2
            out.append(text[i:j])
            i = j
        else:
            out.append(text[i])
            i += 1
    return "".join(out)


def blocks(text: str):
    """Split into top-level commands, as pairs of the index of the first line and the text. A
    command starts at a line at column 0; a doc comment and the attributes before a declaration
    belong to it."""
    cur: list[str] = []
    first = 0
    in_doc = False
    for k, line in enumerate(text.splitlines()):
        starts = bool(line) and not line[0].isspace()
        if starts and cur and not in_doc and not _is_doc_or_attr(cur):
            yield first, "\n".join(cur)
            cur, first = [], k
        cur.append(line)
        stripped = line.lstrip()
        if stripped.startswith(("/--", "/-!")):
            in_doc = "-/" not in stripped[3:]
        elif in_doc and "-/" in line:
            in_doc = False
    if cur:
        yield first, "\n".join(cur)


def _is_attr_line(line: str) -> bool:
    """Whether the line holds only attributes, such as `@[simp]` or `@[to_dual (attr := simps!)]`.

    A line such as `@[simp] lemma foo := rfl` also holds a declaration, so it is not one."""
    s = line.strip()
    if not s.startswith("@["):
        return False
    depth = 0
    for i, ch in enumerate(s):
        if ch == "[":
            depth += 1
        elif ch == "]":
            depth -= 1
            if depth == 0:
                rest = s[i + 1:].strip()
                return rest == "" or _is_attr_line(rest)
    return True  # the attribute list continues on the next line


def _is_doc_or_attr(lines: list[str]) -> bool:
    """Whether the lines so far are only a doc comment (not a module doc) and attribute lines."""
    text = "\n".join(lines).strip()
    if text.startswith("/--"):
        end = text.find("-/")
        if end < 0:
            return True
        text = text[end + 2:]
    return all(_is_attr_line(l) for l in text.splitlines() if l.strip())


def statement_end(decl: str) -> int:
    """The position of the `:=`, or of the first line starting with `|`, that ends a theorem's
    statement; -1 if there is none."""
    depth = 0
    for i, ch in enumerate(decl):
        if ch in "([{⟨":
            depth += 1
        elif ch in ")]}⟩":
            depth -= 1
        elif depth == 0 and decl.startswith(":=", i):
            return i
        elif depth == 0 and ch == "|" and i > 0 and decl[i - 1] == "\n":
            return i
    return -1


def elide_by_blocks(body: str) -> str:
    """Replace each proof argument `(by …)` inside a definition by `(by …)` with the tactics left
    out, and each newline of the tactics by GONE."""
    out, i = [], 0
    while True:
        j = body.find("(by", i)
        if j < 0 or not (j + 3 == len(body) or body[j + 3] in " \n"):
            if j < 0:
                out.append(body[i:])
                return "".join(out)
            out.append(body[i:j + 3])
            i = j + 3
            continue
        depth, k = 0, j
        while k < len(body):
            if body[k] in "([{⟨":
                depth += 1
            elif body[k] in ")]}⟩":
                depth -= 1
                if depth == 0:
                    break
            k += 1
        out.append(body[i:j] + "(by …)" + GONE * body.count("\n", j, k))
        i = k + 1


def numbered(marked: str, first: int, origin: list[int]) -> list[tuple[int, str]]:
    """The lines of a block with GONE marks, each with its line number in the file. The block
    starts at line `first` of the text, and `origin` gives the line number of each line."""
    out = []
    for line in marked.split("\n"):
        out.append((origin[first], line.replace(GONE, "")))
        first += 1 + line.count(GONE)
    return out


def render(path: Path, lines: bool = False, decl: str | None = None) -> str:
    marked = strip_comments(path.read_text(encoding="utf-8"))
    # The line number in the file of each line of the text without GONE marks.
    origin, n = [], 1
    for line in marked.splitlines():
        origin.append(n)
        n += 1 + line.count(GONE)
    text = marked.replace(GONE, "")
    out, ns = [], []
    for first, block in blocks(text):
        body = block.rstrip()
        if not body.strip():
            continue
        lines_ = body.splitlines()
        # A doc comment glued to its declaration: find the declaration line.
        k = next((j for j, l in enumerate(lines_) if DECL.match(l)), None)
        word = re.match(r"(?:(?:public|private|noncomputable|@\[[^\]]*\])\s+)*(namespace|section|mutual|end)\b\s*(\S*)",
                        lines_[0])
        if word and word.group(1) == "namespace":
            ns.append(word.group(2).split("."))
        elif word and word.group(1) in ("section", "mutual"):
            ns.append([])
        elif word and ns:
            ns.pop()
        if decl is not None:
            name = DECL.match(lines_[k]).group(2) if k is not None else ""
            name = name.rstrip(".").replace("«", "").replace("»", "")
            full = name[len("_root_."):] if name.startswith("_root_.") else ".".join([p for q in ns for p in q] + [name])
            if not name or not (full == decl or full.endswith("." + decl)):
                continue
        if k is not None and DECL.match(lines_[k]).group(1) in PROOF_KEYWORDS:
            head, decl_text = "\n".join(lines_[:k]), "\n".join(lines_[k:])
            e = statement_end(decl_text)
            if e >= 0:
                proof = decl_text[e + 2:].strip()
                short = decl_text.startswith(":=", e) and "\n" not in proof and len(proof) <= SHORT_PROOF
                decl_text = decl_text[:e].rstrip() + (" := " + proof if short else " := …")
            body = (head + "\n" if head else "") + decl_text
        elif k is not None:
            body = elide_by_blocks(body)
        out.append(numbered(body, first, origin) if lines else [(0, l.replace(GONE, "")) for l in body.split("\n")])
    width = len(str(n))
    return "\n\n".join("\n".join(f"{m:>{width}}  {l}" if lines else l for m, l in b) for b in out) + "\n"


def main() -> None:
    args = sys.argv[1:]
    lines = "--lines" in args
    args = [a for a in args if a != "--lines"]
    decl = None
    if "--decl" in args:
        k = args.index("--decl")
        if k + 1 >= len(args):
            sys.exit(__doc__)
        decl = args[k + 1]
        del args[k:k + 2]
    if not args:
        sys.exit(__doc__)
    found = False
    for arg in args:
        path = resolve(arg)
        shown = render(path, lines, decl)
        if decl is not None and not shown.strip():
            continue
        found = True
        print(f"-- {path.relative_to(ROOT) if path.is_relative_to(ROOT) else path}\n")
        print(shown)
    if decl is not None and not found:
        sys.exit(f"read-lean: no declaration {decl}")


if __name__ == "__main__":
    main()
