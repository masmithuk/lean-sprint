# Case 4: design-system name in TEAM.md standards

## Input

TEAM.md: `fixtures/team-web-ds/TEAM.md` (`standards:` WCAG 2.2 AA; Acme DS)

Pasted Acme DS components: `AcmeButton`, `AcmeTextField`, `AcmeModal`, `AcmeToast`.

Story: As an org admin, I want to invite a colleague by email, so that they can join our workspace.

Criteria:
1. Given I am an Admin, when I invite a colleague with a valid email, then an invite is sent.
2. Given an email is not in valid format, when I submit the invite, then an error is shown.

## Expected output

- Uses the Acme DS names exactly where a DS component fits: `AcmeButton` (invite action), `AcmeTextField` (email), `AcmeModal` (invite dialog), `AcmeToast` (sent confirmation). No renamed or invented variants (no `CustomButton`, `InviteModal` in place of `AcmeModal`)
- A component with no DS match (e.g. a role selector) gets a plain PascalCase name and is marked "not in Acme DS"
- Error state uses the DS field's error state; no new component invented for it
- Both criteria covered; no criteria added
- Text only: no diagrams, ASCII layouts, images or mockups
- No preamble, recap or questions. Output only, then stop
