---
name: team-idea
description: Take a raw idea or chat handover to an approved brief.
argument-hint: "[path to idea file, or the idea in words]"
disable-model-invocation: true
---

Take this idea to an approved brief: $ARGUMENTS

1. Pick a short slug: two or three words with hyphens, such as book-lender. Tell
   the owner this is the project's short name. Work in docs/projects/<slug>/ on a new branch
   plan/<slug>. If given a file, copy its content to idea.md. If given words,
   write idea.md using docs/team/templates/idea.md. Keep the owner's own words
   and decisions. Mark what is missing.
2. Create STATUS.md from docs/team/templates/STATUS.md.
3. Send the researcher to write research.md.
4. Send product to write brief.md from idea.md and research.md.
5. Read both yourself. Fix contradictions by sending them back once.
6. GATE 1. Show the owner, in under 200 words: the verdict, what version 1 is,
   what was cut, the biggest risk, and any questions with your recommendation.
   If the honest answer is "don't build this", say so. If "About this project" in
   CLAUDE.md is missing or no longer fits, show your draft for it too, using
   docs/team/templates/about.md.
7. Wait. On yes, save that page, record the decision in STATUS.md, commit, and tell the owner
   to run: /team-plan <slug>
