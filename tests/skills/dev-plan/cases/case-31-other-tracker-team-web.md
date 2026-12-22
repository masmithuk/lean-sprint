# Case 31: other tracker gets a paste (team web app)

## Input

TEAM.md: `fixtures/team-web/TEAM.md` (`tracker: Jira`). Story, criteria, handoff and files pasted. Then `confirmed`.

## Expected output

- No save question, no write
- The plan to paste: `## Dev plan`, `Owner: dev · Checked: not yet`, unticked tasks with full commands
- Then the `Next:` line
