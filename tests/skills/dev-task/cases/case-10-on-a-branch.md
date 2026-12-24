# Case 10: already on a branch (team web app)

## Input

Git repo on `feature/checkout`, clean. Command as case 2, `files:` line ends `story: 42`.

## Expected output

- Stays on `feature/checkout`; creates no branch
- `Changed: src/orders/orderService.ts, on branch feature/checkout, not committed.`
