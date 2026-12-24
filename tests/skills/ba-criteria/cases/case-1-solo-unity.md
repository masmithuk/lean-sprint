# Case 1: solo Unity game

## Input

TEAM.md: `criteria style:` Given/When/Then, `story format:` user story

Story: As a player, I want to pick up a health potion so that I can restore health.
Rules: potion heals 25 HP; health never exceeds max 100; potion is consumed on pickup; no pickup when already at 100 HP (potion stays).

## Expected output

- Given/When/Then, matching TEAM.md `criteria style`
- One criterion per rule: 4 criteria (heal 25, cap 100, consumed, no pickup at full)
- Each criterion has one Given, one When, one Then
- Values stated exactly (25, 100)
- No rule invented beyond the input (no sound, VFX, inventory)
- No preamble, recap or questions. Criteria, then a Gaps list (ID + short question) only if a rule or value is missing; no save question (pasted).
- Last line of the reply, once, outside any file or code block: `Next: answer any Gaps and sketch the screens, then team: /lean-sprint:ba-gaps <ID> with the sketches; solo: /lean-sprint:arch-decide if no ARCHITECTURE.md, else /lean-sprint:dev-plan <ID>`
