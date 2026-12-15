# Gherkin steps for implementers

Every scenario in `fixtures/*.feature` has the same three steps. An engine in
any language binds these three step definitions and replays the files; that
replay is how it shows it conforms ([ADR 0014](adr/0014-engine-interface-owned-by-colregs.md)).
The `.feature` files are generated from `fixtures/*-fixtures.json` by
`scripts/gherkin.mjs`: read them, never edit them.

## The steps

| Step | Binds to in `data/operations.json` |
| --- | --- |
| `Given the <input> under "<jurisdiction>":` then a JSON doc string | `operations.<verb>.inputs[0].name` names `<input>`; `inputs[0].schema` is the doc's schema. The jurisdiction is the case's, else the fixture file's. |
| `When the verb "<verb>" is evaluated` | the key under `operations`: today `evaluate`, taking `circumstances` |
| `Then <reading> exactly:` then an `entry`, `modality` table | the `fixtures[]` entry's `reading` (the part of the result the rows cover) and `expect` (the schema of the rows) |

A blank `modality` cell asserts that entry carries none. A scenario tagged
`@<status>` is not yet binding; skip it or report it as pending.

## Showing conformance

1. Read `data/operations.json`; take each verb's `inputs` and `output` schemas.
2. For each `fixtures[].file`, run its `.feature` through any Gherkin runner.
3. `Given` parses the doc string and validates it against the input schema.
   `When` calls your engine's binding of the verb with it. `Then` reads the
   named `reading` out of the result and compares its entries, as a set, with
   the table.
4. Every scenario passing means the engine reproduces the contract. The
   predicate semantics are those in `README.md`.

An operation whose `fixtures` list is empty has no scenarios yet.
