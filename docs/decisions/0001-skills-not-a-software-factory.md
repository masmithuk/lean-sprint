# 0001 Plain skills, not an agentic software factory

Status: Accepted
Date: 2026-12-16

**Context:** A first attempt at a Claude "software factory" (plan, build, review, deploy loops) used up the team's tokens quickly. Token prices are expected to rise.
**Decision:** Build a small plugin of short, human-triggered skills per role. No orchestration, loops or subagents.
**Why:** Cost is driven by many turns over large context, which agent loops maximise. Bounded tasks with a clear finish are cheap. Rejected: trimming the factory (still loop-shaped); installing existing "virtual team" plugins (agent/persona-heavy).
**Consequences:** Cheaper and predictable. Humans keep the context-heavy work. No autonomous end-to-end runs.
**Revisit when:** Measured spend is low enough, or a task has a firm stop condition and a human checkpoint.
