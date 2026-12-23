// Tests for tools/check-field-order.mjs (23 Dec 2026). Run: node --test tools/test/
import { test } from 'node:test';
import assert from 'node:assert/strict';
import { baseCommit, judge, messagesOf, parseExceptions } from '../check-field-order.mjs';

const f = (code, type = 'ELVT1007', more = {}) => ({ 'name-code': code, name: code.toLowerCase(), type, ...more });
const app = (...properties) => messagesOf([{ app: 'a', doc: [{ 'name-code': 'EAMV1', properties }] }]);
const fails = (before, after, ex = '') => judge(before, after, parseExceptions(ex)).failures;

test('the same fields, or new ones at the end, pass', () => {
  assert.deepEqual(fails(app(f('A'), f('B')), app(f('A'), f('B'))), []);
  assert.deepEqual(fails(app(f('A'), f('B')), app(f('A'), f('B'), f('C'), f('D'))), []);
});

test('a new field first or in the middle fails, and names the place', () => {
  assert.deepEqual(fails(app(f('A'), f('B')), app(f('N'), f('A'), f('B'))), ['a|EAMV1 field 1: A:ELVT1007 -> N:ELVT1007']);
  assert.deepEqual(fails(app(f('A'), f('B')), app(f('A'), f('N'), f('B'))), ['a|EAMV1 field 2: B:ELVT1007 -> N:ELVT1007']);
});

test('a changed order, code or type, a list made of one value, and a removed field fail', () => {
  const was = app(f('A'), f('B'));
  assert.equal(fails(was, app(f('B'), f('A'))).length, 1);
  assert.equal(fails(was, app(f('A'), f('X'))).length, 1);
  assert.equal(fails(was, app(f('A'), f('B', 'ELVT1002'))).length, 1);
  assert.equal(fails(was, app(f('A'), f('B', 'ELVT1007', { repeated: true }))).length, 1);
  assert.deepEqual(fails(was, app(f('A'))), ['a|EAMV1 field 2: B:ELVT1007 -> removed']);
});

test('a renamed field keeps its place and passes', () => {
  assert.deepEqual(fails(app(f('A')), app({ ...f('A'), name: 'other' })), []);
});

test('a new message and a removed message pass; the same code in another app is another message', () => {
  const other = messagesOf([{ app: 'b', doc: [{ 'name-code': 'EAMV1', properties: [f('Z')] }] }]);
  assert.deepEqual(fails(app(f('A')), other), []);
});

test('a message whose fields come from its default value is checked too', () => {
  const m = (value) => messagesOf([{ app: 'a', doc: [{ 'name-code': 'EAMV1', default: { value } }] }]);
  assert.deepEqual(fails(m({ x: 1 }), m({ x: 1, y: 'n' })), []);
  assert.equal(fails(m({ x: 1 }), m({ y: 'n', x: 1 })).length, 1);
});

test('an exception allows only the exact break it names', () => {
  const line = 'a|EAMV1 field 1: A:ELVT1007 -> N:ELVT1007';
  assert.deepEqual(fails(app(f('A')), app(f('N'), f('A')), `${line}  # reason`), []);
  assert.equal(fails(app(f('A')), app(f('M'), f('A')), `${line}  # reason`).length, 1);
});

test('the base is the commit asked for, else the merge base, else the commit before', () => {
  const git = (merge) => (...a) => (a[0] === 'merge-base' ? merge : a[1] === 'HEAD' ? 'head' : a[2]);
  assert.equal(baseCommit(git('old'), ''), 'old');
  assert.equal(baseCommit(git('head'), ''), 'HEAD~1^{commit}');
  assert.equal(baseCommit(git('old'), 'abc'), 'abc^{commit}');
  assert.equal(baseCommit(git('old'), '0000000'), 'old');
});
