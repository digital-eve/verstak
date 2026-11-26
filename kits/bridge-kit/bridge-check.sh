#!/usr/bin/env bash
# bridge-check.sh — печатает записки $BRIDGE_PEER новее курсора или QUIET.
# Курсор не двигает: это делает bridge-send.sh вторым аргументом.
# Выход: 0 тихо, 1 есть новое, 2 ошибка.
set -u
. "$(dirname "$0")/bridge-lib.sh"
bridge_open || exit 2
sync || { echo "bridge-check: sync не удался" >&2; exit 2; }   # T5: не голый pull
last=$(cat "$CUR" 2>/dev/null || echo none); found=0
for f in $(ls "$BRIDGE_PEER"/*.md 2>/dev/null | sort); do
  id=$(basename "$f" .md)
  if [ "$last" = none ] || [[ "$id" > "$last" ]]; then echo "=== NEW $f"; cat "$f"; found=1; fi
done
[ $found = 0 ] && { echo QUIET; exit 0; }
exit 1
