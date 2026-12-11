// Tests for tools/check-action-lifecycle.mjs (I6, 12 Dec 2026). Run: node --test tools/test/
import { test } from 'node:test';
import assert from 'node:assert/strict';
import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';
import YAML from 'yaml';
import { lintEntries } from '../check-action-lifecycle.mjs';

const here = path.dirname(fileURLToPath(import.meta.url));
const rules = (yaml) => lintEntries(YAML.parse(yaml)).map((p) => p.rule);
const entry = (steps) => `- name-code: EALC1\n  context:\n    steps:\n${steps}`;

test('a require with no message is refused; with a message it passes', () => {
  assert.deepEqual(rules(entry(`    - command: require\n      condition: [a, equals, b]\n`)), ['require-message']);
  assert.deepEqual(rules(entry(`    - command: require\n      condition: [a, equals, b]\n      message: Pick one first\n`)), []);
});

test('an on-error block with no return is refused, unless continues is true', () => {
  const bare = `    - command: mesh-invoke\n      capability: EAMC1\n      error-to: EAIV1\n      on-error:\n      - command: notify\n        text: EAIV1\n`;
  assert.deepEqual(rules(entry(bare)), ['on-error-return']);
  const withReturn = bare + `      - command: return\n`;
  assert.deepEqual(rules(entry(withReturn)), []);
  const continues = bare.replace('      capability: EAMC1', '      continues: true\n      capability: EAMC1');
  assert.deepEqual(rules(entry(continues)), []);
});

test('error-to without on-error is refused', () => {
  const step = `    - command: mesh-invoke\n      capability: EAMC1\n      error-to: EAIV1\n`;
  assert.deepEqual(rules(entry(step)), ['error-to-on-error']);
});

test('call on-failure: only continue is allowed', () => {
  assert.deepEqual(rules(entry(`    - command: call\n      capability: EALC2\n      on-failure: continue\n`)), []);
  assert.deepEqual(rules(entry(`    - command: call\n      capability: EALC2\n      on-failure: ignore\n`)), ['call-on-failure']);
});

test('feedback keys and values the engine reads are accepted; others refused', () => {
  const ok = `- name-code: EALC1\n  feedback:\n    busy: control\n    success: none\n    failure: field\n    timeout: 30s\n    retry: 0\n  context:\n    steps: []\n`;
  assert.deepEqual(rules(ok), []);
  const badValue = ok.replace('failure: field', 'failure: banner');
  assert.deepEqual(rules(badValue), ['feedback-keys']);
  const badKey = ok.replace('retry: 0', 'retries: 0');
  assert.deepEqual(rules(badKey), ['feedback-keys']);
});

test('the Portfolio capability file passes every lint', () => {
  const file = path.join(here, '..', '..', 'src/main/contracts/community/apps/gramx/fifty/zero/fiftygramx/portfolio/ethosapp_local_capabilities.yaml');
  const doc = YAML.parse(fs.readFileSync(file, 'utf8'));
  assert.deepEqual(lintEntries(doc), []);
});

test('a command the flow language does not run is refused (unknown-command)', () => {
  assert.deepEqual(rules(entry(`    - command: set-text-controller\n      controller: EAIV1\n`)), ['unknown-command']);
  assert.deepEqual(rules(entry(`    - command: set\n      target: EAIV1\n      value: x\n`)), []);
});

test('a success-message is accepted as text; an empty one is refused', () => {
  const doc = (msg) => `- name-code: EALC1
  feedback:
    success: inline
    success-message: ${msg}
  context:
    steps: []
`;
  assert.deepEqual(rules(doc('"Terms saved"')), []);
  assert.deepEqual(rules(doc('""')), ['feedback-keys']);
});
