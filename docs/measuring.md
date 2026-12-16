# Measuring cost

Anyone can see cost per role and command, any time. Designed, not built (ADR 0007).

| Step | How | Tokens |
|---|---|---|
| Collect | `scripts/usage` reads Claude Code transcripts → `usage.csv` | 0 |
| Report | `scripts/usage --report [--since DATE]` → by role, command, model, most expensive sessions | 0 |
| Publish | `scripts/usage --report > docs/costs.md` each sprint and skill change | 0 |
| Write-up | `/pm-spend` summarises the report | low |

`usage.csv`: `date, user, role, command, model, input, output, cached, est_cost`, one row per session.

- Role from command prefix (`ba-`, `dev-`…). Sessions with several commands: `mixed` (hence one task per session).
- Prices in `scripts/prices.json`; update when they change.
- Claude app users: no transcripts. Log `date, command, size S/M/L` in `USAGE.md`; report estimates from typical runs.
- ROLES.md cost is the target; report flags commands whose median exceeds it.

Before building: confirm transcripts hold per-message token usage (test one session); capture a software-factory baseline if transcripts remain.
