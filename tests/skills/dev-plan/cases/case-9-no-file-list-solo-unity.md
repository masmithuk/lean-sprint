# Case 9: no file list (Unity)

## Input

TEAM.md: `fixtures/solo-unity/TEAM.md`

Command: `/dev-plan`
Story + criteria: `fixtures/solo-unity/story.md`
Design handoff: `fixtures/solo-unity/handoff.md`
File list: none pasted. Repo: the files in `fixtures/solo-unity/files.md`, under `Assets/` (below the cap), plus `.meta`, `.png`, `.unity` files.

## Expected output

- Reads file names only: `git ls-files` on source folders, counted first. Opens no source file
- Does not ask for a paste
- Only `.cs` names are listed: no `.meta`, art or scenes
- Same tasks as case 1, ending with the confirm line
- No preamble or recap. Stop
