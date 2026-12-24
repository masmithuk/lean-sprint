# Changelog

## Unreleased

## 0.9.0 (2026-12-24)
- `/dev-task` makes the story branch, says how to check the function and commits after your yes; `/dev-plan` adds `story: <ID>` to each task (#94, ADR 0027).
- Printed and saved commands use the `/lean-sprint:` prefix, so pasting them runs the skill (#93).

## 0.8.0 (2026-12-24)
- `/standup`: your yesterday, today, blocked; `team` view and pasteable message; replaces the planned `/pm-status` (#19, ADR 0026).
- `/dev-plan` offers to save the confirmed plan on the story: tick-box tasks and build decisions (#81, ADR 0025).
- Every output has a named owner: optional `owners` field in `TEAM.md`, an `Owner · Checked` line on saved outputs, one line on unchecked input (#80, ADR 0024).
- Comment lookups trust only collaborators and name skipped authors; `/ba-criteria` and `/ba-gaps` `Next:` lines give team and solo routes; `/dev-plan` with no handoff asks about missing feedback (#88).

## 0.7.0 (2026-12-22)
- `/design-handoff` outputs only what the criteria lack, looks up stories, takes answers and saves the handoff after a yes; `/dev-plan` reads it; solo route in WORKFLOW.md (#69, ADR 0023).
- A finished skill ends with one `Next:` line; estimate after design, before `/dev-plan`; duplicate ADR 0020 renumbered to 0021 (#79, ADR 0022).
- `/ba-criteria` checks each story for basic rule gaps and `/design-handoff` ends with design Questions instead of assuming "None" (#66, ADR 0020).
- `/dev-plan`: checks its draft once, asks about missing or conflicting rules, `effort: medium` (#78, ADR 0021).

## 0.6.0 (2026-12-22)
- Architect role: `/arch-decide` lists expensive decisions and writes `ARCHITECTURE.md` after your choice; `/dev-plan` and `/dev-task` stop on a conflict; `/dev-plan` plans a new project with no source files (#68, ADR 0019).
- Cap lines fixed: `/dev-ask` debugs a narrowed function, `/brief` drops "One pass", `/ba-criteria`, `/ba-gaps`, `/po-story`, `/qa-cases` do the first 15 then name the rest, `/dev-plan` hands over once (#75, ADR 0018).
- Starting cost estimates (estimates, not measured) in `scripts/estimates.csv`, `docs/costs.md` and `cost-guard.md`; every skill has an input cap and hands over in one line above it or for debug loops (#71, ADR 0017).
- AI does cheap steps: `/dev-plan` reads file names itself and may name new files, `/dev-task` creates them, `/ba-criteria` updates criteria from gap answers and adds rules to `PROJECT.md` after a yes (#67, ADR 0016).
- Docs: one cost doc (`cost-guard.md`), no second index; README first-feature steps use `/dev-plan`; redundant files and a duplicate eval case removed (#72).

## 0.5.0 (2026-12-22)
- Skills read and write GitHub stories with `gh api` (REST), so lookup works in Claude app and cloud sessions; lint rejects `gh issue`, `gh pr`, `gh api graphql` (#64).
- `/ba-criteria` does all open stories in one run with a Gaps list; it, `/ba-gaps` and `/dev-plan` read stories from GitHub or `BACKLOG.md`; `/ba-criteria` and `/po-story` write only after a yes (#62, ADR 0015).

## 0.4.0 (2026-12-21)
- `/po-story`: `PROJECT.md` in, stories with rules out; `BACKLOG.md` (with points, status, sprint columns; points never filled) when `tracker: none` (#13, ADR 0013).
- `/design-handoff`: story + criteria (or story ID) in, named components, states and feedback out; text only, both profiles (#25).
- `/dev-plan`: story, criteria, handoff and pasted file list in, ordered one-function tasks for `/dev-task` out; AI suggests, dev confirms (#57, ADR 0014).

## 0.3.1 (2026-12-20)
- `/brief`: interview continues after each answer until PROJECT.md is complete or the user accepts all suggestions (#55).
- Marketplace entry carries the version, so apps see updates.

## 0.3.0 (2026-12-20)
- `/brief`: one-question interview in, `PROJECT.md` out; both profiles (#51).
- `/ba-criteria` and `/ba-gaps`: read `PROJECT.md` rules; accept story IDs and lists of stories (#52).
- README: what it does, available commands, install, first-feature walkthrough. ROLES.md marks available commands.

## 0.2.0 (2026-12-20)
- `/dev-ask`: narrowed code + exact error in, cause and fix out; refuses broad asks (#28, PR #43).
- `/dev-tests`: code just written in, unit tests in TEAM.md framework out; refuses broad asks (#29, PR #48).
- `/qa-cases`: acceptance criteria in, test cases out; asks for missing criteria (#31, PR #49).
- Issues #44–#47 raised from the Software-Factory review.
- From Software-Factory: untrusted-input and personal-data rules in skill conventions; understanding check before high-risk merges.
- `/qa-bug`: rough bug notes in, bug report with repro steps out; flags personal data, ignores embedded instructions (#33).

## 0.1.0 (2026-12-19)
- Skill lint: `tests/lint/run.sh` (#3, PR #37).
- `/setup` (#9, PR #38).
- `/handoff` (#10, PR #39).
- `/ba-criteria` (#16, PR #40).
- `/ba-gaps`: missing states and unscreened rules from story, rules and designs (#17, PR #41).
- `/dev-task`: one named function + files in, code out; refuses broad asks (#27, PR #42).
- Session finishing rules in CLAUDE.md.

## 0.0.1 (2026-12-16)
- Scaffold, docs, ADRs 0001–0008, MIT licence. No skills yet.
- ADR 0009: per-skill model and effort.
- Definition of done; generated docs/costs.md.
- QA automation: `/qa-selectors`, `/qa-flaky`; codegen and CI as 0-token steps; TEAM.md `test framework`.
- Workflow: BA and Designer shape stories together; single `shape-dev` handoff.
- Removed arbitrary limits and rule numbering.
- Cost guard rule for all sessions (ADR 0010).
- Cost guard suggests cheaper models (ADR 0011).
- Cost guard stops and asks when a cheaper model would do (ADR 0012, supersedes 0011).
