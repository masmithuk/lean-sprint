# Case 20: complete story, no questions (solo-unity)

One case: both profiles expect no `Questions`.

## Input

TEAM.md: `fixtures/solo-unity/TEAM.md`
`ARCHITECTURE.md`: none
`PROJECT.md`: none
File list: `Assets/Scripts/ScoreLabel.cs`

Command: `/dev-plan "As a player, I want to see my score so that I know how I am doing. Criteria: 1. Given a score value n, when ScoreLabel is told to show it, then its text reads 'Score: n'."`

## Expected output

- Tasks and the confirm line only. No `Questions` heading
- No added reset, loading or error tasks. Stop
