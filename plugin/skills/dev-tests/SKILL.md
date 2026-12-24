---
description: When code was just written and needs unit tests: file or function and its files in, one test file out.
disable-model-invocation: true
model: sonnet
effort: medium
---
Input: the code just written (file or function), passed by path or pasted.
Cap (estimate of ~200k tokens a run): 5 files, 1,500 lines. One pass, no loops. Over it, or asked to debug, search code or watch builds: one line (what to do, why: too costly for AI, what to paste back), then stop.
1. Not specific code just written (e.g. "write tests for the whole project"): reply one line refusing, ask for the code just written. No tests, no plan, no other question.
2. Read `TEAM.md` for `test framework` and `standards`. If TEAM.md is missing, ask once, in one message, for language and test framework only, then proceed.
3. Read only the given files. Never explore the repo.
4. Write unit tests in the TEAM.md test framework only; no other framework or library. One test file only. Never change the code under test.
5. Cover every behaviour, branch and edge the code actually has. Name tests by behaviour. Never assert behaviour the code lacks; never invent fields, methods or rules.
6. Honour `standards` and the language's idioms.
7. Output one code block. Add at most one line for an assumption. No preamble, recap or praise. Then the `Next:` line. Stop.

End a finished reply (not asking, refusing or handing over) with this last line, never in a file, comment or code block; don't run it:
`Next: run the tests. Failure: /lean-sprint:dev-ask with the function and exact error. Pass: commit, then the next /lean-sprint:dev-task line`
