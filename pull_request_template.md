<!-- pr-template:default -->
## Escolha o template

Ao abrir o pull request, o template entra pelo prefixo da branch. Para escolher agora, abra Preview e use um link.

| Branch | Template | Label |
| --- | --- | --- |
| `feat/…` | [Feature](?expand=1&template=feature.md) | `✨ feature` |
| `fix/…` | [Bugfix](?expand=1&template=bugfix.md) | `🐛 bug` |
| `chore/…` | [Chore](?expand=1&template=chore.md) | `🔧 chore` |
| outro prefixo | [Outros](?expand=1&template=other.md) | `🔀 outros` |

Correção urgente não usa branch `hotfix/`. Na branch `fix/`, abra o template [Hotfix](?expand=1&template=hotfix.md) e não apague o marcador da primeira linha. A label é `🚑️ hotfix`.

Título: `<gitmoji> [(escopo)]: <assunto no imperativo, em inglês>`. Exemplo: `🐛 (checkout): fix tax rounding`. Não use `🐛 fix:`.

A branch leva a chave Jira, como `feat/DPDEV-123-short-slug`. O corpo leva `Card Jira: DPDEV-123`. O título não leva a chave.

O pull request de trabalho entra em `sandbox` por squash. Ao abrir, o GitHub sugere `prod`: reaponte para `sandbox`. A promoção é um pull request de `sandbox` para `prod`, com merge commit. Promoção não usa estes templates de trabalho.

Seção `## ` sem `(opcional)` no fim do título é obrigatória. Item `- [ ]` sem `(opcional)` no fim é obrigatório.
