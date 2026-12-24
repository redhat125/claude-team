# claude-team

A team of AI agents for Claude Code that takes an idea from research to release.
You talk to one agent, the **lead**. It gives work to eight specialists, checks
the results, and stops only when it needs a decision from you.

Install it into any project, new or existing.

## Start here: the whole thing in one minute

| When | What you do |
|---|---|
| Once per computer | Part A: install the tools and download this repo |
| Once per project | Part B: install the team, then type `./team.sh setup` |
| Once per idea | Part C: save the idea as a file, then type `./team.sh docs/ideas/book-lender.md` |
| While it works | Part D: answer the lead's questions, usually with "yes" or a change |
| Every new phase | Part E: type `./team.sh book-lender` |

`book-lender` is only an example name. Yours will be different.

**Where do I type things?** There are only three places. Every step below says
which one:

- **Terminal**: the Terminal app on your Mac, before Claude Code is running. All
  `./team.sh` commands go here, inside your project's folder.
- **Lead**: inside Claude Code, after `./team.sh` has started it. Your answers and
  all `/team-` commands go here.
- **Chat**: the normal Claude app, where you discuss ideas.

More detail, when you want it:

- [A complete example, from idea to release](docs/EXAMPLE.md)
- [How it works: agents, files and rules](docs/HOW-IT-WORKS.md)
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

**A6. Phone for every session (optional, most people skip this).** You do not need
it for the team: `./team.sh` asks each time if you want that session on your phone.
Use this only if you want **every** Claude Code session on your phone without being
asked. Terminal:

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

**B3. Start the setup.** Terminal:

```bash
cd ~/dev/my-project
./team.sh setup
```

It asks "Do you want this session on your phone?" Type `n` for now, or `y` if you
like. Then the lead opens and starts the setup by itself.

The first time, Claude Code asks if you trust this folder. Say yes, if it is your
own project.

Look at the status bar under the typing box. "auto mode on" and "manual mode on"
are both fine. If it says **"plan mode on"**, press **Shift+Tab** until it does
not.

**B4. Answer its questions.** Lead. It checks your setup and fills in how to run your
project in `CLAUDE.md`. You do not need to write `CLAUDE.md` yourself. If nothing
starts by itself, type `/team-setup`.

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

Go back to the lead and say "done". Then type `/exit` to leave it.

---

## Part C: once per idea

**C1. Discuss the idea** in a normal Claude chat, as long as you like. Chat.

**C2. Turn the chat into a file.** Paste the prompt from
[prompts/idea-handover.md](prompts/idea-handover.md) into that chat. Read the
answer and correct it.

Save it in your project as `docs/ideas/book-lender.md`, using a short name for
your own idea. Any text editor works. This is the only copying you will do.

*No long chat?* Skip C1 and C2 and describe the idea in C3 instead.

**C3. Start.** Terminal, inside your project's folder:

```bash
./team.sh docs/ideas/book-lender.md
```

or, without a file, with your words in double quotes:

```bash
./team.sh "An app to remember who borrowed my books"
```

It asks if you want this session on your phone, then the lead starts working.

The lead tells you the project's **short name**, such as `book-lender`. From now
on you use the short name, not the file.

---

## Part D: while it works

The lead goes through these stages by itself. You do **not** type a command for
each one.

| Stage | Who works | Where it stops for you |
|---|---|---|
| Idea | researcher, product | **Decision 1:** is this worth building, and is this the right version 1? |
| Plan | product, designer, architect, reviewer | **Decision 2:** are these the right phases? Then merge the plan. |
| Build, task by task | builder, reviewer, tester, and security when needed | **Decision 3:** merge this finished piece? |
| Release | tester, security | **Decision 4:** give it to real users? |

At each stop, answer in plain words:

- `yes`
- `yes, merge it`
- `Move the search screen to phase 2`
- `Explain the second risk more simply`
- `Stop here. I want to think.`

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

**To follow it on your phone:** answer `y` when `./team.sh` asks. Then open the
Claude app, tap **Code**, and choose the session. You can read reports, answer
questions and allow actions there, and you get a notification when the lead needs
you. Answered `n` and changed your mind? Type `/remote-control` in the lead. Keep
your Mac awake and the Terminal window open.

---

## Part E: after each phase

**E1. Try it yourself.** The lead gives you numbered steps. Tell it what is wrong
or missing.

**E2. Let it close the phase.** It writes down lessons and leftover small
problems, and asks before it changes anything.

**E3. Start the next phase.** Lead:

```text
/exit
```

Terminal, inside your project's folder:

```bash
./team.sh book-lender
```

It asks again if you want this session on your phone, so you choose fresh each
time. Then it reads the saved status and continues with the next phase. A fresh session
matters because a long one slowly forgets things. Nothing is lost, because
everything is saved in files.

You do the same after a restart, a crash, or a week away.

---

## All commands

**In Terminal, inside your project's folder.** These are the ones you need:

| Command | When |
|---|---|
| `./team.sh setup` | Once, after installing the team in a project |
| `./team.sh docs/ideas/<file>.md` | To start a new idea |
| `./team.sh <short name>` | To continue: every new phase, or after a break |
| `./team.sh fix "what is wrong"` | A bug or small change |
| `./team.sh` | You forgot what to type. Lists your projects and ideas. |

**Inside the lead.** `./team.sh` types the right one for you. Use these only when
the lead is already open:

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
| `team/docs/team/templates/` | Forms for the brief, spec, plan, status and release |
| `prompts/` | The prompt that turns a chat into an idea file |
| `team/team.sh` | The start command, copied to each project's main folder |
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
