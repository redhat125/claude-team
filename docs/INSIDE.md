# Inside the team

How agents are started, how they pass text to each other, who writes their
instructions, and who decides. To see only what to type, use [the map](MAP.md).

The lead is the only one that starts agents. Agents never talk to each other. Each one
gets a written message from the lead, works alone, and sends a report back.

![You talk with the lead. The lead sends tasks to nine specialists and gets reports back. All read the same files.](images/messages.svg)

What each of them does: [every agent and every command](AGENTS-AND-SKILLS.md).

## What the parts are

- **An agent is a text file.** `.claude/agents/builder.md` holds a name, the tools it
  may use, the model it runs on and its instructions. Nothing runs until the lead
  starts it.
- **A skill is a checklist.** `/team-build` is a page of steps that the lead reads and
  follows. The file is `.claude/skills/team-build/SKILL.md`.
- **The lead is Claude reading `lead.md`.** No program controls the order. The lead
  reads the steps and decides what to do next, like a manager with a handbook.

## How an agent is started

1. The lead reaches a step, such as "send a builder the task".
2. It uses Claude Code's `Agent` tool with two things: which agent, and a message that
   it writes itself.
3. Claude Code opens a new, separate conversation for that agent. Builders, reviewers,
   testers and security also get their own copy of the code.

The new agent sees its own file, `CLAUDE.md`, and the lead's message. It does **not**
see your chat with the lead. Anything else it needs, it must read from a file. This is
why everything is written down.

## Who writes the instructions

| Instruction | Who writes it | How often it changes |
|---|---|---|
| How to be a good builder | The kit: `.claude/agents/` | Rarely |
| Rules for everybody | The kit: `docs/team/RULES.md` | Rarely |
| Facts about your project and its users | The lead drafts, you agree: `CLAUDE.md` | Sometimes |
| The task and its checks | The architect, you approve: `plan.md` | Every phase |
| The message for this one job | The lead, at that moment | Every time |

The message is short, and mostly says what to read. A made-up example:

> Build T2, lend a book. Read plan.md, section P1-T2, and design.md, "Lend a book".
> Branch: book-lender/P1-T2. Its checks, word for word: ... Use the scratch folder
> /tmp/t2, database t2 and port 4002. Out of scope: reminders. Return the pull request
> link, and proof for each check.

## How text moves

| From | To | How |
|---|---|---|
| You | Lead | You type. It reads your message when its current step ends. |
| Lead | New agent | The message it writes when it starts the agent |
| Agent | Lead | One report at the end. Not everything it did. |
| Agent | Agent | Never directly. The reviewer tells the lead about a bug, and the lead tells the builder. |
| Builder | Whoever fixes it later | Five lines in the pull request: why it is built this way, what failed, what breaks easily |
| Lead | Same builder again | A new message. Only when those notes are not enough, or for a hand-over. |
| Agent | You | Never directly, except to ask permission for a command. Its questions go to the lead under "QUESTIONS FOR OWNER". |
| One session | The next | Only files: `STATUS.md`, `plan.md`, `CLAUDE.md` and the code |

## One task from start to end

1. **Lead** reads the task in `plan.md` and starts a **builder**.
2. **Builder** writes tests and code, opens a pull request and reports the proof.
3. **Lead** starts a **new reviewer**. For a Full task also a **tester**, and often
   **security**. They do not see the builder's thoughts, only the task and the result.
   See [the three levels](HOW-IT-WORKS.md#how-much-is-checked).
4. **Reviewer** reports a blocker. **Lead** sends only that, with the task and the pull
   request, to a **new builder**. The first one would have to load its whole history again.
5. That **builder** fixes it. One **new reviewer** checks the fix, plus whoever else found
   the problem. After 2 rounds it comes to you.
6. **Lead** asks you to merge, with proof. **You** say yes.
7. **Lead** writes the result and the minutes in `STATUS.md` and takes the next task.
8. When all tasks of the phase are merged, the **tester** tries everything together, the
   **designer** looks at every screen that changed, and **security** checks the whole
   phase. Only then is anything fixed, in one round.

## Who decides

| Who | Decides |
|---|---|
| You | What to build, the plan, every merge, every release |
| Lead | The order, who does what, small things that are easy to undo |
| Architect and designer | They propose. You approve it with the plan. |
| Builder | How to write its own task, inside the plan |
| Reviewer | Whether a problem is a blocker, using the rule in `RULES.md` |
| Advisor | Nothing. It gives you its opinion. |

These are judgements by an AI that follows text, so they can be wrong. That is why
someone else reviews, and why the four decisions are yours. Which limits are enforced
and which are only instructions: [How it works](HOW-IT-WORKS.md#the-rules-that-keep-it-under-control).

## Look inside yourself

**Ask the lead**, at any time:

```text
Show me, word for word, the last task you sent to an agent and the report it sent
back. Then say in three lines why you chose that agent and what you decided from the
report.
```

**See who is working now.** Type `/tasks` in the lead's window.

**Read the full record.** Claude Code saves each agent's conversation on your computer.
The newest ones, in a normal Terminal window:

```bash
ls -t ~/.claude/projects/*/*/subagents/*.jsonl | head
```

They are hard to read as they are. Give the lead a file name and ask it to explain that
conversation step by step.

Claude Code's own guide to agents: https://code.claude.com/docs/en/sub-agents
