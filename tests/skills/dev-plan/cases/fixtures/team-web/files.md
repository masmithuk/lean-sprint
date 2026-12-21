src/lib/validation.ts: exports `isPresent(v: string): boolean`. No email check.
src/data/inviteRepo.ts: `findByEmail(email: string): Promise<Invite | null>`, `create(email: string): Promise<Invite>`.
src/services/inviteService.ts: `sendInvite(email: string): Promise<void>` throws `Error("not implemented")`.
src/components/InviteDialog.tsx: React. Renders `EmailField` and `ErrorMessage`. `handleSubmit(email: string)` body empty. Props: `onClose`.
src/components/MembersPage.tsx: React. Has `user.role` ("Admin" | "Member"). Renders `InviteButton` always.
