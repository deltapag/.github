# Cards do Jira

Como escolher o tipo de card, o que cada um precisa ter e como comentar o andamento. Este arquivo é a fonte. As skills `jira-create` e `jira-workflow` do `ai-setup` seguem estas regras, e o agente que cria ou comenta um card usa os mesmos modelos.

O vínculo do card com branch e pull request está em [Jira e o pull request](jira.md).

## Regras fixas

1. **Toda entrega de valor tem uma Epic.** Feature e Story nunca nascem sem Epic pai. Se nenhuma serve, crie a Epic antes.
2. **Toda Epic tem owner.** Epic sem responsável não é criada.
3. **Todo card ganha owner o quanto antes.** Sem owner ainda, o card nasce sem responsável e mostra `OWNER A DEFINIR` no cabeçalho.
4. **Todo card tem data de entrega.** Sem data firme, use a melhor estimativa e marque `ESTIMATIVA` ao lado.
5. **A data de um filho não passa da data da Epic.** Se passar, uma das duas muda.
6. **Um card, um resultado.** Se o rascunho tem dois "Pronto quando" independentes, são dois cards.

## Qual tipo abrir

| Tipo | Quando usar | Epic | Tamanho típico |
| --- | --- | --- | --- |
| ⚡ Epic | Entrega de valor com resultado medido, que precisa de vários cards | — | semanas a um trimestre |
| ✨ Feature | Capacidade nova do produto, que precisa de spec e se quebra em stories | obrigatória | 1 a 3 sprints |
| 📖 Story | Fatia de comportamento visível para o usuário, que cabe numa sprint | obrigatória | dias |
| ☑️ Task | Trabalho concreto sem comportamento visível próprio: configuração, setup, doc, acesso | quando faz parte de uma | horas a dias |
| 🧩 SubTask | Passo de um card que já existe | card pai obrigatório | horas |
| 🐞 Bug | Algo que funcionava ou estava especificado se comporta errado | quando pertence a uma em andamento | — |
| 🧹 Chore | Débito técnico, refactor, upgrade, limpeza, sem mudança de comportamento | quando faz parte de uma | dias |
| 🔬 Spike | Pergunta curta, com prazo, que bloqueia um card ou uma decisão | quando destrava uma | até 3 dias |
| 🧭 Discovery Tech | Exploração técnica mais ampla, antes de existir Epic ou decisão de arquitetura | opcional | 1 a 2 semanas |
| 💡 Discovery Prod | Validação de hipótese de produto antes de decidir construir | opcional | 1 a 2 semanas |
| 🛟 Suporte - Global | Pedido operacional ou de TI de outra área, não é trabalho de produto | nenhuma | — |

Desempates:

- Muda o que o usuário vê: Story ou Feature. Não muda: Task ou Chore.
- "Está quebrado": Bug. "Podia ser melhor": Chore se é interno, Story se é visível.
- Já se sabe o que construir: não é Spike nem Discovery.
- O Spike responde uma pergunta para um card. O Discovery Tech dá uma direção para vários.

## Título

- Verbo no imperativo e objeto, até 80 caracteres. Sem chave, sem nome de tipo, sem emoji.
- Bug: `{onde}: {o que está errado}`. Exemplo: `Checkout: valor do parcelamento arredonda para baixo`.
- Epic: o resultado, não a atividade. `Conciliação automática de recebíveis`, não `Melhorias na conciliação`.

## Como escrever

- Escreva para quem não estava na conversa. Nada de "conforme combinado".
- Critério de aceite é verificável por outra pessoa. "Funcionar bem" não é critério.
- Linke tudo que tem URL: design, doc, PR, thread, card relacionado. Não invente URL.
- Sem número de cartão real, credencial ou dado pessoal de cliente. Cite a transação ou o cliente pelo id interno.
- Resuma e linke. Não copie uma conversa ou um documento inteiro para o card.
- Seção sem nada verdadeiro a dizer é apagada, não preenchida com "N/A". O que importa e ainda não se sabe vai em `❓ Perguntas em aberto`.
- Estimativa e data vêm de quem pediu. Não invente para preencher campo obrigatório.

## Modelos

Toda descrição começa pelo cabeçalho e termina pelo rodapé, quando o card é criado por um agente. No Jira, o cabeçalho é um painel azul e os marcadores em maiúsculas são lozenges de status.

```text
👤 Owner: @pessoa · 📅 Entrega: aaaa-mm-dd · ⚡ Epic: ABC-123
```

- Sem owner: troque a menção por `OWNER A DEFINIR`.
- Data estimada: acrescente `ESTIMATIVA` depois da data.
- Epic: sem o item Epic. SubTask: troque por `🧩 Card pai: ABC-123`. Suporte - Global: sem o item.

### ⚡ Epic

```markdown
## 🧩 Problema ou oportunidade
Quem sofre o quê hoje, e a evidência: número, cliente, incidente, link.

## 🎯 Resultado esperado
Métrica: o que será medido
Hoje → meta: valor atual → valor alvo até aaaa-mm-dd

## 📦 Escopo
- entrega 1

## 🚫 Fora de escopo
- o que não será feito nesta Epic, e por quê

## 🗓️ Marcos
| Marco | Data | Dono | Situação |
| --- | --- | --- | --- |

## ⚠️ Dependências e riscos
- dependência ou risco · mitigação · @dono

## ✅ Pronto quando
- [ ] condição verificável que encerra a Epic

## 👥 Stakeholders
- Decide: @pessoa
- Consultado: @pessoa
- Informado: área ou pessoa

## ❓ Perguntas em aberto
- pergunta · @quem responde
```

### ✨ Feature

```markdown
## 👤 Para quem e por quê
Persona ou sistema, a necessidade, e como isso contribui para o resultado da Epic.

## ✨ O que entrega
Comportamento novo, em 2 a 4 frases, do ponto de vista de quem usa.

## ✅ Critérios de aceite
- [ ] Dado contexto, quando ação, então resultado
- [ ] caso de erro ou limite

## 🚫 Fora de escopo
- o que fica para depois

## 🔒 Segurança e dados
Dados sensíveis envolvidos, permissões novas, impacto em PCI DSS. Sem impacto: SEM IMPACTO.

## 🚀 Rollout
| | |
| --- | --- |
| Liberação | feature flag, gradual, tudo de uma vez |
| Rollback | como desfazer |
| Migração | dados ou clientes a migrar, ou "nenhuma" |

## 📈 Como medir
Evento, métrica ou relatório que mostra que funcionou.

## 🔗 Dependências
- time, sistema, fornecedor ou card

## 🛠️ Abordagem técnica
Serviços e telas tocados, mudança de contrato ou schema, decisões já tomadas.

## ❓ Perguntas em aberto
- pergunta · @quem responde
```

### 📖 Story

```markdown
Como **persona**, quero **ação** para **benefício**.

## ✅ Critérios de aceite
- [ ] Dado contexto, quando ação, então resultado
- [ ] caso de erro ou limite

## 🧪 Como testar
1. passo ou dado de teste

## 🔗 Links
design · doc

## 🛠️ Notas técnicas
Onde mexer, contrato de API, pontos de atenção.
```

### ☑️ Task

```markdown
## 🛠️ O que fazer
Ação concreta, em 1 a 3 frases.

## 💬 Por quê
O que isso destrava ou a quem serve.

## ✅ Pronto quando
- [ ] resultado verificável

## 🔗 Links
```

### 🧩 SubTask

O título começa por verbo: "Criar…", "Testar…", "Configurar…".

```markdown
## 🛠️ O que fazer
Passo concreto do card pai.

## ✅ Pronto quando
- [ ] resultado verificável
```

### 🐞 Bug

```markdown
**Comportamento errado, em uma frase.**
Severidade: CRÍTICA | ALTA | MÉDIA | BAIXA · Ambiente: PRODUÇÃO | HOMOLOGAÇÃO | DEV

## 📍 Onde
| | |
| --- | --- |
| Versão ou build | |
| Dispositivo ou navegador | |
| Desde quando | aaaa-mm-dd |

## 🔁 Como reproduzir
1. passo

## ⚖️ Esperado × obtido
| ✅ Esperado | ❌ Obtido |
| --- | --- |

## 💥 Impacto
- Quem é afetado: clientes, quantos
- Efeito: financeiro, operacional, só visual
- Contorno: existe? qual?

## 📎 Evidência
print, vídeo, id da transação

## 📜 Log
Trecho do log, em bloco de código, sem dado sensível.

## 🔍 Suspeita
Causa provável ou mudança recente relacionada.
```

### 🧹 Chore

```markdown
## 🧹 O que e por quê
O débito ou a manutenção, e o custo de não fazer: lentidão, risco, bloqueio de outra entrega.

## 📦 Escopo
- o que entra

**Não entra:** limite para não virar reescrita.

## ⚠️ Risco de regressão
O que pode quebrar e como será validado: testes, smoke, ambiente.

## ✅ Pronto quando
- [ ] resultado verificável, sem mudança de comportamento para o usuário
```

### 🔬 Spike

```markdown
**❓ Pergunta:** uma pergunta, respondível com sim/não ou com uma recomendação.

⏱️ **Timebox:** n dias, até aaaa-mm-dd. Se estourar, parar e reportar o que se sabe.

## 🔓 O que destrava
Card ou decisão que depende da resposta.

## 🧪 Opções a avaliar
- opção A
- opção B

## 📦 Entregável
Recomendação escrita, POC descartável ou comparativo. SEM CÓDIGO DE PRODUÇÃO.
```

### 🧭 Discovery Tech

```markdown
**❓ Pergunta técnica:** o que precisa ser decidido ou entendido.

⏱️ **Timebox:** n dias ou semanas, até aaaa-mm-dd

## 🗺️ Contexto e restrições
Estado atual, limites de prazo, custo, compliance, legado.

## 🔀 Alternativas
| Alternativa | O que verificar |
| --- | --- |

## ⚖️ Critérios de decisão
- custo, risco, esforço, operação, segurança

## 📦 Entregável
ADR ou recomendação, com estimativa de esforço e os cards sugeridos para a execução.
```

### 💡 Discovery Prod

```markdown
**💡 Hipótese:** acreditamos que **mudança** para **público** vai gerar **resultado**.

⏱️ **Timebox:** n dias ou semanas, até aaaa-mm-dd

## 📊 Evidência atual
O que já se sabe: dados, pedidos de cliente, concorrência.

## 🧪 Como validar
Entrevistas, protótipo, análise de dados, teste com cliente piloto.

## 🚦 Sinais
| SEGUIR | DESCARTAR |
| --- | --- |
| o que precisa aparecer | o que encerra a ideia |

## 📦 Entregável
Decisão de seguir ou não, com o resumo do que foi aprendido e, se seguir, o rascunho da Epic.
```

### 🛟 Suporte - Global

```markdown
**O que a pessoa precisa, em uma frase.**
Urgência: ALTA | MÉDIA | BAIXA · Precisa até aaaa-mm-dd

## 🙋 Solicitante
@nome · área

## 🖥️ Sistema ou ambiente

## 💥 Impacto
Quem está parado e desde quando.

## 📎 Evidência

## 🔁 Já tentado
- o que a pessoa ou o suporte já fez
```

## Comentários de andamento

Um comentário por evento, de um tipo só, escolhido pelo que o leitor precisa fazer.

| Tipo | Quando | Marcador |
| --- | --- | --- |
| ✅ Avanço | O trabalho andou e ninguém precisa agir | `NO PRAZO` ou `EM RISCO` |
| ⛔ Trava | O trabalho parou até outra pessoa agir | `BLOQUEADO` |
| ❓ Dúvida | Falta uma resposta, mas o trabalho segue numa suposição dita | `AGUARDA RESPOSTA` |
| ℹ️ Novas Informações | Mudou um fato que quem lê o card precisa saber | `REGISTRO`, `MUDA ESCOPO` ou `MUDA PRAZO` |
| 🆘 Pedido de Ajuda | O trabalho segue devagar ou em risco, e alguém pode acelerar | `PRECISA DE AJUDA` |

Eventos que sempre geram comentário:

| Evento | Tipo | Link obrigatório |
| --- | --- | --- |
| Card iniciado | Avanço | — |
| PR aberto | Avanço | o PR |
| PR revisado | Avanço, ou Trava se o review bloqueia | o comentário de review |
| Correção depois do review | Avanço | o commit ou o PR, e o review que ele responde |
| Dúvida levantada | Dúvida | o código, doc ou thread |
| Entrega visual (imagem, UI/UX, design) | Avanço com preview | o preview |

Campos de cada tipo, uma linha cada:

| Tipo | Campos |
| --- | --- |
| ✅ Avanço | Feito (com PR e commit) · Preview, se visual · Próximo (responsável e data) · Entrega prevista (mantida, ou a data anterior entre parênteses) |
| ⛔ Trava | O que trava (com evidência) · Destrava com (ação e @quem) · Impacto |
| ❓ Dúvida | Pergunta (e @quem responde) · Contexto · Preciso até (e a suposição sem resposta) |
| ℹ️ Novas Informações | O que mudou (com origem) · Afeta · Ação |
| 🆘 Pedido de Ajuda | Preciso de (e @quem) · Já tentei · Urgência |

- Se o trabalho parou, é Trava, nunca Dúvida nem Pedido de Ajuda.
- Avanço e trava ao mesmo tempo: dois comentários, com a Trava por último.
- Trava, Dúvida e Pedido de Ajuda mencionam ao menos uma pessoa ou time.
- Sem cumprimento, sem repetir a descrição do card, sem campo extra.
- Não comente se a informação já está no último comentário, se nada mudou ou se o card está fechado (exceto Novas Informações).
- Preview de entrega visual mostra só a tela ou o componente alterado, com antes e depois, e dado de teste.

## Pronto para começar e pronto de verdade

### ▶️ Pronto para começar (Definition of Ready)

Um card só entra na sprint, ou é puxado, quando:

- [ ] tem o tipo certo, título no padrão e, se for Feature ou Story, Epic pai;
- [ ] tem owner e data (firme ou `ESTIMATIVA`);
- [ ] o `✅ Critérios de aceite` ou o `✅ Pronto quando` é verificável por outra pessoa;
- [ ] as dependências estão resolvidas ou viraram card com link;
- [ ] não tem `❓ Pergunta em aberto` que muda o escopo;
- [ ] se toca dado sensível, dinheiro ou acesso, a seção `🔒 Segurança e dados` diz a classe do dado ([Classificação de dados](classificacao-de-dados.md));
- [ ] cabe numa sprint. Se não cabe, quebre.

Spike, Discovery e Suporte só precisam da pergunta ou do pedido claro e do prazo.

### ✅ Pronto de verdade (Definition of Done)

Um card só é fechado quando:

- [ ] cada critério de aceite tem evidência: PR, teste, print ou link;
- [ ] o código foi revisado e mesclado em `sandbox` com os checks verdes ([Code review](code-review.md));
- [ ] tem teste para o comportamento novo, e a cobertura não caiu abaixo do mínimo;
- [ ] contrato de API, README, `docs/` e CHANGELOG foram atualizados quando a mudança é visível;
- [ ] log, métrica e alerta cobrem o que é novo em produção ([Observabilidade](observabilidade.md));
- [ ] não sobrou segredo, dado real ou TODO sem card;
- [ ] foi validado em `sandbox` por quem pediu, quando o card pede validação;
- [ ] o último comentário diz o que foi entregue e onde.

Story, Task e Chore fecham quando a mudança chega a `sandbox` validada. Bug de produção fecha quando a correção chega a `prod`. A Epic fecha quando o `🎯 Resultado esperado` está em `prod` e já tem a primeira medição.

## Puxar e iniciar um card

| Responsável atual | Estado | O que fazer |
| --- | --- | --- |
| Quem está pedindo | qualquer | Puxa |
| Ninguém | qualquer | Puxa e atribui a quem pediu |
| Outra pessoa | a fazer ou backlog | Puxa, atribui a quem pediu e cita a pessoa anterior no primeiro comentário |
| Outra pessoa | qualquer outro | Não puxa. Avisa quem está com o card e em que estado |

Ao iniciar: mova o card para o estado de trabalho em andamento, confira que ele está no board e não só no backlog, e comente um Avanço dizendo que começou.
