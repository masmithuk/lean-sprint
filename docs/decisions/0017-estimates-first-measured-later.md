# 0017 Estimates first, measured later

Status: Accepted · Date: 2026-12-22 · Extends 0007

**Context:** No usage data yet (#2). The plugin must limit cost now. Skills can't see token use; installed skills can't read `docs/`.
**Decision:**
- Ship guessed costs, marked `estimate`, in `scripts/estimates.csv`; the #2 script reads it. A command's estimate becomes `measured (n runs)` once its median is steady (n set in #2).
- Hand-over limit about 200k tokens a run (estimate); owner can change it.
- Each SKILL.md carries the limit as one line: an input cap and no loops. Over it, or a debug loop, code search or build watching: one-line hand-over.

**Why:** Works out of the box. Rejected: waiting for data; token budgets in skills (they can't count).
**Consequences:** Caps may be too tight or loose until measured. Changing the limit means editing each cap.
**Revisit when:** #2 has steady medians.
