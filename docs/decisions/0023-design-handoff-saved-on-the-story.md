# 0023 The design handoff is saved on the story

Status: Accepted · Date: 2026-12-22 · Extends 0015

**Context:** `/design-handoff` repeated the criteria, and its output and answers reached `/dev-plan` only by paste (#69).
**Decision:** Output only what the criteria don't say, citing them by number. For a looked-up story, save after a yes:

| `tracker:` | Write | `/dev-plan` reads |
|---|---|---|
| GitHub | Issue comment `## Design handoff` | The latest one |
| `none` or empty | `## Handoff: <ID>` in `BACKLOG.md`, replaced on re-save | That section |
| Other | None | A paste |

**Why:** Same cheap write as criteria (0015, 0016). Rejected: a separate handoff file (a second place to look); editing old comments.
**Consequences:** Answers live in the handoff as `(answer: …)`, not in the criteria.
**Revisit when:** Handoff answers are often missing from criteria at QA.
