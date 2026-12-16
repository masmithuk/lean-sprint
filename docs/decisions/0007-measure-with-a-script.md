# 0007 Measure with a script over transcripts

Status: Accepted · Date: 2026-12-16

**Context:** Need cost per role and command, reportable any time.
**Decision:** Zero-token script reads transcripts → `usage.csv` and reports. `/pm-spend` only summarises. App users log in `USAGE.md`.
**Why:** Models can't see exact token counts; self-reporting costs tokens. Hooks would break ADR 0003. Rejected: self-report, logging hooks.
**Consequences:** Accurate only with one task per session. App usage approximate.
**Revisit when:** Claude offers per-command usage natively.
