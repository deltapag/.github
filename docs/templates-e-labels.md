# Templates e labels

Os formulários de issue, os templates de pull request e a lista de labels ficam na raiz deste repositório. Ele é público e é o padrão de community health da organização. O GitHub usa esses arquivos no repositório que não tem o próprio arquivo do mesmo tipo.

A precedência, aqui e nos outros repositórios, é a pasta `.github/`, depois a raiz, depois `docs/`. Os modelos ativos não ficam em `.github/ISSUE_TEMPLATE` nem em `.github/pull_request_template.md`: um arquivo lá esconde o da raiz.

## Issues

`ISSUE_TEMPLATE/` tem nove formulários e `config.yml`. `blank_issues_enabled` é `false`: não há issue em branco. Vulnerabilidade explorável não entra em issue pública. O caminho está em [SECURITY.md](../SECURITY.md). O formulário de segurança é só para hardening e assunto não sensível.

Cada campo começa com um emoji. Campo opcional termina com `(opcional)` no título; o GitHub marca o obrigatório com `*`. O campo 🎫 Card Jira pede a chave em maiúsculas, como `ABC-123`. Não cole a URL do Jira. A `labels:` de cada formulário só usa nome que existe em `labels.yml`.

| Arquivo | Uso | Labels |
| --- | --- | --- |
| `01-bug.yml` | Algo não funciona | `🐛 bug`, `🧐 triagem` |
| `02-regressao.yml` | Funcionava e quebrou | `🐛 bug`, `💥 regressão`, `🧐 triagem` |
| `03-feature.yml` | Funcionalidade nova | `✨ feature`, `🧐 triagem` |
| `04-performance.yml` | Lentidão ou consumo | `⚡️ performance`, `🧐 triagem` |
| `05-docs.yml` | Documentação | `📝 docs` |
| `06-refactor.yml` | Débito técnico | `♻️ refactor` |
| `07-ui-ux.yml` | Interface e acessibilidade | `💄 ui/ux`, `🧐 triagem` |
| `08-infra.yml` | Mudança de infraestrutura | `🏗️ infra`, `🧐 triagem` |
| `09-seguranca.yml` | Hardening, sem detalhe explorável | `🔒️ segurança` |

## Pull requests

`pull_request_template.md` é o seletor. A primeira linha dele é `<!-- pr-template:default -->`. Esse marcador não é um tipo.

`PULL_REQUEST_TEMPLATE/` tem um arquivo por tipo. A primeira linha é `<!-- pr-template:<tipo> -->`. O tipo é `feature`, `bugfix`, `hotfix`, `chore`, `release` ou `other`.

| Branch | Template | Label |
| --- | --- | --- |
| `feat/` | `feature.md` | `✨ feature` |
| `fix/` | `bugfix.md` | `🐛 bug` |
| `chore/` | `chore.md` | `🔧 chore` |
| `hotfix/` | `hotfix.md` | `🚑️ hotfix` |
| `sandbox` → `prod` | `release.md` | `🚀 release/prod` |
| qualquer outro prefixo | `other.md` | `🔀 outros` |

Não há branch `feature/`, `bugfix/`, `release/` nem `main`. A branch `hotfix/` nasce de `prod` e abre o PR para `prod`. Depois do merge, o back-merge `prod` → `sandbox` entra com merge commit e não usa template.

O pull request de trabalho mira `sandbox` e entra por squash. Ao abrir, o GitHub sugere `prod`. Reaponte para `sandbox`. A promoção é um pull request `sandbox` → `prod`, com merge commit. Ela usa `release.md` (link Promoção no seletor), com o título `🔖 Release vX.Y.Z`. A tag continua sendo criada pelo workflow de release.

A branch leva a chave Jira, como `feat/ABC-123-short-slug`. O corpo leva `Card Jira: ABC-123`. O título não leva a chave. O título segue `<gitmoji> [(escopo)]: <assunto no imperativo>`, em português ou inglês. Exemplo: `✨ (billing): adiciona exportação de fatura`. Não use `✨ feat:`.

O modelo de branch está em [branches e releases](branches-e-releases.md). A chave está em [Jira](jira.md). O título está em [commits e gitmoji](commits-gitmoji.md).

## Regra do que é obrigatório

O estilo é o mesmo do quality-harness do `ai-setup`, cujo `pr-template.cjs` procura a estrela. Vale para o corpo do pull request:

- Seção cujo título começa com `## ⭐` é obrigatória. A seção não pode ser apagada nem ficar vazia.
- Item `- [ ] ⭐` é obrigatório e precisa ser marcado.
- Seção e item opcionais terminam com `(opcional)`, sem ponto depois. Seção opcional pode ser apagada. Item opcional pode ficar desmarcado.
- Em grupo de escolha (como 🏷️ Tipo de tarefa), a seção tem ⭐ e cada opção é `(opcional)`: marque ao menos uma.
- Depois da estrela vem um emoji que identifica a seção, como `## ⭐ 📋 Resumo`. Comentário HTML não conta como conteúdo.

Um validador pode usar qualquer um dos dois marcadores: a estrela marca o obrigatório e o sufixo marca o opcional. Os templates mantêm os dois coerentes.

### Compatibilidade com o validador do quality-harness

Há dois validadores: o `pr-template.yml` do `deltapag/ci-workflows`, que lê estes templates e usa o sufixo `(opcional)`, e o `pr-template.cjs` instalado pelo `ai-setup`, que usa a ⭐. Os templates daqui passam nos dois. As regras:

- Seção ⭐ do template que some do corpo é erro.
- Seção ⭐ com caixas: item `- [ ] ⭐` desmarcado é erro. Sem item ⭐, ao menos uma caixa precisa estar marcada.
- Seção ⭐ sem caixas: linha `- Campo:` vazia é erro, e seção sem conteúdo é erro.
- O tipo sai do prefixo da branch: `feat/`, `fix/`, `hotfix/`, `chore/`; o resto é other. `hotfix.md` também contém os títulos ⭐ de `bugfix.md`.
- PR cuja origem é tronco (`sandbox` ou `prod`) ou bot não é validado. É o caso da promoção e do back-merge.
- A label `🤖 ia-assistida` entra quando a tabela 🤖 Uso de IA tem ferramenta ou modelo preenchido.

## Labels

`labels.yml`, na raiz, é a lista canônica de nome, cor e descrição. Este repositório não cria label. Quem for aplicar o catálogo usa estes nomes, sem acrescentar `security` nem `no-auto-merge`.

Grupos:

| Grupo | Labels |
| --- | --- |
| Tipo | `🐛 bug`, `💥 regressão`, `✨ feature`, `⚡️ performance`, `📝 docs`, `♻️ refactor`, `💄 ui/ux`, `🔒️ segurança`, `🚑️ hotfix`, `🔧 chore`, `🔀 outros` |
| Área | `🏗️ infra`, `👷 ci`, `✅ testes`, `🗃️ banco de dados`, `💳 pci-dss`, `🔐 lgpd` |
| Prioridade | `🔥 prioridade/alta`, `🟡 prioridade/media`, `🟢 prioridade/baixa` |
| Fluxo | `🧐 triagem`, `🚧 em andamento`, `👀 precisa-review`, `⛔ bloqueado`, `❓ dúvida`, `🎫 sem-card` |
| Release | `🔖 release`, `🧪 release/sandbox`, `🚀 release/prod`, `💣 breaking-change` |
| Comunidade | `🙋 ajuda bem-vinda`, `🌱 good first issue`, `🗑️ wontfix`, `👥 duplicada`, `🤖 ia-assistida` |

A label `dependencies` não tem emoji. O Dependabot usa esse nome.

`docs/templates/labels.yml` é um catálogo antigo, com outros nomes. Os formulários não usam esse arquivo.

Não coloque neste repositório identificador de conta, hostname interno, IP, e-mail, nome de pessoa ou URL do Jira.
