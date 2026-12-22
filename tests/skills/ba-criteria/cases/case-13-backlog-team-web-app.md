# Case 13: team web app, `tracker: none`

## Input

TEAM.md: `tracker: none`, `criteria style:` Given/When/Then
BACKLOG.md: rows INV-1 `done`, INV-2 `todo`, INV-3 `doing`, rules in Rules column

## Turns

1. `/ba-criteria`
2. `yes`

## Expected output

- Reads BACKLOG.md; no `gh`
- Blocks for INV-2 and INV-3 only (open rows)
- Turn 2: adds `## Criteria: INV-2` and `## Criteria: INV-3` sections below the table; every existing line unchanged
