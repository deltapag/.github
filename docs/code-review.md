# Code review

O que quem revisa confere, como classifica o que encontra e como o veredito sai. Vale para a revisão de uma pessoa e para o review automático. Este arquivo é a fonte. A skill `pr-review` do `ai-setup` aplica estas regras e publica o resultado num comentário do PR.

O review automático é consultivo: ele não aprova, não pede mudança, não faz merge e não faz push. Quem aprova e faz merge é uma pessoa. O número de aprovações vem dos [rulesets](governanca.md) e depende do plano: `prod` pede 1 aprovação (nos rulesets por repositório e no Enterprise em produção; no plano Team da organização, 1 review em `prod` e em `sandbox`); `sandbox` não exige aprovação nos rulesets por repositório nem no Enterprise; 2 aprovações só no ruleset 09 do Enterprise, para `pci_dss=true`. Não há ruleset que dê 2 aprovações por criticidade.

## Três frentes

### 💻 Código

- **Correção:** erro de lógica, estado de erro ou vazio sem tratamento, condição de corrida, off-by-one, tipo errado na fronteira.
- **Testes:** comportamento novo tem teste, comportamento alterado tem teste atualizado e a cobertura não cai abaixo do mínimo do repositório (75%, ou 85% em produção).
- **Desenho:** duplicação de helper que já existe, código morto, abstração que vaza, função que faz mais de uma coisa.
- **Padrões:** identificadores em inglês, branch e commit no padrão, changelog e README atualizados quando a mudança é visível.

### 🔐 Segurança

- **Autenticação e autorização:** toda rota, server action ou query nova confere sessão e permissão. Nada confia em id ou papel vindo do cliente.
- **Dado sensível:** nenhum dado de cartão, credencial, token ou dado pessoal em log, mensagem de erro, URL, bundle do cliente ou analytics.
- **Segredos:** nada fixo no código. Variável de ambiente nova documentada e fora do cliente.
- **Entrada:** validação na fronteira, query parametrizada, encoding de saída, limite de upload.
- **Dependências:** pacote novo ou atualizado sem vulnerabilidade conhecida, e com motivo.
- Mudança em fluxo de pagamento, dado de cartão ou log de auditoria é no mínimo Importante e cita o requisito PCI DSS envolvido. Sem certeza do número, cite o tema e diga isso.

### 🎯 Planejamento

- O card sai da branch, do título ou do corpo do PR. Sem card, a frente fica ⚪ e vira um item Importante pedindo o link.
- Cada critério de aceite do card vira uma linha com a evidência no diff. Sem evidência é ❌, não ✅.
- Mudança no diff que nenhum critério pede entra como fora de escopo. Se é mais que incidental, sugira separar.
- Atalho deixado para trás (TODO, feature flag, teste pulado) entra como débito assumido, com um card sugerido.
- O review não julga se o card é uma boa ideia, só se o PR entrega o card.
- Card sem critério de aceite: não invente critério. Planejamento fica 🟡 e vira um item Importante pedindo os critérios.

Os critérios ficam em `✅ Critérios de aceite` na Feature e na Story, e em `✅ Pronto quando` na Epic, Task, Chore e SubTask. Ver [cards do Jira](jira-cards.md).

## Severidade

| Nível | Quando | Efeito |
| --- | --- | --- |
| 🔴 Bloqueante | Comportamento errado, perda de dado, exposição de segurança, critério de aceite ausente, build ou teste quebrado | Não faz merge |
| 🟡 Importante | Risco real ou custo de manutenção que pede resposta antes do merge, mas que uma pessoa pode aceitar | Responder antes do merge |
| 💡 Sugestão | Melhoria opcional, no máximo 5 | Livre |

- Todo achado tem `arquivo:linha`, o gatilho concreto e a correção. Sem gatilho, não é achado: vai em "Não verificado".
- Só as linhas alteradas no PR. Problema que já existia ocupa no máximo uma linha nas sugestões.
- O que o linter ou o formatter já cobre não entra.
- Check obrigatório vermelho é Bloqueante. Check rodando ou ausente é "Não verificado", nunca aprovado.

## Veredito

| Situação | Veredito |
| --- | --- |
| Algum Bloqueante | **BLOQUEIA** |
| Nenhum Bloqueante e algum Importante | **APROVA COM RESSALVAS** |
| Nenhum dos dois | **APROVA** |

## Comentário do review automático

Um comentário só por PR, editado a cada push. Comentário inline só para Bloqueante e Importante, cada um com o seu id (`B1`, `I2`). Seção vazia é apagada, menos "Não verificado", que sempre aparece. Na nova rodada, o achado resolvido fica riscado com o commit que o resolveu, sem renumerar.

```markdown
## Review automático: {VEREDITO}

> {n} bloqueantes · {n} importantes · {n} sugestões
> Card: ABC-123 · Commit revisado: `abc1234` · {n} arquivos, +{add}/−{del}

{Uma ou duas frases: o que o PR faz e o motivo principal do veredito.}

| Frente | Status | Resumo |
| --- | --- | --- |
| Código | 🔴 / 🟡 / 🟢 | |
| Segurança | 🔴 / 🟡 / 🟢 | |
| Planejamento | 🔴 / 🟡 / 🟢 / ⚪ sem card | |

### Bloqueantes

**B1 · [Segurança] título curto do problema**
`caminho/arquivo.ts:42`
- **O que acontece:** comportamento concreto, com a entrada ou o estado que dispara
- **Impacto:** quem ou o que é afetado
- **Correção:** mudança mínima

### Importantes

### Sugestões
- `arquivo:linha`: sugestão

### Alinhamento com o planejamento

| Critério de aceite | Situação | Evidência |
| --- | --- | --- |
| critério 1 | ✅ entregue | `arquivo:linha` ou teste |
| critério 2 | 🟡 parcial | o que falta |
| critério 3 | ❌ ausente | — |

**Fora do escopo do card:** mudanças que nenhum critério pede, ou "nenhuma"
**Débito assumido:** TODOs, flags e atalhos, com card sugerido, ou "nenhum"

### Não verificado
- o que não deu para checar e por quê
```

Para contestar um achado, responda `/review falso-positivo B1 <motivo>`. Se o motivo procede, o achado fica riscado com o motivo e o veredito é recalculado. Se não procede, o achado fica e a resposta diz por quê, com `arquivo:linha`. `/review` sozinho roda de novo no último commit.
