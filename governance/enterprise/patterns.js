#!/usr/bin/env node
// 🧩 Gera as regex dos rulesets a partir das MESMAS fontes do CI (gitmojis.json e lib/branch.cjs),
//    para o que o GitHub barra no push ser idêntico ao que o check `conventions` valida.
//    Só usa sintaxe comum (sem lookbehind/escapes \u) para ser aceita pelo motor de regex dos rulesets.
const path = require('path');
const root = path.join(__dirname, '../..');
const gitmoji = require(path.join(root, '.github/scripts/lib/gitmoji.cjs'));
const branch = require(path.join(root, '.github/scripts/lib/branch.cjs'));

const COMMIT = gitmoji.COMMIT_REGEX; // <gitmoji> [(escopo)]: <assunto> — mesma regra do hook e do check `conventions`
const AI = `(?i)co-authored-by\\s*:.*(?:${gitmoji.AI_IDENT})|(?:generated-by|assisted-by|ai-assisted)\\s*:.*(?:${gitmoji.AI_TOOLS}|noreply@anthropic\\.com)|🤖|(?:generated|written|created|made|gerado|escrito|criado|feito)\\s+(?:with|by|using|com|por|usando)\\s+(?:a\\s+|o\\s+)?(?:${gitmoji.AI_TOOLS}|ai|ia)\\b`;

module.exports = { COMMIT, AI, BRANCH: branch.REGEX };
if (require.main === module) console.log(JSON.stringify(module.exports, null, 2));
