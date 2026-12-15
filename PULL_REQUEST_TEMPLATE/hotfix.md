<!-- pr-template:hotfix -->
<!--
Hotfix. Não existe branch hotfix/. A branch é fix/ a partir de sandbox.
Este arquivo só entra quando a primeira linha do corpo é o marcador pr-template:hotfix.
Mudança mínima. Refactor e melhoria vão em outro pull request.
Título: <gitmoji> [(escopo)]: <assunto no imperativo, em inglês>. Sem ponto final.
Exemplo: 🚑️ (checkout): stop duplicate charge
Pull request de trabalho para sandbox, squash. A promoção seguinte é sandbox para prod, com merge commit.
Seção cujo título começa com ## é obrigatória, salvo se termina com (opcional).
Item - [ ] é obrigatório, salvo se o texto termina com (opcional).
Comentário HTML não conta como conteúdo.
-->

## Incidente
<!-- Identificador do incidente, severidade e início. Sem dado de cliente. -->

## Impacto
<!-- Quem foi afetado e desde quando, sem dado pessoal. -->

## Causa raiz
<!-- Pode ser preliminar. -->

## Correção mínima
<!-- O que mudou, em poucas linhas. -->

## Rollback
<!-- Como desfazer se piorar. -->

## Como foi validado
<!-- Evidência em sandbox e, se couber, local. -->

## Card
<!-- Complete o número. Chave em maiúsculas, como DPDEV-123. -->
Card Jira: DPDEV-

## Destino
- [ ] Branch `fix/` criada a partir de `sandbox`, destino reapontado para `sandbox`, merge por squash
- [ ] A promoção seguinte, de `sandbox` para `prod`, será merge commit, sem squash

## Checklist
- [ ] O diff contém só o necessário para estancar o problema
- [ ] O rollback está documentado e é viável
- [ ] Pelo menos uma pessoa do time revisou
- [ ] Nenhum segredo, token ou dado pessoal no diff
- [ ] Identificadores novos estão em inglês, ou este pull request não introduz identificador
- [ ] Teste de regressão incluído, ou issue aberta para incluir depois (opcional)
- [ ] Migração de banco revisada, se houver (opcional)

## Dados sensíveis (opcional)
<!-- Se o pull request toca dado de cartão, autenticação, criptografia ou log, descreva o tipo de dado e o mascaramento. Não cole dado real, segredo nem identificador de conta. -->

## Monitoramento depois do deploy (opcional)
<!-- O que acompanhar depois da promoção. Sem URL interna. -->

## Postmortem (opcional)
<!-- Link público ou data prevista. Sem dado de cliente. -->

## Logs e evidências (opcional)
<!-- Sem token, senha ou dado pessoal. -->

## Uso de IA (opcional)
<!-- Em correção urgente, revise o que a IA produziu antes de pedir review. O commit não leva trailer de atribuição. -->

| Tarefa | Ferramenta | Modelo | Como ajudou |
| --- | --- | --- | --- |
| Triagem | | | |
| Hipótese de causa | | | |
| Correção | | | |
| Comunicação | | | |

- [ ] A correção sugerida por IA foi validada em sandbox antes da promoção (opcional)
