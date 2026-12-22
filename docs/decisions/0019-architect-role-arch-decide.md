# 0019 Architect role and /arch-decide

Status: Accepted · Date: 2026-12-22 · Extends 0014, 0016

**Context:** Nobody made the high-level technical decisions before dev, so `/dev-plan` made them by accident, story by story (#68).
**Decision:** New Architect role (architect or tech lead; solo: you) with `/arch-decide`, `model: sonnet`, `effort: medium`. Run once, after criteria and sketches, before the first `/dev-plan`; again only when a story would change a decision.

| AI | Human |
|---|---|
| Lists expensive-to-change decisions: options, suggestion, why, cost to change | Chooses |
| Writes `ARCHITECTURE.md` after the choice, one line per decision; undecided = `OPEN` | Prototypes or measures when uncertain |
| Flags a conflicting story | Reports what existing code already decides |

`/dev-plan` and `/dev-task` read `ARCHITECTURE.md` if present; a conflict is one line, then stop. Its `Folders:` line gives `/dev-plan` somewhere to plan `(new file)` tasks in a project with no source files.
**Why:** A short table costs little; late changes cost a lot. Rejected: AI reading the codebase (cost); AI choosing; `/dev-plan` deciding per story.
**Consequences:** One more step before the first plan. Projects without `ARCHITECTURE.md` work as before. Decisions are only as good as the stories and what the dev reports.
**Revisit when:** Evals show weak tables, or conflicts are missed or falsely raised.
