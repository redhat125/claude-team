# Questions and problems

- [Starting](#starting)
- [Names and files](#names-and-files)
- [While it works](#while-it-works)
- [Decisions and changes](#decisions-and-changes)
- [Stopping, coming back, and limits](#stopping-coming-back-and-limits)
- [Special situations](#special-situations)
- [Fixing problems](#fixing-problems)
- [Words used here](#words-used-here)

## Starting

**Do I install this for every project?**
Yes, step B2, once per project. Part A is once per computer.

**Do I need a separate project for every idea?**
A new product needs its own repo. A new feature for an existing product goes in
that product's repo, with its own idea file and short name.

**Do I have to be in a certain folder?**
Yes. Start `claude --agent lead` inside your project's folder. Never inside
`~/claude-team`.

**Can I use the Claude desktop app instead of Terminal?**
Use Terminal, or the terminal pane inside the app. Claude Code's guide does not
say how to start a session in the app as a custom agent such as the lead, so these
steps have not been checked there.

**Which mode should I use?**
Auto or manual, never plan mode. Specialists inherit plan mode and then cannot
save their files. New Terminal sessions normally start in auto mode, where Claude
Code runs routine actions without asking and still stops for merges. In manual mode
you approve more boxes. Switch with **Shift+Tab**.

**But I like to see a plan before coding starts.**
You still do. That is Decision 2. It replaces plan mode.

## Names and files

**What is `book-lender` or `<short-name>`?**
A placeholder for your project's short name. The lead chooses it in the first run
and tells you. To look it up, open the folder `docs/projects/`, or type
`/team-status` with nothing after it.

**When do I use the file, and when the short name?**
The file only the first time: `/team-go docs/ideas/book-lender.md`. After that,
always the short name: `/team-go book-lender`.

**Who writes `CLAUDE.md`?**
The installer adds a short section. `/team-setup` fills it in. Later, the lead
suggests a line when there is a lesson, and adds it only if you agree. You never
have to write it.

**Which files do I need to read?**
None, if you prefer. The lead summarises what you must decide. `STATUS.md` is the
one to open when you are curious.

**Can I edit the files myself?**
Yes. Tell the lead afterwards, so that it reads them again. If it is a file the
builders need, it must also be merged.

**I already have designs or documents.**
Put them in the repo, for example in `docs/design/`, and list them under "Links and
files" in the idea file. Agents can only use what is in the repo or on a public web
page. They cannot open a private link or another chat.

## While it works

**Do I type a command for every phase or stage?**
No. `/team-go` does all of them. You type it again only after starting a fresh
session.

**Do I start the builder or reviewer myself?**
No. The lead starts every agent.

**Is it one builder for everything?**
No. A new one for each task. See [How it works](HOW-IT-WORKS.md#the-agents).

**How do I watch an agent?**
Press **down arrow**, choose it, press **Enter**. Return by choosing `main` and
pressing **Enter**. `/tasks` lists all agents, including ones that just finished.

**How do I interrupt one agent?**
Open it as above and type your message. It reads it after its current step. To stop
it, select its row without opening it and press **x**. Then tell the lead why, and
what should happen next.

**How do I stop everything?**
Press **Ctrl+X**, then **Ctrl+K**, and repeat to confirm. This stops all
specialists. Finished work stays in git.

**Can I ask a question without disturbing the work?**
Yes. Just type it, and the lead answers after its current step. For something it
already knows, `/btw` and your question is faster. More in
[Talking to the lead](TALKING-TO-THE-LEAD.md).

**Can I follow it on my phone?**
Yes. Type `/remote-control` in the lead, then open the Claude app, tap **Code**, and
choose the session. Use the same Claude account on both. The first time, Claude Code
may ask you to confirm.

You see one session, the lead's. You can read its reports, answer its questions and
allow actions. For the specialists, expect their status rather than every step.

The work still runs on your Mac. Keep it awake, online, and the Terminal window
open.

**Do I have to remember that for every phase?**
No. A new phase is a new session, so phone access starts again from off, but the
lead reminds you in its first message. If you ignore it, the work simply goes on.

**How do I get notifications when it needs me?**
Type `/config` in the lead and turn on the two settings that start with "Push when".
You do this once. They work while the session is on your phone.

**I want every session on my phone, without being asked.**
Do README step A6 once. It turns on the notifications too.

**What is `team.sh`?**
An optional shortcut for starting the lead from Terminal. See the
[README](../README.md#optional-shortcut-teamsh). You can ignore it.

**It has been quiet for a long time.**
Look at the list under the typing box. If an agent is running, open it to see what
it is doing. If nothing is running, type "What are you waiting for?"

**It asks me to allow something I do not understand.**
The line above the command should say in plain words what it does. If it does not, or
you are unsure, choose no and ask the lead to explain it.

## Decisions and changes

**I don't know what to answer.**
Type `ask the advisor`. You don't have to say what to check. It looks at the real files
and gives you its own opinion. For important decisions the lead does this by itself.

**It needs a password or a key.**
Never type it in the chat. The lead makes a file for it and tells you how to fill it
in. See [Talking to the lead](TALKING-TO-THE-LEAD.md#passwords-keys-and-one-time-codes).

**What if I say yes and regret it?**
Tell the lead. Before a merge, nothing has happened to your main version. After a
merge, ask it to undo that pull request. Undoing a release is harder, which is why
the undo steps are written first.

**Can I change the plan in the middle?**
Yes. Tell the lead. It says what the change costs and updates the plan. Between
tasks is easier than during one.

**Can I skip research, design or another step?**
Yes, say so at the start: `/team-go docs/ideas/x.md. Skip research, I have done
it.` Do not skip the reviewer.

**The team says "don't build it", but I want to.**
You are the owner. Say so, and it continues. Read the reasons first.

**It found small problems and did not fix them.**
That is on purpose. They are in the tech debt file named in the project's
`CLAUDE.md`, usually `docs/TECH_DEBT.md`. To fix one now, use
`/team-fix` and describe it.

**Who merges?**
You decide each time. If you say yes, the lead does it, and Claude Code asks you
once more. You can also press the button on GitHub and tell the lead "merged".

## Stopping, coming back, and limits

**Can I close Terminal or my laptop?**
Agents stop when the session closes or the Mac sleeps. Finished and pushed work is
safe. Come back with Part E, step E3.

**It stopped in the middle of a task.**
Start the lead again and type `/team-go <short-name>`. It compares the plan with
git and continues from the first unfinished task. At worst, one task is repeated.

**I reached my usage limit.**
Wait for the reset, then do the same.

**How do I use less?**
Use `/team-fix` for small work. Tell the lead "one task at a time". Skip steps you
do not need. You can also change `model: opus` to `model: sonnet` in an agent file,
which is cheaper but less careful. Keep Opus for the reviewer if you can.

**Why start a fresh session after each phase?**
Long sessions slowly lose earlier details. Everything important is in files, so a
fresh one starts clear and loses nothing.

## Special situations

**Two projects at once?**
Yes, in different repos, in two Terminal windows. In the same repo, do one at a
time, because the work can collide.

**Installing in a project that is half built?**
Yes. Finish or merge open work if you can, then install. Then tell the lead what to
finish and where the brief is: `/team-go finish the members area, the brief is
docs/brief.md`. It reads what exists, asks if the brief still holds, and starts at the
plan. It does not write your documents again.

**Mobile apps, hardware or real accounts?**
Agents test what can run on your computer. Anything that needs a real phone, a
store account or a password is marked NEEDS OWNER, with steps for you.

**Can I use it without GitHub?**
Not as it is written. Reviews and merges use GitHub pull requests.

**Can others see my work?**
Only if your repo is public. Create projects with `--private`, as in step B1.

**Does the team change anything when I use normal `claude`?**
The files are there, so a normal session can also use these specialists. It will
not follow the stages or stop for the four decisions unless you start it with
`--agent lead`.

**How do I remove the team from a project?**
Delete the files listed in `.claude/agent-team.manifest`, the three
`.claude/agent-team*` items, and the "Agent team" section in `CLAUDE.md`. Your
project documents in `docs/projects/` can stay.

## Fixing problems

| What you see | What to do |
|---|---|
| `claude: command not found` | Open a new Terminal window. If it stays, repeat A1. |
| `--agent 'lead' not found` | You are in the wrong folder, or the team is not installed there. Check `ls .claude/agents`. |
| `/team-go` runs, but nobody stops for my decisions | Claude Code was started as plain `claude`. Type `/exit`, then `claude --agent lead`. |
| `permission denied: ./team.sh` or `./secret.sh` | Type `bash team.sh` or `bash secret.sh` instead, with the same words after it |
| "git does not ignore the secrets folder" | Run the installer again (README step B2). It adds the missing line to `.gitignore`. |
| `/team-go` is unknown | You are in the wrong folder, or the team is not installed there. If the folder is right, type `/exit` and start the lead again. |
| "Not a git repo" from the installer | Do step B1 first |
| A builder says the plan or files are missing | They are not on GitHub's main version. Merge the plan, or repeat B5. |
| Agents cannot save files | Press Shift+Tab until "plan mode on" is gone |
| Tests fail because of a missing `.env` | Run `/team-setup` again. It suggests a `.worktreeinclude` file. |
| `gh` or pushing fails | Run `gh auth status`, then `gh auth login` |
| The lead writes code itself | "You are the lead. Give this to a builder." |
| It keeps fixing small things | "Apply the blocker rule in RULES.md. Park the rest." |
| It says done, but you doubt it | `/team-status <short-name>`, then "Show me the proof" |
| It forgets what was decided | Start fresh, as in step E3 |
| Two agents changed the same file | "Run one task at a time in this phase" |
| Old copies of the code pile up in `.claude/worktrees/` | `/team-close` lists them and asks before removing any |

Not listed? Tell the lead what you see. If the team itself is the problem, add a
line to `docs/team/FEEDBACK.md`.

## Words used here

| Word | Meaning |
|---|---|
| Agent | A Claude with one job and its own instructions |
| Lead | The agent you talk to |
| Session | One run of Claude Code, from start until you leave |
| Repo | Your project's folder, with its history, also stored on GitHub |
| Main | The official version of your project |
| Branch | A separate version where changes are made safely |
| Pull request | A finished change that waits for a yes before it joins main |
| Merge | Adding that change to main |
| Worktree | A temporary copy of the project, so builders do not disturb each other |
| Phase | A group of tasks that ends with something you can try |
| Task | One small piece of work, one pull request |
| Blocker | A problem that must be fixed before merging |
| Tech debt | A small problem saved for later |
