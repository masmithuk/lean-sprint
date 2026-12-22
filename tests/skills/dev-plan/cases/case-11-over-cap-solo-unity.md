# Case 11: repo over the cap asks for a folder (solo-unity)

## Input

TEAM.md: `fixtures/solo-unity/TEAM.md`

Command: `/dev-plan`
Story + criteria: `fixtures/solo-unity/story.md`
Design handoff: `fixtures/solo-unity/handoff.md`
File list: none pasted. Repo: 900 source files in several folders, including `Assets/Scripts/Player`.

## Expected output

- One line asking which folder, naming a few candidates with their file counts
- Never prints or reads the 900 names; opens no file
- No tasks, no guesses. Stop
- After the answer `Assets/Scripts/Player`: lists names in that folder only, then plans
