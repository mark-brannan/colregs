# What a withheld CEVNI paragraph would carry, measured

ADR 0010 keeps in pencil what a withheld paragraph carries in place of its
text. The slug straw man (`2026-09-09-text-slug-straw-man.md`) said that what
would move the pencil is the `mirrors` coverage of CEVNI, because the slug's
value lies in whatever `mirrors` leaves over. This note measures that
coverage, runs the slug pipeline over what is left, and asks the straw man's
two navigation questions of the result. The research issue is colregs#83.
Nothing here decides the pencil item, and nothing was written into `data/`.

**No CEVNI text appears here or anywhere in the repository.** Every figure
below is an id or a count. The words were read from a lawfully held copy of
the English edition, ECE/TRANS/SC.3/115/Rev.5, into a corpus file outside the
repository.

## Answers

| question | count |
|---|---|
| CEVNI rows (`skeletons.cevni`, chapters 1-10) | 469 |
| rows the international text states substantively: `mirrors` | **18** (3.8%) |
| rows on the same subject as an `intl` paragraph but stating it differently | 48 (10.2%) |
| rows with no `intl` counterpart | 403 (85.9%) |
| remainder the slug would stand in for: rows with no `mirrors` | **451** |
| remainder slugs that are empty / identical to another | 0 / 4 groups, 9 rows |
| strong blind reader: right paragraph / right article / right chapter | **227** / 332 / 428 of 451 |
| weak blind reader: right paragraph / right article / right chapter | **0** / 1 / 64 of 451 |
| applicability terms (93) some remainder slug carries | 53 (`intl` Rules 1-19: 67) |

The skeleton has 469 rows, not the 443 colregs#83 was written against: those
were the Rev.4 keys, and the skeleton has since been re-keyed from Rev.5.

## 1. `mirrors` coverage: 18 of 469

Method: every row was read against the Convention and placed in one of three
classes by one reader, the agent writing this note.

- **mirror**: the `intl` paragraph states the same duty or definition in the
  same situation, so showing it as the international equivalent tells the
  reader what the CEVNI row requires. A difference only in the class of vessel
  the duty names, or a small-craft exception stated elsewhere in CEVNI, still
  counts as a mirror; a difference in numbers, signals or conditions does not.
- **same subject**: the two cover the same case but differ in content
  (different lights, different blasts, different thresholds), so the
  international text shown as the equivalent would mislead.
- **none**: no `intl` paragraph covers the case.

Candidates were ranked first by slug similarity against all 243 `intl`
paragraphs and then read; chapters 2, 5, 7, 8, 9 and 10 were also screened for
any `intl` paragraph above 0.15 Jaccard similarity, and none was a counterpart.

| chapter | rows | mirror | same subject | none |
|---|---:|---:|---:|---:|
| 1 definitions, crew, documents | 69 | 2 | 5 | 62 |
| 2 hull marks | 14 | 0 | 0 | 14 |
| 3 lights and shapes | 102 | 11 | 22 | 69 |
| 4 sound, radio, AIS | 27 | 0 | 4 | 23 |
| 5 fairway marks | 3 | 0 | 0 | 3 |
| 6 conduct between vessels | 153 | 5 | 17 | 131 |
| 7 mooring and anchoring | 26 | 0 | 0 | 26 |
| 8 hazard reporting | 14 | 0 | 0 | 14 |
| 9 local variants | 39 | 0 | 0 | 39 |
| 10 waste | 22 | 0 | 0 | 22 |
| **total** | **469** | **18** | **48** | **403** |

The 18 mirrors point at 17 distinct `intl` paragraphs in Rules 2, 6, 12, 14,
15, 18, 20, 25, 26, 27 and 29:

| CEVNI | `intl` | CEVNI | `intl` | CEVNI | `intl` |
|---|---|---|---|---|---|
| 1.04(1) | 6 | 3.34(1) | 27(b) | 3.38 | 29(a) |
| 1.05 | 2(b) | 3.34(2) | 27(d) | 6.03bis(1) | 15(a) |
| 3.01(1) | 20(c) | 3.35(1) | 26(b) | 6.03bis(4) | 12(a) |
| 3.12(1) | 25(a) | 3.35(2) | 26(c) | 6.04(1) | 14(a) |
| 3.12(2) | 25(c) | 3.36(1) | 27(e)(ii) | 6.04(8) | 14(a) |
| 3.13(7) | 25(e) | 3.37 | 27(f) | 6.34(2) | 18(c)(ii) |

The 48 same-subject rows, with the `intl` paragraph each resembles:

```
1.01(I) 3(a)       3.08(2) 23(a)(ii)  3.13(6) 25(d)(ii)  6.01(1) 13(b)      6.10(2) 34(c)(i)
1.01(III) 32(b)    3.09(1) 24(a)(i)   3.18(1) 27(a)(i)   6.02(2) 9(b)       6.10(3) 34(c)(ii)
1.01(IV) 3(i)      3.09(3) 24(e)      3.20(1) 30(b)      6.03(3) 17(a)(i)   6.10(5) 34(d)
1.04(2) 2(a)       3.09(5) 24(e)      3.20(3) 30(b)      6.03(4) 34(d)      6.22bis 27(d)(ii)
1.09(4) 5          3.10(1) 24(c)      3.25(1) 27(d)      6.03bis(3) 18(a)(iv) 6.30(1) 7(b)
3.01(3) 21(a)      3.11(1) 24(f)      3.25(4) 30(d)      6.04(9) 18(a)(iv)  6.30(2) 19(b)
3.05(1) 20(b)      3.12(3) 25(e)      3.30(1) 37         6.09(1) 13(a)      6.30(4) 14(a)
3.05(2) 36         3.13(1) 23(d)(i)   4.01(1) 33(a)      6.10(1) 13(a)      6.33(1) 35(a)
3.07(1) 20(b)      3.13(2) 23(d)(ii)  4.01(4) 35(g)                         6.34(1) 18(a)
3.08(1) 23(a)(i)   3.13(5) 25(b)      4.03(2) 36
                                      4.04(1) 37
```

Even counting every same-subject row as a mirror, the ceiling is 66 of 469
(14.1%). The mirrors cluster where CEVNI adopted the Convention's own
signals: the trawler, fishing, restricted-ability, dredging, diving,
minesweeping and pilot displays, and the crossing, head-on and sailing-vessel
rules.

**A mismatch, left standing.** ADR 0010 says CEVNI "is largely a
restatement of the Rules for inland waters, so `mirrors` should cover most of
it". By this measurement it covers about one row in twenty-six. The ADR's
expectation reads wrong at row level: CEVNI shares the Convention's concepts
far more often than its provisions, and most of its rows (berthing, waterway
signs, documents, crew, locks, convoys, pollution) have no Convention
counterpart at all. The ADR is not edited here.

## 2. The slug pipeline over the remainder

Method: `scripts/text-slug.mjs` with `--jurisdiction cevni` over the 451 rows
with no mirror. The English-counterpart step turned out not to need a
translation: Rev.5 has an official English text. What it needs is a term
table: 21 entries that collapse CEVNI's terms of art (`small-craft`,
`pushed-convoy`, `boatmaster`, `competent-authority`) and map its words for a
concept the applicability vocabulary already names onto that name (`under
way` to `underway`, `reduced visibility` to `restricted-visibility`,
`motorized vessel` to `power-driven`). The table applies only under the
`cevni` jurisdiction; the `intl` output is byte-identical with and without it.

| measure | CEVNI remainder | `intl` Rules 1-19 |
|---|---:|---:|
| paragraphs | 451 | 122 |
| terms per slug, min / median / max | 2 / 13 / 139 | 0 / 6 / 34 |
| empty slugs | 0 | 1 |
| identical-slug groups (rows) | 4 (9) | 3 (8) |
| near-duplicate pairs, Jaccard 0.6 or more | 43 | 1 |
| distinct terms | 1,524 | 355 |
| distinct terms left unlemmatised (`-ed`, `-ing`) | 349 | 12 |
| single-letter terms (item labels, units) | 18 | 0 |

The four identical groups are cross-references and scope clauses, such as
the one scope paragraph that closes 6.28, 6.28bis and 6.29 alike; no slug
can separate them. The maximum is 1.01(IV), a group of definitions; the
minimum is 9.08, which Rev.5 leaves void.

The pipeline works on CEVNI without change to its design, but its tables do
not yet: almost a quarter of the distinct terms are inflected forms the
lemma table has never seen, which splits one concept across several terms.
This is the "lexicon for forms the tables do not know" that the straw-man
note called engineering, now with a size: 349 forms.

## 3. The two navigation questions on that remainder

**Can a reader name the paragraph from the slug alone?** Method as in the
straw man: the 451 slugs, shuffled by the script's fixed hash of the path
(`--blind`), went to two readers with no files and no tools. The strong
reader was Claude Opus and the weak reader Claude Haiku, standing in for a
reader who knows CEVNI closely and one who knows it loosely.

| reader | right paragraph | right article | right chapter | wrong while "sure" | answers that are real ids |
|---|---:|---:|---:|---:|---:|
| strong | 227 (50%) | 332 (74%) | 428 (95%) | 3 of 34 | 351 |
| weak | 0 | 1 | 64 (14%) | 0 of 0 | 36 |

The strong reader's paragraph hits split 25 of 48 on same-subject rows and 202
of 403 on rows with no counterpart, so a mirror-like slug was not easier to
place. Its rate is highest where articles have few, distinct paragraphs
(chapters 2 and 5) and nearly zero in chapters 8, 9 and 10, whose articles
are long lists of structurally alike paragraphs.

The weak reader did not navigate at all: it answered with a run of mostly
invented ids, 415 of which name no CEVNI row. On the Rules
it reached the right paragraph 30 times in 122; on CEVNI, never.

Reading: **for CEVNI the slug is an index for an expert and nothing for
anyone else.** The strong reader lands on the paragraph half the time, against
115 of 122 on the Rules, where the slug was near its ceiling. A reader who
does not already know CEVNI's numbering gets nothing from it.

**Do the terms overlap the applicability vocabulary?** 53 of the 93 terms
the applicability entries and facts axes use appear in some remainder slug,
against 67 for Rules 1-19 measured the same way today (93 terms, not the
straw man's 67, because the vocabulary has grown). The 19 the remainder lacks
and Rules 1-19 carry are the ones its mirrored rows took with them or that
CEVNI never names: the Rule 18 classes, `nuc`, `ram`, `cbd`, `wig`, `pilot`,
`mine`, `in_sight`, `traffic_lane`, `tcpa_s`, `seaplane`,
`non_displacement` and `doubt`. The remainder carries five that Rules 1-19 do not:
`activity:diving`, `activity:pushing`, `position:moored`,
`fact:on_mooring_buoy` and `tow_rigidity:alongside`. The per-entry half of
the question has nothing to run on: no applicability entry is in force under
`cevni`.

## What this does and does not settle

Settled by measurement: `mirrors` reaches 18 of 469 CEVNI rows, so a
withheld CEVNI paragraph would, about 25 times in 26, carry no lawful text at
all. Whatever stands in for the text stands in for nearly all of CEVNI. The
slug, as built, places a paragraph for an expert half the time and for a
non-expert never.

Not settled, and not this note's to settle: whether a slug ships for CEVNI,
alone or beside `text_digest` and `mirrors`; whether a same-subject row
should carry something weaker than `mirrors` that points at its
international neighbour; and where the derivative-work line falls
(colregs#82).

## Reproducing

```
pdftotext -layout ECE-TRANS-SC3-115-Rev.5e_WEB.pdf /tmp/cevni/rev5e.txt
node scripts/cevni-local-corpus.mjs /tmp/cevni/rev5e.txt /tmp/cevni/en.json
node scripts/text-slug.mjs --jurisdiction cevni --corpus /tmp/cevni/en.json --paths <remainder> --stats
node scripts/text-slug.mjs --jurisdiction cevni --corpus /tmp/cevni/en.json --paths <remainder> --blind --key
```

`cevni-local-corpus.mjs` matches all 469 skeleton rows and refuses to write
inside the repository. The remainder is the 469 skeleton paths minus the 18
in the mirror table above. The mirror classes are one reader's judgement and
are not reproduced by any script; the readers' answers depend on the model.
