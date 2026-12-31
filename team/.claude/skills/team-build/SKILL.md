---
name: team-build
description: Build one phase of an approved plan, with build, review, test and fix handled by the team.
argument-hint: "[project slug] phase [number]"
disable-model-invocation: true
---

Build this phase: $ARGUMENTS

Before starting:
- Pull the main branch. Confirm the approved plan is on it. If not, stop.
- Read STATUS.md. Skip tasks already merged. Continue unfinished ones.
- List the phase's tasks and their order to the owner in a few lines, then go.
- If the phase needs words for users that the owner has not approved yet, main error
  messages included, show them all once in one list. Only the screens that use them
  wait for the answer. Small ones added later follow the same style, are listed in
  the pull request and do not stop the work.

For each task, in dependency order. Never run more builders at once than CLAUDE.md
allows (1 if it does not say):
1. BUILD: send a builder the task, its checks and the exact files to read. Give
   every agent only its own part of the plan, by heading or line numbers.
   Branch name: <slug>/<task id>. Copy the checks from the plan, word for word. If
   one is missing, add it to the plan first and tell the owner. Your own extra
   ideas go to Later. Follow "Sharing one computer" in docs/team/RULES.md.
2. CHECK, by the task's level in docs/team/RULES.md: send a NEW reviewer, and tell
   it the level. For Full, also send the tester, and security when the table says
   so. If the reviewer says RUN FIRST, send the tester only those steps.
3. If there are blockers, send only the blockers to the SAME builder. Then ONE new
   reviewer checks the fix. Add the tester, security or designer only if they found
   the blocker. Maximum 2 fix rounds. After that, stop and give the owner your
   recommendation.
4. Add tech debt to the file named in CLAUDE.md, in its own format. No fix round
   for it.
5. GATE 3. Give the 4-line report and the pull request link. Ask the owner to
   merge it. Carry on with tasks that do not depend on it. If several wait, list
   them in the order to merge, with one line each.
6. After the merge, pull main and update STATUS.md, with the minutes from the
   agents' reports. If checks and fixes took over 2 times the building on two Normal
   tasks in a row, tell the owner why and what you suggest. Do not skip checks
   yourself.

At the end of the phase, on main:
- Send the tester to try the whole phase, with a picture of every screen. Skip this if
  every task was Light, or if only one was not and that one was Full.
- If anything users see changed, send the designer to compare all those screens, once,
  whatever the levels. If no pictures show main as it is now, the tester takes them.
- A blocker gets a pull request at the level of its task. Fix the small things
  together in one.
If the phase has more than 4 Normal tasks, also do this once in the middle.

If "How to run this repo" in CLAUDE.md is still blank or wrong, propose the correct
commands. Give the owner numbered steps to try the phase, starting from opening
the app, and list every NEEDS OWNER check. Commit STATUS.md and the tech debt
file in a docs pull request. Do not start the next phase until the owner says so.
