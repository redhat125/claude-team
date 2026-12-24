---
name: team-status
description: Check the real state of a project against git and pull requests, and correct STATUS.md.
argument-hint: "[project slug]"
disable-model-invocation: true
---

Check the project: $ARGUMENTS

If no project is named, list every folder in docs/projects/ with its Now and
Next lines, ask which one, and stop.

Use git, pull requests and test results as the truth, not earlier messages.

1. Compare plan.md with merged pull requests, open pull requests and branches.
2. Mark each task DONE (with proof), IN PROGRESS, NOT STARTED or UNKNOWN.
3. List any work that has no line in the plan. That is drift.
4. Correct STATUS.md.
5. Tell the owner in under 150 words: where we are, what is stuck, what
   drifted, the next step. Do not start any work.
