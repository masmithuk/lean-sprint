# 0010 Warn before expensive tasks, in every session

Status: Accepted · Date: 2026-12-19

**Context:** Expensive patterns (debug loops, exploration, multi-agent) happen outside lean-sprint commands too.
**Decision:** One standard rule (docs/cost-guard.md) set at every level: app instructions, user and managed `CLAUDE.md`. Claude warns, suggests a cheaper split, waits for confirmation. For debugging, the human narrows to the failing function first.
**Why:** Cheapest fix is not starting the expensive task. Instructions cost a few tokens per session. Rejected for now: hooks (ADR 0003; revisit if instructions are ignored).
**Consequences:** One extra confirmation on big tasks. Must be set per person/machine unless IT deploys it.
**Revisit when:** `/pm-spend` shows expensive sessions still happening without a warning.
