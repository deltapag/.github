# Ciclo de vida de repositório

Como um repositório nasce, entra em produção, muda de nome, é arquivado e, raramente, é apagado. Criar, arquivar, renomear, transferir e apagar são ações de owner da organização ([Acessos](acessos.md)). O time dono pede por card.

## 🌱 Criar

1. **Nome** no formato de [Nome de repositório](nome-de-repositorio.md). Produto novo entra antes na lista e no `governance/properties.json`.
2. **A partir de um template**, quando existe um para a stack (`template-aws-api`, `template-terraform` e os outros com prefixo `template-`). Sem template, o `quality-harness` do `ai-setup` instala o padrão.
3. **Privado** por padrão. Público só com motivo e sem nada da coluna "não em repositório público" de [Classificação de dados](classificacao-de-dados.md).
4. **Trunks e configuração:** `prod` como branch padrão, `sandbox` criado a partir dela, e `governance/common/repo.sh deltapag/REPO` ([Governança](governanca.md)).
5. **Custom properties:** `company`, `product`, `repo_type`, `domain`, `team`, `criticality`, `hosting` e `stack`, com `governance/common/set-repo.sh`. `in_production` começa `false`.
6. **Dono:** um time no `CODEOWNERS`, o mesmo da property `team`, com acesso pelo time, não por pessoa.
7. **README** no [padrão](readme-padrao.md), com a pasta `docs/`.

Um repositório sem dono, sem properties ou fora do padrão de nome é corrigido ou arquivado na revisão trimestral.

## 🚀 Entrar em produção

Antes do primeiro deploy em `prod`:

- [ ] `in_production=true` na property e `IN_PRODUCTION=true governance/common/repo.sh deltapag/REPO`; o ruleset de `prod` e a cobertura de 85% passam a valer.
- [ ] `pci_dss=true` se o sistema toca dado de cartão.
- [ ] `docs/seguranca-e-dados.md` com a classe do dado e a retenção.
- [ ] `docs/runbook.md` com os alertas e a escalação; `docs/deploy.md` com o rollback.
- [ ] SLO das jornadas críticas e alertas com dono ([Observabilidade](observabilidade.md)).
- [ ] Segredos no SSM com o nome e as tags de [Acessos](acessos.md#segredos-no-ssm); a role de runtime é a única que lê o de `prod`.
- [ ] Deploy por OIDC, sem access key, com o environment `production` aceitando só tag `vX.Y.Z`.

## 🧪 POC e fork

| Prefixo | Regra |
| --- | --- |
| `poc-` | Vida máxima de 90 dias. No fim, vira produto (renomeia e segue "Criar") ou é arquivado. Nunca vai para `prod`. |
| `fork-` | Fork de projeto externo. O README diz por que existe, de onde veio e como acompanha o original. Mudança que serve ao original volta como PR para ele. |
| `template-` | Ponto de partida de repositório. Marcado como template no GitHub. Muda pelo fluxo normal de PR. |

## ✏️ Renomear

O GitHub redireciona o nome antigo, mas várias coisas não seguem o redirecionamento. Antes de renomear:

- [ ] **OIDC na AWS:** a trust policy da role de CI cita `repo:deltapag/<nome>`. Renomear sem atualizar quebra o deploy. Atualize a role antes, aceitando os dois nomes durante a troca.
- [ ] Workflows de outros repositórios que chamam este por nome (`uses: deltapag/<nome>/...`).
- [ ] Badges, links no README, no Jira e na documentação.
- [ ] Pacotes publicados (npm privado, registry de container) e `repository` nos manifestos.
- [ ] Clones locais: `git remote set-url origin git@github.com:deltapag/<novo>.git`.
- [ ] Custom properties e `CODEOWNERS` continuam valendo, mas confira.

Não reuse o nome antigo para outro repositório: o redirecionamento para de funcionar e quem ainda usa o nome antigo passa a falar com o repositório errado.

## 📦 Arquivar

Arquive quando:

- não teve commit nem deploy há 6 meses e ninguém justifica na revisão trimestral; ou
- o produto ou o serviço foi desligado; ou
- é `poc-` que passou de 90 dias.

Antes de arquivar:

- [ ] Nenhum serviço em produção depende dele. Se tem infraestrutura, ela foi destruída por IaC ou passou para outro repositório.
- [ ] Secrets e variáveis do repositório removidos. Roles OIDC que confiam nele, removidas ou restritas.
- [ ] Segredos de SSM do serviço apagados ou marcados para expirar.
- [ ] README com um aviso no topo: por que foi arquivado e o que o substitui.
- [ ] `in_production=false`.

Repositório arquivado fica só leitura e pode ser desarquivado por um owner.

## 🗑️ Apagar

Não se apaga repositório com histórico. Arquive.

A exceção é um repositório criado por engano, sem conteúdo útil, ou um arquivado há mais de 12 meses que comprovadamente não tem nada exigido por auditoria (código de sistema em escopo PCI ou que tratou dado pessoal fica arquivado). Apagar exige um owner e um card com o motivo.

## 🔀 Transferir

Transferir para outra organização do grupo (ou receber de uma) segue o mesmo checklist de renomear e o de [Acessos](acessos.md): times e permissões não vão junto e precisam ser refeitos no destino.

## Mais

- [Governança](governanca.md): scripts de properties, rulesets e configuração.
- [Nome de repositório](nome-de-repositorio.md)
