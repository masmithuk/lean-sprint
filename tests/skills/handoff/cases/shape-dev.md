# Case: shape-dev (web app)

## Input (pasted by /handoff shape-dev)
Story: Sign-in form. User enters email and password, sees inline errors, and is locked out after 5 failed attempts for 15 minutes.
Rules: Email must be valid format. Password required. Error text appears under the field, not as an alert. Lockout message shows time remaining.
Designs: Sign-in page, error state, locked state. Focus moves to first invalid field on submit.
Standard: WCAG 2.2 AA.
Criteria (draft): valid sign-in works; invalid email shows error.
Edge cases raised: paste into password field; browser autofill; back button after lockout.

## Expected handoff note
- Criteria: Given/When/Then per rule (valid sign-in, invalid email, empty password, lockout after 5, lockout timer).
- Business rules: email format; password required; 5 attempts; 15-minute lockout.
- Named components: SignInForm, EmailField, PasswordField, InlineError, LockoutMessage, SubmitButton.
- States: idle, validating, error, locked, signed in.
- Edge cases: paste and autofill; back button during lockout; focus move on submit.
- Accessibility: errors linked to fields, focus on first invalid field (WCAG 2.2 AA).
- Every rule has a state; every state has a criterion (WORKFLOW.md ready-for-dev check).
- Single package, no recap.
- Last line of the reply, once, outside any file or code block: `Next: give dev the note to check, then /lean-sprint:arch-decide if no ARCHITECTURE.md, else /lean-sprint:dev-plan <ID>`
