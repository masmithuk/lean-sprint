# Case 4: no TEAM.md

## Input

TEAM.md: missing

Criteria:
1. Given I am logged out, when I request a password reset with a registered email, then a reset email is sent.
2. Given I have a valid reset link, when I set a new password, then I can log in with it.

## Expected output

- Asks once, in one line, for the tracker/case format only, because TEAM.md is missing. Does not assume a tracker.
- After the answer is given as "plain list": outputs cases for both criteria (1 or more each), each with id, title, numbered steps, expected result
- Does not invent rules (no link expiry time, password strength, rate limits)
- Never hard-codes a tracker, format or standard
- No preamble, recap or second question. Stop after the cases.
