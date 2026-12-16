# Roadmap

Status: **planned**, not built. Same rules as every skill (SKILL-CONVENTIONS.md): manual, one task, no agents.

## Sprint ceremonies

Ceremonies are mostly human conversation. AI prepares inputs before and writes up after. It never runs the meeting or decides.

| Ceremony | Human | AI (planned command) | Cost |
|---|---|---|---|
| Backlog refinement | Discuss, split, agree scope | `/cer-refine-prep`: stories → unclear points, missing criteria, suggested splits | low |
| Estimation | Estimate as a team | `/cer-estimate-notes`: estimates + reasons → outliers to discuss. Does not estimate for the team | low |
| Sprint planning | Choose goal and commit | `/cer-plan-prep`: velocity, capacity, ranked backlog → draft goal, risks, overload check | low |
| Daily standup | Talk | `/cer-standup`: async updates pasted in → blockers and who needs whom | low |
| Sprint review / demo | Demo, gather feedback | `/cer-review`: done items → demo script and stakeholder summary | low |
| Retro | Discuss, choose actions | `/pm-retro` (in ROLES.md) and `/pm-spend` | low |

Owner: PM / Scrum Master. Non-technical friendly: paste in, copy out.

## Open questions

- Standup is short and frequent. Is the saving worth a command, or a pasted template?
- Does `/cer-estimate-notes` risk anchoring the team? Test before building.
- Should `/cer-*` live in the same plugin or a separate `lean-sprint-ceremonies`? Record as an ADR when decided.

## Build order

1. `/setup`, `/handoff`
2. Role skills, one role at a time (ROLES.md)
3. Ceremony skills, starting with refinement and retro prep
