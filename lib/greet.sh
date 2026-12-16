#!/bin/sh
# Prints a greeting for the given name; --shout prints it all in upper case,
# --name-upper only the name.
greet() {
  if [ "${1:-}" = "--shout" ]; then
    shift
    greet "$@" | tr '[:lower:]' '[:upper:]'
    return
  fi
  if [ "${1:-}" = "--name-upper" ]; then
    shift
    if [ "${1:-}" = "--shout" ]; then
      greet "$@"
      return
    fi
    greet "$(printf '%s' "${1:-world}" | tr '[:lower:]' '[:upper:]')"
    return
  fi
  printf 'Hello, %s!\n' "${1:-world}"
}
