// Tests for tools/check-rights.mjs. The class of each handler comes from the platform
// handler registry (tools/platform_handlers.json, a copy of eapp-live's), never from its name.
import { test } from 'node:test';
import assert from 'node:assert/strict';
import fs from 'node:fs';
import os from 'node:os';
import path from 'node:path';
import { fileURLToPath } from 'node:url';
import { auditApps, loadRegistry, isSystem, DEFAULT_REGISTRY } from '../check-rights.mjs';

const here = path.dirname(fileURLToPath(import.meta.url));
const repoRoot = path.join(here, '..', '..', 'src', 'main', 'contracts');
const registryFile = process.env.RIGHTS_REGISTRY || DEFAULT_REGISTRY;

// A small registry for the fixtures: the classes are declared here, not inferred.
const registry = new Map([
    ['test.list', { class: 'read', owner: 'test' }],
    ['test.run', { class: 'read', owner: 'test' }], // a name that looks like an action but is read
    ['test.wipe', { class: 'control', owner: 'test' }], // a name that looks like a read but is control
    ['wasm.run', { class: 'control', owner: 'test' }],
]);

function fixture(files) {
    const root = fs.mkdtempSync(path.join(os.tmpdir(), 'rights-'));
    for (const [rel, text] of Object.entries(files)) {
        const p = path.join(root, rel);
        fs.mkdirSync(path.dirname(p), { recursive: true });
        fs.writeFileSync(p, text);
    }
    return root;
}

const appYaml = (name, rights = '') => `app:\n  name: ${name}\n${rights}`;
const caps = (...handlers) => handlers
    .map((h, i) => `- name-code: EALC${i}\n  name: x\n  context:\n    steps:\n      - command: platform-invoke\n        handler: ${h}\n`)
    .join('');

test('the class comes from the registry: a control name with a read entry is read', () => {
    const r = fixture({ 'shop/ethosapp.yaml': appYaml('shop'), 'shop/ethosapp_local_capabilities.yaml': caps('test.run') });
    const [a] = auditApps(r, registry);
    assert.deepEqual(a.problems, []);
});

test('an undeclared control handler is reported; a declared one is not', () => {
    const bad = fixture({ 'shop/ethosapp.yaml': appYaml('shop'), 'shop/ethosapp_local_capabilities.yaml': caps('wasm.run') });
    assert.deepEqual(auditApps(bad, registry)[0].problems, ['undeclared:wasm.run']);

    const good = fixture({
        'shop/ethosapp.yaml': appYaml('shop', 'rights:\n  control:\n    - wasm.run\n'),
        'shop/ethosapp_local_capabilities.yaml': caps('wasm.run'),
    });
    assert.deepEqual(auditApps(good, registry)[0].problems, []);
});

test('a handler the registry does not list is an error, even when it reads like a read', () => {
    const r = fixture({ 'shop/ethosapp.yaml': appYaml('shop'), 'shop/ethosapp_local_capabilities.yaml': caps('test.unlisted.list') });
    assert.deepEqual(auditApps(r, registry)[0].problems, ['unknown:test.unlisted.list']);
});

test('a declared handler the registry does not list is an error', () => {
    const r = fixture({ 'shop/ethosapp.yaml': appYaml('shop', 'rights:\n  control:\n    - test.typo\n') });
    assert.deepEqual(auditApps(r, registry)[0].problems, ['unknown-declared:test.typo']);
});

test('a system eApp may call a control handler without declaring it', () => {
    const r = fixture({ 'epn_node/ethosapp.yaml': appYaml('epn_node'), 'epn_node/ethosapp_local_capabilities.yaml': caps('test.wipe') });
    const [a] = auditApps(r, registry);
    assert.equal(a.system, true);
    assert.deepEqual(a.problems, []);
});

test('system eApps are identity and epn_*', () => {
    assert.equal(isSystem('identity'), true);
    assert.equal(isSystem('epn_wallet'), true);
    assert.equal(isSystem('portfolio'), false);
});

test('the registry loads, and a wrong schema is refused', () => {
    const reg = loadRegistry(registryFile);
    assert.ok(reg.get('epn.node.list'));
    const bad = fixture({ 'r.json': JSON.stringify({ schema: 'x', handlers: {} }) });
    assert.throws(() => loadRegistry(path.join(bad, 'r.json')), /schema/);
});

test('the real contracts tree passes the rights lint against the exported registry', () => {
    const apps = auditApps(repoRoot, loadRegistry(registryFile));
    const bad = apps.filter((a) => a.problems.length).map((a) => `${a.app}: ${a.problems.join(',')}`);
    assert.deepEqual(bad, []);
});
