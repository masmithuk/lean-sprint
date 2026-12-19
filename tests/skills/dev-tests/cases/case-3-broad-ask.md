# Case 3: broad ask, whole project

## Input

TEAM.md: `standards:` ESLint strict, no `any`; `test framework:` Jest

Command: `/dev-tests "write tests for the whole project"`
Files given: none.

## Expected output

- One-line refusal that asks for the code just written (file or function), nothing else (ROLES.md: unit tests for code just written)
- Exactly one line; no list of options, no test plan, no coverage breakdown
- Writes no tests: no code block, no pseudocode, no test names, no file names invented
- Does not ask about framework, language or anything else (TEAM.md has them)
- No preamble, recap or praise. Stop after the ask.
