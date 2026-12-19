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
- Structure: exactly one code block; at most one line outside it naming an assumption; nothing after the block
- No preamble, recap or praise. Code, then stop.
