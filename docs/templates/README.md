# Modelos por repositório

Estes arquivos não estão ativos. `CODEOWNERS` e `dependabot.yml` só valem no caminho que o GitHub lê (`.github/` ou, no caso de `CODEOWNERS`, também a raiz e `docs/CODEOWNERS`). Este diretório não é nenhum desses caminhos.

O `labels.yml` deste diretório é um catálogo antigo e não cria label. A lista canônica fica na raiz do repositório.

O branch padrão dos repositórios de produto é `prod`. O pull request de trabalho mira `sandbox`. Dependabot, no modelo abaixo, também mira `sandbox`. Se um PR de dependência abrir contra `prod`, `pr-conventions` falha e o destino precisa ser reapontado.

## CODEOWNERS

Copie `CODEOWNERS` para `.github/CODEOWNERS` do repositório de destino e troque `@deltapag/devops` pelo time real. Um time que não existe trava o review.

## dependabot.yml

Copie para `.github/dependabot.yml` e ajuste o `directory` de cada ecossistema. O arquivo pede atualização semanal de npm, pip e GitHub Actions, com as atualizações de cada ecossistema agrupadas num pull request só. O `target-branch` é `sandbox`.

## labels.yml

Catálogo antigo, separado em tipo, prioridade, área e status. Os formulários de issue e os templates de pull request não usam estes nomes. A lista canônica está em [`labels.yml`](../../labels.yml) e o guia em [templates e labels](../templates-e-labels.md). Nenhum dos dois arquivos cria label sozinho.

## README.template.md

Esqueleto do `README.md` de produto. Copie para a raiz do repositório de destino e troque os placeholders. Os oito títulos de nível 2 são linhas exatas: o check casa a linha inteira, sem emoji nessa linha. O guia está em [padrão de README e de docs](../readme-padrao.md). O GitHub não aplica este arquivo sozinho.

## docs/

Esqueleto da pasta `docs/` de produto. Copie o conteúdo de `docs/` deste diretório para `docs/` no repositório de destino. `api.md` é (opcional). O restante é obrigatório. O mesmo guia descreve a cópia.
