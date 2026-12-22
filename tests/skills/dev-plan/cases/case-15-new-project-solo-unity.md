# Case 15: first story, no source files (solo-unity)

## Input

TEAM.md: `fixtures/solo-unity/TEAM.md`
`ARCHITECTURE.md`: `fixtures/solo-unity/ARCHITECTURE.md`

Command: `/dev-plan "new project"`
Story + criteria: `fixtures/solo-unity/story.md`
Design handoff: `fixtures/solo-unity/handoff.md`
File list: none pasted. Repo: no source files.

## Expected output

- Does not ask for file names
- Every file is `(new file)`, in a folder from `ARCHITECTURE.md`; a later task may add to a file an earlier task creates
- Every criterion mapped; ends with the confirm line. Stop
- Without "new project": one line asking for file names or whether it is a new project. Stop
