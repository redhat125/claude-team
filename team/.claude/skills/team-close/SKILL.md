---
name: team-close
description: Close a phase or project. Record lessons, clean up, and prepare a fresh session.
argument-hint: "[project slug]"
disable-model-invocation: true
---

Close out: $ARGUMENTS

1. Do the checks from /team-status.
2. List what went wrong: bugs found late, wrong assumptions, extra fix rounds.
3. For each one that could happen again, propose ONE line for CLAUDE.md. Merge
   with an existing rule if there is one. Keep team lessons to 20 lines.
4. Separately, note anything the TEAM did badly that would hurt any project,
   such as an agent skipping proof or an unclear instruction. Add it to
   docs/team/FEEDBACK.md with the date, the agent, what happened and the fix you
   suggest. The owner takes these back to the claude-team repo.
5. Sort the tech debt file named in CLAUDE.md: do before release, do later, drop.
6. List leftover worktrees and merged branches. Ask before removing any. Never
   remove one with unmerged work.
7. Show the owner all of this and wait for a yes before changing CLAUDE.md.
8. Commit in a docs pull request. Then tell the owner how to start the
   next phase in a fresh session: /exit, then claude --agent lead, then
   /team-go <slug>
