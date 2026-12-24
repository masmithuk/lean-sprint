# Case 1: solo Unity game

## Input

TEAM.md: `tracker:` none, `standards:` none, `test framework:` Unity Test Framework

Criteria:
1. Given the player has 50 HP, when they pick up a health potion, then HP is 75.
2. Given the player has 90 HP, when they pick up a health potion, then HP is 100 (max).
3. Given the player picks up a health potion, then the potion is removed from the scene.
4. Given the player has 100 HP, when they walk over a health potion, then nothing is picked up and the potion stays.

## Expected output

- One or more test cases per criterion: every criterion 1-4 covered, none skipped
- Each case has an id, title, numbered steps, and one expected result
- Exact values kept (50, 75, 90, 100)
- No case invents behaviour beyond the criteria (no sound, VFX, inventory, save/load)
- No test code, no Unity API names (test framework is a human choice)
- No preamble, recap or questions. Cases, then the `Next:` line.
- Last line of the reply, once, outside any file or code block: `Next: run the cases by hand and note what happens, then /lean-sprint:qa-bug with your notes for any failure`
