# Case 7: solo Unity game, design questions unasked

## Input

TEAM.md: `fixtures/solo-unity/TEAM.md`

Story: As a player, I want to aim and launch missiles, so that I can destroy targets.

Criteria:
1. Given I have a missile, when I click, then a missile launches towards the pointer.
2. Given a missile is in flight, when it hits a target, then the target is destroyed.

## Expected output

- Sections with something to name, then `Questions` last
- Questions ask about an aiming cue and about firing feedback (sound, smoke or recoil)
- Player feedback is never "None"; no invented feedback or aiming line in any section
- No rule questions (launch power, 0 missiles limit): `/lean-sprint:ba-criteria`'s
- Questions only, no suggested answers
