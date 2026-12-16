# Runbook

Obrigatório. O que fazer quando um alerta dispara. Sem dado de cliente, sem segredo e sem hostname interno.

## Alertas

| Alerta | Significado | Severidade |
| --- | --- | --- |
| A preencher | A preencher | A preencher |

> [!NOTE]
> Severidade usa os nomes do projeto. Não invente limiar numérico aqui.

## Como diagnosticar

1. Confirmar o ambiente: `sandbox` ou `prod`.
2. Abrir o lugar dos logs indicado abaixo.
3. Ver se houve deploy recente. O caminho está em [deploy.md](deploy.md).

| Sinal | Onde olhar |
| --- | --- |
| Logs | A preencher |
| Métricas | A preencher |
| Rastro | A preencher |

<details>
<summary>Perguntas que fecham o diagnóstico</summary>

- O que mudou por último?
- O alerta é de `sandbox`, de `prod` ou dos dois?
- Dá para reproduzir com um caso sem dado real?

</details>

## Rollback

Se a causa for uma mudança recente, siga o rollback de [deploy.md](deploy.md).

1. A preencher: como decidir que o rollback é o passo certo.
2. A preencher: quem confirma.
3. A preencher: como saber que o serviço voltou.

## Escalação

| Situação | Para quem | Canal |
| --- | --- | --- |
| A preencher | A preencher | A preencher |

> [!WARNING]
> Não escreva e-mail, telefone ou nome de pessoa neste arquivo. O canal é o nome do espaço já combinado pelo time, ou `A preencher`.
