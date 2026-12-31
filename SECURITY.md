# Política de segurança

Reporte uma vulnerabilidade em particular. Não abra issue pública, não comente em pull request e não envie detalhe explorável por chat.

## Como reportar

No repositório afetado, abra a aba Security e use **Report a vulnerability**. Esse é o reporte privado do GitHub (Security Advisories). O reporte fica visível para quem mantém o repositório, não para o público.

Não descreva a vulnerabilidade neste arquivo nem numa issue. Se o reporte privado do GitHub não estiver disponível no repositório, use o canal `<definir canal>`. Não invente e-mail nem telefone.

## Prazos

| Etapa | Prazo |
| --- | --- |
| Confirmação de recebimento | até 2 dias úteis |
| Avaliação inicial e severidade | até 5 dias úteis |
| Correção ou mitigação | pela severidade: crítica em até 7 dias em `prod` ou em fluxo de pagamento (15 dias nos demais), alta em até 30, média em até 90 |

Os prazos de correção e a forma de aceitar um risco estão em [Vulnerabilidades e dependências](https://github.com/deltapag/.github/blob/prod/docs/vulnerabilidades-e-dependencias.md). A correção sai por `hotfix/` quando a severidade pede, e o aviso é publicado no Security Advisory quando a versão corrigida chega a produção.

## Escopo

Entra no escopo o código e a configuração dos repositórios da organização `deltapag` no GitHub que adotam esta política.

Não entra no escopo:

- engenharia social e acesso físico
- negação de serviço
- serviço de terceiro que o grupo não opera
- relato sem descrição reproduzível

Não envie dado de cliente, credencial, dump ou dado de cartão. Se o achado depender disso, descreva o tipo de dado sem colar o conteúdo.
