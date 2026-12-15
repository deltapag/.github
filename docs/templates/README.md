# Modelos por repositório

Estes arquivos não estão ativos. `CODEOWNERS` e `dependabot.yml` só valem no caminho que o GitHub lê (`.github/` ou, no caso de `CODEOWNERS`, também a raiz e `docs/CODEOWNERS`). Este diretório não é nenhum desses caminhos.

`labels.yml` é um catálogo. Este pull request não cria label na organização nem em repositório nenhum.

O branch padrão dos repositórios de produto é `prod`. O pull request de trabalho mira `sandbox`. Dependabot, no modelo abaixo, também mira `sandbox`. Se um PR de dependência abrir contra `prod`, `pr-conventions` falha e o destino precisa ser reapontado.

## CODEOWNERS

Copie `CODEOWNERS` para `.github/CODEOWNERS` do repositório de destino e troque `@deltapag/devops` pelo time real. Um time que não existe trava o review.

## dependabot.yml

Copie para `.github/dependabot.yml` e ajuste o `directory` de cada ecossistema. O arquivo pede atualização semanal de npm, pip e GitHub Actions, com as atualizações de cada ecossistema agrupadas num pull request só. O `target-branch` é `sandbox`.

## labels.yml

O catálogo separa tipo, prioridade, área e status. A cor é o hexadecimal de seis dígitos que a API de labels aceita. Aplicar o catálogo é um passo posterior, fora deste repositório.

## README.template.md

Esqueleto do `README.md` de produto. Copie para a raiz do repositório de destino e troque os placeholders. Os títulos de nível 2 são fixos: o check de CI procura essa grafia, nesta ordem. O guia está em [padrão de README](../readme-padrao.md). O GitHub não aplica este arquivo sozinho.
