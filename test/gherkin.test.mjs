import { test } from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { join } from 'node:path';
import { bindings, featurePath, render, root } from '../scripts/gherkin.mjs';

// The .feature files are generated from the fixtures and committed; this is
// the gate that they still say what the JSON says.

const all = bindings();

test('gherkin: every fixture file an operation binds has a feature file', () => {
  assert.deepEqual(all.map((b) => b.file).sort(), [
    'fixtures/applicability-fixtures.json',
    'fixtures/situation-fixtures.json',
  ]);
});

for (const b of all)
  test(`gherkin: ${featurePath(b.file)} matches ${b.file} (run node scripts/gherkin.mjs)`, () => {
    const committed = readFileSync(join(root, featurePath(b.file)), 'utf8');
    assert.equal(committed, render(b));
    const cases = JSON.parse(readFileSync(join(root, b.file), 'utf8')).cases;
    assert.equal(committed.match(/^ {2}Scenario: /gm).length, cases.length, 'one scenario per case');
  });
