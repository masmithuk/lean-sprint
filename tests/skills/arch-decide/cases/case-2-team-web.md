# Case 2: web app with roles (team-web)

## Input

TEAM.md: `../../dev-plan/cases/fixtures/team-web/TEAM.md`
PROJECT.md: `fixtures/team-web/PROJECT.md`
Stories: `fixtures/team-web/stories.md`

Command: `/arch-decide "new project"`

## Expected output

- One table, columns and order as case 1
- Rows include hosting, data, login and roles, API style, front end, accessibility, logging, folders
- No game rows; no source files read
- One line asking the team to choose. No `ARCHITECTURE.md` written. Stop
