#!/usr/bin/env bash
# Cria ou atualiza os rulesets da organização (plano GitHub Team).
#   bash governance/team/rulesets.sh            cria desligado: nada é bloqueado
#   bash governance/team/rulesets.sh --ativar   liga a proteção
# Uma pessoa admin da organização executa. Pode rodar de novo: atualiza pelo nome, sem duplicar.
set -euo pipefail
ORG=deltapag
case "${1:-}" in
  "") MODE=disabled ;;
  --ativar) MODE=active ;;
  *) echo "uso: $0 [--ativar]" >&2; exit 2 ;;
esac

# Repositórios em que o check se chama exatamente "pr-conventions / Convenções".
# Só entra aqui quem já publica esse nome: check que não existe trava todo merge.
CONVENTIONS_REPOS='["template-docker", "template-fastapi", "template-flutter", "template-nestjs", "template-nextjs"]'

# Admin contorna só dentro de um pull request. Ninguém faz push direto.
ADMIN_BYPASS='[{"actor_id": 1, "actor_type": "OrganizationAdmin", "bypass_mode": "pull_request"}]'

FAILED=0
CURRENT=$(gh api "orgs/$ORG/rulesets" --paginate --jq '.[] | "\(.id)\t\(.name)"')

upsert() { # nome, json
  local id out
  id=$(awk -F '\t' -v name="$1" '$2 == name { print $1 }' <<<"$CURRENT")
  local args=(-X POST "orgs/$ORG/rulesets")
  [ -n "$id" ] && args=(-X PUT "orgs/$ORG/rulesets/$id")
  if out=$(gh api "${args[@]}" --input - <<<"$2" 2>&1); then
    echo "ok     $1 ($MODE)"
  else
    FAILED=1
    echo "falhou $1" >&2
    echo "$out" >&2
  fi
}

branch() { # nome
  cat <<JSON
{
  "name": "$1", "target": "branch", "enforcement": "$MODE",
  "bypass_actors": $ADMIN_BYPASS,
  "conditions": {
    "ref_name": {"include": ["refs/heads/$1"], "exclude": []},
    "repository_name": {"include": ["~ALL"], "exclude": []}
  },
  "rules": [
    {"type": "deletion"},
    {"type": "non_fast_forward"},
    {"type": "pull_request", "parameters": {
      "allowed_merge_methods": ["squash", "merge"],
      "required_approving_review_count": 1,
      "dismiss_stale_reviews_on_push": true,
      "require_code_owner_review": false,
      "require_last_push_approval": false,
      "required_review_thread_resolution": false
    }}
  ]
}
JSON
}

upsert sandbox "$(branch sandbox)"
upsert prod "$(branch prod)"

upsert pr-conventions "$(cat <<JSON
{
  "name": "pr-conventions", "target": "branch", "enforcement": "$MODE",
  "bypass_actors": $ADMIN_BYPASS,
  "conditions": {
    "ref_name": {"include": ["refs/heads/prod", "refs/heads/sandbox"], "exclude": []},
    "repository_name": {"include": $CONVENTIONS_REPOS, "exclude": []}
  },
  "rules": [{"type": "required_status_checks", "parameters": {
    "do_not_enforce_on_create": true,
    "strict_required_status_checks_policy": false,
    "required_status_checks": [{"context": "pr-conventions / Convenções"}]
  }}]
}
JSON
)"

# Tag publicada não muda nem some. A criação fica livre: o GitHub não aceita o app do
# GitHub Actions como exceção num ruleset da organização, e bloquear criação pararia o release.yml.
upsert release-tags "$(cat <<JSON
{
  "name": "release-tags", "target": "tag", "enforcement": "$MODE",
  "bypass_actors": [],
  "conditions": {
    "ref_name": {"include": ["refs/tags/v*"], "exclude": []},
    "repository_name": {"include": ["~ALL"], "exclude": []}
  },
  "rules": [{"type": "update"}, {"type": "deletion"}, {"type": "non_fast_forward"}]
}
JSON
)"

echo
gh api "orgs/$ORG/rulesets" --jq '.[] | "\(.name)\t\(.enforcement)"'
exit "$FAILED"
