<!--
Copie este arquivo para README.md na raiz do repositório de destino.
Troque cada placeholder e cada "A preencher".
Não use nome real de repositório interno, id de conta, hostname, IP, e-mail, custo ou número inventado.

Os oito títulos de nível 2 são linhas exatas, nesta grafia, sem emoji na mesma linha:
## Visão geral
## Stack e arquitetura
## Como rodar localmente
## Variáveis de ambiente
## Ambientes e deploy
## Observabilidade e runbook
## Dados sensíveis
## Links

O check compara a linha inteira. Um emoji no título faz a seção falhar.
Os placeholders {OWNER} e {REPO} são o par <OWNER>/<REPO>.
-->

<div align="center">

# NOME-DO-PROJETO

Uma frase: o que o projeto faz.

[![CI](https://img.shields.io/github/actions/workflow/status/{OWNER}/{REPO}/{WORKFLOW_FILE}?branch=sandbox)](https://github.com/{OWNER}/{REPO}/actions)
[![Release](https://img.shields.io/github/v/release/{OWNER}/{REPO})](https://github.com/{OWNER}/{REPO}/releases)
[![Stack](https://img.shields.io/badge/stack-{STACK}-2ea44f)](https://github.com/{OWNER}/{REPO})
[![License](https://img.shields.io/badge/license-{LICENSE_OR_internal}-lightgrey)](https://github.com/{OWNER}/{REPO})
[![Jira](https://img.shields.io/badge/jira-{JIRA_KEY}-0052CC)]({jira-site}/browse/{JIRA_KEY})

</div>

Substitua `NOME-DO-PROJETO`, `{OWNER}`, `{REPO}`, `{WORKFLOW_FILE}`, `{STACK}`, `{LICENSE_OR_internal}` e `{JIRA_KEY}`. `{jira-site}` continua o placeholder do canal oficial. Licença desconhecida usa o texto `internal`.

## Sumário

- [🧭 Visão geral](#visão-geral)
- [🧱 Stack e arquitetura](#stack-e-arquitetura)
- [▶️ Como rodar localmente](#como-rodar-localmente)
- [🔐 Variáveis de ambiente](#variáveis-de-ambiente)
- [🚀 Ambientes e deploy](#ambientes-e-deploy)
- [📡 Observabilidade e runbook](#observabilidade-e-runbook)
- [🛡️ Dados sensíveis](#dados-sensíveis)
- [🔗 Links](#links)
- [🗂️ Estrutura do repositório (opcional)](#estrutura-do-repositório-opcional)
- [✅ Testes e qualidade (opcional)](#testes-e-qualidade-opcional)
- [🧭 Convenções (opcional)](#convenções-opcional)
- [🤝 Contribuir (opcional)](#contribuir-opcional)

## Visão geral

🧭 O que o projeto é, quem o mantém e em que estado está.

| Campo | Valor |
| --- | --- |
| Empresa | A preencher |
| Time | A preencher |
| Status | `ativo`, `manutenção` ou `descontinuado` |

> [!NOTE]
> Status fora dessa lista não descreve o projeto. Escolha um dos três.

## Stack e arquitetura

🧱 Linguagens, componentes principais e como se relacionam. Duas a cinco linhas. A preencher.

O diagrama abaixo é um placeholder. Troque os nós pelo desenho real, sem hostname interno.

```mermaid
flowchart LR
  pessoa[Pessoa] --> app[Aplicação]
  app --> dados[Dados]
```

<details>
<summary>Componentes</summary>

| Componente | Papel |
| --- | --- |
| A preencher | A preencher |

</details>

## Como rodar localmente

▶️ Pré-requisitos e os comandos para instalar, subir e verificar. Cite o nome da variável. Não escreva o valor.

Pré-requisitos: A preencher.

```sh
# instalar
# subir
# verificar
```

<details>
<summary>Passos detalhados</summary>

1. A preencher.
2. A preencher.
3. A preencher.

</details>

## Variáveis de ambiente

🔐 Só nome, obrigatoriedade, finalidade e um exemplo que não é segredo. Sem valor real, sem `.env` preenchido, sem id de conta.

| Nome | Obrigatória | Descrição | Exemplo |
| --- | --- | --- | --- |
| `{NOME}` | sim | Para que a variável serve. | `<exemplo>` |
| `{NOME_OPCIONAL}` | não | Para que a variável serve. | A preencher |

> [!WARNING]
> A coluna Exemplo não leva segredo, credencial, dado de cliente, hostname interno nem id de conta. Se o exemplo ainda não existe, deixe `A preencher`.

## Ambientes e deploy

🚀 O que `sandbox` e `prod` são neste projeto. O pull request de trabalho entra em `sandbox` por squash. A promoção é um pull request de `sandbox` para `prod`, com merge commit.

| Ambiente | URL | Tag | Disparo do deploy |
| --- | --- | --- | --- |
| 🧪 sandbox | `{url-sandbox}` | `vX.Y.Z-sandbox.N` | A preencher |
| 🚀 prod | `{url-prod}` | `vX.Y.Z` | A preencher |

<details>
<summary>Promoção e release</summary>

A tag de `sandbox` é pré-release. A tag de `prod` é a release. A preencher: qual workflow publica e o que dispara o deploy.

Repositório público não escreve id de conta nem hostname interno. Repositório privado pode citar a conta só no texto privado, nunca neste modelo.

</details>

## Observabilidade e runbook

📡 Onde ficam logs, métricas e alertas, e o primeiro passo quando o serviço falha. O detalhe operacional mora em `docs/runbook.md`.

| Sinal | Onde olhar |
| --- | --- |
| Logs | A preencher |
| Métricas | A preencher |
| Alertas | A preencher |

<details>
<summary>Primeiro passo do incidente</summary>

1. A preencher.
2. Confirmar o ambiente: `sandbox` ou `prod`.
3. Seguir o rollback descrito em `docs/deploy.md` se a mudança recente for a causa.

</details>

## Dados sensíveis

🛡️ Classificação e a regra de tratamento. Sem exemplo real de dado.

> [!WARNING]
> Não cole dado de cliente, dado de cartão, segredo, id de conta nem hostname. Este arquivo pode ser público.

> [!NOTE]
> Classificação deste projeto: `{pci | lgpd | pci-e-lgpd | nenhum}`. `nenhum` é resposta válida.

| Regra | Como se aplica |
| --- | --- |
| Log | A preencher: o que nunca entra no log |
| Git | Segredo não entra. O repositório guarda referência, não valor |
| Acesso | A preencher: qual papel lê o dado |

O detalhe está em `docs/seguranca-e-dados.md`.

## Links

🔗 Troque cada placeholder. Não invente URL.

| Destino | Link |
| --- | --- |
| Jira | `{jira-site}` / `{JIRA_KEY}` |
| Documentação | `docs/README.md` |
| Contrato de API (opcional) | `docs/api.md` |
| Painéis | A preencher |

<!-- Daqui para baixo, seções (opcional). Apague as que não se aplicam. Elas ficam sempre depois de Links. -->

## Estrutura do repositório (opcional)

🗂️ O que mora em cada pasta de primeiro nível.

```text
.
├── src/     # A preencher
├── test/    # A preencher
├── infra/   # IaC, se houver
└── docs/    # arquitetura, ADR, runbook, deploy, dados
```

## Testes e qualidade (opcional)

✅ O que o CI verifica e como rodar o mesmo na máquina.

| Verificação | Comando | Roda no CI |
| --- | --- | --- |
| Testes | `A preencher` | sim |
| Lint | `A preencher` | sim |
| Typecheck | `A preencher` | A preencher |
| Varredura de segredos | workflow `secret-scan` | sim |

## Convenções (opcional)

🧭 Branch `feat/`, `fix/` ou `chore/` com a chave Jira recomendada (`feat/{JIRA_KEY}-123-short-slug`), criada a partir de `sandbox`. Correção urgente: `hotfix/`, a partir de `prod`, com PR para `prod` e back-merge para `sandbox`. Título de PR e commit: `<gitmoji> [(escopo)]: <assunto no imperativo>`, em português ou inglês. Identificador em inglês; comentário e docs podem ser em português. Templates de PR e issue, e labels, vêm do repositório `.github` da organização.

## Contribuir (opcional)

🤝 Abra o PR para `sandbox` com o template que entra pelo prefixo da branch. Dúvidas: A preencher (canal do time).
