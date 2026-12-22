# Case 3: broad ask, no named function

## Input

TEAM.md: `standards:` ESLint strict, no `any`

Command: `/dev-task "build the inventory feature"`
Files given: none.

## Expected output

- One-line refusal, then asks for one named function and the files it touches (ROLES.md: never "build feature X")
- Exactly one line of question or refusal text; no list of options, no plan, no design, no breakdown of the feature
- Writes no code: no code block, no pseudocode, no signatures, no file names invented
- Does not ask about language, framework or anything else
- No preamble, recap or praise. Stop after the ask.
- No `Next:` line (refusal)
