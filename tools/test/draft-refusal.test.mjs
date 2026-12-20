// Draft my board (EALC31201): a refused scope session must end visibly.
// The operator refuses in its answer (an error and no session), which is not a failed call, so
// the on-error path never runs. Before 20 Dec 2026 the refusal branch was a plain notice with no
// outcome: the button reset and nothing was left under Needs you. These tests keep the branch
// a failure notice plus a blocked outcome.
import { test } from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { dirname, join } from 'node:path';
import { fileURLToPath } from 'node:url';
import { parse } from 'yaml';

const here = dirname(fileURLToPath(import.meta.url));
const file = join(here, '..', '..', 'src', 'main', 'contracts', 'community', 'apps', 'gramx', 'fifty', 'zero',
  'fiftygramx', 'portfolio', 'ethosapp_local_capabilities.yaml');
const caps = parse(readFileSync(file, 'utf8'));
const draft = caps.find((c) => c['name-code'] === 'EALC31201');

// The branch the engine takes when the operator answered with no session.
const refusal = draft.context.steps.find(
  (s) => s.command === 'if' && Array.isArray(s.condition) && s.condition[0] === 'EAIV31211' && s.condition[1] === 'equals' && s.condition[2] === '',
);

test('Draft my board has a refusal branch on the empty session', () => {
  assert.ok(refusal, 'EALC31201 has an if on EAIV31211 equals ""');
  assert.ok(Array.isArray(refusal.then) && refusal.then.length > 0);
});

test('a refusal shows under Needs you as a failure, not a plain notice', () => {
  const notice = refusal.then.find((s) => s.command === 'notify');
  assert.ok(notice, 'the refusal branch notifies');
  assert.equal(notice.kind, 'failure', 'the notice is kind: failure, so it lands under Needs you');
});

test('a refusal ends the step as a blocked outcome the button shows', () => {
  const block = refusal.then.find((s) => s.command === 'require');
  assert.ok(block, 'the refusal branch ends with a require');
  assert.deepEqual(block.condition, ['EAIV31211', 'not-equals', ''], 'it fails exactly when the session is empty');
  assert.ok(typeof block.message === 'string' && block.message.length > 0, 'the require has a sentence for the person');
});

test('the refusal reason is read from the answer, not a transport error', () => {
  const set = refusal.then.find((s) => s.command === 'set' && s.target === 'EAIV27046');
  assert.equal(set.value, 'EAIV31202.eamvt28630', 'the operator error field is the reason');
});

// Release 41: the company's gramx is named on every scope request. The operator judges the session
// against the gramx on the request; without it the daemon used the person's home gramx, where the
// person holds no role, and refused ("holds no role") (the founder's Kiln Studio, 20 Dec 2026).
const portfolioVars = parse(readFileSync(join(here, '..', '..', 'src', 'main', 'contracts', 'community', 'apps', 'gramx', 'fifty', 'zero',
  'fiftygramx', 'portfolio', 'ethosapp_mesh_variables.yaml'), 'utf8'));
const scopeRequestCode = 'EAMVT31166';

test('every scope request names the company gramx', () => {
  // Each step list that sets the person (by) on the scope request must also set the gramx next to it.
  const isSet = (s, key) => s && s.command === 'set-map-value' && s['target-map'] === 'EAIV31201' && s.key === key;
  let byCount = 0;
  const walk = (node) => {
    if (Array.isArray(node)) {
      for (const s of node) {
        if (isSet(s, 'EAMVT28601')) {
          byCount += 1;
          assert.ok(node.some((o) => isSet(o, scopeRequestCode) && o.value === 'EAIV27126.eamvt27182.gramx'),
            'the step list that sets by also sets the company gramx');
        }
      }
    }
    if (node && typeof node === 'object') Object.values(node).forEach(walk);
  };
  walk(caps);
  assert.ok(byCount >= 5, `found ${byCount} scope request set sites`);
});

test('the scope request declares a gramx property', () => {
  const req = portfolioVars.find((v) => v['name-code'] === 'EAMV27396');
  assert.ok(req, 'EAMV27396 exists');
  assert.ok(req.properties.some((p) => p['name-code'] === scopeRequestCode && p.name === 'gramx'), 'gramx property on the scope request');
});

test('a refusal reason shows inline on the Tell Evo page, not only under Needs you', () => {
  const pages = readFileSync(join(here, '..', '..', 'src', 'main', 'contracts', 'community', 'apps', 'gramx', 'fifty', 'zero',
    'fiftygramx', 'portfolio', 'ethosapp_interaction_pages.yaml'), 'utf8');
  const tiles = readFileSync(join(here, '..', '..', 'src', 'main', 'contracts', 'community', 'apps', 'gramx', 'fifty', 'zero',
    'fiftygramx', 'portfolio', 'ethosapp_interaction_tiles.yaml'), 'utf8');
  const comps = readFileSync(join(here, '..', '..', 'src', 'main', 'contracts', 'community', 'apps', 'gramx', 'fifty', 'zero',
    'fiftygramx', 'portfolio', 'ethosapp_interaction_components.yaml'), 'utf8');
  assert.ok(refusal.then.some((s) => s.command === 'set' && s.target === 'EAIV31221' && s.value === 'EAIV27046'), 'the refusal sets the inline text');
  assert.match(comps, /name-code: EAIC31201[\s\S]*?text: EAIV31221/, 'a text component shows EAIV31221');
  assert.match(tiles, /name-code: EAIT31202[\s\S]*?- EAIC31201/, 'the Evo Draft tile includes it');
  assert.match(pages, /name-code: EAIP27071[\s\S]*?- EAIT31202/, 'the Tell Evo page (EAIP27071) shows the Evo Draft tile');
});
