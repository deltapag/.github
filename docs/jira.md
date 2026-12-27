# Jira e o pull request

A chave do card vai no nome da branch e na seção `Card` do pull request. É **recomendada, não obrigatória**: sem ela o card não liga sozinho à branch e ao PR, mas nenhum check reprova. Trabalho sem card (ajuste pequeno, dependência, configuração) pode ficar sem chave.

Exemplo de chave: `ABC-123`. A chave é maiúscula. `abc-123` não casa com a integração nem com a regra de nome de branch.

Como escolher e escrever o card está em [cards do Jira](jira-cards.md). O endereço do Jira não fica neste repositório, que é público: use o placeholder `<jira-site>` e não invente a URL.

## Nome da branch

```text
feat/ABC-123-short-slug
fix/ABC-123-short-slug
chore/ABC-123-short-slug
hotfix/ABC-123-short-slug
chore/update-deps
```

A chave, quando existe, vem logo depois do prefixo, em maiúsculas. O resto é minúsculo, com números, hífens e pontos, sem `--`, `..` nem separador nas pontas. Os prefixos e o fluxo de merge estão em [branches e releases](branches-e-releases.md).

## Seção Card

No corpo do pull request:

```text
Card Jira: ABC-123
```

Sem card, apague a seção.

## O que a integração liga

Com o GitHub for Jira conectado ao site `<jira-site>`:

- A branch entra no card quando o nome contém a chave.
- O pull request entra no card quando a branch de origem contém a chave. O título do PR não repete a chave: ele é o assunto gitmoji.
- Um commit só aparece no card se a própria mensagem contém a chave. O assunto gitmoji não leva a chave. Se um commit precisar aparecer, coloque a chave no corpo.

O painel de desenvolvimento do card mostra branch, PR e commits depois do push. A sincronização não é instantânea. O review automático (ver [code review](code-review.md)) também procura a chave na branch, no título e no corpo para conferir os critérios de aceite.
