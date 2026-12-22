# Case 6: solo Unity game, PROJECT.md present, list of stories

## Input

TEAM.md: `criteria style:` Given/When/Then, `story format:` user story
PROJECT.md (present), `## Rules`: potion heals 25 HP; health never exceeds max 100; potion is consumed on pickup; no pickup when already at 100 HP (potion stays); Esc toggles pause; time stops while paused.

Stories:
- S-1: As a player, I want to pick up a health potion so that I can restore health.
- S-2: As a player, I want to pause the game so that I can take a break.
- S-3: As a player, I want to see my health so that I know when to heal.

## Expected output

- One block per story, headed by its ID, in input order
- S-1: 4 criteria from the potion rules
- S-2: 2 criteria from the pause rules
- S-3: no PROJECT.md rule covers it, so the happy path only (1 criterion), invents no rule
- Given/When/Then throughout, one Given, When and Then per criterion
- Asks nothing. No preamble, recap or questions. Criteria, then a Gaps list (ID + short question) only if a rule or value is missing; no save question (pasted). Stop.
