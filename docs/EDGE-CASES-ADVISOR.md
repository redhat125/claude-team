# Edge cases: the advisor and the project page

What can go wrong with "ask the advisor" and with "About this project" in CLAUDE.md,
and what the kit does about it. Read this before you change either one. The tests are in
[tests/situations](../tests/situations/advisor/README.md).

## The project page

| Situation | What happens |
|---|---|
| Brand new project, only an idea | The page stays empty until the brief is approved. The lead shows its draft at that gate. |
| Half-built project with documents | The lead takes the facts from them and points to them. It does not copy them. |
| The team was installed before this page existed | `/team-go` notices, drafts it and carries on. No work waits for it. |
| CLAUDE.md already describes the users | A few facts and the path. Nothing twice. |
| No customers: a library, an internal tool, your own script | The page says who uses it: developers, colleagues, other programs, or only you. No invented customers. |
| Several kinds of users | One line each. |
| Several products in one repo, or a job for other users | The brief of that work wins over the page. |
| Nobody has checked a fact | It is marked "(guess)". The advisor treats it as one. |
| The page is out of date | Your newest decision wins. The lead proposes the new line. Closing a phase asks again. |
| The page is wrong | The advisor may disagree with it, and says so. |
| Somebody writes an opinion in it, such as "our app is easy" | Not allowed. Facts only, so the advisor stays free to disagree. |
| The repo is public | No names, private figures or plans. Those go in your private owner file. |
| It grows | 10 lines at most. Every agent reads it before every task. |

## Asking the advisor

| Situation | What happens |
|---|---|
| You say only "ask the advisor" | That is enough. The lead prepares it, the advisor decides what to check. |
| You ask while a question is open | It is not a yes. Only what depends on the answer waits. |
| Several questions are open | The lead sends all of them, or asks which one in one line. |
| A long list or text | You see only what should change. The rest gets one line. |
| Nothing is wrong, or it hardly matters | It says so and stops. |
| The text exists only in the chat | The lead sends it word for word, not a summary. |
| A screen without a picture | It says it could not see it. |
| A language it can't vouch for | It names who can tell: a native speaker or a real user. |
| Law, tax or health | It names the professional to ask. |
| Nobody can know yet | The cheapest way to find out. |
| It disagrees with your earlier decision | It says which decision, and why. You decide. |
| It agrees with the lead | Both are Claude and can be wrong together. For something big that can't be undone, ask a person too. |

## Not solved
- These are instructions. An agent can still miss one.
- No agent knows how your users really react. Only they can show you.
