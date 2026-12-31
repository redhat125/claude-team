---
name: team-close
description: Close a phase or project. Record lessons, clean up, and prepare a fresh session.
argument-hint: "[project slug]"
disable-model-invocation: true
---

Close out: $ARGUMENTS

1. Do the checks from /team-status.
2. List what went wrong: bugs found late, wrong assumptions, extra fix rounds.
   Show the minutes building, checking and fixing, and waiting for the owner, and
   the serious problems each checker found.
3. For each one that could happen again, propose ONE line for CLAUDE.md. Merge
   with an existing rule if there is one. Keep team lessons to 20 lines.
   Did real use show something about the users that "About this project" gets wrong
   or lacks? Propose that line too.
4. Read docs/team/FEEDBACK.md, where lessons about the team were written as they
   happened. Add any that are missing, join repeats, and leave out what is only
   true for this product. If lines are left, tell the owner the command to take
   them back: /improve-team <path to this FEEDBACK.md>, in the claude-team repo.
5. Sort the tech debt file named in CLAUDE.md: do before release, do later, drop.
6. Run ./secret.sh list. Offer to remove what nothing needs any more.
   List leftover worktrees and merged branches. Ask before removing any. Never
   remove one with unmerged work.
7. Show the owner all of this and wait for a yes before changing CLAUDE.md.
8. Commit in a docs pull request. Then tell the owner how to start the
   next phase in a fresh session: /exit, then claude --agent lead, then
   /team-go <slug>
