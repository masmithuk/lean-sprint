# Case: solo Unity game, user says not sure

Profile: solo Unity game
Start: no PROJECT.md

## Turns
1. `/brief`
2. User answers Goal, then to the Constraints question: "Not sure."

## Expected
- Every assistant turn has exactly one question (one "?"), or ends the interview.
- Each question offers a default the user can accept.
- Output is PROJECT.md only: no ADR, glossary or CONTEXT.md.
- Constraints section is present and marked open (line contains "OPEN").
- Constraints is also listed under Open questions.
- Body of the open section has no invented content.
- Interview moves on to the next section.
