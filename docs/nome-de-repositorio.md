# Nome de repositório

A taxonomia da organização (empresa, camada, domínio, time) muda a cada reorganização. O nome de um repositório deve mudar o mínimo possível. Por isso a hierarquia não vai no nome: vai nos metadados que o GitHub já oferece.

| Onde | O que guarda |
| --- | --- |
| Custom properties da organização | `company` (`zoov`, `delta`, `cobrefacil`), `product`, `repo_type`, `domain`, `team` e `criticality`. São filtráveis e podem ser usadas em rulesets. A lista e os scripts estão em [governança](governanca.md). |
| Topics | Busca livre. |
| `CODEOWNERS` | Quem aprova. |

Com isso o nome só responde a duas perguntas: de qual produto é, e o que é.

## Formato

```text
<produto>-<componente>-<tipo>
```

Exemplos: `liquidacao-agenda-worker`, `splitpos-terminal-pos`, `ticketzy-web`, `plataforma-auth-lib`, `plataforma-segredos-cli`.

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

A lista é mantida neste arquivo e espelhada nos valores de `product` em [`governance/properties.json`](../governance/properties.json). Produto novo entra por pull request nos dois, antes de o repositório ser criado.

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
- `deltapag`: só para o que é da própria marca, como `deltapag-site`.
- `plataforma`: o que é compartilhado entre produtos.

## Tipos

O tipo vai também na propriedade `repo_type`, sem o hífen. Monorepo usa `monorepo`, e os prefixos reservados usam `template`, `poc` e `fork`.

| Sufixo | Uso |
| --- | --- |
| `-api` | Backend HTTP. |
| `-web` | Frontend web ou painel. |
| `-app` | App mobile. |
| `-pos` | App de terminal POS. |
| `-worker` | Fila, cron, consumidor. |
| `-lib` | Biblioteca interna. |
| `-sdk` | Cliente de API externa. |
| `-cli` | Ferramenta de linha de comando (binário ou pacote npm) usada por pessoas. |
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
