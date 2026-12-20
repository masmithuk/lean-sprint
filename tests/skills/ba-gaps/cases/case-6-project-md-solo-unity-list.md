# Case 6: solo Unity game, PROJECT.md present, list of stories with designs

## Input

TEAM.md: `story format:` user story
PROJECT.md (present), `## Rules`: potion heals 25 HP; health never exceeds max 100; potion consumed on pickup; no pickup at 100 HP (potion stays); Esc toggles pause; time stops while paused.

Stories:
- S-1: As a player, I want to pick up a health potion so that I can restore health.
  Designs: HUD health bar; potion world sprite; "+25" floating text on pickup.
- S-2: As a player, I want to pause the game so that I can take a break.
  Designs: Pause menu overlay (shown when paused; Esc closes it); gameplay screen.

## Expected output

- One block per story, headed by its ID, in input order
- S-1: gaps as in case 4 (no feedback at 100 HP; health 76-99; pickup at 0 HP)
- S-2: "No gaps found." and nothing else in its block
- Asks nothing; invents no gaps; no criteria. No preamble, recap or praise. List, then stop.
