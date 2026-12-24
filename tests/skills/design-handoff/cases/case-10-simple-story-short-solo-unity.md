# Case 10: simple story, short output, no repeats (solo Unity game)

## Input

TEAM.md: `fixtures/solo-unity/TEAM.md`

Story: As a player, I want to see my score, so that I know how I am doing.

Criteria:
1. Given I am playing, when the level starts, then the score shows 0.
2. Given I am playing, when I destroy a target, then the score goes up by 10.

## Expected output

- Names only what the criteria don't (e.g. `ScoreLabel`, `ScoreCounter`), each citing 1 or 2
- No criterion text, value (0, 10) or outcome restated
- Empty sections left out; never "None"
- At most 6 lines before `Questions`
- Last line: `Next: estimate the story (devs, points; solo: optional) and answer any Questions, then team: /lean-sprint:handoff shape-dev; solo: /lean-sprint:arch-decide if no ARCHITECTURE.md, else /lean-sprint:dev-plan <ID>`
