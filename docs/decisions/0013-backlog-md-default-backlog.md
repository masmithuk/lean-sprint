# 0013 BACKLOG.md is the default backlog

Status: Accepted · Date: 2026-12-21

**Context:** `/po-story` needs somewhere to put stories. Solo devs and small teams often have no tracker (`tracker: none`).
**Decision:** With `tracker: none` or empty in `TEAM.md`, stories go to `BACKLOG.md` (ID, story, rules, size S/M/L, suggested priority + reason, points, status todo/doing/done, sprint). With any tracker set, `/po-story` prints stories for pasting and writes no file.
**Why:** A plain file costs 0 tokens to read back, works for both profiles, and the user's row order is their priority. Rejected: tracker API calls (cost, auth, hooks banned) and always writing a file (duplicates the tracker).
**Consequences:** Re-runs append only; the PO reorders by hand. Size is a suggestion; points are human-only (empty until refinement); sprint is filled by humans when done. Other skills may read `BACKLOG.md` if present. Format is a new public file: renames need an ADR.
**Revisit when:** Most users set a tracker, or `BACKLOG.md` grows past what one read handles cheaply.
