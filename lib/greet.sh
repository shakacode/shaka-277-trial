#!/bin/sh
# Prints a greeting for the given name; --shout prints it in upper case,
# --reverse prints the greeting text backwards. The flags combine in either order.
greet() {
  if [ "${1:-}" = "--shout" ]; then
    shift
    greet "$@" | tr '[:lower:]' '[:upper:]'
    return
  fi
  if [ "${1:-}" = "--reverse" ]; then
    shift
    greet "$@" | rev
    return
  fi
  printf 'Hello, %s!\n' "${1:-world}"
}
