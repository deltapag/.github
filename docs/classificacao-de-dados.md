# Classificação de dados

Que dado é sensível, onde ele pode estar e onde nunca pode aparecer. Vale para código, log, métrica, trace, issue, card, PR, chat, prompt de IA e ambiente de teste. A seção "Segurança e dados" do README e o `docs/seguranca-e-dados.md` de cada repositório dizem em que classe o sistema está.

## 🏷️ Classes

| Classe | O que é | Exemplos | Tag `classificacao` |
| --- | --- | --- | --- |
| **Cartão** | Dado de portador de cartão e dado de autenticação (PCI DSS) | PAN completo, CVV, trilha, PIN, PIN block, data de validade junto do PAN | `cartao` |
| **Pessoal sensível** | Dado pessoal que expõe a pessoa a risco (LGPD art. 5º, II), mais dado financeiro | Biometria, saúde, dado bancário completo, extrato, renda | `pessoal-sensivel` |
| **Pessoal** | Dado que identifica uma pessoa (LGPD) | Nome, CPF, e-mail, telefone, endereço, IP, id de dispositivo | `pessoal` |
| **Segredo** | Credencial que dá acesso | Senha, token, chave de API, chave privada, string de conexão | `segredo` |
| **Interno** | Dado do negócio sem pessoa nem credencial | CNPJ de lojista, volume de transações, regra de taxa, id de conta AWS, hostname interno | `interno` |
| **Público** | Já publicado pela empresa | Site, documentação pública de API, este repositório | `publico` |

Na dúvida entre duas classes, vale a mais restrita. CNPJ é interno, mas o CPF do sócio de um MEI é pessoal.

## 🗺️ Onde cada classe pode estar

| Lugar | Cartão | Pessoal sensível | Pessoal | Segredo | Interno |
| --- | --- | --- | --- | --- | --- |
| Banco de produção | só no ambiente PCI, criptografado ou tokenizado | criptografado | sim | não | sim |
| SSM e Secrets Manager | não | não | não | **sim, só aqui** | config sim |
| Log, trace, métrica | **nunca** | **nunca** | mascarado ou pseudônimo | **nunca** | sim |
| Mensagem de erro para o cliente | nunca | nunca | só o do próprio cliente | nunca | não |
| URL e query string | nunca | nunca | nunca | nunca | evitar |
| `sandbox` e `dev` | **nunca real**: cartão de teste da bandeira ou do adquirente | sintético | sintético ou anonimizado | o do próprio ambiente | sim |
| Git (código, fixture, teste) | nunca | nunca | sintético | nunca | não em repositório público |
| Issue, card, PR, chat | nunca | nunca | só o necessário, nunca CPF completo | nunca | sim |
| Prompt de IA e ferramenta externa | nunca | nunca | nunca | nunca | só em ferramenta aprovada |
| Analytics e ferramenta de terceiro | nunca | nunca | só com base legal e contrato | nunca | sim |

## 🎭 Como mascarar

| Dado | Pode aparecer como |
| --- | --- |
| PAN | BIN e últimos 4 (`411111******1111`), ou o token |
| CVV, trilha, PIN | nada, nunca |
| CPF | `***.456.789-**` ou um hash com sal |
| E-mail | `j***@d***.com` |
| Telefone | últimos 4 dígitos |
| Token e chave | só o id da chave, nunca o valor |
| Pessoa no log | id interno pseudônimo, nunca nome ou documento |

- Mascarar é tarefa do código, não de quem lê o log. A biblioteca de log tem redação por lista de campos permitidos, e um teste confere a redação. Detalhe em [Observabilidade](observabilidade.md).
- O contrato da API marca o campo sensível com `x-sensitive: true` ([Padrão de API](padrao-de-api.md)).
- Fora do ambiente PCI, API só aceita token de cartão, nunca PAN ou CVV.

## 🗄️ Retenção

| Dado | Retenção |
| --- | --- |
| Log de aplicação em `prod` | 30 a 90 dias, definido por serviço |
| Log de auditoria (login, permissão, pagamento, mudança de config) | 12 meses, com os 3 últimos disponíveis na hora (PCI DSS requisito 10) |
| CVV, trilha e PIN depois da autorização | nunca guardar (PCI DSS requisito 3) |
| Dado pessoal | o prazo da base legal de cada tratamento, definido com o jurídico e o encarregado (DPO); sem prazo definido, `A preencher` no doc do repositório |
| Backup | o mesmo prazo do dado de origem |

Os prazos legais de dado pessoal e de registro financeiro dependem do tratamento e da regulação aplicável. O time técnico não inventa prazo: pergunta ao jurídico e ao encarregado e registra a resposta no `docs/seguranca-e-dados.md` do repositório.

## 🧑‍⚖️ Direitos do titular e incidentes

- Pedido de titular (acesso, correção, exclusão) chega pelo canal do encarregado. O time técnico atende no prazo que o encarregado passar, sem expor dado de outra pessoa.
- Exclusão respeita retenção obrigatória: o que a lei manda guardar fica bloqueado para uso, não apagado.
- Suspeita de vazamento de dado de cartão ou pessoal é incidente SEV1 ([Incidentes](incidentes.md)).

## 🤖 IA e ferramentas externas

- Prompt, contexto e anexo enviado a IA ou a qualquer ferramenta externa segue a linha "Prompt de IA" da tabela: nada de cartão, pessoal, segredo nem dump de banco.
- Para depurar com dado real, use um caso sintético que reproduz o problema.
- Ferramenta de IA com acesso ao repositório usa a configuração do `ai-setup` (sem atribuição, hooks que bloqueiam segredo). A máquina recebe a suíte global uma vez, com `npx github:deltapag/ai-setup global`, e cada repositório recebe o instalador de repositório. Os hooks que bloqueiam segredo ficam também no repositório, para quem não tem a suíte global, o CI e sessões na nuvem.

## Mais

- [Acessos](acessos.md): quem lê o quê na AWS e no GitHub.
- [Segredos](compartilhamento-de-segredos.md)
- [Vulnerabilidades e dependências](vulnerabilidades-e-dependencias.md)
