#!/usr/bin/env bash
# Cria ou atualiza os rulesets básicos da organização (plano GitHub Team).
#   bash scripts/rulesets.sh            cria desligado: nada é bloqueado
#   bash scripts/rulesets.sh --ativar   liga a proteção
# Uma pessoa admin da organização executa. Pode rodar de novo: atualiza pelo nome, sem duplicar.
# Não exige checks nem aprovação. Isso entra depois, quando os nomes dos checks forem iguais.
set -euo pipefail
ORG=deltapag
case "${1:-}" in
  "") MODE=disabled ;;
  --ativar) MODE=active ;;
  *) echo "uso: $0 [--ativar]" >&2; exit 2 ;;
esac

upsert() { # nome, json
  local id
  id=$(gh api "orgs/$ORG/rulesets" --paginate --jq ".[] | select(.name==\"$1\") | .id")
  if [ -n "$id" ]; then
    gh api -X PUT "orgs/$ORG/rulesets/$id" --input - --silent <<<"$2"
  else
    gh api -X POST "orgs/$ORG/rulesets" --input - --silent <<<"$2"
  fi
  echo "ok  $1 ($MODE)"
}

branch() { # nome, métodos de merge
  cat <<JSON
{
  "name": "$1", "target": "branch", "enforcement": "$MODE",
  "bypass_actors": [{"actor_id": 1, "actor_type": "OrganizationAdmin", "bypass_mode": "always"}],
  "conditions": {
    "ref_name": {"include": ["refs/heads/$1"], "exclude": []},
    "repository_name": {"include": ["~ALL"], "exclude": []}
  },
  "rules": [
    {"type": "deletion"},
    {"type": "non_fast_forward"},
    {"type": "pull_request", "parameters": {
      "allowed_merge_methods": $2,
      "required_approving_review_count": 0,
      "dismiss_stale_reviews_on_push": false,
      "require_code_owner_review": false,
      "require_last_push_approval": false,
      "required_review_thread_resolution": false
    }}
  ]
}
JSON
}

upsert sandbox "$(branch sandbox '["squash", "merge"]')"
upsert prod "$(branch prod '["merge", "squash"]')"
upsert release-tags "$(cat <<JSON
{
  "name": "release-tags", "target": "tag", "enforcement": "$MODE",
  "bypass_actors": [{"actor_id": 15368, "actor_type": "Integration", "bypass_mode": "always"}],
  "conditions": {
    "ref_name": {"include": ["refs/tags/v*"], "exclude": []},
    "repository_name": {"include": ["~ALL"], "exclude": []}
  },
  "rules": [{"type": "creation"}, {"type": "update"}, {"type": "deletion"}]
}
JSON
)"
echo
gh api "orgs/$ORG/rulesets" --jq '.[] | "\(.name)\t\(.enforcement)"'
