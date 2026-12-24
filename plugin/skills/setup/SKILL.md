---
description: When a team sets conventions: answers in, TEAM.md out.
disable-model-invocation: true
model: haiku
effort: low
---
Input: answers to the seven TEAM.md questions (tracker, story format, criteria style, standards, test framework, model/effort, owners: GitHub username per role, or one name if solo). Ask once for any missing answer, in one message.
Cap (estimate of ~200k tokens a run): 100 lines. One pass, no loops. Over it, or asked to debug, search code or watch builds: one line (what to do, why: too costly for AI, what to paste back), then stop.

Write TEAM.md with these fields, in this order:

```
tracker:        
story format:   
criteria style: 
standards:      
test framework: 
model/effort:   
owners:         
```

Rules:
- Unsure on tracker, standards or test framework: write `none`. Never guess a tool.
- Unsure on story format, criteria style or model/effort: leave the value empty.
- `owners`: `<role>: <username>` pairs (roles `pm`, `po`, `ba`, `designer`, `architect`, `dev`, `qa`), or one name for all roles. Drop any `@`. Unsure: leave empty.
- Copy other answers as given. Add no fields.

Output: TEAM.md, then the `Next:` line. Stop.

End a finished reply (not asking, refusing or handing over) with this last line, never in a file, comment or code block; don't run it:
`Next: check TEAM.md, then /lean-sprint:brief`
