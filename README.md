# deltapag/.github

Padrão público de community health da organização `deltapag`. O GitHub só aplica esse padrão a partir de um repositório `.github` público. Por isso este repositório é público e não leva segredo, dado de cliente, credencial nem procedimento interno sensível.

## O que é herdado

Um arquivo daqui vira o padrão do repositório da organização que não tem o próprio arquivo do mesmo tipo. Se o repositório tem o seu, o dele ganha.

Entram nesse padrão `CONTRIBUTING.md`, `CODE_OF_CONDUCT.md`, `SECURITY.md`, o template de pull request e os formulários de issue. Esses templates ficam na raiz (`pull_request_template.md`, `PULL_REQUEST_TEMPLATE/`, `ISSUE_TEMPLATE/`). Um arquivo do mesmo tipo dentro de `.github/` esconde o da raiz.

Não entram: o workflow de lint e o Dependabot deste repositório, os textos em `docs/` e o catálogo em `docs/templates/`. `labels.yml` na raiz é a lista canônica de nomes. O GitHub não cria label a partir dele. `profile/README.md` aparece na página da organização.

## Branches

`prod` é produção e o branch padrão. `sandbox` é teste e staging. O pull request de trabalho mira `sandbox`. Ao abrir, o GitHub sugere `prod`: é preciso reapontar. O modelo completo está em [docs/branches-e-releases.md](docs/branches-e-releases.md).

## Modelos de workflow

Em um repositório da organização, em Actions, New workflow, os arquivos de `workflow-templates/` aparecem como ponto de partida. Cada modelo de CI chama um workflow reutilizável em `deltapag/ci-workflows` e também `pr-conventions.yml`. O modelo de release chama `release.yml` no push em `prod` e em `sandbox`.

A referência `@prod` é provisória. Quando existir uma tag de release ou um SHA publicado, o modelo deve apontar para ela. Os modelos não usam `pull_request_target`.

Rulesets, custom properties e configuração de repositório ficam em [`governance/`](governance). Um owner da organização aplica, como explica [docs/governanca.md](docs/governanca.md). Este repositório é a fonte: o `ai-setup` aponta para cá. Nenhum workflow daqui altera configuração, label, secret nem variável.

## Guias

- [Como contribuir](CONTRIBUTING.md)
- [Branches e releases](docs/branches-e-releases.md)
- [Commits](docs/commits-gitmoji.md)
- [Cards do Jira](docs/jira-cards.md)
- [Jira e o pull request](docs/jira.md)
- [Code review](docs/code-review.md)
- [Governança](docs/governanca.md)
- [Segredos](docs/compartilhamento-de-segredos.md)
- [Acessos](docs/acessos.md)
- [Classificação de dados](docs/classificacao-de-dados.md)
- [Vulnerabilidades e dependências](docs/vulnerabilidades-e-dependencias.md)
- [Incidentes e postmortem](docs/incidentes.md)
- [Observabilidade](docs/observabilidade.md)
- [Padrão de API](docs/padrao-de-api.md)
- [Ciclo de vida de repositório](docs/ciclo-de-vida-de-repositorio.md)
- [Decisões da organização](docs/adr/README.md)
- [Padrão de README e de docs](docs/readme-padrao.md)
- [Nome de repositório](docs/nome-de-repositorio.md)
- [Templates e labels](docs/templates-e-labels.md)
- [Segurança](SECURITY.md)
