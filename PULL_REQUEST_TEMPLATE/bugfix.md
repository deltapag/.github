<!-- pr-template:bugfix -->
<!--
🐛 BUGFIX: branch `fix/…` criada a partir de `sandbox`. PR para `sandbox`, merge por squash.
Título = commit do squash (gitmoji):  <gitmoji> [(escopo)]: <assunto no imperativo, em português ou inglês>
Exemplo: 🐛 (checkout): corrige arredondamento de imposto     ·  sem ponto final, sem a chave Jira
Correção urgente de produção? Use uma branch hotfix/ a partir de prod, com o template Hotfix.
Seção e item sem (opcional) no fim são obrigatórios. Os com (opcional) podem ser apagados ou ficar desmarcados.
Comentário HTML não conta como conteúdo.
-->

## 📋 Resumo
<!-- Qual defeito foi corrigido, em uma ou duas frases. -->

## 🎫 Card (opcional)
<!-- A chave Jira é obrigatória na branch OU aqui (maiúsculas, formato ABC- seguido do número). Se já está no nome da branch, apague a seção. -->
Card Jira: ABC-

## 🔍 Causa raiz
<!-- Por que o defeito acontecia. Não basta escrever que foi corrigido. -->

## 🩹 Correção aplicada
<!-- O que mudou e por que isso resolve. -->

## 🧪 Como validar
<!-- Passos que reproduziam o defeito e agora mostram o comportamento correto. -->
1.
2.

## 🌳 Destino
- [ ] 🌱 Branch `fix/` criada a partir de `sandbox`, destino reapontado para `sandbox`, merge por squash

## ✅ Checklist
- [ ] 🧪 Teste de regressão que falhava antes e passa agora, ou o repositório não tem suíte e isso está nas notas
- [ ] 💚 Checks obrigatórios verdes
- [ ] 🔐 Nenhum segredo, token ou dado pessoal no diff
- [ ] 💻 Identificadores novos em inglês, ou este PR não introduz identificador
- [ ] 🗃️ Migração de banco revisada e reversível, se houver (opcional)
- [ ] 📝 Documentação atualizada, se o comportamento documentado mudou (opcional)

## 💳 Escopo PCI DSS / LGPD (opcional)
<!-- Preencha se o PR toca dado de cartão, dado pessoal, autenticação, criptografia ou log. Não cole dado real, segredo nem identificador de conta. -->
- [ ] Não toca dado de cartão, dado pessoal, autenticação, criptografia nem log (opcional)
- [ ] Toca: descrevo abaixo onde o dado trafega ou é armazenado, o que é logado e como é mascarado (opcional)

## ⚠️ Efeitos colaterais / áreas afetadas (opcional)
<!-- Áreas que também mudam de comportamento. -->

## 🔊 Logs e evidências (opcional)
<!-- Sem token, senha ou dado pessoal. -->

## 📸 Antes × depois (opcional)

## 💡 Notas para quem revisa (opcional)

## 🤖 Uso de IA (opcional)
<!-- Preencha só se usou IA. Apague as linhas que não se aplicam. O commit não leva trailer de atribuição. -->

| Tarefa | Ferramenta | Modelo | Como ajudou |
| --- | --- | --- | --- |
| 🧐 Diagnóstico / causa raiz | | | |
| 🔊 Análise de logs / stack trace | | | |
| 🩹 Correção | | | |
| 🧪 Teste de regressão | | | |

- [ ] 🤖 A causa raiz foi confirmada por uma pessoa, não só sugerida pela IA (opcional)
