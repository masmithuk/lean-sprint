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
- Structure: exactly one code block; no prose outside it except at most one line naming an assumption; then only the `Next:` line
- No preamble, recap or praise. Code, then the `Next:` line.
- Last line of the reply, once, outside any file or code block: `Next: compile or run it. Error: /lean-sprint:dev-ask with the function and exact error. Clean: /lean-sprint:dev-tests if it has logic worth testing, commit, next task. Last task: try the feature, then /lean-sprint:qa-cases <ID>`
