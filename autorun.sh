#!/usr/bin/env bash

export TERM=xterm

if [ "$#" -eq 0 ]; then
  echo "Usage: $0 <command> [args... including file.pl]" >&2
  exit 1
fi

target=""
for arg in "$@"; do
  case "$arg" in
    *.pl)
      target="$arg"
      break
      ;;
  esac
done

if [ -z "$target" ] || [ ! -e "$target" ]; then
  echo "Could not find an existing .pl file in arguments: $*" >&2
  exit 1
fi

last=""
while true; do
  cur=$(stat -c %Y "$target" 2>/dev/null || stat -f %m "$target")
  if [ "$cur" != "$last" ]; then
    last="$cur"
    clear
    "$@"
  fi
  sleep 1
done
