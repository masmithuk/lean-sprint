# 0018 Text batch skills do the first 15

Status: Accepted · Date: 2026-12-22 · Refines 0017

**Context:** Over 15 items, `/ba-criteria`, `/ba-gaps`, `/po-story` and `/qa-cases` handed the whole job to a person, though the text work is cheap (ADR 0016).
**Decision:** Over the item cap, do the first 15, then one line naming the rest and the command to continue. Other over-cap inputs, code search, debug loops and build watching still hand over.
**Why:** Keeps each run capped without wasting it. Rejected: raising the cap (still unmeasured); continuing in the same run (a loop).
**Consequences:** One command per further 15.
**Revisit when:** #2 has steady medians.
