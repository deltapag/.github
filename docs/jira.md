# Jira e o pull request

A chave do card vai no nome da branch e na seção `Card` do pull request. É **obrigatória**: o check `pr-conventions` (`require-jira: true` por padrão) reprova o PR sem chave nem no nome da branch nem no corpo. Ficam isentos o PR de promoção `sandbox` → `prod`, o back-merge `prod` → `sandbox` e o PR aberto por bot (autor do tipo `Bot`, como `dependabot[bot]` e `renovate[bot]`). No PR de bot, a branch, o título e os trailers de IA continuam sendo validados. Todo trabalho nasce de um card; para ajuste pequeno, dependência ou configuração, abra um card de chore.

Exemplo de chave: `ABC-123`. A chave é maiúscula. `abc-123` não casa com a integração nem com a regra de nome de branch.

Como escolher e escrever o card está em [cards do Jira](jira-cards.md). O endereço do Jira não fica neste repositório, que é público: use o placeholder `<jira-site>` e não invente a URL.

## Nome da branch

```text
feat/ABC-123-short-slug
fix/ABC-123-short-slug
chore/ABC-123-short-slug
hotfix/ABC-123-short-slug
chore/ABC-123-update-deps
```

A chave vem logo depois do prefixo, em maiúsculas. Se o nome da branch não a tiver (como `chore/update-deps`), ela precisa estar no corpo do PR. A regra de nome de branch, sozinha, aceita os dois jeitos. O resto é minúsculo, com números, hífens e pontos, sem `--`, `..` nem separador nas pontas. Os prefixos e o fluxo de merge estão em [branches e releases](branches-e-releases.md).

## Seção Card

No corpo do pull request:

```text
Card Jira: ABC-123
```

A seção é `(opcional)` no template: apague-a quando a chave já está no nome da branch; senão, preencha-a (a chave precisa estar em um dos dois lugares).

## O que a integração liga

Com o GitHub for Jira conectado ao site `<jira-site>`:

- A branch entra no card quando o nome contém a chave.
- O pull request entra no card quando a branch de origem contém a chave. O título do PR não repete a chave: ele é o assunto gitmoji.
- Um commit só aparece no card se a própria mensagem contém a chave. O assunto gitmoji não leva a chave. Se um commit precisar aparecer, coloque a chave no corpo.

O painel de desenvolvimento do card mostra branch, PR e commits depois do push. A sincronização não é instantânea. O review automático (ver [code review](code-review.md)) também procura a chave na branch, no título e no corpo para conferir os critérios de aceite.
