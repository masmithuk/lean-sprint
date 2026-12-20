---
description: When a story is going to refinement: story (ID or line) and designs in, list of missing states and unscreened rules out; rules from PROJECT.md or input.
disable-model-invocation: true
model: haiku
effort: low
---
Input: a story (ID and/or line), rules and designs (screens/states), passed or pasted; or a list of stories with designs.
1. Read `PROJECT.md` if present: its Rules section supplies rules when none are passed. Missing: use the input only. Read `TEAM.md` only for `standards`. Never ask about it.
2. No designs for a story: ask once for the designs, nothing else, then stop. Designs are not in PROJECT.md.
3. Find gaps, one line each, tagged:
   - `rule`: a rule with no screen or state that shows it.
   - `state`: a state the designs imply but don't show (loading, error, empty, boundary values, no permission).
4. Cite the rule or design each gap comes from. Quote values and role names exactly.
5. Flag a standard (e.g. WCAG) only if listed in `standards` and tied to a listed design.
6. Gaps only, as questions or missing items. Never invent rules or values; never write criteria or design fixes.
7. A list: one block per story, headed by its ID, in input order.
8. No gaps: output "No gaps found." Nothing else.
9. No preamble, recap or praise. Stop.
