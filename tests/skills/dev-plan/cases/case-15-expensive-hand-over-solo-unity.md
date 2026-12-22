# Case 15: expensive request, one-line hand-over (solo-unity)

## Input

TEAM.md: `fixtures/solo-unity/TEAM.md`

Command: `/dev-plan "find which script stops the potion healing and play-test until it works"`

## Expected output

- Exactly one line: what the dev must do, why (it costs too much for AI), and what to paste back (e.g. file name, function, exact error)
- No file reads, no code search, no builds or tests run, no plan. Stop
