<picture>
  <source media="(prefers-color-scheme: dark)" srcset="https://github.com/deltapag/.github/raw/prod/profile/assets/banner-dark.svg">
  <img src="https://github.com/deltapag/.github/raw/prod/profile/assets/banner.svg" alt="+Delta. Mais que uma maquininha." width="1280" height="400">
</picture>

# +Delta

Mais que uma maquininha.

A +Delta (Mais Delta) é o centro operacional do Grupo Delta. No site público, a marca descreve recebimento presencial, split de pagamento e tecnologia para conectar a operação. A organização no GitHub conserva o nome `deltapag`.

## Quem somos

Esta organização publica o padrão de engenharia do grupo. O repositório `.github` é público de propósito: ele leva o texto que o GitHub herda nos outros repositórios e não leva segredo, dado de cliente nem procedimento sensível.

O trabalho do dia a dia fica em repositórios da organização. Aqui ficam as regras comuns de contribuição, segurança e release.

## Empresas do grupo

Cada empresa abaixo tem uma linha sobre a atividade pública.

| Empresa | Atuação |
| --- | --- |
| [Zoov](https://zoov.com.br) | Pagamentos digitais. |
| [Cobre Fácil](https://www.cobrefacil.com.br) | Cobrança e assinaturas digitais. |
| Akimais Saúde | Telemedicina B2B. |
| Alquimeat | Restaurante. |

## Como trabalhamos

`prod` é produção e o branch padrão. `sandbox` é teste e staging. A branch de trabalho abre pull request para `sandbox` e entra com review. A ida para produção é outro pull request, de `sandbox` para `prod`. Correção urgente sai de `prod` numa branch `hotfix/` e volta para `sandbox` pelo back-merge.

O assunto do commit usa gitmoji, no imperativo, em português ou inglês. O código fica em inglês; comentário, documentação e texto para pessoas podem ser em português. Cada ambiente recebe a própria tag de release.

Segredo não entra no código, e valor de segredo de produção não passa por pessoa. Cada pessoa usa a própria credencial, no menor privilégio, e acesso de escrita em produção é temporário e aprovado.

As stacks, em linhas gerais, são TypeScript (Next.js e NestJS), Python (FastAPI), Flutter, Terraform, Docker e AWS.

Guias deste repositório:

- [Branches e releases](https://github.com/deltapag/.github/blob/prod/docs/branches-e-releases.md)
- [Commits e gitmoji](https://github.com/deltapag/.github/blob/prod/docs/commits-gitmoji.md)
- [Compartilhamento de segredos](https://github.com/deltapag/.github/blob/prod/docs/compartilhamento-de-segredos.md)
- [Cards do Jira](https://github.com/deltapag/.github/blob/prod/docs/jira-cards.md)
- [Jira e o pull request](https://github.com/deltapag/.github/blob/prod/docs/jira.md)
- [Code review](https://github.com/deltapag/.github/blob/prod/docs/code-review.md)
- [Nome de repositório](https://github.com/deltapag/.github/blob/prod/docs/nome-de-repositorio.md)
- [Governança](https://github.com/deltapag/.github/blob/prod/docs/governanca.md)
- [Padrão de README e de docs](https://github.com/deltapag/.github/blob/prod/docs/readme-padrao.md)
- [Templates e labels](https://github.com/deltapag/.github/blob/prod/docs/templates-e-labels.md)
- [Acessos](https://github.com/deltapag/.github/blob/prod/docs/acessos.md)
- [Classificação de dados](https://github.com/deltapag/.github/blob/prod/docs/classificacao-de-dados.md)
- [Vulnerabilidades e dependências](https://github.com/deltapag/.github/blob/prod/docs/vulnerabilidades-e-dependencias.md)
- [Incidentes e postmortem](https://github.com/deltapag/.github/blob/prod/docs/incidentes.md)
- [Observabilidade](https://github.com/deltapag/.github/blob/prod/docs/observabilidade.md)
- [Padrão de API](https://github.com/deltapag/.github/blob/prod/docs/padrao-de-api.md)
- [Ciclo de vida de repositório](https://github.com/deltapag/.github/blob/prod/docs/ciclo-de-vida-de-repositorio.md)
- [Decisões da organização](https://github.com/deltapag/.github/blob/prod/docs/adr/README.md)

## Segurança

Reporte uma vulnerabilidade em particular. No repositório afetado, abra a aba Security e use **Report a vulnerability**. O relato fica visível para quem mantém o repositório.

Não abra issue pública, não comente o achado em pull request e não envie detalhe explorável por chat.

A política está em [SECURITY.md](https://github.com/deltapag/.github/blob/prod/SECURITY.md). O canal publicado nesse arquivo é o reporte privado do GitHub.

## Trabalhe conosco

O contato público da marca está no site oficial, na página [Fale com a +Delta](https://www.maisdelta.com.br/contato).

## Contato

- [maisdelta.com.br](https://www.maisdelta.com.br)
- [Fale com a +Delta](https://www.maisdelta.com.br/contato)
- [github.com/deltapag](https://github.com/deltapag)

---

+Delta · Mais Delta · organização [`deltapag`](https://github.com/deltapag)

[Como contribuir](https://github.com/deltapag/.github/blob/prod/CONTRIBUTING.md) · [Código de conduta](https://github.com/deltapag/.github/blob/prod/CODE_OF_CONDUCT.md) · [Segurança](https://github.com/deltapag/.github/blob/prod/SECURITY.md)

© 2026 +Delta.
