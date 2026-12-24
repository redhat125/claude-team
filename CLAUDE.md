# claude-team

This repo holds an agent team for Claude Code. It is not an app. The files under
team/ are copied into other projects by install.sh.

- team/ is what projects receive. Everything else is for this repo only.
- Instructions in team/ must work for any project. Never mention a real product.
- The reader of README.md and docs/ is the owner. Use short, plain sentences.
  Say where to type a command and what they should see after it.
- Any change under team/ needs a new VERSION, a CHANGELOG.md entry, and updated
  docs if the owner would notice it.
- Prefer changing or removing a line over adding one. Long instructions are
  followed less well.
- Run "bash tests/test.sh" before every commit.
- To change the team, use /improve-team in a normal session ("claude", not
  "claude --agent lead").
