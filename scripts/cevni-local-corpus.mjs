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

import { lstatSync, readFileSync, realpathSync, writeFileSync } from 'node:fs';
import { fileURLToPath } from 'node:url';
import { basename, dirname, isAbsolute, join, relative, resolve, sep } from 'node:path';

const [txtFile, outFile] = process.argv.slice(2);
if (!txtFile || !outFile) {
  console.error('usage: cevni-local-corpus.mjs <rev5e.txt> <out.json outside the repository>');
  process.exit(2);
}
// Real paths on both sides, so a symlink into the repository counts as inside;
// `..cache/` is a name inside it, not a step out of it.
const real = (p) => {
  try {
    return realpathSync(p);
  } catch {
    return p;
  }
};
const repo = real(fileURLToPath(new URL('..', import.meta.url)));
const outAbs = resolve(outFile);
const rel = relative(repo, join(real(dirname(outAbs)), basename(outAbs)));
if (!(rel === '..' || rel.startsWith(`..${sep}`) || isAbsolute(rel))) {
  console.error(`refusing to write CEVNI text inside the repository: ${outFile}`);
  process.exit(2);
}
// The write follows a link at the output path itself, wherever its directory is.
if (lstatSync(outAbs, { throwIfNoEntry: false })?.isSymbolicLink()) {
  console.error(`refusing to write CEVNI text through a symlink: ${outFile}`);
  process.exit(2);
}

const lines = readFileSync(txtFile, 'utf8').split('\n');
const keys = new Set(
  Object.keys(JSON.parse(readFileSync(new URL('../data/rules.json', import.meta.url))).skeletons.cevni.paragraphs),
);

// The body runs from the first "Chapter 1" heading after the table of contents
// to the first annex; running page headers and page numbers are dropped.
const start = lines.findIndex((l, i) => i > 0 && /^\s+Chapter 1\s*$/.test(l) && !/\.{5}/.test(lines[i - 1] ?? ''));
if (start < 0) throw new Error(`no "Chapter 1" heading after the table of contents in ${txtFile}`);
let end = lines.findIndex((l, i) => i > start && /^\s*ANNEX 1\b/.test(l));
if (end < 0) end = lines.length;
// A page number or heading stands clear of the text; a dropped line with text
// directly above it may be a paragraph's own wrapped words, so its input line
// number is flagged for a look.
const touching = [];
const span = lines.slice(start, end);
const body = [];
span.forEach((l, i) => {
  if (/^\s*\d+\s*$/.test(l)) {
    if (/\S/.test(span[i - 1] ?? '')) touching.push(start + i + 1);
  } else if (!/^\s*\d+\s+CHAPTER \d+/.test(l) && !/CHAPTER \d+ [–-].*\d+\s*$/.test(l) && !/^\s*Chapter \d+\s*$/.test(l))
    body.push([start + i + 1, l, span[i - 1] ?? '']);
});

// Split each article into its rows: Roman groups in 1.01, numbered paragraphs
// elsewhere, lettered items where an article has no numbered paragraphs. A
// marker only opens a row when it is the next one in sequence, so a number or
// letter that wraps to the start of a line inside a paragraph is not a row.
const ROMAN = ['I', 'II', 'III', 'IV'];
const LETTERED = new Set(['6.11', '6.14', '6.21bis']);
const text = {};
let art = null;
let inTitle = false;
const suspect = [];
for (const [lineNo, raw, above] of body) {
  const l = raw.replace(/\f/g, '');
  // A heading is the article number alone or followed by its title; a wrapped
  // cross-reference ("Article 6.04, paragraph 2, applies") is not one.
  const h = /^\s*Article (\d+\.\d{2})(?:\s?(bis|ter|quater))?(?=\s*$|\s+[A-Z]|\s*[–-]\s)/.exec(l);
  if (h) {
    art = h[1] + (h[2] ?? '');
    if (art in text) throw new Error(`Article ${art} seen twice; a cross-reference was read as a heading: ${l.trim()}`);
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
  if (art !== '1.01' && !/[a-z]/.test(l) && (/^\s*[IVX]+\.\s+[A-Z]/.test(l) || /[A-Z]{3,}\W+[A-Z]{2,}/.test(l))) {
    if (/\S/.test(above)) touching.push(lineNo);
    continue;
  }
  const A = text[art];
  let m;
  if (art === '1.01' && (m = /^(I|II|III|IV)\.\s+/.exec(l)) && m[1] === ROMAN[A.nextR]) {
    A.units.push([`(${m[1]})`, [l]]);
    A.nextR++;
  } else if (art !== '1.01' && (m = /^(\s{0,6})(\d+)\.\s+\S/.exec(l)) && Number(m[2]) === A.next) {
    // An indented sub-list ("1.", "2." inside a paragraph) would also pass the
    // sequence test and shift every later paragraph into the wrong row while
    // the keys still match. Openers within one article share an indent, so a
    // deeper one is flagged for a look before any number is trusted.
    if (A.indent === undefined) A.indent = m[1].length;
    else if (m[1].length > A.indent) suspect.push(`${art}(${m[2]})`);
    A.units.push([`(${m[2]})`, [l.replace(/^\s*\d+\.\s+/, '')]]);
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
// Matching keys prove the split found every row, not that each row holds its
// own words; an opener deeper than its article's first is the known way that fails.
if (suspect.length) console.log(`openers indented deeper than paragraph 1, check by eye: ${suspect.join(' ')}`);
if (touching.length)
  console.log(
    `dropped as a page number or heading with text directly above, check by eye: input lines ${touching.join(' ')}`,
  );
const paragraphs = Object.fromEntries([...keys].filter((k) => k in rows).map((k) => [k, { text: rows[k] }]));
writeFileSync(outFile, JSON.stringify({ paragraphs }, null, 1));
if (missing.length || extra.length) process.exit(1);
