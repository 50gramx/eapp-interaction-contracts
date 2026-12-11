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
  'notify',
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
