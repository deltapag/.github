#!/usr/bin/env bash
# ⚙️ Configurações de repositório que funcionam em QUALQUER plano (Free e Enterprise).
# Uso: governance/common/repo.sh OWNER/REPO
# Env opcionais: IN_PRODUCTION=true|false · PROD_REVIEWER_TEAM=<slug-do-time> · COVERAGE_MIN · COVERAGE_MIN_PROD
set -euo pipefail
REPO=${1:?uso: repo.sh OWNER/REPO}
OWNER=${REPO%%/*}
ok()   { echo "  ✅ $*"; }
warn() { echo "  ⚠️  $*"; }

echo "⚙️  Merge e branches — $REPO"
# squash em trabalho e hotfix (título do PR = commit gitmoji) · merge commit na promoção sandbox → prod
# e no back-merge prod → sandbox (o título do PR vira a mensagem do merge commit)
# a descrição do PR NÃO vai para o commit (a seção 🤖 do template fica só no PR)
gh api -X PATCH "repos/$REPO" --silent \
  -F allow_squash_merge=true -F allow_merge_commit=true -F allow_rebase_merge=false \
  -f squash_merge_commit_title=PR_TITLE -f squash_merge_commit_message=COMMIT_MESSAGES \
  -f merge_commit_title=PR_TITLE -f merge_commit_message=BLANK \
  -F delete_branch_on_merge=true -F allow_auto_merge=true -F allow_update_branch=true \
  -F web_commit_signoff_required=false && ok "squash + merge commit, título do PR como mensagem, apaga branch após merge"

echo "🔢 Variáveis do CI"
gh variable set IN_PRODUCTION       -R "$REPO" -b "${IN_PRODUCTION:-false}"     && ok "IN_PRODUCTION=${IN_PRODUCTION:-false}"
gh variable set COVERAGE_MIN      -R "$REPO" -b "${COVERAGE_MIN:-75}"       && ok "COVERAGE_MIN=${COVERAGE_MIN:-75}"
gh variable set COVERAGE_MIN_PROD -R "$REPO" -b "${COVERAGE_MIN_PROD:-85}"  && ok "COVERAGE_MIN_PROD=${COVERAGE_MIN_PROD:-85}"

echo "🌳 Trunks"
DEFAULT=$(gh api "repos/$REPO" -q .default_branch)
if [ "$DEFAULT" = prod ]; then ok "branch padrão: prod"
elif gh api "repos/$REPO/branches/prod" --silent 2>/dev/null; then
  gh api -X PATCH "repos/$REPO" -f default_branch=prod --silent && ok "branch padrão: $DEFAULT → prod"
else warn "branch padrão é $DEFAULT e não existe prod — renomeie: gh api -X POST repos/$REPO/branches/$DEFAULT/rename -f new_name=prod"; fi
gh api "repos/$REPO/branches/sandbox" --silent 2>/dev/null && ok "sandbox existe" \
  || warn "crie sandbox a partir de prod: gh api -X POST repos/$REPO/git/refs -f ref=refs/heads/sandbox -f sha=\$(gh api repos/$REPO/git/ref/heads/prod -q .object.sha)"

echo "🌍 Environments"
REVIEWERS='[]'
if [ -n "${PROD_REVIEWER_TEAM:-}" ]; then
  TEAM_ID=$(gh api "orgs/$OWNER/teams/$PROD_REVIEWER_TEAM" -q .id 2>/dev/null || true)
  [ -n "$TEAM_ID" ] && REVIEWERS="[{\"type\":\"Team\",\"id\":$TEAM_ID}]"
fi
env_put() { # nome, json
  if gh api -X PUT "repos/$REPO/environments/$1" --input - --silent <<<"$2" 2>/dev/null; then ok "$1"
  else gh api -X PUT "repos/$REPO/environments/$1" --silent --input - <<<'{"deployment_branch_policy":{"protected_branches":false,"custom_branch_policies":true}}' 2>/dev/null \
    && warn "$1 criado sem aprovação obrigatória (recurso indisponível neste plano/visibilidade)" || warn "$1 não pôde ser criado"; fi
}
env_put production "{\"reviewers\":$REVIEWERS,\"prevent_self_review\":true,\"deployment_branch_policy\":{\"protected_branches\":false,\"custom_branch_policies\":true}}"
# A política de tag do environment só aceita curinga: `v*` também casa com -sandbox.N; o deploy.yml
# recusa em production qualquer ref que não seja vX.Y.Z exato.
gh api -X POST "repos/$REPO/environments/production/deployment-branch-policies" -f name='v*' -f type=tag --silent 2>/dev/null && ok "production só aceita tags v* (vX.Y.Z checado no deploy.yml)" || true
env_put sandbox '{"deployment_branch_policy":{"protected_branches":false,"custom_branch_policies":true}}'
gh api -X POST "repos/$REPO/environments/sandbox/deployment-branch-policies" -f name='v*-sandbox.*' -f type=tag --silent 2>/dev/null && ok "sandbox só aceita tags v*-sandbox.*" || true
gh api "repos/$REPO/environments/test" --silent 2>/dev/null && warn "environment test é do modelo antigo — apague-o depois de migrar (gh api -X DELETE repos/$REPO/environments/test)" || true

echo "🔐 Segurança"
gh api -X PATCH "repos/$REPO" --silent --input - 2>/dev/null <<'JSON' && ok "secret scanning + push protection" || warn "secret scanning/push protection indisponível (repo privado sem Secret Protection)"
{"security_and_analysis":{"secret_scanning":{"status":"enabled"},"secret_scanning_push_protection":{"status":"enabled"}}}
JSON
gh api -X PUT "repos/$REPO/vulnerability-alerts" --silent 2>/dev/null && ok "Dependabot alerts" || warn "Dependabot alerts não habilitados"
gh api -X PUT "repos/$REPO/automated-security-fixes" --silent 2>/dev/null && ok "Dependabot security updates" || true

echo "🏷️  Labels"
"$(dirname "$0")/../../scripts/sync-labels.sh" "$REPO" | tail -1
