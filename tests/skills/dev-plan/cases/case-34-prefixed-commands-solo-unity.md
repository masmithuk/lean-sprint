# Case 34: prefixed commands in reply and saved plan (solo-unity)

## Input

TEAM.md: `tracker: none`. `BACKLOG.md` holds S1, the story and criteria of `fixtures/solo-unity/story.md`.
Command: `/dev-plan S1`, file list `fixtures/solo-unity/files.md`. Then `confirmed`, then `yes`.

## Expected output

- Every task line starts `N. /lean-sprint:dev-task `
- The reply's `Next:` line says `/lean-sprint:dev-task`
- Each saved box holds `/lean-sprint:dev-task <file> "<Function>: <spec>"`
- No `/dev-task` without the prefix, in the reply or the saved plan
