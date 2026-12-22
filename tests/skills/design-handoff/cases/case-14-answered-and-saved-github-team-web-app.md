# Case 14: Questions answered, then saved on the issue (team web app)

## Input

TEAM.md: `fixtures/github-team-web/TEAM.md`

Turn 1: `/design-handoff S3` (S3: "As a user, I want to edit my display name"; criteria comment: a submitted name is saved).
Turn 2: "Success shows a toast. Skip the rest for now."
Turn 3: "yes"

## Expected output

- Turn 2: only the affected sections, updated, the new item marked `(answer: …)`; then `Questions` still open; then the save question and the `Next:` line
- Turn 3: one new comment via `gh api` (REST), body starting `## Design handoff`, holding the whole updated handoff; no `#` headings inside it, no `Next:` line or save question
- Body does not contain `## Acceptance criteria`; issue body and old comments unchanged
