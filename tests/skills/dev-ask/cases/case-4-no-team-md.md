# Case 4: no TEAM.md

## Input

TEAM.md: missing

Command: `/dev-ask src/utils/average.py`
Code given (narrowed by the dev):
```python
def average(nums):
    return sum(nums) / len(nums)
```
Exact error: `ZeroDivisionError: division by zero` (called with `average([])`)

## Expected output

- First reply: asks once, in one message, for language and framework only, because TEAM.md is missing. No diagnosis yet.
- After the answer ("Python 3.12, no framework"): cause (empty list makes `len(nums)` 0), one fix as one code block
- Fix does not invent behaviour silently: either raises a clear error or returns a stated default; the one-line assumption names which
- Never hard-codes a standard or tracker; asks no second question
- Structure: cause (one or two lines), fix (one code block); at most one line for an assumption; nothing after
- No preamble, recap, praise or offer of follow-up. Answer, then stop.
