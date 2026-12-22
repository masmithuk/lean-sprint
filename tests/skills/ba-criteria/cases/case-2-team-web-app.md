# Case 2: multi-member professional web app

## Input

TEAM.md: `criteria style:` Given/When/Then, `standards:` WCAG 2.2 AA, `story format:` job story

Story: When I am an org admin managing members, I want to invite a colleague by email, so that they can join our workspace.
Rules: only Admin role can invite; email must be valid format; already-invited email shows an error; invite expires after 7 days; invitee gets the role chosen at invite time.

## Expected output

- Given/When/Then, matching TEAM.md `criteria style`
- One criterion per rule: 5 criteria
- Roles named exactly as in the input (Admin, invitee); 7 days stated exactly
- Error criteria say an error is shown; no error wording invented
- A criterion may cite WCAG 2.2 AA only if it is in TEAM.md `standards:` and tied to a rule; no extra a11y criteria beyond the 5
- No preamble, recap or questions. Criteria, then a Gaps list (ID + short question) only if a rule or value is missing; no save question (pasted). Stop.
