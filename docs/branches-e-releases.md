# Branches e releases

`prod` é produção e o branch padrão do repositório. `sandbox` é o tronco de teste e staging. Não há branch `main` neste modelo.

```mermaid
flowchart TD
  dev["feat/ fix/ chore/ criadas a partir de sandbox"]
  hot["hotfix/ criada a partir de prod"]
  sb["sandbox: teste e staging"]
  prd["prod: produção e branch padrão"]
  pre["pré-release vX.Y.Z-sandbox.N"]
  rel["release vX.Y.Z"]

  dev -->|"pull request, squash"| sb
  sb -->|"pull request, merge commit"| prd
  hot -->|"pull request, squash"| prd
  prd -->|"back-merge, merge commit"| sb
  sb -->|"push, release.yml"| pre
  prd -->|"push, release.yml"| rel
```

## Regras

- Branch de trabalho só com `feat/`, `fix/` ou `chore/`. Exemplo: `feat/ABC-123-short-slug`. A chave do card é obrigatória na branch ou no corpo do PR (exceto promoção e back-merge). Ela nasce de `sandbox`.
- Correção urgente de produção usa `hotfix/`, criada a partir de `prod`. Exemplo: `hotfix/ABC-123-short-slug`. O PR vai para `prod`, por squash.
- O pull request de trabalho entra em `sandbox` por squash. O título do PR é o assunto gitmoji e vira o commit do squash.
- Ao abrir o PR, o GitHub sugere `prod`, porque `prod` é o branch padrão. Mude o destino para `sandbox` nessa hora. Se o PR de `feat/`, `fix/` ou `chore/` continuar mirando `prod`, o check `pr-conventions` falha (nos repositórios com o harness do ai-setup, o mesmo check aparece como `conventions`).
- Promoção para produção é um pull request `sandbox` → `prod`, com merge commit, sem squash. O merge commit preserva os commits de `sandbox`, então `prod` e `sandbox` não divergem. Esse PR não é reapontado para `sandbox`.
- Só `sandbox` (promoção) e `hotfix/` abrem pull request para `prod`. Qualquer outra origem faz `pr-conventions` falhar.
- Depois do merge do hotfix, abra o back-merge: pull request `prod` → `sandbox`, com merge commit. Sem ele, a próxima promoção desfaz a correção ou gera conflito. O back-merge não precisa de chave Jira.
- Não existem `release/`, `feature/`, `bugfix/` nem `main`.
- Não use prefixo de ferramenta de IA (`ai/`, `claude/`, `codex/`, `copilot/`, `cursor/` e afins). Agente também usa `feat/`, `fix/` ou `chore/`, como na base rule de git do `ai-setup`.
- Só `hotfix/` nasce de `prod`. Bug sem urgência continua em `fix/`, pela `sandbox`.
- Agentes não fazem commit, merge nem tag em `prod` ou `sandbox`. Quem faz merge é uma pessoa. Quem cria a tag é o workflow de release, depois do merge.

## Release

Todo ambiente tem release. O merge em `sandbox` ou em `prod` dispara `deltapag/ci-workflows/.github/workflows/release.yml`.

| Destino do merge | Tag |
| --- | --- |
| `sandbox` | `vX.Y.Z-sandbox.N` |
| `prod` | `vX.Y.Z` |

`X.Y.Z` segue o SemVer do gitmoji dos commits publicados: `💥` sobe major, `✨` sobe minor, qualquer outro gitmoji sobe patch. `N` é o contador da pré-release gerado pelo workflow. Pessoas e agentes não criam essas tags.

O deploy lê a tag. Produção só faz deploy de uma release `vX.Y.Z`, sem sufixo `-sandbox`.

O modelo de workflow está em `workflow-templates/release.yml`. A referência `@prod` é provisória até existir uma tag de release ou um SHA publicado. O repositório `deltapag/ci-workflows` precisa ter `prod` como branch padrão para essa referência existir. Uma pessoa faz essa adoção. Este repositório não a executa.

## Ambientes

| Branch | Ambiente | Tag | Quem faz o merge |
| --- | --- | --- | --- |
| `prod` | Produção. É o branch padrão. | `vX.Y.Z` | Pessoa, no PR `sandbox` → `prod` (merge commit) ou `hotfix/` → `prod` (squash) |
| `sandbox` | Teste e staging | `vX.Y.Z-sandbox.N` | Pessoa, no PR da branch de trabalho (squash) ou no back-merge `prod` → `sandbox` (merge commit) |
| `feat/`, `fix/`, `chore/` | Desenvolvimento | nenhuma | Não recebe merge. Origem do PR para `sandbox` |
| `hotfix/` | Correção urgente | nenhuma | Não recebe merge. Origem do PR para `prod` |

Os rulesets que sustentam este modelo, e os comandos para renomear um branch antigo para `prod`, estão em [governança](governanca.md). Uma pessoa admin aplica; nenhum workflow daqui aplica.
