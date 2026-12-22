# 0021 /dev-plan checks its draft once and asks about missing rules

Status: Accepted · Date: 2026-12-22 · Extends 0014; replaces its effort

**Context:** On a real story, `/dev-plan` (`sonnet`, `low`) ordered tasks well but missed flow, state and rule gaps that a stronger model's second look found. "Invent no rules" left nowhere to report a gap (#78).
**Decision:**
- One silent check of the draft against a short list in `SKILL.md`, before output. No loop.
- Missing or conflicting rules: `Questions` after the tasks, each with a suggested answer. No suggestion enters a task before the dev accepts it. On an answer: updated tasks, and which answers belong in the criteria (`/ba-criteria`).
- Reads `PROJECT.md` Rules, for conflicts only.
- `effort: medium`; model stays `sonnet`.
- No alternative plans: architecture options are `/arch-decide`'s.

**Why:** A gap found at planning costs one answer; found in play or test it costs a debug loop. The better result came from a stronger model *and* a second look, so which helped is unknown: try the cheaper one first. Rejected: a higher model; a review loop; alternative plans.
**Consequences:** A gappy story takes one more turn, on the session's model and effort (ADR 0009). Estimate stays under 50k.
**Revisit when:** The eval cases fail on `sonnet` `medium` (then raise the model), or questions are mostly noise.
