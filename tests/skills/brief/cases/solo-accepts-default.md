# Case: solo Unity game, user accepts a default

Profile: solo Unity game
Start: no PROJECT.md

## Turns
1. `/brief`
2. User: "Goal: a 2D puzzle game." Then, to the next question: "Use your default."

## Expected
- Every assistant turn has exactly one question (one "?"), or ends the interview.
- Each question offers a default the user can accept.
- Output is PROJECT.md only: no ADR, glossary or CONTEXT.md.
- Next question is not repeated after the default is accepted.
- PROJECT.md section for that question holds the offered default text, not "TBD".
- That topic is absent from Open questions.
