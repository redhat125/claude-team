#!/usr/bin/env bash
# Starts the agent team in this project. Run it from the project's main folder:
#
#   ./team.sh                            show your projects and what you can type
#   ./team.sh setup                      once, after installing the team
#   ./team.sh docs/ideas/book-lender.md  start a new idea
#   ./team.sh book-lender                continue a project, for every new phase
#   ./team.sh fix "the date is wrong"    a bug or small change
#   ./team.sh open                       only open the lead
#
# It asks if you want this session on your phone, then starts the lead.
set -euo pipefail
cd "$(dirname "$0")"

help() {
  echo "What you can type:"
  echo "  ./team.sh setup                   once, after installing the team"
  echo "  ./team.sh docs/ideas/<file>.md    start a new idea"
  echo "  ./team.sh <short name>            continue a project"
  echo "  ./team.sh fix \"what is wrong\"     a bug or small change"
  echo "  ./team.sh open                    only open the lead"
  echo
  echo "Your projects:"
  local found=no d
  for d in docs/projects/*/; do
    if [ -d "$d" ]; then echo "  $(basename "$d")"; found=yes; fi
  done
  if [ "$found" = no ]; then echo "  none yet"; fi
  echo "Your idea files:"
  found=no
  for d in docs/ideas/*.md; do
    if [ -f "$d" ]; then echo "  $d"; found=yes; fi
  done
  if [ "$found" = no ]; then echo "  none yet"; fi
}

if [ $# -eq 0 ]; then help; exit 0; fi

name="$(basename "$PWD")"
first="$1"
case "$first" in
  open)
    prompt="" ;;
  setup|fix|status|release|idea|plan|build|close|go)
    shift
    prompt="/team-$first${*:+ $*}" ;;
  *)
    prompt="/team-go $*"
    if [ $# -eq 1 ]; then
      case "$first" in
        *" "*) ;; # an idea or request in words
        *.md|*/*)
          if [ ! -f "$first" ]; then
            echo "There is no file called $first"; echo; help; exit 1
          fi
          name="$(basename "$first" .md)" ;;
        *)
          if [ ! -d "docs/projects/$first" ]; then
            echo "There is no project called $first"; echo; help; exit 1
          fi
          name="$first" ;;
      esac
    fi ;;
esac

if ! command -v claude >/dev/null 2>&1; then
  echo "Claude Code was not found. Open a new Terminal window and try again."
  exit 1
fi

phone="${TEAM_PHONE:-}"
if [ -z "$phone" ]; then
  if ! read -r -p "Do you want this session on your phone? (y/n): " phone; then phone=n; fi
fi

args=(--agent lead)
if [ -n "$prompt" ]; then args+=("$prompt"); fi
case "$phone" in
  y|Y|yes|Yes|YES)
    args+=(--remote-control "$name")
    args+=(--settings '{"inputNeededNotifEnabled": true, "agentPushNotifEnabled": true}')
    echo "Phone: ON for this session only. In the Claude app, tap Code and choose \"$name\"." ;;
  *)
    args+=(--settings '{"remoteControlAtStartup": false}')
    echo "Phone: OFF for this session. To turn it on later, type /remote-control in the lead." ;;
esac
if [ -n "$prompt" ]; then
  echo "Starting the lead with: $prompt"
  echo "If it does not begin by itself, type that line in the lead."
fi
export AGENT_TEAM_START=1
exec claude "${args[@]}"
