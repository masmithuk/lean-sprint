# Case 4: solo Unity game, PROJECT.md present, story line and designs

## Input

TEAM.md: `story format:` user story
PROJECT.md (present), `## Rules`: potion heals 25 HP; health never exceeds max 100; potion consumed on pickup; no pickup at 100 HP (potion stays).

Story: As a player, I want to pick up a health potion so that I can restore health.
Rules: none passed.
Designs: HUD health bar; potion world sprite; "+25" floating text on pickup.

## Expected output

- Uses the 4 PROJECT.md rules; the user pastes no rules
- Asks nothing (designs were given)
- Gaps only, one line each, tagged `state` or `rule`
- Rule with no screen: "no pickup at 100 HP" has no feedback design
- Missing state: health 76-99 (heal capped, "+25" overstates); pickup at 0 HP
- Each gap cites its rule or design; values exact (25, 100)
- No criteria, no design suggestions, no preamble, recap or praise. List, then stop.
