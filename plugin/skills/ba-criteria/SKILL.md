---
description: When a story needs acceptance criteria: story (ID or line) in, criteria out; rules from PROJECT.md or input, style from TEAM.md.
disable-model-invocation: true
model: haiku
effort: low
---
Input: a story (ID and/or line) and rules, passed or pasted; or a list of stories.
1. Read `PROJECT.md` if present: its Rules section supplies rules for stories given none. Missing: use the input only.
2. Read `TEAM.md` for `criteria style`. Missing: ask once for the style only.
3. Per story, one criterion per rule that is about it (from input or PROJECT.md Rules), in that style. One condition, one action, one outcome each. Exact values and role names as given.
4. A story with no rule about it: write only the happy path from the story.
5. Never invent rules, values, errors or standards. Gaps are for `/ba-gaps`.
6. A list: one block per story, headed by its ID, in input order. A story with no ID: headed by its line.
7. Ask nothing PROJECT.md or the input covers. Output the criteria only. No preamble, recap or follow-up. Stop.
