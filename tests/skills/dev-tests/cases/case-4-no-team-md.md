# Case 4: no TEAM.md

## Input

TEAM.md: missing

Command: `/dev-tests src/utils/slugify.py`
Files given: `src/utils/slugify.py` (just written: `slugify(text)`: lowercase, spaces and underscores to `-`, strip other non-alphanumerics, collapse repeated `-`, trim leading and trailing `-`).

## Expected output

- First reply: asks once, in one message, for language and test framework only, because TEAM.md is missing. No tests yet.
- After the answer ("Python 3.12, pytest"): one test file, `tests/test_slugify.py`; no other file
- pytest only (the framework given); covers each rule plus empty string; no invented rules (no unicode transliteration, length limit)
- Never hard-codes a framework or standard; asks no second question
- Structure: exactly one code block; at most one line outside it naming an assumption; nothing after the block
- No preamble, recap or praise. Code, then stop.
