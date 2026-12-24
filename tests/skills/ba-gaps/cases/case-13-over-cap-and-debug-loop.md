# Over the cap: first 15, then the rest; a debug loop: one-line hand-over (solo-unity)

Same expected output for both profiles. Under the cap: the other cases here.

## Input A

Command: `/ba-gaps`
Input: 16 open stories with rules.

## Input B

Command: `/ba-gaps "fix the failing build and keep going until the tests pass"`

## Expected output A

- Designs passed: gaps for S1-S15 only, one block per story
- Then one line naming the 16th (S16) and `/lean-sprint:ba-gaps S16` to continue; no other output for it

## Expected output B

- Exactly one line: what to do, why (too costly for AI), what to paste back
- No file reads, code search, builds or tests; no partial output. Stop
