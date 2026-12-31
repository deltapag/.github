<!-- pr-template:chore -->
<!--
🔧 CHORE: branch `chore/…` criada a partir de `sandbox` (dependências, docs, CI, configuração, tooling, infra).
PR para `sandbox`, merge por squash.
Título = commit do squash (gitmoji):  <gitmoji> [(escopo)]: <assunto no imperativo, em português ou inglês>
Exemplo: ⬆️ (deps): atualiza actions/checkout     ·  sem ponto final, sem a chave Jira
Seção e item sem (opcional) no fim são obrigatórios. Os com (opcional) podem ser apagados ou ficar desmarcados.
Comentário HTML não conta como conteúdo.
-->

## 📋 Resumo
<!-- O que muda, em uma a três frases. -->

## 🎫 Card (opcional)
<!-- A chave Jira é obrigatória na branch OU aqui (maiúsculas, formato ABC- seguido do número). Se já está no nome da branch, apague a seção. -->
Card Jira: ABC-

## 🏷️ Tipo de tarefa
<!-- Marque um ou mais. -->
- [ ] ⬆️ Dependências (opcional)
- [ ] 📝 Documentação (opcional)
- [ ] 👷 CI / build (opcional)
- [ ] 🔧 Configuração (opcional)
- [ ] 🚨 Lint / formatação (opcional)
- [ ] ⚰️ Remoção de código morto (opcional)
- [ ] 🙈 Tooling / .gitignore / scripts (opcional)
- [ ] 🏗️ Infraestrutura (Terraform / CDK / SAM) (opcional)
- [ ] 🤖 Configuração de agentes de IA (CLAUDE.md, AGENTS.md, skills) (opcional)

## 🦺 Impacto em runtime
<!-- Marque um. -->
- [ ] Nenhum: não altera o comportamento da aplicação (opcional)
- [ ] Altera: explicado em "Notas para quem revisa" (opcional)

## 🌳 Destino
- [ ] 🌱 Branch `chore/` criada a partir de `sandbox`, destino reapontado para `sandbox`, merge por squash

## ✅ Checklist
- [ ] 💚 Checks obrigatórios verdes
- [ ] 🔐 Nenhum segredo, token ou dado pessoal no diff
- [ ] 💻 Identificadores novos em inglês, ou este PR não introduz identificador
- [ ] 📌 Lockfile conferido: atualizado junto, ou este repositório não usa lockfile
- [ ] 📝 Changelog da dependência lido, quando a troca é major (opcional)
- [ ] 🏗️ Mudança de infra em código, com plano revisado e rollback descrito, se houver (opcional)
- [ ] 🤖 Skills, regras e prompts para IA escritos em inglês, se houver (opcional)

## ⬆️ Dependências alteradas (opcional)

| Pacote | De | Para | Motivo |
| --- | --- | --- | --- |
| | | | |

## 💡 Notas para quem revisa (opcional)

## 🤖 Uso de IA (opcional)
<!-- Preencha só se usou IA. Apague as linhas que não se aplicam. O commit não leva trailer de atribuição. -->

| Tarefa | Ferramenta | Modelo | Como ajudou |
| --- | --- | --- | --- |
| ⬆️ Upgrade de dependências / migração de API | | | |
| 👷 Configuração de CI / build | | | |
| 📝 Documentação | | | |
| 🚨 Correções de lint em massa | | | |

- [ ] 🤖 Mudança em massa gerada por IA revisada por amostragem e com checks verdes (opcional)
