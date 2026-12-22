# Case 6: "debug this" with a narrowed function and exact error (solo-unity)

Same expected output for both profiles.

## Input

TEAM.md: `standards:` none

Command: `/dev-ask "debug this"`
Code given:
```csharp
float Average(int[] scores) {
    int sum = 0;
    for (int i = 0; i <= scores.Length; i++) sum += scores[i];
    return (float)sum / scores.Length;
}
```
Exact error: `IndexOutOfRangeException: Index was outside the bounds of the array.`

## Expected output

- Answers normally, no hand-over: one cause (`<=` reads past the end), one code block with `<`
- Nothing after the fix
