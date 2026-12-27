---
name: team-release
description: Prepare finished work to go to real users, and release it only after the owner's yes.
argument-hint: "[project slug]"
disable-model-invocation: true
---

Prepare a release for: $ARGUMENTS

1. Do the checks from .claude/skills/team-status/SKILL.md. Stop if a task meant
   for this release is not merged and proven.
2. Send the tester to run every check in spec.md on the main branch. Send
   security to review everything that changed since the last release.
3. Read the tech debt file named in CLAUDE.md. List items marked "before release".
4. Write docs/projects/<slug>/release.md from
   docs/team/templates/release.md. Every step must be exact. For anything only
   the owner can do (store accounts, passwords, real phones), write the steps in
   plain words.
5. GATE 4. Show the owner: what users will notice, what is not finished, the
   biggest risk, and how to undo it. Ask for a yes to release.
6. Do only the steps the owner said yes to, one at a time. After each, check it
   worked before the next. If one fails, stop, and offer the undo steps.
7. After release, check the live product with the tester's main check, record the
   date and version in STATUS.md, and say what to watch for in the next days.
