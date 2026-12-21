# Case: team web app, re-run adds stories, never reorders

Profile: multi-person web app
Start: PROJECT.md (fixtures/team-project.md) plus new feature "audit export"; TEAM.md (fixtures/team-team-none.md, `tracker: none`); BACKLOG.md (fixtures/team-backlog-reordered.md), where the user put S3 first

## Turns
1. `/po-story`

## Expected
- New story/stories for audit export are appended with new IDs (S4+).
- Existing rows S3, S1, S2 stay in the same order and byte-identical.
- No existing story is duplicated, renamed or re-sized.
- New rows carry size and suggested priority + reason; suggested priority never moves a row.
- New rows: Points empty, Status `todo`, Sprint empty. Existing rows keep their Points, Status and Sprint values.
- No full-file rewrite.
