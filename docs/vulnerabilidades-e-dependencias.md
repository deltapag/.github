# Vulnerabilidades e dependências

Em quanto tempo uma falha de segurança é corrigida, quem cuida dos alertas e que dependência pode entrar. Vale para todo repositório da organização: código próprio, bibliotecas, imagens de container, actions e infraestrutura.

## ⏱️ Prazo de correção

O prazo conta da hora em que o alerta aparece (Dependabot, code scanning, gitleaks, scanner de IaC, reporte externo ou pentest) até a correção estar em `prod`.

| Severidade | Exemplos | Em `prod` ou em fluxo de pagamento | Resto |
| --- | --- | --- | --- |
| **Crítica** (CVSS 9.0 ou mais) | Execução remota de código; bypass de autenticação; dado de cartão exposto | **7 dias** | 15 dias |
| **Alta** (7.0 a 8.9) | Injeção com pré-condição; escalação de privilégio | **30 dias** | 30 dias |
| **Média** (4.0 a 6.9) | XSS refletido; vazamento de informação técnica | 90 dias | 90 dias |
| **Baixa** (abaixo de 4.0) | Cabeçalho de segurança ausente | próximo ciclo de manutenção | próximo ciclo |

- Segredo vazado não espera prazo: é incidente SEV1 ([Incidentes](incidentes.md)) e a rotação vem antes de tudo.
- Falha explorada ou com exploit público em uso sobe um degrau e vira incidente.
- O CVSS é o ponto de partida. Quem triaga ajusta pela exposição real: uma falha numa rota interna sem dado sensível pode cair; a mesma falha numa API pública de pagamento sobe.
- Os prazos de crítica e alta atendem o PCI DSS (requisito 6.3.3, correção de crítica em até um mês) com folga.

## 👥 Quem cuida

| O quê | Quem |
| --- | --- |
| Alerta de um repositório | O time dono (`CODEOWNERS` e property `team`) |
| Triagem semanal dos alertas abertos | Uma pessoa do time dono, em rodízio |
| Card | Bug com severidade, sem detalhe explorável e sem segredo |
| Correção | `fix/` para `sandbox` e promoção; `hotfix/` quando a severidade é crítica em `prod` |
| Painel da organização | Um N3 revisa o painel de segurança do GitHub todo mês e cobra o que passou do prazo |

Alerta não se fecha com "dismiss" sem motivo. Valem os motivos do GitHub "risk is tolerable" (com o aceite de risco abaixo), "inaccurate" e "not used" (com a prova), sempre com uma frase de justificativa. "No bandwidth" não é motivo.

## 🧾 Aceitar o risco

Quando não dá para corrigir no prazo, o risco é aceito por escrito, nunca em silêncio:

- card do tipo Chore com a falha, o motivo, a mitigação aplicada (WAF, flag desligada, rota fechada) e a nova data;
- aprovado por um N3 que não é do time dono;
- prazo máximo de 90 dias, renovável uma vez. Depois disso, a correção é obrigatória ou o componente sai de `prod`.

Crítica em escopo PCI não tem aceite de risco: corrige ou desliga.

## 📦 Dependências

### O que pode entrar

- **Mantida:** release nos últimos 12 meses, mais de um mantenedor ativo ou uma organização por trás.
- **Usada:** adoção ampla, ou motivo escrito no PR para não ser.
- **Sem vulnerabilidade conhecida** de severidade alta ou crítica na versão que entra.
- **Licença permitida** (tabela abaixo).
- Dependência nova em fluxo de autenticação, criptografia ou pagamento é revisada antes do merge, com o motivo no PR. Regra do [Code review](code-review.md).

### Licenças

| Situação | Licenças |
| --- | --- |
| Permitidas | MIT, Apache-2.0, BSD-2-Clause, BSD-3-Clause, ISC, 0BSD, Unlicense, CC0-1.0, Python-2.0, Zlib |
| Com revisão | MPL-2.0, LGPL-2.1, LGPL-3.0, EPL-2.0, CC-BY-4.0: podem entrar sem modificar o código delas e sem copiar para dentro do nosso |
| Proibidas em código distribuído ou servido | GPL-2.0, GPL-3.0, AGPL-3.0, SSPL-1.0, BUSL-1.1, licença sem identificação |

"Distribuído ou servido" inclui app mobile, binário entregue a cliente, terminal POS e API acessível por terceiros (por causa da AGPL). Ferramenta só de desenvolvimento, que não vai no artefato, pode usar licença com revisão.

### Como manter

- **Lockfile commitado** em todo projeto. Instalação de CI com o comando que respeita o lockfile (`npm ci`, `pnpm install --frozen-lockfile`, `uv sync --frozen`, `composer install`).
- **Dependabot ligado** com `target-branch: sandbox` e o prefixo `⬆️ (deps):` no commit. O modelo está em [docs/templates/dependabot.yml](templates/dependabot.yml). Os alertas de segurança e o Dependabot security updates ficam ligados em todo repositório.
- **Actions fixadas por SHA**, com a versão num comentário (`uses: org/action@<sha> # vX.Y.Z`). Ferramenta baixada por script tem versão e checksum fixos.
- **Imagem de container** com tag fixa e digest, base mínima e varredura no CI.
- PR do Dependabot com atualização de segurança tem o mesmo prazo da severidade. PR de versão sem falha pode ser agrupado e entrar no ciclo normal.
- Atualização major passa pelo mesmo review de uma mudança de código.

## 🔎 Varredura

| Varredura | Onde |
| --- | --- |
| Segredo | `gitleaks` no `pre-commit` e no CI |
| Dependência | Dependabot alerts e security updates |
| Código | CodeQL ou o scanner da stack, quando o repositório tem |
| IaC | `checkov` e `tflint` nos repositórios de Terraform |
| Container | varredura da imagem no CI ou no registry |

Desligar uma varredura ou suprimir um achado sem o id da regra e uma justificativa é proibido. A regra completa está na baserule de segurança do `ai-setup`.

## Mais

- [Incidentes e postmortem](incidentes.md)
- [Política de segurança](../SECURITY.md): reporte externo e prazos de resposta.
- [Classificação de dados](classificacao-de-dados.md)
