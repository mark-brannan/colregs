#!/usr/bin/env node
// The fixtures as Gherkin: one .feature file beside each fixture file that
// data/operations.json binds to a verb. Generated from the JSON and committed;
// test/gherkin.test.mjs fails when a .feature file no longer matches its JSON.
//
//   node scripts/gherkin.mjs   rewrite every .feature file
//
// Every scenario has the same three steps, so an implementation in any
// language binds three step definitions:
//
//   Given the <input> under "<jurisdiction>":   the verb's input as a JSON doc
//                                               string; <input> is its name in
//                                               operations.json (facts, situation)
//   When the verb "<verb>" is evaluated
//   Then exactly these entries apply:           | entry | modality |, a blank
//                                               modality asserting none

import { readFileSync, writeFileSync } from 'node:fs';
import { join } from 'node:path';
import { fileURLToPath } from 'node:url';

export const root = fileURLToPath(new URL('../', import.meta.url));
const read = (f) => JSON.parse(readFileSync(join(root, f), 'utf8'));

export const featurePath = (fixtureFile) => fixtureFile.replace(/-fixtures\.json$/, '.feature');

// [{verb, file, input}] for every fixture file an operation names.
export function bindings() {
  const out = [];
  for (const [verb, op] of Object.entries(read('data/operations.json').operations))
    for (const f of op.fixtures) {
      if (f.case_inputs.length !== 1) throw new Error(`${verb}: ${f.file} has ${f.case_inputs.length} inputs`);
      out.push({ verb, file: f.file, input: f.case_inputs[0] });
    }
  return out;
}

const oneLine = (s) => s.replace(/\s+/g, ' ').trim();

// Free description text: Gherkin would read a line opening with a step keyword,
// tag, comment, table bar or section keyword as syntax, so refuse it.
function description(s) {
  const t = oneLine(s);
  if (
    /^(Given|When|Then|And|But|\*|@|#|\|)(\s|$)/.test(t) ||
    /^(Feature|Rule|Background|Scenario|Example|Examples|Scenario Outline):/.test(t)
  )
    throw new Error(`description would parse as Gherkin syntax: ${t.slice(0, 40)}`);
  return t;
}

function table(rows) {
  const widths = rows[0].map((_, i) => Math.max(...rows.map((r) => r[i].length)));
  return rows.map((r) => `| ${r.map((c, i) => c.padEnd(widths[i])).join(' | ')} |`);
}

function docString(value) {
  const json = JSON.stringify(value, null, 2);
  if (json.includes('"""')) throw new Error('a doc string cannot hold """');
  return ['"""json', ...json.split('\n'), '"""'];
}

export function render({ verb, file, input }) {
  const fixtures = read(file);
  const names = new Set();
  const lines = [
    `# Generated from ${file} by scripts/gherkin.mjs; edit the JSON, not this file.`,
    `Feature: ${verb}`,
    `  ${description(fixtures.note)}`,
  ];
  for (const c of fixtures.cases) {
    if (names.has(c.name)) throw new Error(`${file}: two cases named ${c.name}`);
    names.add(c.name);
    const rows = [
      ['entry', 'modality'],
      ...c.expect.map((e) => (typeof e === 'string' ? [e, ''] : [e.entry, e.modality])),
    ];
    lines.push('');
    if (c.status && c.status !== 'binding') lines.push(`  @${c.status}`);
    lines.push(`  Scenario: ${oneLine(c.name)}`);
    if (c.narrative) lines.push(`    ${description(c.narrative)}`, '');
    lines.push(
      `    Given the ${input} under "${c.jurisdiction ?? fixtures.jurisdiction}":`,
      ...docString(c[input]).map((l) => `      ${l}`),
      `    When the verb "${verb}" is evaluated`,
      '    Then exactly these entries apply:',
      ...table(rows).map((l) => `      ${l}`),
    );
  }
  return lines.join('\n') + '\n';
}

if (process.argv[1] === fileURLToPath(import.meta.url))
  for (const b of bindings()) writeFileSync(join(root, featurePath(b.file)), render(b));
