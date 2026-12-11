#!/usr/bin/env bash
#
# Создаёт на GitHub всё для работы по задачам:
#   1. метки (labels)        — тип и размер задачи
#   2. milestones            — фазы из docs/03-roadmap.md
#   3. доску GitHub Projects — колонки Todo / In Progress / Done
#   4. issues                — из docs/backlog.md, каждый сразу на доске
#
# Запуск:
#   DRY_RUN=1 scripts/github/bootstrap-board.sh   # только показать, что будет создано
#   scripts/github/bootstrap-board.sh             # создать по-настоящему
#
# Повторный запуск безопасен: то, что уже есть, второй раз не создаётся.
# Нужно: gh (brew install gh), вход (gh auth login) и право на доски (gh auth refresh -s project).

set -euo pipefail

ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
BACKLOG="$ROOT/docs/backlog.md"
PROJECT_TITLE="Allegro"
DRY_RUN="${DRY_RUN:-0}"

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

# ── Разбор backlog.md: каждый блок после "<!-- issue -->" → отдельный файл ──
awk -v dir="$TMP" '
  /^<!-- issue -->$/ { n++; next }
  n > 0 { print > (dir "/" sprintf("%03d", n) ".md") }
' "$BACKLOG"

# Значение поля из шапки блока (до строки ---): field <файл> <title|milestone|labels>
field() {
  awk -v key="$2" -F': ' '$0 == "---" { exit } $1 == key { sub(/^[^:]*: /, ""); print; exit }' "$1"
}
# Всё после первой строки --- — это текст issue
body() {
  awk 'found { print } $0 == "---" && !found { found = 1 }' "$1"
}

ISSUES=("$TMP"/[0-9]*.md)
echo "В backlog найдено задач: ${#ISSUES[@]}"

if [[ "$DRY_RUN" == "1" ]]; then
  for f in "${ISSUES[@]}"; do
    printf '  %-48s  %-30s  %s\n' "$(field "$f" title)" "$(field "$f" milestone)" "$(field "$f" labels)"
  done
  echo "DRY_RUN=1: на GitHub ничего не создано."
  exit 0
fi

# ── Проверки ──
command -v gh >/dev/null || { echo "Нет gh. Установи: brew install gh"; exit 1; }
gh auth status >/dev/null 2>&1 || { echo "Не выполнен вход. Запусти: gh auth login"; exit 1; }
gh auth status 2>&1 | grep -q "'project'" || {
  echo "У токена нет права на доски. Запусти: gh auth refresh -s project"; exit 1; }

REPO="$(gh repo view --json nameWithOwner --jq .nameWithOwner)"
OWNER="${REPO%%/*}"
echo "Репозиторий: $REPO"

# ── 1. Метки ──
echo "Метки…"
while IFS='|' read -r name color desc; do
  gh label create "$name" --repo "$REPO" --color "$color" --description "$desc" --force >/dev/null
  echo "  ✓ $name"
done <<'EOF'
type:learning|7F77DD|Теория и заметка в docs/learning
type:code|1D9E75|Код приложения
type:infra|D85A30|Docker, Nginx, сервер, база
type:ci|378ADD|Пайплайны GitHub Actions
type:docs|888780|Документация
type:decision|BA7517|Нужно принять решение и записать ADR
epic|534AB7|Крупная задача фазы: в начале фазы разбить на issues
size:S|C0DD97|До 2 часов
size:M|97C459|Полдня
size:L|639922|День и больше
EOF

# ── 2. Milestones (фазы) ──
echo "Milestones…"
EXISTING_MS="$(gh api "repos/$REPO/milestones?state=all&per_page=100" --jq '.[].title')"
for f in "${ISSUES[@]}"; do field "$f" milestone; done | awk '!seen[$0]++' |
  while IFS= read -r ms; do
    if printf '%s\n' "$EXISTING_MS" | grep -Fxq "$ms"; then
      echo "  = $ms (уже есть)"
    else
      gh api "repos/$REPO/milestones" -f title="$ms" >/dev/null
      echo "  ✓ $ms"
    fi
  done

# ── 3. Доска GitHub Projects ──
echo "Доска…"
PROJECT_NUMBER="$(gh project list --owner "$OWNER" --format json \
  --jq ".projects[] | select(.title == \"$PROJECT_TITLE\") | .number" | head -n1)"
if [[ -z "$PROJECT_NUMBER" ]]; then
  PROJECT_NUMBER="$(gh project create --owner "$OWNER" --title "$PROJECT_TITLE" --format json --jq .number)"
  echo "  ✓ создана доска #$PROJECT_NUMBER"
else
  echo "  = доска #$PROJECT_NUMBER уже есть"
fi
gh project link "$PROJECT_NUMBER" --owner "$OWNER" --repo "$REPO" >/dev/null 2>&1 || true

# ── 4. Issues ──
echo "Задачи…"
gh issue list --repo "$REPO" --state all --limit 1000 --json title,url \
  --jq '.[] | [.title, .url] | @tsv' > "$TMP/existing.tsv"

for f in "${ISSUES[@]}"; do
  title="$(field "$f" title)"
  url="$(awk -F'\t' -v t="$title" '$1 == t { print $2; exit }' "$TMP/existing.tsv")"

  if [[ -n "$url" ]]; then
    echo "  = $title (уже есть)"
  else
    body "$f" > "$TMP/body.md"
    url="$(gh issue create --repo "$REPO" \
      --title "$title" \
      --body-file "$TMP/body.md" \
      --label "$(field "$f" labels)" \
      --milestone "$(field "$f" milestone)")"
    echo "  ✓ $title"
    sleep 1 # не упираться в лимиты GitHub на создание контента
  fi

  gh project item-add "$PROJECT_NUMBER" --owner "$OWNER" --url "$url" >/dev/null \
    || echo "    ! не удалось добавить на доску: $url"
done

echo
echo "Готово. Доска: $(gh project view "$PROJECT_NUMBER" --owner "$OWNER" --format json --jq .url)"
