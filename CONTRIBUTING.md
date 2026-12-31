# 🤝 Como contribuir

Padrão da organização `deltapag`. Fonte: [deltapag/.github](https://github.com/deltapag/.github). Um repositório com o próprio `CONTRIBUTING.md` usa o dele; os que o `quality-harness` instala recebem uma cópia deste arquivo.

| | Padrão | Onde é garantido |
| --- | --- | --- |
| 🌳 | Trunks `prod` e `sandbox`; branches `feat/`, `fix/`, `chore/` e `hotfix/`, sem prefixo de IA | hook `pre-push`, check de convenções, ruleset |
| 😜 | Commit `<gitmoji> [(escopo)]: <assunto>`, sem atribuição de IA | hook `commit-msg`, check de convenções, ruleset |
| 🔖 | Versão em [SemVer](https://semver.org), em tag criada só pelo workflow de release | `release.yml`, `release-check`, ruleset de tags |
| ✅ | Formatação, lint, tipos e cobertura ≥ 75% (≥ 85% em produção) | `ci-ok` |
| 🔐 | Nenhum segredo nem número de cartão no Git, bloqueio sempre ativo | hook `pre-commit`, `ci-ok` |
| 🗂️ | Templates de issue e de PR | formulários de issue, `pr-template` |
| 💻 | Código 100% em inglês | `standards` |
| ☁️ | AWS ou Azure com IaC; VPS só para baixa criticidade | `standards`, `infra` |
| 🗃️ | Banco via ORM | `standards` |

## Guias

| Guia | Assunto |
| --- | --- |
| [Branches e releases](https://github.com/deltapag/.github/blob/prod/docs/branches-e-releases.md) | Trunks, fluxo de merge, promoção, hotfix e tags |
| [Commits e gitmoji](https://github.com/deltapag/.github/blob/prod/docs/commits-gitmoji.md) | Formato do commit e efeito na versão |
| [Cards do Jira](https://github.com/deltapag/.github/blob/prod/docs/jira-cards.md) | Tipo de card, modelos e comentários |
| [Jira e o pull request](https://github.com/deltapag/.github/blob/prod/docs/jira.md) | Chave na branch e no PR |
| [Code review](https://github.com/deltapag/.github/blob/prod/docs/code-review.md) | O que revisar, severidade e veredito |
| [Templates e labels](https://github.com/deltapag/.github/blob/prod/docs/templates-e-labels.md) | Formulários de issue, templates de PR e labels |
| [Padrão de README e de docs](https://github.com/deltapag/.github/blob/prod/docs/readme-padrao.md) | Estrutura do README e da pasta `docs/` |
| [Nome de repositório](https://github.com/deltapag/.github/blob/prod/docs/nome-de-repositorio.md) | Formato do nome e custom properties |
| [Governança](https://github.com/deltapag/.github/blob/prod/docs/governanca.md) | Rulesets e configuração de repositório |
| [Segredos](https://github.com/deltapag/.github/blob/prod/docs/compartilhamento-de-segredos.md) | Como compartilhar e o que fazer num vazamento |
| [Acessos](https://github.com/deltapag/.github/blob/prod/docs/acessos.md) | Níveis de acesso no GitHub e na AWS, JIT e break-glass |
| [Classificação de dados](https://github.com/deltapag/.github/blob/prod/docs/classificacao-de-dados.md) | Classes de dado, onde cada uma pode estar e retenção |
| [Vulnerabilidades e dependências](https://github.com/deltapag/.github/blob/prod/docs/vulnerabilidades-e-dependencias.md) | Prazos de correção, aceite de risco e licenças |
| [Incidentes e postmortem](https://github.com/deltapag/.github/blob/prod/docs/incidentes.md) | Severidade, papéis, fluxo e postmortem |
| [Observabilidade](https://github.com/deltapag/.github/blob/prod/docs/observabilidade.md) | Log, métrica, trace, SLO e alerta |
| [Padrão de API](https://github.com/deltapag/.github/blob/prod/docs/padrao-de-api.md) | Contrato, erro, idempotência e depreciação |
| [Ciclo de vida de repositório](https://github.com/deltapag/.github/blob/prod/docs/ciclo-de-vida-de-repositorio.md) | Criar, entrar em produção, renomear e arquivar |
| [Decisões da organização](https://github.com/deltapag/.github/blob/prod/docs/adr/README.md) | Por que os padrões são como são (ADR) |

## 🌳 Branches

| Branch | Nasce de | PR para | Merge |
| --- | --- | --- | --- |
| `feat/`, `fix/`, `chore/` | `sandbox` | `sandbox` | squash |
| `hotfix/` | `prod` | `prod` | squash, depois back-merge `prod` → `sandbox` com merge commit |
| `sandbox` (promoção) | — | `prod` | merge commit |

- A chave do card é recomendada logo depois do prefixo: `feat/ABC-123-short-slug`. Sem card, `chore/update-deps` também vale.
- O GitHub sugere `prod` ao abrir o PR. Mude o destino para `sandbox` no trabalho do dia a dia.
- Não use `main`, `release/`, `feature/`, `bugfix/` nem prefixo de ferramenta de IA (`ai/`, `claude/`, `codex/`, `copilot/`, `cursor/`…). A branch diz o que muda, não quem escreveu.

## 😜 Commits

```text
<gitmoji> [(escopo)]: <assunto no imperativo>
```

Assunto em português ou inglês, inicial minúscula, até 72 caracteres, sem ponto final. Corpo em português. `💥` é major, `✨` é minor, o resto é patch. Não use `✨ feat:`.

Commit e PR **não** dizem que foram feitos com ou por IA: nada de `Co-Authored-By: Claude/Copilot…` nem "🤖 Generated with…". O autor é a pessoa responsável pela mudança. O uso de IA é declarado só na seção 🤖 do template de PR, que não entra no histórico.

## 🔀 Pull requests

- O título é o assunto do commit, no mesmo formato. Ele vira o commit do squash ou a mensagem do merge commit.
- O template entra pelo prefixo da branch. Seção e item sem `(opcional)` são obrigatórios.
- Aprovações exigidas, por plano: **Team** (organização): 1 review em `prod` e em `sandbox`, sem code owner nem aprovação depois do último push. **Free/Team-Pro** (por repositório): `prod` pede 1 aprovação, com code owners e aprovação depois do último push; `sandbox` pede 0. **Enterprise**: `prod` em produção pede 1 (com code owners e aprovação depois do último push), pré-produção e `sandbox` pedem 0; 2 aprovações só em repositório com `pci_dss=true` (ruleset 09). Detalhes em [governança](https://github.com/deltapag/.github/blob/prod/docs/governanca.md). Não faça merge com check vermelho nem force-push em `prod` ou `sandbox`.
- Agente não faz commit, merge nem tag em `prod` ou `sandbox`. Quem faz merge é uma pessoa.

| Check | Valida |
| --- | --- |
| `ci-ok` | formatação, lint, testes, cobertura e o job de segurança |
| `conventions` (ou `pr-conventions` do `ci-workflows`) | branch, destino, título, commits e atribuição de IA |
| `release-check` | versão que o merge vai publicar, em PR para `prod` |
| `pr-template` | seções obrigatórias do template |
| `standards` | código em inglês e políticas de infra, banco e idioma |

## ✅ Qualidade e cobertura

| Destino | Cobertura mínima de linhas | Variável |
| --- | --- | --- |
| `sandbox` e branches de trabalho | 75% | `COVERAGE_MIN` |
| `prod` | 85% | `COVERAGE_MIN_PROD` |

Enquanto `IN_PRODUCTION` for `false`, o `ci-ok` só avisa, exceto o job de segurança (gitleaks e busca de número de cartão), que reprova sempre. Ao entrar em produção, `IN_PRODUCTION=true` faz tudo bloquear.

## 💻 Idiomas

| O quê | Idioma |
| --- | --- |
| Código: variáveis, funções, classes, arquivos, tabelas, colunas | inglês, sempre |
| Texto para pessoas: comentários, docs, README, commits, PRs, issues | português (ou inglês) |
| Texto para IA: `AGENTS.md`, `CLAUDE.md`, `.claude/**`, skills, prompts | inglês |

Termos de domínio sem tradução (Pix, boleto, CNPJ, CPF, NSU…) são liberados. O check `standards` olha só as linhas adicionadas: legado em português não trava, mas não cresce.

## ☁️ Infra

| Criticidade | Exemplos | Onde pode rodar |
| --- | --- | --- |
| `high` | pagamentos, escopo PCI DSS, dados pessoais | AWS ou Azure, serviços gerenciados |
| `medium` | APIs internas, backoffice, integrações | AWS ou Azure |
| `low` | landing pages, ferramentas internas pequenas, POCs | AWS, Azure ou VPS com revisão de segurança mensal |

- Deploy autentica na nuvem por OIDC. Nunca chave de acesso fixa em segredo.
- Infra em `infra/`, com Terraform ou AWS CDK. Nada criado à mão no console.
- Outra nuvem ou plataforma só com ADR.
- Mudança de infra declara o ambiente afetado (pelo nome, sem publicar id de conta), o custo estimado, o que é reversível e o rollback.

## 🗃️ Banco de dados

Priorize ORM: Prisma ou Drizzle no Node, SQLAlchemy 2 com Alembic no Python, drift no Flutter. Banco sem ORM só com ADR. SQL cru só em caso medido e sempre parametrizado. Migração é revisada e reversível.

## 🔐 Segredos e dados

Não commite `.env` real nem segredo. Não cole dado de cliente, de cartão nem credencial em issue, PR, card ou log. Impacto de LGPD e PCI DSS é considerado em toda mudança que toca dado pessoal ou de pagamento ([Classificação de dados](https://github.com/deltapag/.github/blob/prod/docs/classificacao-de-dados.md)). Valor de segredo de `prod` não passa por pessoa: só a role de runtime lê ([Acessos](https://github.com/deltapag/.github/blob/prod/docs/acessos.md)). O caminho para vulnerabilidade está no [SECURITY.md](https://github.com/deltapag/.github/blob/prod/SECURITY.md).

## 🤖 Agentes de IA

- `AGENTS.md`, em inglês e enxuto, é a regra do repositório para qualquer agente. `CLAUDE.md` importa ele, porque o Claude Code não lê o `AGENTS.md` sozinho. O `ai-setup` mantém esse import e acrescenta, num bloco próprio do `CLAUDE.md`, os imports das regras que instala em `.claude/`. As regras que valem para todo repositório podem vir da suíte global, em `~/.claude`.
- A atribuição do agente fica desligada em `.claude/settings.json`, coerente com a regra de commit.
- Agente segue as mesmas regras de branch, commit e PR. Skills e regras que o time criar ficam em inglês.
