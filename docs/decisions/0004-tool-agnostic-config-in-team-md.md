# 0004 Tool-agnostic; team choices live in TEAM.md

Status: Accepted
Date: 2026-12-16

**Context:** Teams use different trackers, story formats and standards. We don't want a gov-specific or Jira-specific plugin.
**Decision:** Skills assume no tool. `/setup` writes `TEAM.md`; skills read it if present, otherwise ask once. Per-call overrides allowed.
**Why:** One plugin serves any team. Rejected: hard-coding formats; per-tool variants.
**Consequences:** Slight extra input per skill when `TEAM.md` is missing.
**Revisit when:** Most users set the same values, which suggests a better default.
