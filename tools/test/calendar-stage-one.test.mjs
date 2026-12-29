// The Calendar app's first real stage (29 Dec 2026): what its contract promises.
// Portfolio learned the hard way that a held company outlives a switch (company-switch.test.mjs) and that a
// time sent without its zone is kept at the wrong hour; Calendar starts with both rules checked.
import { test } from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { dirname, join } from 'node:path';
import { fileURLToPath } from 'node:url';
import { parse } from 'yaml';

const app = join(dirname(fileURLToPath(import.meta.url)), '..', '..', 'src', 'main', 'contracts', 'community',
  'apps', 'gramx', 'fifty', 'zero', 'fiftygramx', 'calendar');
const read = (name) => parse(readFileSync(join(app, `${name}.yaml`), 'utf8'));
const caps = read('ethosapp_local_capabilities');
const vars = read('ethosapp_local_variables');
const comps = read('ethosapp_interaction_components');
const tiles = read('ethosapp_interaction_tiles');
const pages = read('ethosapp_interaction_pages');
const doors = read('ethosapp_mesh_capabilities');
const messages = read('ethosapp_mesh_variables');
const manifest = read('ethosapp');

const visit = (node, fn) => {
  if (Array.isArray(node)) node.forEach((n) => visit(n, fn));
  else if (node && typeof node === 'object') { fn(node); Object.values(node).forEach((n) => visit(n, fn)); }
};
const texts = (node) => {
  const out = [];
  const walk = (n) => {
    if (Array.isArray(n)) n.forEach(walk);
    else if (n && typeof n === 'object') Object.entries(n).forEach(([k, v]) => { out.push(k); walk(v); });
    else if (n !== null && n !== undefined) out.push(String(n));
  };
  walk(node);
  return out;
};
const steps = (cap) => { const out = []; visit(cap.context, (s) => { if (s.command) out.push(s); }); return out; };
const codes = (list) => new Set(list.map((x) => x['name-code']));
const field = (message, name) => messages.find((m) => m['name-code'] === message).properties.find((p) => p.name === name)['name-code'];

test('every code a page, tile, component or action names exists here', () => {
  const known = new Set([...codes(caps), ...codes(vars), ...codes(comps), ...codes(tiles), ...codes(pages), ...codes(doors)]);
  const fields = new Set(messages.flatMap((m) => m.properties.map((p) => p['name-code'].toLowerCase())));
  for (const [where, list] of Object.entries({ caps, comps, pages, manifest, tiles: tiles.filter((t) => !t.uses) })) {
    for (const t of texts(list)) {
      for (const c of t.match(/\bEA(?:IP|IT|IC|IV|LC|MC)\d+/g) || []) assert.ok(known.has(c), `${where} names ${c}, which is not here`);
      for (const f of t.match(/\beamvt\d+/gi) || []) assert.ok(fields.has(f.toLowerCase()), `${where} names ${f}, which no message has`);
    }
  }
});

test('nothing is left over: each component is on a tile, each tile on a page, each variable used', () => {
  const placed = new Set(texts([tiles, comps.map((c) => c.component)]));
  for (const c of codes(comps)) assert.ok(placed.has(c), `${c} is on no tile`);
  const shown = new Set(texts(pages));
  for (const t of codes(tiles)) assert.ok(shown.has(t), `${t} is on no page`);
  const used = texts([caps, comps, tiles, pages, manifest]).join(' ');
  for (const v of codes(vars)) assert.ok(used.includes(v), `${v} is used by nothing`);
});

test('every call names the space, live from the platform and never from a held copy', () => {
  const invokes = caps.flatMap((c) => steps(c).filter((s) => s.command === 'mesh-invoke').map((s) => [c, s]));
  assert.ok(invokes.length >= 7);
  for (const [cap, call] of invokes) {
    const expects = doors.find((d) => d['name-code'] === call.capability).mesh.expects;
    const gramx = field(expects, 'gramx');
    const sent = caps.flatMap(steps).filter((s) => s.command === 'set-map-value' && s['target-map'] === call.request && s.key === gramx);
    assert.ok(sent.length > 0, `${cap['name-code']} names no space for ${call.capability}`);
    for (const s of sent) assert.equal(s.value, 'EAIV62040.working_in');
  }
});

test('an answer that is a refusal is read, for every call', () => {
  for (const c of caps) {
    for (const s of steps(c).filter((x) => x.command === 'mesh-invoke')) {
      const returns = doors.find((d) => d['name-code'] === s.capability).mesh.returns;
      const error = `${s['assign-to']}.${field(returns, 'error').toLowerCase()}`;
      assert.ok(texts(c).includes(error), `${c['name-code']} does not read the refusal of ${s.capability}`);
    }
  }
});

test('a switch forgets the space left', () => {
  const answers = new Set(caps.flatMap(steps).filter((s) => s.command === 'mesh-invoke').map((s) => s['assign-to']));
  const switcher = caps.find((c) => steps(c).some((s) => s.handler === 'person.work-in'));
  const forget = caps.find((c) => c.name === 'Forget The Space Left');
  assert.ok(steps(switcher).some((s) => s.command === 'call' && s.capability === forget['name-code']));
  const cleared = new Set(steps(forget).map((s) => s.target));
  // The answers to an action are read at once, in the step after it; what a page shows must go.
  const read = new Set(texts([comps, tiles]).join(' ').match(/EAIV\d+/g));
  for (const a of answers) if (read.has(a)) assert.ok(cleared.has(a), `${a} outlives a switch`);
});

test('a booking always carries its zone, and says where it was kept', () => {
  const book = caps.find((c) => steps(c).some((s) => s.capability === 'EAMC62002'));
  const all = steps(book);
  const zone = all.find((s) => s.command === 'set-map-value' && s.key === field('EAMV62003', 'tz'));
  assert.ok(all.some((s) => s.command === 'require' && s.condition[0] === zone.value), 'no booking without a zone');
  assert.ok(texts(book).includes(`EAIV62095.${field('EAMV62004', 'gramx').toLowerCase()}`), 'the answer names the space');
});

test('a day, a time or an id is copied as text, never reckoned', () => {
  // The engine's `set` works out a value with - or / in it: "2026-12-10" became 2004.
  const holders = new Set(['EAIV62047', 'EAIV62083', 'EAIV62084', 'EAIV62085', 'EAIV62092', 'EAIV62093', 'EAIV62065', 'EAIV62080']);
  for (const c of caps) {
    for (const s of steps(c)) {
      if (s.command === 'set' && holders.has(s.target)) assert.ok(['', 'today'].includes(s.value), `${c['name-code']} sets ${s.target} from ${s.value}`);
    }
  }
});

test('nothing that does not work is offered', () => {
  const said = [...comps.map((c) => c.component), ...pages.map((p) => p.navigation || {})]
    .flatMap((c) => ['label', 'title', 'text', 'hint-text'].map((k) => c[k]).filter(Boolean)).join('\n').toLowerCase();
  for (const word of ['remind', 'google', 'outlook', 'microsoft', 'zoom', 'join the call', 'free', 'price']) {
    assert.ok(!said.includes(word), `the app says "${word}"`);
  }
  assert.ok(said.includes('email invitations are not connected'));
  for (const door of ['EAMC62007', 'EAMC62008', 'EAMC62009', 'EAMC62012']) {
    assert.ok(!texts(caps).includes(door), `${door} has no working page yet`);
  }
});

test('the bar holds three pages with Evo in the middle, and tablets get a rail', () => {
  const bar = pages.filter((p) => p.navigation?.bar).sort((a, b) => a.navigation.bar - b.navigation.bar);
  assert.deepEqual(bar.map((p) => p.name), ['My calendar', 'Needs your answer', 'Company calendar']);
  assert.equal(manifest.navigation.tablet, 'rail');
  assert.equal(manifest.navigation['centre-action'].label, 'Evo');
});

test('every page says what it shows before sign-in and when the calendar does not answer', () => {
  const out = new Set(tiles.filter((t) => t.name.startsWith('Sign In')).map((t) => t['name-code']));
  assert.equal(out.size, 4);
  for (const p of pages) for (const t of out) assert.ok(p.composition['children-components'].includes(t), `${p.name} has no sign-in`);
  for (const code of ['EAIP62001', 'EAIP62002', 'EAIP62003', 'EAIP62004']) {
    const on = pages.find((p) => p['name-code'] === code).composition['children-components'];
    assert.ok(tiles.some((t) => t.name.endsWith('Failed') && on.includes(t['name-code'])), `${code} hides a failure`);
  }
});

test('no field is named with a word some YAML readers take for true or false', () => {
  // The gram's descriptor is made by such a reader: an unquoted `on` lost its name, and sharing never turned on.
  for (const f of ['ethosapp_mesh_variables.yaml', 'ethosapp_mesh_capabilities.yaml']) {
    const text = readFileSync(join(app, f), 'utf8');
    assert.doesNotMatch(text, /^\s*name: (on|off|yes|no|true|false|y|n)\s*$/im, f);
  }
});
