# Rulesets recomendados

Estes comandos são para uma pessoa executar, no terminal dela, depois que a organização `deltapag` estiver no plano GitHub Team. Eles mudam a configuração da organização ou de um repositório.

Este repositório não executa estes comandos. Um agente não deve executá-los. Não há workflow aqui que os chame.

O modelo não tem branch `main`. Os rulesets miram `prod` e `sandbox`. A palavra `main` aparece só no comando de adoção, como nome antigo a renomear.

Crie os rulesets com `"enforcement": "disabled"`. Nesse modo a regra existe e não bloqueia. O modo `evaluate` é do GitHub Enterprise, não do plano Team. Só depois de conferir o nome real dos checks, troque para `active`. Um check obrigatório que não existe bloqueia o merge de todo repositório alvo.

O nome do check de um workflow reutilizável costuma ser `<job do caller> / <job interno>`, não só o id do job. Abra a aba Checks de um pull request e copie o contexto exato de `pr-conventions` e de `ci` antes de ativar.

`~ALL` inclui os repositórios da organização. `.github` e `ci-workflows` ficam de fora porque não publicam esses checks de produto. Inclua outros repositórios em `exclude` se eles ainda não tiverem o workflow.

Required workflows, o recurso antigo de workflow obrigatório da organização, não fazem parte destes comandos. O que se recomenda aqui é o ruleset com required status checks.

## 1. Conferir o time que promove `prod`

Substitua `<time-com-merge-em-prod>` pelo slug real do time. Não use um id inventado.

```bash
gh api orgs/deltapag/teams/<time-com-merge-em-prod> --jq .id
```

Exporte o número retornado:

```bash
export PROD_MERGE_TEAM_ID="<id-numerico>"
```

## 2. Ruleset de `sandbox`

Exige pull request, squash ou merge commit, checks, e bloqueia force-push e exclusão da branch. O merge commit existe para o back-merge `prod` → `sandbox` depois de um hotfix. Não restringe quem faz o merge além de quem já tem permissão de escrita.

```bash
gh api --method POST /orgs/deltapag/rulesets --input - <<'JSON'
{
  "name": "sandbox",
  "target": "branch",
  "enforcement": "disabled",
  "bypass_actors": [],
  "conditions": {
    "ref_name": {
      "include": ["refs/heads/sandbox"],
      "exclude": []
    },
    "repository_name": {
      "include": ["~ALL"],
      "exclude": [".github", "ci-workflows"]
    }
  },
  "rules": [
    {"type": "deletion"},
    {"type": "non_fast_forward"},
    {
      "type": "pull_request",
      "parameters": {
        "allowed_merge_methods": ["squash", "merge"],
        "dismiss_stale_reviews_on_push": true,
        "require_code_owner_review": false,
        "require_last_push_approval": false,
        "required_approving_review_count": 1,
        "required_review_thread_resolution": false
      }
    },
    {
      "type": "required_status_checks",
      "parameters": {
        "do_not_enforce_on_create": true,
        "strict_required_status_checks_policy": true,
        "required_status_checks": [
          {"context": "pr-conventions"},
          {"context": "ci"}
        ]
      }
    }
  ]
}
JSON
```

Nenhum dos dois troncos exige histórico linear: a promoção e o back-merge são merge commits. O PR de trabalho continua entrando por squash, por convenção e pelo template.

Repositórios críticos, que pedem dois reviews, devem ter um ruleset de repositório mais estrito. O ruleset da organização pede um review.

## 3. Ruleset de `prod`

Exige pull request com merge commit (promoção) ou squash (hotfix), checks, e bloqueia force-push e exclusão. A regra `update` impede push direto. Só o time em `PROD_MERGE_TEAM_ID` contorna o ruleset, e apenas via pull request (`bypass_mode: pull_request`). Esse time não ganha push direto nem force-push.

O comando falha se `PROD_MERGE_TEAM_ID` não for um número. Isso é intencional.

```bash
: "${PROD_MERGE_TEAM_ID:?defina PROD_MERGE_TEAM_ID com o id numérico do time}"
case "${PROD_MERGE_TEAM_ID}" in
  ''|*[!0-9]*) echo "PROD_MERGE_TEAM_ID precisa ser numérico" >&2; exit 1 ;;
esac

gh api --method POST /orgs/deltapag/rulesets --input - <<JSON
{
  "name": "prod",
  "target": "branch",
  "enforcement": "disabled",
  "bypass_actors": [
    {
      "actor_id": ${PROD_MERGE_TEAM_ID},
      "actor_type": "Team",
      "bypass_mode": "pull_request"
    }
  ],
  "conditions": {
    "ref_name": {
      "include": ["refs/heads/prod"],
      "exclude": []
    },
    "repository_name": {
      "include": ["~ALL"],
      "exclude": [".github", "ci-workflows"]
    }
  },
  "rules": [
    {"type": "deletion"},
    {"type": "non_fast_forward"},
    {
      "type": "update",
      "parameters": {"update_allows_fetch_and_merge": false}
    },
    {
      "type": "pull_request",
      "parameters": {
        "allowed_merge_methods": ["merge", "squash"],
        "dismiss_stale_reviews_on_push": true,
        "require_code_owner_review": false,
        "require_last_push_approval": false,
        "required_approving_review_count": 1,
        "required_review_thread_resolution": false
      }
    },
    {
      "type": "required_status_checks",
      "parameters": {
        "do_not_enforce_on_create": true,
        "strict_required_status_checks_policy": true,
        "required_status_checks": [
          {"context": "pr-conventions"},
          {"context": "ci"}
        ]
      }
    }
  ]
}
JSON
```

Não coloque o GitHub Actions como bypass de `prod`. A tag é criada no ruleset de tag, não com push de commit em `prod`.

## 4. Ruleset das tags `v*`

Só o GitHub Actions cria, move ou apaga tags `v*`. O id `15368` é o app público GitHub Actions (`gh api /apps/github-actions`). Se `release.yml` publicar a tag com outro GitHub App, troque o `actor_id`. `bypass_mode: pull_request` não se aplica a ruleset de tag.

```bash
gh api --method POST /orgs/deltapag/rulesets --input - <<'JSON'
{
  "name": "release-tags",
  "target": "tag",
  "enforcement": "disabled",
  "bypass_actors": [
    {
      "actor_id": 15368,
      "actor_type": "Integration",
      "bypass_mode": "always"
    }
  ],
  "conditions": {
    "ref_name": {
      "include": ["refs/tags/v*"],
      "exclude": []
    },
    "repository_name": {
      "include": ["~ALL"],
      "exclude": [".github", "ci-workflows"]
    }
  },
  "rules": [
    {"type": "creation"},
    {
      "type": "update",
      "parameters": {"update_allows_fetch_and_merge": false}
    },
    {"type": "deletion"},
    {"type": "non_fast_forward"}
  ]
}
JSON
```

## 5. Ativar, depois da conferência

Liste os ids e, para cada ruleset, envie o update. Troque `<id>` pelo id retornado. O endpoint é `PUT`. Se a API recusar um corpo só com `enforcement`, reenvie o JSON da criação com `"enforcement": "active"`.

```bash
gh api /orgs/deltapag/rulesets --jq '.[] | {id, name, enforcement, target}'

gh api --method PUT /orgs/deltapag/rulesets/<id> --input - <<'JSON'
{"enforcement": "active"}
JSON
```

Não ative enquanto um check obrigatório não existir nos repositórios alvo.

## 6. Adotar o modelo num repositório que ainda tem o branch antigo

Comandos para uma pessoa, num repositório por vez. Substitua `OWNER` e `REPO`. Não os execute a partir de um agente e não os execute contra um repositório que já usa `prod`.

O nome `main` neste bloco é só o branch antigo. O modelo não o mantém.

```bash
gh api -X POST repos/OWNER/REPO/branches/main/rename -f new_name=prod

SHA="$(gh api repos/OWNER/REPO/git/ref/heads/prod --jq .object.sha)"
gh api -X POST repos/OWNER/REPO/git/refs \
  -f ref="refs/heads/sandbox" \
  -f sha="$SHA"

gh api -X PATCH repos/OWNER/REPO -f default_branch=prod
```

O que cada comando faz:

- O `POST .../branches/main/rename` renomeia o branch antigo para `prod`. Se esse branch era o padrão, o GitHub passa o padrão para `prod`.
- O `POST .../git/refs` cria `sandbox` apontando para o mesmo commit de `prod`. Se `sandbox` já existir, não repita este comando.
- O `PATCH` mantém `prod` como branch padrão. Criar `sandbox` não deve mudar o padrão, e este comando deixa isso explícito.

Pull requests que miravam o branch antigo passam a mirar `prod` com o rename. Um PR de `feat/`, `fix/` ou `chore/` ainda precisa ser reapontado para `sandbox`. Se continuar em `prod`, `pr-conventions` falha.

O repositório `deltapag/ci-workflows` precisa do mesmo rename, feito por uma pessoa. Sem o branch `prod` lá, a referência `@prod` dos modelos em `workflow-templates/` não resolve. Este pull request não faz esse rename.
