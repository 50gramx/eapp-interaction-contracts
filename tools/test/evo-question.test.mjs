// Evo's question on a draft can be answered on the page (29 Dec 2026).
// The question was announced as "left no draft", and no field took the answer. The hand-off after an
// answer must carry the questions and answers itself: Evo may not read the session without a person.
import { test } from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { dirname, join } from 'node:path';
import { fileURLToPath } from 'node:url';
import { parse } from 'yaml';

const app = join(dirname(fileURLToPath(import.meta.url)), '..', '..', 'src', 'main', 'contracts', 'community',
  'apps', 'gramx', 'fifty', 'zero', 'fiftygramx', 'portfolio');
const read = (f) => parse(readFileSync(join(app, f), 'utf8'));
const caps = read('ethosapp_local_capabilities.yaml');
const cap = (code) => caps.find((c) => c['name-code'] === code);
const flat = (node, out = []) => {
  if (Array.isArray(node)) node.forEach((n) => flat(n, out));
  else if (node && typeof node === 'object') { if (node.command) out.push(node); Object.values(node).forEach((n) => flat(n, out)); }
  return out;
};

test('the answer field and button stand on Check Evo\'s draft only while Evo asks', () => {
  const tile = read('ethosapp_interaction_tiles.yaml').find((t) => t['name-code'] === 'EAIT76330');
  assert.deepEqual(tile.conditions, [{ 'name-code': 'EAIV31202.eamvt28613', value: 'follow_up' }]);
  const page = read('ethosapp_interaction_pages.yaml').find((p) => p['name-code'] === 'EAIP27072');
  assert.ok(page.composition['children-components'].includes('EAIT76330'));
});

test('an answer is required, kept on the session, then handed to Evo', () => {
  const s = flat(cap('EALC76331').context.steps);
  const at = (f) => s.findIndex(f);
  const required = at((x) => x.command === 'require' && x.condition[0] === 'EAIV76335');
  const kept = at((x) => x.command === 'mesh-invoke' && x.capability === 'EAMC27213');
  const handed = at((x) => x.command === 'call' && x.capability === 'EALC31208');
  assert.ok(required >= 0 && required < kept && kept < handed);
  assert.ok(s[kept]['on-error'].some((x) => x.command === 'return'), 'a refused answer is not handed to Evo');
});

test('the hand-off tells Evo the words, the questions and the answers', () => {
  const told = flat(cap('EALC31208').context.steps).find((x) => x.command === 'string-concat' && x.target === 'EAIV31212');
  assert.ok(told.values.includes('EAIV76337') && told.values.includes('EAIV76338'));
  const pairs = flat(cap('EALC76331').context.steps).filter((x) => x.command === 'string-concat' && x.target === 'EAIV76338');
  assert.equal(pairs.length, 3);
  // A new draft starts with no question of an earlier one.
  assert.ok(flat(cap('EALC31201').context.steps).some((x) => x.command === 'set' && x.target === 'EAIV76338' && x.value === ''));
});

test('a question is announced as a question, not as a failure', () => {
  const branches = flat(cap('EALC31208').context.steps).filter((x) => x.command === 'if' && x.condition[2] === 'follow_up');
  assert.equal(branches.length, 2, 'when the turn ends and when its link closes');
  for (const b of branches) {
    assert.equal(b.then[0].text, 'EAIV31213.eamvt28614');
    assert.equal(b.then[0].kind, undefined);
  }
});
