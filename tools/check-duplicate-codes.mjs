// Cross-app duplicate name-codes (11 Dec 2026), extended 23 Dec 2026 with three checks on the
// same walk (within one app, repeated fields in a message, fields that disagree across messages).
//
// A top-level `- name-code: XXXX` in an app's contract file DEFINES that code. Within one
// app the validator (tools/validate-contracts.rb) already refuses a repeat. Across apps,
// nothing did: elastic and bridge both used EAMC72001-72xxx until 1f599e3, and the mesh
// door EAMC9003 sits in both epn_deployments and fiftygramx/sites. The generated mesh
// registry keys doors by code, so a shared code is one door for two apps.
//
// Every family is checked (EAMC EAMV EAMVT EAIC EAIT EAIP EAIV EALC EALV ...). The checks:
//   1. a code defined in apps that are not all listed for it fails (cross-app);
//   2. a code defined twice inside one app fails (in-app);
//   3. a message (an entry with properties) that repeats a field code or a field name fails;
//   4. a field code defined in two messages with a different name or type fails (field-clash).
// Anything that existed on the day a check was added is listed, exactly, in
// tools/duplicate-codes-exceptions.txt. A listed line that no longer occurs is a warning.
//
// usage: node tools/check-duplicate-codes.mjs [contracts-root] [--list]
//   --list prints every current cross-app duplicate in exceptions-file format.
// needs: npm install yaml
import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';
import YAML from 'yaml';

const here = path.dirname(fileURLToPath(import.meta.url));
const EXCEPTIONS_FILE = path.join(here, 'duplicate-codes-exceptions.txt');
const KINDS = ['in-app', 'field-dup', 'field-name-dup', 'field-clash'];

// Pure analysis over already-parsed files: [{app, file, doc}] (doc = parsed YAML array).
// Returns the cross-app duplicates and the violations of checks 2-4 as keys.
export function analyse(files) {
  const defs = new Map(); // code -> Map(app -> [basename])
  const messages = []; // {app, code, fields: [{code, name, type}]}
  for (const { app, file, doc } of files) {
    if (!Array.isArray(doc)) continue;
    for (const entry of doc) {
      if (!entry || typeof entry !== 'object' || !entry['name-code']) continue;
      const code = String(entry['name-code']);
      if (!defs.has(code)) defs.set(code, new Map());
      const apps = defs.get(code);
      if (!apps.has(app)) apps.set(app, []);
      apps.get(app).push(path.basename(file));
      if (Array.isArray(entry.properties)) {
        messages.push({
          app,
          code,
          fields: entry.properties
            .filter((p) => p && typeof p === 'object' && p['name-code'])
            .map((p) => ({ code: String(p['name-code']), name: String(p.name ?? ''), type: String(p.type ?? '') })),
        });
      }
    }
  }
  const crossApp = [];
  const violations = new Map(); // key -> {kind, text}
  const add = (key, text) => violations.set(key, text);

  for (const [code, apps] of defs) {
    if (apps.size > 1) crossApp.push({ code, apps: [...apps.keys()].sort() });
    for (const [app, list] of apps) {
      if (list.length > 1) add(`in-app ${code}|${app}`, `${code} is defined ${list.length} times in ${app}`);
    }
  }
  crossApp.sort((a, b) => a.code.localeCompare(b.code));

  const fieldDefs = new Map(); // field code -> Set of "name|type"
  for (const m of messages) {
    const byCode = new Map();
    const byName = new Map();
    for (const f of m.fields) {
      byCode.set(f.code, (byCode.get(f.code) || 0) + 1);
      if (f.name) byName.set(f.name, (byName.get(f.name) || 0) + 1);
      if (!fieldDefs.has(f.code)) fieldDefs.set(f.code, new Map());
      const shape = `${f.name}|${f.type}`;
      const seen = fieldDefs.get(f.code);
      seen.set(shape, (seen.get(shape) || 0) + 1);
    }
    for (const [c, n] of byCode) if (n > 1) add(`field-dup ${m.app}|${m.code}|${c}`, `message ${m.code} in ${m.app} repeats field code ${c} (${n} times)`);
    for (const [nm, n] of byName) if (n > 1) add(`field-name-dup ${m.app}|${m.code}|${nm}`, `message ${m.code} in ${m.app} repeats field name "${nm}" (${n} times)`);
  }
  for (const [c, shapes] of fieldDefs) {
    if (shapes.size > 1) add(`field-clash ${c}`, `field code ${c} is defined with ${shapes.size} different names or types: ${[...shapes.keys()].join(' ; ')}`);
  }
  return { crossApp, violations };
}

// Exceptions. Cross-app lines: "CODE app1,app2 # reason". Other lines: "<kind> <key> # reason",
// where the key is written exactly as the check prints it (fields separated by |).
export function parseExceptions(text) {
  const cross = new Map();
  const other = new Set();
  for (const raw of text.split('\n')) {
    const line = raw.replace(/\r/g, '').replace(/\s+#.*$/, '').trim();
    if (!line || line.startsWith('#')) continue;
    const [first, ...rest] = line.split(/\s+/);
    if (KINDS.includes(first)) other.add(`${first} ${rest.join(' ')}`);
    else cross.set(first, new Set(rest.join('').split(',')));
  }
  return { cross, other };
}

// Returns {failures: [crossApp...], otherFailures: [text], stale: [key]}.
export function judge(analysis, exceptions) {
  const failures = [];
  let grandfathered = 0;
  for (const d of analysis.crossApp) {
    const ok = exceptions.cross.get(d.code);
    if (ok && d.apps.every((a) => ok.has(a))) grandfathered++;
    else failures.push(d);
  }
  const otherFailures = [];
  const seen = new Set();
  for (const [key, text] of analysis.violations) {
    seen.add(key);
    if (exceptions.other.has(key)) grandfathered++;
    else otherFailures.push(`${key.split(' ')[0]}: ${text}`);
  }
  const stale = [...exceptions.other].filter((id) => !seen.has(id));
  return { failures, otherFailures, stale, grandfathered };
}

export function readAll(appsRoot, unreadable = []) {
  const out = [];
  const walk = (dir) => {
    for (const e of fs.readdirSync(dir, { withFileTypes: true })) {
      const full = path.join(dir, e.name);
      if (e.isDirectory()) walk(full);
      else if (/\.ya?ml$/.test(e.name)) {
        let doc;
        try {
          doc = YAML.parse(fs.readFileSync(full, 'utf8'));
        } catch (e) {
          // Its codes cannot be checked, and the app would drop the file whole. The Ruby validator says so
          // too, but only after the push; on 26 Dec 2026 a file went out that way and blanked every page.
          unreadable.push({ file: full, why: String(e.message).split('\n')[0] });
          continue;
        }
        out.push({ app: path.relative(appsRoot, path.dirname(full)).split(path.sep).join('/'), file: full, doc });
      }
    }
  };
  walk(appsRoot);
  return out;
}

function main() {
  const args = process.argv.slice(2);
  const list = args.includes('--list');
  const root = args.find((a) => !a.startsWith('--')) || path.join(here, '..', 'src/main/contracts');
  const appsRoot = path.join(root, 'community', 'apps');
  if (!fs.existsSync(appsRoot)) {
    console.error(`::error::${appsRoot} not found: wrong contracts root`);
    process.exit(2);
  }
  const unreadable = [];
  const analysis = analyse(readAll(appsRoot, unreadable));
  if (list) {
    for (const d of analysis.crossApp) console.log(`${d.code} ${d.apps.join(',')}`);
    process.exit(0);
  }
  const exceptions = parseExceptions(fs.existsSync(EXCEPTIONS_FILE) ? fs.readFileSync(EXCEPTIONS_FILE, 'utf8') : '');
  const j = judge(analysis, exceptions);
  for (const d of j.failures) {
    console.log(`::error::name-code ${d.code} is defined in ${d.apps.length} apps: ${d.apps.join(', ')}. Give each app its own code (or list the exact apps in tools/duplicate-codes-exceptions.txt if that is intended).`);
  }
  for (const t of j.otherFailures) console.log(`::error::${t}. Fix it, or list the exact key in tools/duplicate-codes-exceptions.txt.`);
  const known = fs.readFileSync(path.join(here, 'known-invalid-contracts.txt'), 'utf8').split(/\r?\n/)
    .map((l) => l.split(/\s+#/)[0].trim()).filter((l) => l && !l.startsWith('#'));
  const broken = unreadable.filter((u) => !known.some((k) => u.file.split(path.sep).join('/').endsWith(k.replace(/^src\/main\/contracts\//, ''))));
  for (const u of broken) console.log(`::error::${u.file} does not read as YAML: ${u.why}`);
  for (const s of j.stale) console.log(`::warning::exceptions line no longer occurs: ${s}. Remove it.`);
  const byFamily = {};
  for (const d of analysis.crossApp) {
    const f = d.code.match(/^[A-Z]+/)[0];
    byFamily[f] = (byFamily[f] || 0) + 1;
  }
  const summary = Object.entries(byFamily).map(([f, n]) => `${f} ${n}`).join(', ');
  const failed = j.failures.length + j.otherFailures.length + broken.length;
  console.log(`${analysis.crossApp.length} code(s) defined in more than one app (${summary || 'none'}); ${j.grandfathered} grandfathered, ${failed} not allowed.`);
  if (failed) process.exit(1);
}

if (process.argv[1] && fileURLToPath(import.meta.url) === path.resolve(process.argv[1])) main();
