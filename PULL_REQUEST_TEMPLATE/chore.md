<!-- pr-template:chore -->
<!--
Chore. Branch chore/ a partir de sandbox. Pull request para sandbox, squash.
Título: <gitmoji> [(escopo)]: <assunto no imperativo, em inglês>. Sem ponto final.
Exemplo: 🔧 (ci): pin lint workflow actions
A chave Jira vai na branch e na seção Card. O título não leva a chave.
Seção cujo título começa com ## é obrigatória, salvo se termina com (opcional).
Item - [ ] é obrigatório, salvo se o texto termina com (opcional).
Comentário HTML não conta como conteúdo.
-->

## Resumo
<!-- O que muda, em uma a três frases. -->

## Card
<!-- Complete o número. Chave em maiúsculas, como DPDEV-123. -->
Card Jira: DPDEV-

## Tipo de tarefa
<!-- Uma linha: dependências, documentação, CI, configuração, lint, código morto, tooling ou infraestrutura. -->

## Impacto em runtime
<!-- Escreva "nenhum" ou descreva o que muda no comportamento da aplicação. -->

## Destino
- [ ] Branch `chore/` criada a partir de `sandbox`, destino reapontado para `sandbox`, merge por squash

## Checklist
- [ ] Checks obrigatórios verdes
- [ ] Nenhum segredo, token ou dado pessoal no diff
- [ ] Identificadores novos estão em inglês, ou este pull request não introduz identificador
- [ ] Lockfile conferido: atualizado, ou este repositório não usa lockfile
- [ ] Changelog da dependência lido, quando a troca é major (opcional)
- [ ] Migração de banco revisada, se houver (opcional)
- [ ] Mudança de infra com rollback descrito, se houver (opcional)

## Dependências alteradas (opcional)

| Pacote | De | Para | Motivo |
| --- | --- | --- | --- |
| | | | |

## Notas para quem revisa (opcional)

## Uso de IA (opcional)
<!-- Preencha só se usou IA. Apague as linhas que não se aplicam. O commit não leva trailer de atribuição. -->

| Tarefa | Ferramenta | Modelo | Como ajudou |
| --- | --- | --- | --- |
| Dependências | | | |
| CI ou build | | | |
| Documentação | | | |
| Lint em massa | | | |

- [ ] Mudança em massa gerada por IA foi revisada, com os checks verdes (opcional)
