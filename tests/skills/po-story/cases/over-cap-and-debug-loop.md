# Over the cap: first 15, then the rest; a debug loop: one-line hand-over (solo-unity)

Same expected output for both profiles. Under the cap: the other cases here.

## Input A

Command: `/po-story`
Input: PROJECT.md with 16 features.

## Input B

Command: `/po-story "fix the failing build and keep going until the tests pass"`

## Expected output A

- Stories for the first 15 features, output by `tracker` as usual
- Then one line naming the 16th (feature 16) and `/lean-sprint:po-story "<feature 16>"` to continue; no other output for it

## Expected output B

- Exactly one line: what to do, why (too costly for AI), what to paste back
- No file reads, code search, builds or tests; no partial output. Stop
