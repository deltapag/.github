# 0001. Trunks `prod` e `sandbox`

- Status: `aceito`
- Data: `2026-12-27`

## Contexto e problema

Os repositórios tinham branches com nomes diferentes (`main`, `master`, `develop`, `homolog`) e cada um promovia código de um jeito. Não havia como aplicar um ruleset da organização nem um workflow de release comum.

## Decisão

Todo repositório tem dois trunks: `prod` (produção e branch padrão) e `sandbox` (teste e staging). Trabalho sai de `sandbox` em `feat/`, `fix/` ou `chore/` e volta por squash. Promoção de `sandbox` para `prod` é por merge commit. Correção urgente sai de `prod` em `hotfix/`, entra por squash e volta para `sandbox` por back-merge. A tag é criada só pelo workflow de release.

### Consequências

- Positiva: um ruleset e um `release.yml` servem a todos; o nome diz o ambiente.
- Positiva: `prod` sempre reflete o que está em produção.
- Negativa: o GitHub sugere o branch padrão (`prod`) ao abrir PR, e é preciso reapontar para `sandbox`.

## Opções consideradas

- Git Flow (`main` e `develop`): descartado, nomes não dizem o ambiente e o fluxo de release é pesado.
- Trunk único com feature flags: descartado por ora; exige maturidade de flag e de deploy que nem todos os repositórios têm.

## Mais informação

[Branches e releases](../branches-e-releases.md)
