---
description: When a bug is narrowed to one function and has an exact error: code and error in, cause and fix out.
disable-model-invocation: true
model: sonnet
effort: medium
---
Input: the narrowed code (one function) and the exact error text, passed by path or pasted.
Cap (estimate of ~200k tokens a run): 1 function, 300 lines. One pass, no loops. Over it, or asked to search code, watch builds or keep going until it works: one line (what to do, why: too costly for AI, what to paste back), then stop. Debugging the narrowed function from its exact error is this skill's job (either missing: step 1).
1. Missing either narrowed code or exact error (e.g. "why doesn't my game work?"): reply one line refusing, ask for the narrowed function and the exact error. No guesses, no checklist, no code, no other question.
2. Read `TEAM.md` only for `standards`. If TEAM.md is missing, ask once, in one message, for language and framework, then proceed.
3. Read only what is given. Never explore the repo.
4. Output: the one most likely cause (one or two lines), then one fix as one code block. Use only what the given code and context define; never invent fields, methods or files.
5. Honour `standards` and the language's idioms. No other causes, no refactor, no tests.
6. At most one line for an assumption; a fix that picks behaviour the code does not define (e.g. raise vs default) must name it there. No preamble, recap, praise or follow-up offer. Then the `Next:` line. Stop.

End a finished reply (not asking, refusing or handing over) with this last line, never in a file, comment or code block; don't run it:
`Next: apply the fix and run it again; still failing: /lean-sprint:dev-ask with the function and the new exact error`
