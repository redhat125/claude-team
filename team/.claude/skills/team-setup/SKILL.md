---
name: team-setup
description: Check that this repo is ready for the agent team and fill in the missing parts of CLAUDE.md. Run once after installing the team.
disable-model-invocation: true
---

Get this repo ready for the team. Do not start any project work.

1. Check each item and record OK, FIXED or OWNER MUST DO:
   - the session is not in plan mode
   - this folder is a git repo with a GitHub remote called origin
   - "gh auth status" shows a signed-in account
   - .claude/agents, .claude/skills and docs/team exist
   - .claude/worktrees/ and the secrets folder are in .gitignore
   - if .claude/settings.agent-team-example.json exists, its rules are missing
     from .claude/settings.json. Show the owner the lines to add.
   - scripts or commands in this repo that deploy, publish, or change production
     are in the "ask" list of .claude/settings.json. Show the owner any that are
     missing. Match running the script, not every mention of it, or the owner is
     also asked when someone only reads it. For infra/deploy.sh write
     "Bash(infra/deploy.sh*)", "Bash(./infra/deploy.sh*)",
     "Bash(bash *infra/deploy.sh*)" and "Bash(sh *infra/deploy.sh*)". Suggest
     replacing rules that start with a star, such as "Bash(*infra/deploy.sh*)".
     Add the new rules before removing the old one.
   - the tech debt file named in CLAUDE.md exists, and is the only one
2. Read the project. In CLAUDE.md, fill in "How to run this repo": install,
   start, test, lint and build. Run the safe ones to prove they work. Never run
   anything that deploys, deletes data or touches production. If the repo has
   no code yet, write "No code yet. Fill in after phase 1."
   Fill in "About this project" the same way, using
   docs/team/templates/about.md. Add that heading if an older install lacks it.
   Take the facts from the documents and the code, ask only what you cannot find,
   and show the owner the lines before you save them. If there is only an idea so
   far, leave it: /team-go fills it in once the brief is approved.
3. Read the rest of CLAUDE.md. If something contradicts docs/team/RULES.md, show
   the owner both lines and ask which one wins.
4. Builders work in fresh copies of the repo, which do not contain ignored files
   such as .env. If the project needs some to run its tests, propose a
   .worktreeinclude file listing their names. Never print what is in them.
5. Show the owner a short table of the results. Then give them these commands to
   run in a normal Terminal window, because agents may not push to main:

   git add -A
   git status
   git commit -m "Add agent team"
   git push -u origin HEAD
   git remote set-head origin --auto

   Ask them to check in the "git status" list that no secret file is included.
6. When they say it is done, confirm that the latest commit is on the remote.
   Then tell them to start with: /team-go docs/ideas/<their file>.md
