# 0002. Commit com gitmoji e versão pelo gitmoji

- Status: `aceito`
- Data: `2026-12-27`

## Contexto e problema

Precisávamos de um formato de commit legível no histórico que também decidisse a versão da release sem trabalho manual.

## Decisão

Commit no formato `<gitmoji> [(escopo)]: <assunto>`. O gitmoji decide o tipo da versão: 💥 é major, ✨ é minor, o resto é patch. Nunca `✨ feat:` (o emoji já é o tipo).

### Consequências

- Positiva: o `release.yml` calcula a versão sozinho; o histórico é fácil de ler.
- Negativa: ferramentas de Conventional Commits não entendem o formato sem configuração.

## Opções consideradas

- Conventional Commits (`feat:`, `fix:`): descartado, o time já usava gitmoji e o emoji carrega a mesma informação com menos texto.

## Mais informação

[Commits e gitmoji](../commits-gitmoji.md)
