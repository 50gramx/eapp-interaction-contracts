// Action lifecycle lints (I6, 12 Dec 2026). Design: docs/dev/ACTION_LIFECYCLE_2026-12-12.md
// in epn-daemon.
//
// A tap, submit or change runs a capability; the person must always see how it ended.
// The engine can only show what the contract says, so these checks refuse the contract
// shapes that lose an outcome:
//
//   require-message   every `require` says why, in words the person reads.
//   on-error-return   an `on-error` block ends the capability with `return`. Without it,
//                     the capability carries on after a failed call as if it had
//                     succeeded. (A block that really should carry on says
//                     `continues: true` on its mesh-invoke.)
//   error-to-on-error a mesh-invoke with `error-to` has an `on-error` block to read it.
//   call-on-failure   `on-failure` on a `call` is `continue` (the only value; the default
//                     stops the caller on a failed callee).
//   unknown-command  every step names a command the flow language runs (COMMANDS, below).
//   feedback-keys     a capability's or interaction's `feedback:` block only names the
//                     keys and values the engine reads (busy, success, success-message,
//                     failure, timeout, retry).
//   answer-by-code    an answer's own fields are read by code (eamvt28586), never by name
//                     (tell_user): the engine keys them by code, so a name reads nothing.
//
// usage: node tools/check-action-lifecycle.mjs [contracts-root]
// needs: npm install yaml
import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath, pathToFileURL } from 'node:url';
import YAML from 'yaml';

// The commands the flow language runs: flow-bob's LocalCapabilityComposer registers exactly
// these (local_capability_composer.dart, the _commandProcessors table). A step naming any
// other command is refused here, so it cannot abort a capability at runtime.
const COMMANDS = new Set([
  'require', 'set', 'if', 'get-map-value', 'set-map-value', 'call', 'string-concat',
  'string-replace', 'string-substring', 'string-length', 'list-append', 'list-remove',
  'list-get', 'list-length', 'return', 'platform-invoke', 'platform-subscribe', 'mesh-invoke',
  'mesh-subscribe', 'list-filter', 'list-sort', 'open-page', 'close-page', 'confirm', 'copy',
  'notify', 'together',
]);

const FEEDBACK_VALUES = {
  busy: ['control', 'none'],
  success: ['none', 'toast', 'inline', 'navigate'],
  failure: ['field', 'inline', 'toast'],
};
const TIMEOUT = /^\d+s?$/;
const RETRY = /^\d+$/;

// Returns [{ rule, entry, message }] for one parsed contract file (an array of entries).
export function lintEntries(doc) {
  const problems = [];
  if (!Array.isArray(doc)) return problems;
  for (const entry of doc) {
    if (!entry || typeof entry !== 'object') continue;
    const code = entry['name-code'] ? String(entry['name-code']) : '(no name-code)';
    if (entry.feedback !== undefined) checkFeedback(entry.feedback, code, problems);
    walkCommands(entry, code, problems);
  }
  return problems;
}

function checkFeedback(fb, code, problems) {
  const add = (message) => problems.push({ rule: 'feedback-keys', entry: code, message });
  if (!fb || typeof fb !== 'object' || Array.isArray(fb)) {
    add('feedback must be a map of busy, success, failure, timeout, retry');
    return;
  }
  for (const [key, value] of Object.entries(fb)) {
    if (key in FEEDBACK_VALUES) {
      if (!FEEDBACK_VALUES[key].includes(String(value))) {
        add(`feedback.${key} is "${value}"; expected one of ${FEEDBACK_VALUES[key].join(', ')}`);
      }
    } else if (key === 'timeout') {
      if (!TIMEOUT.test(String(value))) add(`feedback.timeout is "${value}"; expected e.g. 30s`);
    } else if (key === 'success-message') {
      // The text a success shows (success: toast or inline). Plain text, never empty.
      if (typeof value !== 'string' || value.trim() === '') add('feedback.success-message must be non-empty text');
    } else if (key === 'retry') {
      if (!RETRY.test(String(value))) add(`feedback.retry is "${value}"; expected a whole number`);
    } else {
      add(`feedback.${key} is not a key the engine reads`);
    }
  }
}

// Visits every command map under an entry (steps, then, else, on-error, ...).
function walkCommands(node, code, problems) {
  if (Array.isArray(node)) {
    for (const item of node) walkCommands(item, code, problems);
    return;
  }
  if (!node || typeof node !== 'object') return;
  const add = (rule, message) => problems.push({ rule, entry: code, message });
  if (node.command !== undefined) {
    const cmd = String(node.command);
    if (!COMMANDS.has(cmd)) add('unknown-command', `command "${cmd}" is not one the flow language runs`);
    if (cmd === 'require') {
      const msg = typeof node.message === 'string' ? node.message.trim() : '';
      if (msg === '') add('require-message', 'a require has no message; the person would see nothing useful');
    }
    if (cmd === 'mesh-invoke' && node['error-to'] !== undefined && !Array.isArray(node['on-error'])) {
      add('error-to-on-error', `mesh-invoke ${node.capability ?? ''} sets error-to but has no on-error block`);
    }
    if (cmd === 'together' && !(Array.isArray(node.steps) && node.steps.length > 1 && node.steps.every((s) => s?.command === 'call'))) {
      add('together-calls', 'together needs two or more steps, each a call');
    }
    if (cmd === 'call' && node['on-failure'] !== undefined && String(node['on-failure']) !== 'continue') {
      add('call-on-failure', `call ${node.capability ?? ''} on-failure is "${node['on-failure']}"; only continue`);
    }
  }
  if (Array.isArray(node['on-error']) && node['continues'] !== true) {
    const ends = node['on-error'].some((s) => s && typeof s === 'object' && String(s.command) === 'return');
    if (!ends) add('on-error-return', 'on-error block has no return: the capability would carry on after a failure');
  }
  for (const value of Object.values(node)) walkCommands(value, code, problems);
}

// A component's children-components list names the components it renders (EAIC codes). Each
// must be defined in the same app (any contract file of that app's directory), or named under
// the app's uses: block. A child that resolves nowhere renders as nothing on a screen
// (flow-bob reports it at run time; this refuses it at build time). docs/dev/ACTION_LIFECYCLE.
// docs: epn-daemon docs/dev/ACTION_LIFECYCLE_2026-12-12.md (I6, the children rule).
// Returns [{ rule, entry, message }] for one app, given its parsed contract files.
export function lintChildrenOfApp(appDir, docs, exceptions = []) {
  const problems = [];
  const defined = new Set();
  const used = new Set();
  const wanted = [];
  for (const doc of docs) {
    collectUses(doc, used);
    if (!Array.isArray(doc)) continue;
    for (const entry of doc) {
      if (!entry || typeof entry !== 'object') continue;
      if (entry['name-code']) defined.add(String(entry['name-code']));
      const kids = entry.component?.['children-components'];
      if (Array.isArray(kids)) {
        for (const kid of kids) wanted.push({ code: String(kid), entry: String(entry['name-code'] ?? '') });
      }
    }
  }
  for (const w of wanted) {
    if (exceptions.some((e) => appDir.endsWith(e.app) && e.child === w.code)) continue;
    if (!/^EAI[CT]\d+$/.test(w.code)) {
      problems.push({
        rule: 'children-code',
        entry: w.entry,
        message: `child "${w.code}" is a name, not a code (EAIC…); a name never resolves, so it renders as nothing`,
      });
      continue;
    }
    if (!defined.has(w.code) && !used.has(w.code)) {
      problems.push({
        rule: 'children-resolve',
        entry: w.entry,
        message: `child ${w.code} is not defined in this app or named under uses:; it would render as nothing`,
      });
    }
  }
  return problems;
}

// An answer of a mesh capability is keyed by name code at its top (flow-bob, answer_row_names.dart).
// A get-map-value or a "variable.field" that names a declared field by its name reads nothing: a
// story moved without a word, Join opened no room, saved levels never loaded (Portfolio, 24 Dec 2026).
export function lintAnswerKeysOfApp(docs) {
  const problems = [];
  const messages = new Map(); // EAMV code -> Map(field name -> field code)
  const returns = new Map(); // EAMC code -> EAMV code
  for (const doc of docs) {
    if (!Array.isArray(doc)) continue;
    for (const e of doc) {
      if (!e || typeof e !== 'object') continue;
      if (Array.isArray(e.properties)) {
        const fields = e.properties.filter((f) => f?.name && f['name-code']);
        messages.set(String(e['name-code']), new Map(fields.map((f) => [String(f.name), String(f['name-code']).toLowerCase()])));
      }
      if (e.mesh?.returns) returns.set(String(e['name-code']), String(e.mesh.returns));
    }
  }
  const answers = new Map(); // variable -> Map(field name -> field code)
  const visit = (node, see) => {
    if (Array.isArray(node)) node.forEach((n) => visit(n, see));
    else if (node && typeof node === 'object') {
      see(node);
      Object.values(node).forEach((n) => visit(n, see));
    }
  };
  visit(docs, (n) => {
    if ((n.command !== 'mesh-invoke' && n.command !== 'mesh-subscribe') || n.app || !n['assign-to']) return;
    const fields = messages.get(returns.get(String(n.capability)));
    if (fields) answers.set(String(n['assign-to']), fields);
  });
  const check = (entry, variable, field) => {
    const code = answers.get(variable)?.get(field);
    if (code) problems.push({ rule: 'answer-by-code', entry, message: `${variable} is read by "${field}"; its answer has it as ${code}` });
  };
  for (const doc of docs) {
    if (!Array.isArray(doc)) continue;
    for (const e of doc) {
      const entry = String(e?.['name-code'] ?? '');
      visit(e, (n) => {
        if (n.command === 'get-map-value') check(entry, String(n['target-map']), String(n.key));
        for (const v of Object.values(n).flat()) {
          const m = typeof v === 'string' ? /^(EAIV\d+)\.([a-z_]+)(\.|$)/.exec(v) : null;
          if (m) check(entry, m[1], m[2]);
        }
      });
    }
  }
  return problems;
}

// Every code a uses: block names (tile or component), anywhere in a contract document.
function collectUses(node, used) {
  if (Array.isArray(node)) {
    for (const item of node) collectUses(item, used);
    return;
  }
  if (!node || typeof node !== 'object') return;
  for (const [key, value] of Object.entries(node)) {
    if (key === 'uses' && value && typeof value === 'object') {
      for (const v of Object.values(value)) if (typeof v === 'string') used.add(v);
    }
    collectUses(value, used);
  }
}

// tools/children-exceptions.txt: "<app directory suffix> <child as written> # why".
function readChildExceptions() {
  const file = path.join(path.dirname(fileURLToPath(import.meta.url)), 'children-exceptions.txt');
  if (!fs.existsSync(file)) return [];
  return fs
    .readFileSync(file, 'utf8')
    .split('\n')
    .map((l) => l.replace(/#.*$/, '').trim())
    .filter(Boolean)
    .map((l) => {
      const [suffix, ...rest] = l.split(/\s+/);
      return { suffix, child: rest.join(' ') };
    })
    .map((e) => ({ app: e.suffix, child: e.child }));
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

function main() {
  const here = path.dirname(fileURLToPath(import.meta.url));
  const root = process.argv[2] || path.join(here, '..', 'src/main/contracts');
  if (!fs.existsSync(root)) {
    console.error(`::error::${root} not found: wrong contracts root`);
    process.exit(2);
  }
  let count = 0;
  const childExceptions = readChildExceptions();
  const byApp = new Map();
  for (const file of listYaml(root)) {
    let parsed;
    try {
      parsed = YAML.parse(fs.readFileSync(file, 'utf8'));
    } catch {
      continue;
    }
    const dir = path.dirname(file);
    if (!byApp.has(dir)) byApp.set(dir, []);
    byApp.get(dir).push({ file, doc: parsed });
  }
  for (const [dir, files] of byApp) {
    const appKey = dir.split(path.sep).join('/');
    const docs = files.map((f) => f.doc);
    for (const p of [...lintChildrenOfApp(appKey, docs, childExceptions), ...lintAnswerKeysOfApp(docs)]) {
      count++;
      console.log(`::error file=${path.relative(root, dir).split(path.sep).join('/')}::[${p.rule}] ${p.entry}: ${p.message}`);
    }
  }
  for (const file of listYaml(root)) {
    let doc;
    try {
      doc = YAML.parse(fs.readFileSync(file, 'utf8'));
    } catch {
      continue; // a file that does not parse is validate-contracts' failure
    }
    for (const p of lintEntries(doc)) {
      count++;
      const rel = path.relative(root, file).split(path.sep).join('/');
      console.log(`::error file=${rel}::[${p.rule}] ${p.entry}: ${p.message}`);
    }
  }
  if (count > 0) {
    console.error(`${count} action lifecycle problem(s)`);
    process.exit(1);
  }
  console.log('action lifecycle: no problems');
}

if (import.meta.url === pathToFileURL(process.argv[1]).href) main();
