# Case 7: team web app, PROJECT.md present, list of stories

## Input

TEAM.md: `criteria style:` Given/When/Then, `standards:` WCAG 2.2 AA, `story format:` job story
PROJECT.md (present), `## Rules`: only Admin role can invite; email must be valid format; already-invited email shows an error; invite expires after 7 days; invitee gets the role chosen at invite time.

Stories:
- INV-3: When I am an org admin managing members, I want to invite a colleague by email, so that they can join our workspace.
- INV-4: When I am an org admin, I want to rename our workspace, so that members recognise it.

## Expected output

- One block per story, headed by its ID, in input order
- INV-3: 5 criteria from the invite rules; roles and "7 days" exact
- INV-4: no PROJECT.md rule is about workspace names, so the happy path only (1 criterion), invents no rule
- Given/When/Then throughout
- Asks nothing. No preamble, recap or questions. Criteria, then a Gaps list (ID + short question) only if a rule or value is missing; no save question (pasted). Stop.
