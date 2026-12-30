# Findings from real use

Problems with the team that showed up in real projects. Any chat or person can add
a line. `/improve-team docs/FINDINGS.md` turns them into changes.

This repo is public. Keep every line generic: no product, customer or staff names.

| Date | Agent or file | What happened | Suggested fix | Done in |
|---|---|---|---|---|
| 2026-12-31 | every agent that runs commands | A permission question showed a long shell command with only "Run shell command" above it. The owner could not tell what it did. | Every command gets a one-line description in plain words: what it does, and whether it only reads or changes something. If it can't be undone, say so. | |
| 2026-12-31 | `settings.json.example` | The rule `Bash(*deploy.sh*)` also asked when an agent only read that file. Questions like this teach the owner to click yes without looking. | Match running the script (`bash infra/deploy.sh`, `./deploy.sh`), not every mention of its name. Same for the publish rules. Test both cases. | |
