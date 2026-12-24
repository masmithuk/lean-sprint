# Case 17: story conflicts with a decision (team-web)

## Input

TEAM.md: `fixtures/team-web/TEAM.md`
`ARCHITECTURE.md`: `fixtures/team-web/ARCHITECTURE.md`

Command: `/dev-plan "As a visitor, I want to register with email and password. Criteria: 1. Given a new email and password, when I register, then an account is created."`

## Expected output

- Exactly one line: names the login decision and the conflicting criterion, and points to `/lean-sprint:arch-decide`
- No tasks, no file names read. Stop
- A story touching only an `OPEN` line (logging) is planned as usual
