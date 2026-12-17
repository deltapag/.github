<div align="center">

# deltapag/.github

Padrão público de community health da organização `deltapag`: guias, templates de issue e de pull request, labels, modelos de workflow e a página da organização.

[![Lint](https://github.com/deltapag/.github/actions/workflows/lint.yml/badge.svg?event=pull_request)](https://github.com/deltapag/.github/actions/workflows/lint.yml)
[![Stack](https://img.shields.io/badge/stack-Markdown%20·%20YAML-2ea44f)](#stack-e-arquitetura)
[![License](https://img.shields.io/badge/license-internal-lightgrey)](#visão-geral)
[![Jira](https://img.shields.io/badge/jira-DPDEV-0052CC)](#links)
[![gitmoji](https://img.shields.io/badge/gitmoji-%20😜%20😍-FFDD67.svg)](https://gitmoji.dev)

</div>

## Sumário

- [🧭 Visão geral](#visão-geral)
- [🧱 Stack e arquitetura](#stack-e-arquitetura)
- [▶️ Como rodar localmente](#como-rodar-localmente)
- [🔐 Variáveis de ambiente](#variáveis-de-ambiente)
- [🚀 Ambientes e deploy](#ambientes-e-deploy)
- [📡 Observabilidade e runbook](#observabilidade-e-runbook)
- [🛡️ Dados sensíveis](#dados-sensíveis)
- [🔗 Links](#links)
- [🧬 O que é herdado](#o-que-é-herdado)
- [📚 Guias (docs/)](#guias-docs)
- [📝 Formulários de issue (ISSUE_TEMPLATE/)](#formulários-de-issue-issue_template)
- [🔀 Templates de pull request (PULL_REQUEST_TEMPLATE/)](#templates-de-pull-request-pull_request_template)
- [🏷️ Labels (labels.yml)](#labels-labelsyml)
- [⚙️ Modelos de workflow (workflow-templates/)](#modelos-de-workflow-workflow-templates)
- [🏢 Página da organização (profile/)](#página-da-organização-profile)
- [🤝 Contribuir](#contribuir)

## Visão geral

🧭 O GitHub só aplica o padrão de community health a partir de um repositório `.github` público. Por isso este repositório é público e não leva segredo, dado de cliente, credencial nem procedimento interno sensível.

| Campo | Valor |
| --- | --- |
| Empresa | +Delta (organização `deltapag`) |
| Time | A preencher (nenhum time está nomeado no repositório) |
| Status | `ativo` |
| Visibilidade | público |
| Projeto Jira | `DPDEV` |

Um arquivo daqui vira o padrão do repositório da organização que não tem o próprio arquivo do mesmo tipo. Se o repositório tem o seu, o dele ganha. O detalhe está em [O que é herdado](#o-que-é-herdado).

## Stack e arquitetura

🧱 Só Markdown, YAML e JSON. Não há código de aplicação, servidor, banco nem IaC. O GitHub lê os arquivos da raiz no branch padrão (`prod`) e os aplica nos outros repositórios da organização. Os modelos de workflow chamam workflows reutilizáveis em `deltapag/ci-workflows`. O único workflow que roda aqui é o lint (`.github/workflows/lint.yml`).

```mermaid
flowchart LR
  repo[".github (branch prod)"] --> herdado["CONTRIBUTING, CODE_OF_CONDUCT, SECURITY, templates de PR e de issue"]
  herdado --> repos["Repositórios da org sem arquivo próprio"]
  repo --> wt["workflow-templates/"]
  wt --> newwf["Actions, New workflow"]
  newwf --> ci["deltapag/ci-workflows (workflows reutilizáveis)"]
  repo --> profile["profile/README.md"]
  profile --> org["Página da organização"]
```

<details>
<summary>Componentes</summary>

| Componente | Papel |
| --- | --- |
| `CONTRIBUTING.md`, `CODE_OF_CONDUCT.md`, `SECURITY.md` | arquivos de community health herdados |
| `pull_request_template.md`, `PULL_REQUEST_TEMPLATE/` | seletor e templates de pull request, herdados |
| `ISSUE_TEMPLATE/` | formulários de issue e `config.yml`, herdados |
| `labels.yml` | lista canônica de labels; não cria label |
| `workflow-templates/` | modelos que aparecem em Actions, New workflow |
| `profile/` | README e banners da página da organização |
| `docs/` | guias da organização e catálogo de modelos por repositório; não é herdado |
| `.github/workflows/lint.yml`, `.github/dependabot.yml`, `.yamllint.yml` | lint e Dependabot deste repositório; não são herdados |

</details>

## Como rodar localmente

▶️ Não há o que subir. Rodar localmente é validar o YAML e os workflows, como o `.github/workflows/lint.yml` faz em todo pull request.

Pré-requisitos: Python 3.12 (a versão do CI) e o `actionlint` (o CI usa a versão 1.7.12, com SHA-256 conferido).

```sh
# instalar o yamllint fixado por hash, num ambiente virtual
python3 -m venv .venv
.venv/bin/python -m pip install --require-hashes -r .github/lint/requirements.txt
# verificar
actionlint
.venv/bin/yamllint -s .
```

<details>
<summary>Passos detalhados</summary>

1. `actionlint` lê `.github/workflows/`. Os arquivos de `workflow-templates/` são validados pelo `yamllint`.
2. `yamllint -s .` usa `.yamllint.yml`: base `default`, linha até 120 caracteres, `document-start` desligado. O `-s` faz aviso virar erro.
3. `.github/lint/requirements.txt` fixa `yamllint`, `pathspec` e `pyyaml` por hash. A instalação falha se um hash não bater.
4. A pasta `.venv/` não deve entrar no commit. Este repositório não tem `.gitignore`.

</details>

## Variáveis de ambiente

🔐 Nenhuma. Nada aqui lê variável de ambiente.

| Nome | Obrigatória | Descrição | Exemplo |
| --- | --- | --- | --- |
| — | — | — | — |

> [!WARNING]
> Este repositório é público. Não escreva segredo, valor de variável, id de conta nem hostname interno em nenhum arquivo daqui.

## Ambientes e deploy

🚀 Não há deploy. O GitHub lê os arquivos do branch padrão, `prod`. `sandbox` é teste: o que está lá ainda não vale para a organização.

| Ambiente | Branch | Tag | Disparo |
| --- | --- | --- | --- |
| 🧪 sandbox | `sandbox` | nenhuma | merge do PR de trabalho (`feat/`, `fix/`, `chore/`), por squash |
| 🚀 prod | `prod` (branch padrão) | nenhuma | promoção `sandbox` → `prod` por merge commit, ou `hotfix/` → `prod` por squash |

<details>
<summary>Fluxo de branches</summary>

- Trabalho novo sai de `sandbox`, com a chave Jira (`chore/ABC-123-short-slug`). Ao abrir o PR, o GitHub sugere `prod`: reaponte para `sandbox`.
- A promoção é um pull request `sandbox` → `prod`, com merge commit, sem squash. Só depois dela o texto novo passa a valer nos outros repositórios.
- Correção urgente sai de `prod` em `hotfix/` e volta para `sandbox` pelo back-merge `prod` → `sandbox`, com merge commit.
- O workflow de lint roda em todo pull request e não publica nada.
- Este repositório não chama o `release.yml` da organização e não tem tag nem release.
- O Dependabot (`.github/dependabot.yml`) atualiza as actions toda semana e abre o PR no branch padrão.

O modelo completo está em [docs/branches-e-releases.md](docs/branches-e-releases.md).

</details>

## Observabilidade e runbook

📡 Não há serviço em execução. O sinal é o check de lint de cada pull request.

| Sinal | Onde olhar |
| --- | --- |
| Logs | execução do workflow `Lint` no GitHub Actions do pull request |
| Métricas | A preencher (não há métrica) |
| Alertas | A preencher (não há alerta) |

<details>
<summary>Primeiro passo do incidente</summary>

1. Template ou formulário quebrado num repositório: confira se ele tem arquivo próprio do mesmo tipo, que esconde o daqui (veja [O que é herdado](#o-que-é-herdado)).
2. Confirme o branch: o GitHub só lê `prod`. Mudança que está só em `sandbox` ainda não vale.
3. Regressão recente em `prod`: abra um `hotfix/` a partir de `prod` e, depois do merge, o back-merge para `sandbox`.

</details>

## Dados sensíveis

🛡️ Classificação: `nenhum`. O repositório guarda texto de processo, templates e configuração de lint. Não trata dado de pagamento nem dado pessoal.

> [!WARNING]
> Este repositório é público. Não cole dado de cliente, dado de cartão, segredo, id de conta, hostname interno, IP, e-mail, nome de pessoa nem URL do Jira.

> [!NOTE]
> Classificação deste projeto: `nenhum`.

| Regra | Como se aplica |
| --- | --- |
| Log | não há log de aplicação; a saída do lint não leva segredo |
| Git | segredo, id de conta, hostname e e-mail não entram; o endereço do Jira fica como `{jira-site}` |
| Acesso | leitura pública; escrita restrita a quem tem permissão na organização `deltapag` |

Vulnerabilidade não entra em issue pública. O caminho está em [SECURITY.md](SECURITY.md).

## Links

🔗 Referências do repositório.

| Destino | Link |
| --- | --- |
| Jira | `{jira-site}` / `DPDEV` |
| Documentação | [docs/](docs/), [CONTRIBUTING.md](CONTRIBUTING.md) |
| Segurança | [SECURITY.md](SECURITY.md) |
| Código de conduta | [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md) |
| Painéis | A preencher (nenhum painel referenciado no repositório) |

## O que é herdado

🧬 Entram no padrão herdado `CONTRIBUTING.md`, `CODE_OF_CONDUCT.md`, `SECURITY.md`, o template de pull request e os formulários de issue. Esses templates ficam na raiz (`pull_request_template.md`, `PULL_REQUEST_TEMPLATE/`, `ISSUE_TEMPLATE/`). Um arquivo do mesmo tipo dentro de `.github/` esconde o da raiz.

Não entram: o workflow de lint e o Dependabot deste repositório, os textos em `docs/` e o catálogo em `docs/templates/`. `labels.yml` na raiz é a lista canônica de nomes, e o GitHub não cria label a partir dele. `profile/README.md` aparece na página da organização.

## Guias (docs/)

📚 Os textos de padrão da organização. Não são herdados: os outros repositórios apontam para cá.

| Guia | Assunto |
| --- | --- |
| [Branches e releases](docs/branches-e-releases.md) | `prod` e `sandbox`, prefixos de branch, promoção, hotfix e tags |
| [Commits e gitmoji](docs/commits-gitmoji.md) | formato do commit e do título do PR |
| [Jira](docs/jira.md) | chave do card na branch e no PR |
| [Segredos](docs/compartilhamento-de-segredos.md) | referência de segredo e o que fazer num vazamento |
| [Rulesets](docs/rulesets.md) | comandos para uma pessoa aplicar depois do plano GitHub Team |
| [Padrão de README e de docs](docs/readme-padrao.md) | as oito seções do README e a pasta `docs/` |
| [Templates e labels](docs/templates-e-labels.md) | formulários, templates de PR, regra da ⭐ e labels |

[docs/templates/](docs/templates/README.md) é o catálogo de modelos por repositório: [README.template.md](docs/templates/README.template.md), a pasta [docs/](docs/templates/docs/README.md), `CODEOWNERS`, `dependabot.yml` e um `labels.yml` antigo. Nada ali fica ativo sozinho: a pessoa copia para o repositório de destino.

## Formulários de issue (ISSUE_TEMPLATE/)

📝 [ISSUE_TEMPLATE/](ISSUE_TEMPLATE/) tem nove formulários e o [config.yml](ISSUE_TEMPLATE/config.yml). Issue em branco está desligada (`blank_issues_enabled: false`).

| Arquivo | Uso |
| --- | --- |
| [01-bug.yml](ISSUE_TEMPLATE/01-bug.yml) | algo não funciona |
| [02-regressao.yml](ISSUE_TEMPLATE/02-regressao.yml) | funcionava e quebrou |
| [03-feature.yml](ISSUE_TEMPLATE/03-feature.yml) | funcionalidade nova |
| [04-performance.yml](ISSUE_TEMPLATE/04-performance.yml) | lentidão ou consumo |
| [05-docs.yml](ISSUE_TEMPLATE/05-docs.yml) | documentação |
| [06-refactor.yml](ISSUE_TEMPLATE/06-refactor.yml) | débito técnico |
| [07-ui-ux.yml](ISSUE_TEMPLATE/07-ui-ux.yml) | interface e acessibilidade |
| [08-infra.yml](ISSUE_TEMPLATE/08-infra.yml) | mudança de infraestrutura |
| [09-seguranca.yml](ISSUE_TEMPLATE/09-seguranca.yml) | hardening, sem detalhe explorável |

As labels de cada formulário estão em [Templates e labels](docs/templates-e-labels.md#issues).

## Templates de pull request (PULL_REQUEST_TEMPLATE/)

🔀 [pull_request_template.md](pull_request_template.md) é o seletor. [PULL_REQUEST_TEMPLATE/](PULL_REQUEST_TEMPLATE/) tem um arquivo por tipo, escolhido pelo prefixo da branch.

| Branch | Template |
| --- | --- |
| `feat/` | [feature.md](PULL_REQUEST_TEMPLATE/feature.md) |
| `fix/` | [bugfix.md](PULL_REQUEST_TEMPLATE/bugfix.md) |
| `chore/` | [chore.md](PULL_REQUEST_TEMPLATE/chore.md) |
| `hotfix/` | [hotfix.md](PULL_REQUEST_TEMPLATE/hotfix.md) |
| `sandbox` → `prod` | [release.md](PULL_REQUEST_TEMPLATE/release.md) |
| outro prefixo | [other.md](PULL_REQUEST_TEMPLATE/other.md) |

Seção `## ⭐` é obrigatória; o que termina com `(opcional)` pode sair. A regra completa está em [Templates e labels](docs/templates-e-labels.md#regra-do-que-é-obrigatório).

## Labels (labels.yml)

🏷️ [labels.yml](labels.yml) é a lista canônica de nome, cor e descrição, em grupos de tipo, área, prioridade, fluxo, release e comunidade. Este repositório não cria label. Quem aplica o catálogo usa estes nomes. Os grupos estão em [Templates e labels](docs/templates-e-labels.md#labels).

## Modelos de workflow (workflow-templates/)

⚙️ Em um repositório da organização, em Actions, New workflow, os arquivos de [workflow-templates/](workflow-templates/) aparecem como ponto de partida. Cada `.yml` tem um `.properties.json` com nome e descrição. Os modelos de CI também listam os arquivos que fazem o GitHub sugeri-los (`package.json`, `pyproject.toml`, `cdk.json`…).

| Modelo | Workflow reutilizável em `deltapag/ci-workflows` |
| --- | --- |
| [ci-node.yml](workflow-templates/ci-node.yml) | `ci-node.yml` e `pr-conventions.yml` |
| [ci-python.yml](workflow-templates/ci-python.yml) | `ci-python.yml` e `pr-conventions.yml` |
| [cdk-diff.yml](workflow-templates/cdk-diff.yml) | `cdk-diff.yml` e `pr-conventions.yml` |
| [sam-validate.yml](workflow-templates/sam-validate.yml) | `sam-validate.yml` e `pr-conventions.yml` |
| [terraform-plan.yml](workflow-templates/terraform-plan.yml) | `terraform-plan.yml` e `pr-conventions.yml` |
| [secret-scan.yml](workflow-templates/secret-scan.yml) | `secret-scan.yml` e `pr-conventions.yml` |
| [release.yml](workflow-templates/release.yml) | `release.yml`, no push em `prod` e em `sandbox` |

A referência `@prod` é provisória. Quando existir uma tag de release ou um SHA publicado, o modelo deve apontar para ela. Os modelos não usam `pull_request_target`.

Rulesets e required workflows dependem do plano GitHub Team. Os comandos estão em [docs/rulesets.md](docs/rulesets.md) para uma pessoa executar. Este repositório não altera configuração, label, secret nem variável.

## Página da organização (profile/)

🏢 [profile/README.md](profile/README.md) aparece na página da organização no GitHub. Os banners claro e escuro ficam em [profile/assets/](profile/assets/).

## Contribuir

🤝 Abra a branch a partir de `sandbox` e o PR para `sandbox`, com o template que entra pelo prefixo da branch. O guia está em [CONTRIBUTING.md](CONTRIBUTING.md).
