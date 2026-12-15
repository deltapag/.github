# deltapag/.github

Padrão público de community health da organização `deltapag`. O GitHub só aplica esse padrão a partir de um repositório `.github` público. Por isso este repositório é público e não leva segredo, dado de cliente, credencial nem procedimento interno sensível.

## O que é herdado

Um arquivo daqui vira o padrão do repositório da organização que não tem o próprio arquivo do mesmo tipo. Se o repositório tem o seu, o dele ganha.

Entram nesse padrão `CONTRIBUTING.md`, `CODE_OF_CONDUCT.md`, `SECURITY.md`, o template de pull request e os formulários de issue.

Não entram: o workflow de lint e o Dependabot deste repositório, os textos em `docs/` e o catálogo em `docs/templates/`. `profile/README.md` aparece na página da organização.

## Branches

`prod` é produção e o branch padrão. `sandbox` é teste e staging. O pull request de trabalho mira `sandbox`. Ao abrir, o GitHub sugere `prod`: é preciso reapontar. O modelo completo está em [docs/branches-e-releases.md](docs/branches-e-releases.md).

## Modelos de workflow

Em um repositório da organização, em Actions, New workflow, os arquivos de `workflow-templates/` aparecem como ponto de partida. Cada modelo de CI chama um workflow reutilizável em `deltapag/ci-workflows` e também `pr-conventions.yml`. O modelo de release chama `release.yml` no push em `prod` e em `sandbox`.

A referência `@prod` é provisória. Quando existir uma tag de release ou um SHA publicado, o modelo deve apontar para ela. Os modelos não usam `pull_request_target`.

Rulesets e required workflows dependem do plano GitHub Team. Os comandos estão em [docs/rulesets.md](docs/rulesets.md) para uma pessoa executar. Este repositório não altera configuração, label, secret nem variável.

## Guias

- [Como contribuir](CONTRIBUTING.md)
- [Commits](docs/commits-gitmoji.md)
- [Jira](docs/jira.md)
- [Segredos](docs/compartilhamento-de-segredos.md)
- [Padrão de README](docs/readme-padrao.md)
- [Segurança](SECURITY.md)
