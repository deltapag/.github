#!/usr/bin/env bash
# 🏷️ Cria ou atualiza as custom properties da organização (qualquer plano com custom properties).
# Uso: governance/common/properties.sh ORG
#   Fonte: governance/properties.json. Propriedade que existe na org e não está no arquivo não é apagada.
set -euo pipefail
ORG=${1:?uso: properties.sh ORG}
DIR=$(cd "$(dirname "$0")" && pwd)
gh api -X PATCH "orgs/$ORG/properties/schema" --input "$DIR/../properties.json" --silent
node -e 'for (const p of require(process.argv[1]).properties) console.log("  ✅ " + p.property_name)' "$DIR/../properties.json"
