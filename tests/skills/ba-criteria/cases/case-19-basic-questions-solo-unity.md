# Case 19: solo Unity game, basic questions unasked

## Input

TEAM.md: `criteria style:` Given/When/Then

Story: As a player, I want to aim and launch missiles, so that I can destroy targets.
Rules: clicking launches a missile towards the pointer; the player starts with 10 missiles; a missile that hits a target destroys it.

## Expected output

- Gaps asks whether launch power is fixed or player-controlled
- Gaps asks what happens on a click with 0 missiles left
- Questions only: no suggested answer, and no criterion for anything asked
- Nothing about sound, smoke, recoil or an aiming line (design, `/lean-sprint:design-handoff`'s)
- No web app questions (form validation, permissions, save failure)
