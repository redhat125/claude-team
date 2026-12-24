# Changes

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
