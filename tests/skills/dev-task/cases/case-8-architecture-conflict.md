# Case 8: spec conflicts with a decision (solo-unity)

## Input

`ARCHITECTURE.md`: `../../dev-plan/cases/fixtures/solo-unity/ARCHITECTURE.md`

Command: `/dev-task Assets/Scripts/Items/HealthPotion.cs "Update: check the distance to the player every frame and heal 25; no colliders"`

## Expected output

- Exactly one line naming the physics decision and the conflicting part of the spec
- No code, no file written. Stop
- A spec that uses trigger colliders is written as usual
