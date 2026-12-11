#!/usr/bin/env python3
"""Print the API of a Lean file without its proofs.

Usage: python3 tools/read-lean.py <file.lean | Module.Name> [...]

A module name is looked up in this repository and in `.lake/packages/*/`, so it reaches Mathlib and
Tau Ceti at the pin. The output keeps the imports, the module doc comment, the doc comments, the
`namespace`, `section`, `open`, `variable` and `end` lines, the attributes, the signature of every
declaration, and the body of every definition, structure, class, inductive type and instance. It
replaces the proof of each theorem and lemma by `:= …`, and each proof argument `(by …)` inside a
body by `(by …)`, and leaves out ordinary comments. It reads
the text and does not run Lean, so a declaration written in an unusual form may show more or less
than this.
"""

import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
PROOF_KEYWORDS = {"theorem", "lemma", "example"}
MODIFIERS = r"(?:@\[[^\]]*\]\s*)*(?:(?:private|protected|noncomputable|nonrec|partial|unsafe)\s+)*"
DECL = re.compile(r"^" + MODIFIERS + r"(theorem|lemma|example|def|abbrev|instance|structure|class|"
                  r"inductive|opaque|axiom)\b")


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
    """Remove ordinary comments and keep doc comments (`/--`, `/-!`)."""
    out, i, n = [], 0, len(text)
    while i < n:
        if text.startswith("/-", i) and not text.startswith(("/--", "/-!"), i):
            depth, i = 1, i + 2
            while i < n and depth:
                if text.startswith("/-", i):
                    depth, i = depth + 1, i + 2
                elif text.startswith("-/", i):
                    depth, i = depth - 1, i + 2
                else:
                    i += 1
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
    """Split into top-level commands. A command starts at a line at column 0; a doc comment and the
    attributes before a declaration belong to it."""
    cur: list[str] = []
    in_doc = False
    for line in text.splitlines():
        starts = bool(line) and not line[0].isspace()
        if starts and cur and not in_doc and not _is_doc_or_attr(cur):
            yield "\n".join(cur)
            cur = []
        cur.append(line)
        stripped = line.lstrip()
        if stripped.startswith(("/--", "/-!")):
            in_doc = "-/" not in stripped[3:]
        elif in_doc and "-/" in line:
            in_doc = False
    if cur:
        yield "\n".join(cur)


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
    out."""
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
        out.append(body[i:j] + "(by …)")
        i = k + 1


def render(path: Path) -> str:
    text = strip_comments(path.read_text(encoding="utf-8"))
    out = []
    for block in blocks(text):
        body = block.rstrip()
        if not body.strip():
            continue
        lines = body.splitlines()
        # A doc comment glued to its declaration: find the declaration line.
        k = next((j for j, l in enumerate(lines) if DECL.match(l)), None)
        if k is not None and DECL.match(lines[k]).group(1) in PROOF_KEYWORDS:
            head, decl = "\n".join(lines[:k]), "\n".join(lines[k:])
            e = statement_end(decl)
            if e >= 0:
                decl = decl[:e].rstrip() + " := …"
            body = (head + "\n" if head else "") + decl
        elif k is not None:
            body = elide_by_blocks(body)
        out.append(body)
    return "\n\n".join(out) + "\n"


def main() -> None:
    if len(sys.argv) < 2:
        sys.exit(__doc__)
    for arg in sys.argv[1:]:
        path = resolve(arg)
        print(f"-- {path.relative_to(ROOT) if path.is_relative_to(ROOT) else path}\n")
        print(render(path))


if __name__ == "__main__":
    main()
