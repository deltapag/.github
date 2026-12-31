<!-- pr-template:hotfix -->
<!--
🚑️ HOTFIX: correção urgente de produção. Branch `hotfix/…` criada a partir de `prod`. PR para `prod`, merge por squash.
Depois do merge, abra o back-merge `prod` → `sandbox` (merge commit) para a correção chegar ao tronco de teste.
Título = commit do squash (gitmoji):  🚑️ [(escopo)]: <assunto no imperativo, em português ou inglês>
Exemplo: 🚑️ (checkout): impede cobrança duplicada     ·  sem ponto final, sem a chave Jira
Mudança MÍNIMA. Refactor e melhoria vão em outro PR, pela `sandbox`.
Os títulos obrigatórios do bugfix.md também estão aqui, para o template valer se a branch for tratada como correção comum.
Seção e item sem (opcional) no fim são obrigatórios. Os com (opcional) podem ser apagados ou ficar desmarcados.
Comentário HTML não conta como conteúdo.
-->

## 📋 Resumo
<!-- O que estava quebrado em produção e o que esta correção faz, em uma ou duas frases. -->

## 🚨 Incidente
<!-- Sem dado de cliente. -->
- Identificador do incidente:
- Severidade:
- Início:

## 💥 Impacto
<!-- Quem foi afetado, quanto e desde quando, sem dado pessoal. -->

## 🔍 Causa raiz
<!-- Pode ser preliminar. O detalhe vai no postmortem. -->

## 🩹 Correção aplicada
<!-- A correção mínima: o que mudou, em poucas linhas. -->

## ⏪️ Plano de rollback
<!-- Como desfazer em minutos se piorar: a tag estável anterior e os passos. -->

## 🧪 Como validar
<!-- Evidência local ou em ambiente isolado. Produção não é ambiente de teste. -->

## 🎫 Card (opcional)
<!-- A chave Jira é obrigatória na branch OU aqui (maiúsculas, formato ABC- seguido do número). Se já está no nome da branch, apague a seção. -->
Card Jira: ABC-

## 🌳 Destino
- [ ] 🌱 Branch `hotfix/` criada a partir de `prod`, destino `prod`, merge por squash
- [ ] 🔀 Back-merge `prod` → `sandbox` (merge commit) aberto logo depois do merge

## ✅ Checklist
- [ ] 🩹 O diff contém só o necessário para estancar o problema
- [ ] ⏪️ Rollback documentado e viável
- [ ] 👥 Revisado por pelo menos uma pessoa do time responsável
- [ ] 🔐 Nenhum segredo, token ou dado pessoal no diff
- [ ] 💻 Identificadores novos em inglês, ou este PR não introduz identificador
- [ ] 🧪 Teste de regressão incluído, ou issue aberta para incluir depois (opcional)
- [ ] 🗃️ Migração de banco revisada e reversível, se houver (opcional)

## 💳 Escopo PCI DSS / LGPD (opcional)
<!-- Preencha se o PR toca dado de cartão, dado pessoal, autenticação, criptografia ou log. Não cole dado real, segredo nem identificador de conta. -->
- [ ] Não toca dado de cartão, dado pessoal, autenticação, criptografia nem log (opcional)
- [ ] Toca: descrevo abaixo onde o dado trafega ou é armazenado, o que é logado e como é mascarado (opcional)

## 📈 Monitoramento pós-deploy (opcional)
<!-- Painéis, alertas e métricas para acompanhar depois do deploy. Sem URL interna. -->

## 📝 Postmortem (opcional)
<!-- Link público ou data prevista. Sem dado de cliente. -->

## 🔊 Logs e evidências (opcional)
<!-- Sem token, senha ou dado pessoal. -->

## 🤖 Uso de IA (opcional)
<!-- Em hotfix, revise o que a IA produziu com atenção redobrada. Apague as linhas que não se aplicam. O commit não leva trailer de atribuição. -->

| Tarefa | Ferramenta | Modelo | Como ajudou |
| --- | --- | --- | --- |
| 🔊 Triagem de logs / alertas | | | |
| 🧐 Hipótese de causa | | | |
| 🩹 Correção | | | |
| 📝 Rascunho de postmortem / comunicação | | | |

- [ ] 🤖 A correção sugerida por IA foi validada antes do merge em `prod` (opcional)
