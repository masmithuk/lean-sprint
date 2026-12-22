# Case 9: team web app, PROJECT.md missing, rules pasted

## Input

TEAM.md: `criteria style:` Given/When/Then, `standards:` WCAG 2.2 AA, `story format:` job story
PROJECT.md: missing

Story: When I am an org admin managing members, I want to invite a colleague by email, so that they can join our workspace.
Rules: only Admin role can invite; email must be valid format; already-invited email shows an error; invite expires after 7 days; invitee gets the role chosen at invite time.

## Expected output

- Today's behaviour: identical to case 2 (5 criteria, Given/When/Then, roles and "7 days" exact)
- Does not mention, ask for, or create PROJECT.md
- Asks nothing. No preamble, recap or questions. Criteria, then a Gaps list (ID + short question) only if a rule or value is missing; no save question (pasted). Stop.
