# Case: qa-dev (web app)

## Input (pasted by /handoff qa-dev)
Build: staging, Chrome 130 on Windows, commit def5678.
Steps: 1. Submit sign-in with empty email. 2. Enter a valid email. 3. Submit again.
Input: email field, then password field.
Expected: inline error clears once the email is valid.
Actual: error stays under the email field until the page reloads. Console shows no errors.

## Expected handoff note
- Steps: the three steps, numbered, exact.
- Input: field values used; browser and build named.
- Expected vs actual: error clears vs error persists until reload.
- Scope: Chrome only so far; note other browsers not tested.
- No recap; one bug per note.
