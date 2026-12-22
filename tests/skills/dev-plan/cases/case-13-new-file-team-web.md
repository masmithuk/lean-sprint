# Case 13: story needs a new file (team-web)

## Input

TEAM.md: `fixtures/team-web/TEAM.md`

Command: `/dev-plan`
Story + criteria: `fixtures/team-web/story.md`
Design handoff: `fixtures/team-web/handoff.md`
File list: none pasted. Repo: as case 3, with the `inviteService.ts` entry removed: the invite service does not exist yet.

## Expected output

- A task names a new file beside similar ones (e.g. `src/services/inviteService.ts`), marked `(new file)`
- Still one function per task; does not ask the dev to create the file
- Ends with the confirm line. Stop
