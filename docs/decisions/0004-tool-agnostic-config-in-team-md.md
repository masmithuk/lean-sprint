# 0004 Tool-agnostic; team choices in TEAM.md

Status: Accepted · Date: 2026-12-16

**Context:** Teams differ in tracker, story format, standards.
**Decision:** Skills assume no tool. `/setup` writes `TEAM.md`; skills read it, else ask once. Per-call overrides.
**Why:** One plugin for any team. Rejected: hard-coded formats; per-tool variants.
**Consequences:** Slight extra input when `TEAM.md` is missing.
**Revisit when:** Most teams set the same values (better default).
