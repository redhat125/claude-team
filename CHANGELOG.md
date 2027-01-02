# Changes

## 1.6.0 (2027-01-02)

Less waiting and fewer rounds, after measuring a real phase. No check was removed.

- A builder returns as soon as its pull request is open. The lead watches the checks on
  GitHub, and you are not asked to merge before they pass
- A new builder does each round of fixes, with short notes from the first one
- A builder stops after 120 steps. It then hands over properly, a new one continues, and
  the whole change is reviewed
- The full picture comes first: usual risks, known debts, and every place that shows the
  same fact
- At the end of a phase, security now checks everything that changed. Risky tasks keep
  their own security check before the merge
- All checks at the end come first, then one round of fixes. Every serious problem is
  fixed, however many there are. Small ones only if users will notice and it is quick
- Reviewers search hard for serious problems, and leave out style and taste
- Waiting for something else has a time limit. Work never has one
- Not tried with real agents yet. Compare your first two tasks with earlier ones
- Needs Claude Code 2.1.246 or later, so that a builder that stops at its limit says so.
  Check with: claude --version
- Projects that already have the team: update between phases, not in the middle of one.
  No permission settings change

## 1.5.0 (2027-01-01)

- Checks now fit the task. Each task has a level, Light, Normal or Full, set by what a
  mistake would do to a real person. You see the levels when you approve the plan, and
  only you can lower one
- Every pull request still gets an independent review. The tester comes for Full tasks
  and at the end of the phase. The designer looks once, at the end, at every screen that
  changed
- A few cut pixels no longer cause a fix round. A wrong number or an untrue message does,
  even if it is short or uncommon
- After a fix, one new reviewer checks it, plus whoever else found the problem
- The lead notes the time for building, checking and waiting for you, and tells you if
  checking takes too long
- The price: a problem in a Normal task may be found at the end of the phase, not the
  same day. Nothing is released before the check at the end passes
- Projects that already have the team: update between phases, not in the middle of one.
  The next /team-go shows you a level for each task that is left, and any rule of your
  own project that asks for other checks. No permission settings change

## 1.4.3 (2026-12-31)

- "Ask the advisor" is all you need to type, for a plan, a choice, words, a screen, a
  price or a message. The lead prepares it and the advisor works out what to check
- For a list or a text it shows only what should change. If nothing is wrong it says so
- The lead offers the advisor when you must approve something users will see or pay
- New: "About this project" in CLAUDE.md, 10 lines about who your users are and what
  helps them. Every agent reads it. The lead writes it, you agree to it
- Projects that already have the team: nothing to do by hand. The next /team-go drafts
  the page and shows it to you
- Tested on six made-up projects and 15 everyday situations: tests/situations/

## 1.4.2 (2026-12-31)

- Agents no longer get in each other's way: each has its own scratch folder, database
  and ports, nobody empties a shared one, and at most 2 heavy test runs go at once
- A reviewer can't call something safe without checking it
- Checks are copied from the plan. The lead's own extra ideas go to Later
- You see new words for users once, in one list at the start of a phase. Small ones
  added later are listed in the pull request
- Screenshots are taken after the last commit and name it
- Projects that already have the team: to change the limit of 2, add the line "Heavy
  test runs at the same time: 2" to the team section of CLAUDE.md

## 1.4.1 (2026-12-31)

- When you are asked to allow a command, the agents now say in plain words what it does
- You are asked when a deploy or publish script runs, no longer when an agent only
  reads it
- Projects that already have the team: in .claude/settings.json, replace
  "Bash(*deploy.sh*)" and "Bash(*publish.sh*)" with the longer list from
  .claude/settings.agent-team-example.json. /team-setup helps with rules of your own

## 1.4.0 (2026-12-31)

- The lead works by judgement: 8 principles instead of a fixed script. You can ask,
  change your mind, pause or go away at any time. Tested on 32 everyday situations
- New: the advisor, an independent second opinion for you. The lead calls it for
  important decisions and every plan, or say "ask the advisor"
- New: ./secret.sh and a secrets folder, so passwords, keys and one-time codes never
  go in the chat or in git
- /team-go can start on a half-built project with an existing brief, and tells you what
  happened while you were away
- The plan review asks who could be misled, blamed or lose something. Plans show how
  many pull requests they need and how real people will use the result
- Agents read only their own part of the plan
- Lessons about the team are written down when they happen. New docs/FINDINGS.md for
  lessons from other chats
- Optional: a private page about you, outside every project (owner.template.md)
- New guide: docs/TALKING-TO-THE-LEAD.md
- Projects that already have the team: copy the new lines from
  .claude/settings.agent-team-example.json into .claude/settings.json. /team-setup
  shows you which ones

## 1.3.0 (2026-12-28)

- Commands that deploy, publish, tag a release or log in to a server now ask you
  first, also in auto mode. /team-setup looks for the ones your project has
- A project that already has TECH_DEBT.md in its main folder keeps using it, in
  its own format. No second file is created
- One builder at a time to start with. Change the number in CLAUDE.md
- Plans include made-up sample data when screens need it, and the tester uses only
  a local server
- The designer compares screenshots with the design named in the plan
- Projects that already have the team: add the two new lines, "Tech debt file" and
  "Builders at the same time", to the team section of CLAUDE.md, and copy the new
  "ask" and "deny" lines from .claude/settings.agent-team-example.json

## 1.2.1 (2026-12-25)

- The guides use "claude --agent lead" and the /team- commands as the main way
  again. ./team.sh is an optional shortcut
- The lead reminds you about /remote-control in the first message of every session

## 1.2.0 (2026-12-25)

- New: ./team.sh in every project's main folder. It asks if you want the session
  on your phone, then starts the lead with the right command
- The phone choice covers one session only, and is asked again for every phase
- The lead gives the exact ./team.sh line at the end of each phase
- The installer no longer suggests phone access for all sessions

## 1.1.1 (2026-12-25)

- Renamed phone-setup.sh to new-sessions-phone-setup.sh, because it applies to
  sessions you start after running it

## 1.1.0 (2026-12-25)

- New: phone-setup.sh turns on phone access and notifications once per computer
- The installer shows a tip when phone access is off

## 1.0.0 (2026-12-25)

First version.

- Nine agents: lead, researcher, product, designer, architect, builder,
  reviewer, tester, security
- Nine commands: /team-setup, /team-go, /team-idea, /team-plan, /team-build,
  /team-fix, /team-status, /team-close, /team-release
- Rules that limit fix rounds, stop drift and require proof
- Installer that also updates a project and keeps your changes
- /improve-team, to bring lessons from projects back here

Tested: the installer, the file checks, and that Claude Code 2.1.358 accepts all
agents and commands. Not yet tested: a full project from idea to release. Treat
the first real run as the test, and record what goes wrong in FEEDBACK.md.
