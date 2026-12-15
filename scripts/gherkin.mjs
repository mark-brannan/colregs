#!/usr/bin/env node
// The fixtures as Gherkin: one .feature file beside each fixture file that
// data/operations.json binds to a verb. Generated from the JSON and committed;
// test/gherkin.test.mjs fails when a .feature file no longer matches its JSON.
//
//   node scripts/gherkin.mjs   rewrite every .feature file
//
// A file bound to evaluate is rendered through that binding: its lift turns
// each case into circumstances, and its reading names the part of the result
// the case's entries are exact over. Every scenario has the same three steps,
// so an implementation in any language binds three step definitions:
//
//   Given the <input> under "<jurisdiction>":   the verb's input as a JSON doc
//                                               string; <input> is its name in
//                                               operations.json (circumstances)
//   When the verb "<verb>" is evaluated
//   Then <reading> exactly:                     | entry | modality |, a blank
//                                               modality asserting nothing

import { readFileSync, writeFileSync } from 'node:fs';
import { join } from 'node:path';
import { fileURLToPath } from 'node:url';
import { verbInputs } from './lifts.mjs';

export const root = fileURLToPath(new URL('../', import.meta.url));
const read = (f) => JSON.parse(readFileSync(join(root, f), 'utf8'));

export const featurePath = (fixtureFile) => fixtureFile.replace(/-fixtures\.json$/, '.feature');

// The words a Then step uses for each reading a binding may name.
const READINGS = {
  signals: "self's signals are",
  'appraisal.others[0].evaluation': 'the appraisal against the other is',
};

// One binding per fixture file an operation names: the evaluate binding where
// the file has one, else the file's only binding.
export function bindings() {
  const byFile = new Map();
  for (const [verb, op] of Object.entries(read('data/operations.json').operations))
    for (const f of op.fixtures) {
      if (op.inputs.length !== 1) throw new Error(`${verb}: ${f.file} binds ${op.inputs.length} inputs`);
      if (byFile.has(f.file) && verb !== 'evaluate' && byFile.get(f.file).verb !== 'evaluate')
        throw new Error(`${f.file} is bound to ${byFile.get(f.file).verb} and ${verb}, neither evaluate`);
      if (!byFile.has(f.file) || verb === 'evaluate') byFile.set(f.file, { verb, input: op.inputs[0].name, ...f });
    }
  return [...byFile.values()];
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

export function render(binding) {
  const { verb, file, input, reading } = binding;
  const then = reading ? READINGS[reading] : 'exactly these entries apply';
  if (!then) throw new Error(`${file}: no Then step for reading ${reading}`);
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
      ...docString(verbInputs(binding, c)[0]).map((l) => `      ${l}`),
      `    When the verb "${verb}" is evaluated`,
      reading ? `    Then ${then} exactly:` : `    Then ${then}:`,
      ...table(rows).map((l) => `      ${l}`),
    );
  }
  return lines.join('\n') + '\n';
}

if (process.argv[1] === fileURLToPath(import.meta.url))
  for (const b of bindings()) writeFileSync(join(root, featurePath(b.file)), render(b));
