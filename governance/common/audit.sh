#!/usr/bin/env bash
# 🔍 Relatório só de leitura: repositórios sem custom property, sem CODEOWNERS ou fora do padrão de nome.
# Uso: governance/common/audit.sh ORG [property ...]
#   Sem property, confere company, product, repo_type e team. Não altera nada na organização.
#   Sai com 1 se encontrou pendência, para servir de checagem antes de tornar uma property obrigatória.
set -euo pipefail
ORG=${1:?"uso: audit.sh ORG [property ...]"}; shift
[ "$#" -gt 0 ] || set -- company product repo_type team
NAME_RE='^[a-z0-9]+(-[a-z0-9]+)*$'
pending=0
# captura antes do loop: se o gh api falhar, o set -e aborta em vez de relatar "nenhuma pendência"
REPOS=$(gh api --paginate "orgs/$ORG/repos?per_page=100" -q '.[] | [.name, .archived] | @tsv')
while IFS=$'\t' read -r repo archived; do
  [ "$archived" = "true" ] && continue
  problems=()
  values=$(gh api "repos/$ORG/$repo/properties/values" -q '.[] | select(.value != null and .value != "" and .value != "a-definir") | .property_name' 2>/dev/null || true)
  for p in "$@"; do grep -qx "$p" <<<"$values" || problems+=("sem $p"); done
  if [ "$repo" != ".github" ]; then
    { [[ "$repo" =~ $NAME_RE ]] && [ "${#repo}" -le 40 ]; } || problems+=("nome fora do padrão")
  fi
  found=no
  for f in .github/CODEOWNERS CODEOWNERS docs/CODEOWNERS; do
    gh api "repos/$ORG/$repo/contents/$f" --silent 2>/dev/null && { found=yes; break; }
  done
  [ "$found" = yes ] || problems+=("sem CODEOWNERS")
  if [ "${#problems[@]}" -gt 0 ]; then
    pending=1
    printf '  ⚠️  %s: %s\n' "$repo" "$(IFS=,; echo "${problems[*]}" | sed 's/,/, /g')"
  fi
done <<<"$REPOS"
[ "$pending" -eq 0 ] && echo "  ✅ nenhuma pendência"
exit "$pending"
