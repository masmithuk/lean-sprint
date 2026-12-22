# 0025 The dev plan is saved on the story

Status: Accepted · Date: 2026-12-22 · Extends 0015, 0024

**Context:** `/dev-plan` output lived only in the chat: tasks, progress and decisions were lost (#81).
**Decision:** For a looked-up story, once the dev confirms the list, ask once to save: `Owner` line (`dev`), tick-box tasks with the full `/dev-task` command, `Decisions`.

| `tracker:` | Write |
|---|---|
| GitHub | New issue comment `## Dev plan`; the latest wins |
| `none` or empty | `## Plan: <ID>` in `BACKLOG.md`, replaced on re-save |
| Other | None: output to paste |

| Decision | Saved in |
|---|---|
| Rule or behaviour | Criteria, via `/ba-criteria` |
| Expensive to change, affects many stories | `ARCHITECTURE.md`, via `/arch-decide` |
| Only this story's build | The plan's `Decisions`: decision, why, who |

The dev ticks a task after checking it; `/dev-task` never does: a tick means a person checked it.

**Why:** Tasks are one function each, so issues per task would swamp the board (14 on the first real story). A task needing its own person, or over a day: a sub-issue, made by hand and linked in the plan. Rejected: asking to save before the list is confirmed.
**Consequences:** Confirming and saving take extra turns, on the session's model and effort (ADR 0009). A re-plan starts unticked and holds only the decisions the session knows.
**Revisit when:** Ticks or decisions are often lost on re-plan.
