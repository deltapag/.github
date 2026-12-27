# 0003. `deltapag/.github` é a fonte dos padrões

- Status: `aceito`
- Data: `2026-12-27`

## Contexto e problema

Os padrões estavam em dois lugares: o `deltapag/.github` (community health) e o `ai-setup` (que instala o harness nos repositórios). Os dois divergiam em templates, labels, rulesets e regras de card.

## Decisão

O `deltapag/.github` é a fonte. Templates, labels, `CONTRIBUTING`, governança e guias moram aqui. O `ai-setup` aponta para cá e espelha os arquivos que instala com `scripts/sync-org.sh`, que tem `--check` para acusar diferença.

### Consequências

- Positiva: uma mudança de padrão é um PR, num lugar.
- Positiva: o padrão é público e herdado pelos repositórios que não têm o próprio arquivo.
- Negativa: mudança no padrão precisa de dois PRs (aqui e o sync no `ai-setup`), nesta ordem.
- Negativa: por ser público, este repositório não leva procedimento interno sensível.

## Opções consideradas

- `ai-setup` como fonte: descartado, é privado e o GitHub só herda community health de um `.github` público.
