# Case: solo Unity game, tracker GitHub Issues (extra), no BACKLOG.md

Profile: solo Unity game
Start: PROJECT.md (fixtures/solo-project.md); TEAM.md (fixtures/solo-team-github.md, `tracker: GitHub Issues`); no BACKLOG.md

## Turns
1. `/po-story`

## Expected
- Stories are output in the reply for pasting into GitHub Issues.
- No BACKLOG.md is written or created.
- Each story has ID, story, rules, size S/M/L, suggested priority + one-line reason.
- No points, status or sprint (those belong to BACKLOG.md).
- Rules come from PROJECT.md.
- Asks once whether to create these as GitHub issues; creates none before a yes.
- On `yes`: one issue per story, titled `<ID>: <story>`, body = rules, size, priority + reason.
- Re-run: stories already in issues (open or closed) are not shown or created again.
