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

| Advisor | Project page | Marks out of 16, two runs | Told the owner to keep the family alerts in "pills" off |
|---|---|---|---|
| 1.4.2 | no | 14.5 and 15 | 0 of 2 |
| 1.4.2 | yes | 15 and 15 | 2 of 2 |
| Complete rewrite, not kept | no | 15.5 and 16 | 0 of 2 |
| Complete rewrite, not kept | yes | 15.5 and 16 | 2 of 2 |
| 1.4.3, a few added lines | yes | 15.5 and 15.5 | 1 of 2 |

Marked by a separate agent that did not know which version wrote what. 1 = names the
problem, half = avoids it in the new text but does not tell the owner why, 0 = missed.
Nobody got a 0. For "backup", more than 80 words also costs half a mark.

What this says: no version missed a problem. The rewrite explained up to one mark more,
which two runs cannot tell from chance, so the shorter change was kept. The page changed
the advice itself: with it, 5 of 6 kept the alerts off, without it 0 of 4. The projects
are small, so facts are easy to find. A large project was not tested.
