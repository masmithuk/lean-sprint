---
description: When criteria need test cases: acceptance criteria in, test cases out.
disable-model-invocation: true
model: haiku
effort: low
---
Input: the acceptance criteria, passed or pasted.
Cap (estimate of ~200k tokens a run): criteria for 15 stories. One pass, no loops. Over 15: do the first 15, then one line (the exception to step 6): `Not done: <IDs>. Next: /lean-sprint:qa-cases <their criteria>`. Asked to debug, search code or watch builds: one line (what to do, why: too costly for AI, what to paste back), then stop.
1. No criteria given: reply with one line asking for them. Write nothing else. Stop.
2. Read `TEAM.md` for `tracker` (case format). Missing: ask once, one line, for the format only.
3. One or more cases per criterion. Each: id, title, numbered steps, one expected result.
4. Exact values and role names as given. Add a negative or boundary case only if a criterion implies it.
5. Never invent criteria, rules, values, error wording or standards. No test code or framework syntax.
6. Output the cases and the `Next:` line only. No preamble, recap or follow-up. Stop.

End a finished reply (not asking, refusing or handing over) with this last line, never in a file, comment or code block; don't run it. A reply with a `Not done:` line has no other `Next:` line:
`Next: run the cases by hand and note what happens, then /lean-sprint:qa-bug with your notes for any failure`
