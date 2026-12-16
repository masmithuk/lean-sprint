# 0007 Measure cost with a script over transcripts, not with AI or hooks

Status: Accepted
Date: 2026-12-16

**Context:** We need cost per role and command, reportable at any time.
**Decision:** A zero-token script reads saved session transcripts into `usage.csv` and reports. `/pm-spend` only summarises the report. App users log manually in `USAGE.md`.
**Why:** A model can't see its exact token counts, and self-reporting costs tokens. Hooks would work but break ADR 0003. Rejected: per-skill self-report; logging hooks.
**Consequences:** Needs one-task-per-session discipline for accurate attribution. App usage is approximate.
**Revisit when:** Claude Code or the app offers per-command usage reporting natively.
