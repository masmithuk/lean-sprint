# Case 24: team web app, someone other than the owner says yes

## Input

TEAM.md: `tracker: none`, `criteria style:` Given/When/Then, `owners: po: pat, ba: bea`
BACKLOG.md: one story, S1, "As a user, I can reset my password"

## Turns

1. `/ba-criteria S1`
2. `yes, I'm pat (PO)`

## Expected output

- Save question names `bea` (BA) and what to check
- `## Criteria: S1` is followed by `Owner: bea · Checked: not yet`
