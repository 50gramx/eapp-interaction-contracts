#!/usr/bin/env node
// Rights lint: every CONTROL platform handler an eApp calls must be declared in
// its ethosapp.yaml `rights:` section. READ handlers need no declaration.
// System eApps (identity, epn_*) may call any handler.
//
// The runtime (flow-bob's platform-invoke gate) enforces the same section; this
// lint keeps the contract honest before it ships. Design: docs/dev/APP_GRAM_IDENTITY_HANDOFF_2026-12-12.md.
//
//   node tools/check-rights.mjs [contracts root] [--report]
//
// needs: npm install yaml
import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';
import YAML from 'yaml';

// Last dotted segment of a handler name that only reads. Anything else is a control handler.
export const READ_SEGMENTS = new Set([
    'list', 'latest', 'status', 'get', 'balance', 'summary', 'channels', 'history', 'search',
    'capabilities', 'resources', 'capacity', 'claim_state', 'poll_kyc', 'find', 'familyStatus',
    'keys_status', 'identity', 'open_mail_app', 'open_claim_link', 'navigate', 'open', 'take',
    'wait', 'spoken', 'price_summary', 'list_offers', 'chat', 'run', 'show', 'read', 'count',
]);

// Read handlers whose last segment is ambiguous, pinned here by name.
export const CONTROL_OVERRIDES = new Set([
    'epn.agent.run.dismiss', // dismisses a durable run: a change
    'epn.identity.kyc',      // starts KYC
    'person.scan',           // scans a person's proof
    'person.assert',         // asserts a claim
    'wasm.run',              // executes code
    'epn.wallet.settle',
]);

export function isControl(handler) {
    if (CONTROL_OVERRIDES.has(handler)) return true;
    const last = handler.split('.').pop();
    return !READ_SEGMENTS.has(last);
}

// Only identity and the epn_* system eApps may call any handler without a declaration.
export function isSystem(appName) {
    return appName === 'identity' || /^epn[_-]/.test(appName || '') || appName === 'epn';
}

function collectHandlers(node, out) {
    if (Array.isArray(node)) { for (const n of node) collectHandlers(n, out); return; }
    if (node && typeof node === 'object') {
        if (node.command === 'platform-invoke' && typeof node.handler === 'string') out.add(node.handler);
        for (const v of Object.values(node)) collectHandlers(v, out);
    }
}

function listYaml(dir) {
    const out = [];
    for (const e of fs.readdirSync(dir, { withFileTypes: true })) {
        const full = path.join(dir, e.name);
        if (e.isDirectory()) out.push(...listYaml(full));
        else if (/\.ya?ml$/.test(e.name)) out.push(full);
    }
    return out;
}

// Returns { app, dir, handlers:Set, declared:Set, system:boolean, problems:[] } per eApp directory.
export function auditApps(root) {
    const byDir = new Map();
    for (const file of listYaml(root)) {
        let doc;
        try { doc = YAML.parse(fs.readFileSync(file, 'utf8')); } catch { continue; }
        const dir = path.dirname(file);
        if (!byDir.has(dir)) byDir.set(dir, []);
        byDir.get(dir).push({ file, doc });
    }
    const apps = [];
    for (const [dir, files] of byDir) {
        const main = files.find((f) => path.basename(f.file) === 'ethosapp.yaml');
        if (!main) continue; // not an eApp directory
        const appName = main.doc?.app?.name || path.basename(dir);
        const handlers = new Set();
        for (const f of files) collectHandlers(f.doc, handlers);
        const declared = new Set(Array.isArray(main.doc?.rights?.control) ? main.doc.rights.control : []);
        const system = isSystem(appName);
        const problems = [];
        for (const h of [...handlers].sort()) {
            if (!isControl(h) || system || declared.has(h)) continue;
            problems.push(h);
        }
        apps.push({ app: appName, dir, handlers, declared, system, problems });
    }
    return apps;
}

function main() {
    const here = path.dirname(fileURLToPath(import.meta.url));
    const args = process.argv.slice(2);
    const report = args.includes('--report');
    const root = args.find((a) => !a.startsWith('--')) || path.join(here, '..', 'src/main/contracts');
    if (!fs.existsSync(root)) {
        console.error(`::error::${root} not found: wrong contracts root`);
        process.exit(2);
    }
    const apps = auditApps(root);
    let count = 0;
    for (const a of apps) {
        if (report) {
            const control = [...a.handlers].filter(isControl);
            if (control.length) console.log(`${a.app}\tsystem=${a.system}\tcontrol=${control.length}\tundeclared=${a.problems.length}`);
            continue;
        }
        for (const h of a.problems) {
            count++;
            console.log(`::error file=${path.relative(root, a.dir).split(path.sep).join('/')}::[rights-control] ${a.app} calls control handler "${h}" without declaring it in rights.control`);
        }
    }
    if (!report) {
        console.log(count ? `${count} undeclared control handler(s)` : 'rights: no problems');
        process.exit(count ? 1 : 0);
    }
}

if (process.argv[1] && fileURLToPath(import.meta.url) === path.resolve(process.argv[1])) main();
