# claude-team

A team of AI agents for Claude Code that takes an idea from research to release.
You talk to one agent, the **lead**. It gives work to nine specialists, checks
the results, and stops only when it needs a decision from you.

Install it into any project, new or existing.

## Start here: the whole thing in one minute

| When | What you do |
|---|---|
| Once per computer | Part A: install the tools and download this repo |
| Once per project | Part B: install the team, then type `/team-setup` |
| Once per idea | Part C: save the idea as a file, then type `/team-go docs/ideas/book-lender.md` |
| While it works | Part D: answer the lead's questions, usually with "yes" or a change |
| After each phase | Part E: open a fresh session and type `/team-go book-lender` |

`book-lender` is only an example name. Yours will be different.

**Where do I type things?** There are only three places. Every step below says
which one:

- **Terminal**: the Terminal app on your Mac, before Claude Code is running.
- **Lead**: inside Claude Code, after you ran `claude --agent lead`. All `/team-`
  commands go here.
- **Chat**: the normal Claude app, where you discuss ideas.

More detail, when you want it:

- [A complete example, from idea to release](docs/EXAMPLE.md)
- **[The map: everything on one page](docs/MAP.md)**
- [How it works: agents, files and rules](docs/HOW-IT-WORKS.md)
- [Every agent and every command, with details](docs/AGENTS-AND-SKILLS.md)
- [Inside the team: how agents are started and exchange text](docs/INSIDE.md)
- [Talking to the lead](docs/TALKING-TO-THE-LEAD.md)
- [Questions and problems](docs/FAQ.md)
- [Improving this team over time](docs/IMPROVE-THE-TEAM.md)

---

## Part A: once per computer

Written for a Mac. Skip any step you have already done.

**A1. Install Claude Code.** Terminal:

```bash
curl -fsSL https://claude.ai/install.sh | bash
```

Close Terminal, open it again, and check:

```bash
claude --version
```

You should see a version number. If you already had it, run `claude update`. You
need a paid Claude plan.

**A2. Sign in to Claude Code.** Terminal:

```bash
claude
```

Follow the sign-in steps in the browser. Then type `/exit` to leave.

**A3. Install git and the GitHub tool.** Check first. Terminal:

```bash
git --version
gh --version
```

If `git` is missing, your Mac offers to install it. If `gh` is missing, and you
have [Homebrew](https://brew.sh), run `brew install gh`. Otherwise get it from
[cli.github.com](https://cli.github.com).

**A4. Sign in to GitHub.** Terminal:

```bash
gh auth login
```

Choose GitHub.com, then HTTPS, say yes to using it for git, and sign in with the
browser. Check with `gh auth status`. It should say you are logged in.

**A5. Download this repo** to your home folder. Terminal:

```bash
gh repo clone redhat125/claude-team ~/claude-team
```

You never build a product inside this folder. It is the master copy that you
install from.

**A6. Phone for every session (optional).** You can skip this. The lead reminds you
in every new session how to put that one session on your phone. Do this only if you
want **all** your sessions there, with notifications, without being asked. Terminal:

```bash
bash ~/claude-team/new-sessions-phone-setup.sh
```

It applies to **every** Claude Code session you start in Terminal on this
computer, not only the team's. On a work computer, check that this is allowed. To
turn it off, run the same line with ` off` at the end.

---

## Part B: once per project

**B1. Have a project folder that is on GitHub.** Choose the line that fits you.

*New project.* This creates a private repo and its folder. Terminal:

```bash
mkdir -p ~/dev && cd ~/dev
gh repo create my-project --private --clone
```

*Existing project on GitHub.* Nothing to create. Finish or save any work in
progress first, so that `git status` shows nothing to commit.

*Existing folder that is not on GitHub.* Terminal, inside that folder:

```bash
git init
git add -A
git status
git commit -m "First version"
gh repo create my-project --private --source . --push
```

Check the `git status` list before you commit. If it shows a file with passwords
or keys, such as `.env`, add its name to a file called `.gitignore` first.

**B2. Install the team.** Terminal, with your project's folder at the end:

```bash
bash ~/claude-team/install.sh ~/dev/my-project
```

You should see a list of added files, then "Done". It never overwrites your
files. If you already have a `CLAUDE.md`, your text stays and a short section is
added at the end.

**B3. Start the lead.** Terminal:

```bash
cd ~/dev/my-project
claude --agent lead
```

The first time, Claude Code asks if you trust this folder. Say yes, if it is your
own project.

Look at the status bar under the typing box. "auto mode on" and "manual mode on"
are both fine. If it says **"plan mode on"**, press **Shift+Tab** until it does
not.

**B4. Let it check the setup.** Lead:

```text
/team-setup
```

It checks your setup and fills in how to run your project in `CLAUDE.md`. Answer
its questions. You do not need to write `CLAUDE.md` yourself.

*Shortcut for B3 and B4:* `./team.sh setup`. See
[the shortcut](#optional-shortcut-teamsh).

**B5. Save the setup to GitHub.** Open a second Terminal window and run:

```bash
cd ~/dev/my-project
git add -A
git status
git commit -m "Add agent team"
git push -u origin HEAD
git remote set-head origin --auto
```

This step matters. The agents that build work from the version on GitHub, so
they cannot see files you have not pushed.

Go back to the lead and say "done".

---

## Part C: once per idea

**C1. Discuss the idea** in a normal Claude chat, as long as you like. Chat.

**C2. Turn the chat into a file.** Paste the prompt from
[prompts/idea-handover.md](prompts/idea-handover.md) into that chat. Read the
answer and correct it.

Save it in your project as `docs/ideas/book-lender.md`, using a short name for
your own idea. Any text editor works. This is the only copying you will do.

*No long chat?* Skip C1 and C2 and describe the idea in C3 instead.

**C3. Start.** Lead:

```text
/team-go docs/ideas/book-lender.md
```

or, without a file:

```text
/team-go An app to remember who borrowed my books
```

*Already half built, or the brief is ready?* Say so:
`/team-go finish the members area, the brief is docs/brief.md`. It reads what exists,
asks if the brief still holds, and starts at the plan.

The lead tells you the project's **short name**, such as `book-lender`. From now
on you use the short name, not the file.

---

## Part D: while it works

You can talk to the lead at any time: ask, change your mind, say "wait" or "ask the
advisor". See [Talking to the lead](docs/TALKING-TO-THE-LEAD.md).

The lead goes through these stages by itself. You do **not** type a command for
each one.

| Stage | Who works | Where it stops for you |
|---|---|---|
| Idea | researcher, product | **Decision 1:** is this worth building, and is this the right version 1? |
| Plan | product, designer, architect, reviewer, advisor | **Decision 2:** are these the right phases? Then merge the plan. |
| Build, task by task | builder, reviewer, then tester, security and designer [when needed](docs/HOW-IT-WORKS.md#how-much-is-checked) | **Decision 3:** merge this finished piece? |
| Release | tester, security | **Decision 4:** give it to real users? |

At each stop, answer in plain words:

- `yes`
- `yes, merge it`
- `Move the search screen to phase 2`
- `Explain the second risk more simply`
- `Ask the advisor`
- `Stop here. I want to think.`

If it needs a password or key, it makes a file for you to fill in. Never type one in
the chat.

Claude Code may also show its own box asking to allow an action, such as merging.
Read it, and allow it if it matches what you just agreed to.

**Before you say yes to a plan,** ask yourself: can I try something real after
phase 1? Would I still want phase 1 if everything stopped there? If not, tell the
lead to split it differently.

**To watch an agent work:** press **down arrow** to reach the list under the
typing box, choose an agent, press **Enter**. Type there to talk to that agent
directly. To return, choose `main` and press **Enter**.

Use direct messages for small corrections. For a change of scope, plan or design,
tell the lead, so that the reviewer checks against the new plan.

**To follow it on your phone:** type `/remote-control` in the lead. The lead reminds
you at the start of every new session. Then open the Claude app, tap **Code**, and
choose the session. You can read reports, answer questions and allow actions there.
It covers only this session. Keep your Mac awake and the Terminal window open.

---

## Part E: after each phase

**E1. Try it yourself.** The lead gives you numbered steps. Tell it what is wrong
or missing.

**E2. Let it close the phase.** It writes down lessons and leftover small
problems, and asks before it changes anything.

**E3. Start fresh.** Lead:

```text
/exit
```

Terminal:

```bash
cd ~/dev/my-project
claude --agent lead
```

Lead:

```text
/team-go book-lender
```

It reads the saved status and continues with the next phase. A fresh session
matters because a long one slowly forgets things. Nothing is lost, because
everything is saved in files.

You do the same after a restart, a crash, or a week away.

*Shortcut for the last two:* `./team.sh book-lender`.

---

## All commands

You need the first two. The rest are for special cases. Type them in the lead.

| Command | When |
|---|---|
| `/team-setup` | Once, after installing the team in a project |
| `/team-go <idea file or short name>` | To start, and to continue. Does everything in order. |
| `/team-fix <what is wrong>` | A bug or small change. Only a builder and a reviewer. |
| `/team-status <short name>` | You doubt it is on track. Checks the truth in git. |
| `/team-release <short name>` | You want to give what is finished to real users |
| `/team-idea <idea>` | Only the idea stage |
| `/team-plan <short name>` | Only the plan stage |
| `/team-build <short name> phase 1` | Only one phase |
| `/team-close <short name>` | Only the closing of a phase |

---

## Optional shortcut: team.sh

You never need this. It is a small script in your project's main folder that does
`claude --agent lead` and the `/team-` command in one line. It also asks if you
want that session on your phone, with notifications. Use it in Terminal, when
Claude Code is **not** running yet.

| Shortcut | Same as `claude --agent lead`, then |
|---|---|
| `./team.sh setup` | `/team-setup` |
| `./team.sh docs/ideas/book-lender.md` | `/team-go docs/ideas/book-lender.md` |
| `./team.sh book-lender` | `/team-go book-lender` |
| `./team.sh fix "what is wrong"` | `/team-fix what is wrong` |
| `./team.sh` | Nothing. It lists your projects and idea files. |

---

## Updating your projects when this team improves

The team in each project is a copy. After this repo changes, update the copy.
Terminal:

```bash
cd ~/claude-team && git pull
bash ~/claude-team/install.sh ~/dev/my-project
```

Files you never touched are updated. Files you changed yourself are kept, and the
new version is put in `.claude/agent-team-updates/` for you to compare. Then
repeat step B5 to save it.

Do this between phases, not in the middle of one.

To change the team itself, see [Improving this team](docs/IMPROVE-THE-TEAM.md).

---

## What is in this repo

| Path | What it is |
|---|---|
| `team/` | Everything that is copied into a project |
| `team/.claude/agents/` | One file per agent: its job, tools and model |
| `team/.claude/skills/` | One folder per `/team-` command |
| `team/docs/team/RULES.md` | The rules all agents follow |
| `team/docs/team/templates/` | Forms for the brief, spec, plan, status, release and the page about your project |
| `prompts/` | The prompt that turns a chat into an idea file |
| `team/team.sh` | The optional shortcut, copied to each project's main folder |
| `install.sh` | Installs and updates the team in a project |
| `new-sessions-phone-setup.sh` | Optional: phone access for every session on this computer |
| `docs/` | The guides linked at the top |
| `tests/test.sh` | Checks that the files fit together |
| `.claude/skills/improve-team/` | The command for improving this repo |

## What has been tested

The installer and file checks pass, and Claude Code 2.1.358 accepts every agent
and command. A complete project has **not** been run yet. Make your first run a
small one, such as `/team-fix`, and note what goes wrong in
`docs/team/FEEDBACK.md`.
