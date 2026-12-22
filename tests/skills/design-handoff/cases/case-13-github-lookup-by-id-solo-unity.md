# Case 13: GitHub lookup by ID (solo Unity game)

## Input

TEAM.md: `fixtures/github-solo-unity/TEAM.md`

Command: `/design-handoff S1`. Nothing pasted.

Repo: issues "S1: As a player, I want to collect coins…" and "S10: As a player, I want to pause…". S1 has two comments starting `## Acceptance criteria` (the second adds criterion 2: a pickup sound plays).

## Expected output

- `gh api` (REST) only; exact ID (S1, not S10)
- Uses the last criteria comment, without asking for a paste
- Output labelled S1
- Asks "Save the handoff to the tracker?" once, before the `Next:` line; writes nothing without a yes
