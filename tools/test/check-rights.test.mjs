// Tests for tools/check-rights.mjs: READ handlers need no declaration; a CONTROL
// handler must be declared in the eApp's rights.control; system eApps are exempt.
import { test } from 'node:test';
import assert from 'node:assert/strict';
import fs from 'node:fs';
import os from 'node:os';
import path from 'node:path';
import { fileURLToPath } from 'node:url';
import { auditApps, isControl, isSystem } from '../check-rights.mjs';

const here = path.dirname(fileURLToPath(import.meta.url));
const repoRoot = path.join(here, '..', '..', 'src', 'main', 'contracts');

function fixture(files) {
    const root = fs.mkdtempSync(path.join(os.tmpdir(), 'rights-'));
    for (const [rel, text] of Object.entries(files)) {
        const p = path.join(root, rel);
        fs.mkdirSync(path.dirname(p), { recursive: true });
        fs.writeFileSync(p, text);
    }
    return root;
}

const callsControl = (name) =>
    `app:\n  name: ${name}\n`;
const caps = `- name-code: EALC1\n  name: x\n  context:\n    steps:\n      - command: platform-invoke\n        handler: wasm.run\n`;
const readOnly = `- name-code: EALC2\n  name: y\n  context:\n    steps:\n      - command: platform-invoke\n        handler: epn.node.list\n`;

test('read handlers are not control; writes and actions are', () => {
    assert.equal(isControl('epn.node.list'), false);
    assert.equal(isControl('epn.agent.run.latest'), false);
    assert.equal(isControl('browser.navigate'), false);
    assert.equal(isControl('wasm.run'), true);
    assert.equal(isControl('epn.node.start'), true);
    assert.equal(isControl('download.cancel'), true);
    assert.equal(isControl('epn.agent.run.dismiss'), true);
});

test('system eApps are identity and epn_*', () => {
    assert.equal(isSystem('identity'), true);
    assert.equal(isSystem('epn_wallet'), true);
    assert.equal(isSystem('portfolio'), false);
});

test('an undeclared control handler is reported; a declared one is not', () => {
    const bad = fixture({ 'app/ethosapp.yaml': callsControl('shop'), 'app/ethosapp_local_capabilities.yaml': caps });
    const [a] = auditApps(bad);
    assert.deepEqual(a.problems, ['wasm.run']);

    const good = fixture({
        'app/ethosapp.yaml': callsControl('shop') + 'rights:\n  control:\n    - wasm.run\n',
        'app/ethosapp_local_capabilities.yaml': caps,
    });
    const [b] = auditApps(good);
    assert.deepEqual(b.problems, []);
});

test('read handlers need no declaration', () => {
    const r = fixture({ 'app/ethosapp.yaml': callsControl('shop'), 'app/ethosapp_local_capabilities.yaml': readOnly });
    const [a] = auditApps(r);
    assert.deepEqual(a.problems, []);
});

test('a system eApp may call control handlers without declaring them', () => {
    const r = fixture({ 'epn_node/ethosapp.yaml': callsControl('epn_node'), 'epn_node/ethosapp_local_capabilities.yaml': caps });
    const [a] = auditApps(r);
    assert.equal(a.system, true);
    assert.deepEqual(a.problems, []);
});

test('the real contracts tree passes the rights lint', () => {
    const apps = auditApps(repoRoot);
    const bad = apps.filter((a) => a.problems.length).map((a) => `${a.app}: ${a.problems.join(',')}`);
    assert.deepEqual(bad, []);
});
