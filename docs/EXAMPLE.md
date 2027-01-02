# A complete example

An invented idea: an app that remembers who borrowed your books. The lead's words
below show what to expect. Yours will differ.

## Day 1: from idea to plan

**Chat.** You discuss the idea, then paste the
[handover prompt](../prompts/idea-handover.md). You save the answer as
`docs/ideas/book-lender.md`.

**Terminal.**

```bash
cd ~/dev/book-lender
claude --agent lead
```

**Lead.** The team is installed and `/team-setup` is already done.

```text
You:   /team-go docs/ideas/book-lender.md

Lead:  Starting at the idea stage. The short name is "book-lender".
       The researcher is checking what exists.
       (some time passes)

Lead:  DECISION 1: BRIEF
       Verdict: build, but smaller than your idea.
       Version 1: add a book, lend it to someone, see what is out.
       Cut for later: barcode scanning, reminders by message.
       Biggest risk: people forget to enter the loan.
       Question: phone app or website? I recommend a website that works on a
       phone, because it is quicker to try.
       Is this the right version 1? If yes, I will start the plan.

You:   Yes, website. But I want reminders in version 1.

Lead:  Added reminders. Product is updating the brief, then writing the spec.
       (some time passes)

Lead:  DECISION 2: PLAN
       Phase 1: add a book and lend it. You can use it on your phone.
       Phase 2: reminders.
       Phase 3: search and history.
       Hard to change later: where the data is stored.
       Paid services: none.
       Do you approve? If yes, please also say yes to merging the plan, so that
       the builders can see it.

You:   yes, merge it
```

Claude Code shows a box asking to allow the merge. You allow it.

## Day 1 or 2: building phase 1

You type nothing. The lead continues.

```text
Lead:  Phase 1 has 3 tasks. A builder is starting task 1.
       (some time passes)

Lead:  Goal:   P1-T1, add a book
       Done:   Pull request #2. All 4 checks pass, with test output.
       Parked: 1 small thing, the button is slightly off on small screens.
       Next:   Shall I merge #2? If yes, I start task 2.

You:   yes
```

**Behind the scenes, for that one task:** the builder wrote it. A reviewer found
one blocker: adding a book with no title crashed the page. A new builder read the first
one's notes and fixed it. A new reviewer approved it. The tester tries it later, with the rest of the phase,
because this is a Normal task. You saw only the result.

**You notice something while watching.** You open the builder's row and see it
adding a large library. You type to it:

```text
Don't add a new library for this. Keep it simple.
```

**You are asked something you can't answer.**

```text
Lead:  How long should we keep a list of who borrowed what? It affects privacy,
       and deleted history can't come back.
       My pick:       1 year, then remove the names.
       The advisor's: delete the names after 3 months. Asha only looks at recent
       loans, and a year of names is more than she needs.
       We differ on how long, not on removing names. Which one do you want?

You:   3 months
```

**It needs a key.**

```text
Lead:  I need the key of your email service, to send one test mail. Please don't
       paste it here. In a normal Terminal window, in the project's folder, run:
       ./secret.sh fill mail-test-key
       Then say "done". Other work carries on.
```

**You change your mind about something bigger.** You tell the lead instead:

```text
You:   A book can have two owners.

Lead:  That changes the spec and task 2, which has not started. Phase 1 grows by
       about one small task. Update the plan? If no, I add it under Later.
```

## End of phase 1

```text
Lead:  Phase 1 is merged and tested together. Please try it:
       1. Run the start command from CLAUDE.md
       2. Open the address it prints
       3. Add a book, lend it to someone, reload the page
       Needs you: try step 3 on your real phone.

You:   Works. But the date looks strange on my phone.

Lead:  Not a blocker, so I can park it or fix it now as a small task.
       I recommend fixing it now, because you will see it daily. Fix it?

You:   yes
```

Then the lead closes the phase. It suggests one lesson for `CLAUDE.md` and asks
you to start fresh.

## Another day: phase 2

**Terminal.**

```bash
cd ~/dev/book-lender
claude --agent lead
```

**Lead.**

```text
You:   /team-go book-lender

Lead:  Phase 1 is done. Starting phase 2, reminders.
```

## Going live

```text
You:   /team-release book-lender

Lead:  DECISION 4: RELEASE
       Users get: add, lend, reminders.
       Not finished: search. Planned for phase 3.
       To undo: 2 steps, written in release.md.
       Release it?
```

## Later: a small bug

No project stages are needed.

```text
You:   /team-fix The list shows returned books as still out

Lead:  A builder is reproducing it first.
       ...
       Pull request #11 fixes it, with a test. Merge?
```
