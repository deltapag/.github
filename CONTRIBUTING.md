# Como contribuir

Este guia é o padrão da organização. O repositório que tiver o próprio arquivo usa o dele.

- [Branches e releases](docs/branches-e-releases.md)
- [Commits e gitmoji](docs/commits-gitmoji.md)
- [Jira](docs/jira.md)
- [Segredos](docs/compartilhamento-de-segredos.md)
- [Rulesets](docs/rulesets.md), que uma pessoa admin da organização aplica com `scripts/rulesets.sh`
- [Padrão de README e de docs](docs/readme-padrao.md)
- [Templates e labels](docs/templates-e-labels.md)

## Idioma

Código e identificador ficam em inglês. Commit (assunto e corpo), comentário no código, documentação, issue e pull request podem ser em português.

## Branches

`prod` é produção e o branch padrão. `sandbox` é teste e staging. Não há `main` neste modelo.

A branch de trabalho nasce de `sandbox` e usa só `feat/`, `fix/` ou `chore/`, com a chave do card:

```text
feat/ABC-123-short-slug
```

Correção urgente de produção usa `hotfix/ABC-123-short-slug`, criada a partir de `prod`, com PR para `prod`. Não use `release/`, `feature/` nem `bugfix/`.

O pull request de trabalho mira `sandbox` e entra por squash. Ao abrir, o GitHub mira `prod`. Mude o destino para `sandbox`. Se um PR de `feat/`, `fix/` ou `chore/` continuar em `prod`, o check `pr-conventions` falha.

A promoção é um pull request `sandbox` → `prod`, com merge commit, sem squash. Só `sandbox` e `hotfix/` entram em `prod`. Depois do hotfix, o back-merge `prod` → `sandbox` entra com merge commit.

Agentes não fazem commit, merge nem tag em `prod` ou `sandbox`. Quem faz merge é uma pessoa.

## Commits

```text
<gitmoji> [(escopo)]: <assunto no imperativo>
```

O assunto é português ou inglês, imperativo, com inicial minúscula, até 72 caracteres. O corpo é português. `💥` é major, `✨` é minor, qualquer outro gitmoji é patch. Não use `<emoji> <tipo>:`.

O título do PR de trabalho é o assunto do squash. Não há atribuição de ferramenta no commit.

## Review e checks

Os checks obrigatórios ficam verdes, inclusive `pr-conventions` e o CI do repositório. É preciso pelo menos um review. Repositório crítico pede dois.

Não faça merge com check vermelho. Não faça force-push em `prod` nem em `sandbox`.

## Segredos e dados

Não commite `.env` real nem segredo. Referência de segredo e o que fazer num vazamento estão no guia de segredos.

Mudança de infra declara a conta AWS afetada (pelo nome do ambiente, sem publicar o id), o custo estimado, o que é reversível e o rollback. Migração de banco é revisada. Impacto de LGPD e PCI é considerado. Documentação afetada é atualizada.
