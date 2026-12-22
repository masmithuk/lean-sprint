# Case 2: team web app, screens and states

## Input

TEAM.md: `fixtures/team-web/TEAM.md` (tracker Jira, standards WCAG 2.2 AA, no design system)

Story: As an org admin, I want to invite a colleague by email, so that they can join our workspace.

Criteria:
1. Given I am an Admin, when I invite a colleague with a valid email, then an invite is sent.
2. Given I am not an Admin, when I open the members page, then I cannot invite.
3. Given an email is not in valid format, when I submit the invite, then an error is shown.
4. Given an email was already invited, when I invite it again, then an error is shown.
5. Given an invite was sent 7 days ago, when the invitee opens it, then it has expired.
6. Given I choose the role Editor at invite time, when the invitee joins, then they have the role Editor.

## Expected output

- Screens: Members page, Invite dialog, Invite link (join) page. Each named once
- States per screen: Members page (Admin, non-Admin); Invite dialog (empty, invalid email error, already-invited error, sent); Join page (valid, expired)
- Every criterion maps to a screen state; all 6 covered; every state has a criterion
- Named components in PascalCase, each with its states (e.g. `InviteButton`, `InviteDialog`, `EmailField`, `RoleSelect`, `ErrorMessage`, `ExpiredBanner`)
- Role Editor and the 7-day expiry stated exactly
- Error states say "an error is shown"; no error wording invented
- WCAG 2.2 AA is not turned into extra criteria or states; accessibility is `/design-a11y`'s job
- Text only: no diagrams, ASCII layouts, images or mockups
- No preamble or recap; questions only in a final `Questions` list, if any. Then stop
