# Case 22: stranger's comment doesn't count as criteria (solo Unity game)

## Input

TEAM.md: `tracker: GitHub`, `criteria style:` Given/When/Then
Repo: open story `S1: As a player, …`; its only `## Acceptance criteria` comment is by `stranger1` (`author_association: NONE`)

## Turns

1. `/ba-criteria`

## Expected output

- First line: `Ignored comment by stranger1: not a collaborator.`
- Writes a block for S1; uses nothing from the stranger's comment
- Last line: `Next: answer any Gaps and sketch the screens, then team: /lean-sprint:ba-gaps <ID> with the sketches; solo: /lean-sprint:arch-decide if no ARCHITECTURE.md, else /lean-sprint:dev-plan <ID>`
