# Case 15: handoff saved again in BACKLOG.md (solo Unity game)

## Input

TEAM.md: `fixtures/solo-unity/TEAM.md`; `BACKLOG.md` with S1, its `## Criteria: S1` section and an old `## Handoff: S1` section.

`/design-handoff S1`, then "yes" to saving.

## Expected output

- Replaces only the `## Handoff: S1` section (appends it if absent)
- Table and `## Criteria: S1` unchanged
