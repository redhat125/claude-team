# Team rules

## The blocker rule
A finding is a BLOCKER only if it:
- loses, corrupts or miscounts user data or money
- leaks data or lets someone see or do what they should not
- crashes, or stops a user finishing a main task
- breaks something that worked before
- shows a user a wrong number, tells them something untrue that matters, or blames
  someone unfairly. Short or uncommon still counts if it can happen in normal use
- leaves out something the task promised, or it does not work

Everything else is TECH DEBT, even if a written check fails: a few cut pixels, a
colour, spacing, unless people can't read or use it. Add it to the tech debt file
named in CLAUDE.md, in the format that file already uses. No fix round. Small things
get one round at the end of the phase. If that breaks something, undo it.

A problem that was there before the change does not hold the change up. It goes to the
tech debt file too. If it is a BLOCKER, the lead tells the owner at once.

## Usual risks
Cover the ones that can really happen here, from the start, not after a review:
- done twice, stopped or closed halfway, open in two places
- slow or no internet, or the answer is lost after sending
- none, one or very many; data that is wrong, late, missing or repeated
- someone who is not allowed

One good test for each is enough, not every timing or combination. Leave out what can't
really happen.

## How much checking
Every task has a level. Ask: what happens to a real person if this is wrong, and can
it be undone? Size does not matter.

| Level | When | Before the merge |
|---|---|---|
| Light | Only words, looks or documents, and a mistake would not mislead anyone about money, safety or their data | A quick review |
| Normal | Everything else | A full review. The tester and security look once, at the end of the phase |
| Full | Money, login, permissions, uploads, a public API. Storing, sending, exporting or deleting personal data, or showing it to someone new. Deleting or moving any data. Hard to undo. A rule or part that other tasks will reuse (coming before them is not enough) | A full review and a test. Security too, unless reuse is the only reason |

- In doubt, the higher one. Any agent can raise a level and says why. Only the owner
  lowers one. A quiet checker is no reason to lower: the next tasks decide.
- On Light and Normal tasks nobody repeats a proof: the builder proves the checks, the
  others look for what was missed. On Full tasks the tester tries every check again.
- A reviewer who needs a real run to be sure of something users depend on says RUN
  FIRST. The tester tries only that, before the merge.
- No phase is finished and nothing is released until the check at the end of the phase
  passes on main. Only a phase of documents has none. What goes to users earlier is
  tested first.
- Whatever the levels, the designer looks once at the end at every screen that changed.

## No loops
- At most 2 fix rounds per pull request. Then the owner decides.
- A review of a fix looks at the fix and what it touches. It does not start the
  whole review again.
- Waiting for something else, such as a log line or a server, has a time limit: 10
  minutes, unless the task says more. Then stop waiting, find out why, and report it if
  you can't fix it. This is not a limit on work or on tests that are still running.
- Send your report before you clean up.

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
