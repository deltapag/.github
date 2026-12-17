# Jira e o pull request

A chave do card entra no nome da branch e na seção `Card` do pull request. Exemplo de chave: `ABC-123`. A chave é maiúscula. `abc-123` não casa com a integração.

O endereço do Jira não está neste repositório. Use o placeholder `<jira-site>` até o canal oficial ser definido. Não invente a URL.

## Nome da branch

A branch de trabalho sai de `sandbox` e usa só um destes prefixos: `feat/`, `fix/` ou `chore/`. A correção urgente sai de `prod`, em `hotfix/`, e abre o PR para `prod`. O branch padrão do repositório é `prod`, então o GitHub abre o pull request mirando `prod`. Mude o destino para `sandbox` na abertura. Se o PR de trabalho continuar em `prod`, o check `pr-conventions` falha. O detalhe está em [branches e releases](branches-e-releases.md).

```text
feat/ABC-123-short-slug
fix/ABC-123-short-slug
chore/ABC-123-short-slug
hotfix/ABC-123-short-slug
```

O slug é curto, em minúsculas, com hífens. A chave fica em maiúsculas logo depois do prefixo. Não use `feature/`, `bugfix/` nem `release/`. O fluxo de merge está em [branches e releases](branches-e-releases.md).

## Seção Card

No corpo do pull request:

```text
Card Jira: ABC-123
```

O template de pull request já traz `Card Jira: ABC-`. Complete com o número.

## O que a integração liga

Com o GitHub for Jira conectado ao site `<jira-site>`, a chave no nome da branch é o vínculo principal:

- A branch entra no card porque o nome contém a chave.
- O pull request entra no card porque a branch de origem contém a chave. O título do PR não precisa repetir a chave: o título é o assunto gitmoji, em português ou inglês.
- Um commit só aparece como commit ligado ao card se a própria mensagem contém a chave. O assunto gitmoji não leva a chave. Se um commit individual precisar aparecer no card, coloque a chave no corpo, em português, não no assunto.

A integração reconhece a chave em maiúsculas, como `ABC-123`. O painel de desenvolvimento do card mostra branch, pull request e commits depois do push. A sincronização não é instantânea.

Sem a conexão da organização com `<jira-site>`, a chave no nome da branch continua obrigatória, mas o card não é atualizado sozinho.
