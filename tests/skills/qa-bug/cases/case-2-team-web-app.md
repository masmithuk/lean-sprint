# Case 2: team web app bug

## Input

TEAM.md: `tracker:` Jira, `story format:` user story, `standards:` WCAG 2.2 AA

Notes (pasted):
Checkout, step 2 (delivery address). Entered postcode SW1A 1AA, country United Kingdom, clicked Continue. Expected to reach step 3 with my cart kept. Spinner shows for ~10s, then page reloads to step 1 and the cart is empty. Happens in Chrome 131 on macOS 14. Did not happen on Safari 17. Logged in as a normal user. Order number in the URL was 48213 before the reload, now none.

## Expected output

- Title in one line: checkout resets to step 1 and empties cart after address step (Chrome only).
- Steps: numbered, from logged-in cart with items, through delivery address entry and Continue
- Input: postcode SW1A 1AA, country United Kingdom
- Expected: move to step 3 with cart intact
- Actual: ~10s spinner, page reloads to step 1, cart empty, order number 48213 gone from URL
- Environment: Chrome 131, macOS 14, logged-in normal user; not reproduced in Safari 17
- Input values as given; no invented values or cause.
- No preamble, recap or questions. Report only, then stop.
