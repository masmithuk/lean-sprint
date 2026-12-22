# 0016 AI does every cheap step, hands expensive ones to a dev

Status: Accepted · Date: 2026-12-22 · Refines 0002; replaces the file-list part of 0014

**Context:** People did cheap steps by hand: pasting file lists, creating empty scripts, copying gap answers into `PROJECT.md` (#67).
**Decision:** If AI can do a step cheaply, it does it. Otherwise it hands over: one line saying what is needed and why, and what to paste back. Then stop.

| Cheap: AI does it | Expensive: hand to a dev |
|---|---|
| Input known and small: named files, one story, a list of file names | Finding where something lives by reading code |
| One pass, one output | Debug loops, fix-until-green |
| Saving its own output, after a yes | Running and watching builds or play tests |

| Skill | Change |
|---|---|
| `/dev-plan` | No list pasted: reads names only (`git ls-files`, source folders, cap 200); over the cap asks for a folder. Never opens files. A task may name a `(new file)` |
| `/dev-task` | Creates a `(new file)`; never overwrites |
| `/ba-criteria` | Gap answers update the criteria; after a yes, new rules go to `PROJECT.md` |

Re-saving changed criteria (extends 0015): GitHub gets a new comment, the latest wins; `BACKLOG.md` has that story's `## Criteria:` section replaced.
**Why:** Names cost little; opening files is what costs. Rejected: reading code to choose files; editing old issue comments.
**Consequences:** Less pasting. The dev still confirms the plan. A wrong `(new file)` costs one edit. Repos over the cap need one more answer.
**Revisit when:** 200 names pushes `/dev-plan` over its low cost target, or plans often name files that already exist.
