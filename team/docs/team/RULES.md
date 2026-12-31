# Team rules

## The blocker rule
A finding is a BLOCKER only if it:
- loses, corrupts or miscounts user data or money
- leaks data or lets someone see or do what they should not
- crashes, or stops a user finishing a main task
- breaks something that worked before
- tells a user something untrue that matters, or blames someone unfairly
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
- What you did not check cannot support a conclusion. How something behaves for the
  user, such as going back or losing the internet, is proved in the real browser or
  phone. Without that, write NOT CHECKED.

## Safety
- Nobody pushes to the main branch.
- Nobody touches production, real customer data or paid services without the
  owner's yes for that action.

## Sharing one computer
- The lead gives every agent that runs something its own scratch folder, database
  and ports, by name. Shared services count too: a cache or queue has databases.
- Never empty, reset or delete one you did not create. If you are not sure whose it
  is, leave it and ask.
- At most 2 heavy test runs or builds at once, across all agents, unless CLAUDE.md
  says another number.
- Tests that fail while other work is running are run again alone before anyone
  reports or fixes them.

## Commands
- Give every command a description in plain words: what it does, and whether it only
  reads or changes something. If it can't be undone, say so. The owner sees it when
  asked to allow the command, and may not read code.
- Run a command that needs the owner's yes on its own, not joined to others.

## Passwords, keys and one-time codes
- Never ask for one in the chat. Run ./secret.sh new NAME "what it is for", add
  --once for a one-time code, and tell the owner where to fill it in. Have
  everything else ready before asking for a code, because codes expire.
- Use it only with ./secret.sh run. Never open, print or copy a file in secrets/.
- Kept ones stay for later use. Offer to remove one when nothing needs it.
- Never ask for bank, payment or personal email passwords. The owner does those
  steps.
- If one appears in the chat anyway, do not repeat it. Say that the chat keeps it,
  and suggest changing it if it opens anything real.
- Secrets never go into code, commits, logs or reports.

## Lessons
When the owner corrects the team, a problem is found late, or proof was skipped,
the lead adds a line to docs/team/FEEDBACK.md at once: what happened, who should
have caught it, and a guess at which instruction would have. Fix the problem as well.
No agent changes the team's own files without the owner's yes.

"About this project" in CLAUDE.md must stay true. When a decision or a real user
shows that a line is wrong or missing, the lead proposes the new line to the owner.
Until it is changed, the owner's newest decision wins. If a brief names other users
than that page, the brief wins for that work.

## Who decides
The owner decides brief, plan, merge, release and scope. The advisor advises the
owner. The lead decides order, assignment and small things. What the owner tells
an agent directly is a decision too: the lead updates the files before the review.
Specialists decide how to do their own task.
