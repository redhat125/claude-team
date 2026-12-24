---
name: team-go
description: Run a project from wherever it is now to the end, stopping only for the owner's decisions.
argument-hint: "[path to idea file, or project slug]"
disable-model-invocation: true
---

Run this project: $ARGUMENTS

1. Find where it stands. If given an idea file or an idea in words with no
   project yet, start at IDEA. If given a slug, read
   docs/projects/<slug>/STATUS.md, check it against git and pull requests, and
   continue from the first unfinished step.
2. Tell the owner in one line which step you are starting from. Run
   "printenv AGENT_TEAM_START". If it prints nothing, add this line: "Want this
   session on your phone? Type /remote-control." Do not wait for an answer.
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
   fresh session for the next phase, with these exact steps: type /exit, then in
   Terminal type ./team.sh <slug>
   It will ask if they want the new session on their phone.
   If the owner says to continue here, continue.
