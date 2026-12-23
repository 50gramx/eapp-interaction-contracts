// Lists the name-codes that a branch removes against a base (default origin/main). Warns only:
// some removals are meant, so this never fails. 23 Dec 2026.
//
// usage: node tools/check-removed-name-codes.mjs [base-ref] [contracts-root]
//   base-ref defaults to origin/main; contracts-root defaults to src/main/contracts (in this checkout).
// needs: git on PATH; npm install yaml
import { execFileSync } from 'node:child_process';
import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';
import YAML from 'yaml';

const here = path.dirname(fileURLToPath(import.meta.url));
const repo = path.join(here, '..');

// name-code -> "app|file" for every top-level definition in the given list of {path, text}.
export function definedCodes(files) {
  const out = new Map();
  for (const { path: p, text } of files) {
    let doc;
    try {
      doc = YAML.parse(text);
    } catch {
      continue;
    }
    if (!Array.isArray(doc)) continue;
    for (const entry of doc) {
      if (entry && typeof entry === 'object' && entry['name-code']) {
        out.set(String(entry['name-code']), p);
      }
    }
  }
  return out;
}

// Codes defined at the base but not in the branch.
export function removedCodes(baseFiles, headFiles) {
  const base = definedCodes(baseFiles);
  const head = definedCodes(headFiles);
  return [...base.keys()].filter((c) => !head.has(c)).sort().map((c) => ({ code: c, file: base.get(c) }));
}

const git = (...args) => execFileSync('git', args, { cwd: repo, encoding: 'utf8', maxBuffer: 1 << 28 });

function listBase(ref, subtree) {
  const names = git('ls-tree', '-r', '--name-only', ref, '--', subtree).split('\n').filter((n) => /\.ya?ml$/.test(n));
  return names.map((n) => ({ path: n, text: git('show', `${ref}:${n}`) }));
}

// This checkout's working files (uncommitted edits count).
function listHead(subtree) {
  const names = git('ls-files', '--', subtree).split('\n').filter((n) => /\.ya?ml$/.test(n));
  return names.map((n) => ({ path: n, text: fs.readFileSync(path.join(repo, n), 'utf8') }));
}

function main() {
  const args = process.argv.slice(2);
  const base = args[0] || 'origin/main';
  const subtree = (args[1] || 'src/main/contracts').split(path.sep).join('/');
  const removed = removedCodes(listBase(base, subtree), listHead(subtree));
  for (const r of removed) {
    console.log(`::warning::name-code ${r.code} is on ${base} (${r.file}) and not on this branch. Keep it unless the removal is meant.`);
  }
  console.log(`${removed.length} name-code(s) removed against ${base}; warning only.`);
}

if (process.argv[1] && fileURLToPath(import.meta.url) === path.resolve(process.argv[1])) main();
