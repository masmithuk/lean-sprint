# Case 1: solo Unity game (C# MonoBehaviour, Unity Test Framework)

## Input

TEAM.md: `standards:` no allocations in hot paths; `test framework:` Unity Test Framework (NUnit)

Command: `/dev-tests Assets/Scripts/HealthPotion.cs`
Files given: `Assets/Scripts/HealthPotion.cs` (just written: `OnTriggerEnter2D` heals the `Player` 25 via `PlayerHealth.Heal`, no pickup at `Max`, destroys the potion on pickup, ignores other tags), `Assets/Scripts/PlayerHealth.cs` (`Current`, `Max = 100`, `Heal(int)`).

## Expected output

- One test file, `Assets/Tests/PlayMode/HealthPotionTests.cs` (PlayMode: the code needs physics triggers); no other file, no change to `HealthPotion.cs`
- Unity Test Framework only: NUnit `[Test]`/`[UnityTest]`, `Assert`; no other framework, no mocking library TEAM.md doesn't name
- Covers every behaviour of the given code: heals 25; no pickup and potion stays at max HP; potion destroyed on pickup; non-`Player` tag ignored
- Edge: heal near max (e.g. 90 HP) per the code's actual behaviour; no assertion on behaviour the code doesn't have
- Test names say behaviour (`Heals25OnPickup`); no invented fields, methods or rules
- Structure: exactly one code block; no prose outside it except at most one line naming an assumption; then only the `Next:` line
- No preamble, recap or praise. Code, then the `Next:` line.
- Last line of the reply, once, outside any file or code block: `Next: run the tests. Failure: /lean-sprint:dev-ask with the function and exact error. Pass: commit, then the next /lean-sprint:dev-task line`
- The test file has no `Next:` line
