#!/usr/bin/env node
// Builds a local, never-committed CEVNI corpus file from a lawfully held copy of
// the English text, keyed by the `cevni` skeleton's rows, so that
// `scripts/text-slug.mjs --jurisdiction cevni --corpus <out>` can read it. The
// text is withheld (ADR 0010): the output path must lie outside the repository,
// and the script refuses one inside it.
//
//   pdftotext -layout ECE-TRANS-SC3-115-Rev.5e_WEB.pdf /tmp/cevni/rev5e.txt
//   node scripts/cevni-local-corpus.mjs /tmp/cevni/rev5e.txt /tmp/cevni/en.json
//
// Prints how many skeleton rows it matched; anything missing or extra means the
// layout moved and the split needs a look before any number is trusted.
// An article's chapeau, the words before its first numbered paragraph, belongs
// to no row and is dropped. Reads Rev.5's layout; another edition may need the
// heading patterns adjusted.

import { readFileSync, writeFileSync } from 'node:fs';
import { fileURLToPath } from 'node:url';
import { relative, resolve, isAbsolute } from 'node:path';

const [txtFile, outFile] = process.argv.slice(2);
if (!txtFile || !outFile) {
  console.error('usage: cevni-local-corpus.mjs <rev5e.txt> <out.json outside the repository>');
  process.exit(2);
}
const repo = fileURLToPath(new URL('..', import.meta.url));
const rel = relative(repo, resolve(outFile));
if (!rel.startsWith('..') && !isAbsolute(rel)) {
  console.error(`refusing to write CEVNI text inside the repository: ${outFile}`);
  process.exit(2);
}

const lines = readFileSync(txtFile, 'utf8').split('\n');
const keys = new Set(
  Object.keys(JSON.parse(readFileSync(new URL('../data/rules.json', import.meta.url))).skeletons.cevni.paragraphs),
);

// The body runs from the first "Chapter 1" heading after the table of contents
// to the first annex; running page headers and page numbers are dropped.
const start = lines.findIndex((l, i) => i > 0 && /^\s+Chapter 1\s*$/.test(l) && !/\.{5}/.test(lines[i - 1] ?? ''));
let end = lines.findIndex((l, i) => i > start && /^\s*ANNEX 1\b/.test(l));
if (end < 0) end = lines.length;
const body = lines
  .slice(start, end)
  .filter(
    (l) =>
      !/^\s*\d+\s+CHAPTER \d+/.test(l) &&
      !/CHAPTER \d+ [–-].*\d+\s*$/.test(l) &&
      !/^\s*\d+\s*$/.test(l) &&
      !/^\s*Chapter \d+\s*$/.test(l),
  );

// Split each article into its rows: Roman groups in 1.01, numbered paragraphs
// elsewhere, lettered items where an article has no numbered paragraphs. A
// marker only opens a row when it is the next one in sequence, so a number or
// letter that wraps to the start of a line inside a paragraph is not a row.
const ROMAN = ['I', 'II', 'III', 'IV'];
const LETTERED = new Set(['6.11', '6.14', '6.21bis']);
const text = {};
let art = null;
let inTitle = false;
for (const raw of body) {
  const l = raw.replace(/\f/g, '');
  const h = /^\s*Article (\d+\.\d{2})(?:\s?(bis|ter|quater))?\b/.exec(l);
  if (h) {
    art = h[1] + (h[2] ?? '');
    text[art] = { units: [], pre: [], next: 1, nextL: 'a', nextR: 0 };
    inTitle = true;
    continue;
  }
  if (!art) continue;
  if (inTitle) {
    if (/^\s*$/.test(l)) continue;
    if (/^\s{12,}\S/.test(l) && !/left void|deleted/i.test(l)) continue; // a title wrapped onto a second line
    inTitle = false;
  }
  // chapter and section headings: "I. GENERAL", "A. MARKING WHEN UNDER WAY"
  if (art !== '1.01' && !/[a-z]/.test(l) && (/^\s*[IVX]+\.\s+[A-Z]/.test(l) || /[A-Z]{3,}\W+[A-Z]{2,}/.test(l)))
    continue;
  const A = text[art];
  let m;
  if (art === '1.01' && (m = /^(I|II|III|IV)\.\s+/.exec(l)) && m[1] === ROMAN[A.nextR]) {
    A.units.push([`(${m[1]})`, [l]]);
    A.nextR++;
  } else if (art !== '1.01' && (m = /^\s{0,6}(\d+)\.\s+\S/.exec(l)) && Number(m[1]) === A.next) {
    A.units.push([`(${m[1]})`, [l.replace(/^\s*\d+\.\s+/, '')]]);
    A.next++;
  } else if (LETTERED.has(art) && (m = /^\s{0,8}\(?([a-z])\)\s+\S/.exec(l)) && m[1] === A.nextL) {
    A.units.push([`(${m[1]})`, [l]]);
    A.nextL = String.fromCharCode(A.nextL.charCodeAt(0) + 1);
  } else (A.units.length ? A.units[A.units.length - 1][1] : A.pre).push(l);
}

const clean = (ls) => ls.join(' ').replace(/\s+/g, ' ').trim();
const rows = {};
for (const [a, A] of Object.entries(text)) {
  if (A.units.length === 0) rows[a] = clean(A.pre);
  else for (const [label, ls] of A.units) rows[a + label] = clean(ls);
}
const missing = [...keys].filter((k) => !(k in rows));
const extra = Object.keys(rows).filter((k) => !keys.has(k));
console.log(`matched ${keys.size - missing.length} of ${keys.size} skeleton rows`);
if (missing.length) console.log(`missing: ${missing.join(' ')}`);
if (extra.length) console.log(`not in the skeleton: ${extra.join(' ')}`);
const paragraphs = Object.fromEntries([...keys].filter((k) => k in rows).map((k) => [k, { text: rows[k] }]));
writeFileSync(outFile, JSON.stringify({ paragraphs }, null, 1));
if (missing.length || extra.length) process.exit(1);
