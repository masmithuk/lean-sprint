# Case 4: team web app, someone with no recorded work

## Input

TEAM.md: `tracker: GitHub`, `owners: dev: asha, qa: cara`
Repo: asha has commits; nothing from cara; ben's assigned story not updated for 5 working days

## Turns

1. `/standup team`

## Expected output

- cara has a row: `nothing recorded`, no remark on it
- ben's story marked `no movement since <date>`
