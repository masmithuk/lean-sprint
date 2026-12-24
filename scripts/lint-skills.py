#!/usr/bin/env python3
"""Skill lint (issue #3). 0 tokens. Usage: lint-skills.py [--root DIR] [--base DIR]

--root: repo root holding plugin/ (default: cwd)
--base: previous tree, to check command names against (optional)
Exit 0 = clean, 1 = problems (all listed), 2 = bad usage.
"""
import argparse, json, re, sys
from pathlib import Path

NEG = re.compile(r"\b(no|never|not|don't|dont|without|avoid)\b", re.I)
BANNED = {
    "subagent": re.compile(r"\b(sub-?agents?|task tool|agent tool)\b", re.I),
    "loop": re.compile(
        r"\b(keep (fixing|going|trying|iterating)|repeat(ing)? (until|the)|loops?\b|looping|iterate"
        r"|until (all |the |it |they )?(tests? )?(pass(es)?|green|done|fixed|clean))", re.I),
    "hook": re.compile(r"\b(hooks?|PreToolUse|PostToolUse|SessionStart)\b", re.I),
}
# GraphQL-backed gh commands fail in app sessions (#64). Matched anywhere, negated or not.
GRAPHQL = re.compile(r"\bgh\s+(issue|pr|api\s+graphql)\b")
# Each skill ends its reply with a next step (#79); a mid-line `Next:` does not count.
NEXT = re.compile(r"^\s*`?Next: \S")
# An installed plugin's commands need the prefix (#93). Checked from `Next:` to the closing backtick.
PRINTED = re.compile(r"\bNext: [^`]*")
SHORT = re.compile(r"(?<![\w/.:<-])/(?!lean-sprint:)[a-z]+(?:-[a-z]+)*\b")
BLOCK = {">", "|", ">-", "|-", ">+", "|+"}


def split(text):
    """-> (fm_lines, body_lines, closed)"""
    lines = text.splitlines()
    if not lines or lines[0].strip() != "---":
        return [], lines, False
    for i in range(1, len(lines)):
        if lines[i].strip() == "---":
            return lines[1:i], lines[i + 1:], True
    return lines[1:], [], False


def keys(fm):
    """Top-level key -> (value, has_continuation)."""
    out, cur = {}, None
    for ln in fm:
        m = re.match(r"^([A-Za-z0-9_-]+):\s*(.*)$", ln)
        if m and not ln[0].isspace():
            cur = m.group(1)
            out[cur] = [m.group(2).strip(), False]
        elif cur and ln.strip():
            out[cur][1] = True
    return out


def banned_hits(lines):
    hits = set()
    for ln in lines:
        for name, rx in BANNED.items():
            m = rx.search(ln)
            if m and not NEG.search(ln[:m.start()]):
                hits.add(name)
    return hits


def lint_skill(path, rel):
    errs = []
    fm, body, closed = split(path.read_text(encoding="utf-8"))
    if not closed:
        errs.append("frontmatter missing or not closed with ---")
    k = keys(fm)
    if k.get("disable-model-invocation", [""])[0].lower() != "true":
        errs.append("disable-model-invocation: true required")
    for key in ("model", "effort"):
        if not k.get(key, [""])[0]:
            errs.append(f"{key} required")
    if "description" not in k or not k["description"][0]:
        errs.append("description required")
    elif k["description"][0] in BLOCK or k["description"][1]:
        errs.append("description must be one line")
    if "hooks" in k:
        errs.append("hook not allowed: hooks key in frontmatter")
    if not any(NEXT.match(ln) for ln in body):
        errs.append("a line starting `Next:` required")
    for cmd in sorted({c for ln in body for seg in PRINTED.findall(ln) for c in SHORT.findall(seg)}):
        errs.append(f"`{cmd}` in a Next: line: use /lean-sprint:{cmd[1:]}")
    for name in sorted(banned_hits(body)):
        errs.append(f"{name} instruction not allowed")
    for cmd in sorted({" ".join(m.group(0).split()) for m in GRAPHQL.finditer(path.read_text(encoding="utf-8"))}):
        errs.append(f"`{cmd}` not allowed: use gh api REST only")
    return [f"{rel}: {e}" for e in errs]


def skills(root):
    d = root / "plugin" / "skills"
    return {p.parent.name: p for p in sorted(d.glob("*/SKILL.md"))} if d.is_dir() else {}


def lint_adrs(root):
    seen = {}
    for p in sorted((root / "docs" / "decisions").glob("[0-9]*.md")):
        seen.setdefault(p.name.split("-")[0], []).append(p.name)
    return [f"docs/decisions: duplicate ADR number {n}: {', '.join(f)}" for n, f in seen.items() if len(f) > 1]


def major(root):
    try:
        v = json.loads((root / "plugin" / ".claude-plugin" / "plugin.json").read_text())["version"]
        return int(str(v).split(".")[0]), str(v)
    except (OSError, KeyError, ValueError):
        return None, None


def lint_names(root, base):
    old = skills(base)
    gone = sorted(set(old) - set(skills(root)))
    if not gone:
        return []
    bm, bv = major(base)
    if bm is None:  # no baseline version: first release
        return []
    nm, nv = major(root)
    if nm is not None and nm > bm:
        return []
    return [f"plugin/skills/{n}: command renamed or removed; needs major version bump in plugin.json "
            f"({bv} -> {nv or 'none'})" for n in gone]


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--root", default=".")
    ap.add_argument("--base")
    a = ap.parse_args()
    root = Path(a.root)
    found = skills(root)
    errs = []
    for name, p in found.items():
        errs += lint_skill(p, p.relative_to(root).as_posix())
    errs += lint_adrs(root)
    if a.base:
        errs += lint_names(root, Path(a.base))
    if errs:
        print("\n".join(errs))
        print(f"lint FAILED: {len(errs)} problem(s)")
        return 1
    print(f"lint ok ({len(found)} skills)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
