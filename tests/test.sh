#!/usr/bin/env bash
# Checks the team files and the installer. Run after every change:
#   bash tests/test.sh
# It does not run the agents, so it uses none of your Claude usage.
set -euo pipefail
here="$(cd "$(dirname "$0")/.." && pwd)"
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
pass() { echo "ok    $1"; }
fail() { echo "FAIL  $1"; exit 1; }

# 1. Every agent and skill has a name that matches its file, and a description
for f in "$here"/team/.claude/agents/*.md; do
  n="$(basename "$f" .md)"
  grep -qx "name: $n" "$f" || fail "$f: name must be '$n'"
  grep -q '^description: .' "$f" || fail "$f: no description"
done
for d in "$here"/team/.claude/skills/*/ "$here"/.claude/skills/*/; do
  n="$(basename "$d")"
  grep -qx "name: $n" "$d/SKILL.md" || fail "$d: name must be '$n'"
  grep -q '^description: .' "$d/SKILL.md" || fail "$d: no description"
done
pass "names and descriptions"

# 2. The lead lists exactly the specialists that exist
listed="$(sed -n 's/^tools: Agent(\([^)]*\)).*/\1/p' "$here/team/.claude/agents/lead.md" | tr -d ' ' | tr ',' '\n' | sort)"
exist="$(ls "$here/team/.claude/agents" | sed 's/\.md$//' | grep -v '^lead$' | sort)"
[ "$listed" = "$exist" ] || fail "the Agent(...) list in lead.md does not match the agent files"
pass "lead knows every specialist"

# 3. Every team file mentioned inside the team exists
while IFS= read -r ref; do
  [ -e "$here/team/$ref" ] || fail "missing file mentioned in the team: $ref"
done < <(grep -rhoE '(docs/team/[A-Za-z_/-]+\.md|\.claude/skills/[a-z-]+/SKILL\.md)' "$here/team" | sort -u)
pass "file references"

# 4. Every /team- command in the docs exists, and every command is documented
cmds="$(ls "$here/team/.claude/skills")"
while IFS= read -r c; do
  echo "$cmds" | grep -qx "${c#/}" || fail "docs mention $c, which does not exist"
done < <(grep -rhoE '/team-[a-z]+' "$here/README.md" "$here/docs" "$here/team" | sort -u)
for c in $cmds; do grep -q "/$c" "$here/README.md" || fail "/$c is not in the README"; done
pass "commands match the docs"

# 5. Install into an empty repo
new="$tmp/new project"; mkdir "$new"; git -C "$new" init -q
bash "$here/install.sh" "$new" > "$tmp/out"
[ -f "$new/.claude/agents/lead.md" ] && [ -f "$new/.claude/settings.json" ] && [ -f "$new/CLAUDE.md" ] || fail "fresh install"
pass "fresh install, with a space in the path"

# 6. Running it again changes nothing
before="$(cd "$new" && find . -type f -not -path './.git/*' -exec shasum {} + | sort)"
bash "$here/install.sh" "$new" > "$tmp/out"
after="$(cd "$new" && find . -type f -not -path './.git/*' -exec shasum {} + | sort)"
[ "$before" = "$after" ] || fail "second run changed files"
pass "second run changes nothing"

# 7. Update: untouched files are updated, changed files are kept
copy="$tmp/kit"; cp -R "$here" "$copy"
echo "New line from an update." >> "$copy/team/.claude/agents/builder.md"
echo "New line from an update." >> "$copy/team/.claude/agents/tester.md"
echo "My own change." >> "$new/.claude/agents/tester.md"
echo "| today | builder | x | y | |" >> "$new/docs/team/FEEDBACK.md"
bash "$copy/install.sh" "$new" > "$tmp/out"
grep -q "New line from an update" "$new/.claude/agents/builder.md" || fail "untouched file was not updated"
grep -q "My own change" "$new/.claude/agents/tester.md" || fail "your change was lost"
grep -q "New line from an update" "$new/.claude/agents/tester.md" && fail "your file was overwritten"
[ -f "$new/.claude/agent-team-updates/.claude/agents/tester.md" ] || fail "no copy to compare"
grep -q "| today | builder" "$new/docs/team/FEEDBACK.md" || fail "feedback was lost"
bash "$copy/install.sh" "$new" > "$tmp/out"
grep -q "My own change" "$new/.claude/agents/tester.md" || fail "your change was lost on the next run"
pass "update keeps your changes"

# 8. Existing project files are respected
old="$tmp/old"; mkdir -p "$old/.claude"; git -C "$old" init -q
echo '{}' > "$old/.claude/settings.json"; echo '# Mine' > "$old/CLAUDE.md"; printf 'node_modules' > "$old/.gitignore"
bash "$here/install.sh" "$old" > "$tmp/out"
[ "$(cat "$old/.claude/settings.json")" = "{}" ] || fail "settings.json was changed"
head -1 "$old/CLAUDE.md" | grep -qx '# Mine' || fail "CLAUDE.md was changed"
head -1 "$old/.gitignore" | grep -qx 'node_modules' || fail ".gitignore was damaged"
grep -qx -- '- Tech debt file: docs/TECH_DEBT.md' "$old/CLAUDE.md" && [ -f "$old/docs/TECH_DEBT.md" ] || fail "default tech debt file"
pass "existing project files are kept"

# 8b. A project's own TECH_DEBT.md is used, and no second one appears
own="$tmp/own"; mkdir "$own"; git -C "$own" init -q; echo '# My debts' > "$own/TECH_DEBT.md"
bash "$here/install.sh" "$own" > "$tmp/out"; bash "$here/install.sh" "$own" > "$tmp/out"
grep -qx -- '- Tech debt file: TECH_DEBT.md' "$own/CLAUDE.md" || fail "CLAUDE.md does not name the project's tech debt file"
[ ! -e "$own/docs/TECH_DEBT.md" ] || fail "a second tech debt file was created"
[ "$(cat "$own/TECH_DEBT.md")" = "# My debts" ] || fail "the project's tech debt file was changed"
if grep -rn "docs/TECH_DEBT.md" "$own/.claude/agents" "$own/.claude/skills" "$own/docs/team"; then fail "a team file names a fixed tech debt file"; fi
python3 -m json.tool "$own/.claude/settings.json" > /dev/null || fail "settings.json is not valid"
pass "the project's own tech debt file"

# 9. Clear errors
mkdir "$tmp/plain"
if bash "$here/install.sh" "$tmp/plain" > "$tmp/out" 2>&1; then fail "installed outside a git repo"; fi
if bash "$here/install.sh" "$tmp/nowhere" > "$tmp/out" 2>&1; then fail "installed into a missing folder"; fi
pass "clear errors"

# 10. Phone setup: keeps other settings, can be undone, refuses a broken file
export CLAUDE_CONFIG_DIR="$tmp/config"; mkdir "$CLAUDE_CONFIG_DIR"
cfg="$CLAUDE_CONFIG_DIR/settings.json"
echo '{"theme": "dark"}' > "$cfg"
bash "$here/new-sessions-phone-setup.sh" > "$tmp/out"
grep -q '"remoteControlAtStartup": true' "$cfg" && grep -q '"theme": "dark"' "$cfg" || fail "phone setup"
bash "$here/new-sessions-phone-setup.sh" > "$tmp/out"
grep -q "Nothing to change" "$tmp/out" || fail "phone setup is not repeatable"
bash "$here/new-sessions-phone-setup.sh" off > "$tmp/out"
grep -q '"remoteControlAtStartup": false' "$cfg" || fail "phone setup off"
echo '{broken' > "$cfg"
if bash "$here/new-sessions-phone-setup.sh" > "$tmp/out" 2>&1; then fail "accepted a broken settings file"; fi
[ "$(cat "$cfg")" = '{broken' ] || fail "a broken settings file was changed"
unset CLAUDE_CONFIG_DIR
pass "phone setup"

# 11. team.sh starts the lead with the right options (uses a stand-in for claude)
mkdir "$tmp/bin"
printf '#!/bin/sh\nfor a in "$@"; do echo "[$a]"; done\necho "start=$AGENT_TEAM_START"\n' > "$tmp/bin/claude"
chmod +x "$tmp/bin/claude"
start() { (cd "$tmp" && PATH="$tmp/bin:$PATH" "$new/team.sh" "$@") > "$tmp/out" 2>&1; }
mkdir -p "$new/docs/projects/book-lender"; echo x > "$new/docs/ideas/shop.md"
echo y | start book-lender || fail "team.sh with a project"
grep -qxF '[/team-go book-lender]' "$tmp/out" && grep -qxF '[--remote-control]' "$tmp/out" && grep -qxF '[book-lender]' "$tmp/out" && grep -q 'inputNeededNotifEnabled' "$tmp/out" && grep -qx 'start=1' "$tmp/out" || fail "phone yes"
echo n | start book-lender || fail "team.sh, phone no"
if grep -qF '[--remote-control]' "$tmp/out"; then fail "phone no still turned it on"; fi
grep -q '"remoteControlAtStartup": false' "$tmp/out" || fail "phone no does not switch it off"
start docs/ideas/shop.md < /dev/null || fail "team.sh without an answer"
grep -qxF '[/team-go docs/ideas/shop.md]' "$tmp/out" || fail "idea file"
echo n | start setup; grep -qxF '[/team-setup]' "$tmp/out" || fail "setup"
echo n | start fix the "date is" wrong; grep -qxF '[/team-fix the date is wrong]' "$tmp/out" || fail "fix"
echo n | start An app for books; grep -qxF '[/team-go An app for books]' "$tmp/out" || fail "idea in words"
echo n | start fix "it doesn't save"; grep -qxF "[/team-fix it doesn't save]" "$tmp/out" || fail "apostrophe"
echo n | start "docs/ideas/shop.md. Skip research."; grep -qxF "[/team-go docs/ideas/shop.md. Skip research.]" "$tmp/out" || fail "file with a request"
if start bok-lender; then fail "accepted a misspelled project"; fi
grep -q 'no project called bok-lender' "$tmp/out" && grep -qx '  book-lender' "$tmp/out" || fail "no help for a misspelled project"
if start docs/ideas/nope.md; then fail "accepted a missing file"; fi
start && grep -q 'docs/ideas/shop.md' "$tmp/out" || fail "team.sh with nothing after it"
pass "team.sh"

# 12. Claude Code's own validator, when it is installed
if command -v claude >/dev/null 2>&1; then
  claude plugin validate "$new/.claude" > "$tmp/out" 2>&1 || { cat "$tmp/out"; fail "claude plugin validate"; }
  pass "Claude Code accepts the files"
else
  echo "skip  Claude Code is not installed here"
fi
echo; echo "All checks passed."
