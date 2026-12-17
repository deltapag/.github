# Rulesets da organização

Os rulesets protegem `prod`, `sandbox` e as tags `v*` em todos os repositórios da `deltapag`, e exigem o check `pr-conventions` onde ele existe. Dependem do plano GitHub Team. O script [`scripts/rulesets.sh`](../scripts/rulesets.sh) cria e atualiza os quatro.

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
| `sandbox` | branch `sandbox`, todos os repositórios | pull request com um review, squash ou merge commit; sem force-push nem exclusão | admin da organização, só dentro de um pull request |
| `prod` | branch `prod`, todos os repositórios | igual a `sandbox` | admin da organização, só dentro de um pull request |
| `pr-conventions` | `prod` e `sandbox`, só os repositórios listados no script | check `pr-conventions / Convenções` verde | admin da organização, só dentro de um pull request |
| `release-tags` | tags `v*`, todos os repositórios | tag publicada não muda nem é apagada | ninguém |

- **Dois métodos de merge:** o GitHub não escolhe o método pela origem do PR. Squash no trabalho e no hotfix, e merge commit na promoção e no back-merge, continuam sendo responsabilidade de quem faz o merge.
- **Só `sandbox` e `hotfix/` em `prod`:** quem garante é o check `pr-conventions`. Fora dos repositórios listados, a regra vale por combinado.
- **Criação de tag:** o ruleset não impede uma pessoa de criar uma tag `v*`. A regra de só o `release.yml` criar vale por combinado.
- **Repositório ainda em `main`:** não é alvo destes rulesets. Ele passa a ser protegido quando adota `prod` e `sandbox`.

## Incluir um repositório no `pr-conventions`

Um check obrigatório que não existe no repositório bloqueia todo merge. O nome do check de um workflow reutilizável é `<job do caller> / <job interno>`.

1. No caller, chame o job de `pr-conventions`, sem outro `name`.
2. Abra a aba Checks de um pull request e confirme o nome `pr-conventions / Convenções`.
3. Acrescente o repositório a `CONVENTIONS_REPOS` no script e rode de novo.

O modo estrito fica desligado: depois de uma promoção, `prod` tem um merge commit que `sandbox` não tem, e o modo estrito pediria um back-merge antes de cada promoção.

Repositório crítico, que pede dois reviews, precisa de um ruleset próprio no repositório.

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
