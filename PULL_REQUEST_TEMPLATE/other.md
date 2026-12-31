<!-- pr-template:other -->
<!--
🔀 OUTROS: a branch não usa `feat/`, `fix/`, `chore/` nem `hotfix/`.
Prefira renomear a branch para um desses prefixos. Este template sobra para caso especial, como PR empilhado.
Título = commit do squash (gitmoji):  <gitmoji> [(escopo)]: <assunto no imperativo, em português ou inglês>
Exemplo: ♻️ (billing): extrai calculadora de imposto     ·  sem ponto final, sem a chave Jira
Seção e item sem (opcional) no fim são obrigatórios. Os com (opcional) podem ser apagados ou ficar desmarcados.
Comentário HTML não conta como conteúdo.
-->

## 📋 Resumo
<!-- O que muda, em uma a três frases. -->

## 🏷️ Natureza da mudança
<!-- Marque uma e diga, no resumo, por que a branch está fora do prefixo. -->
- [ ] ⚗️ Experimento / spike (opcional)
- [ ] ♻️ Refactor (opcional)
- [ ] ✅ Testes (opcional)
- [ ] 💄 Estilo / interface (opcional)
- [ ] 🌐 Internacionalização (opcional)
- [ ] 🔀 Outro, explicado no resumo (opcional)

## 🤔 Motivação
<!-- Por que esta mudança é necessária agora. -->

## 🧪 Como validar
<!-- Passos e o resultado esperado. -->
1.

## 🎫 Card (opcional)
<!-- A chave Jira é obrigatória na branch OU aqui (maiúsculas, formato ABC- seguido do número). Se já está no nome da branch, apague a seção. -->
Card Jira: ABC-

## 🌳 Destino
- [ ] 🌱 Destino conferido: trabalho entra em `sandbox` por squash; só `sandbox` e `hotfix/` entram em `prod`

## ✅ Checklist
- [ ] 💚 Checks obrigatórios verdes
- [ ] 🔐 Nenhum segredo, token ou dado pessoal no diff
- [ ] 💻 Identificadores novos em inglês, ou este PR não introduz identificador
- [ ] 🗃️ Migração de banco revisada e reversível, se houver (opcional)

## 💳 Escopo PCI DSS / LGPD (opcional)
<!-- Preencha se o PR toca dado de cartão, dado pessoal, autenticação, criptografia ou log. Não cole dado real, segredo nem identificador de conta. -->
- [ ] Não toca dado de cartão, dado pessoal, autenticação, criptografia nem log (opcional)
- [ ] Toca: descrevo abaixo onde o dado trafega ou é armazenado, o que é logado e como é mascarado (opcional)

## 🔗 Issue relacionada (opcional)

## 📸 Prints (opcional)

## 💡 Notas para quem revisa (opcional)

## 🤖 Uso de IA (opcional)
<!-- Preencha só se usou IA. Apague as linhas que não se aplicam. O commit não leva trailer de atribuição. -->

| Tarefa | Ferramenta | Modelo | Como ajudou |
| --- | --- | --- | --- |
| 🧑‍💻 Código | | | |
| ⚗️ Pesquisa / prova de conceito | | | |
| ✅ Testes | | | |
| 📝 Documentação | | | |

- [ ] 🤖 Todo trecho gerado por IA foi lido e entendido por quem abriu o PR (opcional)
