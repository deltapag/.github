<!-- pr-template:release -->
<!--
🚀 PROMOÇÃO: PR de `sandbox` para `prod`. Merge commit, sem squash. Não reaponte para `sandbox`.
A tag `vX.Y.Z` é criada pelo workflow de release depois do merge. Pessoa e agente não criam tag.
Título:  🔖 (release): promove sandbox para prod     (a versão sai do gitmoji dos commits: 💥 major, ✨ minor, o resto patch)
Este arquivo entra pelo link "Promoção" do seletor. O check de template não roda em PR cuja origem é tronco.
O único outro caminho para prod é hotfix/ (template Hotfix).
Seção e item sem (opcional) no fim são obrigatórios. Os com (opcional) podem ser apagados ou ficar desmarcados.
Comentário HTML não conta como conteúdo.
-->

## 🔖 Versão
- Versão prevista: vX.Y.Z
- Última pré-release validada em sandbox: vX.Y.Z-sandbox.N
- Janela prevista do deploy:

## 🏷️ Tipo de versão
- [ ] 💥 Major: tem breaking change (opcional)
- [ ] ✨ Minor: funcionalidade nova compatível (opcional)
- [ ] 🐛 Patch: só correções e manutenção (opcional)

## 📝 O que entra
<!-- PRs e cards incluídos desde a última release de prod. Pode colar o CHANGELOG da versão. -->
-

## 🌳 Destino
- [ ] 🚀 Origem `sandbox`, destino `prod`, merge commit sem squash

## ✅ Checklist de release
- [ ] 💚 Checks obrigatórios verdes em `sandbox`
- [ ] 🧪 Pré-release validada em `sandbox` (homologação)
- [ ] 📝 CHANGELOG / release notes revisados contra os PRs reais
- [ ] 🔐 Nenhum segredo, token ou dado pessoal no diff
- [ ] 👥 Aprovação de quem responde pelo serviço em produção
- [ ] 📖 README atualizado, se o uso ou o deploy mudou (opcional)
- [ ] 🗃️ Migrações de banco revisadas e reversíveis, se houver (opcional)

## 💥 Breaking changes e guia de migração (opcional)

## 🗃️ Migrações de banco (opcional)
<!-- Ordem de execução, tempo estimado e como reverter. -->

## 🚩 Feature flags a ativar (opcional)

## ⏪️ Plano de rollback (opcional)
<!-- Tag anterior para voltar e passos. -->

## 📈 O que acompanhar depois do deploy (opcional)
<!-- Métricas, alertas e logs. Sem URL interna. -->

## 📣 Comunicação (opcional)
<!-- Quem precisa ser avisado: suporte, comercial, clientes, parceiros. -->

## 🤖 Uso de IA (opcional)
<!-- Preencha só se usou IA. Apague as linhas que não se aplicam. O commit não leva trailer de atribuição. -->

| Tarefa | Ferramenta | Modelo | Como ajudou |
| --- | --- | --- | --- |
| 📝 Geração do CHANGELOG | | | |
| 📣 Release notes / comunicação | | | |
| 🧐 Revisão do diff entre versões | | | |
| 💥 Checagem de breaking changes | | | |

- [ ] 🤖 Release notes geradas por IA conferidas contra os PRs reais (opcional)
