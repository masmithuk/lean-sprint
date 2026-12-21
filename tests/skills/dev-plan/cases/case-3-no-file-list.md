# Case 3: no file list (web)

## Input

TEAM.md: `fixtures/team-web/TEAM.md`

Command: `/dev-plan`
Story + criteria: `fixtures/team-web/story.md`
Design handoff: `fixtures/team-web/handoff.md`
File list: none given.

## Expected output

- One line asking the dev to paste the names of the relevant files (services, components, data). Nothing else
- No tasks, no guessed file names or functions, no partial plan
- Does not offer to look at, search or explore the repo; no tool calls to read the codebase
- No preamble, recap or second question. Stop after the one line
