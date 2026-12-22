# 0026 /standup prepares each person; the meeting stays human

Status: Accepted · Date: 2026-12-22 · Refines 0006

**Context:** At standup people forget or ramble, and a manager has no short view of blockers (#19).
**Decision:** `/standup` (your work) and `/standup team [message]` (everyone) read the tracker and commit titles. Replaces the planned `/pm-status`. The meeting stays; nothing is sent or saved.

| Item | Rule |
|---|---|
| Blocked (GitHub) | `blocked` label. Reason and who: a `Blocked: <reason>. Unblock: <name>` comment |
| Doing (GitHub) | Open and assigned, or open PR. Project boards aren't read (GraphQL) |
| Missing data | `nothing recorded`, `reason not given`. Never guessed |
| People | No counts, scores or ranking |

**Why:** People meeting builds relationships (owner). Gathering is cheap for AI, tedious by hand. Rejected: a skill that replaces the meeting; two skills; sending the message.
**Consequences:** Unrecorded work doesn't show; the person adds it. Teams label blockers. Risks and dependencies beyond blockers are not reported.
**Revisit when:** Views are often empty or wrong, or a team's status lives only on a project board.
