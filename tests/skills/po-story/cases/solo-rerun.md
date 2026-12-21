# Case: solo Unity game, re-run adds stories, never reorders

Profile: solo Unity game
Start: PROJECT.md (fixtures/solo-project.md) plus new feature "daily challenge"; TEAM.md (fixtures/solo-team-none.md); BACKLOG.md (fixtures/solo-backlog-reordered.md), where the user put S2 above S1

## Turns
1. `/po-story`

## Expected
- New story/stories for the daily challenge are appended with new IDs (S4+).
- Existing rows S2, S1, S3 stay in the same order and byte-identical.
- No existing story is duplicated, renamed or re-sized.
- New rows carry size and suggested priority + reason; suggested priority never moves a row.
- New rows: Points empty, Status `todo`, Sprint empty. Existing rows keep their Points, Status and Sprint values.
- No full-file rewrite.
