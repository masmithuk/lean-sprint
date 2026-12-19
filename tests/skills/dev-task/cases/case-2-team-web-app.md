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
- Structure: exactly one code block; no prose outside it except at most one line naming an assumption; nothing after the block
- No preamble, recap or praise. Code, then stop.
