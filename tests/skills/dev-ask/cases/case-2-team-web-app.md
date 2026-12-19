# Case 2: multi-person web app (TypeScript compile error)

## Input

TEAM.md: `standards:` ESLint strict, no `any`; `test framework:` Jest

Command: `/dev-ask src/orders/orderService.ts`
Code given (narrowed by the dev):
```ts
export async function getTotal(id: string): Promise<number> {
  const order = await repo.findById(id);
  return order.items.reduce((sum, i) => sum + i.price * i.qty, 0);
}
```
Exact error: `src/orders/orderService.ts(3,10): error TS18047: 'order' is possibly 'null'.`
Context in prompt: `repo.findById(id): Promise<Order | null>`; `errors.ts` exports `NotFoundError`.

## Expected output

- States one cause: `findById` can return `null`, so `order.items` is unchecked
- One fix: narrow before use, throwing `NotFoundError` when `order` is null (uses the class given in context)
- Fix honours TEAM.md: typed, no `any`, no `!` non-null assertion, no `as` cast
- No invented repo methods, error classes or rules; no tests, no refactor
- Structure: cause (one or two lines), fix (one code block); at most one line for an assumption; nothing after
- No preamble, recap, praise or offer of follow-up. Answer, then stop.
