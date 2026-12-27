# How it works

## The idea

It works like a small company. Each worker has one job. One manager, the lead,
decides who works next. You are the owner.

```mermaid
flowchart TD
    A[Your idea file] --> B[Research and brief]
    B --> C{{1. You approve the brief}}
    C --> D[Spec, design, plan]
    D --> E{{2. You approve the plan}}
    E --> F[Builder makes one task]
    F --> G[Reviewer and tester check it]
    G -- blockers, 2 rounds at most --> F
    G --> H{{3. You merge it}}
    H -- next task --> F
    H -- phase finished --> I[You try it, phase is closed]
    I -- next phase, fresh session --> F
    I --> J{{4. You approve the release}}
```

The specialists do not chat with each other. Each one reports to the lead, and
the lead briefs the next one. That keeps one agent responsible for the whole
picture.

## The agents

| Agent | Job | Writes | Model |
|---|---|---|---|
| lead | Gives out work, checks it, asks you | `STATUS.md`, reports | Opus |
| researcher | Finds out if the idea is worth building | `research.md` | Sonnet |
| product | Decides what version 1 is, with pass/fail checks | `brief.md`, `spec.md` | Opus |
| designer | Screens, flows and words. Skipped if there is no screen. | `design.md` | Opus |
| architect | Technical approach, phases and tasks | `plan.md` | Opus |
| builder | Codes one task and opens a pull request | product code and tests | Sonnet |
| reviewer | Looks for real bugs in the code | a report | Opus |
| tester | Runs it like a user | a report | Sonnet |
| security | Checks login, payments, personal data and uploads | a report | Opus |

**Who starts them?** The lead, always. You only ever start the lead.

**How long does each one live?**

- A new builder for every task. The same builder returns only to fix its own work.
- A new reviewer for every review, so it has no earlier opinion to defend.
- The lead lives for one phase. You then start a fresh one.

**How does a new agent know what happened before?** It does not remember. The
lead tells it exactly which files to read. This is why everything is written
down.

## The files

### Made for you when you install

| File | What it is | Do you edit it? |
|---|---|---|
| `team.sh` | Optional shortcut that starts the lead | No |
| `CLAUDE.md` | Notes every agent reads first: how to run the project, lessons | `/team-setup` fills it in. Correct it if it is wrong. You can also change how many builders work at the same time (1 to start with). |
| `.claude/agents/*.md` | The agents | Better to improve them in claude-team |
| `.claude/skills/team-*/` | The commands | Same |
| `.claude/settings.json` | What agents may do without asking, and must never do | Only if you want to change permissions |
| `docs/team/RULES.md` | The team rules | Same as the agents |
| `docs/TECH_DEBT.md` | Small problems to fix later. If your project already has a `TECH_DEBT.md` in its main folder, that one is used instead. | You can add lines |
| `docs/team/FEEDBACK.md` | Problems with the team itself | You can add lines |

### Made by you

| File | What it is |
|---|---|
| `docs/ideas/<name>.md` | Your idea. One file per idea. |

### Made by the agents, in `docs/projects/<short-name>/`

| File | Question it answers | Made by |
|---|---|---|
| `idea.md` | What did the owner ask for? | lead, copied from your file |
| `research.md` | Is it worth building? | researcher |
| `brief.md` | What is version 1? | product |
| `spec.md` | What exactly must it do, and how do we check? | product |
| `design.md` | What does it look like? | designer |
| `plan.md` | Which phases and tasks? | architect |
| `STATUS.md` | Where are we, and what was decided? | lead |
| `release.md` | How does it go live, and how do we undo it? | lead |

To know what is going on, open `STATUS.md`. You can ignore the others unless the
lead asks you to decide something.

## How phases are decided

The architect splits the work and you approve it. The rules it follows:

- Each phase ends with something you can try.
- The riskiest unknown comes first, so you find out early if it will not work.
- Work that other work depends on comes first.
- One task is one pull request, small enough to review in one sitting.

You can change the phases at Decision 2, and again between phases.

## The rules that keep it under control

These are in [`RULES.md`](../team/docs/team/RULES.md).

**No loops.** Only a **blocker** gets fixed right away. A blocker loses data or
money, leaks data, crashes, stops a main task, breaks something that worked, or
fails a written check. Everything else goes to the tech debt file. After two rounds of
fixes, you decide.

**No drift.** Every task must point to a line in the approved plan.

**No false "done".** A pass needs proof, such as test output or a screenshot.

**What is enforced, and what is only an instruction?**

| Protection | How strong |
|---|---|
| Merging a pull request shows you a question first | Enforced by `settings.json` |
| Commands that look like a release, a deploy or a server login ask you first | Enforced for common commands. `/team-setup` adds the ones your project has. |
| Common ways to push to main, and force pushes, are blocked | Enforced for those commands |
| Agents cannot open `.env` with the file reader | Enforced for the reader only |
| Specialists cannot start other agents | Enforced |
| Only two fix rounds, proof for every pass, staying on plan | Instruction. Usually followed, not guaranteed. |

Because some of it is only instruction, the four decisions are yours.
`/team-status` compares what was said with what is really in git.

Keep production passwords and keys out of project folders. No setting here makes
them completely safe if they are there.
