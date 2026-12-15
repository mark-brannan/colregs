# What a withheld CEVNI paragraph would carry, measured

Measures colregs#83 for ADR 0010's pencil item. It decides nothing and writes nothing into `data/`. No CEVNI text appears here or in the repository: every figure is an id or a count.

| item | value |
|---|---|
| source read | lawfully held copy, English edition ECE/TRANS/SC.3/115/Rev.5, in a corpus file outside the repository |
| straw man it answers | `2026-09-09-text-slug-straw-man.md`: the pencil moves with `mirrors` coverage, since the slug's value is whatever `mirrors` leaves |
| skeleton size | 469 rows, not the 443 colregs#83 named; those were Rev.4 keys, re-keyed from Rev.5 since |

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

## 1. `mirrors` coverage: 18 of 469

| class | rule, as one reader (the agent writing this) applied it |
|---|---|
| mirror | the `intl` paragraph states the same duty or definition in the same situation; a difference only in vessel class, or a small-craft exception stated elsewhere in CEVNI, still counts; a difference in numbers, signals or conditions does not |
| same subject | same case, different content (lights, blasts, thresholds); showing the `intl` text as the equivalent would mislead |
| none | no `intl` paragraph covers the case |

| screen | result |
|---|---|
| candidates | ranked by slug similarity against all 243 `intl` paragraphs, then read |
| chapters 2, 5, 7, 8, 9, 10 | screened for any `intl` paragraph above 0.15 Jaccard; none was a counterpart |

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

### The 18 mirrors: 17 distinct `intl` paragraphs, in Rules 2, 6, 12, 14, 15, 18, 20, 25, 26, 27 and 29

| CEVNI | `intl` | CEVNI | `intl` | CEVNI | `intl` |
|---|---|---|---|---|---|
| 1.04(1) | 6 | 3.34(1) | 27(b) | 3.38 | 29(a) |
| 1.05 | 2(b) | 3.34(2) | 27(d) | 6.03bis(1) | 15(a) |
| 3.01(1) | 20(c) | 3.35(1) | 26(b) | 6.03bis(4) | 12(a) |
| 3.12(1) | 25(a) | 3.35(2) | 26(c) | 6.04(1) | 14(a) |
| 3.12(2) | 25(c) | 3.36(1) | 27(e)(ii) | 6.04(8) | 14(a) |
| 3.13(7) | 25(e) | 3.37 | 27(f) | 6.34(2) | 18(c)(ii) |

### The 48 same-subject rows, each with the `intl` paragraph it resembles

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

| finding | value |
|---|---|
| ceiling, counting every same-subject row as a mirror | 66 of 469 (14.1%) |
| where mirrors cluster | signals CEVNI took from the Convention: trawler, fishing, restricted-ability, dredging, diving, minesweeping, pilot; crossing, head-on, sailing-vessel rules |
| **mismatch, left standing** | ADR 0010 expects `mirrors` to "cover most of" CEVNI; measured, about 1 row in 26; the ADR is not edited here |
| why | CEVNI shares the Convention's concepts far more often than its provisions; berthing, waterway signs, documents, crew, locks, convoys and pollution have no counterpart |

## 2. The slug pipeline over the remainder

| item | value |
|---|---|
| method | `scripts/text-slug.mjs --jurisdiction cevni` over the 451 rows with no mirror |
| translation | not needed: Rev.5 has an official English text |
| term table | 21 entries: collapse terms of art (`small-craft`, `pushed-convoy`, `boatmaster`, `competent-authority`); map `under way` to `underway`, `reduced visibility` to `restricted-visibility`, `motorized vessel` to `power-driven` |
| scope of table | only under `cevni`; `intl` output byte-identical with and without |

| measure | CEVNI remainder | `intl` Rules 1-19 |
|---|---:|---:|
| paragraphs | 451 | 122 |
| terms per slug, min / median / max | 2 / 13 / 138 | 0 / 6 / 34 |
| empty slugs | 0 | 1 |
| identical-slug groups (rows) | 4 (9) | 3 (8) |
| near-duplicate pairs, Jaccard 0.6 or more | 43 | 1 |
| distinct terms | 1,523 | 355 |
| distinct terms left unlemmatised (`-ed`, `-ing`) | 349 | 12 |
| single-letter terms (item labels, units) | 18 | 0 |

| finding | value |
|---|---|
| identical groups | cross-references and scope clauses, such as the one scope paragraph closing 6.28, 6.28bis and 6.29; no slug separates them |
| maximum / minimum | 1.01(IV), a group of definitions / 9.08, which Rev.5 leaves void |
| verdict | design works on CEVNI unchanged; the tables do not: almost a quarter of distinct terms are inflected forms the lemma table never saw, splitting one concept across terms |
| size of the straw man's "lexicon for forms the tables do not know" | 349 forms |

## 3. The two navigation questions on that remainder

| item | value |
|---|---|
| method | as in the straw man: 451 slugs shuffled by the script's fixed hash of the path (`--blind`), given to two readers with no files and no tools |
| slugs read | taken before `manoeuvre` was mapped whole-word to `maneuver`; 12 of the 451 slugs differ now, by that spelling only, so the answers were not re-asked |
| strong reader | Claude Opus, standing in for a reader who knows CEVNI closely |
| weak reader | Claude Haiku, standing in for one who knows it loosely |

| reader | right paragraph | right article | right chapter | wrong while "sure" | answers that are real ids |
|---|---:|---:|---:|---:|---:|
| strong | 227 (50%) | 332 (74%) | 428 (95%) | 3 of 34 | 351 |
| weak | 0 | 1 | 64 (14%) | 0 of 0 | 36 |

| finding | value |
|---|---|
| strong reader's paragraph hits | 25 of 48 same-subject rows; 202 of 403 no-counterpart rows; a mirror-like slug was not easier to place |
| strong reader's rate by chapter | highest in chapters 2 and 5 (few, distinct paragraphs); nearly zero in 8, 9, 10 (long lists of alike paragraphs) |
| weak reader | answered with mostly invented ids, 415 of which name no CEVNI row; on the Rules 30 right in 122; on CEVNI, none |
| against the Rules | strong reader 115 of 122 on the Rules, where the slug was near its ceiling |
| **reading** | for CEVNI the slug is an index for an expert and nothing for anyone else |

| applicability vocabulary | value |
|---|---|
| terms (of 93) some remainder slug carries | 53, against 67 for Rules 1-19 measured today (93 terms, not the straw man's 67: the vocabulary has grown) |
| carried by Rules 1-19, not the remainder: 19 (67 less the 48 both carry) | the Rule 18 classes (several terms, one entry here), `nuc`, `ram`, `cbd`, `wig`, `pilot`, `mine`, `in_sight`, `traffic_lane`, `tcpa_s`, `seaplane`, `non_displacement`, `doubt` |
| carried by the remainder, not Rules 1-19 | `activity:diving`, `activity:pushing`, `position:moored`, `fact:on_mooring_buoy`, `tow_rigidity:alongside` |
| per-entry half of the question | nothing to run on: no applicability entry is in force under `cevni` |

## What this does and does not settle

| settled by measurement | |
|---|---|
| `mirrors` reaches 18 of 469 rows | a withheld CEVNI paragraph would, about 25 times in 26, carry no lawful text at all |
| the slug as built | places a paragraph for an expert half the time, for a non-expert never |

| not this note's to settle |
|---|
| whether a slug ships for CEVNI, alone or beside `text_digest` and `mirrors` |
| whether a same-subject row carries something weaker than `mirrors` that points at its international neighbour |
| where the derivative-work line falls (colregs#82) |

## Reproducing

```
pdftotext -layout ECE-TRANS-SC3-115-Rev.5e_WEB.pdf /tmp/cevni/rev5e.txt
node scripts/cevni-local-corpus.mjs /tmp/cevni/rev5e.txt /tmp/cevni/en.json
node scripts/text-slug.mjs --jurisdiction cevni --corpus /tmp/cevni/en.json --paths <remainder> --stats
node scripts/text-slug.mjs --jurisdiction cevni --corpus /tmp/cevni/en.json --paths <remainder> --blind --key
```

| note | value |
|---|---|
| `cevni-local-corpus.mjs` | matches all 469 skeleton rows; refuses to write inside the repository |
| what the match guards | row keys only, not row content; it flags a numbered opener indented deeper than its article's paragraph 1 (an inner list read as a paragraph) and a line dropped as a page number or heading with text directly above it; the 469 rows here were not rerun with either flag |
| remainder | the 469 skeleton paths minus the 18 in the mirror table |
| not reproducible by script | the mirror classes (one reader's judgement); the readers' answers depend on the model |
