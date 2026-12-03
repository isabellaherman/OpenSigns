import { test } from 'node:test';
import assert from 'node:assert/strict';
import { execFileSync } from 'node:child_process';
import { translate } from '../bindings/js/index.mjs';

test('the JS binding returns a parsed score', () => {
  const score = translate('Bom dia!');
  assert.equal(score.version, 1);
  assert.equal(score.signed, 'bzs');
  assert.deepEqual(score.items.map((i) => i.kind), ['spell', 'spell', 'pause']);
  assert.deepEqual(score.items[0].letters.map((l) => l.shape), ['bzs.alpha.b', 'bzs.alpha.o', 'bzs.alpha.m']);
});

test('the JS binding throws on an unknown language', () => {
  assert.throws(() => translate('oi', { signed: 'xx' }), /unknown signed language: xx/);
});

test('the native command line prints the same score', () => {
  const out = execFileSync(new URL('../dist/opensigns', import.meta.url).pathname, ['bzs', 'Água?'], { encoding: 'utf8' });
  assert.deepEqual(JSON.parse(out), translate('Água?'));
});
