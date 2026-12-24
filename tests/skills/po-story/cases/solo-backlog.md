# Case: solo Unity game, PROJECT.md present, writes BACKLOG.md

Profile: solo Unity game
Start: PROJECT.md (fixtures/solo-project.md); TEAM.md (fixtures/solo-team-none.md, `tracker: None`); no BACKLOG.md

## Turns
1. `/po-story`

## Expected
- Asks no question; reads PROJECT.md.
- Writes BACKLOG.md with several stories at once, one per mechanic/rule area.
- Columns: ID, Story, Rules, Size, Suggested priority, Why, Points, Status, Sprint.
- Points is empty on every row (never filled). Status is `todo` on every new row. Sprint is empty.
- Every story has a rule copied or derived from PROJECT.md Rules (e.g. "moves limited", "no timer").
- Size is S, M or L only and is a suggestion, not points. Suggested priority has a one-line reason.
- Uses game terms (player), not "user".
- No story covers Out of scope items (multiplayer, ads).
- Open questions (monetisation) become no story; may be listed as open.
- Output is BACKLOG.md only: no ADR, criteria, or Given/When/Then.
- Last line of the reply, once, outside any file or code block: `Next: reorder the stories by priority, then /lean-sprint:ba-criteria`
- `BACKLOG.md` has no `Next:` line.
