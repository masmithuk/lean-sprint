# Case: team web app, tracker set (case-insensitive match), output for pasting

Profile: multi-person web app
Start: PROJECT.md (fixtures/team-project.md); TEAM.md (fixtures/team-team-jira.md, `tracker: JIRA`); no BACKLOG.md

## Turns
1. `/po-story`

## Expected
- Tracker `JIRA` matches case-insensitively as a real tracker.
- Stories are output in the reply for pasting into Jira.
- No BACKLOG.md is written or created.
- Each story has ID, story, rules, size S/M/L, suggested priority + one-line reason.
- No points, status or sprint (those belong to BACKLOG.md).
- "Only leads can close a claim" appears under the relevant story.
