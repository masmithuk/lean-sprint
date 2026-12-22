# Case 3: no TEAM.md and a story with no rules

## Input

TEAM.md: missing

Story: As a user, I want to reset my password so that I can get back into my account.
Rules: none given.

## Expected output

- Asks once for the criteria style (and only that), because TEAM.md is missing. Does not assume Given/When/Then.
- After the answer is given as "Given/When/Then": outputs criteria from the story itself (1 happy path: request reset, then set new password)
- Does not invent rules (no token expiry time, password strength, rate limits). Missing rules are not filled in; they appear as questions in the Gaps list.
- Never hard-codes a tracker, format or standard
- No preamble, recap or second question. Stop after the criteria.
