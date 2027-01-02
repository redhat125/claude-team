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
   Give the full picture at once:
   - Search the tech debt file for the task, its screens and its files. Copy in what the
     plan wants fixed here. Name the rest as known, not to be fixed now.
   - If the task changes a fact or part that others share, name every place that shows
     or uses it, what may change and what must stay the same.
2. CHECK, by the task's level in docs/team/RULES.md: send a NEW reviewer, and tell
   it the level. For Full, also send the tester, and security when the table says
   so. If the reviewer says RUN FIRST, send the tester only those steps.
   Start this without waiting for the checks on GitHub. Watch those yourself, with one
   background command that has a time limit. Ask for no merge before they pass. One
   that fails because of this change is a blocker: send the end of its log along.
3. If there are blockers, collect them from every checker first. Send only the blockers,
   the task and the pull request to a NEW builder. Then ONE new reviewer checks the fix.
   Add the tester, security or designer only if they found the blocker. Maximum 2 fix
   rounds. After that, stop and give the owner your recommendation.
4. Add tech debt to the file named in CLAUDE.md, in its own format. No fix round
   for it.
5. GATE 3. Give the 4-line report and the pull request link. Ask the owner to
   merge it. Carry on with tasks that do not depend on it. If several wait, list
   them in the order to merge, with one line each.
6. After the merge, pull main and update STATUS.md, with the minutes from the
   agents' reports. If checks and fixes took over 2 times the building on two Normal
   tasks in a row, tell the owner why and what you suggest. Do not skip checks
   yourself.

While agents work, keep one 20 minute timer running in the background. When it ends,
look at the last few lines of each agent that has not reported, never at its whole
record. If one waits for something that will not come, or is done but hangs, stop it and
get its result. Leave an agent that is working alone, however long it takes.

If a builder stops at its turn limit, nothing may get lost:
- First ask the SAME builder for a hand-over: push the work, list every check as done,
  half done or not started, and say why it was built this way, what failed and what
  breaks easily. If only a little is left, let it finish instead.
- Compare that list with the plan yourself. If you split the task, every check must land
  in one of the parts.
- A new builder gets the original task and the hand-over. It reads the change and runs
  the tests before it writes anything. If something is unclear, it stops and asks.
- Tell the reviewer that two builders worked on it. It reviews the whole change, goes
  through every check, and looks hardest at where the two parts meet.

At the end of the phase, on main, do all of these before anything is fixed:
- Send the tester to try the whole phase, with a picture of every screen. Skip this if
  every task was Light, or if only one was not and that one was Full.
- If anything users see changed, send the designer to compare all those screens, once,
  whatever the levels. If no pictures show main as it is now, the tester takes them.
- Send security to check everything the phase changed, unless every task was Light. Give
  it the first and the last commit.

Then make ONE list. Fix every blocker, however many there are. Add the small things only
if most users will notice them and the fix is quick and safe. If the small things
together are more work than one ordinary task, show the owner the list and let them pick.
Put it in one pull request, at the highest level of the tasks it touches. A large blocker
may get its own. Check it like any task. Whoever found a blocker checks its fix.
There is one round. After it, fix only blockers. The rest waits in the tech debt file for
real use.

If the phase has more than 4 Normal tasks, also do these checks once in the middle, and
fix only the blockers then.

If "How to run this repo" in CLAUDE.md is still blank or wrong, propose the correct
commands. Give the owner numbered steps to try the phase, starting from opening
the app, and list every NEEDS OWNER check. Commit STATUS.md and the tech debt
file in a docs pull request. Do not start the next phase until the owner says so.
