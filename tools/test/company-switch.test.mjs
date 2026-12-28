// A company switch forgets what the app holds of the company left (29 Dec 2026).
// After Settings was opened in company A, a switch to B left A's settings answer, and Kanban, Roadmap,
// TOWS and the draft requests sent A as their company; the gram refused them.
import { test } from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { dirname, join } from 'node:path';
import { fileURLToPath } from 'node:url';
import { parse } from 'yaml';

const app = join(dirname(fileURLToPath(import.meta.url)), '..', '..', 'src', 'main', 'contracts', 'community',
  'apps', 'gramx', 'fifty', 'zero', 'fiftygramx', 'portfolio');
const caps = parse(readFileSync(join(app, 'ethosapp_local_capabilities.yaml'), 'utf8'));
const mesh = parse(readFileSync(join(app, 'ethosapp_mesh_variables.yaml'), 'utf8'));
const FORGET = 'EALC76330';

const visit = (node, fn) => {
  if (Array.isArray(node)) node.forEach((n) => visit(n, fn));
  else if (node && typeof node === 'object') { fn(node); Object.values(node).forEach((n) => visit(n, fn)); }
};
const steps = (cap) => { const out = []; visit(cap.context, (s) => { if (s.command) out.push(s); }); return out; };
const forget = caps.find((c) => c['name-code'] === FORGET);
const cleared = new Set(steps(forget || { context: {} }).map((s) => s.target));

test('every capability that moves to another company forgets the one left', () => {
  const switchers = caps.filter((c) => steps(c).some((s) => s.command === 'platform-invoke' &&
    ['person.work-in', 'epn.gramx.work_in'].includes(s.handler) &&
    // Archive asks for the company already in use again, to read the list: not a move.
    s.params.gramx !== 'EAIV27050.working_in'));
  assert.deepEqual(switchers.map((c) => c['name-code']).sort(), ['EALC27355', 'EALC27560', 'EALC28902']);
  for (const c of switchers) {
    assert.ok(steps(c).some((s) => s.command === 'call' && s.capability === FORGET), `${c['name-code']} calls ${FORGET}`);
  }
});

test('every company sent from held data is forgotten', () => {
  const company = new Set();
  visit(mesh, (n) => { if (n.name === 'gramx' && n['name-code']) company.add(n['name-code'].toUpperCase()); });
  const held = new Set();
  for (const c of caps) {
    for (const s of steps(c)) {
      if (s.command === 'set-map-value' && company.has(String(s.key).toUpperCase())) held.add(String(s.value).split('.')[0]);
    }
  }
  assert.ok(held.size > 0);
  for (const v of held) assert.ok(cleared.has(v), `${v} is forgotten`);
});

test('a page that keeps its last document forgets it', () => {
  // Load pages take the first document only when none is held: a held id of company A would be asked of B.
  let found = 0;
  for (const c of caps) {
    for (const s of steps(c)) {
      if (s.command !== 'if' || !Array.isArray(s.condition) || s.condition[1] !== 'equals' || s.condition[2] !== '') continue;
      visit(s.then, (n) => {
        if (n.command === 'set' && n.target === s.condition[0] && /^EAIV\d+\[0\]\.id$/.test(String(n.value))) {
          found += 1;
          assert.ok(cleared.has(n.target), `${c['name-code']}: ${n.target} is forgotten`);
        }
      });
    }
  }
  assert.ok(found > 0);
});
