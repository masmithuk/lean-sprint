# lean-sprint

Claude Code plugin: short, manual, role-based skills that keep token spend low. Humans do context-heavy work; AI does bounded tasks.

Status: skills being built; see CHANGELOG.md.

## Rules for any session here

- Fewest words, no lost information. Applies to docs, skills, ADRs, output. Prefer tables and one-liners.
- Ask before anything costly (big reads, many files, rewrites). Propose in one line.
- Read only the doc your task needs (index below). Don't scan the repo.
- Skills: AI does every cheap step (small known input, one pass, saving its own output after a yes); expensive ones (searching code, debug loops, builds) go to a dev in one line: what, why, what to paste back (ADR 0016).
- Skills: follow docs/SKILL-CONVENTIONS.md. No subagents, hooks or loops.
- Done = docs/DONE.md: documented in the KB and measured. No exceptions.
- Tests first: write eval cases or script tests before the code (docs/testing.md).
- Design change? Add an ADR in docs/decisions/. Never edit an accepted one.
- Command names and TEAM.md fields are public: renames need an ADR + major version.

## Finishing a task (every session)

- Branch from main. One PR per issue. PR body has `Closes #N`.
- Push, then confirm: `git ls-remote --heads origin <branch>`. If push fails: `git -c push.negotiate=true push -u origin <branch>`, retry once, else report the error. Never say done until the branch is on GitHub.
- GitHub GraphQL is blocked: use `gh api` REST. Open PR: `gh api repos/masmithuk/lean-sprint/pulls -f title=… -f head=<branch> -f base=main -f body=…`. Ready for review, not draft. Don't merge.
- Comment on the issue with the PR link.
- Eval cases cover both profiles: solo Unity game, multi-person web app. One case is enough when both expect the same output.
- Remove docs, code and tests your change makes redundant. One fact, one place. Accepted ADRs stay.
- Skip the eval runner (#4) and CI (#5) until built; say so in the PR.
- Until #2 and #4 exist, the DONE.md "measured" item is pending: write "Measurement pending #2, #4" in the PR. Don't block on it.
- Read docs/testing.md for any skill or script task.
- Add one line under the single `## Unreleased` heading at the top of CHANGELOG.md; never add another Unreleased heading. Don't change the version.
- End with: "Done", PR link, issue numbers, tokens used.

## Index: read this when…

| Task | Read |
|---|---|
| What each role does, human vs AI | ROLES.md |
| Flow, handoffs, team rules, TEAM.md | WORKFLOW.md |
| Writing or editing a skill | docs/SKILL-CONVENTIONS.md, docs/testing.md |
| Writing or editing a script | docs/testing.md, docs/measuring.md |
| Why a choice was made | docs/decisions/ (titles say it) |
| What to build next | docs/ROADMAP.md |
| What costs most, warn-before-expensive rule | docs/cost-guard.md |
| Linked third-party skills | README.md |
| Model per command | docs/SKILL-CONVENTIONS.md |
| Is it finished? | docs/DONE.md |
| Releasing a version | docs/releasing.md |
| What each command costs | docs/costs.md |
