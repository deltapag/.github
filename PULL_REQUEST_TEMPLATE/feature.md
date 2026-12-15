<!-- pr-template:feature -->
<!--
Feature. Branch feat/ a partir de sandbox. Pull request para sandbox, squash.
Título: <gitmoji> [(escopo)]: <assunto no imperativo, em inglês>. Sem ponto final.
Exemplo: ✨ (billing): add invoice export
A chave Jira vai na branch e na seção Card. O título não leva a chave.
Seção cujo título começa com ## é obrigatória, salvo se termina com (opcional).
Item - [ ] é obrigatório, salvo se o texto termina com (opcional).
Comentário HTML não conta como conteúdo.
-->

## Resumo
<!-- O que esta funcionalidade entrega, em uma a três frases. -->

## Card
<!-- Complete o número. Chave em maiúsculas, como DPDEV-123. Pode citar a issue: Closes #123. -->
Card Jira: DPDEV-

## O que foi implementado
<!-- Liste o que mudou. -->

## Como testar
<!-- Passos numerados e o resultado esperado de cada um. -->

## Destino
- [ ] Branch `feat/` criada a partir de `sandbox`, destino reapontado para `sandbox`, merge por squash

## Checklist
- [ ] Checks obrigatórios verdes
- [ ] Testes cobrindo a funcionalidade, ou o repositório não tem suíte e isso está nas notas
- [ ] Nenhum segredo, token ou dado pessoal no diff
- [ ] Identificadores novos estão em inglês, ou este pull request não introduz identificador
- [ ] Documentação atualizada (opcional)
- [ ] Acessibilidade verificada, se houver interface (opcional)
- [ ] Migração de banco revisada, se houver (opcional)
- [ ] Mudança de infra com rollback descrito, se houver (opcional)

## Dados sensíveis (opcional)
<!-- Se o pull request toca dado de cartão, autenticação, criptografia ou log, descreva o tipo de dado e o mascaramento. Não cole dado real, segredo nem identificador de conta. -->

## Prints (opcional)

## Feature flag e rollout (opcional)
<!-- Nome da flag, fatia de rollout e quem libera. -->

## Breaking changes (opcional)
<!-- O que quebra e como migrar. -->

## Performance e observabilidade (opcional)
<!-- Métrica, log ou painel novo. Sem URL interna. -->

## Notas para quem revisa (opcional)

## Uso de IA (opcional)
<!-- Preencha só se usou IA. Apague as linhas que não se aplicam. O commit não leva trailer de atribuição. -->

| Tarefa | Ferramenta | Modelo | Como ajudou |
| --- | --- | --- | --- |
| Implementação | | | |
| Testes | | | |
| Interface | | | |
| Documentação | | | |
| Revisão do próprio código | | | |

- [ ] Todo trecho gerado por IA foi lido e entendido por quem abriu o pull request (opcional)
