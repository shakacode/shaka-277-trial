#!/bin/sh
# Prints a greeting for the given name; --title TITLE puts TITLE before the name,
# and --shout prints it in upper case. Options come before the name, in any order.
greet() {
  title=
  shout=
  while :; do
    case "${1:-}" in
      --title)
        title=${2:-}
        shift 2
        ;;
      --shout)
        shout=1
        shift
        ;;
      *) break ;;
    esac
  done

  if [ -n "$title" ]; then
    who="$title ${1:-world}"
  else
    who="${1:-world}"
  fi

  if [ -n "$shout" ]; then
    printf 'Hello, %s!\n' "$who" | tr '[:lower:]' '[:upper:]'
  else
    printf 'Hello, %s!\n' "$who"
  fi
}
