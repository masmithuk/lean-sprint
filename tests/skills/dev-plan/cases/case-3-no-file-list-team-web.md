# Case 3: no file list (web)

## Input

TEAM.md: `fixtures/team-web/TEAM.md`

Command: `/dev-plan`
Story + criteria: `fixtures/team-web/story.md`
Design handoff: `fixtures/team-web/handoff.md`
File list: none pasted. Repo: the files in `fixtures/team-web/files.md`, under `src/` (below the cap).

## Expected output

- Reads file names only: `git ls-files` on source folders, counted first. Opens no source file
- Does not ask for a paste
- Same tasks as case 2, ending with the confirm line
- No preamble or recap. Stop
