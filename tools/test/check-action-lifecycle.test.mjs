// Tests for tools/check-action-lifecycle.mjs (I6, 12 Dec 2026). Run: node --test tools/test/
import { test } from 'node:test';
import assert from 'node:assert/strict';
import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';
import YAML from 'yaml';
import { lintEntries, lintAnswerKeysOfApp, lintChildrenOfApp } from '../check-action-lifecycle.mjs';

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

// A child must be a code the app (or its uses:) defines; a name never resolves.
const parent = (kids) => YAML.parse(`- name-code: EAIC1\n  name: Parent\n  component:\n    name-code: EIC1005\n    children-components:\n${kids.map((k) => `      - ${k}`).join('\n')}\n`);
const child = `- name-code: EAIC2\n  name: Child\n  component:\n    name-code: EIC1033\n`;
const childRules = (files, exceptions = []) => lintChildrenOfApp('x/app', files, exceptions).map((p) => p.rule);

test('a child code defined in the app resolves', () => {
  assert.deepEqual(childRules([parent(['EAIC2']), YAML.parse(child)]), []);
});

test('a child code defined nowhere is refused (children-resolve)', () => {
  assert.deepEqual(childRules([parent(['EAIC9'])]), ['children-resolve']);
});

test('a child written as a name is refused (children-code)', () => {
  assert.deepEqual(childRules([parent(['Child'])]), ['children-code']);
});

test('a child named under uses: resolves', () => {
  const app = YAML.parse(`- name-code: EAMV1\n  uses:\n    app: other/app\n    tile: EAIC9\n`);
  assert.deepEqual(childRules([parent(['EAIC9']), app]), []);
});

test('a reasoned exception passes a child that is not defined', () => {
  assert.deepEqual(childRules([parent(['Child'])], [{ app: 'x/app', child: 'Child' }]), []);
});

test('an answer read by name is refused; by code, a free-form map and another app pass', () => {
  const mesh = [
    { 'name-code': 'EAMC1', mesh: { returns: 'EAMV2' } },
    { 'name-code': 'EAMV2', properties: [{ 'name-code': 'EAMVT3', name: 'tell_user' }] },
  ];
  const steps = (key, extra = {}) => [
    {
      'name-code': 'EALC1',
      context: {
        steps: [
          { command: 'mesh-invoke', capability: 'EAMC1', 'assign-to': 'EAIV1', ...extra },
          { command: 'get-map-value', 'target-map': 'EAIV1', key, 'assign-to': 'EAIV9' },
        ],
      },
    },
  ];
  assert.equal(lintAnswerKeysOfApp([mesh, steps('tell_user')])[0].rule, 'answer-by-code');
  assert.deepEqual(lintAnswerKeysOfApp([mesh, steps('eamvt3')]), []);
  assert.deepEqual(lintAnswerKeysOfApp([mesh, steps('tell_user', { app: 'epn/other' })]), []);
  const tile = [{ 'name-code': 'EAIT1', conditions: [{ 'name-code': 'EAIV1.tell_user', value: true }] }];
  assert.equal(lintAnswerKeysOfApp([mesh, steps('eamvt3'), tile]).length, 1);
});

test('together runs calls only, two or more (together-calls)', () => {
  const call = (c) => `      - command: call\n        capability: ${c}\n`;
  assert.deepEqual(rules(entry(`    - command: together\n      steps:\n${call('EALC1')}${call('EALC2')}`)), []);
  assert.deepEqual(rules(entry(`    - command: together\n      steps:\n${call('EALC1')}`)), ['together-calls']);
  assert.deepEqual(rules(entry(`    - command: together\n      steps:\n${call('EALC1')}      - command: copy\n        value: x\n`)), ['together-calls']);
});
