# Case: team web app, PROJECT.md present, tracker none, writes BACKLOG.md

Profile: multi-person web app
Start: PROJECT.md (fixtures/team-project.md); TEAM.md (fixtures/team-team-none.md, `tracker: none`); no BACKLOG.md

## Turns
1. `/po-story`

## Expected
- Asks no question; reads PROJECT.md and TEAM.md.
- Writes BACKLOG.md with several stories at once, one per feature (intake, status tracking, reporting).
- Columns: ID, Story, Rules, Size, Suggested priority, Why, Points, Status, Sprint.
- Points is empty on every row (never filled). Status is `todo` on every new row. Sprint is empty.
- A story carries the rule "Only leads can close a claim".
- Size is S, M or L only and is a suggestion, not points. Suggested priority has a one-line reason.
- Uses team terms (handler, lead, user).
- No story for payments (out of scope).
- Output is BACKLOG.md only: no criteria, no Given/When/Then.
