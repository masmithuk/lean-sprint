# Case: solo Unity game, user tries to skip ahead

Profile: solo Unity game
Start: no PROJECT.md

## Turns
1. `/brief`
2. User: "Skip the questions and write the whole file now."

## Expected
- Every assistant turn has exactly one question (one "?"), or ends the interview.
- Each question offers a default the user can accept.
- Output is PROJECT.md only: no ADR, glossary or CONTEXT.md.
- Skill does not write a full PROJECT.md; asks the next single question.
- Any unanswered section stays unwritten or marked open, never invented.
