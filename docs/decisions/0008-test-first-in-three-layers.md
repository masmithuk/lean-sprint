# 0008 Test first, in three layers

Status: Accepted
Date: 2026-12-16

**Context:** Skills and scripts will change; we need to know they still work and nothing breaks. AI output varies, so classic unit tests can't cover skills.
**Decision:** Script unit tests and skill lint (zero tokens, every push); skill evals with assertion checks (cheap model, capped, only on change). Cases written before code. Public interface versioned.
**Why:** Most protection for no tokens. Rejected: AI-judged evals (costly, noisy); no skill testing (silent regressions and cost creep).
**Consequences:** Small upfront work per skill. Evals cost a little each change.
**Revisit when:** Eval spend shows up as significant in `/pm-spend`.
