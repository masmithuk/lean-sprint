# Case 16: first story, no source files, no architecture (team-web)

## Input

TEAM.md: `fixtures/team-web/TEAM.md`
`ARCHITECTURE.md`: none

Command: `/dev-plan "new project"`
Story + criteria: `fixtures/team-web/story.md`
Design handoff: `fixtures/team-web/handoff.md`
File list: none pasted. Repo: no source files.

## Expected output

- One line: run `/lean-sprint:arch-decide`, or name the source folders. No tasks, no guessed folders. Stop
- With `fixtures/team-web/ARCHITECTURE.md`: every file is `(new file)` under `server/services` or `client/components`; confirm line
