// 😜 Assunto de commit e título de PR: `<gitmoji> [(escopo)]: <assunto>` (gitmoji de https://gitmoji.dev)
//    Assunto em PT-BR ou inglês, no imperativo, começando com minúscula (acentos valem), ≤ 72 caracteres, sem ponto final.
//    ex.: ✨ (auth): add login page · 🐛: corrige sobreposição do header · ♻️ (billing): extract fee service
//    Recusado: `<emoji> <tipo>:` (✨ feat: …), shortcode (:bug: …), assunto com maiúscula.
const fs = require('fs');
const path = require('path');

const LIST = JSON.parse(fs.readFileSync(path.join(__dirname, '../../gitmoji/gitmojis.json'), 'utf8')).gitmojis;
const norm = (s) => s.replace(/\uFE0F/g, '');
const BY_EMOJI = new Map(LIST.map((g) => [norm(g.emoji), g]));
const EMOJIS_BY_LEN = [...BY_EMOJI.keys()].sort((a, b) => b.length - a.length);
const MAX_SUBJECT = 72;
// Minúsculas ASCII e latinas acentuadas (à-ö, ø-ÿ) — mesma classe na regex dos rulesets (patterns.js).
const LOWER = 'a-zà-öø-ÿ';
const SCOPE = '[a-z0-9][a-z0-9._/-]*';

// Atribuição de autoria a IA — nunca entra em commits.
// Co-authored-by só conta como IA pela identidade da ferramenta (e-mail do fornecedor, conta [bot], nome do produto);
// um nome de pessoa que coincide com o de uma ferramenta (Devin Souza, Claude Martins) não é IA.
const AI_TOOLS = 'claude|anthropic|copilot|openai|chatgpt|gpt-?\\d|codex|cursor|gemini|devin|windsurf|codeium|aider|tabnine';
const AI_IDENT = [
  '@anthropic\\.com', '@openai\\.com', '@cursor\\.com', 'cursoragent@', '@aider\\.chat',
  'copilot@github\\.com', '[0-9]+\\+copilot@users\\.noreply\\.github\\.com', 'github copilot', 'copilot[^<\\n]*\\[bot\\]',
  'devin-ai-integration\\[bot\\]', 'copilot-swe-agent\\[bot\\]', 'sourcery-ai\\[bot\\]',
  'gemini[^<\\n]*<[^>\\n]*@google\\.com', 'claude code', 'chatgpt',
].join('|');
const AI_TRAILER = new RegExp(`^\\s*co-authored-by\\s*:.*(${AI_IDENT})`, 'i');
const AI_DECLARED = new RegExp(`^\\s*(generated-by|assisted-by|ai-assisted)\\s*:.*(${AI_TOOLS}|\\bai\\b|\\bia\\b)`, 'i');
// "Generated with" só como a linha do bot (🤖 Generated with [Claude Code]…); prosa comum não conta.
const AI_FOOTER = /^\s*(🤖\s*generated\s+with\b|generated\s+with\s+\[?(claude code|github copilot|chatgpt|codex|cursor))/i;

function parseHeader(header) {
  const h = norm(header);
  const e = EMOJIS_BY_LEN.find((x) => h.startsWith(x));
  if (!e) return { error: 'não começa com um gitmoji válido (veja https://gitmoji.dev)' };
  const gitmoji = BY_EMOJI.get(e);
  const rest = h.slice(e.length);
  if (/^ [A-Za-z]+:/.test(rest)) return { gitmoji, error: 'não use `<emoji> <tipo>:` (ex.: `✨ feat:`) — formato: `<gitmoji> [(escopo)]: <assunto>`' };
  const m = rest.match(new RegExp(`^(?: \\((${SCOPE})\\))?: (\\S.*)$`));
  if (!m) return { gitmoji, error: 'formato esperado: `<gitmoji> [(escopo)]: <assunto>` (escopo minúsculo, `: ` antes do assunto)' };
  return { gitmoji, scope: m[1] || null, subject: m[2] };
}

// Regras do assunto (depois de `: `)
function subjectErrors(raw) {
  const errors = [];
  const subject = raw.replace(/ \(#\d+\)$/, ''); // sufixo " (#123)" que o GitHub põe no squash não conta
  if (!new RegExp(`^[${LOWER}]`).test(subject)) errors.push('o assunto começa com letra minúscula (ex.: `add login`, `corrige cálculo`)');
  if ([...subject].length > MAX_SUBJECT) errors.push(`assunto com mais de ${MAX_SUBJECT} caracteres`);
  if (/\.$/.test(subject)) errors.push('o assunto não termina com ponto');
  return errors;
}

// Retorna as linhas de atribuição a IA encontradas na mensagem
function aiAttribution(message) {
  return message.split(/\r?\n/).filter((l) => AI_TRAILER.test(l) || AI_DECLARED.test(l) || AI_FOOTER.test(l));
}

// Remove só trailers/rodapés de atribuição (o que as ferramentas inserem sozinhas)
function stripAiTrailers(message) {
  const kept = message.split(/\r?\n/).filter((l) => !(AI_TRAILER.test(l) || AI_DECLARED.test(l) || AI_FOOTER.test(l)));
  return kept.join('\n').replace(/\n{3,}/g, '\n\n').replace(/\s+$/, '') + '\n';
}

// ctx: { pr: true } aceita fixup!/squash!/merge de "Update branch" (somem no squash)
function validate(message, ctx = {}) {
  const errors = [];
  const lines = message.replace(/^#.*$/gm, '').trim().split(/\r?\n/);
  const header = (lines[0] || '').trim();
  if (!header) return { errors: ['mensagem vazia'] };
  if (ctx.pr && /^(fixup|squash|amend)! /.test(header)) return { errors: [], skipped: true };
  if (ctx.pr && /^Merge (branch|remote-tracking branch|pull request) /.test(header)) return { errors: [], skipped: true };

  const p = parseHeader(header);
  if (p.error) errors.push(p.error);
  else errors.push(...subjectErrors(p.subject));
  if (lines.length > 1 && lines[1].trim() !== '') errors.push('deixe uma linha em branco entre o cabeçalho e o corpo');
  const ai = aiAttribution(message);
  if (ai.length) errors.push(`não mencione autoria de IA no commit: ${ai.map((l) => `"${l.trim()}"`).join(', ')}`);
  return { errors, ...p };
}

// Regex do cabeçalho para os rulesets do GitHub (patterns.js): mesma regra do validate(), só com sintaxe comum
// (sem lookbehind, sem \u, sem flags). O motor do ruleset testa a mensagem inteira, por isso o fim é `\n` ou `$`.
const esc = (s) => s.replace(/[.*+?^${}()|[\]\\]/g, '\\$&');
const COMMIT_REGEX = (() => {
  const forms = new Set();
  for (const g of LIST) { forms.add(g.emoji); forms.add(norm(g.emoji)); }
  const emojis = [...forms].sort((a, b) => b.length - a.length).map(esc).join('|');
  const subject = `[${LOWER}](?:[^\\n]{0,${MAX_SUBJECT - 2}}[^.\\n])?(?: \\(#[0-9]+\\))?(?:\\n|$)`;
  return `^(?:(?:${emojis})\uFE0F?(?: \\(${SCOPE}\\))?: ${subject}|(?:fixup|squash|amend)! |Merge (?:branch|remote-tracking branch|pull request) )`;
})();

// SemVer pelo gitmoji do assunto: 💥 major · ✨ minor · qualquer outro patch
function bumpOf(header) {
  const g = parseHeader(header).gitmoji;
  const e = g ? norm(g.emoji) : null;
  return e === '💥' ? 'major' : e === '✨' ? 'minor' : 'patch';
}

module.exports = { LIST, parseHeader, validate, bumpOf, COMMIT_REGEX, aiAttribution, stripAiTrailers, AI_TOOLS, AI_IDENT, norm, BY_EMOJI, LOWER, SCOPE, MAX_SUBJECT };
