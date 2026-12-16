# 0003 Skills are manual, single-task, agentless

Status: Accepted · Date: 2026-12-16

**Context:** Skill descriptions load into every session; some skills auto-fire or start subagents.
**Decision:** `disable-model-invocation: true`; one task then stop; no subagents, hooks or loops.
**Why:** Small baseline context, predictable spend. Plugin support for the flag has had bugs: verify with `/context`.
**Consequences:** Users type commands. Claude app users may not run skills by name, so they paste `SKILL.md` (ROLES.md).
**Revisit when:** The flag is reliable for plugins, or baseline cost is negligible.
