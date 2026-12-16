# 0002 Humans own context-heavy work; AI handles bounded tasks at handoffs

Status: Accepted
Date: 2026-12-16

**Context:** Cost rises left to right across the flow (discovery to build to test).
**Decision:** Each role prepares sharp inputs for the next. AI does short text-in, text-out tasks. Devs choose approach and files, run builds, and paste back only failures.
**Why:** Vague inputs make later AI sessions spend tokens guessing. Precise acceptance criteria are the cheapest saving, so the BA role matters most for cost.
**Consequences:** Needs discipline and handoff templates (`/handoff`). Spend is concentrated in dev work, so devs carry the cost rules.
**Revisit when:** `/pm-spend` shows a role is spending where we assumed it wouldn't.
