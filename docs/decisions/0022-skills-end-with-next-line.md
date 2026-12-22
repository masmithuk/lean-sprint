# 0022 A finished skill ends with one Next line

Status: Accepted · Date: 2026-12-22 · Keeps 0003; refines 0018

**Context:** After a skill finished, people didn't know the next step (#79), or when to estimate.
**Decision:** The last line of a finished reply is `Next: <what you do>, then <command with the real ID or file>`, fixed text per skill (rules: SKILL-CONVENTIONS). Human steps come first and say what to bring back. Estimation (devs, points; optional solo) is in `/design-handoff`'s line.
**Why:** Costs almost nothing. Rejected: running the next skill (0003); copying the table into WORKFLOW.md (two sources); detecting team or solo (unreliable, so the line gives both).
**Consequences:** A first-15 reply's `Not done: … Next: …` is its only Next line. `/dev-plan`'s confirm line is now its Next line. Lint fails a `SKILL.md` without one.
**Revisit when:** People ignore the line, or a skill's next step depends on more than one line can say.
