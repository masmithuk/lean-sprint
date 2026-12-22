# 0020 Skills ask basic questions from fixed lists

Status: Accepted · Date: 2026-12-22

**Context:** `/ba-criteria` found gaps only in rules it was given; `/design-handoff` wrote "None" for unstated feedback (#66).
**Decision:** `/ba-criteria` checks each story against a short fixed list (rules) and adds gaps. `/design-handoff` ends with Questions (seen and heard). Questions only, only if the answer changes the build, never one already answered or "not yet".
**Why:** cheap on `haiku`; rejected open-ended "find anything missing" (noisy, costlier).
**Consequences:** fewer silent assumptions; slightly longer output; list may miss story-specific gaps.
**Revisit when:** a basic question is still missed, or lists mostly get ignored.
