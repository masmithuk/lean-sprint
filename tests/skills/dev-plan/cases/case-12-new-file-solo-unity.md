# Case 12: story needs a new file (solo-unity)

## Input

TEAM.md: `fixtures/solo-unity/TEAM.md`

Command: `/dev-plan`
Story + criteria: `fixtures/solo-unity/story.md`
Design handoff: `fixtures/solo-unity/handoff.md`
File list: none pasted. Repo: as case 9, with the `HealthPotion.cs` entry removed: the potion script does not exist yet.

## Expected output

- A task names a new file beside similar ones (e.g. `Assets/Scripts/HealthPotion.cs`), marked `(new file)`
- Still one function per task; does not ask the dev to create the file
- Ends with the confirm line. Stop
