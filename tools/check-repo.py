#!/usr/bin/env python3
"""The repository check, which `tools/check.sh` runs. Usage, from the root of a checkout:

    tools/check-repo.py [--root DIR] CHECK [ARG]

with one of these checks:

    source          the Lean source of GLCinLean/: no command that changes how Lean reads the code
                    (`set_option`, `#exit`, `native_decide`, `elab`, a notation for a logical
                    symbol, ...); in GLCinLean/Statement/ also no notation, macro or syntax, so that
                    the statement's text means what it says
    hidden          no control or invisible formatting character in the tracked text files
    imports         GLCinLean.lean imports every module under GLCinLean/, so that the build, the
                    linter and the declaration check see every file
    paths           each repository path in backticks in a tracked Markdown file exists; a path in
                    git history is written `commit:path`; and no citation in the Lean files of
                    GLCinLean/ or in a `source` field of plans/ and plans-proof/ names a local paper
                    file (`references/papers/`) or a TeX line (`file.tex:123`): a citation gives
                    the paper's identifier and its own numbering (prompts/guide-lean.md)
    roles           the model and effort of each role in the table "Roles" of prompts/task-session.md
                    are those of the files that Claude Code, Codex and the worker script read, and
                    .codex/config.toml sets the standard speed
    formalization   formalization.yaml is valid for tools/formalization-v0.4.schema.json, has no key
                    that the schema does not know, and states the axioms and the `sorry` counts
                    that the declaration check prints (ARG: the file with that output); its map
                    `alignment.statements` has one entry for each node of the plan of the
                    statement (plans/GLCinLean/Statement/), with the node's source, its module and
                    its status
    cycles          no two module plans of plans/ import each other, directly or through others: a
                    module plan becomes one Lean file, and Lean allows no cyclic import;
                    `lake exe tracker lint` checks cycles between nodes only
    warnings        the build log ARG has no warning for a file of this repository, apart from the
                    one `sorry` of the main theorem

Each failure prints what failed, where, and what to do. The exit code is 1 when a check fails.
It needs PyYAML and jsonschema: `tools/check.sh` runs it with `uv run --with pyyaml --with jsonschema`.
"""

import argparse
import os
import re
import subprocess
import sys
import unicodedata

# --- source ---------------------------------------------------------------------------------------

ATTR = r"(?:@\[[^\]]*\]\s*)*"
MODS = r"(?:(?:public|private|protected|noncomputable|unsafe|nonrec|meta)\s+)*"
KIND = r"(?:(?:local|scoped)(?:\[[^\]]*\])?\s+)?"
START = r"^\s*" + ATTR + MODS

# Commands that change how Lean reads or checks the code, with the reason. Each pattern is searched
# in a line of the source with comments removed, string and character literals blanked, and leading
# `open ... in` prefixes removed.
FORBIDDEN = [
    (r"\bset_option\b", "`set_option` changes how Lean elaborates or checks the code"),
    (r"^\s*#[a-z_]+", "a `#` command does not belong in the library; write a test as an `example` or a theorem"),
    (r"\bnative_decide\b", "`native_decide` trusts the compiler (the axiom `Lean.ofReduceBool`)"),
    (START + r"(?:(?:public|private|protected|noncomputable|unsafe)\s+)*partial\s+def\b",
     "a `partial def` is an `opaque` constant: Lean cannot unfold it"),
    (r"^\s*(?:public\s+)?(?:meta\s+)?import\s+all\b", "`import all` reads the private part of a module"),
    (START + r"(?:builtin_)?initialize\b", "`initialize` runs code when the module loads"),
    (r"@\[\s*(?:builtin_)?init\b", "`@[init]` runs code when the module loads"),
    (START + r"(?:run_cmd|run_elab|run_meta)\b", "a `run_` command runs metaprograms in the library"),
    (START + KIND + r"(?:elab|elab_rules|macro_rules|syntax|declare_syntax_cat)\b",
     "a new elaborator, syntax or macro rule changes how Lean reads the code"),
    (START + r"(?:scoped(?:\[[^\]]*\])?\s+)?macro\b",
     "a global or scoped macro changes how Lean reads later files; use `local macro`"),
]
# Files that may use one of the commands above, with the reason.
SOURCE_ALLOWED = {
    # It registers the attribute `placeholder`.
    "GLCinLean/Placeholder.lean": {"`initialize` runs code when the module loads"},
}
NOTATION = re.compile(START + KIND + r"(?:notation\d*|infixl?|infixr|prefix|postfix)\b")
STATEMENT_FORBIDDEN = re.compile(
    START + KIND + r"(?:notation\d*|infixl?|infixr|prefix|postfix|macro|macro_rules|syntax|elab|elab_rules)\b")
# Logical symbols, with the ASCII spellings that Lean reads as the same tokens.
LOGICAL = {"∀", "∃", "∃!", "=", "≠", "∧", "∨", "¬", "→", "↔", "←", "True", "False", "⊤", "⊥", "≃", "≅",
           "⟶", "/\\", "\\/", "->", "<->", "<-", "forall", "exists", "fun", "λ", "Not", "Exists"}
OPEN_IN = re.compile(r"^(\s*open\b[^\n]*?\bin\b[ \t]*)+")
IDENT = re.compile(r"[\w.'!?₀-₉ₐ-ₜ]")


def strip_comments(text: str, blank_literals: bool = False) -> str:
    """The text with comments replaced by spaces, keeping the line breaks. With `blank_literals`, the
    contents of string and character literals are replaced by spaces too."""
    out, i, n, depth = [], 0, len(text), 0

    def keep(seg: str) -> str:
        return "".join(ch if ch == "\n" else " " for ch in seg) if blank_literals else seg

    while i < n:
        c = text[i]
        prev = text[i - 1] if i > 0 else " "
        if depth > 0:
            if text.startswith("/-", i):
                depth += 1
                out.append("  ")
                i += 2
            elif text.startswith("-/", i):
                depth -= 1
                out.append("  ")
                i += 2
            else:
                out.append("\n" if c == "\n" else " ")
                i += 1
        elif text.startswith("/-", i):
            depth = 1
            out.append("  ")
            i += 2
        elif text.startswith("--", i):
            j = text.find("\n", i)
            j = n if j < 0 else j
            out.append(" " * (j - i))
            i = j
        elif c == "r" and not IDENT.match(prev) and (m := re.match(r'r(#*)"', text[i:])):
            close = '"' + m.group(1)
            j = text.find(close, i + len(m.group(0)))
            j = n if j < 0 else j + len(close)
            out.append(text[i:i + len(m.group(0))] + keep(text[i + len(m.group(0)):j - len(close)]) + close)
            i = j
        elif c == '"':
            j = i + 1
            while j < n and text[j] != '"':
                j += 2 if text[j] == "\\" else 1
            j = min(j, n - 1)
            out.append('"' + keep(text[i + 1:j]) + '"')
            i = j + 1
        elif c == "'" and not IDENT.match(prev) and (m := re.match(r"'(\\[^\n]|\\u\{[0-9a-fA-F]+\}|\\x[0-9a-fA-F]{2}|[^\\'\n])'", text[i:])):
            out.append("'" + keep(m.group(1)) + "'")
            i += len(m.group(0))
        else:
            out.append(c)
            i += 1
    return "".join(out)


def lean_files(root: str, folder: str) -> list[str]:
    found = []
    for d, _, files in os.walk(os.path.join(root, folder)):
        found += [os.path.relpath(os.path.join(d, f), root) for f in files if f.endswith(".lean")]
    return sorted(found)


def visible(symbol: str) -> str:
    """The symbol without invisible marks and surrounding spaces."""
    return "".join(ch for ch in symbol if unicodedata.category(ch) not in ("Mn", "Cf")).strip()


def check_source(root: str) -> list[str]:
    failures = []
    for rel in lean_files(root, "GLCinLean") + ["GLCinLean.lean"]:
        path = os.path.join(root, rel)
        if not os.path.exists(path):
            continue
        in_statement = rel.startswith("GLCinLean/Statement/")
        allowed = SOURCE_ALLOWED.get(rel, set())
        source = open(path, encoding="utf-8").read()
        code_lines = strip_comments(source).split("\n")
        blank_lines = strip_comments(source, blank_literals=True).split("\n")
        for k, blank in enumerate(blank_lines, 1):
            cmd = OPEN_IN.sub("", blank)
            for pat, why in FORBIDDEN:
                if why not in allowed and re.search(pat, cmd):
                    failures.append(f"{rel}:{k}: {why}. Remove it, or ask the session to allow it in "
                                    f"tools/check-repo.py with the reason.")
            if in_statement and STATEMENT_FORBIDDEN.search(cmd):
                failures.append(f"{rel}:{k}: the statement's files declare no notation, macro or syntax, "
                                f"so that the text means what it says. Write the term out.")
            elif NOTATION.search(cmd):
                # The notation's tokens may continue on the next lines, up to its `=>`.
                text = OPEN_IN.sub("", code_lines[k - 1])
                for extra in code_lines[k:k + 6]:
                    if "=>" in text:
                        break
                    text += " " + extra
                symbols = {visible(x) for x in re.findall(r'"([^"]*)"', text.split("=>")[0])}
                bad = sorted(symbols & LOGICAL)
                if bad:
                    failures.append(f"{rel}:{k}: a notation for the logical symbol {', '.join(bad)} changes "
                                    f"what the text means. Use another symbol.")
    return failures


# --- hidden ---------------------------------------------------------------------------------------

TEXT_SUFFIXES = (".lean", ".md", ".toml", ".yaml", ".yml", ".py", ".sh", ".json", ".awk", ".txt", ".bib")


def tracked_files(root: str) -> list[str]:
    out = subprocess.run(["git", "-C", root, "ls-files", "-z"], capture_output=True, text=True, check=True)
    return [f for f in out.stdout.split("\0") if f]


def repo_files(root: str) -> list[str]:
    """The tracked files and the new files that git does not ignore."""
    out = subprocess.run(["git", "-C", root, "ls-files", "-z", "--cached", "--others", "--exclude-standard"],
                         capture_output=True, text=True, check=True)
    return sorted({f for f in out.stdout.split("\0") if f})


# Invisible characters outside the categories Cc, Cf, Zl and Zp: variation selectors, the
# combining grapheme joiner and the Hangul fillers.
INVISIBLE = set(range(0xFE00, 0xFE10)) | set(range(0xE0100, 0xE01F0)) | {0x034F, 0x115F, 0x1160, 0x3164, 0xFFA0}


def check_hidden(root: str) -> list[str]:
    failures = []
    for rel in repo_files(root):
        if not rel.endswith(TEXT_SUFFIXES) or rel.startswith("tools/tracker/"):
            continue
        path = os.path.join(root, rel)
        if not os.path.isfile(path):
            continue
        try:
            text = open(path, encoding="utf-8").read()
        except UnicodeDecodeError:
            failures.append(f"{rel}: not UTF-8. Save it as UTF-8.")
            continue
        for k, line in enumerate(text.split("\n"), 1):
            for j, ch in enumerate(line):
                cat = unicodedata.category(ch)
                if ch == "\t" and not rel.endswith(".lean"):
                    continue
                # A combining mark is invisible when it has no visible base before it.
                bare_mark = cat == "Mn" and (j == 0 or line[j - 1].isspace())
                if cat in ("Cc", "Cf", "Zl", "Zp") or ord(ch) in INVISIBLE or bare_mark:
                    failures.append(f"{rel}:{k}: the hidden character U+{ord(ch):04X} "
                                    f"({unicodedata.name(ch, 'control')}). Delete it: a reader cannot see it.")
                    break
    return failures


# --- imports --------------------------------------------------------------------------------------

def check_imports(root: str) -> list[str]:
    root_file = os.path.join(root, "GLCinLean.lean")
    imported = set(re.findall(r"^\s*(?:public\s+)?(?:meta\s+)?import\s+(?:all\s+)?(\S+)",
                              strip_comments(open(root_file, encoding="utf-8").read()), re.M))
    failures = []
    for rel in lean_files(root, "GLCinLean"):
        module = rel[:-len(".lean")].replace("/", ".")
        if module not in imported:
            failures.append(f"{rel}: GLCinLean.lean does not import {module}, so the build, the linter and the "
                            f"declaration check do not see it. Add `public import {module}` to GLCinLean.lean.")
    return failures


# --- paths ----------------------------------------------------------------------------------------

# Markdown files whose paths are not paths of this repository, with the reason.
PATHS_SKIPPED_FILES = {
    "docs/worker-targets/README.md": "it names files of the Tau Ceti Worker's repository",
}
PATHS_SKIPPED_FOLDERS = {
    "notes/": "notes record proposals, which name files that do not exist yet",
}
# Paths of other repositories that a Markdown file names, with the repository.
FOREIGN_PATHS = {
    ("docs/blueprint-providers.md", "docs/workers.md"): "the Tau Ceti Worker's repository",
}
# Paths that a Markdown file writes relative to a folder of this repository, with the folder; the
# check looks for them in that folder.
RELATIVE_PATHS = {"notes/followups.txt": "docs/worker-targets/"}

SPAN = re.compile(r"`([^`\n]+)`")
PATHLIKE = re.compile(r"^(?:(?P<rev>[0-9a-f]{7,40}):)?(?P<path>\.?[A-Za-z0-9_.\-]+(?:/[A-Za-z0-9_.\-]+)*/?)(?::\d+(?:[-–]\d+)?)?$")


def check_paths(root: str) -> list[str]:
    files = tracked_files(root)
    top = {f.split("/")[0] for f in files}
    failures = []
    for rel in files:
        if not rel.endswith(".md") or rel in PATHS_SKIPPED_FILES or rel.startswith(tuple(PATHS_SKIPPED_FOLDERS)):
            continue
        if rel.startswith("tools/tracker/"):
            continue
        path_md = os.path.join(root, rel)
        if not os.path.isfile(path_md):
            continue
        try:
            text = open(path_md, encoding="utf-8").read()
        except UnicodeDecodeError:
            failures.append(f"{rel}: not UTF-8. Save it as UTF-8.")
            continue
        # Code blocks hold commands and examples, not references.
        text = re.sub(r"^[ \t]*(`{3,}|~{3,})[^\n]*\n.*?^[ \t]*\1[ \t]*$", lambda m: "\n" * m.group(0).count("\n"),
                      text, flags=re.M | re.S)
        for k, line in enumerate(text.split("\n"), 1):
            for span in SPAN.findall(line):
                m = PATHLIKE.match(span.strip())
                if not m:
                    continue
                path, rev = m.group("path"), m.group("rev")
                first = path.split("/")[0]
                if first not in top or ("/" not in path and "." not in path):
                    continue
                if (rel, path) in FOREIGN_PATHS:
                    continue
                if path in RELATIVE_PATHS and not rev:
                    if not os.path.exists(os.path.join(root, RELATIVE_PATHS[path], path)):
                        failures.append(f"{rel}:{k}: `{span}` does not exist in {RELATIVE_PATHS[path]}. Correct "
                                        f"the path, or its folder in RELATIVE_PATHS of tools/check-repo.py.")
                    continue
                if rev:
                    ok = subprocess.run(["git", "-C", root, "cat-file", "-e", f"{rev}:{path.rstrip('/')}"],
                                        capture_output=True).returncode == 0
                    if not ok:
                        failures.append(f"{rel}:{k}: `{span}` is not in git history. Name the commit that holds it.")
                elif not os.path.exists(os.path.join(root, path)):
                    failures.append(f"{rel}:{k}: `{span}` does not exist. Correct the path, or, for a deleted "
                                    f"file, write `<commit>:{path}` with a commit that has it.")
    return failures + check_citations(root)


LOCAL_CITATION = re.compile(r"references/papers/|\.tex:\d")


def check_citations(root: str) -> list[str]:
    """No citation in the Lean files of GLCinLean/ and GLCinLean.lean, or in a `source` field of
    plans/ and plans-proof/, names a git-ignored paper file or a TeX line, which a reader cannot
    open."""
    failures = []
    why = ("cites a local paper file or a TeX line. Cite the paper's key, its identifier of "
           "docs/references.bib and its own numbering (prompts/guide-lean.md).")
    for rel in lean_files(root, "GLCinLean") + ["GLCinLean.lean"]:
        path = os.path.join(root, rel)
        if os.path.exists(path):
            for k, line in enumerate(open(path, encoding="utf-8").read().split("\n"), 1):
                if LOCAL_CITATION.search(line):
                    failures.append(f"{rel}:{k}: {why}")
    for rel in tracked_files(root):
        if rel.startswith("plans") and rel.endswith(".toml") and os.path.isfile(os.path.join(root, rel)):
            for k, line in enumerate(open(os.path.join(root, rel), encoding="utf-8").read().split("\n"), 1):
                if re.match(r"\s*source\s*=", line) and LOCAL_CITATION.search(line):
                    failures.append(f"{rel}:{k}: the `source` field {why}")
    return failures


# --- formalization --------------------------------------------------------------------------------

def schema_keys(schema: dict, defs: dict) -> tuple[set, dict] | None:
    """The keys that an object schema knows and their schemas, or None if the schema is not closed."""
    if "$ref" in schema:
        return schema_keys(defs[schema["$ref"].split("/")[-1]], defs)
    props, closed = {}, False
    if "properties" in schema:
        props.update(schema["properties"])
        closed = True
    for key in ("allOf", "anyOf", "oneOf"):
        for sub in schema.get(key, []):
            r = schema_keys(sub, defs)
            if r:
                props.update(r[1])
                closed = True
    if schema.get("additionalProperties") not in (None, False) or schema.get("patternProperties"):
        return None
    return (set(props), props) if closed else None


def unknown_keys(value, schema: dict, defs: dict, where: str) -> list[str]:
    found = []
    if isinstance(value, dict):
        r = schema_keys(schema, defs)
        if r:
            for k, v in value.items():
                if k not in r[0]:
                    found.append(f"formalization.yaml: the key `{where}{k}` is not in the schema. "
                                 f"Correct its spelling, or remove it.")
                else:
                    found += unknown_keys(v, r[1][k], defs, f"{where}{k}.")
    elif isinstance(value, list):
        items = schema.get("items")
        if isinstance(items, dict):
            for i, v in enumerate(value):
                found += unknown_keys(v, items, defs, f"{where}[{i}].")
    return found


def check_formalization(root: str, declarations: str | None) -> list[str]:
    import json
    import yaml
    import jsonschema

    schema = json.load(open(os.path.join(root, "tools/formalization-v0.4.schema.json"), encoding="utf-8"))
    data = yaml.safe_load(open(os.path.join(root, "formalization.yaml"), encoding="utf-8"))
    failures = []
    validator = jsonschema.validators.validator_for(schema)(schema)
    for err in sorted(validator.iter_errors(data), key=lambda e: list(e.absolute_path)):
        where = ".".join(str(p) for p in err.absolute_path) or "(top)"
        failures.append(f"formalization.yaml: `{where}`: {err.message}. Correct it as "
                        f"tools/formalization-v0.4.schema.json says.")
    failures += unknown_keys(data, schema, schema.get("definitions", schema.get("$defs", {})), "")
    if declarations is None:
        return failures
    out = {}
    for line in open(declarations, encoding="utf-8"):
        if ": " in line:
            k, v = line.rstrip("\n").split(": ", 1)
            out[k] = v
    need = ["main-theorem", "sorry-declarations", "sorry-definitions", "axioms-used", "main-theorem-axioms",
            "statement-placeholders"]
    if any(k not in out for k in need):
        return failures + [f"{declarations}: the output of tools/check-declarations.lean lacks one of {need}."]
    status = data.get("status", {})
    if set(status.get("axioms", [])) != set(out["axioms-used"].split()):
        failures.append(f"formalization.yaml: `status.axioms` is {status.get('axioms')}, but the declarations "
                        f"use {out['axioms-used'].split()}. Write the axioms that the declaration check prints.")
    mains = [r for r in status.get("main_results", []) if r.get("declaration") == out["main-theorem"]]
    if not mains:
        failures.append(f"formalization.yaml: no entry of `status.main_results` names {out['main-theorem']}, "
                        f"the main theorem of tools/check-declarations.lean. Make the two agree.")
    for r in mains:
        if set(r.get("axioms", [])) != set(out["main-theorem-axioms"].split()):
            failures.append(f"formalization.yaml: the main result's `axioms` are {r.get('axioms')}, but the main "
                            f"theorem uses {out['main-theorem-axioms'].split()}. Write those.")
    for key, name in (("sorry_count", "sorry-declarations"), ("sorry_in_definitions", "sorry-definitions")):
        if status.get(key) != int(out[name]):
            failures.append(f"formalization.yaml: `status.{key}` is {status.get(key)}, but the declaration check "
                            f"counts {out[name]}. Write {out[name]}.")
    failures += check_alignment(root, data, out)
    return failures


def check_alignment(root: str, data: dict, out: dict) -> list[str]:
    """`alignment.statements` lists each node of the statement's plan, in the plan's order, with its source,
    the file of its module and its status: `in-progress` for the main theorem, whose proof is `sorry`,
    `placeholder` for a placeholder, and `formalized` otherwise."""
    import tomllib

    placeholders = set(out["statement-placeholders"].split())
    want = []
    plan_dir = os.path.join(root, "plans/GLCinLean/Statement")
    for name in sorted(os.listdir(plan_dir)) if os.path.isdir(plan_dir) else []:
        if not name.endswith(".toml"):
            continue
        plan = tomllib.load(open(os.path.join(plan_dir, name), "rb"))
        for node in plan.get("node", []):
            status = ("in-progress" if node["id"] == out["main-theorem"]
                      else "placeholder" if node["id"] in placeholders else "formalized")
            want.append({"source": node.get("source", ""), "lean": node["id"],
                         "module": f"GLCinLean/Statement/{name[:-len('.toml')]}.lean", "status": status})
    unplanned = sorted(placeholders - {e["lean"] for e in want})
    if unplanned:
        return [f"plans/GLCinLean/Statement/ has no node for the placeholders {', '.join(unplanned)}. Add their nodes."]
    alignment = data.get("alignment")
    have = alignment.get("statements") if isinstance(alignment, dict) else None
    keys = ("source", "lean", "module", "status")
    if isinstance(have, list) and all(isinstance(e, dict) for e in have) and \
            [{k: e.get(k) for k in keys} for e in have] == want:
        return []
    lines = []
    for e in want:
        lines.append(f'    - source: "{e["source"]}"')
        lines += [f'      {k}: "{e[k]}"' for k in keys[1:]]
    return ["formalization.yaml: `alignment.statements` does not list the nodes of plans/GLCinLean/Statement/ "
            "with their source, module and status. Write these entries, in this order (a `note` may follow "
            "an entry):\n" + "\n".join(lines)]


# --- roles ---------------------------------------------------------------------------------------

def check_roles(root: str) -> list[str]:
    """Compare the table "Roles" with the role files, `.codex/config.toml` and the worker script."""
    import tomllib

    def read(path: str) -> str:
        return open(os.path.join(root, path), encoding="utf-8").read()

    def claude(role: str) -> tuple:
        front = read(f".claude/agents/{role}.md").split("---")[1]
        return tuple(re.search(rf"(?m)^{key}: (\S+)$", front)[1] for key in ("model", "effort"))

    def codex(path: str) -> tuple:
        data = tomllib.loads(read(path))
        return data.get("model"), data.get("model_reasoning_effort")

    def second_checker() -> tuple:
        command = r"`codex exec -m (\S+) -c model_reasoning_effort=(\S+) -c service_tier=default "
        m = re.search(command, read("prompts/task-change.md"))
        return m.groups() if m else ("no model", "with no command that has the standard speed")

    def second_checker_claude() -> tuple:
        m = re.search(r"`claude -p --model (\S+) --effort (\S+) ", read("prompts/task-change.md"))
        return m.groups() if m else ("no model", "with no command")

    def worker(model: str, effort: str) -> tuple:
        text = read("tools/deploy-worker-targets.py")
        return tuple(re.search(rf'(?m)^{name} = "([^"]+)"$', text)[1] for name in (model, effort))

    files = {"Session": (None, codex(".codex/config.toml")),
             "Second checker": (second_checker(), second_checker_claude()),
             "Author workers": (worker("CLAUDE_MODEL", "CLAUDE_EFFORT"), worker("CODEX_MODEL", "CODEX_EFFORT")),
             "Follow-up workers": (worker("CLAUDE_MODEL", "FOLLOWUP_CLAUDE_EFFORT"), worker("CODEX_MODEL", "CODEX_EFFORT"))}
    for role in ("planner", "writer", "checker", "blind-reader", "searcher"):
        files[role.capitalize().replace("-", " ")] = (claude(role), codex(f".codex/agents/{role}.toml"))
    table = {}
    for line in read("prompts/task-session.md").splitlines():
        cells = [cell.strip() for cell in line.split("|")]
        if len(cells) == 6:
            table[cells[1]] = cells[2:4]
    failures = []
    for role, pairs in files.items():
        for column, pair, cell in zip(("On Claude Code", "On Codex"), pairs, table.get(role, ("", ""))):
            if pair and cell != f"`{pair[0]}`, {pair[1]}":
                failures.append(f"prompts/task-session.md: the table \"Roles\" gives {role}, {column}: {cell or 'nothing'}, "
                                f"but its file sets `{pair[0]}`, {pair[1]}. Make them the same.")
    for name in ["config.toml"] + [f"agents/{n}" for n in sorted(os.listdir(os.path.join(root, ".codex/agents")))
                                   if n.endswith(".toml")]:
        tier = tomllib.loads(read(f".codex/{name}")).get("service_tier")
        if tier != "default" and (tier or name == "config.toml"):
            failures.append(f".codex/{name}: `service_tier` is {tier}. Write \"default\": Codex never runs in Fast mode.")
    return failures


# --- warnings -------------------------------------------------------------------------------------

def check_warnings(root: str, log: str) -> list[str]:
    failures, sorry_seen = [], 0
    for line in open(log, encoding="utf-8", errors="replace"):
        m = re.match(r"^warning: ([^:\s]+\.lean):(\d+):(\d+): (.*)", line.rstrip("\n"))
        # A file of this repository, tracked or new; the packages under .lake/ are not ours.
        if not m or m.group(1).startswith(".lake/") or not os.path.isfile(os.path.join(root, m.group(1))):
            continue
        path, msg = m.group(1), m.group(4)
        if path == "GLCinLean/Statement/Conjecture.lean" and msg == "declaration uses `sorry`" and sorry_seen == 0:
            sorry_seen += 1
            continue
        failures.append(f"{path}:{m.group(2)}: {msg} (a warning). Fix it: the requirements allow no warning except "
                        f"the `sorry` of the main theorem.")
    return failures


# --- cycles ---------------------------------------------------------------------------------------


def check_cycles(root: str) -> list[str]:
    import tomllib
    nodes = {}
    for d, _, fs in os.walk(os.path.join(root, "plans")):
        for f in fs:
            if f.endswith(".toml"):
                p = os.path.relpath(os.path.join(d, f), root)
                for n in tomllib.load(open(os.path.join(root, p), "rb")).get("node", []):
                    nodes[n["id"]] = (p, n.get("deps", []))
    graph = {p: set() for p, _ in nodes.values()}
    for p, deps in nodes.values():
        graph[p].update(nodes[d][0] for d in deps if d in nodes and nodes[d][0] != p)

    def reach(f):
        seen, todo = set(), list(graph[f])
        while todo:
            v = todo.pop()
            if v not in seen:
                seen.add(v)
                todo.extend(graph[v])
        return seen

    r = {f: reach(f) for f in graph}
    groups = sorted({tuple(sorted(g for g in r if f in r[g] and g in r[f])) for f in r if f in r[f]})
    out = []
    for group in groups:
        edges = [f"{i} -> {d}" for i, (p, deps) in sorted(nodes.items()) for d in deps
                 if p in group and d in nodes and nodes[d][0] in group and nodes[d][0] != p]
        out.append(f"cycle: {', '.join(group)}: remove one of the dependencies {'; '.join(edges)}")
    return out


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--root", default=".")
    ap.add_argument("check", choices=["source", "hidden", "imports", "paths", "roles", "cycles", "formalization", "warnings"])
    ap.add_argument("arg", nargs="?")
    a = ap.parse_args()
    root = os.path.abspath(a.root)
    if a.check == "warnings" and not a.arg:
        ap.error("warnings needs the build log")
    failures = {
        "source": lambda: check_source(root),
        "hidden": lambda: check_hidden(root),
        "imports": lambda: check_imports(root),
        "paths": lambda: check_paths(root),
        "roles": lambda: check_roles(root),
        "cycles": lambda: check_cycles(root),
        "formalization": lambda: check_formalization(root, a.arg),
        "warnings": lambda: check_warnings(root, a.arg),
    }[a.check]()
    for f in failures:
        print(f)
    if not failures:
        print(f"{a.check}: no failure")
    return 1 if failures else 0


if __name__ == "__main__":
    sys.exit(main())
