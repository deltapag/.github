<!-- pr-template:default -->
## 🔀 Escolha o template do seu PR

> 🤖 **Não precisa fazer nada:** ao abrir o PR, o template certo entra pelo prefixo da branch.
> Para escolher agora, troque para a aba **Preview** e clique numa opção:

| | Branch | Destino | Template | Label |
| --- | --- | --- | --- | --- |
| ✨ | `feat/…` | `sandbox` | [Feature](?expand=1&template=feature.md) | `✨ feature` |
| 🐛 | `fix/…` | `sandbox` | [Bugfix](?expand=1&template=bugfix.md) | `🐛 bug` |
| 🔧 | `chore/…` | `sandbox` | [Chore](?expand=1&template=chore.md) | `🔧 chore` |
| 🚑️ | `hotfix/…`, a partir de `prod` | `prod` | [Hotfix](?expand=1&template=hotfix.md) | `🚑️ hotfix` |
| 🚀 | `sandbox` | `prod` | [Promoção](?expand=1&template=release.md) | `🚀 release/prod` |
| 🔀 | outro prefixo | `sandbox` | [Outros](?expand=1&template=other.md) | `🔀 outros` |

> 🚑️ **Só `sandbox` e `hotfix/` entram em `prod`.** Depois do hotfix, abra o back-merge `prod` → `sandbox`, com merge commit.

> 🔀 **Título do PR** = mensagem do commit do squash, no padrão [gitmoji](https://gitmoji.dev/specification):
> `<gitmoji> [(escopo)]: <assunto no imperativo>`, em português ou inglês. Exemplo: `🐛 (checkout): corrige arredondamento`. Não use `🐛 fix:`.

> 🎫 **Jira:** a chave é obrigatória na branch (`feat/ABC-123-short-slug`) ou no corpo (`Card Jira: ABC-123`), exceto na promoção e no back-merge. O título não leva a chave.

> 🌳 **Destino:** o GitHub sugere `prod`. PR de `feat/`, `fix/` e `chore/` vai para `sandbox`, por squash. A promoção `sandbox` → `prod` é merge commit.

> ✅ **Obrigatório:** seção ou item sem `(opcional)` no fim. Os com `(opcional)` podem ser apagados ou ficar desmarcados.
