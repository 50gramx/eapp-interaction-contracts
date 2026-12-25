// Tests for src/main/handoff/handoff.v1.json: the handoff contract between a
// store app and the Identity app (docs/dev/APP_GRAM_IDENTITY_HANDOFF_2026-12-12.md).
import { test } from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { dirname, join } from 'node:path';
import { fileURLToPath } from 'node:url';

const here = dirname(fileURLToPath(import.meta.url));
const contract = JSON.parse(readFileSync(join(here, '..', '..', 'src', 'main', 'handoff', 'handoff.v1.json'), 'utf8'));

// Checks one message against the contract's required fields and rules. Returns a list of problems.
export function checkRequest(req, now = Date.parse('2026-12-12T10:00:00Z')) {
    const problems = [];
    for (const f of contract.request.required) if (!(f in req)) problems.push(`missing ${f}`);
    if (req.v !== 1) problems.push('v must be 1');
    if (!contract.actions[req.action]) problems.push(`unknown action ${req.action}`);
    if (!req.scope || req.scope.length === 0) problems.push('scope must be non-empty');
    if (req.nonce && Buffer.from(req.nonce, 'base64url').length < 16) problems.push('nonce under 16 bytes');
    if (req.issued_at && req.expires_at) {
        const life = (Date.parse(req.expires_at) - Date.parse(req.issued_at)) / 1000;
        if (!(life > 0 && life <= 300)) problems.push('expires_at must be 1 to 300 seconds after issued_at');
        if (Date.parse(req.expires_at) <= now) problems.push('request already expired');
    }
    if (req.subject && !req.subject.person_did && !req.subject.gramx) problems.push('subject needs person_did or gramx');
    return problems;
}

export function checkAnswer(ans, req) {
    const problems = [];
    for (const f of contract.answer.required) if (!(f in ans)) problems.push(`missing ${f}`);
    if (!['approved', 'denied', 'expired'].includes(ans.decision)) problems.push('decision must be approved, denied or expired');
    if (req && ans.nonce !== req.nonce) problems.push('nonce does not match the request');
    if (req && ans.action !== req.action) problems.push('action does not match the request');
    if (ans.decision === 'approved' && req?.action === 'sign-in' && !ans.claims) problems.push('approved sign-in needs claims');
    return problems;
}

const nonce = Buffer.alloc(18, 7).toString('base64url');
const sample = () => ({
    v: 1,
    action: 'sign-in',
    requester: { brand_id: 'portfolio', bundle_id: 'com.fiftygramx.fifty.zero.portfolio', gram_did: 'did:epn:node:example' },
    subject: { person_did: 'did:epn:user:example' },
    scope: ['sign-in.basic'],
    nonce,
    issued_at: '2026-12-12T10:00:00Z',
    expires_at: '2026-12-12T10:02:00Z',
    return_to: { universal_link: 'https://50gramx.com/handoff/v1/return', app_scheme: 'fiftygramx-portfolio://handoff' },
    signature: 'sig-placeholder',
    payload_b64: 'payload-placeholder',
});

test('contract declares the three actions with their answer types', () => {
    assert.deepEqual(Object.keys(contract.actions).sort(), ['consent', 'sign', 'sign-in']);
    assert.equal(contract.actions['sign-in'].answer, 'claims');
    assert.equal(contract.actions.consent.answer, 'decision');
    assert.equal(contract.actions.sign.answer, 'signature');
});

test('a well-formed sign-in request passes', () => {
    assert.deepEqual(checkRequest(sample()), []);
});

test('a request with a lifetime over 300 seconds is refused', () => {
    const r = { ...sample(), expires_at: '2026-12-12T10:10:00Z' };
    assert.ok(checkRequest(r).some((p) => p.includes('300')));
});

test('a request already expired is refused', () => {
    const r = { ...sample(), issued_at: '2026-12-12T08:00:00Z', expires_at: '2026-12-12T08:02:00Z' };
    assert.ok(checkRequest(r).some((p) => p.includes('expired')));
});

test('a short nonce is refused, and an unknown action is refused', () => {
    assert.ok(checkRequest({ ...sample(), nonce: 'abc' }).some((p) => p.includes('nonce')));
    assert.ok(checkRequest({ ...sample(), action: 'pay' }).some((p) => p.includes('unknown action')));
});

test('a request with no subject, or no scope, is refused', () => {
    assert.ok(checkRequest({ ...sample(), subject: {} }).some((p) => p.includes('subject')));
    assert.ok(checkRequest({ ...sample(), scope: [] }).some((p) => p.includes('scope')));
});

test('a matching approved answer passes; a reused or mismatched nonce is refused', () => {
    const req = sample();
    const ok = { v: 1, action: 'sign-in', nonce, decision: 'approved', claims: { sub: 'p1' }, issued_at: req.issued_at, signature: 's', payload_b64: 'p' };
    assert.deepEqual(checkAnswer(ok, req), []);
    assert.ok(checkAnswer({ ...ok, nonce: Buffer.alloc(18, 9).toString('base64url') }, req).some((p) => p.includes('nonce')));
});

test('an approved sign-in answer without claims is refused', () => {
    const req = sample();
    const bad = { v: 1, action: 'sign-in', nonce, decision: 'approved', issued_at: req.issued_at, signature: 's', payload_b64: 'p' };
    assert.ok(checkAnswer(bad, req).some((p) => p.includes('claims')));
});

test('the web fallback path is the same as the app link path', () => {
    assert.equal(contract.routes.request_path, '/handoff/v1/{action}');
    assert.ok(contract.routes.universal_link_ios.startsWith('https://50gramx.com/handoff/v1/'));
    assert.ok(contract.routes.app_link_android.startsWith('https://50gramx.com/handoff/v1/'));
    assert.ok(contract.routes.universal_link_ios.includes('V9YYYP7GU9'));
});

// The delegation an identity-less app gram keeps (docs/dev/APP_GRAM_IDENTITY_HANDOFF_2026-12-12.md, R4).
test('the delegation block names the issuer, the payload fields and a one-hour cap', () => {
    assert.equal(contract.delegation.issuer, 'https://50gramx.com');
    assert.equal(contract.delegation.max_lifetime_seconds, 7 * 24 * 3600);
    assert.equal(contract.delegation.other_actions_max_lifetime_seconds, 3600);
    for (const f of ['iss', 'aud', 'sub', 'scope', 'exp', 'nonce', 'action', 'decision']) {
        assert.ok(contract.delegation.payload_fields.includes(f), `payload field ${f}`);
    }
    assert.deepEqual(contract.delegation.outer_fields_must_match_payload, ['nonce', 'action', 'decision']);
});

test('a delegation is for one app: its audience is a bundle id, and the trust is the issuer JWKS', () => {
    assert.ok(contract.delegation.payload_rules.aud.includes('com.fiftygramx.fifty.zero.'));
    assert.ok(contract.delegation.trust.includes('JWKS'));
});
