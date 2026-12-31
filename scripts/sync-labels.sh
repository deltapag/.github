#!/usr/bin/env bash
# 🏷️ Cria ou atualiza as labels da organização num repositório.
# Fonte: deltapag/.github, arquivo labels.yml. Requer gh autenticado e python3.
# Uso: scripts/sync-labels.sh [OWNER/REPO]
#   Lê LABELS_FILE, ou .github/labels.yml, ou labels.yml, nessa ordem, a partir da pasta atual.
set -euo pipefail
FILE=${LABELS_FILE:-}
[ -z "$FILE" ] && for f in .github/labels.yml labels.yml; do [ -f "$f" ] && FILE=$f && break; done
[ -n "$FILE" ] || { echo "labels.yml não encontrado" >&2; exit 1; }
REPO_FLAG=()
[ -n "${1:-}" ] && REPO_FLAG=(--repo "$1")
python3 - "$FILE" <<'PY' | while IFS=$'\t' read -r name color desc; do
import re, sys
text = open(sys.argv[1], encoding="utf-8").read()
for m in re.finditer(r'name:\s*"([^"]+)"[,\s]+color:\s*"([0-9a-fA-F]{6})"[,\s]+description:\s*"([^"]*)"', text):
    print("\t".join(m.groups()))
PY
  echo "🏷️  $name"
  gh label create "$name" --color "$color" --description "$desc" --force ${REPO_FLAG[@]+"${REPO_FLAG[@]}"} >/dev/null
done
echo "✅ Labels sincronizadas a partir de $FILE"
