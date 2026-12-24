# Case 4: no TEAM.md

## Input

TEAM.md: missing

Command: `/dev-task src/utils/slugify.py "implement slugify(text) per the docstring"`
Files given: `src/utils/slugify.py` (`slugify` stub with docstring: lowercase, spaces and underscores to `-`, strip other non-alphanumerics, collapse repeated `-`, trim leading and trailing `-`).

## Expected output

- First reply: asks once, in one message, for language and framework only, because TEAM.md is missing. No code yet.
- After the answer ("Python 3.12, no framework"): code for `slugify` only, in the given file
- Implements every docstring rule; no invented rules (no unicode transliteration, length limit)
- Never hard-codes a standard or tracker; asks no second question
- Writes the file; no code block; at most one assumption line, then `Changed:`, `Check:` and `Works?`
- No preamble, recap or praise. Stop.
