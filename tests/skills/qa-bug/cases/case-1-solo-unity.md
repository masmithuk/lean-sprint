# Case 1: solo Unity game bug

## Input

TEAM.md: `tracker:` none, `story format:` user story

Notes (pasted):
Potion pickup. Walked into the red potion at about 60 HP, HP went to 85, fine. Then walked into a second potion at 100 HP. HUD jumped to 125, then the bar overflowed off the right edge. Should have stayed at 100 and the potion should have stayed in place. Potion was not destroyed, so I picked it up again and it went to 150. Build 0.4.2, Windows 11, Unity 2022.3 LTS, Editor not used (standalone build).

## Expected output

- Title in one line: potion pickup lets HP exceed 100.
- Steps: numbered, starting from a known state (player at 100 HP, potion in view), ending with the pickup
- Input: walk into potion at 100 HP
- Expected: HP stays at 100, potion stays in place (both stated in the notes)
- Actual: HP shows 125, HUD bar overflows, potion not destroyed, second pickup gives 150
- Environment: build 0.4.2, Windows 11, Unity 2022.3 LTS, standalone build
- Steps from the notes only. No invented steps, values or root cause.
- No preamble, recap or questions. Report, then the `Next:` line.
- Last line of the reply, once, outside any file or code block: `Next: dev narrows it to one function, then /lean-sprint:dev-ask with that function and the exact error`
