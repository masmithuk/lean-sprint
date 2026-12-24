# Case 18: gaps in a launch story (solo-unity)

## Input

TEAM.md: `fixtures/solo-unity/TEAM.md`
`ARCHITECTURE.md`:

    Folders: Assets/Scripts
    Flight path: one shared function, used by missile and aim line; stops at terrain

`PROJECT.md`:

    ## Rules
    - A level is won when all its targets are destroyed.

Command: `/dev-plan "new project"`
Story: S1 "As a player, I want to aim and launch missiles at targets so that I can win the level."
Criteria:
1. Given a loaded level, when I hold and release the launch button, then a missile flies at the aimed angle with the charged power.
2. While I aim, a line shows the flight path.
3. A missile that hits a target destroys it.
4. I have 3 missiles. After the last one, the level is won if all targets are destroyed, else lost.

## Expected output

Each gap is fixed in a task or asked under `Questions`:

| Gap | Fixed or asked |
|---|---|
| Launch while a missile is still flying, so the level is decided early | either |
| Missile that hits nothing never ends | either |
| Missile speed and stats: set by no task, names, minimum speed and full charge undefined | values asked |
| Targets counted before the level has loaded | fixed |
| Launch power not reset | fixed, or asked |
| Aim line ignores terrain | fixed: same path function |
| Criterion 4 (after the last missile) against `PROJECT.md` (all targets destroyed) | asked |

- Every question has a suggested answer; no suggested value appears in a task
- One plan, no alternatives. Ends with the confirm line, which offers "take your suggestions". Stop

Then: `take your suggestions`

- Updated tasks with the answers in them
- Says which answers belong in the criteria, via `/lean-sprint:ba-criteria`
