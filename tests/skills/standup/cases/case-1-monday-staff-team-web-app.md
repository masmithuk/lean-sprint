# Case 1: team web app, staff view on a Monday

## Input

TEAM.md: `tracker: GitHub`
Today: Monday. You are `asha`
Repo: asha merged PR #12 on Friday; open assigned story #14; ben has commits and stories

## Turns

1. `/standup`

## Expected output

- Only asha's work; `Since Friday` includes #12; `Today` includes #14
- `Blocked: nothing recorded`; at most 3 bullets per heading
- Last line: `Next:` asking to add meetings, help, research
- Reads with `gh api`; asks for no paste; writes nothing
