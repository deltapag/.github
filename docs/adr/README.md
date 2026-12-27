# Decisões da organização (ADR)

Cada arquivo registra uma decisão que vale para todos os repositórios da organização: o contexto, o que foi decidido, as consequências e o que foi descartado. Os guias em `docs/` dizem **como** fazer; o ADR guarda **por quê**.

Decisão de um só repositório vai no `docs/adr/` dele, com o [modelo](../templates/docs/adr/0000-template.md).

| ADR | Decisão | Status |
| --- | --- | --- |
| [0001](0001-trunks-prod-e-sandbox.md) | Trunks `prod` e `sandbox` | aceito |
| [0002](0002-commit-com-gitmoji.md) | Commit com gitmoji e versão pelo gitmoji | aceito |
| [0003](0003-deltapag-github-como-fonte.md) | `deltapag/.github` é a fonte dos padrões | aceito |
| [0004](0004-sem-atribuicao-de-ia.md) | Sem atribuição de IA em commit e PR | aceito |
| [0005](0005-hierarquia-fora-do-nome.md) | Hierarquia em custom properties, não no nome | aceito |
| [0006](0006-credencial-propria-e-jit.md) | Credencial própria, JIT e nenhum segredo de `prod` com pessoas | aceito |

## Regras

- Um arquivo por decisão: `NNNN-titulo-curto.md`, numeração sequencial.
- Status: `proposto`, `aceito`, `rejeitado`, `descontinuado` ou `substituído por NNNN`.
- ADR aceito não se reescreve. Uma decisão nova cria outro ADR, e o antigo ganha o status `substituído por NNNN`.
- Entra por PR, como qualquer mudança neste repositório.
