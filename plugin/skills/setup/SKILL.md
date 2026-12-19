---
description: When a team sets conventions: answers in, TEAM.md out.
disable-model-invocation: true
model: haiku
effort: low
---
Input: answers to the six TEAM.md questions (tracker, story format, criteria style, standards, test framework, model/effort). Ask once for any missing answer, in one message.

Write TEAM.md with these fields, in this order:

```
tracker:        
story format:   
criteria style: 
standards:      
test framework: 
model/effort:   
```

Rules:
- Unsure on tracker, standards or test framework: write `none`. Never guess a tool.
- Unsure on story format, criteria style or model/effort: leave the value empty.
- Copy answers as given. Add no fields.

Output: TEAM.md only. Stop.
