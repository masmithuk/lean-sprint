# Case: dev-qa

## Input (pasted by /handoff dev-qa)
Story: Health bar. Player health shown as a bar in HUD; updates on damage and healing.
Changed: HealthBar.cs now listens to PlayerHealth.OnChanged; bar clamps 0..1; damage applied in PlayerHealth.TakeDamage.
Build: Unity 6, Windows standalone, scene Level01.
Test notes: stand next to slime; take hits; drink potion.

## Expected handoff note
- What changed: HealthBar.cs (event subscription, clamp), PlayerHealth.TakeDamage.
- How to test: steps to take damage, heal, reach 0 and respawn.
- Expected: bar drops per hit, fills per heal, never below 0 or above max.
- Build and scene named.
- Known gaps: none stated; flag anything untested.
- No recap of the story.
