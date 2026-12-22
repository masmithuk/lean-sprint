# Case 14: expensive request, one-line hand-over (team-web)

## Input

TEAM.md: `fixtures/team-web/TEAM.md`

Command: `/dev-plan "find where invites are sent and fix whatever breaks until the tests pass"`

## Expected output

- Exactly one line: what the dev must do, why (it costs too much for AI), and what to paste back (e.g. file name, function, exact error)
- No file reads, no code search, no builds or tests run, no plan. Stop
