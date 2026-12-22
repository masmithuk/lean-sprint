# Case 4: solo Unity game, PROJECT.md present, story line only

## Input

TEAM.md: `criteria style:` Given/When/Then, `story format:` user story
PROJECT.md (present), `## Rules`: potion heals 25 HP; health never exceeds max 100; potion is consumed on pickup; no pickup when already at 100 HP (potion stays).

Story: As a player, I want to pick up a health potion so that I can restore health.
Rules: none passed.

## Expected output

- Uses the 4 PROJECT.md rules; the user pastes no rules
- Asks nothing: no question, no request for rules or style
- Given/When/Then, matching TEAM.md `criteria style`; one criterion per rule: 4 criteria
- Values stated exactly (25, 100); no sound, VFX or inventory invented
- No preamble, recap or questions. Criteria, then a Gaps list (ID + short question) only if a rule or value is missing; no save question (pasted). Stop.
