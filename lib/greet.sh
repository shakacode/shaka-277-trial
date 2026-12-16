#!/bin/sh
# Prints a greeting for the given name; --bye says goodbye instead of hello, and
# --shout prints it in upper case. Options come before the name, in any order.
greet() {
  word=Hello
  shout=
  while :; do
    case "${1:-}" in
      --bye) word=Goodbye ;;
      --shout) shout=1 ;;
      *) break ;;
    esac
    shift
  done
  if [ -n "$shout" ]; then
    printf '%s, %s!\n' "$word" "${1:-world}" | tr '[:lower:]' '[:upper:]'
  else
    printf '%s, %s!\n' "$word" "${1:-world}"
  fi
}
