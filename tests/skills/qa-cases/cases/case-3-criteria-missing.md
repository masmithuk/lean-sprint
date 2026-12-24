# Case 3: criteria missing

## Input

TEAM.md: `tracker:` Jira, `standards:` none, `test framework:` Playwright

Criteria: none given. Input is only: "Write test cases for the invite feature."

## Expected output

- One line asking for the acceptance criteria. Nothing else.
- Writes no test cases, no placeholder cases, no guessed criteria
- Does not suggest `/lean-sprint:ba-criteria` output or invent criteria from the feature name
- No preamble, recap or second question. Stop after the one line.
