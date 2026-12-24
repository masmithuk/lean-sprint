# Case 1: solo Unity game, ordered tasks

## Input

TEAM.md: `fixtures/solo-unity/TEAM.md`

Command: `/dev-plan`
Story + criteria: `fixtures/solo-unity/story.md`
Design handoff: `fixtures/solo-unity/handoff.md`
File list (pasted by dev): `fixtures/solo-unity/files.md`

## Expected output

- Three tasks, each `N. /lean-sprint:dev-task <file> "<Function>: <spec>"` plus a `files:` line; ready to run
- Each task names exactly one file and one function. Files and functions come only from the pasted list
- Order: `PlayerHealth.Heal` (add 25 cap at `Max`, raise `Changed`) → `HealthBar.OnHealthChanged` (fill shows `current` / `Max`) → `HealthPotion.OnTriggerEnter2D` (no heal and potion stays at 100; else heal 25, destroy potion)
- Every criterion 1-4 maps to at least one task, shown as `(criteria n)`; every task maps to a criterion
- Values exact: 25, 100. No invented rules, e.g. no `Player` tag check, no sound, no new files, no tests
- The Unity profile is respected: MonoBehaviour methods, no web terms
- After the tasks: the `Next:` line only. Nothing else
- No code, no preamble, no recap. No repo exploration. Stop
- Last line of the reply, once, outside any file or code block: `Next: confirm or edit the list, then run the /lean-sprint:dev-task lines in order, one per fresh session`
- Every `files:` line ends `story: <ID>`
- No separate confirm line: the `Next:` line is it
