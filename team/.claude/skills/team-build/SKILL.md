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
2. REVIEW: send a NEW reviewer the pull request. If the task touches login,
   permissions, payments, personal data, uploads or a public API, also send
   security.
3. TEST: send the tester the pull request and its checks.
4. If there are blockers, send only the blockers to the SAME builder, then
   review and test the fix. Maximum 2 fix rounds. After that, stop and give the
   owner your recommendation.
5. Add tech debt to the file named in CLAUDE.md, in its own format. No fix round
   for it.
6. GATE 3. Give the 4-line report and the pull request link. Ask the owner to
   merge it. Carry on with tasks that do not depend on it. If several wait, list
   them in the order to merge, with one line each.
7. After the merge, pull main and update STATUS.md.

At the end of the phase, send the tester to check the whole phase on main. If
"How to run this repo" in CLAUDE.md is still blank or wrong, propose the correct
commands. Give the owner numbered steps to try the phase, starting from opening
the app, and list every NEEDS OWNER check. Commit STATUS.md and the tech debt
file in a docs pull request. Do not start the next phase until the owner says so.
