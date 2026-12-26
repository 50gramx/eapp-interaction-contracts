// Tests for tools/check-duplicate-codes.mjs (23 Dec 2026). Run: node --test tools/test/
import { test } from 'node:test';
import assert from 'node:assert/strict';
import { analyse, judge, parseExceptions } from '../check-duplicate-codes.mjs';

const file = (app, doc, name = 'x.yaml') => ({ app, file: `/c/${app}/${name}`, doc });
const msg = (code, properties) => ({ 'name-code': code, type: 'ELVT1021', modelled: true, properties });
const field = (code, name, type = 'ELVT1007') => ({ 'name-code': code, name, type });
const run = (files, exceptionsText = '') => judge(analyse(files), parseExceptions(exceptionsText));

test('a code defined in two apps fails unless the exact apps are listed', () => {
  const files = [file('a', [{ 'name-code': 'EAIC1' }]), file('b', [{ 'name-code': 'EAIC1' }])];
  assert.equal(run(files).failures.length, 1);
  assert.equal(run(files, 'EAIC1 a,b  # reason').failures.length, 0);
  assert.equal(run(files, 'EAIC1 a  # reason').failures.length, 1);
});

test('a code defined twice inside one app fails, and an exception keeps it', () => {
  const files = [file('a', [{ 'name-code': 'EALC1' }], 'one.yaml'), file('a', [{ 'name-code': 'EALC1' }], 'two.yaml')];
  const j = run(files);
  assert.deepEqual(j.otherFailures.map((t) => t.split(':')[0]), ['in-app']);
  assert.equal(run(files, 'in-app EALC1|a  # reason').otherFailures.length, 0);
});

test('a message that repeats a field code fails; a repeated field name fails too', () => {
  const byCode = [file('a', [msg('EAMV1', [field('EAMVT1', 'role'), field('EAMVT1', 'other')])])];
  assert.ok(run(byCode).otherFailures.some((t) => /repeats field code EAMVT1/.test(t)));
  const byName = [file('a', [msg('EAMV1', [field('EAMVT1', 'role'), field('EAMVT2', 'role')])])];
  assert.ok(run(byName).otherFailures.some((t) => /repeats field name "role"/.test(t)));
  assert.equal(run(byName, 'field-name-dup a|EAMV1|role  # reason').otherFailures.length, 0);
});

test('one field code in two messages with the same name and type passes; a different name or type fails', () => {
  const same = [file('a', [msg('EAMV1', [field('EAMVT9', 'by')]), msg('EAMV2', [field('EAMVT9', 'by')])])];
  assert.equal(run(same).otherFailures.length, 0);
  const clash = [file('a', [msg('EAMV1', [field('EAMVT9', 'by')]), msg('EAMV2', [field('EAMVT9', 'input')])])];
  assert.match(run(clash).otherFailures[0], /field code EAMVT9 is defined with 2 different names or types/);
  const typed = [file('a', [msg('EAMV1', [field('EAMVT9', 'by', 'ELVT1007')]), msg('EAMV2', [field('EAMVT9', 'by', 'ELVT1002')])])];
  assert.equal(run(typed).otherFailures.length, 1);
  assert.equal(run(clash, 'field-clash EAMVT9  # reason').otherFailures.length, 0);
});

test('an exception that no longer occurs is reported as stale, not failed', () => {
  const j = run([file('a', [msg('EAMV1', [field('EAMVT9', 'by')])])], 'field-clash EAMVT9  # gone');
  assert.equal(j.otherFailures.length, 0);
  const stale = run([file('a', [msg('EAMV1', [field('EAMVT9', 'by')])])], 'field-clash EAMVT7  # gone');
  assert.deepEqual(stale.stale, ['field-clash EAMVT7']);
});

test('exception lines with CRLF endings and reasons parse to their apps and keys', () => {
  const p = parseExceptions('# header\r\nEAIC1 a,b  # grandfathered\r\nfield-clash EAMVT9  # reason\r\n');
  assert.deepEqual([...p.cross.get('EAIC1')], ['a', 'b']);
  assert.ok(p.other.has('field-clash EAMVT9'));
});

test('a file that does not read is reported, not skipped in silence', async () => {
  const { mkdtempSync, writeFileSync } = await import('node:fs');
  const { tmpdir } = await import('node:os');
  const { join } = await import('node:path');
  const { readAll } = await import('../check-duplicate-codes.mjs');
  const dir = mkdtempSync(join(tmpdir(), 'codes-'));
  writeFileSync(join(dir, 'tiles.yaml'), '- name-code: EAIT1\n  about: Only when one is planned: select it\n');
  const unreadable = [];
  readAll(dir, unreadable);
  assert.equal(unreadable.length, 1);
});
