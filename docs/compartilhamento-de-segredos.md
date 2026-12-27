# Compartilhamento de segredos

Segredo não trafega em chat, e-mail, issue ou pull request. O Git guarda referência, não valor. Nenhum exemplo deste documento é uma credencial real.

> [!IMPORTANT]
> **Valor de segredo de `prod` não circula entre pessoas, nem pelo cofre.** Só a role de runtime da aplicação lê. Quem precisa trabalhar em `prod` usa a própria credencial SSO, no nível e no JIT de [Acessos](acessos.md). Este guia vale para `dev`, `sandbox` e para o que não mora na AWS.

## Entre pessoas

Cada time ou projeto tem um cofre compartilhado no 1Password. A pessoa recebe acesso ao cofre. Ela não recebe o valor colado em outro canal.

O arquivo versionado, no estilo de um `.env.example`, guarda só a secret reference:

```text
DB_PASSWORD=op://<vault>/<item>/<field>
```

`op run` lê esse arquivo e coloca o valor no ambiente do processo. O valor não é gravado no disco:

```sh
op run --env-file=./.env.op -- <comando>
```

`op inject` é outro formato. A referência fica entre chaves duplas, e a saída é um arquivo local que não entra no Git:

```text
password: {{ op://<vault>/<item>/<field> }}
```

```sh
op inject --in-file config.yml.tpl --out-file config.yml
```

Não misture os dois formatos. `op run --env-file` não resolve `{{ op://... }}`. O `.env` gerado fica fora do commit. O template com `op://` pode ser commitado.

## Em runtime

A aplicação lê o segredo com a role IAM da workload. No CI, a role é assumida por OIDC. Não há chave de acesso de longa duração no repositório nem em secret de Actions para esse fim.

O valor em si fica em um destes serviços, sempre com KMS:

- SSM Parameter Store, tipo `SecureString`, para parâmetro simples.
- Secrets Manager, para segredo com rotação gerenciada, JSON ou integração nativa (por exemplo, banco).

## Quando usar cada um

| Situação | Onde | Por quê |
| --- | --- | --- |
| Segredo compartilhado entre pessoas, fora de `prod` | 1Password, cofre do time ou do projeto | Acesso por pessoa, sem valor no Git |
| Segredo de serviço na AWS | SSM, pela CLI de segredos do `plataforma-acesso-infra`, com o SSO da pessoa | Ninguém recebe o valor; o nome segue `/{env}/{dominio}/{servico}/{secret\|config}/{nome}` |
| Segredo de `prod` | Só a role de runtime lê | Nenhuma pessoa vê o valor |
| Rodar o app na máquina local | `op run --env-file` ou `op inject` | O arquivo versionado só tem a referência |
| Parâmetro simples de runtime | SSM Parameter Store `SecureString` com KMS | A aplicação lê com a role IAM |
| Rotação gerenciada, JSON ou integração de serviço | Secrets Manager com KMS | Rotação e formato composto |
| CI | OIDC para a role que lê SSM ou Secrets Manager | Sem chave de longa duração |

## Rotação e vazamento

Rotacione ou revogue o valor primeiro, em todo lugar onde ele ainda autentica. Só depois apague a cópia do histórico Git, de logs, issues, pull requests, chat e artefatos de CI.

Confirme que o valor antigo falha. Registre o incidente no canal privado, sem repetir o segredo. Colar o valor de novo para "mostrar o vazamento" amplia o vazamento.
