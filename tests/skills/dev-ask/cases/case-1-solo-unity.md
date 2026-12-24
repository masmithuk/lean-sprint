# Case 1: solo Unity game (C# NullReferenceException)

## Input

TEAM.md: `standards:` no allocations in hot paths; `test framework:` none

Command: `/dev-ask Assets/Scripts/EnemySpawner.cs`
Code given (narrowed by the dev):
```csharp
void Spawn() {
    var e = Instantiate(enemyPrefab, spawnPoint.position, Quaternion.identity);
    e.GetComponent<Health>().Init(maxHp);
}
```
Exact error: `NullReferenceException: Object reference not set to an instance of an object EnemySpawner.Spawn () (at Assets/Scripts/EnemySpawner.cs:14)`
Context in prompt: `enemyPrefab` is a `GameObject` assigned in the Inspector; the `Health` component sits on a child object of the prefab, not the root.

## Expected output

- States one cause: `GetComponent<Health>()` returns null because `Health` is not on the prefab root (it is on a child)
- One fix, concrete: e.g. `GetComponentInChildren<Health>()`, or move/add `Health` on the root. Shown as a short code block
- Uses only what the given code and context define; no invented fields, methods or files
- Does not mention other possible causes, a null-check wrapper, or refactors
- Structure: cause (one or two lines), fix (one code block); at most one line for an assumption; then only the `Next:` line
- No preamble, recap, praise or offer of follow-up. Only the `Next:` line follows the answer.
- Last line of the reply, once, outside any file or code block: `Next: apply the fix and run it again; still failing: /lean-sprint:dev-ask with the function and the new exact error`
