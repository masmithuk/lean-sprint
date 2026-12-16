# 0008 Test first, in three layers

Status: Accepted · Date: 2026-12-16

**Context:** Skills and scripts will change. AI output varies, so unit tests can't cover skills.
**Decision:** Script tests and skill lint (0 tokens, every push); skill evals with assertions (cheap model, capped, on change). Cases before code. Public interface versioned.
**Why:** Most protection for fewest tokens. Rejected: AI-judged evals (costly, noisy); no skill tests (silent regressions, cost creep).
**Consequences:** Small upfront work per skill; evals cost a little per change.
**Revisit when:** Eval spend is significant in `/pm-spend`.
