#!/usr/bin/env bash
# 🆓 Caminho por repositório (Free público, Team/Pro).  Uso: governance/free/apply.sh OWNER/REPO
#   • Repo PÚBLICO, ou privado em Team/Pro → rulesets de branch e tag bloqueiam de verdade.
#   • Repo PRIVADO no Free → rulesets não existem: os checks rodam e sinalizam, hooks locais previnem,
#                     e a auditoria pós-merge (🧭 conventions no push) avisa o que escapou.
# Env opcional: CHECKS="ci-ok,outro" troca os checks obrigatórios dos rulesets, para repositórios
#   cujo CI não gera ci-ok · standards · conventions · release-check · pr-template.
set -euo pipefail
REPO=${1:?uso: apply.sh OWNER/REPO}
DIR=$(cd "$(dirname "$0")" && pwd)
"$DIR/../common/repo.sh" "$REPO"

# Aviso (nunca bloqueia): contextos exigidos que nenhum PR recente do repositório publicou.
# Um contexto exigido que ninguém publica deixa todo PR pendente para sempre.
preflight_checks() {
  local required="" f seen sha pr ctx miss=0
  if [ -n "${CHECKS:-}" ]; then required=$(tr ',' '\n' <<<"$CHECKS" | sed 's/^ *//;s/ *$//' | sed '/^$/d')
  else
    for f in "$DIR"/rulesets/prod.json "$DIR"/rulesets/sandbox.json; do
      required+=$'\n'$(node -e 'for (const r of JSON.parse(require("fs").readFileSync(process.argv[1], "utf8")).rules) if (r.type === "required_status_checks") for (const c of r.parameters.required_status_checks) console.log(c.context)' "$f")
    done
    required=$(sort -u <<<"$required" | sed '/^$/d')
  fi
  echo "🔎 Checks exigidos pelos rulesets: $(tr '\n' ' ' <<<"$required")"
  seen=""
  for pr in $(gh pr list -R "$REPO" --state all --limit 5 --json number -q '.[].number' 2>/dev/null || true); do
    sha=$(gh api "repos/$REPO/pulls/$pr" -q .head.sha 2>/dev/null || true)
    [ -n "$sha" ] || continue
    seen+=$'\n'$(gh api --paginate "repos/$REPO/commits/$sha/check-runs?per_page=100" -q '.check_runs[].name' 2>/dev/null || true)
  done
  if [ -z "$(sed '/^$/d' <<<"$seen")" ]; then
    echo "  ℹ️  nenhum check-run encontrado em PRs recentes de $REPO; não dá para conferir os contextos."; return 0
  fi
  while IFS= read -r ctx; do
    [ -n "$ctx" ] || continue
    grep -Fxq -- "$ctx" <<<"$seen" || { miss=1
      echo "  ⚠️  o contexto exigido '$ctx' nunca apareceu nos PRs recentes de $REPO — todo PR ficaria esperando por ele." ; }
  done <<<"$required"
  [ "$miss" = 0 ] && echo "  ✅ todos os contextos exigidos já foram publicados" \
    || echo "     Sugestão: rode de novo com CHECKS=<contextos que o CI do repo publica>, por exemplo CHECKS=\"ci-ok\" (docs/governanca.md, seção sobre nomes de checks)."
  return 0
}
preflight_checks || true

echo "🛡️  Rulesets (repositório)"
VIS=$(gh api "repos/$REPO" -q .visibility)
TMP=$(mktemp -d); trap 'rm -rf "$TMP"' EXIT
render() { # arquivo → caminho do JSON a enviar (com CHECKS aplicado)
  [ -z "${CHECKS:-}" ] && { echo "$1"; return; }
  local out; out="$TMP/$(basename "$1")"
  node -e '
    const r = JSON.parse(require("fs").readFileSync(process.argv[1], "utf8")); const checks = process.argv[2].split(",").map(c => c.trim()).filter(Boolean)
    for (const rule of r.rules) if (rule.type === "required_status_checks")
      rule.parameters.required_status_checks = checks.map(context => ({ context, integration_id: 15368 }))
    process.stdout.write(JSON.stringify(r))' "$1" "$CHECKS" > "$out"
  echo "$out"
}
upsert() { # arquivo
  local name; name=$(node -p "require('$1').name")
  local id; id=$(gh api "repos/$REPO/rulesets" -q ".[] | select(.name==\"$name\") | .id" 2>/dev/null || true)
  if [ -n "$id" ]; then gh api -X PUT "repos/$REPO/rulesets/$id" --input "$1" --silent; else gh api -X POST "repos/$REPO/rulesets" --input "$1" --silent; fi
}
# Rulesets antigos — removidos para não conviverem com os atuais
for legacy in "🛡️ main (produção)" "🧪 test e sandbox" "🏷️ tags de versão (só o workflow)"; do
  id=$(gh api "repos/$REPO/rulesets" -q ".[] | select(.name==\"$legacy\") | .id" 2>/dev/null || true)
  [ -n "$id" ] && gh api -X DELETE "repos/$REPO/rulesets/$id" --silent && echo "  🗑️  $legacy (modelo antigo)"
done
TRUNK_FAILED=0 # só prod/sandbox decidem se o plano tem rulesets; outra falha não liga o modo Free privado
for f in "$DIR"/rulesets/*.json; do
  name=$(node -p "require('$f').name")
  if upsert "$(render "$f")" 2>"$TMP/ruleset.err"; then echo "  ✅ $name"
  else
    echo "  ❌ $name — $(head -c 160 "$TMP/ruleset.err")"
    case "$(basename "$f")" in prod.json|sandbox.json) TRUNK_FAILED=1 ;; esac
  fi
done

if [ "$TRUNK_FAILED" = 1 ] && [ "$VIS" = "private" ]; then cat <<'MSG'

  ⚠️  Repositório privado no plano Free: rulesets/branch protection não estão disponíveis.
    O que continua valendo:
      1. Checks ci-ok · conventions · release-check · pr-template rodam em todo PR (sinalizam, não bloqueiam)
      2. Hooks locais (lefthook) barram commit/branch fora do padrão antes do push
      3. 🧭 conventions audita todo push em prod/sandbox e fica vermelho se algo escapou
      4. Tags v* são criadas só pelo workflow — combine com o time não criar tags na mão nem movê-las
    ⚠️  Sem ruleset, nada impede o GitHub de apagar a branch `sandbox` depois do merge da promoção
       (delete_branch_on_merge). Por isso "apagar branch após merge" foi desligado neste repositório.
    Para bloquear de verdade: deixe o repo público, ou use GitHub Team/Pro (rulesets) ou Enterprise.
MSG
  gh api -X PATCH "repos/$REPO" -F delete_branch_on_merge=false --silent && echo "  ✅ delete_branch_on_merge=false (protege sandbox)"
fi
echo "🏁 Pronto. Defina IN_PRODUCTION=true quando o projeto entrar em produção."
