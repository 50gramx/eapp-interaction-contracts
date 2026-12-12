#!/usr/bin/env node
// Rights lint: every platform handler an eApp calls must be in the platform handler
// registry, and every CONTROL handler must be declared in the eApp's ethosapp.yaml
// `rights.control`. READ handlers need no declaration. System eApps (identity, epn_*)
// may call any control handler.
//
// The registry is the single source of each handler's class (read | control) and owner.
// It is exported from eapp-live (assets/platform_handlers.json, schema epn.platform_handlers.v1),
// and the runtime (flow-bob's platform-invoke gate, via eapp-live) reads the same file. A
// handler the registry does not list is an error: nothing is classed by its name.
// Design: epn-daemon docs/dev/APP_GRAM_IDENTITY_HANDOFF_2026-12-12.md.
//
//   node tools/check-rights.mjs [contracts root] [--registry <file>] [--report]
//
// Default registry: tools/platform_handlers.json, the public projection of eapp-live's
// assets/platform_handlers.json (schema, rule, and per handler class and owner). eapp-live's
// Validate job checks the copy against its source. Regenerate it from eapp-live with
// tool/ci/platform_handlers_projection.mjs --out <this file>.
// needs: npm install yaml
import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';
import YAML from 'yaml';

export const REGISTRY_SCHEMA = 'epn.platform_handlers.v1';

const here = path.dirname(fileURLToPath(import.meta.url));
export const DEFAULT_REGISTRY = path.join(here, 'platform_handlers.json');

// Reads the registry into a Map of handler name -> { class, owner }. Throws on a bad file.
export function loadRegistry(file = DEFAULT_REGISTRY) {
    if (!fs.existsSync(file)) {
        throw new Error(`platform handler registry not found at ${file}; restore tools/platform_handlers.json or pass --registry`);
    }
    const doc = JSON.parse(fs.readFileSync(file, 'utf8'));
    if (doc.schema !== REGISTRY_SCHEMA) throw new Error(`registry schema "${doc.schema}", expected ${REGISTRY_SCHEMA}`);
    const out = new Map();
    for (const [name, v] of Object.entries(doc.handlers || {})) {
        if (v?.class !== 'read' && v?.class !== 'control') throw new Error(`handler "${name}" has class "${v?.class}"`);
        if (!v.owner) throw new Error(`handler "${name}" has no owner`);
        out.set(name, { class: v.class, owner: v.owner });
    }
    return out;
}

// Only identity and the epn_* system eApps may call any control handler without a declaration.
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

// Returns { app, dir, handlers:Set, declared:Set, system, problems:[] } per eApp directory.
// A problem is `unknown:<handler>` (not in the registry), `undeclared:<handler>` (a control
// handler the eApp does not declare), or `unknown-declared:<handler>` (declared, not in the registry).
export function auditApps(root, registry) {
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
            const entry = registry.get(h);
            if (!entry) { problems.push(`unknown:${h}`); continue; }
            if (entry.class === 'control' && !system && !declared.has(h)) problems.push(`undeclared:${h}`);
        }
        for (const h of [...declared].sort()) {
            if (!registry.has(h)) problems.push(`unknown-declared:${h}`);
        }
        apps.push({ app: appName, dir, handlers, declared, system, problems });
    }
    return apps;
}

function main() {
    const args = process.argv.slice(2);
    const report = args.includes('--report');
    const regIdx = args.indexOf('--registry');
    const registryFile = regIdx >= 0 ? args[regIdx + 1] : DEFAULT_REGISTRY;
    const root = args.find((a, i) => !a.startsWith('--') && i !== regIdx + 1) || path.join(here, '..', 'src/main/contracts');
    if (!fs.existsSync(root)) {
        console.error(`::error::${root} not found: wrong contracts root`);
        process.exit(2);
    }
    let registry;
    try {
        registry = loadRegistry(registryFile);
    } catch (e) {
        console.error(`::error::${e.message}`);
        process.exit(2);
    }
    const apps = auditApps(root, registry);
    let count = 0;
    for (const a of apps) {
        if (report) {
            const control = [...a.handlers].filter((h) => registry.get(h)?.class === 'control');
            if (control.length) console.log(`${a.app}\tsystem=${a.system}\tcontrol=${control.length}\tproblems=${a.problems.length}`);
            continue;
        }
        for (const p of a.problems) {
            count++;
            const rel = path.relative(root, a.dir).split(path.sep).join('/');
            console.log(`::error file=${rel}::[rights] ${a.app}: ${p}`);
        }
    }
    if (!report) {
        console.log(count ? `${count} rights problem(s)` : 'rights: no problems');
        process.exit(count ? 1 : 0);
    }
}

if (process.argv[1] && fileURLToPath(import.meta.url) === path.resolve(process.argv[1])) main();
