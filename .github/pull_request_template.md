## O que muda e por quê

## Card

Card Jira: DPDEV-

Convenção: <https://github.com/deltapag/.github/blob/prod/docs/jira.md>

## Tipo

- [ ] feat
- [ ] fix
- [ ] chore

## Branch de destino

`prod` é o branch padrão. Ao abrir um PR de trabalho, o GitHub mira `prod`. Mude o destino para `sandbox`. Se o destino continuar `prod`, o check `pr-conventions` falha.

Marque só a opção que descreve este PR.

- [ ] Trabalho: a branch saiu de `sandbox`, o destino foi reapontado para `sandbox`, merge por squash
- [ ] Promoção: origem `sandbox`, destino `prod`, merge commit, sem squash
- [ ] Não usei `hotfix/`, `release/` nem `feature/`

Modelo: <https://github.com/deltapag/.github/blob/prod/docs/branches-e-releases.md>

## Como foi testado

Evidências (links de CI ou screenshots):

## Checklist

- [ ] Testes e lint passaram
- [ ] Nenhum segredo ou `.env` real foi commitado
- [ ] Infra: conta AWS explícita (`350601004467` ou outra), custo estimado, o que é reversível e o rollback
- [ ] Migrações de banco revisadas
- [ ] Impacto de LGPD/PCI considerado
- [ ] Documentação atualizada
- [ ] Commits no formato gitmoji, assunto em inglês, corpo em português

Commits: <https://github.com/deltapag/.github/blob/prod/docs/commits-gitmoji.md>
Segredos: <https://github.com/deltapag/.github/blob/prod/docs/compartilhamento-de-segredos.md>
