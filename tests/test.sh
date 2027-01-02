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

# 4b. The lead stays short, the advisor cannot edit, nothing private is in this repo
words="$(wc -w < "$here/team/.claude/agents/lead.md")"
[ "$words" -le 800 ] || fail "lead.md has $words words. Keep it under 800: remove something."
tools="$(sed -n 's/^tools: //p' "$here/team/.claude/agents/advisor.md")"
case "$tools" in ''|*Write*|*Edit*|*Agent*) fail "the advisor must not be able to edit files or start agents" ;; esac
if grep -q '^memory:' "$here/team/.claude/agents/advisor.md"; then fail "memory would let the advisor write files"; fi
if [ -n "$(cd "$here" && git ls-files 2>/dev/null | grep -E '(^|/)(owner\.md|secrets/)' || true)" ]; then fail "a private file is in this repo"; fi
grep -oE '^M[0-9]+' "$here/tests/situations/moments.md" | sort > "$tmp/moments"
grep -oE '^\| M[0-9]+' "$here/tests/situations/marking.md" | tr -d '| ' | sort > "$tmp/marks"
cmp -s "$tmp/moments" "$tmp/marks" || fail "moments.md and marking.md do not list the same situations"
pass "lead, advisor and situations"

# 4c. Agents that can run commands explain them to the owner
for f in "$here"/team/.claude/agents/*.md; do
  if grep -q '^tools:' "$f" && ! grep '^tools:' "$f" | grep -qw Bash; then continue; fi
  grep -q '^\(- \)\{0,1\}Give every command a description in plain words' "$f" || fail "$(basename "$f") does not explain its commands"
done
grep -q '^- Give every command a description' "$here/team/docs/team/RULES.md" || fail "RULES.md does not mention command descriptions"
pass "commands are explained"

# 4c2. Agents share one computer without getting in each other's way
for a in builder tester reviewer; do
  tr -s ' \n' ' ' < "$here/team/.claude/agents/$a.md" | grep -q 'scratch folder, database and ports in your task.*Never empty or delete one you did not create' \
    || fail "$a.md does not say to use only its own scratch folder and database"
done
grep -q '^## Sharing one computer' "$here/team/docs/team/RULES.md" || fail "RULES.md has no rules for sharing one computer"
grep -q '"Sharing one computer"' "$here/team/.claude/skills/team-build/SKILL.md" || fail "/team-build does not use the sharing rules"
pass "sharing one computer"

# 4c3. The project page and "ask the advisor"
grep -q '^### About this project' "$here/team/CLAUDE.section.md" || fail "the team section has no 'About this project'"
for f in .claude/agents/advisor.md .claude/agents/designer.md docs/team/RULES.md .claude/skills/team-setup/SKILL.md .claude/skills/team-go/SKILL.md .claude/skills/team-idea/SKILL.md .claude/skills/team-close/SKILL.md; do
  tr -s ' \n' ' ' < "$here/team/$f" | grep -q 'About this project' || fail "$f does not use 'About this project'"
done
for f in .claude/agents/advisor.md .claude/agents/lead.md; do
  tr -s ' \n' ' ' < "$here/team/$f" | grep -q '"ask the advisor"' || fail "$f does not say that 'ask the advisor' is enough"
done
pass "project page and advisor"

# 4c4. The map shows every agent and every command
for f in "$here"/docs/images/map.svg "$here"/docs/MAP.md "$here"/docs/AGENTS-AND-SKILLS.md; do
  for a in "$here"/team/.claude/agents/*.md; do
    grep -qw "$(basename "$a" .md)" "$f" || fail "$(basename "$f") does not show the agent $(basename "$a" .md). See docs/images/make-pictures.py"
  done
  for s in "$here"/team/.claude/skills/*/; do
    grep -q "/$(basename "$s")" "$f" || fail "$(basename "$f") does not show /$(basename "$s"). See docs/images/make-pictures.py"
  done
done
for a in "$here"/team/.claude/agents/*.md; do
  grep -qiw "$(basename "$a" .md)" "$here/docs/images/messages.svg" || fail "messages.svg does not show the agent $(basename "$a" .md)"
done
pass "map is complete"

# 4c5. How much checking: one table, and the pieces that depend on it
[ "$(grep -rl '^| Light |' "$here/team" | wc -l | tr -d ' ')" = 1 ] || fail "the level table must be in RULES.md only"
grep -q '^| Light |' "$here/team/docs/team/RULES.md" || fail "RULES.md has no level table"
grep -q '^- Level: ' "$here/team/docs/team/templates/plan.md" || fail "the plan has no level for a task"
for a in reviewer tester; do
  tr -s ' \n' ' ' < "$here/team/.claude/agents/$a.md" | grep -q 'data that is wrong, late, missing or repeated' || fail "$a.md does not look for wrong, late, missing or repeated data"
done
tr -s ' \n' ' ' < "$here/team/.claude/agents/tester.md" | grep -q 'A Full task, or a release: Try each check exactly as written. Then try the most likely failure.' || fail "tester.md: Full tasks and releases need every check"
tr -s ' \n' ' ' < "$here/team/.claude/skills/team-build/SKILL.md" | grep -q 'Then ONE new reviewer checks the fix' || fail "/team-build: one new reviewer for a fix"
grep '^| Full |' "$here/team/docs/team/RULES.md" | grep 'Money, login, permissions, uploads, a public API' | grep 'personal data' | grep 'Deleting or moving any data' | grep -q 'A full review and a test. Security too, unless reuse is the only reason' \
  || fail "RULES.md: risky tasks need security before the merge"
pass "how much checking"

# 4c6. Less waiting, without losing anything
says() { tr -s ' \n' ' ' < "$here/team/$1" | grep -F -- "$2" > /dev/null || fail "$1 does not say: $2"; }
build=.claude/skills/team-build/SKILL.md
says .claude/agents/builder.md 'Do not wait for the checks on GitHub'
says .claude/agents/builder.md 'Add "For whoever fixes this"'
says "$build" 'For Full, also send the tester, and security when the table says so.'
says "$build" 'Ask for no merge before they pass.'
says "$build" 'Fix every blocker, however many there are.'
says "$build" 'Send security to check everything the phase changed'
says "$build" 'also do these checks once in the middle'
says docs/team/RULES.md '## Usual risks'
says docs/team/RULES.md 'This is not a limit on work or on tests that are still running.'
if grep -q '^maxTurns:' "$here/team/.claude/agents/builder.md"; then
  says "$build" 'First ask the SAME builder for a hand-over'
  says "$build" 'It reviews the whole change, goes through every check'
fi
pass "less waiting"

# 4d. Running a deploy or publish script asks first. Reading it does not.
# A star in a rule matches any text. A star at the end after a space may also match nothing.
asks() {
  local rule
  while IFS= read -r rule; do
    # shellcheck disable=SC2254
    case "$1" in $rule) return 0 ;; esac
    case "$rule" in *' *') [ "$1" = "${rule% \*}" ] && return 0 ;; esac
  done < "$tmp/rules"
  return 1
}
sed -n '/"ask"/,/\]/p' "$here/team/settings.json.example" | sed -n 's/^ *"Bash(\(.*\))",\{0,1\}$/\1/p' > "$tmp/rules"
for s in deploy.sh publish.sh; do
  for c in "bash $s" "bash infra/$s v1.2" "sh ./infra/$s" "./$s" "./infra/server/$s --now" "infra/$s" "scripts/$s" "/Users/me/app/$s" "~/app/$s" "bash -x infra/$s" "sudo ./$s" "env A=1 bash $s" "source $s"; do
    asks "$c" || fail "would run without asking: $c"
  done
  for c in "cat infra/$s" "grep -n main infra/$s" "git diff main -- infra/$s" "sed -n 1,40p infra/$s" "ls -l infra/$s" "git log --oneline infra/$s" "shellcheck infra/$s"; do
    if asks "$c"; then fail "asks for nothing: $c"; fi
  done
done
for c in "gh pr merge 12 --squash" "git tag v1" "make deploy" "npm publish" "./secret.sh run key -- true"; do asks "$c" || fail "would run without asking: $c"; done
pass "deploy questions"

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

# 8c. Secrets: hidden, ignored by git, deleted after one use
sec="$tmp/sec"; mkdir "$sec"; git -C "$sec" init -q
bash "$here/install.sh" "$sec" > "$tmp/out"
(
  cd "$sec"; git add -A; git -c user.email=a@b.c -c user.name=x commit -qm start
  ./secret.sh new mail-key "a test mail" > "$tmp/out"
  if ./secret.sh run mail-key -- true 2> "$tmp/out"; then fail "ran with an empty secret"; fi
  printf '  pa$$ "w\\rd\r\n' > secrets/mail-key.txt
  ./secret.sh run mail-key -- sh -c 'printf "%s\n" "$MAIL_KEY"; printf "%s\n" "$MAIL_KEY" >&2; exit 7' > "$tmp/out" && fail "lost the exit code"
  [ "$(grep -c '^\[hidden\]$' "$tmp/out")" = 2 ] || fail "a secret was shown"
  ./secret.sh run mail-key -- sh -c '[ "$MAIL_KEY" = "pa\$\$ \"w\\rd" ]' || fail "a secret was changed on the way"
  ./secret.sh new code "sign in" --once > "$tmp/out"; echo 123456 | ./secret.sh fill code > "$tmp/out"
  ./secret.sh run code -- true > "$tmp/out"; [ ! -e secrets/code.once.txt ] || fail "a one-time code was kept"
  ./secret.sh list > "$tmp/out"; grep -q '^mail-key: ready' "$tmp/out" || fail "a kept secret is gone"
  if grep -q 'pa\$\$\|^code' "$tmp/out"; then fail "list shows too much"; fi
  if ./secret.sh new ../x "y" 2> "$tmp/out"; then fail "accepted a bad name"; fi
  [ -z "$(git status --porcelain)" ] || fail "git can see the secrets folder"
  git worktree add -q "$tmp/sec-copy"; (cd "$tmp/sec-copy" && ./secret.sh list | grep -q '^mail-key: ready') || fail "not found from a builder's copy"
  ./secret.sh remove mail-key > "$tmp/out"; [ ! -e secrets/mail-key.txt ] || fail "remove"
  : > .gitignore
  if ./secret.sh new other "x" 2> "$tmp/out"; then fail "made a file that git can see"; fi
)
track="$tmp/track"; mkdir -p "$track/secrets"; git -C "$track" init -q; echo x > "$track/secrets/real.yml"; git -C "$track" add -A
bash "$here/install.sh" "$track" > "$tmp/out"
grep -qxF '/secrets/*.txt' "$track/.gitignore" && ! grep -qxF '/secrets/' "$track/.gitignore" || fail "hid a project's own secrets folder"
pass "secrets"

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
