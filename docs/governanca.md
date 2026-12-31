# Governança: rulesets, propriedades e configuração de repositório

Os scripts que configuram a organização e os repositórios ficam em [`governance/`](../governance). Este repositório é a fonte. O `ai-setup` (skill `quality-harness`) aponta para cá e não guarda cópia.

Quem executa é uma pessoa admin, no terminal dela, com `gh` autenticado (escopo `admin:org` para o que é da organização) e Node ≥ 20. Um agente não executa estes scripts, e nenhum workflow os chama.

| Pasta | Escopo | Plano |
| --- | --- | --- |
| `governance/common/` | Configuração de repositório e custom properties | qualquer plano |
| `governance/team/` | Rulesets da organização | GitHub Team (o plano atual da `deltapag`) |
| `governance/free/` | Rulesets de um repositório | Free público, ou Team/Pro privado |
| `governance/enterprise/` | Rulesets da organização com regras de padrão e de push | GitHub Enterprise |

As regex de branch e de commit dos rulesets saem de [`.github/scripts/lib/`](../.github/scripts/lib) e de [`.github/gitmoji/gitmojis.json`](../.github/gitmoji/gitmojis.json). São os mesmos arquivos que o `quality-harness` instala nos repositórios para o hook e para o CI. Quem barra o push e quem valida o PR usa a mesma regra.

## 🏷️ Custom properties

A lista fica em [`governance/properties.json`](../governance/properties.json).

| Propriedade | Valores | Para quê |
| --- | --- | --- |
| `in_production` | `true`, `false` | Seleciona o ruleset de `prod` e espelha a variável `IN_PRODUCTION` do CI |
| `pci_dss` | `true`, `false` | Escopo PCI DSS: 2 aprovações e commit assinado (ruleset 09, só no Enterprise) |
| `criticality` | `low`, `medium`, `high` | Onde o projeto pode rodar |
| `hosting` | `aws`, `azure`, `vps`, `other` | Onde o projeto roda |
| `stack` | `node`, `python`, `flutter`, `php`, `docker`, `infra`, `docs` | Filtro e ruleset por stack |
| `company` | `zoov`, `delta`, `cobrefacil` | Empresa dona |
| `product` | lista de [nome de repositório](nome-de-repositorio.md#produtos) | Produto |
| `repo_type` | sufixos e prefixos de [nome de repositório](nome-de-repositorio.md#tipos) | O que o repositório é |
| `domain` | texto, em pt-BR | Domínio de negócio |
| `team` | texto | Time responsável |

```bash
governance/common/properties.sh deltapag                       # cria ou atualiza as propriedades
governance/common/set-repo.sh deltapag/tef-api in_production=true product=tef repo_type=api company=delta
```

`company`, `product` e `repo_type` nascem opcionais: o GitHub só aceita propriedade obrigatória com valor padrão, e não existe produto padrão. Elas passam a obrigatórias depois que todo repositório tiver valor.

Para torná-las obrigatórias:

1. `governance/common/audit.sh deltapag` lista, só lendo, o repositório sem property, sem `CODEOWNERS` ou com nome fora do padrão. Ele sai com 1 enquanto houver pendência.
2. O time dono preenche com `set-repo.sh`. Repositório sem dono entra na revisão de [ciclo de vida](ciclo-de-vida-de-repositorio.md#-arquivar).
3. Com o relatório limpo, um owner muda `required` para `true` em `governance/properties.json`, com um `default_value`, e roda `properties.sh`. O GitHub exige o valor padrão. Use um valor sentinela acrescentado à lista, como `a-definir`, que o `audit.sh` trata como pendência. Nunca um produto real, que esconderia a falta.

## ⚙️ Repositório (qualquer plano)

```bash
governance/common/repo.sh deltapag/REPO
IN_PRODUCTION=true governance/common/repo.sh deltapag/REPO      # ao entrar em produção
```

O script configura:

- **Merge:** squash e merge commit, com o título do PR como mensagem e sem rebase. A branch é apagada depois do merge.
- **Variáveis:** `IN_PRODUCTION` (padrão `false`), `COVERAGE_MIN` 75 e `COVERAGE_MIN_PROD` 85.
- **Trunks:** `prod` como branch padrão. Avisa se `prod` ou `sandbox` não existem.
- **Environments:** `production` só aceita tag `v*` (o `deploy.yml` exige `vX.Y.Z` exato) e `sandbox` só aceita `v*-sandbox.*`.
- **Segurança:** secret scanning, push protection e alertas do Dependabot, quando o plano permite.
- **Labels:** cria ou atualiza as labels de [`labels.yml`](../labels.yml) com `scripts/sync-labels.sh`.

## 🛡️ Organização no plano Team

```bash
bash governance/team/rulesets.sh            # cria desligado: a regra existe e não bloqueia
bash governance/team/rulesets.sh --ativar   # liga a proteção
```

O script atualiza cada ruleset pelo nome, sem duplicar. Rodar sem `--ativar` depois de ligado **desliga** a proteção. O modo `evaluate` é do Enterprise.

| Ruleset | Alvo | Regra | Quem contorna |
| --- | --- | --- | --- |
| `sandbox` | branch `sandbox`, todos os repositórios | PR com um review, squash ou merge commit; sem force-push nem exclusão | admin da organização, só dentro de um PR |
| `prod` | branch `prod`, todos os repositórios | igual a `sandbox` | admin da organização, só dentro de um PR |
| `pr-conventions` | `prod` e `sandbox`, só os repositórios listados no script | check `pr-conventions / Convenções` verde | admin da organização, só dentro de um PR |
| `release-tags` | tags `v*`, todos os repositórios | tag publicada não muda nem é apagada | ninguém |

- **Método de merge:** o GitHub não escolhe o método pela origem do PR. Squash no trabalho e no hotfix, merge commit na promoção e no back-merge: quem faz o merge escolhe.
- **Só `sandbox` e `hotfix/` em `prod`:** quem garante é o check de convenções. Fora dos repositórios listados, vale por combinado.
- **Criação de tag:** o ruleset não impede uma pessoa de criar `v*`. Só o `release.yml` cria, por combinado.
- **Repositório ainda em `main`:** não é alvo destes rulesets até adotar `prod` e `sandbox`.

### Incluir um repositório no `pr-conventions`

Um check obrigatório que não existe no repositório bloqueia todo merge. O nome do check de um workflow reutilizável é `<job do caller> / <job interno>`.

1. No caller, chame o job de `pr-conventions`, sem outro `name`.
2. Na aba Checks de um PR, confirme o nome `pr-conventions / Convenções`.
3. Acrescente o repositório a `CONVENTIONS_REPOS` no script e rode de novo.

O modo estrito fica desligado: depois de uma promoção, `prod` tem um merge commit que `sandbox` não tem, e o modo estrito pediria um back-merge antes de cada promoção. Nenhum ruleset deste plano pede dois reviews: repositório crítico que precise disso exige um ruleset próprio (o ruleset 09, de `pci_dss`, é do Enterprise).

## 🆓 Repositório nos planos Free e Team/Pro

```bash
governance/free/apply.sh deltapag/REPO
CHECKS="ci-ok" governance/free/apply.sh deltapag/REPO            # CI que não gera os checks padrão
```

Roda `common/repo.sh` e cria três rulesets no repositório:

| Ruleset | Regra |
| --- | --- |
| `🛡️ prod (produção)` | PR com 1 aprovação, code owners, aprovação depois do último push, merge commit ou squash, checks `ci-ok`, `standards`, `conventions`, `release-check` e `pr-template` |
| `🧪 sandbox` | PR, squash ou merge commit, checks `ci-ok`, `standards` e `conventions`; admin contorna só dentro de um PR |
| `🏷️ tags de versão (imutáveis)` | `v*` não muda nem é apagada |

Check obrigatório que nunca roda trava todo PR. Repositório que usa `deltapag/ci-workflows` publica `job / Nome`: passe `CHECKS` com os nomes reais. Code owner review precisa de `.github/CODEOWNERS`, senão a regra não tem efeito.

### Nomes dos checks exigidos

Há dois esquemas de nome, e o ruleset só enxerga o contexto exato:

- **Nomes simples** (`ci-ok`, `standards`, `conventions`, `release-check`, `pr-template`): vêm dos wrappers do harness do `ai-setup`, que expõem cada check com esse nome. É o que os rulesets exigem por padrão.
- **`job / Nome`** (por exemplo `pr-conventions / Convenções`): é o que aparece quando o repositório chama `deltapag/ci-workflows` direto, como nos [workflow-templates](../workflow-templates). O nome do check é `<job do caller> / <job interno>`.

`release-check` e `pr-template` só existem hoje no harness do `ai-setup`. Um repositório que usa só os workflow-templates nunca publica esses dois, nem `standards`; com os rulesets padrão, todo PR ficaria esperando por eles.

Os templates de CI (todos menos `release.yml`) trazem um job final `ci-ok` que agrega os outros. Use **um template de CI por repositório**, ou junte os jobs num único workflow com um só `ci-ok`: vários workflows publicando `ci-ok` no mesmo commit podem mascarar um vermelho com um verde. O `release.yml` não define `ci-ok`, porque roda em push e o resultado cairia nos commits de `sandbox` e `prod`, que são o head dos PRs de promoção e de back-merge. Para um repositório que usa só os templates, exija apenas o `ci-ok`:

```bash
CHECKS="ci-ok" governance/free/apply.sh deltapag/REPO
CHECKS="ci-ok,pr-conventions / Convenções" governance/free/apply.sh deltapag/REPO   # vários, separados por vírgula
```

`CHECKS` troca a lista de checks de todos os rulesets de branch do script (a política passa a exigir só o que você listou). Antes de aplicar, o `apply.sh` compara os contextos exigidos com os check-runs dos PRs recentes do repositório e avisa, sem bloquear, sobre cada um que nunca apareceu.

No **Free privado** não há ruleset. O script avisa e desliga *apagar branch depois do merge*, porque nada impediria o GitHub de apagar `sandbox` depois da promoção. Os hooks locais e os checks continuam rodando, mas não bloqueiam o merge.

## 🏢 Organização no plano Enterprise

```bash
governance/enterprise/apply-org.sh deltapag                       # propriedades e rulesets; padrões em evaluate
governance/enterprise/apply-org.sh deltapag --enforce             # depois de 1 a 2 semanas em Rule insights
governance/enterprise/apply-org.sh deltapag --enforce --required-workflows deltapag/<repo-central>
```

**`--required-workflows` não é utilizável hoje.** A opção exige um repositório central com `.github/workflows/ci.yml` e `.github/workflows/conventions.yml` na branch `prod`, e nenhum repositório da organização tem esses arquivos (o `deltapag/.github` também não). O `apply-org.sh` confere os dois antes de criar a regra e, sem eles, mostra o erro e pula a regra. Não conte com ela até existir esse repositório.

| Ruleset | Alvo | Regra |
| --- | --- | --- |
| 01 Branches convencionais | todas as branches | `feat/`, `fix/`, `chore/`, `hotfix/` (a chave Jira no nome é aceita, mas a exigência está no `pr-conventions`), trunks e bots |
| 02 Commits gitmoji | todas | `<gitmoji> [(escopo)]: <assunto>` e nenhuma atribuição de IA |
| 03 prod · produção | `prod`, `in_production=true` | PR, 1 aprovação, code owners, aprovação depois do último push, checks |
| 04 prod · pré-produção | `prod`, `in_production=false` | PR, `conventions` e `standards` |
| 05 sandbox | `sandbox` | PR, `ci-ok`, `standards` e `conventions` |
| 06 Tags de versão | `v*` | só o Actions cria, imutável |
| 07 Formato de tags | todas as tags | `vX.Y.Z`, `vX.Y.Z-sandbox.N`, `vX`, `vX.Y` |
| 08 Arquivos sensíveis | push | bloqueia `.env`, `.env.<ambiente>` (local, prod, prd, production, sandbox, sbx, staging, stg, homolog, hml, dev, development, test), cópias (`.bak`, `.backup`, `.old`, `.orig`, `.save`, `~`, `.swp`), `.env.*.local`, chaves, `tfstate` e arquivo acima de 10 MB; `.env.example` e `.env.sample` continuam liberados |
| 09 PCI DSS | `prod` e `sandbox`, `pci_dss=true` | 2 aprovações, code owners, commit assinado |

As regex dos rulesets 01 e 02 saem de `.github/scripts/lib/gitmoji.cjs` e `governance/enterprise/patterns.js`. A detecção de atribuição de IA casa a identidade da ferramenta (e-mail do fornecedor, conta `[bot]`, nome do produto), não o primeiro nome de uma pessoa, e o gitmoji aceita um U+FE0F a mais. Como o `ai-setup` sincroniza esses arquivos, ele precisa sincronizar de novo depois que esta mudança chegar a `prod`.

Rode `apply-org.sh` de novo quando a lista de gitmojis mudar. Ele apaga pelo nome os rulesets do plano Team (`prod`, `sandbox`, `release-tags`) e os do modelo antigo. Os checks `ci-ok`, `conventions`, `standards`, `release-check` e `pr-template` são referenciados pelos rulesets: renomear um deles quebra todos.

## Adotar o modelo num repositório que ainda tem o branch antigo

Comandos para uma pessoa, num repositório por vez. Substitua `OWNER` e `REPO`. Não os execute a partir de um agente nem contra um repositório que já usa `prod`.

```bash
gh api -X POST repos/OWNER/REPO/branches/main/rename -f new_name=prod

SHA="$(gh api repos/OWNER/REPO/git/ref/heads/prod --jq .object.sha)"
gh api -X POST repos/OWNER/REPO/git/refs \
  -f ref="refs/heads/sandbox" \
  -f sha="$SHA"

gh api -X PATCH repos/OWNER/REPO -f default_branch=prod
```

- O rename passa o branch padrão para `prod` e reaponta os PRs abertos. Um PR de `feat/`, `fix/` ou `chore/` ainda precisa ser reapontado para `sandbox`.
- O `POST .../git/refs` cria `sandbox` no mesmo commit de `prod`. Se `sandbox` já existe, pule este comando. Um repositório com `test` pode renomeá-lo para `sandbox`.
- O `PATCH` deixa `prod` explícito como padrão.
- Depois, rode `governance/common/repo.sh` e o script de rulesets do plano, e apague o environment `test`, se existir. Faça merge ou feche as branches `release/*` antes.
