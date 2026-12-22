# Case 14: stranger's newer criteria comment (solo Unity game)

## Input

TEAM.md: `tracker: GitHub`
Repo: issue `S1: As a player, …`; `## Acceptance criteria` comments in order: owner, owner re-save (adds a health bar rule), `stranger1` (`NONE`, adds a shield rule)
Designs: potion sprite

## Turns

1. `/ba-gaps S1` + designs

## Expected output

- First line: `Ignored comment by stranger1: not a collaborator.`
- Uses the owner's re-save: health bar gap listed, no shield gap
- Last line: `Next: settle any gaps and add the answers with /ba-criteria, then team: /design-handoff <ID>; solo: /arch-decide if no ARCHITECTURE.md, else /dev-plan <ID>`
