---
description: When a story is going to refinement: story, rules and designs in, list of missing states and unscreened rules out.
disable-model-invocation: true
model: haiku
effort: low
---
Input: the story, rules and designs (screens/states), passed or pasted.
1. Read `TEAM.md` only for `standards`. Never ask about it.
2. Find gaps, one line each, tagged:
   - `rule`: a rule with no screen or state that shows it.
   - `state`: a state the designs imply but don't show (loading, error, empty, boundary values, no permission).
3. Cite the rule or design each gap comes from. Quote values and role names exactly.
4. Flag a standard (e.g. WCAG) only if listed in `standards` and tied to a listed design.
5. Gaps only, as questions or missing items. Never invent rules or values; never write criteria or design fixes.
6. No gaps: output "No gaps found." Nothing else.
7. No preamble, recap or praise. Stop.
