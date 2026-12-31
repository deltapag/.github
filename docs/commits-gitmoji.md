# Commits e gitmoji

O assunto do commit segue este formato, em português ou inglês:

```text
<gitmoji> [(escopo)]: <assunto no imperativo>
```

O corpo, quando existe, fica em português e separado do assunto por uma linha em branco.

## Regras do assunto

- Português ou inglês, modo imperativo, começando com letra minúscula (acento vale: `é`, `ç`).
- No máximo 72 caracteres. A contagem é só do assunto, depois de `:` e do espaço.
- Sem ponto final.
- O escopo é opcional, minúsculo, entre parênteses: `(org)`, `(ci)`, `(billing)`.
- Não use o formato `<emoji> <tipo>:`. `✨ feat:` e `🐛 fix:` são inválidos.

O título do pull request de trabalho é o assunto do squash. Ele usa o mesmo formato. O corpo do commit do squash vem das mensagens dos commits da branch (`squash_merge_commit_message=COMMIT_MESSAGES`, definido por `governance/common/repo.sh`), não da descrição do pull request. A descrição do PR, em português, fica só no PR.

## Versão

O gitmoji do assunto define o SemVer que `release.yml` publica. O modelo de tag está em [branches e releases](branches-e-releases.md).

| Gitmoji | Efeito na versão |
| --- | --- |
| 💥 | major |
| ✨ | minor |
| qualquer outro | patch |

`💥` e `✨` são escolha deliberada. Um commit de documentação não leva `✨`.

## Exemplos

```text
📝 (org): adiciona template de pull request
✨ (billing): add invoice export
💥 (api): remove endpoint legado de cobrança
🐛 (checkout): corrige arredondamento de imposto
🚑️ (checkout): impede cobrança duplicada
```

Inválidos:

```text
✨ feat: adiciona exportação de fatura
🐛 fix: fix tax rounding
📝 (org): Adiciona template de pull request.
```

## Agentes de IA

A base rule `git-commits` e a skill `emojicommit` do `ai-setup` seguem este mesmo formato: `<gitmoji> [(escopo)]: <assunto>`, em português ou inglês. Use o gitmoji da [especificação](https://gitmoji.dev), com o seletor de variação quando ele existe (`🔒️`, `🚑️`, `⚡️`). Agente não faz commit em `prod` nem em `sandbox`: só prepara o stage e quem commita é uma pessoa.

Não coloque atribuição de ferramenta no commit: sem `Co-authored-by` gerado por assistente, sem `Generated with` e sem trailer de IA.

## Como validar no repositório

O mesmo critério vale no hook local e no CI. Não estenda `@commitlint/config-conventional`: esse preset espera `tipo(escopo): assunto` e aceitaria o formato proibido.

### Node, commitlint e Husky

`commitlint.config.js`:

```js
module.exports = {
  parserPreset: {
    parserOpts: {
      headerPattern:
        /^(\p{Extended_Pictographic}\uFE0F?)(?: \(([a-z0-9._/-]+)\))?: (\p{Ll}.{0,71})$/u,
      headerCorrespondence: ["type", "scope", "subject"],
    },
  },
  rules: {
    "type-empty": [2, "never"],
    "subject-empty": [2, "never"],
    "subject-full-stop": [2, "never"],
    "subject-max-length": [2, "always", 72],
  },
};
```

O `headerPattern` rejeita `✨ feat: ...` porque, depois do gitmoji, só aceita um escopo entre parênteses ou os dois-pontos.

Husky 9:

```sh
npm install --save-dev husky @commitlint/cli
npx husky init
echo "npx --no -- commitlint --edit \$1" > .husky/commit-msg
```

### Python, Flutter e Terraform

Use o mesmo script no pre-commit ou no lefthook. `pre-commit install` sozinho não instala o hook `commit-msg`.

`.pre-commit-config.yaml`:

```yaml
default_install_hook_types: [pre-commit, commit-msg]
repos:
  - repo: local
    hooks:
      - id: gitmoji-commit
        name: Validar assunto gitmoji
        language: script
        entry: scripts/check-gitmoji-commit.sh
        stages: [commit-msg]
        always_run: true
```

`lefthook.yml`:

```yaml
commit-msg:
  commands:
    gitmoji:
      run: bash scripts/check-gitmoji-commit.sh {1}
```

`scripts/check-gitmoji-commit.sh`:

```bash
#!/usr/bin/env bash
set -euo pipefail
python3 - "$1" <<'PY'
import re
import sys

path = sys.argv[1]
header = ""
for line in open(path, encoding="utf-8"):
    if line.startswith("#"):
        continue
    header = line.rstrip("\n")
    break

forbidden = re.compile(r"^\S+ [A-Za-z][A-Za-z0-9]*:")
pattern = re.compile(
    r"^(?:[^\x00-\x7F]+)(?: \([a-z0-9._/-]+\))?: (?P<subject>[a-zà-öø-ÿ].*)$"
)

if not header:
    sys.exit("Mensagem de commit vazia.")
if forbidden.match(header):
    sys.exit(
        "Não use '<emoji> <tipo>:'. "
        "Use '<gitmoji> [(escopo)]: <assunto>'."
    )
match = pattern.match(header)
if match is None:
    sys.exit(
        "Assunto fora do formato: gitmoji, escopo opcional, "
        "': ', imperativo com inicial minúscula."
    )
subject = match.group("subject")
if subject.endswith("."):
    sys.exit("O assunto não termina com ponto.")
if len(subject) > 72:
    sys.exit(f"Assunto com {len(subject)} caracteres. O máximo é 72.")
PY
```

## No CI

Os modelos em `workflow-templates/` chamam o workflow reutilizável no job `pr-conventions`, em pull request para `prod` e para `sandbox`. A referência `@prod` é provisória: fixe numa tag de release ou num SHA quando existir uma versão publicada.

O GitHub abre o pull request contra o branch padrão, que é `prod`. Num PR de `feat/`, `fix/` ou `chore/`, mude o destino para `sandbox` na abertura. Se o destino continuar `prod`, `pr-conventions` falha. O PR de promoção `sandbox` → `prod` é outro fluxo, descrito em [branches e releases](branches-e-releases.md).

```yaml
jobs:
  pr-conventions:
    permissions:
      contents: read
    uses: deltapag/ci-workflows/.github/workflows/pr-conventions.yml@prod
```

Não use `pull_request_target`.
