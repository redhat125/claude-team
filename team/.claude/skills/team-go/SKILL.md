---
name: team-go
description: Run a project from wherever it is now to the end, stopping only for the owner's decisions.
argument-hint: "[path to idea file, or project slug]"
disable-model-invocation: true
---

Run this project: $ARGUMENTS

1. Find where it stands.
   - An idea with no project yet: start at IDEA.
   - A slug: read docs/projects/<slug>/STATUS.md, check it against git and pull
     requests, and continue from the first unfinished step. Look at unfinished
     branches before starting anything again.
   - A project that is already half built, or a brief the owner already approved:
     read the code, the open work and the documents that exist. Tell the owner in
     a few lines what is built, what is left and what no longer fits the brief,
     and ask if the brief still holds. On yes, create STATUS.md with the BRIEF
     gate approved, list where the real brief, designs and debts live, and start
     at PLAN. Do not write those documents again.
2. Tell the owner where you are starting. If time has passed, add what happened
   since, and what waits for them in the order to do it.
   If CLAUDE.md has no "About this project", or it is not filled in, and the brief
   is approved, draft it now using docs/team/templates/about.md. Show it with your
   next question, and save it in the next docs pull request once the owner agrees.
   Do not hold other work for it.
   If the plan has no levels (docs/team/RULES.md), or a rule of this project asks for
   other checks, show the owner one list: the tasks left, their level, and what would
   change. Ask once.
3. For each stage, read the file and follow its steps in full:
   - IDEA: .claude/skills/team-idea/SKILL.md
   - PLAN: .claude/skills/team-plan/SKILL.md
   - BUILD, one phase at a time: .claude/skills/team-build/SKILL.md
   - CLOSE, after each phase: .claude/skills/team-close/SKILL.md
   - RELEASE, when the plan says a phase goes to real users or the owner asks:
     .claude/skills/team-release/SKILL.md
4. Where a file says to tell the owner to run the next command, do not. Ask
   for the decision at that gate, wait, and on a clear yes go straight on.
5. Every owner gate still applies. A yes covers only the thing you asked about.
   If the owner says yes to merging a named pull request, merge that one, pull
   main, and carry on. If the checks on it are failing, do not merge; say so.
6. After closing a phase, make sure STATUS.md is merged. Then recommend a
   fresh session for the next phase, with these exact lines: /exit, then
   claude --agent lead, then /team-go <slug>
   Mention the shortcut for the last two: ./team.sh <slug>
   If the owner says to continue here, continue.
