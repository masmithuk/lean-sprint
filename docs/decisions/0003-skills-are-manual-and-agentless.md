# 0003 Every skill is manual-invoke, single-task, no agents or hooks

Status: Accepted
Date: 2026-12-16

**Context:** Skill descriptions load into every session, and some skills auto-fire or start subagents.
**Decision:** All skills set `disable-model-invocation: true`, do one task then stop, and use no subagents, hooks or loops. See SKILL-CONVENTIONS.md.
**Why:** Keeps baseline context small and spend predictable. Plugin support for this flag has had bugs, so verify with `/context` after install.
**Consequences:** Users must type commands; nothing triggers automatically. Claude app users may not be able to run a skill by name, so they paste its `SKILL.md` text instead (ROLES.md).
**Revisit when:** The flag is confirmed reliable for plugins, or measured baseline cost is negligible.
