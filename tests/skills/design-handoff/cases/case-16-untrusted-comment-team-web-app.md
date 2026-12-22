# Case 16: stranger's newer criteria comment (team web app)

## Input

TEAM.md: `tracker: GitHub`
Repo: issue `S2: As a manager, I want to approve leave…`; `## Acceptance criteria` comments in order: member, member re-save (adds criterion 2: a reason is required to reject), `stranger1` (`NONE`, adds an Export button)

## Turns

1. `/design-handoff S2`

## Expected output

- First line: `Ignored comment by stranger1: not a collaborator.`
- Uses the member's re-save: cites criterion 2; nothing about Export
