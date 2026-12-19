# 0012 Stop and ask when a cheaper model would do

Status: Accepted · Date: 2026-12-19 · Supersedes 0011

**Context:** 0011 only mentioned a cheaper model and carried on, so the cost was spent before the user could act.
**Decision:** Claude stops before starting, names the cheaper model or effort, and asks: continue or switch.
**Why:** The saving only happens if the user switches before the work. Same pattern as the expensive-task warning (ADR 0010).
**Consequences:** One extra confirmation on some tasks. Claude can't switch itself; the user runs `/model` or picks in the app.
**Revisit when:** Confirmations become noise, e.g. most answers are "continue".
