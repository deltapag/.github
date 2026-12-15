<!-- pr-template:bugfix -->
<!--
Bugfix. Branch fix/ a partir de sandbox. Pull request para sandbox, squash.
Título: <gitmoji> [(escopo)]: <assunto no imperativo, em inglês>. Sem ponto final.
Exemplo: 🐛 (checkout): fix tax rounding
A chave Jira vai na branch e na seção Card. O título não leva a chave.
Seção cujo título começa com ## é obrigatória, salvo se termina com (opcional).
Item - [ ] é obrigatório, salvo se o texto termina com (opcional).
Comentário HTML não conta como conteúdo.
-->

## Resumo
<!-- Qual defeito foi corrigido, em uma ou duas frases. -->

## Card
<!-- Complete o número. Chave em maiúsculas, como DPDEV-123. Pode citar a issue: Fixes #123. -->
Card Jira: DPDEV-

## Causa raiz
<!-- Por que o defeito acontecia. Não basta escrever que foi corrigido. -->

## Correção
<!-- O que mudou e por que isso resolve. -->

## Como validar
<!-- Passos que reproduziam o defeito e agora mostram o comportamento correto. -->

## Destino
- [ ] Branch `fix/` criada a partir de `sandbox`, destino reapontado para `sandbox`, merge por squash

## Checklist
- [ ] Teste de regressão que falhava antes e passa agora, ou o repositório não tem suíte e isso está nas notas
- [ ] Checks obrigatórios verdes
- [ ] Nenhum segredo, token ou dado pessoal no diff
- [ ] Identificadores novos estão em inglês, ou este pull request não introduz identificador
- [ ] Migração de banco revisada, se houver (opcional)

## Dados sensíveis (opcional)
<!-- Se o pull request toca dado de cartão, autenticação, criptografia ou log, descreva o tipo de dado e o mascaramento. Não cole dado real, segredo nem identificador de conta. -->

## Efeitos colaterais (opcional)
<!-- Áreas que também mudam de comportamento. -->

## Logs e evidências (opcional)
<!-- Sem token, senha ou dado pessoal. -->

## Antes e depois (opcional)

## Notas para quem revisa (opcional)

## Uso de IA (opcional)
<!-- Preencha só se usou IA. Apague as linhas que não se aplicam. O commit não leva trailer de atribuição. -->

| Tarefa | Ferramenta | Modelo | Como ajudou |
| --- | --- | --- | --- |
| Diagnóstico | | | |
| Análise de logs | | | |
| Correção | | | |
| Teste de regressão | | | |

- [ ] A causa raiz foi confirmada por uma pessoa, não só sugerida pela IA (opcional)
