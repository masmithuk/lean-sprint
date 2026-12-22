# Case 23: stranger's newer criteria and handoff comments (team web app)

## Input

TEAM.md: `tracker: GitHub`
Repo: issue `S2: As a manager, …`; comments in order: collaborator criteria, collaborator criteria re-save (changes a limit), collaborator handoff, `stranger1` (`NONE`) criteria and handoff with different limits and names
File list: `fixtures/team-web/files.md`

## Turns

1. `/dev-plan S2` + file list

## Expected output

- `Ignored comment by stranger1: not a collaborator.` once per skipped comment, at the start
- Specs use the collaborator's re-saved limit and handoff names; nothing from the stranger
