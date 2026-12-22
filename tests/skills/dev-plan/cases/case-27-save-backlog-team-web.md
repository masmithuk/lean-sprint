# Case 27: saved to BACKLOG.md (team web app)

## Input

TEAM.md: `tracker: none`, `owners: dev: alex`. `BACKLOG.md` holds the story and criteria of `fixtures/team-web/story.md` as S3, and a `## Handoff: S3`.
Command: `/dev-plan S3`, file list `fixtures/team-web/files.md`. Then `I'm alex, confirmed`, then `yes`.

## Expected output

- `BACKLOG.md` gains `## Plan: S3` below the table: `Owner: alex · Checked: alex, <date>`, unticked tasks with full commands
- No `#` headings inside the section; all other text unchanged
