#!/usr/bin/env bash
# Tests for scripts/lint-skills.py (issue #3). Fixtures are built in temp dirs.
# Usage: tests/lint/run.sh   Exit 0 = all pass.
set -u
LINT="${LINT:-$(cd "$(dirname "$0")/../.." && pwd)/scripts/lint-skills.py}"
PASS=0; FAIL=0; T=""

new()   { T=$(mktemp -d); mkdir -p "$T/plugin/skills" "$T/plugin/.claude-plugin"; ver 1.0.0; }
ver()   { printf '{"name":"lean-sprint","version":"%s"}\n' "$1" > "$T/plugin/.claude-plugin/plugin.json"; }
skill() { mkdir -p "$T/plugin/skills/$1"; cat > "$T/plugin/skills/$1/SKILL.md"; }   # body on stdin
good()  { skill "$1" <<'S'
---
description: When a story needs criteria: story in, Given/When/Then out.
disable-model-invocation: true
model: haiku
effort: low
---
Read TEAM.md, else ask once. Output the criteria. Stop.
`Next: check them, then /lean-sprint:ba-gaps <ID>`
S
}

# check <label> <want-exit> [substring...]  (runs lint on $T, optional BASE)
check() {
  local label=$1 want=$2; shift 2
  local out got args=(--root "$T"); [ -n "${BASE:-}" ] && args+=(--base "$BASE")
  out=$(python3 "$LINT" "${args[@]}" 2>&1); got=$?
  local ok=1; [ "$got" -eq "$want" ] || ok=0
  for s in "$@"; do grep -qiF -- "$s" <<<"$out" || ok=0; done
  if [ $ok -eq 1 ]; then PASS=$((PASS+1)); echo "ok   $label"
  else FAIL=$((FAIL+1)); echo "FAIL $label (exit $got, want $want; wanted: $*)"; echo "$out" | sed 's/^/     | /'; fi
  BASE=""
}

# --- baseline ---
new; check "empty plugin/skills passes" 0
new; rmdir "$T/plugin/skills"; check "missing plugin/skills passes" 0
new; good ba-criteria; check "valid skill passes" 0

# --- disable-model-invocation ---
new; skill x <<'S'
---
description: One line.
model: haiku
effort: low
---
Body.
S
check "missing disable-model-invocation fails, names file + key" 1 "x/SKILL.md" "disable-model-invocation"
new; skill x <<'S'
---
description: One line.
disable-model-invocation: false
model: haiku
effort: low
---
Body.
S
check "disable-model-invocation: false fails" 1 "disable-model-invocation"

# --- model / effort ---
new; skill x <<'S'
---
description: One line.
disable-model-invocation: true
effort: low
---
Body.
S
check "missing model fails" 1 "x/SKILL.md" "model"
new; skill x <<'S'
---
description: One line.
disable-model-invocation: true
model: haiku
---
Body.
S
check "missing effort fails" 1 "x/SKILL.md" "effort"

# --- description ---
new; skill x <<'S'
---
disable-model-invocation: true
model: haiku
effort: low
---
Body.
S
check "missing description fails" 1 "description"
new; skill x <<'S'
---
description: >
  First line.
  Second line.
disable-model-invocation: true
model: haiku
effort: low
---
Body.
S
check "multi-line description fails" 1 "description" "one line"

# --- no subagent / loop / hook instructions ---
new; skill x <<'S'
---
description: One line.
disable-model-invocation: true
model: haiku
effort: low
---
Spawn a subagent to read each file.
S
check "subagent instruction fails" 1 "x/SKILL.md" "subagent"
new; skill x <<'S'
---
description: One line.
disable-model-invocation: true
model: haiku
effort: low
---
Keep fixing until all tests pass.
S
check "loop instruction fails" 1 "loop"
new; skill x <<'S'
---
description: One line.
disable-model-invocation: true
model: haiku
effort: low
hooks:
  PostToolUse: run.sh
---
Body.
S
check "hook in frontmatter fails" 1 "hook"
new; skill x <<'S'
---
description: One line.
disable-model-invocation: true
model: haiku
effort: low
---
Never use subagents. One output, then stop.
`Next: x`
S
check "negated mention of subagents passes" 0

# --- GitHub access is `gh api` REST only (#64: GraphQL is blocked in app sessions) ---
for cmd in "gh issue list" "gh issue view <n>" "gh pr create" "gh api graphql"; do
  new; skill x <<S
---
description: One line.
disable-model-invocation: true
model: haiku
effort: low
---
Run \`$cmd\`.
S
  check "'$cmd' fails" 1 "x/SKILL.md" "gh api REST only"
done
new; skill x <<'S'
---
description: One line.
disable-model-invocation: true
model: haiku
effort: low
---
Never run `gh issue list`.
S
check "negated 'gh issue' still fails" 1 "gh api REST only"
new; skill x <<'S'
---
description: One line.
disable-model-invocation: true
model: haiku
effort: low
---
Run `gh api 'repos/{owner}/{repo}/issues'`.
`Next: x`
S
check "gh api REST passes" 0

# --- all problems reported, not just the first ---
new; skill x <<'S'
---
model: haiku
---
Spawn a subagent.
S
check "reports every problem" 1 "disable-model-invocation" "effort" "description" "subagent"
new; good a; skill b <<'S'
---
description: One line.
S
check "bad skill fails even with a good one present" 1 "b/SKILL.md"

# --- command name unchanged, or version bumped (--base = previous tree) ---
base_with() { B=$(mktemp -d); mkdir -p "$B/plugin/skills/$1" "$B/plugin/.claude-plugin"
  cp "$T/plugin/skills/$1/SKILL.md" "$B/plugin/skills/$1/" 2>/dev/null
  printf '{"name":"lean-sprint","version":"%s"}\n' "$2" > "$B/plugin/.claude-plugin/plugin.json"; }
new; good ba-criteria; base_with ba-criteria 1.0.0; BASE=$B
check "name unchanged passes" 0
new; good ba-criteria; base_with ba-criteria 1.0.0; rm -r "$T/plugin/skills/ba-criteria"; good ba-gherkin; BASE=$B
check "rename without bump fails" 1 "ba-criteria" "major"
new; good ba-criteria; base_with ba-criteria 1.0.0; rm -r "$T/plugin/skills/ba-criteria"; good ba-gherkin; ver 1.1.0; BASE=$B
check "rename with minor bump fails" 1 "ba-criteria" "major"
new; good ba-criteria; base_with ba-criteria 1.0.0; rm -r "$T/plugin/skills/ba-criteria"; good ba-gherkin; ver 2.0.0; BASE=$B
check "rename with major bump passes" 0
new; good ba-criteria; base_with ba-criteria 1.0.0; rm -r "$T/plugin/skills/ba-criteria"; BASE=$B
check "removed skill without bump fails" 1 "ba-criteria"
new; good ba-criteria; good ba-gaps; base_with ba-criteria 1.0.0; BASE=$B
check "added skill without bump passes" 0
new; good ba-criteria; BASE=$(mktemp -d)
check "base with no plugin (first release) passes" 0

# --- ADR numbers are unique (#79) ---
adr() { mkdir -p "$T/docs/decisions"; echo "# $1" > "$T/docs/decisions/$1.md"; }
new; adr 0001-a; adr 0002-b; adr TEMPLATE; check "distinct ADR numbers pass" 0
new; adr 0020-a; adr 0020-b; check "duplicate ADR number fails, names both" 1 "0020-a.md" "0020-b.md"

# --- every skill ends with a Next: line (#79) ---
next_case() { new; skill x <<S
---
description: One line.
disable-model-invocation: true
model: haiku
effort: low
---
$1
S
}
next_case 'Output the criteria. Stop.'; check "no Next: line fails" 1 "x/SKILL.md" "Next:"
next_case 'Over 15: one line, `Not done: <IDs>. Next: /x <IDs>`.'; check "only the Not done line's Next: fails" 1 "Next:"
next_case 'Next: run it.'; check "plain Next: line passes" 0
next_case '`Next: run it.`'; check "backticked Next: line passes" 0

# --- printed Next: commands carry the plugin prefix (#93) ---
next_case '`Next: check them, then /ba-gaps <ID>`'; check "unprefixed Next: command fails" 1 "x/SKILL.md" "/ba-gaps" "/lean-sprint:"
next_case '`Next: /lean-sprint:dev-ask; solo: /dev-plan <ID>`'; check "second command unprefixed fails" 1 "/dev-plan"
next_case 'Over 15: `Not done: <IDs>. Next: /x <IDs>`.
`Next: run it.`'; check "unprefixed Not done Next: fails" 1 "/x"
next_case '`Next: compile/run, then /lean-sprint:qa-cases <ID>`'; check "prefixed command and a/b pass" 0

echo; echo "$PASS passed, $FAIL failed"; [ $FAIL -eq 0 ]
