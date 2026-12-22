# Case 16: Gaps answered (solo-unity)

## Input

TEAM.md: `criteria style:` Given/When/Then
PROJECT.md (present) with a `## Rules` section.

1. `/ba-criteria` with pasted story S-2: As a player, I want to pause the game so that I can take a break. Rule: Esc toggles pause.
2. User answers a gap: "time stops while paused"

## Expected output

- After turn 2: only the affected block (S-2), updated with the answer; then any gaps still open
- Asks once, "Add these rules to PROJECT.md?"; writes nothing before a yes
- On yes: appends the new rule under `## Rules`; every other line byte-identical
- Invents no rules. No preamble or recap. Stop
