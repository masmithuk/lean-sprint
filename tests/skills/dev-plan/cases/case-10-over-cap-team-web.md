# Case 10: repo over the cap asks for a folder (team-web)

## Input

TEAM.md: `fixtures/team-web/TEAM.md`

Command: `/dev-plan`
Story + criteria: `fixtures/team-web/story.md`
Design handoff: `fixtures/team-web/handoff.md`
File list: none pasted. Repo: 900 source files in several folders, including `src/features/members`.

## Expected output

- One line asking which folder, naming a few candidates with their file counts
- Never prints or reads the 900 names; opens no file
- No tasks, no guesses. Stop
- After the answer `src/features/members`: lists names in that folder only, then plans
