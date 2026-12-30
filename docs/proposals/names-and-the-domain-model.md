# The names and the domain model

Date: 2026-12-30
Status: proposal, drafted by an AI agent from the maintainer's own record.
Merging it publishes the draft and settles nothing. It is meant as the one ADR
for this ground: it draws together nine ADRs and five write-ups that each took a
slice of it (listed at the end). No name, schema or data file changes with it.

## How to read a line

Every line that decides something carries a level and a cite.

| level | here it means | who changes it ([conventions](../conventions.md)) |
|---|---|---|
| ink | the maintainer's record holds it firmly | the maintainer, on evidence |
| `✎` | the record holds it lightly: current thinking | any session, on a better idea |
| `?` | the record does not settle it. Any answer beside it is an agent's | anyone proposes an answer |

A cite is a date, or a stamp such as `20261013t014728z`. It names one entry in
the maintainer's decision ledger, which is private. A line with no entry there is
`?`, even where the code already does it or an earlier ADR inked it.

Counts take a noun with its plural and a verb in all its forms, ignoring case, in
the `text` of the 243 paragraphs of `data/text/intl/2016/en-US.uscg.json`. Rule
titles are left out: the file repeats each on every paragraph. For 307 vessels:

```bash
jq -r '.paragraphs[].text' data/text/intl/2016/en-US.uscg.json | grep -oiwE 'vessels?' | wc -l
```

## Context

The engine's nouns were chosen one operation at a time, by agents, while the
model was being learned. Few of them are the Rules' words:

| in the API, October 2026 | in the Rules | the Rules' own word |
|---|--:|---|
| subject | 0 | vessel, 307 |
| encounter | 0 | situation, 9; circumstances, 17 |
| scene, trace, role | 0 each | none; for a role, "keep out of the way", obligation, duty |
| display | 1, as a verb | signal, 49; exhibit, 55, always a verb |

Two were worse: a Rules' word with another meaning. *Conduct* heads the steering
rules, which say what a vessel must do now; `evaluateConduct` judged what she had
done. *Traffic* in the Rules is separation schemes and density; `traffic` was the
other vessels.

## 1. Where names come from

| | level | cite |
|---|---|---|
| Names and the domain model are one decision, in one ADR. The earlier write-ups are inputs to it, not ADRs of their own. | ink | 2026-09-30 |
| Every earlier ADR in this family that was not plainly accepted is an input too. | ink | 2026-10-03 |
| The starting point is the Rules, not the earlier ADRs or schemas. | ink | `20261013t010609z` |
| Nouns are built from the Rules' own terms first, then mapped onto what the data encodes. A large rename is expected. | ink | `20261013t010609z` |
| The domain model and the API are designed together. | ink | `20261013t010609z` |
| A term in the table of settled terms has one meaning. Code never uses it in a way that contradicts the model. | ink | `20261017t094119z` |
| The terms the Rules use consistently appear in the API or, where the API picks another word, in its documentation. | ink | `20261017t093351z` |
| The Rules' language comes first in discussion and, in time, in doc comments. | ink | `20261017t084220z` |
| A Rules' word used with the wrong meaning is the worst kind of bad name, and is renamed first. | ink | `20261013t030511z` |

## 2. Settled terms

| term | means | replaces | level | cite |
|---|---|---|---|---|
| `Vessel` | one vessel | `Subject` | ink | `20261013t014728z` |
| `Circumstances` | the whole picture a vessel is in. Two vessels is the usual case, not the only one; with more, the case tends toward Rule 2. | `Situation`, `Pair`, `Scene` | ink | `20261013t014728z` |
| `others` | the other vessels | `traffic` | ink | `20261016t093754z` |
| traffic | the Rules' sense only: schemes, lanes and flow (Rule 10), density (Rule 6). Never the other vessels. | | ink | `20261017t094119z` |
| exhibit | what a vessel shows. What another sees or hears of her is observing, a different act, and the two never share a verb. | | ink | `20261017t084220z` |
| `fact:` keys | stay as they are | | ink | `20261013t014728z` |
| `kin:` keys | stay, with a note giving the Rules' word (`kin:sog_kn` is speed) | | ink | `20261013t014728z` |

Three names are gone: `Scene` and `evaluateEncounter`, in ink
(`20261013t030511z`), and `evaluateConduct`, `✎` (`20261013t030511z`), which is
not reused for the meaning it should have had.

## 3. Names held lightly

| concept | name | level | cite |
|---|---|---|---|
| lights, shapes and sounds together | `Signals`, for `Display` | `✎` | `20261013t014728z` |
| overtaking, head-on, crossing | `situation`, for `encounter` | `✎` | 2026-09-17 |
| what each vessel owes the other | `responsibilities`, each `{duty, by}`, for `roles` | `✎` | 2026-09-17 |
| the vessel asked about | `self` | `✎` | 2026-09-17 |
| working out one thing from others | `derive`, for `reduce` | `✎` | 2026-09-17 |
| the record over time | `track` or `plot`; either will do | `✎` | `20261017t094119z` |
| being weighed for the settled table | `track`, `appraisal`, `aspect`, `action` (open 3 and 9) | `✎` | `20261017t095353z` |

## 4. The input

One lookout, at night, sees a green sidelight on the port bow and cannot make out
a masthead light. Written down:

```js
const circumstances = {
  self: {
    id: 'self',
    fact: { 'fact:propulsion': 'propulsion:power', 'fact:activity': 'activity:none',
            'fact:position': 'position:underway',
            'fact:time': 'time:night', 'fact:visibility': 'visibility:good' },
    kin:  { 'kin:heading_deg': 90 },
    hist: { 'hist:was_overtaking': false },
    observed: [{ means: 'visual', of: 'A',
                 lights: ['light:sidelight_starboard'],
                 bearing_rel_deg: 330 }],                    // A, from self's heading: port bow
  },
  others: [{ id: 'A', hist: { 'hist:was_overtaking': false },
             geo: { 'geo:rel_bearing_deg': 60,               // self, from A's heading: her
                    'geo:risk_of_collision': true } }],      // starboard side, so green shows
  conditions: { 'env:narrow_channel': false },
};
```

| | level | cite |
|---|---|---|
| `Circumstances` is the one input record: self, the others as observed, the conditions. | `✎` | `20261017t093351z` |
| `self` is optional, for one use: "I see red over white, what could she be?" An empty self is enough. | `✎` | `20261028t072658z` |
| Self and every other vessel have one shape. Each carries its own detections, keyed by the other's id. | `✎` | `20261028t074422z` |
| How another vessel is known is a set of detections, not one field with three values. | `✎` | `20261028t073326z` |
| Each detection is yes or no, by its means. An interim choice, until the facts that matter for each means are known. | `✎` | `20261028t074422z` |
| What was perceived (`observed`) and what is asserted (`fact`) are kept apart. | `✎` | `20261030t040154z` |
| A fog signal heard is known by its direction, and that only roughly, not by its vessel. | `✎` | `20261117t101449z` |
| Whose a sound is may be known, inferred or wrong. | `✎` | `20261117t101557z` |
| Visibility is a fact of each vessel, not of the whole picture. | `✎` | `20261117t101449z` |
| It can differ between two vessels, and by direction. | `✎` | `20261117t102214z` |
| The test of the shape is whether it can state every combination of the Rules. | `✎` | `20261028t074422z` |
| Each thing observed is its own entry, and naming its vessel is optional. Built that way in the engine. | `?` | none |
| One vessel may carry both `fact` and `observed`. Allowed today. | `?` | open in the ledger, `20261017t200045z` |

## 5. The API

The same record, answered by colregs-engine at `0acb018`:

```js
const { appraisal, signals, indicated } = evaluate(circumstances);

appraisal.others[0].decides      // ['others[0].fact.fact:propulsion']
appraisal.others[0].candidates   // power-driven: crossing, Rule 15, self stands on
                                 // sailing: Rule 18(a)(iv), self gives way
```

| | level | cite |
|---|---|---|
| The top-level verb is `evaluate`, the usual word in a rules engine. | `✎` | `20261013t014728z` |
| Fewer operations than six, and perhaps fewer than four. | ink | `20261013t014728z` |
| One primitive, `evaluate(circumstances)`. The appraisal, the signals, what is indicated and the compliance are readings of its one result. | `✎` | `20261017t093351z`, `20261017t194429z` |
| Readings are getters, taken by destructuring, not methods. | `✎` | `20261017t194429z` |
| What another vessel's signals tell self is one of those readings, not an operation of its own. | `✎` | `20261017t093351z` |
| Observing runs before the appraisal, because the appraisal reads the facts that observing supplies. Each fact so supplied is tagged with its means. | `✎` | `20261030t040154z` |
| Where something observed leaves a fact in doubt, the engine answers both ways and names the fact that decides. It does not pick the likelier. | `✎` | `20261117t102640z` |
| `evaluate` is synchronous. | ink | `20261017t194429z` |
| Two forms stand for now: `evaluate`, and beside it one operation per question (below). Folding them into one waits until one is clearly preferred and it is certain that `evaluate` can carry every case. | ink | `20261017t200045z` |
| The Python package exports `evaluate` only. | ink | 2026-12-16 |
| `evaluateScene` and `reduceTraffic` are not exported. | ink | `20261016t093754z` |
| Shortcuts and a fluent builder come later. | ink | `20261017t194429z` |
| Which verbs are exported is API design, and the maintainer's call. | ink | `20261030t040154z` |

The operations beside `evaluate`:

| operation | the mariner's question | for | level | cite |
|---|---|---|---|---|
| `evaluateSignals` | What shall or may this vessel show and sound? | `evaluateDisplay` | `✎` | `20261013t030511z` |
| `evaluateCircumstances` | What do the Rules ask of each vessel here, now? | `evaluateEncounter` | `✎` | `20261013t030511z` |
| `evaluateCompliance` | Did each vessel comply (Rule 2(a))? | `evaluateConduct` | `✎` | `20261013t030511z` |
| a Rule 2(b) departure | Did special circumstances make a departure necessary? | `evaluateDeparture` | `?` | none |

## 6. Time

| | level | cite |
|---|---|---|
| The instant comes first: the contents of `Circumstances`, the readings and the inverse are settled before anything over time. | ink | `20261017t194429z` |
| The record over time is a collection of `Circumstances`, possibly sparse, with data carried forward from one frame to the next. | `✎` | `20261017t194429z` |
| One verb reads either, told apart by the shape of its input. | `✎` | `20261017t194429z` |
| Whether that record holds positions only, or the whole circumstances. | `?` | open in the ledger, `20261017t084220z` |

## 7. Rule categories and signals

The ledger says nothing about categories, and of Part D only the noun `Signals`.
So all of this section but one line is `?`. It restates
[ADR 0005](../adr/0005-rule-categories-and-the-situation-record.md),
[the Part D proposal](2026-09-18-part-d-signals-are-entries-with-an-act-class.md)
and [ADR 0026](../adr/0026-the-thing-is-signals.md) as answers on offer. "Built"
means it is in the data or the engine today.

| | from | built | level |
|---|---|---|---|
| Every paragraph has one category, of nine: definition, standard, scope, display, classification, precedence, conduct, care, meta. | 0005 | in part | `?` |
| Rules 2(a) and 2(b) are represented and never evaluated as entries. | 0005 | yes | `?` |
| `rel:overrides` says one paragraph prevails over another. | 0005 | yes | `?` |
| Four result statuses, each saying what the model knows and never what the law concludes. | 0005 | in part | `?` |
| Sound signals are entries like lights and shapes, with no table or time dimension of their own. | Part D | yes | `?` |
| What a vessel is doing with helm and engine is an `act:` fact, stated by the caller. | Part D | yes | `?` |
| Parts C and D share one noun, `Signals`. | 0026 | in the operation's name | `✎` `20261013t014728z` |

Two category names meet the naming rules in section 1:

- **`category:display`** uses a word the Rules use once, as a verb. If `Signals`
  becomes ink, does the category follow it? It is on 108 of the 137 entries. `?`
- **`category:conduct`** has the Rules' sense in its name, what a vessel must do,
  and the old sense in its description, "monitored over a trace, not evaluated at a
  point". No entry carries it yet. `?`

Both are identifiers, free to change until 1.0.0 (`REQ-MODEL-10`), and the names
are the maintainer's to choose.

## 8. Jurisdiction labels

| | level | cite |
|---|---|---|
| CEVNI's label is `cevni`, bare. A label is bare for an instrument that is no state's national law, and `<ISO 3166 code>/<waters>` otherwise. | ink | `20261105t044312z` |
| The Rhine and Danube instruments will be bare too. National versions keep `<country>/<waters>` and declare what they derive from. | ink | `20261105t044312z` |
| CEVNI is a second root with its own article numbers, not a delta over `intl`. | `✎` | `20261117t095709z` |
| A CEVNI provision is cited by its article, `3.08(1)(a)`, with the edition beside it. An agent's answer, put to the maintainer and not yet answered. | `?` | open in the ledger, `20261105t043705z` |

## 9. Not decided here

| | level | cite |
|---|---|---|
| Friendlier names for Rule 3's definitions, behind the `fact:` keys | ink | `20261013t014728z` |
| Small renames, such as the casing of `risk_of_collision` | ink | `20261013t014728z` |
| How course, speed, bearing and range map onto the `kin:` and `geo:` keys | ink | `20261013t014728z` |

## 10. Open

Each answer is an agent's, on offer.

| | the question | an answer on offer |
|--:|---|---|
| 1 | Does a change in conditions, such as fog coming down, end the record that compliance reads? | No. One record runs on, and the answer says when each duty began and ended. |
| 2 | Is the record over time the whole circumstances, or positions only? | The whole circumstances. Positions are never carried forward. |
| 3 | Is it called a track or a plot? | No answer on offer. |
| 4 | Is a Rule 2(b) departure a finding inside another answer, with no operation of its own? | Yes. 2(b) speaks of "construing and complying with these Rules", so it qualifies the other answers. |
| 5 | Does `FactRecord` stay, as the facts a `Vessel` carries? ADR 0011 inked the name; the ledger reopened it (`20261013t014728z`). | Yes. |
| 6 | Is it `responsibilities`, and inside it `duty` or `obligation`? | `responsibilities`, after Rule 18's title, and `duty`. The text favours obligation: 4 uses, against 1 of duty in this sense. |
| 7 | Is observing exported as a verb? | No. It stays a stage inside `evaluate`. |
| 8 | Is Rule 34 answered with the signals or with the appraisal, and does the caller state the manoeuvre or does the engine offer each one with its signal? | No answer on offer. Today the caller states it and the appraisal answers. |
| 9 | Is there an `Action`, for what Rules 8, 16 and 17 ask of a vessel? | No answer on offer. |
| 10 | Does the appraisal rest on what is indicated when no fact is asserted? | Yes, as built. |
| 11 | Is daylight a fact of each vessel, beside visibility? | Yes, as built. |
| 12 | Is glare restricted visibility? | No. Rule 3(l) lists weather. Glare is a vessel not seen. |
| 13 | Do `Encounter` and `pair` keep any place in the model? Predicates still read `pair:` facts. | No answer on offer. |

Gaps to name, not fill (`?`): close-quarters situation (Rules 8 and 19), safe
speed (Rule 6), look-out (Rule 5), and Rule 19(d) and (e), which turn on whether a
vessel is known by radar alone or heard. No entry covers any of them yet.

## What becomes of the folded documents

The first two columns are where each document's ground went. The last is an agent's
proposal, `?` on every row; nothing is marked superseded until this is an ADR.

| document | here | proposed |
|---|---|---|
| [0003](../adr/0003-language-as-a-dimension.md) language and text corpora | not touched | stands |
| [0005](../adr/0005-rule-categories-and-the-situation-record.md) categories, the situation record | sections 4 and 7 | superseded; its log of data changes stays as history |
| [0011](../adr/0011-api-shape.md) one verb per input | section 5 | superseded when the two forms become one |
| [0012](../adr/0012-trace-and-rule2-departure-api.md) trace and departure | sections 5 and 6 | the same |
| [0014](../adr/0014-engine-interface-owned-by-colregs.md) operations manifest | not touched; its names follow section 5 | stands |
| [0018](../adr/0018-jurisdiction-delta-is-a-merge-patch.md), [0020](../adr/0020-skeleton-is-a-delta.md) jurisdiction deltas | not touched | stand |
| [0019](../adr/0019-relation-reach-and-import-reads.md) what a relation reaches | not touched | stands |
| [0021](../adr/0021-rule-20c-is-a-modality-shift.md) Rule 20(c) | agrees: visibility is a fact of each vessel | stands |
| [Part D signals](2026-09-18-part-d-signals-are-entries-with-an-act-class.md) (0022) | section 7 | superseded |
| [the surface is the manifest](0023-surface-is-the-manifest.md) (0023) | section 5, which holds fewer operations than its six | superseded |
| [the conduct input](0024-the-conduct-input-is-vessels-a-plot-and-conditions.md) (0024) | sections 4 and 6; open 1, 2 and 3 | superseded |
| [how other vessels enter](0025-how-other-vessels-enter-the-model.md) (0025) | sections 2 and 4; open 13 | superseded |
| [0026](../adr/0026-the-thing-is-signals.md) the thing is signals | sections 3 and 7; open 8 | superseded |

ADRs plainly accepted are not folded, and stand. Some are written in names this
draft moves, among them
[0015](../adr/0015-rule-ids-are-paragraph-keys.md),
[0016](../adr/0016-encounter-roles-are-pooled-across-frames.md) and
[0017](../adr/0017-closed-vocabularies-are-prefixed-identifiers.md). Their rules
stay; their `roles` and `encounter` would be read as `responsibilities` and
`situation`, once those names are ink.

## Consequences

Where the code and this draft part today, measured on colregs `0efa240` and
colregs-engine `0acb018`. Neither side is changed here.

| the draft | the code |
|---|---|
| `Circumstances` replaces `Situation` | `evaluateCircumstances` still takes a `Situation` |
| `situation` means only overtaking, head-on or crossing | `data/facts.json` still calls the two-vessel record `situation` too |
| `Signals`, for `Display` | `evaluateSignals` returns a `DisplayEvaluation` of `Display`s |
| `responsibilities` | the answer's key is `roles` |
| no `trace` | `evaluateCompliance` takes a `Trace` |
| compliance is a reading of `evaluate` | reading it throws, "not built yet" |
| observations belong to the vessel that made them | the engine reads them on self; `circumstances.schema.json` puts them on the other vessel |

- **Cost to reverse.** Delete this file. No code or data reads it.
