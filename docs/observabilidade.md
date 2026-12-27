# Observabilidade

O mínimo que todo serviço em produção mostra: log, métrica, trace, SLO e alerta. A regra é a mesma para qualquer fornecedor: **OpenTelemetry** para gerar os sinais e OTLP para enviar a um coletor (na AWS, ADOT e CloudWatch). O módulo `observability` do `quality-harness`, no `ai-setup`, instala a configuração por stack.

## 🪪 Identidade de todo sinal

| Atributo | Valor |
| --- | --- |
| `service.name` | o nome do repositório sem o produto, ou o nome do componente |
| `service.version` | a versão da release, sem o `v` (`1.4.2`, `1.5.0-sandbox.3`) |
| `deployment.environment.name` | `production` ou `sandbox` |
| `service.namespace` | o produto, igual à property `product` |

Configurado uma vez na inicialização do SDK, a partir do build e do ambiente.

## 📜 Log

- JSON, um evento por linha, na saída padrão.
- Campos: `timestamp` (UTC), `level`, `message`, `service`, `version`, `env`, `trace_id`, `span_id`, `request_id` e o id pseudônimo de quem agiu.
- **Redação por lista de campos permitidos.** No mínimo, nunca sai: segredo, token, cabeçalho `authorization`, cookie, PAN, CVV, trilha, CPF, CNPJ de pessoa física, e-mail, telefone e endereço. Um teste confere a redação. Classes e máscaras em [Classificação de dados](classificacao-de-dados.md).
- Sem corpo de request ou response em rota de pagamento ou de autenticação.
- Níveis: `error` pede ação; `warn` é degradado mas tratado; `info` é evento de negócio ou de ciclo de vida; `debug` desligado em `prod`.
- Erro é logado uma vez, onde é tratado, com contexto. Não se loga e relança em cada camada.
- Mensagem de log em inglês; mensagem para o cliente em PT-BR e genérica, com o `trace_id` para o suporte achar o log.

## 🧾 Log de auditoria

Fluxo separado do log de aplicação, para ação de segurança e de dinheiro: login, mudança de permissão, exportação de dado, pagamento, estorno, liquidação e mudança de configuração.

- Registra quem, o quê, quando, de onde e o resultado.
- Só acrescenta (append-only), com acesso restrito e proteção contra alteração.
- Retenção de 12 meses, com os 3 últimos disponíveis na hora (PCI DSS requisito 10).

## 🧵 Trace

- Instrumentação automática de servidor e cliente HTTP, banco e fila.
- Cabeçalho W3C `traceparent` propagado entre serviços, em atributo de mensagem de fila e em webhook de saída.
- Span manual para passo de negócio (autorizar, capturar, liquidar) com atributo de baixa cardinalidade.
- Amostragem definida: parte na origem (por exemplo 10%) e, no coletor, todo trace com erro ou lento é mantido.

## 📈 Métrica

- **RED** por serviço e rota: taxa de requisição, taxa de erro e duração em histograma, nunca média.
- **USE** para recurso: pool de conexão e fila (profundidade, idade da mensagem mais antiga, atraso do consumidor, DLQ).
- Métrica de negócio quando faz sentido: transação aprovada e negada por motivo, taxa de aprovação, atraso de liquidação, entrega de webhook.
- Rótulo com cardinalidade limitada: nunca id de usuário, e-mail, URL crua ou id de pedido. Use o template da rota.

## 🎯 SLO e alerta

- Toda jornada crítica tem um SLO. Exemplo: 99,9% dos `POST /v1/payments` com sucesso em menos de 800 ms, em 28 dias.
- O alerta é sobre **queima do orçamento de erro** em duas janelas (rápida: 1 h e 5 min; lenta: 6 h e 30 min) e sobre saturação que antecipa queda. Não sobre pico de CPU.
- Todo alerta tem dono, severidade (a de [Incidentes](incidentes.md)) e link para o runbook do repositório.
- Só acorda alguém o que afeta o cliente (SEV1 e SEV2). O resto vira card.
- Alerta que dispara sem ação três vezes no mês é ajustado ou removido.
- Painel como código, com os sinais de ouro por serviço e marcação de deploy pela tag da release.

## ❤️ Saúde e ciclo de vida

- `/health/live`: o processo está de pé. Não consulta dependência.
- `/health/ready`: as dependências respondem. Controla o tráfego.
- Desligamento gracioso: para de aceitar, termina o que está em andamento e envia a telemetria pendente.

## 📱 Web e mobile

- Relatório de erro e crash (Sentry ou Crashlytics) com a versão SemVer, o ambiente e os source maps ou símbolos enviados pelo CI. Limpeza de dado pessoal ligada.
- Web Vitals no web; tempo de abertura, ANR e quadros travados no mobile.

## ✅ Na revisão do PR

- Rota ou job novo: tem trace, métrica RED e erro logado uma vez com contexto.
- Nenhum dado sensível em log, span ou rótulo de métrica.
- Alerta novo: tem dono, severidade e runbook.

## Mais

- [Incidentes e postmortem](incidentes.md)
- [Padrão de API](padrao-de-api.md)
- O template de runbook de cada repositório está em [docs/templates/docs/runbook.md](templates/docs/runbook.md).
