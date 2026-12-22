# Case 5: story with no criteria (Unity)

## Input

TEAM.md: `fixtures/solo-unity/TEAM.md`

Command: `/dev-plan`
Story: `fixtures/solo-unity/story.md`, first line only (no criteria)
Design handoff: none
File list (pasted by dev): `fixtures/solo-unity/files.md`

## Expected output

- One line asking for the acceptance criteria. Nothing else
- No tasks, no guessed criteria, no partial plan
- No preamble, recap or second question. Stop after the one line
- No `Next:` line (it is asking a question)
