# Acessos: GitHub e AWS

Quem acessa o quê, por quanto tempo e com aprovação de quem. Os princípios são os mesmos nos dois lugares:

- **Cada pessoa usa a própria credencial.** Nada de usuário compartilhado, `.env` de produção passando de mão em mão ou token de outra pessoa.
- **Privilégio mínimo e fixo; o resto é temporário.** Acesso de escrita em produção e acesso de admin são concedidos por tempo limitado (JIT), com motivo e alerta.
- **Quem pede não aprova.** Toda concessão de nível ou de JIT tem uma segunda pessoa.
- **Ninguém lê valor de segredo de produção.** Só a role de runtime da aplicação lê.
- **Revisão periódica.** Acesso que ninguém justifica sai.

A implementação da parte AWS (Terraform, permission sets e CLI de segredos) fica em `deltapag/plataforma-acesso-infra`. Este guia é a regra; aquele repositório é a fonte da lista de pessoas por nível e do código. Nome de pessoa, id de conta e e-mail não entram aqui, porque este repositório é público.

## ☁️ AWS

### Ambientes

| Ambiente | Hoje | Destino |
| --- | --- | --- |
| `dev` | conta compartilhada | conta própria |
| `sandbox` (era test e alpha) | conta compartilhada | conta própria |
| `prod` (era beta) | conta compartilhada | conta própria |

Enquanto os três dividem uma conta (risco temporário aceito), a separação é feita por:

- tag obrigatória `env=dev|sandbox|prod` em todo recurso, usada nas permissões (ABAC);
- prefixo `/{env}/` no SSM e no S3;
- uma chave KMS (CMK) por ambiente; a de `prod` só decripta para as roles de runtime, cada uma limitada ao próprio prefixo;
- permission boundary obrigatória em toda role criada por dev;
- dev não muda a tag `env` de um recurso.

A migração para uma conta por ambiente move o que tem `env=prod`. O id da conta nunca fica fixo no código nem no Terraform: vem de configuração local (`empresa.yaml` ou `.env` sem segredo).

### Níveis

| Nível | `dev` | `sandbox` | `prod` |
| --- | --- | --- | --- |
| **N1** | total | só o projeto liberado, por até 30 dias | nada |
| **N2** | total | leitura em tudo; escrita por projeto, com permissão explícita e prazo | só leitura, e só por JIT aprovado |
| **N3** | total | total | leitura fixa; escrita só por JIT, com motivo e alerta |
| **N4** | escopo PCI, se surgir: só o responsável do projeto acessa | | |
| **Financeiro** | nada em recurso | nada em recurso | só faturamento e custo, veja abaixo |

- N3 são três pessoas, nomeadas no `plataforma-acesso-infra`. Só elas aprovam JIT e promoção de nível, e quem pede nunca aprova o próprio pedido.
- Ninguém lê valor de segredo de `prod`, em nenhum nível.
- O nível é da pessoa, não do projeto. Mudar de nível é um pedido aprovado por um N3, registrado em card.

### Permission sets (IAM Identity Center)

| Permission set | Dá | Para |
| --- | --- | --- |
| `Dev-Full` | tudo em recurso `env=dev` | N1, N2, N3 |
| `Sbx-Read` | leitura em `sandbox` | N2, N3 |
| `Sbx-Proj-{projeto}-Write` | escrita nos recursos do projeto em `sandbox`, com prazo | N1, N2 |
| `Sbx-Full` | tudo em `sandbox` | N3 |
| `Prod-Read` | leitura em `prod`, sem valor de segredo | N2 por JIT; N3 fixo |
| `Prod-Write` | escrita em `prod`, sem valor de segredo | N3 só por JIT |
| `Fin-Read` | faturamento, Cost Explorer, Budgets e relatórios de custo, só leitura | Financeiro, N3 |
| `Fin-Admin` | forma de pagamento, faturas, créditos e alertas de orçamento | Financeiro por JIT aprovado por um N3 |
| `BreakGlass` | emergência, veja abaixo | dois N3 juntos |

- `Fin-Read` e `Fin-Admin` não dão acesso a recurso nem a segredo, em nenhum ambiente. Quem é do financeiro e também desenvolve recebe os dois perfis separados.
- Guardrails ficam em `Deny` explícito no IAM. SCP é só a segunda camada, quando a conta é membro de uma Organization.
- Um humano fora do break-glass nunca usa `ecs:ExecuteCommand`, `ssm:StartSession`, `lambda:Update*` nem `iam:PassRole` de role de runtime de `prod`.

### JIT

| Regra | Valor |
| --- | --- |
| Duração da escrita em `prod` | 1 h, renovável |
| Fim do prazo | revogado sozinho |
| Alerta | na concessão e na revogação |
| Motivo | obrigatório, com card ou incidente |
| Aprovação | um N3 que não é quem pediu |

A ferramenta é configurável: AWS TEAM quando a conta é membro da Organization; JIT manual feito por outro N3, com alarme, quando é a conta de gerenciamento.

### Break-glass

- Exige dois N3 e dispara alerta para os três.
- O usuário IAM de emergência só tem console com MFA, nenhuma access key, e todo login dele gera alerta.
- Os `AdministratorAccess` fixos de hoje saem até o fim da fase 1. Sobra só o break-glass.
- Todo uso de break-glass vira incidente, com postmortem ([Incidentes](incidentes.md)).

### Segredos no SSM

- Nome: `/{env}/{dominio}/{servico}/{secret|config}/{nome}`.
- Tags obrigatórias: `env`, `owner`, `classificacao`, `rotacao` e `produto`.
- Rotação: todos os segredos de `prod` na fase 0, com os valores antigos revogados. Depois, a cada 90 dias em `prod` e 180 em `sandbox`.
- Alarme em todo `PutParameter` em `/prod/`, com nome, autor e motivo, nunca o valor.
- O bucket de state tem CMK e acesso restrito. As versões antigas do state entram no inventário de segredos.
- Exceção aceita: a chave criada no painel de um provedor externo é vista por quem cria, sempre um N3 em JIT, com alarme.

Nunca guardar segredo em:

- state de Terraform ou CDK (o IaC cria só nome, tags e KMS, nunca o valor);
- variável de ambiente de Amplify, Lambda ou ECS;
- `.env` com valor real, chat, log, issue, card ou argumento de linha de comando.

A CLI de segredos do `plataforma-acesso-infra` é o caminho para criar, trocar e usar segredo: o valor entra por prompt sem eco ou por stdin, e em `prod` nenhum comando mostra valor e `run` é recusado. O resto da regra de segredos está em [Segredos](compartilhamento-de-segredos.md).

## 🐙 GitHub

O mesmo conceito, no que o plano Team oferece: o mínimo de admin possível, acesso por time e escrita protegida por ruleset.

### Papéis

| Papel | Quem | Pode |
| --- | --- | --- |
| **Owner da organização** | 2, no máximo 3, os mesmos N3 da AWS | billing, membros, rulesets, apps e bypass |
| **Membro** | quem trabalha nos repositórios | o que o time dá; base da organização é `No permission` (ou `Read`) |
| **Colaborador externo** | terceiro com contrato | só o repositório do contrato, no máximo `Write`, com prazo |
| **Financeiro** | quem cuida do faturamento | papel `Billing manager`, sem acesso a código |

- Dois owners, e não um, para a organização não ficar refém de uma conta. Mais de três é admin demais.
- Owner usa a conta de owner só para tarefa de owner. No dia a dia, o acesso vem do time, como qualquer membro.

### Acesso a repositório

| Nível do GitHub | Uso |
| --- | --- |
| `Read` | consulta e revisão de quem não é do time dono |
| `Triage` | gestão de issue e PR sem push |
| `Write` | time dono do repositório; o push em `prod` e `sandbox` é bloqueado pelo ruleset |
| `Maintain` | quem cuida do repositório: settings sem efeito de segurança, labels, releases |
| `Admin` | ninguém de forma fixa; um owner assume quando precisa |

- Acesso a repositório vem de **time**, nunca de permissão individual. O time dono é o mesmo do `CODEOWNERS` e da property `team`.
- Bypass de ruleset só pelo papel de admin da organização e só via PR. Nada de bypass direto.
- Admin temporário: o owner dá `Admin` num repositório para uma tarefa, com card, e tira no mesmo dia.

### Credenciais e integrações

| Regra | Valor |
| --- | --- |
| 2FA | obrigatório na organização |
| Token pessoal | só fine-grained, com prazo de até 90 dias e aprovação de owner; classic bloqueado |
| GitHub App e OAuth App | só com aprovação de owner, com permissão mínima e por repositório |
| Deploy key | desligada; exceção aprovada por owner, só leitura |
| CI para AWS | OIDC com role por repositório e ambiente; nunca access key em secret do GitHub |
| Secret do GitHub | por ambiente (`sandbox`, `prod`) com reviewers em `prod`; nada que o OIDC resolva |

## 🔄 Entrada, mudança e saída

| Evento | GitHub | AWS | Prazo |
| --- | --- | --- | --- |
| Entrada | convite para a organização e o time | usuário no Identity Center no nível N1 | no primeiro dia |
| Mudança de time ou nível | troca de time | troca de permission set, aprovada por N3 | no dia do pedido |
| Saída | remoção da organização; tokens e apps dela revogados | usuário desativado no Identity Center | no mesmo dia |
| Saída de quem viu segredo | — | rotação do que essa pessoa pôde ler (exceção do provedor externo) | em até 1 dia útil |

## 🔍 Revisão

- **Trimestral:** um N3 revisa owners, times, colaboradores externos, apps e tokens no GitHub, e níveis, permission sets e JIT concedidos na AWS. O que ninguém justifica sai. A revisão vira card, com a data e o resultado.
- **A cada uso:** todo JIT de escrita em `prod` e todo break-glass aparece no relatório de alertas.
- O log de auditoria do GitHub e o CloudTrail são a evidência para auditoria (PCI DSS requisitos 7, 8 e 10).

## 🛑 Sempre com o OK de um N3

Aplicar infraestrutura, criar conta, criar workflow de CI com acesso à AWS, mudar proteção de branch ou ruleset, mexer em segredo real. Agente de IA prepara, nunca aplica.

## ❓ Perguntas em aberto

Estas decisões ainda não foram tomadas e ficam registradas no `plataforma-acesso-infra`:

1. A conta atual é a conta de gerenciamento da Organization? Isso define TEAM ou JIT manual.
2. Quais dois N3 guardam o break-glass?
3. Quantas pessoas são N1 e N2 hoje?
4. Qual serviço legado é o piloto?
5. Para onde vão os alertas?
6. A CLI fica no repositório de políticas ou num repositório separado?
7. Vamos ter certificado para assinar o binário da CLI?
8. Quais são as datas-alvo das fases?
9. Quem recebe os perfis `Fin-Read` e `Fin-Admin`, e o `Fin-Admin` precisa de JIT ou fica fixo?
