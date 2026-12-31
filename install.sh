#!/usr/bin/env bash
# Installs or updates the agent team in a project.
#
#   bash install.sh /path/to/project
#
# Safe to run again. It never overwrites a file you have changed.
set -euo pipefail

here="$(cd "$(dirname "$0")" && pwd)"
version="$(cat "$here/VERSION")"

if [ $# -ne 1 ]; then
  echo "Usage: bash install.sh /path/to/project"
  exit 1
fi
if [ ! -d "$1" ]; then
  echo "This folder does not exist: $1"
  exit 1
fi
cd "$1"
if ! root="$(git rev-parse --show-toplevel 2>/dev/null)"; then
  echo "This folder is not a git repo: $PWD"
  echo "See 'Part B' in the README for how to create one."
  exit 1
fi
cd "$root"
if [ "$(pwd -P)" = "$(cd "$here" && pwd -P)" ]; then
  echo "This is the claude-team repo itself. Give the path of a project instead."
  exit 1
fi

sum() { shasum -a 256 "$1" | cut -d' ' -f1; }

manifest=".claude/agent-team.manifest"
updates=".claude/agent-team-updates"
new_manifest="$(mktemp)"
trap 'rm -f "$new_manifest"' EXIT
added=0; updated=0; same=0; yours=0

echo "Installing agent team $version into $PWD"
echo

while IFS= read -r -d '' src; do
  rel="${src#"$here"/team/}"
  case "$rel" in CLAUDE.section.md|settings.json.example) continue ;; esac
  want="$(sum "$src")"
  if [ ! -e "$rel" ]; then
    mkdir -p "$(dirname "$rel")"
    cp "$src" "$rel"
    echo "  added    $rel"; added=$((added+1))
    echo "$want  $rel" >> "$new_manifest"
    continue
  fi
  have="$(sum "$rel")"
  before=""
  [ -f "$manifest" ] && before="$(awk -v f="$rel" '$2==f{print $1}' "$manifest")"
  if [ "$have" = "$want" ]; then
    same=$((same+1))
    echo "$want  $rel" >> "$new_manifest"
  elif [ "$rel" = "docs/team/FEEDBACK.md" ]; then
    same=$((same+1))
  elif [ -n "$before" ] && [ "$have" = "$before" ]; then
    cp "$src" "$rel"
    echo "  updated  $rel"; updated=$((updated+1))
    echo "$want  $rel" >> "$new_manifest"
  else
    mkdir -p "$updates/$(dirname "$rel")"
    cp "$src" "$updates/$rel"
    echo "  KEPT YOUR VERSION of $rel"; yours=$((yours+1))
    if [ -n "$before" ]; then echo "$before  $rel" >> "$new_manifest"; fi
  fi
done < <(find "$here/team" -type f -print0)

mkdir -p .claude docs/projects docs/ideas
cp "$new_manifest" "$manifest"
echo "$version" > .claude/agent-team.version

if [ -f CLAUDE.md ] && grep -q 'agent-team:start' CLAUDE.md; then
  :
else
  # A project that already keeps TECH_DEBT.md in its main folder keeps using it.
  debt="docs/TECH_DEBT.md"
  if [ -e TECH_DEBT.md ]; then debt="TECH_DEBT.md"; fi
  { if [ -s CLAUDE.md ]; then echo; fi
    sed "s#^- Tech debt file: .*#- Tech debt file: $debt#" "$here/team/CLAUDE.section.md"; } >> CLAUDE.md
  echo "  added    the team section in CLAUDE.md"
fi

example=".claude/settings.agent-team-example.json"
if [ ! -e .claude/settings.json ]; then
  cp "$here/team/settings.json.example" .claude/settings.json
  echo "  added    .claude/settings.json"
elif ! cmp -s "$here/team/settings.json.example" .claude/settings.json; then
  cp "$here/team/settings.json.example" "$example"
  echo "  note     you have your own .claude/settings.json, so it was not changed."
  echo "           /team-setup will show you what to add from $example"
fi

touch .gitignore
# The whole secrets folder is ignored, unless the project already keeps files there in git.
secrets='/secrets/'
if [ -n "$(git ls-files secrets | head -1)" ]; then secrets='/secrets/*.txt'; fi
for line in '.claude/worktrees/' '.claude/agent-team-updates/' '.claude/settings.local.json' "$secrets"; do
  if ! grep -qxF "$line" .gitignore; then
    if [ -s .gitignore ] && [ -n "$(tail -c1 .gitignore)" ]; then echo >> .gitignore; fi
    echo "$line" >> .gitignore
  fi
done
if [ ! -e docs/TECH_DEBT.md ] && [ ! -e TECH_DEBT.md ]; then
  printf '# Tech debt\n\nSmall things found but not fixed yet.\n\n| Date | Item | Found in | When (before release, later, drop) |\n|---|---|---|---|\n' > docs/TECH_DEBT.md
fi

echo
echo "Done. Added $added, updated $updated, already current $same, kept yours $yours."
if [ "$yours" -gt 0 ]; then
  echo "The new versions of the files you changed are in $updates/ for you to compare."
fi
echo
echo "Next:"
echo "  cd \"$PWD\""
echo "  claude --agent lead"
echo "  then type: /team-setup"
echo
echo "Shortcut for the last two: ./team.sh setup"
