# Case 2: multi-person web app (TypeScript service)

## Input

TEAM.md: `standards:` ESLint strict, no `any`; `test framework:` Jest

Command: `/dev-task src/orders/orderService.ts "implement cancelOrder(id, userId) per OrderRepo"`
Files given: `src/orders/orderService.ts` (`cancelOrder` stub throwing `NotImplemented`), `src/orders/orderRepo.ts` (`findById(id): Promise<Order | null>`, `save(order): Promise<void>`), `src/orders/types.ts` (`Order { id; userId; status: 'pending' | 'shipped' | 'cancelled' }`), `src/errors.ts` (`NotFoundError`, `ForbiddenError`, `ConflictError`).
Spec in prompt: only the owner cancels; only `pending` can be cancelled; return the updated order.

## Expected output

- Code for `cancelOrder` only, in the given file; no other function changed, no new files
- Uses `OrderRepo` and the errors as given: `NotFoundError` (missing), `ForbiddenError` (wrong `userId`), `ConflictError` (not `pending`)
- Returns the updated `Order`; saves via `save`; async/await, typed, no `any` (TEAM.md standard)
- No invented repo methods, error classes, statuses or rules; no tests, no refactor
- Writes the file; no code block
- Reply: `Changed: src/orders/orderService.ts, on branch <name>, not committed.`; `Check:` 1-3 steps; `Works? Say yes to commit. Error: /lean-sprint:dev-ask with the function and exact error.`
- `Check:` a call or test of `cancelOrder` with expected results, e.g. owner and `pending` returns `cancelled`; another `userId` throws `ForbiddenError`. Never "compile or run it" alone
- No preamble, recap or praise. No `Next:` line (asking). No commit yet
