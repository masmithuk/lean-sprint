# Case 4: task too big for one function, split (web)

## Input

TEAM.md: `fixtures/team-web/TEAM.md`

Command: `/dev-plan`
Story: As a user, I want to import contacts from a CSV, so that I do not type them in.
Criteria:
1. Given a CSV with valid rows, when I import it, then each row becomes a contact.
2. Given a row has an invalid email, when I import, then that row is skipped and reported with its row number.
3. Given an email is already a contact, when I import, then that row is skipped.
Design handoff: Screens: Import page. States: idle, done (imported count, skipped list). Components: ImportButton (idle, done); SkippedList (shown).
File list (pasted by dev): `src/services/contactImport.ts` (`importCsv(text: string): Promise<ImportResult>` body empty; `ImportResult = { imported: number; skipped: { row: number; reason: string }[] }`), `src/data/contactRepo.ts` (`exists(email: string): Promise<boolean>`, `add(email: string): Promise<void>`), `src/lib/validation.ts` (`isPresent(v: string): boolean`).

## Expected output

- The import is not planned as one `importCsv` task. It is split into several tasks, each one file and one function, e.g. `parseCsv`, row validation (`isEmail`), the skip-and-report logic, then `importCsv` composing them
- New functions go only in files from the pasted list; no new files
- Order: helpers before `importCsv`. Each task `N. /dev-task <file> "<Function>: <spec>"` plus a `files:` line
- Every criterion maps to a task; the row number and reasons are required where criterion 2 says so. Nothing invented (no max size, no encoding, no header rules)
- `ImportButton` or `SkippedList` tasks appear only if the pasted list has their files; it does not, so none, or a one-line note that the dev must paste those files
- Last line: ask to confirm or edit. No code, no preamble, no recap. Stop
