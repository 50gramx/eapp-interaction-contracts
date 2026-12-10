// Cross-app duplicate name-codes (11 Dec 2026).
//
// A top-level `- name-code: XXXX` in an app's contract file DEFINES that code. Within one
// app the validator (tools/validate-contracts.rb) already refuses a repeat. Across apps,
// nothing did: elastic and bridge both used EAMC72001-72xxx until 1f599e3, and the mesh
// door EAMC9003 sits in both epn_deployments and fiftygramx/sites. The generated mesh
// registry keys doors by code, so a shared code is one door for two apps.
//
// Every family is checked (EAMC EAMV EAMVT EAIC EAIT EAIP EAIV EALC EALV ...). A code
// defined in apps that are not all listed for it in tools/duplicate-codes-exceptions.txt
// fails the build. A new duplicate, or an existing one spreading to a new app, fails.
// The exceptions list grandfathers what existed on 11 Dec 2026; remove a line when one
// app renumbers. Other teams' apps are not renumbered to clear it.
//
// usage: node tools/check-duplicate-codes.mjs [contracts-root] [--list]
//   --list prints every current duplicate in exceptions-file format (to regenerate it).
// needs: npm install yaml
import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';
import YAML from 'yaml';

const here = path.dirname(fileURLToPath(import.meta.url));
const args = process.argv.slice(2);
const list = args.includes('--list');
const root = args.find((a) => !a.startsWith('--')) || path.join(here, '..', 'src/main/contracts');
const appsRoot = path.join(root, 'community', 'apps');
const exceptionsFile = path.join(here, 'duplicate-codes-exceptions.txt');

// code -> Map(app -> [files])
const defs = new Map();
function walk(dir) {
  for (const e of fs.readdirSync(dir, { withFileTypes: true })) {
    const full = path.join(dir, e.name);
    if (e.isDirectory()) walk(full);
    else if (/\.ya?ml$/.test(e.name)) readFile(full);
  }
}
function readFile(file) {
  let doc;
  try {
    doc = YAML.parse(fs.readFileSync(file, 'utf8'));
  } catch {
    return; // a file that does not parse is the validator's failure, not this check's
  }
  if (!Array.isArray(doc)) return;
  const app = path.relative(appsRoot, path.dirname(file)).split(path.sep).join('/');
  for (const entry of doc) {
    if (!entry || typeof entry !== 'object' || !entry['name-code']) continue;
    const code = String(entry['name-code']);
    if (!defs.has(code)) defs.set(code, new Map());
    const apps = defs.get(code);
    if (!apps.has(app)) apps.set(app, []);
    apps.get(app).push(path.basename(file));
  }
}

if (!fs.existsSync(appsRoot)) {
  console.error(`::error::${appsRoot} not found: wrong contracts root`);
  process.exit(2);
}
walk(appsRoot);

// Duplicates = a code defined in more than one app.
const dups = [];
for (const [code, apps] of defs) {
  if (apps.size > 1) dups.push({ code, apps: [...apps.keys()].sort() });
}
dups.sort((a, b) => a.code.localeCompare(b.code));

if (list) {
  for (const d of dups) console.log(`${d.code} ${d.apps.join(',')}`);
  process.exit(0);
}

// Exceptions: "CODE app1,app2 # reason". Allowed only for exactly the apps listed.
const allowed = new Map();
if (fs.existsSync(exceptionsFile)) {
  for (const raw of fs.readFileSync(exceptionsFile, 'utf8').split('\n')) {
    const line = raw.replace(/\s+#.*$/, '').trim();
    if (!line || line.startsWith('#')) continue;
    const [code, apps] = line.split(/\s+/);
    allowed.set(code, new Set(apps.split(',')));
  }
}

const failures = [];
const byFamily = {};
for (const d of dups) {
  const family = d.code.match(/^[A-Z]+/)[0];
  byFamily[family] = (byFamily[family] || 0) + 1;
  const ok = allowed.get(d.code);
  const grandfathered = ok && d.apps.every((a) => ok.has(a));
  if (!grandfathered) failures.push(d);
}

for (const d of failures) {
  console.log(`::error::name-code ${d.code} is defined in ${d.apps.length} apps: ${d.apps.join(', ')}. Give each app its own code (or list the exact apps in tools/duplicate-codes-exceptions.txt if that is intended).`);
}
const summary = Object.entries(byFamily).map(([f, n]) => `${f} ${n}`).join(', ');
console.log(`${dups.length} code(s) defined in more than one app (${summary || 'none'}); ${dups.length - failures.length} grandfathered, ${failures.length} not allowed.`);
if (failures.length) process.exit(1);
