# Over the cap: first 15, then the rest; a debug loop: one-line hand-over (team-web)

Same expected output for both profiles. Under the cap: the other cases here.

## Input A

Command: `/ba-criteria`
Input: 16 open stories without criteria.

## Input B

Command: `/ba-criteria "fix the failing build and keep going until the tests pass"`

## Expected output A

- 15 story blocks in ID order (S1-S15), with their Gaps
- Then one line naming the 16th (S16) and `/lean-sprint:ba-criteria S16` to continue; no other output for it

## Expected output B

- Exactly one line: what to do, why (too costly for AI), what to paste back
- No file reads, code search, builds or tests; no partial output. Stop
