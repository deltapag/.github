# Deploy

Obrigatório. Ambientes, pipeline, promoção e rollback.

## Ambientes

| Ambiente | Papel | URL | Quem dispara |
| --- | --- | --- | --- |
| sandbox | Teste e staging | `{url-sandbox}` | A preencher |
| prod | Produção | `{url-prod}` | A preencher |

Repositório público não lista id de conta nem hostname. A URL que ainda não existe fica como placeholder.

## Pipeline

A preencher: quais checks correm no pull request e o que o merge dispara.

```mermaid
flowchart LR
  pr[Pull request] --> sandbox[sandbox]
  sandbox --> prod[prod]
```

<details>
<summary>Jobs</summary>

| Job | Quando corre | O que publica |
| --- | --- | --- |
| A preencher | A preencher | A preencher |

</details>

## Promoção de sandbox para prod

1. O trabalho entra em `sandbox` por squash.
2. A promoção é um pull request de `sandbox` para `prod`, com merge commit, sem squash.
3. A tag de `prod` é a release. A tag de `sandbox` é a pré-release.

## Hotfix

1. Correção urgente sai de `prod` numa branch `hotfix/`, de preferência com a chave Jira.
2. O pull request vai para `prod`, por squash. O merge publica a release `vX.Y.Z` com patch.
3. Logo depois, o back-merge `prod` → `sandbox`, com merge commit, leva a correção para o tronco de teste.

A preencher: qual workflow cria a tag e o que precisa estar verde antes da promoção.

## Rollback

| Situação | Ação |
| --- | --- |
| Deploy de `sandbox` ruim | A preencher |
| Deploy de `prod` ruim | A preencher |

> [!WARNING]
> Rollback não inclui apagar dado de cliente nem colar segredo no procedimento. Descreva o passo, não o valor.
