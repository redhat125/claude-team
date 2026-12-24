#!/usr/bin/env bash
# Turns phone access and phone notifications on or off for Claude Code.
#
#   bash new-sessions-phone-setup.sh        turn on
#   bash new-sessions-phone-setup.sh off    turn off
#
# Run once per computer. It changes three lines in your personal Claude Code
# settings and leaves everything else as it is. A backup is made first.
set -euo pipefail

case "${1:-on}" in
  on)  value=true ;;
  off) value=false ;;
  *)   echo "Usage: bash new-sessions-phone-setup.sh [on|off]"; exit 1 ;;
esac
if ! command -v python3 >/dev/null 2>&1; then
  echo "This needs python3, which was not found."
  echo "Do it by hand instead: in Claude Code, type /config and turn on"
  echo "'Enable Remote Control for all sessions' and the two 'Push when' settings."
  exit 1
fi

dir="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"
mkdir -p "$dir"
python3 - "$dir/settings.json" "$value" <<'PY'
import json, os, shutil, sys

path, value = sys.argv[1], sys.argv[2] == "true"
keys = ["remoteControlAtStartup", "inputNeededNotifEnabled", "agentPushNotifEnabled"]
data = {}
if os.path.exists(path):
    text = open(path, encoding="utf-8").read()
    if text.strip():
        try:
            data = json.loads(text)
        except ValueError as error:
            sys.exit(f"Nothing was changed. {path} is not valid JSON: {error}")
        if not isinstance(data, dict):
            sys.exit(f"Nothing was changed. {path} does not look like a settings file.")
if all(data.get(key) is value for key in keys):
    print("Already", "on." if value else "off.", "Nothing to change.")
    sys.exit()
if os.path.exists(path):
    shutil.copyfile(path, path + ".backup")
for key in keys:
    data[key] = value
with open(path, "w", encoding="utf-8") as out:
    json.dump(data, out, indent=2, ensure_ascii=False)
    out.write("\n")
print("Phone access and notifications are now", "ON." if value else "OFF.")
PY

if [ "$value" = true ]; then
  echo
  echo "This applies to every Claude Code session you start in Terminal from now on."
  echo "On your phone: open the Claude app, tap Code, and choose the session."
  echo "To turn it off again: bash new-sessions-phone-setup.sh off"
fi
