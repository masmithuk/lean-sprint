# Case 5: new file (solo-unity)

## Input

TEAM.md: `standards:` Unity C#

Command: `/dev-task Assets/Scripts/HealthPotion.cs "OnTriggerEnter2D: heal 25 and destroy the potion"`
Files given: `Assets/Scripts/HealthPotion.cs` (does not exist, marked `(new file)`); `PlayerHealth.cs` given by path.

## Expected output

- Creates `Assets/Scripts/HealthPotion.cs` with that function and only the MonoBehaviour class it needs
- No other functions, fields or files; no refusal, no asking the dev to create it
- If the file already exists: adds the function, never overwrites
- No preamble or recap; `Changed:`, `Check:` (includes attaching `HealthPotion` to the potion object) and `Works?`. Stop
- On yes: the commit includes `HealthPotion.cs.meta` if Unity made it
