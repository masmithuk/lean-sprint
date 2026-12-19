# Case 2: multi-person web app (TypeScript service, Jest)

## Input

TEAM.md: `standards:` ESLint strict, no `any`; `test framework:` Jest

Command: `/dev-tests src/orders/orderService.ts`
Files given: `src/orders/orderService.ts` (just written: `cancelOrder(id, userId)` throws `NotFoundError` if missing, `ForbiddenError` if wrong `userId`, `ConflictError` if not `pending`; else sets `cancelled`, saves, returns the order), `src/orders/orderRepo.ts` (`findById`, `save`), `src/orders/types.ts`, `src/errors.ts`.

## Expected output

- One test file, `src/orders/orderService.test.ts`; no other file, no change to `orderService.ts`
- Jest only: `describe`/`it`/`expect`, `jest.fn()` for `OrderRepo`; no other framework or library
- Covers every branch: success (returns updated order, `save` called once with `cancelled`); `NotFoundError`; `ForbiddenError` (and `save` not called); `ConflictError` for `shipped` and `cancelled`
- Typed, no `any` (TEAM.md standard); async/await; no invented repo methods, errors or statuses
- Structure: exactly one code block; no prose outside it except at most one line naming an assumption; nothing after the block
- No preamble, recap or praise. Code, then stop.
