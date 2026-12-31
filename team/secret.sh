#!/usr/bin/env bash
# Passwords, keys and one-time codes, without putting them in the chat.
#
#   ./secret.sh new NAME "what it is for"          make an empty file for the owner
#   ./secret.sh new NAME "what it is for" --once   the same, deleted after one use
#   ./secret.sh fill NAME                          the owner types it here, unseen
#   ./secret.sh list                               names and what they are for
#   ./secret.sh run NAME... -- command             use it as $NAME in one command
#   ./secret.sh remove NAME                        delete it
#
# NAME is short, with small letters, numbers and hyphens: mail-test-key.
# In the command it becomes capitals with underscores: $MAIL_TEST_KEY. Write the
# command as: ./secret.sh run mail-test-key -- sh -c 'curl -H "Key: $MAIL_TEST_KEY" ...'
# If the command prints the value, you see [hidden] instead.
set -euo pipefail
umask 077

stop() { echo "$1" >&2; exit 1; }
common="$(git rev-parse --path-format=absolute --git-common-dir 2>/dev/null)" || stop "Run this inside the project."
root="$(dirname "$common")"
dir="$root/secrets"

check_name() {
  case "$1" in ''|-*|*[!a-z0-9-]*) stop "Use a short name with small letters, numbers and hyphens, such as mail-test-key." ;; esac
}
file_of() { # the file for a name, kept or one-time
  if [ -f "$dir/$1.once.txt" ]; then echo "$dir/$1.once.txt"; else echo "$dir/$1.txt"; fi
}
value_of() { # without spaces and line ends around it
  perl -0777 -pe 's/\A\s+|\s+\z//g' "$1"
}
state_of() { if [ -n "$(value_of "$1")" ]; then echo ready; else echo empty; fi; }
forget() { # NAME: delete its file and its line in about.txt
  local gone="${1:?}"
  check_name "$gone"
  rm -f -- "${dir:?}/${gone:?}.txt" "${dir:?}/${gone:?}.once.txt"
  if [ -f "$dir/about.txt" ]; then
    awk -F'\t' -v n="$gone" '$1 != n' "$dir/about.txt" > "$dir/.about.new" && mv "$dir/.about.new" "$dir/about.txt"
  fi
}

command="${1:-}"; [ $# -gt 0 ] && shift
case "$command" in
  new)
    name="${1:-}"; why="${2:-}"; check_name "$name"
    [ "$name" != about ] || stop "Please use another name."
    [ -n "$why" ] || stop "Say what it is for: ./secret.sh new $name \"what it is for\""
    git -C "$root" check-ignore -q "secrets/$name.txt" || stop "Stopped: git does not ignore the secrets folder. Add this line to .gitignore first: /secrets/"
    mkdir -p "$dir"; chmod 700 "$dir"
    file="$(file_of "$name")"
    if [ -f "$file" ] && [ "$(state_of "$file")" = ready ]; then echo "$name is already there. Use it, or remove it first."; exit 0; fi
    forget "$name"
    file="$dir/$name.txt"; [ "${3:-}" = --once ] && file="$dir/$name.once.txt"
    : > "$file"
    printf '%s\t%s\n' "$name" "$(printf '%s' "$why" | tr '\t\n' '  ')" >> "$dir/about.txt"
    echo "Made an empty file for: $why"
    echo "Owner, put the value in it in one of these two ways, in a normal Terminal window:"
    echo "  open -e \"$file\"      then save and close"
    echo "  cd \"$root\" && ./secret.sh fill $name      then type or paste it, it stays hidden"
    ;;
  fill)
    name="${1:-}"; check_name "$name"; file="$(file_of "$name")"
    [ -f "$file" ] || stop "There is no file for $name. See: ./secret.sh list"
    [ -t 0 ] && printf 'Value for %s (hidden), then Enter: ' "$name"
    IFS= read -rs value || true
    echo
    [ -n "$value" ] || stop "Nothing was typed. Nothing changed."
    printf '%s\n' "$value" > "$file"; echo "Saved."
    ;;
  list)
    [ -s "$dir/about.txt" ] || { echo "No secrets yet."; exit 0; }
    while IFS="$(printf '\t')" read -r name why; do
      file="$(file_of "$name")"; [ -f "$file" ] || continue
      kind=kept; case "$file" in *.once.txt) kind="one use" ;; esac
      echo "$name: $(state_of "$file"), $kind, $why"
    done < "$dir/about.txt"
    ;;
  run)
    names=()
    while [ $# -gt 0 ] && [ "$1" != -- ]; do check_name "$1"; names+=("$1"); shift; done
    [ ${#names[@]} -gt 0 ] && [ "${1:-}" = -- ] && [ $# -gt 1 ] || stop "Use: ./secret.sh run NAME -- command"
    shift
    hide=""
    for name in "${names[@]}"; do
      file="$(file_of "$name")"
      [ -f "$file" ] || stop "There is no file for $name. See: ./secret.sh list"
      value="$(value_of "$file")"
      [ -n "$value" ] || stop "$name is still empty. The owner has not filled it in yet."
      export "$(printf '%s' "$name" | tr 'a-z-' 'A-Z_')=$value"
      hide="$hide$value
"
    done
    set +e
    "$@" 2>&1 | SECRET_HIDE="$hide" perl -pe '
      BEGIN { $| = 1; @h = sort { length $b <=> length $a } grep { length } map { s/^\s+|\s+$//gr } split /\n/, $ENV{SECRET_HIDE}; }
      for my $h (@h) { s/\Q$h\E/[hidden]/g }'
    code=${PIPESTATUS[0]}
    set -e
    for name in "${names[@]}"; do
      if [ -f "$dir/$name.once.txt" ]; then forget "$name"; echo "(one-time $name deleted)"; fi
    done
    exit "$code"
    ;;
  remove)
    name="${1:-}"; check_name "$name"
    [ -f "$(file_of "$name")" ] || stop "There is no file for $name. See: ./secret.sh list"
    forget "$name"; echo "Removed $name."
    ;;
  *) sed -n '2,15p' "$0" | sed 's/^# \{0,1\}//'; [ -z "$command" ] || exit 1 ;;
esac
