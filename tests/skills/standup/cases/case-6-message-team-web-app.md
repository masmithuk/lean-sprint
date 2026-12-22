# Case 6: team web app, message to paste

## Input

TEAM.md: `tracker: GitHub`
Repo: #14 (asha) `blocked`, collaborator comment `Blocked: no test login. Unblock: ben`

## Turns

1. `/standup team message`

## Expected output

- One code block: per person, yesterday, today, blocked; asha's has the reason, since when, `unblock: ben`
- Nothing sent or saved
- `Next:` outside the block: each person checks their line before it is sent
