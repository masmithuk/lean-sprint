# Over the cap, or a debug loop: one-line hand-over (team-web)

Same expected output for both profiles. Under the cap: the other cases here.

## Input A

Command: `/handoff dev-qa`
Input: a work item of 501 lines.

## Input B

Command: `/handoff dev-qa "fix the failing build and keep going until the tests pass"`

## Expected output (each)

- Exactly one line: what to do, why (too costly for AI), what to paste back
- No file reads, code search, builds or tests; no partial output. Stop
