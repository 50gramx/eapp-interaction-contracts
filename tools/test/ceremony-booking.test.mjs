// Booking a ceremony in Calendar (29 Dec 2026): the time goes with the company's zone, the company is named,
// and a refusal is never recorded as a booking.
import { test } from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { dirname, join } from 'node:path';
import { fileURLToPath } from 'node:url';
import { parse } from 'yaml';

const app = join(dirname(fileURLToPath(import.meta.url)), '..', '..', 'src', 'main', 'contracts', 'community',
  'apps', 'gramx', 'fifty', 'zero', 'fiftygramx', 'portfolio');
const caps = parse(readFileSync(join(app, 'ethosapp_local_capabilities.yaml'), 'utf8'));
const steps = caps.find((c) => c['name-code'] === 'EALC28620').context.steps;
const at = (test_) => steps.findIndex(test_);
const booked = at((s) => s.capability === 'EAMC62002');
const recorded = at((s) => s.capability === 'EAMC76300');
const sent = (key) => steps.slice(0, booked).find((s) => s.command === 'set-map-value' && s['target-map'] === 'EAIV28620' && s.key === key)?.value;

test('the time goes with the zone the company works in, and none is guessed', () => {
  const zone = 'EAIV76341.eamvt28335';
  assert.equal(sent('EAMVT62019'), zone);
  const read = at((s) => s.capability === 'EAMC27158');
  const stop = at((s) => s.command === 'if' && s.condition[0] === zone && s.condition[1] === 'equals' && s.condition[2] === '');
  assert.ok(read >= 0 && read < stop && stop < booked);
  assert.equal(steps[stop].then.at(-1).command, 'return');
});

test('the booking and its cancelling name the company in use', () => {
  assert.equal(sent('EAMVT62013'), 'EAIV27050.working_in');
  assert.ok(JSON.stringify(caps).includes('"key":"EAMVT62032","value":"EAIV27050.working_in"'));
});

test('a refusal is said and not recorded as booked', () => {
  const refused = at((s) => s.command === 'if' && s.condition[0] === 'EAIV28621.eamvt62031');
  assert.ok(booked < refused && refused < recorded);
  assert.equal(steps[refused].then.at(-1).command, 'return');
});
