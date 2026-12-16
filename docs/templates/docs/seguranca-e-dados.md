# Segurança e dados

Obrigatório. Classificação, segredos, acesso e retenção. Sem exemplo real de dado.

## Classificação

Escolha uma: `pci`, `lgpd`, `pci-e-lgpd` ou `nenhum`.

| Campo | Valor |
| --- | --- |
| Classificação | A preencher |
| Dado que o sistema trata | A preencher, pelo tipo, não pelo conteúdo |
| Dado que o sistema não trata | A preencher |

> [!WARNING]
> Não cole dado de cliente, dado de cartão, credencial, id de conta nem hostname.

> [!NOTE]
> `nenhum` é resposta válida quando o sistema não trata dado pessoal nem dado de cartão.

## Segredos

O Git guarda a referência. O valor fica no gerenciador de segredos da organização.

| O que | Regra |
| --- | --- |
| No repositório | Nome da variável e a referência. Nunca o valor |
| No gerenciador | O valor, com acesso pelo papel da workload |
| No log | Segredo e dado sensível não entram |

<details>
<summary>Referência versionada</summary>

O arquivo de exemplo cita a referência, no formato que o guia de segredos da organização descreve. O arquivo com valor resolvido não entra no Git.

</details>

## Acesso

| Papel | O que pode ler | O que não pode |
| --- | --- | --- |
| A preencher | A preencher | A preencher |

Sem nome de pessoa e sem e-mail. O papel é o nome da função.

## Retenção

| Dado | Por quanto tempo | Onde |
| --- | --- | --- |
| A preencher | A preencher | A preencher |

Não invente prazo. Se o prazo ainda não foi decidido, deixe `A preencher`.
