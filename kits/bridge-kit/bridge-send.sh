#!/usr/bin/env bash
# bridge-send.sh <файл-записки> [id-прочитанной-записки]
# Кладёт записку в $BRIDGE_ME/ (append-only), по желанию двигает курсор, пушит.
set -u
. "$(dirname "$0")/bridge-lib.sh"
note="${1:-}"; seen="${2:-}"
[ -n "$note" ] && note="$(cd "$(dirname "$note")" && pwd)/$(basename "$note")"
bridge_open || exit 2
sync || true
if [ -n "$note" ]; then  # T3 append-only: никогда не перезаписываем
  n=$(basename "$note" .md); d="$BRIDGE_ME/$n.md"; i=2
  while [ -e "$d" ]; do d="$BRIDGE_ME/$n-$i.md"; i=$((i+1)); done
  mkdir -p "$BRIDGE_ME"; cp "$note" "$d"; echo "bridge-send: -> $d"
fi
if [ -n "$seen" ]; then  # T4: курсор только вперёд; T8: папка может ещё не существовать (новичок только читает)
  mkdir -p "$BRIDGE_ME"
  cur=$(cat "$CUR" 2>/dev/null || echo none)
  if [ "$cur" = none ] || [[ "$seen" > "$cur" ]]; then echo "$seen" > "$CUR"
  else echo "bridge-send: курсор остаётся $cur (монотонный, T4)"; fi
fi
git add "$BRIDGE_ME" && git "${GI[@]}" commit -qm "$BRIDGE_ME: note" || true
# T4-net: параллельный push может быть отвергнут -> sync + push, 4 попытки
for try in 1 2 3 4; do
  if sync && git "${GI[@]}" push -q; then git log --oneline -1; exit 0; fi
  echo "bridge-send: push отвергнут, попытка $try" >&2; sleep $((try*2))
done
echo "bridge-send: FAILED — не ушло после 4 попыток (коммит лежит локально, уйдёт со следующей отправкой)" >&2
exit 1
