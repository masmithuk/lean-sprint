---
description: When criteria need test cases: acceptance criteria in, test cases out.
disable-model-invocation: true
model: haiku
effort: low
---
Input: the acceptance criteria, passed or pasted.
1. No criteria given: reply with one line asking for them. Write nothing else. Stop.
2. Read `TEAM.md` for `tracker` (case format). Missing: ask once, one line, for the format only.
3. One or more cases per criterion. Each: id, title, numbered steps, one expected result.
4. Exact values and role names as given. Add a negative or boundary case only if a criterion implies it.
5. Never invent criteria, rules, values, error wording or standards. No test code or framework syntax.
6. Output the cases only. No preamble, recap or follow-up. Stop.
