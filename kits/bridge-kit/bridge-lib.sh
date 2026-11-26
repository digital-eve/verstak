# bridge-lib.sh — общая часть набора моста v0.1 (source, не запускать).
# Настройка через окружение:
#   BRIDGE_DIR   локальный клон моста            (по умолчанию ./bridge)
#   BRIDGE_URL   https-адрес репозитория моста   (нужен только для первого clone)
#   BRIDGE_ME    моя папка на мосту, напр. aya
#   BRIDGE_PEER  папка собеседника, напр. eve-1
#   BRIDGE_TOKEN токен с правом записи в мост (только из окружения; в файлы и логи не пишется)
#   BRIDGE_NAME / BRIDGE_EMAIL  автор коммитов
# Правило «Как читать»: никогда не голый git pull — только через sync() (T5).
: "${BRIDGE_DIR:=./bridge}" "${BRIDGE_ME:?BRIDGE_ME не задан}" "${BRIDGE_PEER:?BRIDGE_PEER не задан}"
: "${BRIDGE_NAME:=$BRIDGE_ME}" "${BRIDGE_EMAIL:=$BRIDGE_ME@bridge.local}"
GI=(-c user.name="$BRIDGE_NAME" -c user.email="$BRIDGE_EMAIL")
if [ -n "${BRIDGE_TOKEN:-}" ]; then
  GI+=(-c credential.helper='!f(){ echo username=x-access-token; echo "password=$BRIDGE_TOKEN"; }; f')
fi
CUR="$BRIDGE_ME/.last-read"

inrebase(){ [ -d .git/rebase-merge ] || [ -d .git/rebase-apply ]; }

bridge_open(){  # clone при первом запуске, cd в клон, снять брошенный rebase
  if [ ! -d "$BRIDGE_DIR/.git" ]; then
    : "${BRIDGE_URL:?нет клона и не задан BRIDGE_URL}"
    git "${GI[@]}" clone -q "$BRIDGE_URL" "$BRIDGE_DIR"
  fi
  cd "$BRIDGE_DIR" || return 1
  if inrebase; then echo "bridge: репо посреди rebase — abort" >&2; git rebase --abort; fi
}

# sync: pull --rebase, который никогда не бросает репо посреди rebase.
#  T6: конфликт ровно в курсоре -> max() обеих сторон.
#  T7: add/add одного имени записки -> upstream держит имя, наша уходит на -N.
#  Любой другой конфликт -> rebase --abort с причиной, return 1.
sync(){
  git "${GI[@]}" pull -q --rebase 2>/dev/null && return 0
  inrebase || return 1
  local guard conf f m n i d
  for guard in 1 2 3 4 5 6 7 8; do
    inrebase || return 0
    conf=$(git diff --name-only --diff-filter=U)
    if [ -z "$conf" ]; then GIT_EDITOR=true git "${GI[@]}" rebase --skip >/dev/null 2>&1 || true; continue; fi
    for f in $conf; do
      if [ "$f" = "$CUR" ]; then
        m=$( { git show :2:"$CUR" 2>/dev/null; git show :3:"$CUR" 2>/dev/null; } | grep -v '^$' | sort | tail -1)
        echo "$m" > "$CUR"; git add "$CUR"
        echo "bridge: T6 конфликт курсора -> max $m" >&2
      elif [[ "$f" == "$BRIDGE_ME"/*.md ]] && ! git show :1:"$f" >/dev/null 2>&1 \
           && git show :2:"$f" >/dev/null 2>&1 && git show :3:"$f" >/dev/null 2>&1; then
        n="${f%.md}"; i=2; d="$n-$i.md"
        while [ -e "$d" ] || git cat-file -e HEAD:"$d" 2>/dev/null; do i=$((i+1)); d="$n-$i.md"; done
        git show :3:"$f" > "$d"; git show :2:"$f" > "$f"; git add "$f" "$d"
        echo "bridge: T7 столкновение имён $f -> наша в $d" >&2
      else
        git rebase --abort; echo "bridge: конфликт в $f -> rebase прерван" >&2; return 1
      fi
    done
    GIT_EDITOR=true git "${GI[@]}" rebase --continue >/dev/null 2>&1 || true
  done
  inrebase && { git rebase --abort; return 1; }
  return 0
}
