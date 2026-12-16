#!/bin/sh
# Prints a greeting for the given name. --shout prints it in upper case;
# --repeat N prints it N times, one per line.
greet() {
  shout=
  repeat=1
  while :; do
    case "${1:-}" in
      --shout)
        shout=1
        shift
        ;;
      --repeat)
        repeat=${2:-}
        # At most 9 digits, so the shell's integer comparisons cannot overflow.
        case "$repeat" in
          '' | *[!0-9]* | ??????????*) repeat=0 ;;
        esac
        if [ "$repeat" -eq 0 ]; then
          echo 'greet: --repeat needs a whole number from 1 to 999999999' >&2
          return 2
        fi
        shift 2
        ;;
      *) break ;;
    esac
  done

  line="Hello, ${1:-world}!"
  if [ -n "$shout" ]; then
    line=$(printf '%s' "$line" | tr '[:lower:]' '[:upper:]')
  fi

  count=0
  while [ "$count" -lt "$repeat" ]; do
    printf '%s\n' "$line" || return 1
    count=$((count + 1))
  done
}
