# Case 2: team web app, ordered tasks

## Input

TEAM.md: `fixtures/team-web/TEAM.md`

Command: `/dev-plan`
Story + criteria: `fixtures/team-web/story.md`
Design handoff: `fixtures/team-web/handoff.md`
File list (pasted by dev): `fixtures/team-web/files.md`

## Expected output

- Four tasks, each `N. /lean-sprint:dev-task <file> "<Function>: <spec>"` plus a `files:` line; ready to run
- Each task names exactly one file and one function. Files and functions come only from the pasted list, except `isEmail` which is new in the existing `src/lib/validation.ts`
- Order, dependencies first: `validation.ts isEmail` → `inviteService.ts sendInvite` (error if `findByEmail` finds one, else `create`) → `InviteDialog.tsx handleSubmit` (invalid email or already invited: show an error; else call `sendInvite`) → `MembersPage.tsx` (render `InviteButton` for Admin only)
- The MembersPage task names a function, e.g. the component or a `canInvite` helper; a new helper is allowed only in `MembersPage.tsx`
- Every criterion 1-4 maps to at least one task, shown as `(criteria n)`; every task maps to a criterion
- Error wording not invented: "an error is shown". No email regex, rate limit, expiry or role rules beyond the criteria
- No code, no preamble, no recap. Last line: ask the dev to confirm or edit. No repo exploration. Stop
