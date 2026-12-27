# 0004. Sem atribuição de IA em commit e PR

- Status: `aceito`
- Data: `2026-12-27`

## Contexto e problema

Ferramentas de IA acrescentam por padrão trailers como `Co-Authored-By` ou linhas "Generated with" em commits e PRs. Isso polui o histórico e não diz o que importa: quem responde pela mudança.

## Decisão

Commit e PR não levam atribuição de IA: nem trailer, nem rodapé, nem prefixo de branch. A pessoa que abre o PR responde por ele. Quando a IA ajudou, isso vai na seção opcional 🤖 Uso de IA do template de PR, com a tarefa, a ferramenta e o modelo.

### Consequências

- Positiva: histórico limpo; responsabilidade clara.
- Positiva: o uso de IA continua visível, no lugar certo e com mais detalhe.
- Negativa: a configuração de cada ferramenta precisa desligar a atribuição (o `ai-setup` já faz isso).
