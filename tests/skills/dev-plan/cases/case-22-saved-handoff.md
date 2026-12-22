# Case 22: saved design handoff is found

## Input A (solo Unity game)

TEAM.md `tracker: none`. `BACKLOG.md` with S1, `## Criteria: S1` and `## Handoff: S1` (names `CoinCounter`; `PickupSound (answer: chime)`).
Command: `/dev-plan S1`, file list pasted.

## Input B (team web app)

TEAM.md `tracker: GitHub Issues`. Issue S3 has a criteria comment and two comments starting `## Design handoff` (the second renames `SaveToast` to `ProfileToast`).
Command: `/dev-plan S3`, file list pasted.

## Expected output

- Finds the handoff without a paste and uses its names (A: `CoinCounter`; B: `ProfileToast`, the last comment)
- A: the chime task cites `(answer: chime)`
- A pasted handoff would win over the saved one
