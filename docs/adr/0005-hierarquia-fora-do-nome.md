# 0005. Hierarquia em custom properties, não no nome

- Status: `aceito`
- Data: `2026-12-27`

## Contexto e problema

Nomes como `br.com.zoov.core.plataforma.governanca` codificam empresa, camada e domínio. Toda reorganização obriga a renomear repositórios, o que quebra OIDC, links e workflows.

## Decisão

O nome segue `<produto>-<componente>-<tipo>`. Empresa, produto, tipo, domínio, time e criticidade vão em custom properties da organização, filtráveis e usáveis em rulesets.

### Consequências

- Positiva: o nome muda pouco; a reorganização muda só metadado.
- Positiva: ruleset e relatório por property.
- Negativa: renomear os repositórios atuais exige migração cuidadosa ([Ciclo de vida](../ciclo-de-vida-de-repositorio.md)).

## Mais informação

[Nome de repositório](../nome-de-repositorio.md)
