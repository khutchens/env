#! /usr/bin/env bash
set -eu

case "$(/opt/homebrew/bin/aerospace list-modes --current)" in
  main)    c=0xffff0000 ;;
  leader)  c=0xff00ffff ;;
  *)       c=0xffff00ff ;;
esac
/opt/homebrew/bin/borders active_color="$c"
