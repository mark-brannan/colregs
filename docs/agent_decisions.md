# Agent decisions

Append-only. Each entry is a call an agent made in pencil: a default it took
under the one-way-door test, with its undo. Written by `agent-decision`; the
heading is the UTC stamp, so `agent_decisions.md#<stamp>` links one entry.

### 20261028t081223z
- 25d_ii gated on activity:none #223 documented as lawful, not changed (no PR, branch main)

### 20261028t081650z
- geometry.json: Inland AnxI.3(a) as a per-record jurisdiction us/inland entry beside the intl row (ADR 0002 mixed-jurisdiction shape) (no PR, branch claude/w10-geometry-annex-i)

### 20261028t081653z
- geometry.json sectors: horizontal object becomes an array and a vertical array is added, entries typed by a new sectorEntry schema (no PR, branch claude/w10-geometry-annex-i)

### 20261028t081656z
- Annex I text for 3(a), 9, 10 taken from IMO consolidated 2018 PDF because the repo corpus holds no Annex I and navcen returns 403; Annex I section 5 left out (no PR, branch claude/w10-geometry-annex-i)

### 20261028t082142z
- CEVNI skeleton read from Rev.4 (only reachable edition), edition eu/cevni@rev4 Undo: re-key from Rev.6 when reachable ([#240](https://github.com/mark-brannan/colregs/pull/240))

### 20261028t082152z
- CEVNI skeleton in a new rules.json standalone section, not an ADR 0020 delta Undo: move rows into deltas with full suppressions and tombstones ([#240](https://github.com/mark-brannan/colregs/pull/240))

### 20261028t082202z
- CEVNI keys <article>[bis](<n>); 1.01 by lettered groups; bare article when unnumbered; numbered-paragraph depth; annexes not keyed Undo: rename keys ([#240](https://github.com/mark-brannan/colregs/pull/240))

### 20261028t082213z
- temporary ids marked by path_status: temporary on the standalone section Undo: drop the field ([#240](https://github.com/mark-brannan/colregs/pull/240))

### 20261028t082224z
- editions schema: in_force optional, CEVNI is a recommendation with no entry into force Undo: restore in_force to required ([#240](https://github.com/mark-brannan/colregs/pull/240))

### 20261105t050702z
- kept lineage.md chronology rows the review offered to cut; cutting them does not move the prose delta Undo: restore the rows from git ([#245](https://github.com/mark-brannan/colregs/pull/245#discussion_r4476800493)) ([#245](https://github.com/mark-brannan/colregs/pull/245))

### 20261212t135127z
- mirror criterion: vessel-class or small-craft carve-out differences still count as a mirror; different signal, number or condition is same-subject Undo: reclassify rows in the report tables ([#259](https://github.com/mark-brannan/colregs/pull/259))

### 20261212t135134z
- commit cevni-local-corpus.mjs so the CEVNI measurement reproduces and reruns on Rev.6; remainder includes same-subject rows; readers Opus and Haiku as in the straw man Undo: drop scripts/cevni-local-corpus.mjs ([#259](https://github.com/mark-brannan/colregs/pull/259))

### 20261213t231036z
- Gherkin spec: input as a JSON doc string; given step names the input per operations.json; entry|modality table always; @illustrative tag for non-binding cases; roles not rendered (brief names three steps); files beside their JSON in fixtures/ Undo: change the renderer and regenerate ([#265](https://github.com/mark-brannan/colregs/pull/265))

### 20261215t032859z
- rel:overrides not in_lieu_of for 27(d)(iii) and 35(d), after ADR 0007; us/inland 24c:towing_lights fixed alongside; 30(c) deck lights and 35(g) warning left as readings; 26(d) as known_omission Undo: revert ([#267](https://github.com/mark-brannan/colregs/pull/267))

### 20261220t004313z
- The unified result schema lists observing's new keys as optional, because the engine's main does not return them yet Undo: add them to required once colregs-engine#189 lands ([#275](https://github.com/mark-brannan/colregs/pull/275))

### 20261224t024608z
- Bow fixture titles use the degree sign (40° on the starboard bow), the first in this data Test comment calling 15 degrees 'fine on the starboard bow' in test/data.test.mjs left as it is Undo: revert (no PR, branch main)

### 20261226t180432z
- Rule 25 holds for a sail or oars pusher only with fact:composite_unit false, as rule:24d reads it, since 24(b) regards a composite unit as power-driven. Undo: add activity:pushing to the activity list and drop the second branch. ([#278](https://github.com/mark-brannan/colregs/pull/278))

### 20261226t180438z
- The 24(a) entries are gated on propulsion:power in the same PR as the Rule 25 change. Undo: revert the four gates. ([#278](https://github.com/mark-brannan/colregs/pull/278))

### 20261226t181942z
- rule:13a's gap no longer says doubt is not a fact; it says the question is open, as REQ-INV-5 asks Undo: restore the phrase in rule:13a's gap ([#280](https://github.com/mark-brannan/colregs/pull/280))

### 20261226t181951z
- 20(b)'s ban on other lights is recorded in rule:20b's note, not known_omissions, and the stale length exemption for 13(c), 14(c) is dropped Undo: restore the note and the exemption line ([#280](https://github.com/mark-brannan/colregs/pull/280))

### 20261226t183557z
- The us/inland skeleton delta carries 20(f), which has no intl counterpart (ADR 0020) Undo: drop the path from data/rules.json ([#280](https://github.com/mark-brannan/colregs/pull/280))

### 20261226t185940z
- Inland 34(c)(i) entries are rule:34c_i:power_driven_starboard and rule:34c_i:power_driven_port; a situation fixture may name its own jurisdiction; the inland skeleton states 18(d), 34(a) to (c), 34(g) and 34(h) per ADR 0020; inland 34(a) and (b) are suppressed before inland entries can be written Undo: revert the PR ([#281](https://github.com/mark-brannan/colregs/pull/281))

### 20261226t194423z
- US inland 24(g)/25: ids end in the CFR paragraph's words; an inland 24(h) entry added so the four-light display can be relieved; torch stays inherited with the white light beside it; 25(e) is one entry at every length, optional under 12 m; oars entry listed last so docs/budgets.json stays untouched Undo: revert the PR ([#282](https://github.com/mark-brannan/colregs/pull/282))

### 20261227t215344z
- The subjects tag 'after wheelhouse' on two pictures becomes 'forward wheelhouse', matching the drawing Undo: revert the tag in data/images.json ([#286](https://github.com/mark-brannan/colregs/pull/286))
