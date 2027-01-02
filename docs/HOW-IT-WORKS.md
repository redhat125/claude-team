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
    F --> G[It is checked, by its level]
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
| advisor | Gives you a second opinion on plans, important decisions and anything you must approve | nothing, it only advises | Opus |

**Who starts them?** The lead, always. You only ever start the lead.

**How long does each one live?**

- A new builder for every task and for every round of fixes. The first builder leaves
  notes in the pull request, and comes back only if those are not enough.
- A builder stops after 120 steps. If work is left, it writes a hand-over, a new builder
  continues, and the reviewer checks the whole change.
- A new reviewer for every review, so it has no earlier opinion to defend.
- The lead lives for one phase. You then start a fresh one.

**How does a new agent know what happened before?** It does not remember. The
lead tells it exactly which files to read. This is why everything is written
down.

## Judgement, not a checklist

The lead has eight principles instead of a rule for everything. It may shorten the
steps for a small job, disagree with you, or tell you that something is not worth
building. Three things never bend: your decisions, a review by someone who did not
build it, and proof.

Versions up to 1.5.0 were tested on [49 everyday situations](../tests/situations/moments.md),
such as you changing your mind, going to bed, or asking for something risky. Five more
are written for 1.6.0 and not run yet.

## How much is checked

Checking everything the same way made small changes slow. So each task has a level. The
question is: what happens to a real person if this is wrong, and can it be undone?

| Level | Examples | Before you merge |
|---|---|---|
| Light | A colour, spacing, a spelling mistake, documents | A quick review |
| Normal | Most features | A full review |
| Full | Payments, login, personal data, deleting data, a rule that other tasks use | A full review and a test, and security when needed |

- You see every level when you approve the plan. Any agent can raise one. Only you can
  lower one.
- At the end of the phase, the tester tries everything together, the designer looks at
  every screen that changed, and security checks the whole phase. Nothing is released
  before that passes.
- After those checks there is one round of fixes: every serious problem, and the small
  ones that most users would notice and that are quick and safe to fix. The rest goes to
  the tech debt file, so you can see it.
- **The price:** a problem in a Normal task may be found at the end of the phase, and
  not the same day.
- The lead notes how long building, checking and waiting for you took. If checking takes
  over twice the building on two Normal tasks in a row, it tells you.

The exact rule is in `docs/team/RULES.md`, under "How much checking".

## The files

### Made for you when you install

| File | What it is | Do you edit it? |
|---|---|---|
| `team.sh` | Optional shortcut that starts the lead | No |
| `CLAUDE.md` | Notes every agent reads first: who your users are, how to run the project, lessons | `/team-setup` fills it in. Correct it if it is wrong. You can also change how many builders work at the same time (1 to start with), and how many heavy test runs (2). |
| `.claude/agents/*.md` | The agents | Better to improve them in claude-team |
| `.claude/skills/team-*/` | The commands | Same |
| `.claude/settings.json` | What agents may do without asking, and must never do | Only if you want to change permissions |
| `secret.sh` and `secrets/` | Passwords and keys, kept out of the chat and out of git. See [Talking to the lead](TALKING-TO-THE-LEAD.md#passwords-keys-and-one-time-codes). | You fill in the values |
| `docs/team/RULES.md` | The team rules | Same as the agents |
| `docs/TECH_DEBT.md` | Small problems to fix later. If your project already has a `TECH_DEBT.md` in its main folder, that one is used instead. | You can add lines |
| `docs/team/FEEDBACK.md` | Problems with the team itself. The lead adds them as they happen. | You can add lines |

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
- One task is one pull request, small enough to review in one sitting. Tiny ones are
  joined, because each one costs you a merge and at least three agent runs.
- The plan says how real people will use the result, not only what gets built.

You can change the phases at Decision 2, and again between phases.

## The rules that keep it under control

These are in [`RULES.md`](../team/docs/team/RULES.md).

**No loops.** Only a **blocker** gets fixed right away. A blocker loses data or
money, leaks data, crashes, stops a main task, breaks something that worked, or
tells a user something untrue that matters, or fails a written check. Everything else goes to the tech debt file. After two rounds of
fixes, you decide.

**No drift.** Every task must point to a line in the approved plan. Its checks are
copied from the plan.

**No false "done".** A pass needs proof, such as test output or a screenshot.

**No getting in each other's way.** Each agent uses its own scratch folder, database
and ports, and at most 2 heavy test runs go at once.

**What is enforced, and what is only an instruction?**

| Protection | How strong |
|---|---|
| Merging a pull request shows you a question first | Enforced by `settings.json` |
| Commands that look like a release, a deploy or a server login ask you first | Enforced for common ways to run them, not when an agent only reads the script. `/team-setup` adds the ones your project has. |
| Common ways to push to main, and force pushes, are blocked | Enforced for those commands |
| Agents cannot open `.env` or `secrets/` with the file reader | Enforced for the reader and simple commands such as `cat`. A program can still open them. |
| Using a password or key shows you the command first | Enforced by `settings.json`, when it is used through `secret.sh` |
| The advisor cannot edit files with the edit tools | Enforced. It can run commands, and is told to only read. |
| Specialists cannot start other agents | Enforced |
| Only two fix rounds, the level of each task, proof for every pass, staying on plan | Instruction. Usually followed, not guaranteed. |

Because some of it is only instruction, the four decisions are yours.
`/team-status` compares what was said with what is really in git.

Keep production passwords and keys out of project folders. No setting here makes
them completely safe if they are there.
