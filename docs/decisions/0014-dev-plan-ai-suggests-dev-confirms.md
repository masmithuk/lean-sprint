# 0014 /dev-plan: AI suggests tasks, dev confirms

Status: Accepted · Date: 2026-12-21

**Context:** ROLES.md gives the dev approach, files and signatures. Devs still spend time turning a story into `/dev-task` inputs. Exploring code to do it is the costly part.
**Decision:** `/dev-plan` turns story + criteria + design handoff + a file list the dev pastes into ordered tasks (one file, one function, `/dev-task` input format). The dev confirms or edits the list. Exploring the repo stays human: with no file list it asks for file names in one line. Too-big tasks are split; missing criteria are asked for. `model: sonnet`, `effort: low`: it orders and splits from given text, no code writing.
**Why:** The dev keeps ownership of approach; AI saves only the drafting. Pasted names cost far less than reads. Rejected: AI reading the repo (cost, drift into "build feature X") and auto-running the tasks (skips the dev's check).
**Consequences:** ROLES.md Developer: approach stays human, plan is "AI drafts, dev confirms". Bad plans cost one edit, not a session. Plan quality depends on the pasted list. Effort `low` is below the code-reasoning row in SKILL-CONVENTIONS; revisit if evals show weak splits.
**Revisit when:** Evals show splits or ordering fail at `low`, or devs routinely rewrite most of the list.
