---
name: team-fix
description: Handle a bug or small change with only a builder and a reviewer. No brief or plan.
argument-hint: "[what is wrong or what to change]"
disable-model-invocation: true
---

Small job: $ARGUMENTS

1. Look at the code enough to describe the job. If it needs a design decision,
   touches more than one area, or is bigger than one pull request, stop and
   suggest /team-idea instead.
2. Write 1 to 3 pass/fail checks. For a bug, the first check is that the bug no
   longer happens.
3. Send a builder. For a bug, it must reproduce the bug before fixing it.
4. Send a NEW reviewer. What the change touches sets its level in
   docs/team/RULES.md, however small or urgent it is. For Full, add the tester, and
   security when the table says so.
5. Watch the checks on GitHub yourself, with a time limit. One that fails because of
   this change is a blocker. Maximum 2 fix rounds, blockers only, each by a new builder.
   One new reviewer checks each fix, plus whoever else found the blocker.
6. Give the owner the 4-line report and the pull request link.
