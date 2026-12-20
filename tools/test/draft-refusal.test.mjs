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
