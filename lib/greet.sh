#!/bin/sh
# Prints a greeting for the given name. Leading flags, in either order:
# --plain drops the comma and the exclamation mark; --shout prints in upper case.
greet() {
  plain='' shout=''
  while :; do
    case "${1:-}" in
      --plain) plain=1 ;;
      --shout) shout=1 ;;
      *) break ;;
    esac
    shift
  done
  if [ -n "$plain" ]; then
    line="Hello ${1:-world}"
  else
    line="Hello, ${1:-world}!"
  fi
  if [ -n "$shout" ]; then
    printf '%s\n' "$line" | tr '[:lower:]' '[:upper:]'
  else
    printf '%s\n' "$line"
  fi
}
