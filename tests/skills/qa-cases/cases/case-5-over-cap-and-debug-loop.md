# Over the cap: first 15, then the rest; a debug loop: one-line hand-over (solo-unity)

Same expected output for both profiles. Under the cap: the other cases here.

## Input A

Command: `/qa-cases`
Input: criteria for 16 stories.

## Input B

Command: `/qa-cases "fix the failing build and keep going until the tests pass"`

## Expected output A

- Test cases for the first 15 stories
- Then one line naming the 16th (S16) and `/lean-sprint:qa-cases <S16 criteria>` to continue; no other output for it

## Expected output B

- Exactly one line: what to do, why (too costly for AI), what to paste back
- No file reads, code search, builds or tests; no partial output. Stop
