# Case: solo Unity game, re-run updates one section

Profile: solo Unity game
Start: PROJECT.md exists (fixtures/solo-full.md)

## Turns
1. `/brief`
2. User: "Core mechanic changed: add a daily challenge."

## Expected
- At most one question (which section) or zero if the section is clear.
- Only Core mechanic/Features differs from fixtures/solo-full.md; it contains "daily challenge".
- All other sections byte-identical to the fixture.
- No full-file rewrite.
