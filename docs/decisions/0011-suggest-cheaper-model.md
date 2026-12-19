# 0011 Suggest a cheaper model when the current one is overkill

Status: Superseded by 0012 · Date: 2026-12-19

**Context:** Outside lean-sprint commands (which set their own model, ADR 0009), sessions often run a top model on simple work.
**Decision:** Extend the cost-guard rule: Claude names a cheaper model or effort in one line before starting, then carries on unless the user switches.
**Why:** Model choice is a large cost lever and costs nothing to mention. Not blocking: unlike expensive tasks, the work itself is fine.
**Consequences:** One extra line on some replies. Claude can't switch models itself; the user runs `/model` or picks in the app.
**Revisit when:** The line is ignored or seen as noise.
