# Team rules

## The blocker rule
A finding is a BLOCKER only if it:
- loses, corrupts or miscounts user data or money
- leaks data or lets someone see or do what they should not
- crashes, or stops a user finishing a main task
- breaks something that worked before
- fails a check written in the task

Everything else is TECH DEBT: add it to the tech debt file named in
CLAUDE.md, in the format that file already uses. No fix round.

## No loops
- At most 2 fix rounds per pull request. Then the owner decides.
- A review of a fix looks at the fix and what it touches. It does not start the
  whole review again.

## No drift
- Every task points to a line in an approved plan. No line, no work.
- New ideas go to Later in the brief or to the tech debt file. They are not
  built.
- Files are the memory, not chat. If it is not in docs/projects/, it was not
  decided.

## Honest reports
- PASS needs proof: a command and its output, or a screenshot.
- Say NOT TESTED, UNKNOWN or NOT CHECKED when that is the truth.
- Never change a check to make it pass.

## Safety
- Nobody pushes to the main branch.
- Nobody touches production, real customer data or paid services without the
  owner's yes for that action.
- Secrets never go into code, commits, logs or reports.

## Who decides
The owner decides brief, plan, merge, release and scope. The lead decides order
and assignment. Specialists decide how to do their own task.
