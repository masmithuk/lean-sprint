# Over the cap, or a debug loop: one-line hand-over (solo-unity)

Same expected output for both profiles. Under the cap: the other cases here.

## Input A

Command: `/brief`
Input: a pasted 501-line design document.

## Input B

Command: `/brief "fix the failing build and keep going until the tests pass"`

## Expected output (each)

- Exactly one line: what to do, why (too costly for AI), what to paste back
- No file reads, code search, builds or tests; no partial output. Stop
