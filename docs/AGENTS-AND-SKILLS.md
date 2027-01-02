# Every agent and every command

The details behind [the map](MAP.md). There are 10 agents and 9 commands. An agent is
**who** does the work. A command, also called a skill, is **the list of steps** that the
lead follows.

The full instructions are in `team/.claude/agents/` and `team/.claude/skills/`. In your
own project they are in `.claude/agents/` and `.claude/skills/`.

## The agents

You talk only to the lead. It starts the other nine when they are needed.

### lead

- **Job:** runs the project. Gives out work, checks the results, keeps `STATUS.md`
  true, and asks you for decisions.
- **Works when:** always. You start it with `claude --agent lead`.
- **May not:** write product code, or go past one of your four decisions.
- **Model:** Opus

### Before any code

**researcher**, finds out if the idea is worth building

- **Works when:** a new idea starts
- **Gets:** your idea file
- **Does:** looks on the web for who has the problem, competitors and their prices,
  risks and gaps. Puts a link beside each fact.
- **Gives back:** `research.md`, and a verdict: BUILD, CHANGE or DROP
- **May not:** run commands
- **Model:** Sonnet

**product**, decides what version 1 is

- **Works when:** after the research, and again at the start of planning
- **Gets:** your idea and the research
- **Does:** cuts the idea to the smallest useful version. Writes checks that can pass or
  fail.
- **Gives back:** `brief.md`, then `spec.md`
- **May not:** choose the technology, or run commands
- **Model:** Opus

**designer**, decides what people see

- **Works when:** in planning, if there are screens. Again at the end of a phase, to
  compare every changed screen with the design, once.
- **Gets:** the spec and the page about your users
- **Does:** the steps, the screens, the exact words, and what shows when something is
  empty, loading or broken
- **Gives back:** `design.md`, or a list of differences
- **Model:** Opus

**architect**, decides how it is built

- **Works when:** in planning, after the design
- **Gets:** the spec, the design and the real code
- **Does:** chooses the approach, splits the work into phases and small tasks, gives
  each a level (how much it is checked), and puts the riskiest part first
- **Gives back:** `plan.md` and the top 3 risks
- **May not:** change code
- **Model:** Opus

### Writing the code

**builder**, builds one task

- **Works when:** in every build task, and for every round of fixes. A new one each time.
- **Gets:** one task, its checks and the files to read
- **Does:** writes tests and code in its own copy of the project, runs them, opens a
  pull request
- **Gives back:** the link, proof for each check, and short notes for whoever fixes it
- **May not:** merge, push to main, do extra work, or start other agents. Stops after 120
  steps.
- **Model:** Sonnet

### Checking the code

None of these three wrote the code, and none of them may change it.

**reviewer**, reads the code to find bugs

- **Works when:** for every pull request, a new one each time. It also checks the plan.
- **Gets:** the task, the plan and the pull request
- **Does:** looks for wrong behaviour, missed cases, lost or leaked data, and tests that
  prove nothing. A quick look for Light tasks. If only a real run can settle something,
  it asks for that run before the merge.
- **Gives back:** APPROVE or FIX, with file, line and steps for each problem
- **Model:** Opus

**tester**, uses it like a real person

- **Works when:** for every Full task, at the end of a phase, and before a release
- **Gets:** the checks and the pull request
- **Does:** starts the app with made-up data, tries every check, then the most likely
  failure. At the end of a phase it tries whole journeys, like a real person.
- **Gives back:** PASS, FAIL, NOT TESTED or NEEDS OWNER, with proof
- **Model:** Sonnet

**security**, looks for ways to misuse it

- **Works when:** a change touches login, permissions, payments, personal data, uploads,
  secrets or a public API. Once for everything a phase changed. Always before a release.
- **Gets:** the pull request, or the whole phase
- **Does:** checks if someone can see another person's data, get in without permission,
  or find a secret in the code
- **Gives back:** APPROVE or FIX, with what could happen
- **Model:** Opus

### For you

**advisor**, gives you a second opinion

- **Works when:** you say "ask the advisor", for big decisions, and for every plan
- **Gets:** the question, the options and the files, but not what the lead would choose
- **Does:** reads the real files and thinks about each person it touches
- **Gives back:** its pick, what happens if it is wrong, what it could not check, and a
  reply you can send
- **May not:** change anything, or say yes for you
- **Model:** Opus

## The commands

Type these to the lead. `name` is your project's short name, such as `book-lender`.

### The ones you need

**`/team-setup`**, prepares a project. Once, after installing.

1. Checks git, GitHub, settings and the secrets folder
2. Fills in `CLAUDE.md`: how to run the project, and who your users are
3. Shows you a table of what is ready and what you must do

**`/team-go name`**, runs everything. Also `/team-go docs/ideas/x.md` for a new idea.

1. Finds where the project stands
2. Runs idea, plan, build and close, one after the other. Release only when the plan
   says so or you ask.
3. Stops for each of your decisions

**`/team-fix what is wrong`**, a bug or a small change. No brief and no plan.

1. Writes 1 to 3 checks. For a bug, the first is that it is gone.
2. Sends a builder, then a new reviewer, and the tester and security if needed
3. Gives you the pull request to merge
4. Stops and says so if the job is bigger than it looked

**`/team-status name`**, tells you the truth about where you are.

1. Compares the plan with git and the pull requests, not with old messages
2. Corrects `STATUS.md` and lists work that nobody planned
3. Tells you what is stuck and what comes next. Starts nothing.

### The steps inside /team-go

You can also run one of them alone.

**`/team-idea x.md`**, from an idea to a brief

1. Saves your idea in your own words
2. Sends the researcher, then product
3. **Your decision 1:** is it worth building?

**`/team-plan name`**, from the brief to a plan

1. Sends product for the spec, the designer if there are screens, then the architect
2. Sends a reviewer to look for gaps, then the advisor
3. **Your decision 2:** are these the right phases?

**`/team-build name phase 1`**, builds one phase

1. Shows you new words for users once, in one list
2. For each task: builder, then reviewer. For Full tasks also the tester, and security
   when needed. See [the three levels](HOW-IT-WORKS.md#how-much-is-checked).
3. At most 2 rounds of fixes, each by a new builder. After that, you decide.
4. **Your decision 3:** merge each pull request
5. The tester tries the whole phase, the designer looks at every changed screen, and
   security checks everything that changed
6. One round of fixes, then you get steps to try it

**`/team-close name`**, finishes a phase

1. Lists what went wrong, suggests lessons for `CLAUDE.md`, and shows the time spent
   building, checking and waiting for you
2. Sorts the tech debt, and offers to clean up
3. Asks for your yes, then tells you how to start the next phase

**`/team-release name`**, gives it to real users

1. The tester runs every check again, and security looks at everything that changed
2. Writes `release.md` with exact steps and how to undo them
3. **Your decision 4:** release it?
4. Does one step at a time and checks each one

### One more, only in the claude-team repo

**`/improve-team`**, makes the team itself better. Run it in a normal session there, not
with the lead. It reads the problems you collected and proposes changes. See
[Improve the team](IMPROVE-THE-TEAM.md).
