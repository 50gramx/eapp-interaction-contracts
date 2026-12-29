// Identity, Devices: the apps the person approved are read first, and a list that could not be read says
// so. Before 29 Dec 2026 the section went away without a word and an app in use was missed.
import { test } from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { dirname, join } from 'node:path';
import { fileURLToPath } from 'node:url';
import { parse } from 'yaml';

const app = join(dirname(fileURLToPath(import.meta.url)), '..', '..',
    'src/main/contracts/community/apps/gramx/fifty/zero/fiftygramx/identity');
const read = (part) => parse(readFileSync(join(app, `ethosapp_${part}.yaml`), 'utf8'));
const byCode = (part, code) => read(part).find((x) => x['name-code'] === code);
const KNOWN = 'EAIV31337';

test('every outcome of reading the approved apps is shown on Devices', () => {
    const steps = byCode('local_capabilities', 'EALC31329').context.steps;
    const mesh = steps.find((s) => s.command === 'mesh-invoke');
    const answer = steps.find((s) => s.command === 'if' && s.then.some((t) => t.command === 'if')).then.find((t) => t.command === 'if');
    const outcomes = [mesh['on-error'], answer.then, answer.else ?? []]
        .map((branch) => branch.find((s) => s.command === 'set' && s.target === KNOWN)?.value);
    assert.deepEqual(outcomes, ['no', 'yes', 'no']);

    const tiles = read('interaction_tiles');
    const onDevices = byCode('interaction_pages', 'EAIP31004').composition['children-components'];
    for (const value of ['yes', 'no']) {
        const shown = tiles.filter((t) => onDevices.includes(t['name-code'])
            && t.conditions?.some((c) => c['name-code'] === KNOWN && c.value === value));
        assert.equal(shown.length, 1, `one section when the list is "${value}"`);
        assert.ok(shown[0].composition['children-components'].includes('EAIC31341'), 'it has the heading');
    }
});

test('the approved apps do not wait for the grams to answer', () => {
    const steps = byCode('local_capabilities', 'EALC31323').context.steps;
    const apps = steps.findIndex((s) => s.capability === 'EALC31329');
    const grams = steps.findIndex((s) => s.capability === 'EAMC17001');
    assert.ok(apps >= 0 && apps < grams);
});
