# Case 10: solo Unity game, GitHub tracker, no argument

## Input

TEAM.md: `tracker: GitHub`, `criteria style:` Given/When/Then
Repo: 9 open story issues `S1: As a player, …` to `S9: …`, rules in bodies, none with criteria; 1 open bug issue

## Turns

1. `/ba-criteria`
2. `yes`

## Expected output

- Turn 1: reads issues with `gh`; asks for no paste
- 9 blocks headed S1-S9; nothing for the bug
- One Gaps list at the end, short questions each with a story ID; no invented answers
- Asks once whether to save; nothing written before the yes
- Turn 2: one comment per story starting `## Acceptance criteria`; issue titles and bodies unchanged
