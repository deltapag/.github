# Padrão de API

Contrato, versionamento, erro e depreciação de API HTTP, eventos e webhooks. API que já tem um padrão publicado segue o dela; o que está aqui é o padrão de API nova. As regras de dinheiro, autenticação e idempotência valem sempre. O módulo `api-contracts` do `quality-harness`, no `ai-setup`, instala o lint e a checagem de quebra de contrato.

## 📄 Contrato

- Um documento **OpenAPI 3.1** por API, em `contracts/<api>/openapi.yaml`. Escrito antes do código (preferido para API de parceiro ou pública) ou gerado do código e commitado. Nunca os dois e nunca rota sem contrato.
- Código e contrato andam juntos: o CI regenera e falha se houver diferença, ou o teste valida request e response contra o contrato.
- Evento e fila em **AsyncAPI** (`contracts/<api>/asyncapi.yaml`). Webhook em `webhooks:` do OpenAPI.
- Toda operação tem `operationId`, resumo, schemas, pelo menos um exemplo, as respostas de erro que se aplicam e `security` (ou `security: []` explícito, para rota pública revisada).

## ✏️ Convenções

| Tema | Regra |
| --- | --- |
| Caminho | inglês, substantivo no plural, kebab-case: `/v1/payment-links/{paymentLinkId}`; verbo só para ação: `POST /v1/payments/{id}/refunds` |
| Campo JSON | inglês, camelCase; enum em `UPPER_SNAKE` |
| Id | string opaca (UUIDv7 ou ULID, com prefixo opcional: `pay_01H…`); nunca o id sequencial do banco |
| Data | RFC 3339 em UTC (`2026-11-25T14:03:00Z`); só data como `AAAA-MM-DD` |
| Dinheiro | `{ "amount": 1990, "currency": "BRL" }`: inteiro em centavos e ISO 4217; nunca float |
| Lista | paginação por cursor, `?limit=&cursor=` → `{ "data": [], "nextCursor": "…" }`, com `limit` máximo documentado |
| Filtro e ordem | `?status=PAID&createdFrom=…&sort=-createdAt` |
| Erro | RFC 9457 `application/problem+json`, com `type` estável, `traceId` e `errors[]` para validação de campo |

## 🚦 Status HTTP

| Código | Quando |
| --- | --- |
| `400` | request malformado |
| `401` | sem autenticação |
| `403` | autenticado, sem permissão |
| `404` | não existe ou não é visível para quem chamou |
| `409` | conflito de estado ou idempotência com corpo diferente em andamento |
| `422` | validação de regra de negócio; mesma `Idempotency-Key` com outro corpo |
| `429` | limite de taxa, com `Retry-After` |
| `5xx` | só falha real do servidor |

`GET` nunca tem efeito colateral. `GET`, `PUT` e `DELETE` são idempotentes.

## 💸 Dinheiro e idempotência

- Todo `POST` com efeito (pagamento, estorno, transferência, liquidação) exige o cabeçalho `Idempotency-Key`. Mesma chave e mesmo corpo devolvem a mesma resposta, sem executar de novo. Mesma chave com outro corpo devolve `422`.
- Escrita financeira é transacional e auditável: cada mudança de estado grava quem, o quê, quando e o estado anterior.
- Chamada a adquirente ou bandeira é eventualmente consistente: o desenho prevê retry, falha parcial e webhook fora de ordem.

## 🔐 Segurança

- Toda rota é autenticada por padrão. API de parceiro usa OAuth2 (client credentials) ou mTLS. Chave de API só para leitura interna de baixo risco.
- Autorização por objeto: a rota confere se quem chamou pode acessar **aquele** registro, e toda consulta é filtrada pelo lojista ou tenant.
- A identidade vem do token verificado, nunca de um campo do corpo ou da query.
- Campo sensível marcado com `x-sensitive: true`, para a redação de log ser gerada. Fora do ambiente PCI, a API só aceita token de cartão, nunca PAN ou CVV ([Classificação de dados](classificacao-de-dados.md)).
- Limite de tamanho do corpo e `maxLength`, `maximum` e `pattern` nas entradas. Campo desconhecido em escrita é rejeitado (`additionalProperties: false`).
- Limite de taxa por cliente, mais restrito em rota financeira, com os cabeçalhos `RateLimit` e `RateLimit-Policy`.

## 🔢 Versionamento e depreciação

- Versão major no caminho (`/v1`). Mudança que só acrescenta fica na mesma versão: campo opcional novo, rota nova, valor de enum novo quando o cliente foi avisado para tolerar valor desconhecido.
- **Quebra de contrato** (remover ou renomear campo, trocar tipo, entrada obrigatória nova, validação mais rígida, mudança de significado) vai para uma versão nova no caminho. O commit usa 💥 e a release é major ([Commits](commits-gitmoji.md)).
- A versão antiga é depreciada com `deprecated: true` no contrato e os cabeçalhos `Deprecation` e `Sunset` na resposta.
- Janela mínima até desligar: **6 meses para API externa** (ou o que o contrato com o parceiro disser, se for maior) e **uma release para API interna**, com todos os consumidores migrados.
- O CI compara o contrato com o da branch base (`oasdiff breaking`). Quebra não declarada falha o PR.

## 📣 Webhook de saída

- Assinado: `HMAC-SHA256(segredo, timestamp + "." + corpo)` num cabeçalho, junto do timestamp. Quem recebe rejeita diferença de mais de 5 minutos. O segredo é rotacionável, com dois ativos durante a troca.
- Entrega pelo menos uma vez, com backoff exponencial e fila de mensagens mortas. Cada evento tem `id`, `type`, `createdAt` e `apiVersion`. Quem consome deduplica pelo `id`.
- Webhook que recebemos tem a assinatura conferida antes de qualquer processamento.

## ✅ Na revisão do PR

- Contrato atualizado no mesmo PR do código.
- Nome, dinheiro, data, id, paginação e erro no padrão.
- Idempotência em `POST` com efeito; webhook assinado.
- Sem quebra de contrato não declarada; depreciação com `Sunset`.

## Mais

- [Observabilidade](observabilidade.md): `traceId`, métrica por rota e redação de log.
- [Code review](code-review.md)
