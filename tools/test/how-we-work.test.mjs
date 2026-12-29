// How we work (design 17, 29 Dec 2026): SOPs, runs, problems, what is live and the path.
// Its codes start at 78001. The rule that matters most: only one capability may start work outside a sprint.
import { test } from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { dirname, join } from 'node:path';
import { fileURLToPath } from 'node:url';
import { parse } from 'yaml';

const app = join(dirname(fileURLToPath(import.meta.url)), '..', '..', 'src', 'main', 'contracts', 'community',
  'apps', 'gramx', 'fifty', 'zero', 'fiftygramx', 'portfolio');
const read = (f) => parse(readFileSync(join(app, `ethosapp_${f}.yaml`), 'utf8'));
const files = ['interaction_pages', 'interaction_tiles', 'interaction_components', 'local_variables',
  'local_capabilities', 'mesh_capabilities', 'mesh_variables'];
const data = Object.fromEntries(files.map((f) => [f, read(f)]));
const ours = (code) => /^EA[A-Z]+78\d{3}$/.test(code);
const visit = (node, fn) => {
  if (Array.isArray(node)) node.forEach((n) => visit(n, fn));
  else if (node && typeof node === 'object') { fn(node); Object.values(node).forEach((n) => visit(n, fn)); }
};
const steps = (cap) => { const out = []; visit(cap, (s) => { if (s.command) out.push(s); }); return out; };
const caps = data.local_capabilities;
const mine = caps.filter((c) => ours(c['name-code']));
const door = Object.fromEntries(data.mesh_capabilities.map((c) => [c['name-code'], c.operator]));
const field = {};
visit(data.mesh_variables, (n) => { if (/^EAMVT/.test(n['name-code'] || '')) field[n['name-code']] = n.name; });
const callers = (name) => caps.filter((c) => steps(c).some((s) => s.command === 'mesh-invoke' && door[s.capability] === name));
// What a mesh call sends: the fields put into its request variable.
const sent = (cap) => steps(cap).filter((s) => s.command === 'set-map-value').map((s) => field[s.key]);

test('every code used is defined, and every code defined is used', () => {
  const defined = new Set(); const used = new Set();
  for (const f of files) {
    for (const item of data[f]) {
      const code = item['name-code'];
      if (ours(code)) defined.add(code);
      for (const m of JSON.stringify({ ...item, 'name-code': '' }).toUpperCase().matchAll(/EA(?:IP|IT|IC|IV|LC|MC|MVT|MV)78\d{3}/g)) {
        if (m[0] !== code) used.add(m[0]);
      }
    }
  }
  const fields = new Set(Object.keys(field).filter(ours));
  assert.deepEqual([...used].filter((c) => !defined.has(c) && !fields.has(c)), [], 'used and not defined');
  const root = data.interaction_pages.filter((p) => ours(p['name-code']) && p.navigation).map((p) => p['name-code']);
  assert.equal(root.length, 1, 'one menu entry');
  // A door may be there for an agent only, so doors are left out here.
  assert.deepEqual([...defined].filter((c) => !used.has(c) && !root.includes(c) && !/^EAMC/.test(c)), [], 'defined and never used');
});

test('work starts outside a sprint from one capability, on one page, and it says so', () => {
  const urgent = callers('portfolio.sop.run.urgent');
  assert.equal(urgent.length, 1);
  const code = urgent[0]['name-code'];
  assert.ok(sent(urgent[0]).includes('by'), 'it sends the person');
  assert.ok(!caps.some((c) => steps(c).some((s) => s.command === 'call' && s.capability === code)), 'nothing else calls it');
  assert.ok(!caps.some((c) => c !== urgent[0] && steps(c).some((s) => s.capability === code)));
  const buttons = data.interaction_components.filter((c) => JSON.stringify(c.component).includes(code)).map((c) => c['name-code']);
  assert.equal(buttons.length, 1);
  const has = (items, x) => items.filter((t) => JSON.stringify(t.composition || '').includes(x)).map((t) => t['name-code']);
  const tiles = has(data.interaction_tiles, buttons[0]);
  assert.equal(tiles.length, 1);
  const pages = has(data.interaction_pages, tiles[0]);
  assert.equal(pages.length, 1);
  // Only a person's tap opens it: no page runs it by itself.
  assert.ok(!data.interaction_pages.some((p) => p['on-appear'] === code));
  assert.ok(!data.interaction_pages.some((p) => p['on-appear'] && steps(caps.find((c) => c['name-code'] === p['on-appear']) || {})
    .some((s) => s.command === 'open-page' && s.page === pages[0])));
});

test('a planned run needs the work it is for', () => {
  const [start] = callers('portfolio.sop.run.start');
  const link = steps(start).find((s) => s.command === 'set-map-value' && field[s.key] === 'link');
  assert.ok(steps(start).some((s) => s.command === 'require' && s.condition[0] === link.value));
});

test('every call says who asks, and a failed call stops', () => {
  for (const c of mine) {
    for (const s of steps(c).filter((x) => x.command === 'mesh-invoke')) {
      assert.ok(sent(c).includes('by'), `${c.name} sends by`);
      assert.equal(s['on-error'].at(-1).command, 'return', `${c.name} stops`);
    }
  }
});

test('a company switch forgets every SOP, run, problem and form', () => {
  const cleared = new Set(steps(caps.find((c) => c['name-code'] === 'EALC76330')).map((s) => s.target));
  const left = data.local_variables.filter((v) => ours(v['name-code']) && !cleared.has(v['name-code'])).map((v) => v.name);
  assert.deepEqual(left, ['Work Tab'], 'only the chosen tab stays');
});

test('the path has no tick: a person can put an offer away or change the view, and nothing else', () => {
  for (const c of callers('portfolio.path.set')) {
    assert.deepEqual(sent(c).filter((f) => !['by', 'put_away', 'show'].includes(f)), []);
  }
});

test('the page of what is live says that Run is not connected and claims no figure', () => {
  const words = [];
  for (const c of data.interaction_components.filter((x) => ours(x['name-code']))) {
    visit(c.component, (n) => ['text', 'title', 'body', 'label', 'empty-message'].forEach((k) => {
      if (typeof n[k] === 'string' && !/^EA/.test(n[k])) words.push(n[k]);
    }));
  }
  assert.ok(words.includes('Run is not connected'));
  for (const w of words) assert.doesNotMatch(w, /\bfree\b|uptime|\d+ ?%|\bpoints\b|leaderboard/i);
});
