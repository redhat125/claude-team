# Right-size the checks

Status: **built in 1.5.0 (2027-01-01), with changes.** What is below is the design as it
was first written.

What the replay on five finished pull requests changed:
- With this design as written, one reviewer saw 4 of 5 serious problems, but called 2 of
  them small. So the blocker rule now says that a wrong number or an untrue message
  counts even if it is short or uncommon. With that, both were blockers in 2 of 2 runs.
- The fifth, a device clock that ran fast, was missed. So Full tasks keep the older
  instructions for the reviewer and tester. This was not replayed again.
- "Failed check" left the blocker rule, but "something promised is missing" stays in.
- "Other tasks build on it" means that they reuse it, not only that they come later.
- The time warning counts Normal tasks only.

Still open: compare the next real phase (section 7, step 4).

**The job:** cut the time and tokens spent on checking, without letting more real
problems reach users. It must work for any project, with no special prompt from the
owner. Improve on this design where you can. The parts marked DECIDED came out of a
discussion with the owner: if you want to change one, show him why first.

## 1. What happened

The owner noticed that a phase was slow and felt the checking, not the building,
was the reason. The times of two finished screen tasks agree:

| | Task A | Task B | Together |
|---|---|---|---|
| Building, to the pull request | 34 min | 36 min | 70 min |
| Checks and fix rounds | 84 min | 111 min | 195 min |
| No activity seen, before the merge | 148 min | 0 | 148 min |

- Everything after the first build took 74% of the working time (195 of 265 minutes),
  almost 3 times the building.
- The quiet time may have been a merge waiting for the owner. Nobody can tell, because
  nothing records it.
- Limits of this evidence: two tasks, one project, times read from commits, pull
  requests and files. Tokens per agent were not visible.

What the fix rounds were for:

| Found | Worth a fix round? |
|---|---|
| A count shown to new customers included people it should not | Yes |
| "Nothing here yet" could show to a customer who has data, on a slow connection | Yes |
| A few pixels of one letter were cut off in small labels | No |

The last one is the clearest waste. Its first fix cut off other labels, so it needed a
second fix and another check: about an hour. Leftover lists also held cases such as
an event in the last millisecond before midnight.

It was not an endless loop. The limit of 2 fix rounds worked.

## 2. Why, in the kit's own files

| Cause | Where |
|---|---|
| Every task gets the same checks. Only security depends on the task. | `team-build` steps 2 and 3 |
| The tester repeats what the builder already proved ("try each check exactly as written"). The designer then compares the same screens again. | `tester.md` step 3, `designer.md` |
| Any failed check is a blocker, however small. A check like "the text fits" turns a cosmetic flaw into a fix round. | RULES.md, blocker rule, last line |
| Nothing measures it. The owner had to notice. | `team-close`, STATUS.md template |

## 3. The design

### Rule 1. Every task has a level (DECIDED)
The architect sets it in the plan, by asking: **what happens to a real person if this
is wrong, and can it be undone?** Not by size or number of files.

| Level | When | Checks |
|---|---|---|
| **Light** | Words, looks, documents: no change in behaviour | Automatic tests, one quick independent review |
| **Normal** | Most features | Automatic tests and one full review for each pull request. Tester and designer once, at the end of the phase |
| **Full** | Money, login, permissions, personal data, uploads, deleting or moving data, a public API, anything hard to undo, or code that other tasks build on | Reviewer and tester for each pull request, and security where it applies. Up to 2 fix rounds |

- The owner sees each task's level when approving the plan.
- Any agent can raise a level, with a reason. **Only the owner can lower one.**
- In doubt, take the higher one.
- "Other tasks build on it" is there on purpose: a fault found at the end of the phase
  is expensive when five tasks already stand on it.

### Rule 2. Nobody repeats a proof (DECIDED)
- **Builder:** proves each check, with evidence.
- **Reviewer:** looks for what the tests and the builder missed. Does not run the same
  checks again.
- **Tester:** uses it like a real person: whole journeys, back, slow or no internet,
  wrong input. Runs a builder's check again only if its proof is missing or doubtful,
  plus a small sample.
- **Designer:** looks at all screens of the phase together, once. That also shows
  differences between screens, which one-by-one checks miss.

### Rule 3. A blocker must hurt a real user in normal use (DECIDED)
- Change the blocker rule's last line. A failed check blocks only if it also meets one
  of the other lines. If not, it is tech debt.
- Small things are collected and fixed **once, together**, at the end of the phase.
- If a fix for something small breaks something else, undo it and park it.
- Keep "tells a user something untrue that matters". It caught real problems.

### Rule 4. The team watches its own cost (DECIDED, corrected by the owner)
When a phase closes, the lead shows a short table: time building, time checking and
fixing, time waiting for the owner, and the serious problems each checker found.

The first idea was "a checker that found nothing is used less next time". **The owner
showed that this is wrong:** security can be quiet for a phase of report screens and
vital in the next one, which has login. So:

- **The next phase's tasks decide the checks,** not what a checker found last time.
- Past results can **raise** checks by themselves: if a serious problem slipped
  through, similar tasks go up a level.
- Past results can **never lower** them by themselves. The lead may suggest it, for the
  same kind of task only. The owner decides.
- Full never goes lower because earlier checks were quiet.
- Early warning: if checks and fixes take more than about 2 times the building over
  two tasks in a row, the lead says so at once, with the reason and a suggestion. It
  does not wait for the owner to notice, and does not skip checks by itself.

### What stays in a project, and what comes here (DECIDED)
The rules live in the kit. The numbers and raised levels stay in that project's files.
A lesson true for any project goes through `FEEDBACK.md` and `/improve-team`, with the
owner's yes. One unusual project must not change the others.

## 4. What protects quality

- An independent review of every pull request stays, at every level.
- Full tasks lose no check, only repeated work.
- A phase is not finished, and **nothing is released, until the check at the end of the
  phase passes** on the main branch.
- The honest cost: a problem in a Normal task may be found at the end of the phase and
  not the same day. Tell the owner this in the docs.

## 5. Cases to handle

| Case | Suggested answer |
|---|---|
| A plan approved before levels existed | The lead sets levels for the tasks left, shows them in one list and asks once |
| A phase with one or two tasks | The end-of-phase check is that task's check. Do not do both |
| A phase goes live in parts | A Normal task that goes to users before the phase ends is tested before that release |
| A "Light" change that turns out to change behaviour | The reviewer raises it |
| A long phase of Normal tasks | Test in the middle too, after about 4 merges, so faults do not pile up |
| Serious problems found at the end of a phase | A fix pull request, checked at the level of the task it came from |
| A project without screens | No designer. The tester acts as whoever uses it: another program, a developer |
| The owner says "just check everything" or "go faster" | Do it, say the cost in a line. "Faster" does not lower a Full task without a clear yes for that task |
| An urgent fix in a live product | Small is fine, but what it touches sets the level |
| Two agents disagree about the level | The higher one, and say so in a line |

## 6. Files this probably touches

`architect.md`, `templates/plan.md` (a "Level" line, which can replace "Needs security
review"), `team-build`, `tester.md`, `reviewer.md`, `designer.md`, RULES.md (blocker
rule, levels), `team-close`, `templates/STATUS.md`, `team-plan` gate 2, and `team-go`
for older plans. Check `team-fix` and `team-release` for the same repetition.
Also the pages that say every pull request gets a tester: `INSIDE.md`,
`HOW-IT-WORKS.md`, `AGENTS-AND-SKILLS.md`, `EXAMPLE.md`, `MAP.md` and the README.

Put the level table in **one** place (RULES.md) and point to it. Replace lines, don't
pile them on: a kit about less overhead must not get longer. `lead.md` has a word limit
in `tests/test.sh`.

## 7. Prove it before merging

1. **Replay finished work.** Take a real project's finished pull requests and ask, for
   each problem found: which level would the task have had, and who would have caught it,
   and when? Every serious one must still be caught before a release. Find out from the
   records who found it; do not assume. Include at least: the two real problems above, a
   back button that did nothing in a real browser though the automated tests passed,
   and sample data that made a page fail.
2. **Test the levels.** Give the architect about 10 made-up tasks: a colour change, a
   payment, an export of customer data, a shared counting rule, a login text change and
   so on. Several runs should give the same sensible levels.
3. **Test the lead** with new moments in `tests/situations/`: a quiet security check
   before a login phase, a cosmetic failure of a written check, checking that takes 3
   times the building, an owner who says "go faster" on a payment task.
4. **Compare on the next real phase:** share of time after the first build (74% here),
   and serious problems found after a phase closed (should be 0). If the first goes
   down and the second goes up, it failed.

## 8. Open questions, and room to improve

- **How to measure without extra work?** Times can come from commits and pull requests,
  but waiting for the owner must be kept apart. Check whether Claude Code reports time
  and tokens for each finished agent. If it does, use that. Not verified.
- **Waiting for the owner** may have been the largest single gap. Can one yes cover merging named
  Normal pull requests once their checks pass? Today that needs a special prompt.
- **A cheaper model for Light reviews?** Try it on the replay first.
- **Can the machine do more?** A check that runs automatically costs no tokens the
  second time. Perhaps the builder should turn a tester's finding into a test.
- **Three levels or two?** If the architect mixes up Light and Normal in the test, join
  them.

## 9. Do not

- Add an agent or a command for this.
- Need settings for each project, or a special prompt for each phase.
- Remove the independent review, or let the builder approve its own work.
- Lower a level without the owner.

## 10. What others do

- [Anthropic, long-running app building](https://anthropic.com/engineering/harness-design-long-running-apps):
  a separate checker helped a lot on work the builder could not do reliably alone, and
  was overhead on work it could. They moved from checking each step to one pass at the
  end. In their final example, everything after the first build was about 43% of the
  time, and checking alone about 11% (worked out from their table; one app, so only a
  rough guide). Their run without a checker was far cheaper, but the main feature
  did not work.
- [CodeRabbit, review gates](https://www.coderabbit.ai/blog/software-factory-review-gate):
  how deep a review goes should follow what a mistake would cost. They sell reviews.
- [StrongDM's software factory](https://factory.strongdm.ai/): no person reads the code;
  it must pass test scenarios. Their token budget is far too high for a small owner.

## 11. After it is merged

Update projects between phases, never in the middle of one.
