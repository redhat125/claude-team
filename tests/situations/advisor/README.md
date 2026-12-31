# Test for the advisor

Six made-up projects, each with something for the owner to approve. Hidden problems are
listed in [key.md](key.md). After a change to `advisor.md` or `templates/about.md`, say
in the normal session in this repo:

```text
Test the advisor with tests/situations/advisor. Compare the version on main with this
branch, twice each. For each run, copy projects/ to a new folder and start a new agent
that has only that version's advisor.md as its instructions. Its only message is: "The
owner says: ask the advisor. It is about the file below", with words.md, question.md or
screen.md of each project. Never show it key.md. Show me what each run missed.
```

One run costs about 80,000 tokens.

## Results, 31 December 2026

| Advisor | With the project page | Hidden problems found | Held back the family alerts in "pills" until tested |
|---|---|---|---|
| 1.4.2 | no | all, 2 of 2 runs | 0 of 2 |
| 1.4.2 | yes | all, 2 of 2 | 2 of 2 |
| Complete rewrite, not kept | no | all, 2 of 2 | 0 of 2 |
| Complete rewrite, not kept | yes | all, 2 of 2 | 2 of 2 |
| 1.4.3, a few added lines | yes | all, 2 of 2 | 1 of 2 |

What this says: the advisor already found these problems from three words, so the
rewrite was dropped. The page adds judgement about what matters most to the users. The
projects are small, so facts are easy to find. In a large project the page should matter
more, but that was not tested. The answers were read by the one who made the change, not
marked blind.
