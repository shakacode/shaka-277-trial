#!/bin/sh
set -eu
root=$(cd "$(dirname "$0")/.." && pwd)
fail=0
check() {
  expected=$1; shift
  actual=$("$root/bin/greet" "$@")
  if [ "$actual" = "$expected" ]; then echo "ok - greet $*"; else echo "not ok - greet $*: got '$actual'"; fail=1; fi
}
check 'Hello, world!'
check 'Hello, Ada!' Ada
check 'HELLO, ADA!' --shout Ada
check 'HELLO, WORLD!' --shout
check "$(printf 'Hello, Ada!\nHello, Ada!\nHello, Ada!')" --repeat 3 Ada
check 'Hello, Ada!' --repeat 1 Ada
check "$(printf 'Hello, world!\nHello, world!')" --repeat 2
check "$(printf 'HELLO, ADA!\nHELLO, ADA!')" --shout --repeat 2 Ada
check "$(printf 'HELLO, ADA!\nHELLO, ADA!')" --repeat 2 --shout Ada

errors=$(mktemp)
trap 'rm -f "$errors"' EXIT
check_error() {
  status=0
  actual=$("$root/bin/greet" "$@" 2>"$errors") || status=$?
  if [ "$status" -eq 2 ] && [ -z "$actual" ] && [ -s "$errors" ]; then echo "ok - greet $* fails"; else echo "not ok - greet $*: status $status, stdout '$actual'"; fail=1; fi
}
check_error --repeat
check_error --repeat ''
check_error --repeat 0 Ada
check_error --repeat -1 Ada
check_error --repeat 1.5 Ada
check_error --repeat abc Ada
check_error --repeat 10000000000 Ada
check_error --shout --repeat 0 Ada

# A closed stdout makes every write fail, so greet must not report success.
if "$root/bin/greet" --repeat 2 Ada >&- 2>"$errors"; then echo "not ok - greet ignores a write failure"; fail=1; else echo "ok - greet reports a write failure"; fi
exit $fail
