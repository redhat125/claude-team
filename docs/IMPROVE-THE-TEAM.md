# Improving this team over time

The team gets better in one circle:

1. A project runs, and something goes wrong or feels slow.
2. It is written down in that project.
3. You bring it here and the team is changed once.
4. Every project gets the improvement.

## Where does a lesson belong?

| The lesson | Where it goes |
|---|---|
| True for one product: "Dates in this app are day first" | That project's `CLAUDE.md` |
| True for any project: "The tester passed a check without running it" | Here, in `team/` |
| Happened once and was minor | Nowhere yet. Wait until it happens again. |

`/team-close` sorts this for you. Team problems go to `docs/team/FEEDBACK.md` in
the project. You can add lines yourself at any time.

## How to change the team

**1. Open this repo in a normal session.** Not as the lead. Terminal:

```bash
cd ~/claude-team
git switch main
git pull
claude
```

**2. Give it the feedback.** Use a project's file, or say it in words:

```text
/improve-team ~/dev/my-project/docs/team/FEEDBACK.md
```

```text
/improve-team The lead's reports are too long
```

Claude Code may ask for permission to read a file in another folder. That is
expected.

**3. Decide.** It shows the exact words before and after for each change. Say yes
or no to each one. It then makes the change, runs the checks and opens a pull
request.

**4. Merge** the pull request on GitHub.

**5. Update your projects.** Terminal:

```bash
cd ~/claude-team && git switch main && git pull
bash ~/claude-team/install.sh ~/dev/my-project
```

Then save it in that project, as in README step B5. In the project's
`FEEDBACK.md`, write the date under "Sent back" for the lines you handled.

## Keep the team good

- **Change one or two things at a time.** Otherwise you cannot tell what helped.
- **Remove before you add.** Long instructions are followed less well. If a rule
  never matters, delete it.
- **Fix the cause.** "Be more careful" changes nothing. "Show the command output
  for every pass" does.
- **Try it on something small** with `/team-fix` before a big project.
- **If a change makes things worse,** undo its pull request and update your
  projects again.

## Adding a new specialist

For example, a data expert. Ask first: would two or more of my projects use it? If
not, put it only in that one project.

```text
/improve-team Add a specialist called "data" that designs databases and checks
data changes. The lead should use it when a plan changes how data is stored.
```

Three things must change together, and the checks catch it if you forget the first
one:

1. The new file `team/.claude/agents/data.md`, and its name in the `Agent(...)` list
   in `lead.md`
2. The command that should use it, such as `team-plan`
3. The agent table in `docs/HOW-IT-WORKS.md`

## Checking by hand

```bash
bash tests/test.sh
```

It checks names, links between files, the installer and updates. It does not run the
agents, so it cannot tell you if they behave well. Only a real project shows that.
