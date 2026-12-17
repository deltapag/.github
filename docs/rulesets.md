# Rulesets da organização

Os rulesets protegem `prod`, `sandbox` e as tags `v*` em todos os repositórios da `deltapag`. Dependem do plano GitHub Team. O script [`scripts/rulesets.sh`](../scripts/rulesets.sh) cria e atualiza os três.

Quem executa é uma pessoa admin da organização, no terminal dela. Um agente não deve executar o script, e nenhum workflow o chama.

## Aplicar

Requer `gh` autenticado com o escopo `admin:org`. Sem opção, o script cria os rulesets desligados: a regra existe e não bloqueia.

```bash
bash scripts/rulesets.sh
```

Confira em **Settings → Rules → Rulesets** da organização e ligue:

```bash
bash scripts/rulesets.sh --ativar
```

O script atualiza cada ruleset pelo nome, sem duplicar. Rodar sem `--ativar` depois de ligado **desliga** a proteção. O modo `evaluate` é do GitHub Enterprise, não do plano Team.

## O que cada ruleset faz

| Ruleset | Alvo | Regra | Quem contorna |
| --- | --- | --- | --- |
| `sandbox` | branch `sandbox` | só recebe mudança por pull request, com squash ou merge commit; sem force-push nem exclusão | admin da organização |
| `prod` | branch `prod` | só recebe mudança por pull request, com merge commit ou squash; sem force-push nem exclusão | admin da organização |
| `release-tags` | tags `v*` | ninguém cria, move nem apaga | GitHub Actions (app `15368`), que publica pelo `release.yml` |

- **Merge commit em `sandbox`:** existe para o back-merge `prod` → `sandbox` depois de um hotfix. O PR de trabalho entra por squash, por convenção.
- **Merge commit em `prod`:** é o da promoção. O squash serve ao hotfix.
- **Contorno por admin:** um repositório criado a partir de template precisa unir `prod` e `sandbox` uma vez, com push direto em `prod`. Fora disso, use pull request.
- **Repositório ainda em `main`:** não é alvo destes rulesets. Ele passa a ser protegido quando adota `prod` e `sandbox`.

## O que ainda não é exigido

**Checks verdes.** Um check obrigatório que não existe no repositório bloqueia todo merge. O nome do check de um workflow reutilizável é `<job do caller> / <job interno>`, como `pr-conventions / Convenções`, e hoje varia entre os repositórios. Antes de exigir, padronize o nome do job nos callers e copie o contexto exato da aba Checks de um pull request. Em `prod`, deixe `strict_required_status_checks_policy` em `false`: depois de uma promoção, `prod` tem um merge commit que `sandbox` não tem, e o modo estrito pediria um back-merge antes de cada promoção.

**Aprovação.** Quem abre o pull request não pode aprová-lo. Exija um review só quando cada time tiver pelo menos duas pessoas.

## Adotar o modelo num repositório que ainda tem o branch antigo

Comandos para uma pessoa, num repositório por vez. Substitua `OWNER` e `REPO`. Não os execute a partir de um agente e não os execute contra um repositório que já usa `prod`.

O nome `main` neste bloco é só o branch antigo. O modelo não o mantém. Depois do rename, os rulesets da organização já valem para o repositório.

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
