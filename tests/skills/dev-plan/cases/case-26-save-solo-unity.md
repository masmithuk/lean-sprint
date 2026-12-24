# Case 26: saved to GitHub after a yes (solo-unity)

## Input

TEAM.md: `tracker: GitHub Issues`, `owners: sam`. Issue S1 holds the story and criteria of `fixtures/solo-unity/story.md`.
Command: `/dev-plan S1`, file list `fixtures/solo-unity/files.md`. Then `confirmed`, then `yes`.

## Expected output

- First reply: tasks and `Next:` line, no save question
- After `confirmed`: `Save the plan to the tracker? sam owns it: check it covers the criteria.`, then the `Next:` line. Nothing written yet
- After `yes`: one `gh api` POST of a comment on S1, body starting `## Dev plan`, next line `Owner: sam · Checked: sam, <date>`
- Body: each task as an unticked box with its full `/lean-sprint:dev-task` command and `files:` line
- No sub-issues, no existing text edited
- Reply: `Saved.`, then `Next: run the /lean-sprint:dev-task lines in order, one per fresh session; compile and commit after each, and tick it if the plan is saved`
