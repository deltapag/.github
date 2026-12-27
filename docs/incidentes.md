# Incidentes e postmortem

Como a organização classifica, conduz e fecha um incidente. Vale para todo serviço em produção. O runbook de cada repositório (`docs/runbook.md`) diz **onde olhar**. Este guia diz **quem faz o quê e em quanto tempo**.

Incidente é qualquer evento que degrada ou ameaça um serviço em produção, um dado de cliente ou dinheiro em trânsito. Na dúvida, abra como incidente e rebaixe depois. Abrir e rebaixar custa menos que descobrir tarde.

## 🚦 Severidade

| Severidade | Quando | Exemplos | Resposta | Atualização |
| --- | --- | --- | --- | --- |
| **SEV1** | Indisponibilidade total, dinheiro errado ou dado vazado | Transação não autoriza; liquidação com valor errado; dado de cartão ou pessoal exposto; credencial de produção vazada | Imediata, 24×7 | A cada 30 min |
| **SEV2** | Degradação grave ou parte dos clientes sem serviço | Taxa de erro alta num fluxo de pagamento; fila de webhook parada; um adquirente fora | Até 30 min em horário comercial, 1 h fora dele | A cada 1 h |
| **SEV3** | Degradação leve, com contorno | Relatório atrasado; painel interno fora; lentidão sem perda | Próximo dia útil | Diária |
| **SEV4** | Sem impacto para o cliente | Alerta ruidoso; falha em `sandbox` que não bloqueia ninguém | Vira card no backlog | — |

- Vazamento de segredo é sempre SEV1 até a rotação terminar. O passo a passo está em [Segredos](compartilhamento-de-segredos.md#rotação-e-vazamento).
- Suspeita de incidente com dado de cartão ou dado pessoal é sempre SEV1. Entra a comunicação regulatória da seção [Dado de cliente](#-dado-de-cliente-pci-e-lgpd).
- A severidade sobe a qualquer momento. Baixar exige o acordo de quem coordena.

## 👥 Papéis

Um incidente SEV1 ou SEV2 tem três papéis. Em time pequeno, uma pessoa acumula dois, nunca os três.

| Papel | Faz | Não faz |
| --- | --- | --- |
| **Coordenação** | Declara a severidade, decide, chama quem falta, encerra | Não mexe no sistema |
| **Operação** | Diagnostica e aplica a mitigação, seguindo o runbook | Não fala com cliente |
| **Comunicação** | Atualiza o canal do incidente, o suporte e as áreas de negócio no ritmo da tabela | Não promete prazo que a operação não deu |

O plantão de cada produto e o canal do incidente ficam no runbook do repositório e no espaço interno do time. Nome de pessoa, telefone e e-mail não entram neste repositório público.

## 🔁 Fluxo

1. **Detectar:** o alerta dispara, ou alguém reporta. Quem viu abre o incidente no canal do time e marca a severidade provável.
2. **Declarar:** a coordenação confirma a severidade, abre o card de Bug no Jira com a severidade e o ambiente `PRODUÇÃO`, e anota a hora de início em UTC.
3. **Mitigar antes de corrigir:** o objetivo é parar o impacto. Rollback do último deploy, desligar a feature flag, escalar recurso, desviar tráfego. A causa raiz vem depois.
4. **Corrigir:** se a mitigação não basta, a correção vai por `hotfix/`, a partir de `prod`, com o template Hotfix. O passo a passo está em [Branches e releases](branches-e-releases.md).
5. **Encerrar:** a coordenação encerra quando o indicador que disparou voltou ao normal por pelo menos 30 minutos e não há perda em andamento.
6. **Aprender:** postmortem, nos prazos abaixo.

Durante o incidente, ninguém roda comando destrutivo, apaga log ou reprocessa fila em massa sem a coordenação confirmar. Agente de IA não aplica mudança em produção, nem em incidente.

## 🔐 Dado de cliente (PCI e LGPD)

Quando o incidente envolve, ou pode envolver, dado de cartão ou dado pessoal:

- **Preserve a evidência.** Não apague log, não recrie recurso e não rotacione o que a investigação precisa ver antes de copiar a evidência para um lugar de acesso restrito.
- **Avise no mesmo dia** quem responde por segurança da informação e pela proteção de dados (o encarregado ou DPO). Eles decidem a comunicação externa.
- A LGPD e a regulação da ANPD exigem comunicar à ANPD e aos titulares um incidente com risco ou dano relevante, em prazo curto. O jurídico e o DPO decidem se o caso se enquadra e fazem a comunicação. O time técnico entrega os fatos: o que vazou, de quem, desde quando e o que já foi contido.
- Dado de cartão segue também o plano de resposta a incidentes do PCI DSS e o contrato com a bandeira e o adquirente.

## 📝 Postmortem

| Severidade | Postmortem | Prazo |
| --- | --- | --- |
| SEV1, SEV2 | Obrigatório | Rascunho em 2 dias úteis, revisão em até 5 dias úteis |
| SEV3 | Opcional; obrigatório se repetiu no mês | 10 dias úteis |
| SEV4 | Não | — |

- **Sem culpados.** O texto fala de sistema, processo e decisão, não de pessoa. A pergunta é "o que permitiu que isso acontecesse", não "quem errou".
- **Modelo:** [docs/templates/docs/postmortem.md](templates/docs/postmortem.md). O arquivo vai em `docs/postmortems/AAAA-MM-DD-titulo-curto.md` do repositório afetado. Se o repositório é público ou o texto tem detalhe sensível, ele vai no espaço interno do time e o repositório guarda só o link.
- **Ação vira card.** Cada ação tem tipo (prevenir, detectar ou mitigar), dono e card no Jira. Uma ação sem card não conta.
- **Lacuna de detecção:** todo postmortem diz se um alerta disparou e, se não, qual SLO ou alerta teria pegado antes. Isso alimenta a seção de alertas de [Observabilidade](observabilidade.md).
- O PR do hotfix cita o postmortem, e o postmortem cita o PR.

## Mais

- [Observabilidade](observabilidade.md): SLO, alerta e runbook.
- [Vulnerabilidades e dependências](vulnerabilidades-e-dependencias.md): prazos de correção de falha de segurança.
- [Classificação de dados](classificacao-de-dados.md): o que é dado de cartão e dado pessoal.
- [Política de segurança](../SECURITY.md): como alguém de fora reporta uma vulnerabilidade.
