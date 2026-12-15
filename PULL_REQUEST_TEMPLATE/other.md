<!-- pr-template:other -->
<!--
Outros. A branch não usa feat/, fix/ nem chore/.
Prefira renomear a branch para um desses prefixos. Este template avisa o desvio.
Também serve para caso especial, como pull request empilhado.
Título: <gitmoji> [(escopo)]: <assunto no imperativo, em inglês>. Sem ponto final.
Exemplo: ♻️ (billing): extract tax calculator
A chave Jira vai na branch e na seção Card. O título não leva a chave.
Seção cujo título começa com ## é obrigatória, salvo se termina com (opcional).
Item - [ ] é obrigatório, salvo se o texto termina com (opcional).
Comentário HTML não conta como conteúdo.
-->

## Resumo
<!-- O que muda, em uma a três frases. -->

## Natureza
<!-- Experimento, refactor, testes, interface ou outro. Diga qual, e por que a branch está fora do prefixo. -->

## Motivação
<!-- Por que esta mudança é necessária agora. -->

## Como validar
<!-- Passos e o resultado esperado. -->

## Card
<!-- Complete o número. Chave em maiúsculas, como DPDEV-123. -->
Card Jira: DPDEV-

## Destino
- [ ] Destino conferido: trabalho entra em `sandbox` por squash; promoção de `sandbox` para `prod` é merge commit

## Checklist
- [ ] Checks obrigatórios verdes
- [ ] Nenhum segredo, token ou dado pessoal no diff
- [ ] Identificadores novos estão em inglês, ou este pull request não introduz identificador
- [ ] Migração de banco revisada, se houver (opcional)

## Dados sensíveis (opcional)
<!-- Se o pull request toca dado de cartão, autenticação, criptografia ou log, descreva o tipo de dado e o mascaramento. Não cole dado real, segredo nem identificador de conta. -->

## Prints (opcional)

## Notas para quem revisa (opcional)

## Uso de IA (opcional)
<!-- Preencha só se usou IA. Apague as linhas que não se aplicam. O commit não leva trailer de atribuição. -->

| Tarefa | Ferramenta | Modelo | Como ajudou |
| --- | --- | --- | --- |
| Código | | | |
| Pesquisa | | | |
| Testes | | | |
| Documentação | | | |

- [ ] Todo trecho gerado por IA foi lido e entendido por quem abriu o pull request (opcional)
