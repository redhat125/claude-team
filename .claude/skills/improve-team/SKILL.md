---
name: improve-team
description: Improve the agent team in this repo from feedback collected in a project, or from a request in words.
argument-hint: "[path to a project's docs/team/FEEDBACK.md, or what should change]"
disable-model-invocation: true
---

Improve the team using: $ARGUMENTS

1. Read CLAUDE.md, docs/IMPROVE-THE-TEAM.md and docs/FINDINGS.md. Read the feedback.
2. For each item, find the file under team/ that caused it. Read that whole file
   and docs/team/RULES.md before proposing anything.
3. Decide for each item:
   - TEAM: would help any project. Propose a change.
   - PROJECT: true for one product only. It belongs in that project's CLAUDE.md.
   - WAIT: seen once and minor. Leave it until it happens again.
4. Show the owner a table: item, decision, file, exact words before and after.
   Prefer changing or removing a line over adding one. Say if a change could
   make another agent worse.
5. Wait for a yes. Then make only the approved changes on a new branch.
6. Raise VERSION: last number for wording, middle number for a new command,
   agent or step. Add an entry to CHANGELOG.md. Update README.md and docs/ if
   what the owner types or sees has changed.
7. Run: bash tests/test.sh. Fix what fails. If the lead changed, also follow
   "Test the lead's judgement" in docs/IMPROVE-THE-TEAM.md, if the owner agrees
   to the usage. Fill in "Done in" in docs/FINDINGS.md.
8. Commit, push the branch, open a pull request, and give the owner the link.
   Tell them how to update their projects after merging.
