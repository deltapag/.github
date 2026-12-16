<!-- pr-template:default -->
## 🔀 Escolha o template do seu PR

> 🤖 **Não precisa fazer nada:** ao abrir o PR, o template certo entra pelo prefixo da branch.
> Para escolher agora, troque para a aba **Preview** e clique numa opção:

| | Branch | Template | Label |
| --- | --- | --- | --- |
| ✨ | `feat/…` | [Feature](?expand=1&template=feature.md) | `✨ feature` |
| 🐛 | `fix/…` | [Bugfix](?expand=1&template=bugfix.md) | `🐛 bug` |
| 🚑️ | `fix/…` urgente em produção | [Hotfix](?expand=1&template=hotfix.md) | `🚑️ hotfix` |
| 🔧 | `chore/…` | [Chore](?expand=1&template=chore.md) | `🔧 chore` |
| 🚀 | `sandbox` → `prod` | [Promoção](?expand=1&template=release.md) | `🚀 release/prod` |
| 🔀 | outro prefixo | [Outros](?expand=1&template=other.md) | `🔀 outros` |

> 🚑️ **Hotfix** não tem branch própria: use `fix/` e não apague o marcador `pr-template:hotfix` da primeira linha.

> 🔀 **Título do PR** = mensagem do commit do squash, no padrão [gitmoji](https://gitmoji.dev/specification):
> `<gitmoji> [(escopo)]: <assunto no imperativo, em inglês>`. Exemplo: `🐛 (checkout): fix tax rounding`. Não use `🐛 fix:`.

> 🎫 **Jira:** a chave vai na branch (`feat/ABC-123-short-slug`) e no corpo (`Card Jira: ABC-123`). O título não leva a chave.

> 🌳 **Destino:** PR de trabalho entra em `sandbox` por squash. O GitHub sugere `prod`: reaponte para `sandbox`. A promoção `sandbox` → `prod` é merge commit.

> ⭐ **Obrigatório:** seção ou item com ⭐. Seção ou item com `(opcional)` no fim pode ser apagado ou ficar desmarcado.
