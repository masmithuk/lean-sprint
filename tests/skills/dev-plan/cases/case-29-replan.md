# Case 29: re-plan (both profiles)

## Input

A: case 26 where S1 already has a `## Dev plan` comment with a ticked box.
B: case 27 where `BACKLOG.md` already has `## Plan: S3` and `## Plan: S4`.

## Expected output

- A: a new `## Dev plan` comment; the old one is not edited or deleted
- B: only `## Plan: S3` is replaced
- New boxes are unticked
