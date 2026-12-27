# Changes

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
