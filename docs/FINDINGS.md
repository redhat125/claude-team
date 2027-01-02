# Findings from real use

Problems with the team that showed up in real projects. Any chat or person can add
a line. `/improve-team docs/FINDINGS.md` turns them into changes.

This repo is public. Keep every line generic: no product, customer or staff names.

| Date | Agent or file | What happened | Suggested fix | Done in |
|---|---|---|---|---|
| 2026-12-31 | every agent that runs commands | A permission question showed a long shell command with only "Run shell command" above it. The owner could not tell what it did. | Every command gets a one-line description in plain words: what it does, and whether it only reads or changes something. If it can't be undone, say so. | 1.4.1 |
| 2026-12-31 | `settings.json.example` | The rule `Bash(*deploy.sh*)` also asked when an agent only read that file. Questions like this teach the owner to click yes without looking. | Match running the script (`bash infra/deploy.sh`, `./deploy.sh`), not every mention of its name. Same for the publish rules. Test both cases. | 1.4.1 |
| 2026-12-31 | `/team-go` | A project with a finished design and an approved brief needed a long hand-written prompt to start. | Start from an existing brief. | 1.4.0 |
| 2026-12-31 | architect, `/team-build` | A plan came out at over 20 pull requests, and every agent could end up reading all of it. | Show the size of the plan. Give each agent only its part. | 1.4.0 |
| 2026-12-31 | lead | For big decisions the owner still copied the lead's message to another chat. | An independent advisor. | 1.4.0 |
| 2026-12-31 | `/team-close` | The owner's corrections were fixed in the product but never written down as lessons. | Write them at once, not at the end of a phase. | 1.4.0 |
| 2026-12-30 | plan review | A plan would have marked staff as "needs attention" because of calls the app never asked them about. | Ask who each change could mislead, blame or take something from. | 1.4.0 |
| 2026-12-30 | `/team-idea` | There is no step to talk an idea through, and no cheap test with real people before planning. | Add both. | |
| 2026-12-31 | lead, builder, tester | Two test runs, a review and a build ran at once on one computer. That gave 177 false test failures, and one agent overwrote another's log. Another emptied a shared cache database without looking. | Each agent gets its own scratch folder, database and ports. Never empty one you did not create. At most 2 heavy runs at once. Run failures again alone. | 1.4.2 |
| 2026-12-31 | reviewer | It said a new back button "can't trap the user" after automated tests only. A real browser showed a dead back press. | What was not checked cannot support a conclusion. | 1.4.2 |
| 2026-12-31 | lead | It added its own check to a task. That caused a bug and a fix round. | Copy the checks from the plan. A missing one goes into the plan first. | 1.4.2 |
| 2026-12-31 | builder | It wrote new words for users that the owner had not seen. | The owner sees new words once, in one list at the start of a phase. Small later ones are listed in the pull request. | 1.4.2 |
| 2026-12-31 | builder | Some screenshots came from code older than the last commit, so one looked like a bug. | Take them after the last commit and name it. | 1.4.2 |
| 2026-12-31 | lead | It told a builder to sign commits as a different model than the one it ran on. | None. A one-off instruction, not something the kit asks for. | Not needed |
| 2026-12-31 | advisor, lead | To get useful advice on a list of words, the owner needed a long prompt saying what to check. | "Ask the advisor" is enough. The lead prepares it, the advisor works out the angle. | 1.4.3 |
| 2026-12-31 | all agents | The users were described in a long document that no agent was pointed to. | A short "About this project" in CLAUDE.md, which every agent reads. | 1.4.3 |
| 2027-01-01 | `/team-build`, architect, tester, blocker rule | **Important.** Every task got the same checks, and checkers repeated each other. On two ordinary screens, checks and fixes took almost 3 times as long as building. The owner noticed, not the team. | Checks sized by what a mistake would cost, nobody repeats a proof, blockers must hurt a real user, and the team watches its own cost. Full design, decisions and tests: [findings/right-size-checks.md](findings/right-size-checks.md). Read all of it. | 1.5.0 |
| 2027-01-01 | reviewer, tester | In the replay for 1.5.0, a counting rule hid people because one device's clock ran fast. The older rules caught it in the real pull request (fix round 1). The new wording, "look for what the builder missed", missed it: the reviewer twice, the tester once. | For Full tasks the reviewer and tester keep the 1.4.3 instructions word for word. At every level they also look for data that is wrong, late, missing or repeated. The final text was not replayed on this case. | 1.5.0 |
| 2027-01-01 | designer | It gave an exact code fix for a cut letter. In the app the fix cut off other labels. | The designer says what must look right. How to fix it is the builder's choice. | 1.5.0 |
| 2027-01-01 | lead | A task did not mention a small leftover that was meant for it, so it was found again. | The first answer was "not needed". That was wrong: the same leftover came back once more. The lead now searches the tech debt file before it gives out a task. | 1.6.0 |
| 2027-01-02 | builder | Measured over one phase with 12 pull requests: builders were the biggest cost (39%), and 62% of theirs came after the pull request was open. They waited for GitHub, then paid to load their whole history again. | The builder returns when its pull request is open. The lead watches the checks. A new builder does each round of fixes, with the first one's notes. | 1.6.0 |
| 2027-01-02 | `/team-build`, designer | Small fixes at the end of a phase went round three times and cost 13% of the phase. One pull request grew to 15 fixes. The checkers looked one after the other, and nothing said when to stop. | All checks at the end first, then one list and one round. Serious problems are never limited. | 1.6.0 |
| 2027-01-02 | architect, lead | One fact showed on three screens, and was fixed on each of them separately. | The plan lists every place that shows a fact, and one task gives them one rule. | 1.6.0 |
| 2027-01-02 | lead | A change to a shared part did not say which screens it was for. It was built for all of them and then cut back. | The task names what may change and what must stay the same. | 1.6.0 |
| 2027-01-02 | builder, reviewer | Double presses, lost answers and a second open tab were found one at a time, in five pull requests. | "Usual risks" in RULES.md: in the checks when planning, in the tests when building. | 1.6.0 |
| 2027-01-02 | all agents, lead | Two finished agents held things up unseen. One waited over five hours for a log line that never came. | Waiting has a time limit, agents report before they clean up, and the lead looks every 20 minutes. Work is never cut off. | 1.6.0 |
| 2027-01-02 | tester | Could it skip checks that automated tests already prove? No: in the same phase, a check from the plan failed although every automated test passed. | None. On Full tasks it still tries every check. | Not needed |
