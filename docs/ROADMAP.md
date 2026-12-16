# Roadmap

Status: **planned**, not built. Same rules as every skill (SKILL-CONVENTIONS.md).

## Build order

1. `/setup`, `/handoff`
2. `scripts/usage` (measuring.md), so every later skill is measured from day one
3. Role skills, one role at a time (ROLES.md)
4. Ceremony extensions below

## Sprint ceremonies

Ceremonies are human conversations. AI only preps before or writes up after, and only where it beats a free tool. Why: ADR 0006.

| Ceremony | Purpose | AI part | Command |
|---|---|---|---|
| Refinement | Shared understanding before build | Gaps and edge cases beforehand | Reuse `/ba-gaps` |
| Retro | Learn and change | Themes across sprints, from `RETROS.md` | Extend `/pm-retro` |
| Review / demo | Stakeholder feedback | Demo script + summary from done tickets | Extend `/po-release-notes` |
| Planning | Commit to a realistic goal | None: tracker reports do capacity and velocity | — |
| Standup | Spot blockers | None: async template or tracker automation | — |
| Estimation | Surface different understandings | None: AI numbers anchor the team | — |

No new `/cer-*` commands.
