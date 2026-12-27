# 0006. Credencial própria, JIT e nenhum segredo de `prod` com pessoas

- Status: `aceito`
- Data: `2026-12-27`

## Contexto e problema

Segredos e `.env` de produção circulavam entre pessoas, e havia `AdministratorAccess` fixo. Não dava para saber quem viu o quê, e a saída de uma pessoa exigia rotacionar tudo.

## Decisão

Cada pessoa usa a AWS com a própria credencial (SSO no IAM Identity Center), no nível N1, N2 ou N3. Escrita em `prod` só por JIT de 1 hora, aprovado por outro N3, com alerta. Ninguém lê valor de segredo de `prod`: só a role de runtime. No GitHub, o mesmo conceito: o mínimo de owners, acesso por time e nenhum admin fixo de repositório.

### Consequências

- Positiva: cada acesso tem dono e registro; a saída de alguém não exige rotação geral.
- Positiva: atende o controle de acesso do PCI DSS (requisitos 7, 8 e 10).
- Negativa: operação em `prod` fica mais lenta (pedido e aprovação de JIT).
- Negativa: enquanto os ambientes dividem uma conta, a separação depende de tag, prefixo e KMS (risco aceito, com migração planejada).

## Mais informação

[Acessos](../acessos.md). A implementação fica em `deltapag/plataforma-acesso-infra`.
