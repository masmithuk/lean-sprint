# 0002 Humans own context-heavy work; AI does bounded tasks at handoffs

Status: Accepted · Date: 2026-12-16

**Context:** Cost rises from discovery to build to test.
**Decision:** Each role hands sharp inputs on. AI does short text tasks. Devs choose approach and files, run builds, paste back failures only.
**Why:** Vague inputs make later sessions spend tokens guessing. Precise criteria are the cheapest saving, so the BA matters most.
**Consequences:** Needs discipline and `/handoff`. Devs carry the cost rules.
**Revisit when:** `/pm-spend` shows spend where we didn't expect it.
