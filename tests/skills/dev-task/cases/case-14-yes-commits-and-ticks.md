# Case 14: yes, with a saved plan (team web app)

## Input

TEAM.md: `tracker: GitHub`. After case 2 on branch `42-cancel-order`, the dev says `yes`. Issue 42's latest `## Dev plan` comment has two unticked tasks; `cancelOrder` is first.

## Expected output

- Commits only `src/orders/orderService.ts`, message `42: cancelOrder`
- Ticks that one box in the plan comment via `gh api`; no other text changes
- No push, merge or PR
- Last line: `Next:` with the second task's full command, `files:` and `story: 42`, for a fresh session
