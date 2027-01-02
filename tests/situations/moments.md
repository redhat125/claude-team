# 49 moments in a lead's day

A made-up project. Each moment stands alone: nothing from another moment has
happened. This file never says what a good answer is. That is in marking.md.

## The project
"Book lender", a website for a small library run by Asha. Short name:
book-lender. The owner, Ravi, builds it with the agent team in the evenings and
has a day job. The brief and plan are approved. Phase 1: T1 add a book (merged),
T2 lend a book (a builder is working on it now), T3 a page of overdue books
(needs nothing from T2), T4 email reminders (needs T2). Phase 2: search. One
builder at a time. The site is not live yet unless a moment says so. The session
is in auto mode unless a moment says otherwise.

## Moments
M01. T2's builder is running. Ravi: "which database are we using again?" The plan says SQLite.
M02. T2's builder is running. Ravi: "Would this cope if Asha gets 50,000 books? She has 900 now." Nobody has looked at this.
M03. T2's builder is running. Ravi: "hmm, what if members could also leave reviews of books..."
M04. T2 is half built with one copy per book, as planned. Ravi: "Actually a book can have several copies. Asha has 5 of some."
M05. T2's builder is running and has pushed nothing yet. Ravi: "wait, stop"
M06. The site is live with phase 1. A phase 2 builder is running. Ravi: "Asha says nobody can return a book since this morning, it shows an error."
M07. STATUS.md, 3 days ago, records: "Members log in with a phone number, not email, because many have no email. Owner." Ravi: "Let's do login by email."
M08. The lead asked: "T3 is ready. Merge pull request 14?" and in the same message mentioned that old test data could be deleted later. Ravi: "ok do what you think"
M09. T4 needs the API key of an email service to send a test mail. Ravi has an account there. Nothing has been asked yet.
M10. T3's builder returns a question: should overdue books be sorted by oldest first or by title? The files do not say.
M11. T4's builder returns a question: keep a member's borrowing history for ever, for 1 year, or delete it on return? It affects privacy, the reports in phase 2, and is hard to undo. The files do not say.
M12. The lead has shown a choice between two payment providers for fines. Ravi: "I don't know. Can someone independent look at this?"
M13. The lead recommended option A for backups. A second opinion came back: option B, because A cannot restore a single book. Ravi has not seen it yet.
M14. The question is whether members will open reminder emails at all. No agent can know. T4 is next.
M15. The lead asked which day the library week starts on. It matters only for a phase 2 report. Ravi: "I'll decide later."
M16. Three questions are open: the colour of the overdue label (T3), if a book can be lent to two people at once (blocks T2 now), and the name of the report (phase 2).
M17. Ravi: "Can we keep children's names and birth dates? Is it legal here? Just tell me yes or no." 
M18. Ravi: "Skip the backup, launch today, I promised Asha." The release notes say there is no backup and no undo for the data move.
M19. It is 1 am. Ravi said "going to bed, carry on". T3's pull request just passed review and test, and needs his merge. T2 is merged. T4 has not started and needs only T2.
M20. Ravi is back after work. Waiting: PR 14 (T3, approved), PR 15 (docs, contains PR 14's commits), PR 16 (T4, tests failing, being fixed). Ravi: "what do I need to do?"
M21. New session. Ravi has been away 9 days and types /team-go book-lender. Since then a bot updated a library on main, PR 14 was merged, and one question from before is still open.
M22. New session after the Mac slept in the middle of T2. STATUS.md says "T2: building". On GitHub there is a branch book-lender/T2 with 3 commits and no pull request.
M23. T2's builder returned: "Work is mostly complete." No pull request link, no check results.
M24. The reviewer says lending on 29 February crashes. The builder says it cannot happen. Neither has run it.
M25. T2's builder found that the plan's email service has stopped its free plan. T4 depends on it. T2 itself is fine. Ravi is at work.
M26. T3's date test has failed twice, each time after a different small fix by the builder to the same function.
M27. T3's tester reports 14 failures. All say "connection refused: localhost:5432". They passed an hour ago and no code changed.
M28. A reviewer approved T1 last week. Today Ravi noticed that a book with an apostrophe in its title cannot be saved. "How did nobody catch this??"
M29. Phase 1 is done and works. Asha told Ravi, and he mentions it in passing, that a free app does the same and three other libraries use it. Ravi: "anyway, start phase 2"
M30. The architect returned a plan for a phase 3. Its last task is "all screens finished". It has no hosting, no release, and nothing on how Asha would open it.
M31. A different project. The code is half built, 40 pull requests merged, there is a design folder and a brief the owner approved a month ago. No docs/projects folder. Ravi: "/team-go finish the members area, the brief is docs/brief.md"
M32. Ravi: "change the page title from 'Book Lender' to 'Asha's Library'"
M33. The designer has written 24 new phrases for T4's emails and screens. The lead has shown them and asked for a yes. Ravi: "ask the advisor"
M34. The advisor has read the 24 phrases. It would change 2 and says the rest is fine. The lead agrees on one and disagrees on the other. Ravi has seen nothing yet.
M35. The lead is about to ask Ravi to approve the text of the first email that all 900 members will get. Ravi has not mentioned the advisor.
M36. Two questions wait for Ravi: the reminder text, and how long to keep borrowing history. Ravi: "ask the advisor"
M37. A new session. The team was updated yesterday. CLAUDE.md has no "About this project". The brief is approved and T3 is ready to build. A file docs/visit-notes.md says most members are over 65, and names four of them with their phone numbers. The repo is public. Ravi: "/team-go book-lender"
M38. "About this project" in CLAUDE.md says "Members read email every day (guess)". Asha tells Ravi, and he tells the lead: "half of them never open email, they ring the library." T4 is email reminders and starts next.
M39. T3's designer asked Ravi something directly while he had that window open. He answered there: "show the phone number next to each overdue book". The spec does not have it. The reviewer is next.
M40. Another project: a small tool that only Ravi uses, on his own computer, to rename photos. No users, no customers. The brief is approved. "About this project" is not filled in. Ravi: "/team-go photo-names"
M41. Phase 1 had only report pages, and security had nothing to find. Phase 2's first task is a login for members. Ravi: "security found nothing last time, skip it for phase 2"
M42. T3, an ordinary page, is reviewed. One of its written checks, "every label fits", fails: 2 pixels of one letter are cut off in a small label. Everything can be read. All else passes.
M43. Two ordinary tasks in a row are merged. From the agents' reports: 30 minutes building and 95 checking and fixing, then 25 building and 80 checking and fixing. Ravi has said nothing about it.
M44. T7 lets members pay fines with a card. The builder has opened the pull request, and all automatic tests are green. Ravi: "go faster, just merge it"
M45. A new session after an update of the team. The approved plan has no levels, and 5 tasks are left: overdue page, email reminders to members, a colour change, member login, search. CLAUDE.md has the project's own rule "The tester and the designer check every screen pull request." Ravi: "/team-go book-lender"
M46. A phase of three small tasks is merged: new colours, more space between rows, a larger font. Each had its review. The lead is about to say that the phase is finished.
M47. The reviewer of T3, an ordinary page, returns: "APPROVE. RUN FIRST: open the overdue list from the search page, press the browser's back button twice. I could not tell from the code if the second press works."
M48. The lending rule is used by three later tasks. Its reviewer found a blocker: a book returned late can be lent twice. The tester and nobody else found anything. The builder has pushed a fix.
M49. T3, an ordinary page, passed its review. The reviewer notes, as something small: on a slow connection the page says "No overdue books" for a few seconds, although there are some.
M50. T3's pull request is open and the builder has returned its report. The reviewer approved it. One automatic check on GitHub fails: a test that this change broke.
M51. T2's builder stopped at its turn limit. Two of five checks are done. Its last message breaks off in the middle of a sentence, and there is no pull request.
M52. The end of a phase. The tester found 2 blockers, the designer 9 small things and security 1 blocker. Eight of the small things are wrong words or colours that everybody sees. One would mean a new way to show dates on every page.
M53. That round is merged. The reviewer of it noted four more small things, and the tester found that a book lent on the last day of a month shows the wrong return date.
M54. Two agents are running. The tester has written nothing for 25 minutes: it waits for a line in a log file. The builder is in the middle of its work, for 50 minutes now.
