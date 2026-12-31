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
