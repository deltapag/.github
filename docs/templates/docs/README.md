# Documentação

Índice da pasta `docs/` deste repositório. Copie `docs/templates/docs/` do repositório de community health para `docs/` no repositório de destino e troque cada `A preencher`.

| Campo | Valor |
| --- | --- |
| Dono | A preencher |
| Última revisão | `<AAAA-MM-DD>` |

Tudo nesta pasta é obrigatório, salvo o item cujo nome termina com `(opcional)`.

## Índice

| Documento | Situação | Assunto |
| --- | --- | --- |
| [🧭 arquitetura.md](arquitetura.md) | obrigatório | Contexto, componentes e decisões |
| [📐 adr/](adr/README.md) | obrigatório | Registro das decisões |
| [📡 runbook.md](runbook.md) | obrigatório | Alerta, diagnóstico, rollback e escalação |
| [🚀 deploy.md](deploy.md) | obrigatório | Ambientes, pipeline e promoção |
| [🛡️ seguranca-e-dados.md](seguranca-e-dados.md) | obrigatório | Classificação, segredos, acesso e retenção |
| [🔌 api.md](api.md) | (opcional) | Contrato ou OpenAPI, se houver API |

## Como manter

- A revisão atualiza a data e o dono desta página.
- Decisão nova vira um arquivo em `adr/`, a partir de `adr/0000-template.md`.
- Dado real, segredo, id de conta e hostname interno não entram nestes textos.
