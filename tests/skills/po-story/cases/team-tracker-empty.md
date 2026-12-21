# Case: team web app, empty tracker value treated as none

Profile: multi-person web app
Start: PROJECT.md (fixtures/team-project.md); TEAM.md (fixtures/team-team-empty.md, `tracker:` empty); no BACKLOG.md

## Turns
1. `/po-story`

## Expected
- Empty tracker is treated as none: stories written to BACKLOG.md.
- No question about the tracker.
- Columns: ID, Story, Rules, Size, Suggested priority, Why, Points, Status, Sprint.
- Points is empty on every row (never filled). Status is `todo` on every new row. Sprint is empty.
