// 🌳 Nomes de branch — modelo da organização (base: https://conventionalbranch.org, só com os tipos de propósito).
//    Trunks: `prod` (produção, branch padrão) e `sandbox` (teste/staging).
//    feat/ fix/ chore/ nascem de `sandbox` e voltam para `sandbox` (squash).
//    hotfix/ nasce de `prod` e volta para `prod` (squash); depois, back-merge prod → sandbox (merge commit).
//    Prefixos de ferramentas de IA (ai/, claude/, codex/, copilot/, cursor/…) NÃO são usados.
const TRUNKS = ['prod', 'sandbox'];
const TYPES = { feat: 'feature', fix: 'bugfix', hotfix: 'hotfix', chore: 'chore' };
const AI_PREFIXES = ['ai', 'ia', 'claude', 'codex', 'copilot', 'cursor', 'devin', 'jules', 'windsurf', 'aider', 'gemini', 'gpt', 'chatgpt'];
const BOT_PREFIXES = ['dependabot/', 'gh-readonly-queue/'];
// Descrição: chave Jira opcional (ABC-123-) + slug minúsculo com `-`/`.` como separadores simples.
const KEY = '[A-Z][A-Z0-9]+-[0-9]+-';
const SLUG = '[a-z0-9]+(?:[.-][a-z0-9]+)*';
const DESC = new RegExp(`^(?:${KEY})?${SLUG}$`);

// Regex única (usada nos rulesets do Enterprise e no hook local)
const REGEX = `^(?:${TRUNKS.join('|')}|(?:${Object.keys(TYPES).join('|')})/(?:${KEY})?${SLUG}|dependabot/.+|gh-readonly-queue/.+)$`;

function validate(name) {
  if (TRUNKS.includes(name)) return { ok: true, type: 'trunk', errors: [] };
  if (BOT_PREFIXES.some((p) => name.startsWith(p))) return { ok: true, type: 'bot', errors: [] };
  const [prefix, ...rest] = name.split('/');
  const desc = rest.join('/');
  const errors = [];
  if (AI_PREFIXES.includes(prefix.toLowerCase()))
    errors.push(`prefixo "${prefix}/" identifica ferramenta de IA — use o tipo da mudança (feat/, fix/, chore/, hotfix/)`);
  else if (!TYPES[prefix]) errors.push(`prefixo "${prefix}/" inválido — use ${Object.keys(TYPES).map((t) => t + '/').join(', ')}`);
  if (!desc) errors.push('falta a descrição depois do prefixo');
  else if (!DESC.test(desc))
    errors.push('descrição: chave Jira opcional no início (ABC-123-) e depois só minúsculas, números, hífens e pontos, sem separadores duplos nem nas pontas');
  return { ok: !errors.length, type: TYPES[prefix] || null, errors };
}

// Para onde cada branch pode abrir PR. true = permitido; string = motivo da recusa; null = nome inválido.
function allowedTarget(head, base) {
  const h = validate(head);
  if (!h.ok) return null; // erro de nome já é reportado
  if (base === 'prod') {
    if (head === 'sandbox' || h.type === 'hotfix') return true;
    return '`prod` só recebe a promoção de `sandbox` e `hotfix/*` (abra contra `sandbox`)';
  }
  if (base === 'sandbox') {
    if (['feature', 'bugfix', 'chore', 'bot'].includes(h.type) || head === 'prod') return true;
    if (h.type === 'hotfix') return '`hotfix/*` abre PR em `prod`; a correção chega a `sandbox` pelo back-merge `prod` → `sandbox`';
    return '`sandbox` recebe feat/, fix/, chore/, bots e o back-merge de `prod`';
  }
  return true; // PRs empilhados entre branches de trabalho
}

module.exports = { validate, allowedTarget, TRUNKS, TYPES, AI_PREFIXES, REGEX };
