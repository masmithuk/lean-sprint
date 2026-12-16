# Measuring cost

Goal: anyone can see what each role and command costs, at any time. Status: **designed, not built.** Why this way: ADR 0007.

## How

| Step | Tool | Tokens |
|---|---|---|
| 1. Collect | `scripts/usage` reads Claude Code's saved session transcripts → `usage.csv` | 0 |
| 2. Report any time | `scripts/usage --report [--since DATE]` → cost by role, command, model; top 5 sessions | 0 |
| 3. Sprint write-up | `/pm-spend` reads the report → what was expensive, was it worth it | low |

`usage.csv`, one row per session: `date, user, role, command, model, input, output, cached, est_cost`.

- Role comes from the command prefix (`ba-`, `dev-`, …).
- Prices live in `scripts/prices.json`, not in the script. Update when prices change.
- Accurate per command only if people run **one task per session** (WORKFLOW rule 1). Mixed sessions are reported as `mixed`.

## Claude app users

No transcripts to read. Add one line per use to `USAGE.md`: `date, command, input size (S/M/L)`. The report counts these, sized by typical run cost.

## Targets

The **Cost** column in ROLES.md is a target (low/med). The report flags any command whose measured median is above its target.

## Before building

- Check the current transcript format records per-message token usage. Test on one real session.
- Capture a baseline from the old software-factory sessions if any transcripts remain.
