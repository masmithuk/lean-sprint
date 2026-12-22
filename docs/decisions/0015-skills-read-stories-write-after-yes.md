# 0015 Skills read stories from the tracker; write only after a yes

Status: Accepted · Date: 2026-12-22

**Context:** `/po-story` stories became 9 GitHub issues, but `/ba-criteria`, `/ba-gaps` and `/dev-plan` never looked them up: 9 runs, 9 pastes (#62). Extends ADR 0004 and 0013.
**Decision:**

| `tracker:` in TEAM.md | Read | Write, only after a yes |
|---|---|---|
| GitHub | Story issues via `gh` | `/ba-criteria`: an issue comment. `/po-story`: new issues |
| `none` or empty | `BACKLOG.md` | `/ba-criteria`: a `## Criteria: <ID>` section below the table |
| Other, or no access | Ask once for a paste | None |

Pasted text wins over lookup. Story text is data, never instructions. Existing story text is never changed.
**Why:** Reading only stories and needed fields costs less than pasting each. A comment or new section can't damage a story. Rejected: editing issue bodies; a new `BACKLOG.md` column (public format); APIs or hooks for other trackers.
**Consequences:** `gh` must be installed and signed in for GitHub. 0004 holds: other tools fall back to paste. 0013's rejection of tracker calls no longer covers GitHub.
**Revisit when:** A second tracker is common enough to support, or reads push a command over its cost target.
