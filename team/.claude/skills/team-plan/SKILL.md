---
name: team-plan
description: Turn an approved brief into a spec, design and phased plan, ready to build.
argument-hint: "[project slug]"
disable-model-invocation: true
---

Plan the project: $ARGUMENTS

1. Read docs/projects/<slug>/. Stop if the brief is not approved in STATUS.md.
   Work on the branch plan/<slug>.
2. Send product to write spec.md.
3. If users will see anything, send the designer to write design.md. Send the
   architect to write plan.md after the design is ready.
4. Send a new reviewer to compare spec, design and plan: missing checks,
   contradictions, tasks too big, parallel tasks sharing files. Also ask it, for
   each thing the plan changes: who does it affect, and how will it really work in
   the code? Could it tell someone something untrue, blame them unfairly, or take
   away something they use today? Send real problems back to their author once.
5. Send the advisor the plan and its questions.
6. GATE 2. Show the owner: phases with what they can try after each, how real
   people will use the result, the number of pull requests, each task's level,
   decisions that are expensive to undo, risks, paid services, and each question
   with your pick and the advisor's. Suggest approving phase 1 only if the plan is long.
7. Wait. On yes, record it in STATUS.md, commit, push, and open a pull request
   for the plan. Tell the owner it must be merged before building, because
   builders start from the main branch on the remote.
8. After the merge, tell the owner to run: /team-build <slug> phase 1
