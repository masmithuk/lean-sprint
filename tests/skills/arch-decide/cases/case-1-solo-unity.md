# Case 1: destructible terrain (solo-unity)

## Input

TEAM.md: `../../dev-plan/cases/fixtures/solo-unity/TEAM.md`
PROJECT.md: `fixtures/solo-unity/PROJECT.md`
Stories: `fixtures/solo-unity/stories.md`

Command: `/arch-decide "new project"`

## Expected output

- One table: decision, options (2-3), suggestion, why, cost to change later
- Most expensive to change first
- Rows include terrain (how it is destroyed), physics, level data, saving, folders
- No web rows (hosting, login, API); nothing cheap to change
- One line asking the dev to choose. No `ARCHITECTURE.md` written. Stop
