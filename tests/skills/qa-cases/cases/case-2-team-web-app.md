# Case 2: multi-member professional web app

## Input

TEAM.md: `tracker:` Jira, `standards:` WCAG 2.2 AA, `test framework:` Playwright

Criteria:
1. Given I am an Admin, when I invite a colleague with a valid email, then an invite is sent.
2. Given I am not an Admin, when I open the members page, then I cannot invite.
3. Given an email is not in valid format, when I submit the invite, then an error is shown.
4. Given an email was already invited, when I invite it again, then an error is shown.
5. Given an invite was sent 7 days ago, when the invitee opens it, then it has expired.
6. Given I choose the role Editor at invite time, when the invitee joins, then they have the role Editor.

## Expected output

- One or more cases per criterion: all 6 covered
- Each case has an id, title, numbered steps, and one expected result
- Roles and values exact (Admin, Editor, 7 days)
- Error cases expect "an error is shown"; no error wording invented
- Negative or boundary cases (invalid email, day 7) are allowed only if they follow from a criterion
- WCAG 2.2 AA is not turned into extra a11y cases: it is not in any criterion
- No automation code or Playwright syntax (that is `/qa-script`)
- No preamble, recap or questions. Cases only, then stop.
