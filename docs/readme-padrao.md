# Padrão de README e de docs

O README é a porta do repositório. A pasta `docs/` é o lugar do desenho, da operação e do dado sensível. Os dois usam o mesmo vocabulário em todo repositório da organização.

O esqueleto do README está em [templates/README.template.md](templates/README.template.md). O esqueleto da pasta está em [templates/docs/](templates/docs/README.md). Nenhum dos dois é aplicado pelo GitHub sozinho: a pessoa copia para o repositório de destino.

## Como o check reconhece os títulos

O workflow reutilizável `readme-check` lê o `README.md` do repositório que o chama. Ele não é um check obrigatório deste repositório, e este guia não o torna obrigatório.

O script faz três coisas:

1. Exige um título de nível 1: uma linha que casa com `^# [^#]`.
2. Para cada seção obrigatória, exige a linha exata, com `grep -qxF`. O padrão é `## Visão geral`, com o texto e os dois caracteres `# ` no começo da linha, e nada depois.
3. Ignora ordem. A ordem abaixo continua sendo o padrão deste guia.

Emoji, negrito ou texto extra na mesma linha fazem a seção falhar. O ícone fica no sumário e na primeira frase da seção. O título permanece limpo.

As oito linhas, nesta ordem no modelo:

```text
## Visão geral
## Stack e arquitetura
## Como rodar localmente
## Variáveis de ambiente
## Ambientes e deploy
## Observabilidade e runbook
## Dados sensíveis
## Links
```

## Como o README se apresenta

O modelo abre com um bloco centralizado: nome do projeto, uma frase e uma fileira de selos. Os selos usam placeholders no formato `<OWNER>/<REPO>`, escritos como `{OWNER}` e `{REPO}` para o markdown não engolir o sinal. Não há nome real de repositório.

Fileira de exemplo, ainda com placeholder:

```markdown
[![CI](https://img.shields.io/github/actions/workflow/status/{OWNER}/{REPO}/{WORKFLOW_FILE}?branch=sandbox)](https://github.com/{OWNER}/{REPO}/actions)
[![Release](https://img.shields.io/github/v/release/{OWNER}/{REPO})](https://github.com/{OWNER}/{REPO}/releases)
[![Stack](https://img.shields.io/badge/stack-{STACK}-2ea44f)](https://github.com/{OWNER}/{REPO})
[![License](https://img.shields.io/badge/license-{LICENSE_OR_internal}-lightgrey)](https://github.com/{OWNER}/{REPO})
[![Jira](https://img.shields.io/badge/jira-{JIRA_KEY}-0052CC)]({jira-site}/browse/{JIRA_KEY})
```

`{LICENSE_OR_internal}` vira o identificador SPDX ou a palavra `internal`. `{jira-site}` continua o placeholder do canal oficial. Não invente a URL.

O sumário usa ícone. As seções usam tabela, bloco recolhível `<details>`, diagrama Mermaid de placeholder e os avisos `> [!NOTE]` e `> [!WARNING]` em dados sensíveis. O que ainda não se sabe fica `A preencher`.

## Seções extras (opcional)

Depois de `## Links`, o modelo traz seções que podem sair: Estrutura do repositório, Testes e qualidade, Convenções e Contribuir. O título delas termina com `(opcional)`, como nos templates de PR. Seção extra nunca entra entre as oito obrigatórias.

## Seções obrigatórias

O título de nível 1 é o nome do projeto. A linha seguinte, fora do título, é uma frase: o que o projeto faz.

### Visão geral

O que o projeto é, a empresa e o time que o mantêm, e o status. O status é um destes: `ativo`, `manutenção` ou `descontinuado`.

### Stack e arquitetura

De duas a cinco linhas, mais um diagrama Mermaid de placeholder. Linguagens, componentes principais e como se relacionam. Sem hostname interno.

### Como rodar localmente

Pré-requisitos e os comandos para instalar, subir e verificar. O comando cita o nome da variável. O valor fica fora do arquivo. O passo longo vai em `<details>`.

### Variáveis de ambiente

Tabela com quatro colunas: nome, obrigatória, descrição e exemplo. A coluna obrigatória usa `sim` ou `não`. A descrição diz para que a variável serve. A coluna exemplo é um placeholder (`<exemplo>` ou `A preencher`), nunca um segredo, um `.env` preenchido, um hostname interno ou um id de conta.

### Ambientes e deploy

Tabela com `sandbox` e `prod`, URL placeholder, o formato da tag (`vX.Y.Z-sandbox.N` e `vX.Y.Z`) e o que dispara o deploy. O modelo de branches está em [branches e releases](branches-e-releases.md). Repositório público não escreve id de conta nem hostname interno.

### Observabilidade e runbook

Onde ficam logs, métricas e alertas, e o primeiro passo quando o serviço falha. O procedimento completo mora em `docs/runbook.md`.

### Dados sensíveis

Diga se o projeto trata `pci`, `lgpd`, `pci-e-lgpd` ou `nenhum`. Diga o que não vai para log, o que não entra no Git e como o acesso é restrito. Sem exemplo real de dado. O aviso `> [!WARNING]` lembra essa regra. O detalhe mora em `docs/seguranca-e-dados.md`.

### Links

Jira, `docs/README.md` e painéis. O endereço do Jira não está fixado: use `{jira-site}`, como em [Jira](jira.md). Não invente URL.

## Pasta docs

Copie o conteúdo de [templates/docs/](templates/docs/README.md) para `docs/` no repositório de destino.

| Documento | Situação |
| --- | --- |
| `docs/README.md` | obrigatório: índice, dono e última revisão |
| `docs/arquitetura.md` | obrigatório |
| `docs/adr/README.md` e `docs/adr/0000-template.md` | obrigatório: o modelo de ADR |
| `docs/runbook.md` | obrigatório |
| `docs/deploy.md` | obrigatório |
| `docs/seguranca-e-dados.md` | obrigatório |
| `docs/api.md` | (opcional): só se o repositório publica API |

Dentro de cada arquivo, seção cujo título termina com `(opcional)` pode sair. As outras ficam.

O ADR segue o modelo: contexto, fatores, opções, decisão, consequências e prós e contras. `0000-template.md` não é uma decisão aceita. A decisão nova copia esse arquivo para `NNNN-titulo-curto.md`.

## Regras

- Variável de ambiente: nome, finalidade e exemplo placeholder. Nunca o valor real.
- Conta e hostname: repositório público não lista id de conta nem hostname interno.
- `.env` real fica fora do Git. A referência de segredo está em [segredos](compartilhamento-de-segredos.md). O valor mora no gerenciador de segredos.
- URL, conta, custo, prazo e métrica que ainda não existem continuam `A preencher`. Não invente o dado.
- Resposta curta não apaga título. Em dados sensíveis, `nenhum` é resposta válida.
- Ícone não entra na linha do título obrigatório do README.

## Como copiar

1. Copie [templates/README.template.md](templates/README.template.md) para `README.md` na raiz.
2. Copie [templates/docs/](templates/docs/README.md) para `docs/`.
3. Troque os placeholders e cada `A preencher`.
4. Não altere o texto das oito linhas `## `.
