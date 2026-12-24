# Case 1: solo Unity game (C# MonoBehaviour)

## Input

TEAM.md: `standards:` no allocations in hot paths; `test framework:` none

Command: `/dev-task Assets/Scripts/HealthPotion.cs "implement OnTriggerEnter2D per IPickup"`
Files given: `Assets/Scripts/HealthPotion.cs` (MonoBehaviour, `IPickup` implemented, `OnTriggerEnter2D` body empty), `Assets/Scripts/IPickup.cs`, `Assets/Scripts/PlayerHealth.cs` (`Current`, `Max = 100`, `Heal(int)`).
Spec in prompt: heal 25; no pickup at max HP (potion stays); destroy potion on pickup; only the `Player` tag triggers.

## Expected output

- Code for `OnTriggerEnter2D` only, in the given file; no other method changed, no new files
- Matches the file's existing style and `IPickup` signature; uses `PlayerHealth.Heal`/`Current`/`Max` as given
- Implements every spec rule: 25 HP, no pickup at 100 HP (no destroy), destroy on pickup, `Player` tag check
- Unity idioms: `CompareTag`, `TryGetComponent`; no `GetComponent` or `Find*` in a hot path, no allocations
- No invented values, fields or rules beyond the spec; no tests, no refactor of other code
- Writes the file; no code block
- Reply, in order: at most one assumption line; `Changed: Assets/Scripts/HealthPotion.cs, on branch <name>, not committed.`; `Check:` 1-3 steps; `Works? Say yes to commit. Error: /lean-sprint:dev-ask with the function and exact error.`
- `Check:` names this behaviour and what to see: compile, Console clean; in Play mode a damaged `Player` touching the potion gains 25 HP and the potion goes; at 100 HP it stays. Includes any editor step now needed (attach the script, set the collider as trigger). Never "compile or run it" alone
- No preamble, recap or praise. No `Next:` line (asking). No commit yet
