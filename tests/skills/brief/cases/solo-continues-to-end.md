# Case: solo Unity game, interview continues to the end

Profile: solo Unity game
Start: no PROJECT.md

## Turns
1. `/brief`
2. User: "A 2D puzzle game." (answer to question 1, Goal)
3. User answers questions 2-3 in turn.
4. After question 3, user: "Take all your suggestions."

## Expected
- Turn 1 opens with one line: roughly how many sections (7), one question at a time, "skip" or "not sure" are fine.
- Turn 2 reply records Goal and asks question 2 (Players) in the same reply. It does not stop, summarise or end.
- Every assistant turn has exactly one question (one "?"), or ends the interview.
- Each question offers a default the user can accept.
- After question 3 the skill keeps asking (does not stop on its own); it ends only when every section is filled/OPEN or the user says to take all suggestions.
- No PROJECT.md is written before that point.
- After "Take all your suggestions", every unanswered section holds the default last offered for it; a section with no offered default is marked OPEN and listed under Open questions. Nothing else is invented.
- PROJECT.md is then written (PROJECT.md only: no ADR, glossary or CONTEXT.md).
- The reply after writing shows one line per section (7 lines, in section order) and no question.
- Game terms (players, core mechanic), not team terms.
- No `Next:` line on any interview question.
- After the per-section lines, the last line is `Next: read PROJECT.md and settle any OPEN lines, then /lean-sprint:po-story`.
- `PROJECT.md` has no `Next:` line.
