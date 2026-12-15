# Padrão de README

## Por que existe

O README é a porta do repositório. Sem um texto comum, cada projeto responde um conjunto diferente de perguntas e deixa de fora o que uma pessoa precisa para rodar, publicar ou atender um incidente.

Este padrão fixa essas respostas no mesmo lugar, com os mesmos títulos. Quem abre o arquivo vê o que o projeto é, de qual empresa e de qual time ele é, como sobe na máquina, o que o ambiente exige, como chega a `sandbox` e a `prod`, onde olhar quando falha e que dado sensível ele trata.

Um check de CI procura os títulos obrigatórios, nesta ordem e com esta grafia. Título renomeado, traduzido, fundido ou em outro nível faz o check falhar.

Segredo fica fora do README. Variável de ambiente entra com nome e finalidade, nunca com valor. Conta AWS só entra em repositório privado. Repositório público não lista id de conta nem hostname interno.

O esqueleto para copiar está em [templates/README.template.md](templates/README.template.md). O mesmo texto está no fim deste guia.

## Seções obrigatórias

O título de nível 1 é o nome do projeto. A linha seguinte, fora do título, é uma frase: o que o projeto faz.

Os títulos de nível 2 abaixo são obrigatórios, nesta ordem, com esta grafia. A seção pode ser curta. O título permanece.

### Visão geral

O que o projeto é, a empresa e o time que o mantêm, e o status. O status é um destes: `ativo`, `manutenção` ou `descontinuado`.

### Stack e arquitetura

De duas a cinco linhas. Linguagens, componentes principais e como se relacionam.

### Como rodar localmente

Pré-requisitos e os comandos para instalar, subir e verificar. O comando cita o nome da variável. O valor fica fora do arquivo.

### Variáveis de ambiente

Tabela com três colunas: nome, obrigatória e descrição. A coluna obrigatória usa `sim` ou `não`. A descrição diz para que a variável serve. Não há coluna de valor, não há valor de exemplo e não há trecho de `.env` preenchido.

### Ambientes e deploy

O que `sandbox` e `prod` são neste projeto, como a release é publicada e como o deploy acontece. O modelo de branches da organização está em [branches e releases](branches-e-releases.md).

Repositório privado pode citar a conta AWS em que o deploy corre. Repositório público não escreve o id da conta nem hostname interno.

### Observabilidade e runbook

Onde ficam logs, métricas e alertas, e o que fazer quando o serviço falha. O passo do incidente cabe aqui. Dado de cliente e valor de segredo ficam de fora.

### Dados sensíveis

Diga se o projeto trata PCI, LGPD, os dois ou nenhum. Diga a regra de tratamento: o que não vai para log, o que não entra no Git e como o acesso é restrito. Sem exemplo real de dado.

### Links

Projeto no Jira, documentação e painéis. O endereço do Jira não está fixado neste repositório: use `<jira-site>` até o canal oficial existir, como em [Jira](jira.md). Não invente URL.

## Regras

- Variável de ambiente: só o nome e a finalidade. Nunca o valor.
- Conta AWS: só em repositório privado. Repositório público não lista id de conta nem hostname interno.
- `.env` real fica fora do Git. Referência de segredo e o que fazer num vazamento estão em [segredos](compartilhamento-de-segredos.md).
- URL, conta, custo e métrica que ainda não existem continuam como placeholder. Não invente o dado para preencher a seção.
- Resposta curta não apaga título. Em dados sensíveis, `nenhum` é resposta válida.

## Modelo para copiar

Copie o bloco para o `README.md` na raiz do repositório. Troque cada placeholder pelo dado do projeto. Mantenha os títulos como estão. O arquivo [templates/README.template.md](templates/README.template.md) é o mesmo texto.

```markdown
# <nome-do-projeto>

<Uma frase: o que o projeto faz.>

## Visão geral

<O que o projeto é. Empresa e time que o mantêm. Status: ativo, manutenção ou descontinuado.>

## Stack e arquitetura

<Duas a cinco linhas: linguagens, componentes principais e como se relacionam.>

## Como rodar localmente

<Pré-requisitos e comandos para instalar, subir e verificar. Cite o nome da variável, nunca o valor.>

## Variáveis de ambiente

| Nome | Obrigatória | Descrição |
| --- | --- | --- |
| `<NOME>` | sim | <Para que a variável serve. Sem o valor.> |
| `<NOME_OPCIONAL>` | não | <Para que a variável serve. Sem o valor.> |

## Ambientes e deploy

<O que são sandbox e prod neste projeto, como a release é publicada e como o deploy acontece. Conta AWS somente em repositório privado. Repositório público não leva id de conta nem hostname interno.>

## Observabilidade e runbook

<Onde ficam logs, métricas e alertas, e o que fazer num incidente.>

## Dados sensíveis

<PCI, LGPD, os dois ou nenhum, e a regra de tratamento. Sem exemplo real de dado.>

## Links

- Jira: `<jira-site>` / `<projeto>`
- Documentação: `<link>`
- Painéis: `<link>`
```
