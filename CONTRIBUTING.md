# Como contribuir

Este guia é o padrão da organização. O repositório que tiver o próprio arquivo usa o dele.

- [Branches e releases](docs/branches-e-releases.md)
- [Commits e gitmoji](docs/commits-gitmoji.md)
- [Jira](docs/jira.md)
- [Segredos](docs/compartilhamento-de-segredos.md)
- [Rulesets](docs/rulesets.md), para uma pessoa aplicar depois do plano GitHub Team
- [Padrão de README e de docs](docs/readme-padrao.md)
- [Templates e labels](docs/templates-e-labels.md)

## Idioma

Código, identificador e assunto de commit ficam em inglês. Texto para pessoas (documentação, issue, pull request, corpo de commit) fica em português.

## Branches

`prod` é produção e o branch padrão. `sandbox` é teste e staging. Não há `main` neste modelo.

A branch de trabalho nasce de `sandbox` e usa só `feat/`, `fix/` ou `chore/`, com a chave do card:

```text
feat/ABC-123-short-slug
```

Não use `hotfix/`, `release/` nem `feature/`.

O pull request de trabalho mira `sandbox` e entra por squash. Ao abrir, o GitHub mira `prod`. Mude o destino para `sandbox`. Se um PR de `feat/`, `fix/` ou `chore/` continuar em `prod`, o check `pr-conventions` falha.

A promoção é um pull request `sandbox` → `prod`, com merge commit, sem squash. Correção urgente segue o mesmo caminho: `fix/` a partir de `sandbox`, depois a promoção. Não se abre branch a partir de `prod`.

Agentes não fazem commit, merge nem tag em `prod` ou `sandbox`. Quem faz merge é uma pessoa.

## Commits

```text
<gitmoji> [(escopo)]: <assunto no imperativo>
```

O assunto é inglês, imperativo, até 72 caracteres. O corpo é português. `💥` é major, `✨` é minor, qualquer outro gitmoji é patch. Não use `<emoji> <tipo>:`.

O título do PR de trabalho é o assunto do squash. Não há atribuição de ferramenta no commit.

## Review e checks

Os checks obrigatórios ficam verdes, inclusive `pr-conventions` e o CI do repositório. É preciso pelo menos um review. Repositório crítico pede dois.

Não faça merge com check vermelho. Não faça force-push em `prod` nem em `sandbox`.

## Segredos e dados

Não commite `.env` real nem segredo. Referência de segredo e o que fazer num vazamento estão no guia de segredos.

Mudança de infra declara a conta AWS (`350601004467` ou outra), o custo estimado, o que é reversível e o rollback. Migração de banco é revisada. Impacto de LGPD e PCI é considerado. Documentação afetada é atualizada.
