#!/bin/sh
# Prints a greeting for the given name; --shout prints it in upper case and
# --lower in lower case. When both are given, the last one wins.
greet() {
  mode=""
  while [ "${1:-}" = "--shout" ] || [ "${1:-}" = "--lower" ]; do
    mode=${1#--}
    shift
  done
  out=$(printf 'Hello, %s!' "${1:-world}")
  case "$mode" in
    shout) printf '%s\n' "$out" | tr '[:lower:]' '[:upper:]' ;;
    lower) printf '%s\n' "$out" | tr '[:upper:]' '[:lower:]' ;;
    *) printf '%s\n' "$out" ;;
  esac
}
