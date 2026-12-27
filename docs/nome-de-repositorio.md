# Nome de repositório

A taxonomia da organização (empresa, camada, domínio, time) muda a cada reorganização. O nome de um repositório deve mudar o mínimo possível. Por isso a hierarquia não vai no nome: vai nos metadados que o GitHub já oferece.

| Onde | O que guarda |
| --- | --- |
| Custom properties da organização | `empresa` (`zoov`, `delta`, `cobrefacil`), `dominio`, `produto`, `tipo`, `criticidade` e `time`. São obrigatórias, filtráveis e podem ser usadas em rulesets. |
| Topics | Busca livre. |
| `CODEOWNERS` | Quem é dono. |

Com isso o nome só responde a duas perguntas: de qual produto é, e o que é.

## Formato

```text
<produto>-<componente>-<tipo>
```

Exemplos: `liquidacao-agenda-worker`, `splitpos-terminal-pos`, `ticketzy-web`, `plataforma-auth-lib`.

## Regras

1. Só `a-z`, `0-9` e `-`, em kebab-case. Sem ponto, sem `_` e sem maiúscula.
2. No máximo 40 caracteres. De preferência 3 partes.
3. O produto vem da lista fechada abaixo.
4. O tipo vem da lista fechada abaixo, sempre em inglês.
5. Nome de domínio fica em pt-BR (`liquidacao`, `conciliacao`), como o time já fala. Sufixo técnico fica em inglês.
6. Sem nome da empresa, a não ser que a empresa seja o próprio produto (`deltapag-site`).
7. Sem versão (`v2`, `new`, `next`). Versão vai em tag ou branch.
8. Monorepo leva o nome do produto, sem sufixo: `cobrefacil`.

## Produtos

A lista é mantida neste arquivo. Produto novo entra por pull request aqui, antes de o repositório ser criado.

- `cobrefacil`
- `splitpos`
- `mdm`
- `tef`
- `sgi`
- `ticketzy`
- `chargebacks`
- `liquidacao`
- `conciliacao`
- `movingpay`
- `bempaggo`
- `cadastro`
- `plataforma`: o que é compartilhado entre produtos.

## Tipos

| Sufixo | Uso |
| --- | --- |
| `-api` | Backend HTTP. |
| `-web` | Frontend web ou painel. |
| `-app` | App mobile. |
| `-pos` | App de terminal POS. |
| `-worker` | Fila, cron, consumidor. |
| `-lib` | Biblioteca interna. |
| `-sdk` | Cliente de API externa. |
| `-infra` | Terraform, CDK, Helm. |
| `-docs` | Documentação. |
| `-data` | ETL, notebooks, relatórios. |

## Prefixos reservados

Os prefixos agrupam os repositórios na listagem.

| Prefixo | Uso |
| --- | --- |
| `template-` | Modelo de projeto. Já é o padrão da `deltapag`. |
| `poc-` | Experimento. É arquivado depois de 90 dias sem push. |
| `fork-` | Cópia de projeto de terceiro, como o `atlas-headless-crm`. |

## Exceções

`.github` é o repositório de community health da organização. O GitHub exige esse nome, e ele fica fora deste formato.
