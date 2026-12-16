# 0001 Plain skills, not an agentic software factory

Status: Accepted · Date: 2026-12-16

**Context:** A Claude "software factory" (plan, build, review, deploy loops) used up the team's tokens fast. Prices expected to rise.
**Decision:** Short, human-triggered skills per role. No orchestration, loops or subagents.
**Why:** Cost comes from many turns over large context, which loops maximise. Rejected: trimming the factory (still loops); "virtual team" plugins (agent-heavy).
**Consequences:** Cheap, predictable. Humans keep context-heavy work. No autonomous end-to-end runs.
**Revisit when:** Measured spend is low enough, or a task has a firm stop and a human checkpoint.
