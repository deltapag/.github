<!-- pr-template:hotfix -->
<!--
🚑️ HOTFIX: correção urgente de produção. Não existe branch `hotfix/`.
A branch é `fix/…`, criada a partir de `sandbox`. PR para `sandbox` por squash; depois, promoção `sandbox` → `prod` com merge commit.
Este arquivo só entra quando a primeira linha do corpo é o marcador pr-template:hotfix. Não apague o marcador.
Título = commit do squash (gitmoji):  🚑️ [(escopo)]: <assunto no imperativo, em inglês>
Exemplo: 🚑️ (checkout): stop duplicate charge     ·  sem ponto final, sem a chave Jira
Mudança MÍNIMA. Refactor e melhoria vão em outro PR.
Os títulos ⭐ do bugfix.md estão todos aqui: o validador do quality-harness trata branch fix/ como bugfix.
⭐ = obrigatório (seção e item) · (opcional) = pode apagar ou deixar desmarcado
Comentário HTML não conta como conteúdo.
-->

## ⭐ 📋 Resumo
<!-- O que estava quebrado em produção e o que esta correção faz, em uma ou duas frases. -->

## ⭐ 🚨 Incidente
<!-- Sem dado de cliente. -->
- Identificador do incidente:
- Severidade:
- Início:

## ⭐ 💥 Impacto
<!-- Quem foi afetado, quanto e desde quando, sem dado pessoal. -->

## ⭐ 🔍 Causa raiz
<!-- Pode ser preliminar. O detalhe vai no postmortem. -->

## ⭐ 🩹 Correção aplicada
<!-- A correção mínima: o que mudou, em poucas linhas. -->

## ⭐ ⏪️ Plano de rollback
<!-- Como desfazer em minutos se piorar. -->

## ⭐ 🧪 Como validar
<!-- Evidência em sandbox e, se couber, local. -->

## ⭐ 🎫 Card
<!-- Complete o número. Chave em maiúsculas, como ABC-123. -->
Card Jira: ABC-

## ⭐ 🌳 Destino
- [ ] ⭐ 🌱 Branch `fix/` criada a partir de `sandbox`, destino reapontado para `sandbox`, merge por squash
- [ ] ⭐ 🚀 A promoção seguinte, de `sandbox` para `prod`, será merge commit, sem squash

## ⭐ ✅ Checklist
- [ ] ⭐ 🩹 O diff contém só o necessário para estancar o problema
- [ ] ⭐ ⏪️ Rollback documentado e viável
- [ ] ⭐ 👥 Revisado por pelo menos uma pessoa do time responsável
- [ ] ⭐ 🔐 Nenhum segredo, token ou dado pessoal no diff
- [ ] ⭐ 💻 Identificadores novos em inglês, ou este PR não introduz identificador
- [ ] 🧪 Teste de regressão incluído, ou issue aberta para incluir depois (opcional)
- [ ] 🗃️ Migração de banco revisada e reversível, se houver (opcional)

## 💳 Escopo PCI DSS / LGPD (opcional)
<!-- Preencha se o PR toca dado de cartão, dado pessoal, autenticação, criptografia ou log. Não cole dado real, segredo nem identificador de conta. -->
- [ ] Não toca dado de cartão, dado pessoal, autenticação, criptografia nem log (opcional)
- [ ] Toca: descrevo abaixo onde o dado trafega ou é armazenado, o que é logado e como é mascarado (opcional)

## 📈 Monitoramento pós-deploy (opcional)
<!-- Painéis, alertas e métricas para acompanhar depois da promoção. Sem URL interna. -->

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

- [ ] 🤖 A correção sugerida por IA foi validada em `sandbox` antes da promoção (opcional)
