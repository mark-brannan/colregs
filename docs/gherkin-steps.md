# Gherkin steps for implementers

Bind these three steps in any language and replay `fixtures/*.feature` to show conformance ([ADR 0014](adr/0014-engine-interface-owned-by-colregs.md)). `scripts/gherkin.mjs` generates them; never edit.

| Step                                               | Binds to in `data/operations.json`                                         |
| -------------------------------------------------- | -------------------------------------------------------------------------- |
| `Given the <input> under "<jurisdiction>":`        | `operations.<verb>.inputs[0]`: `name` is `<input>`, `schema` validates it; `<jurisdiction>` is the case's `jurisdiction`, else the file's |
| `When the verb "<verb>" is evaluated`              | the key under `operations` binding the fixture file; `evaluate` where one does |
| `Then self's signals are exactly:`                 | the `fixtures[]` entry whose `reading` is `signals`                        |
| `Then the appraisal against the other is exactly:` | the `fixtures[]` entry whose `reading` is `appraisal.others[0].evaluation` |

Each `Then` table's rows are the case's `expect` in `fixtures/*-fixtures.json`. A filled `modality` must match the modality the engine gives that entry; a blank one asserts nothing about modality.

| Replay | Does                                                                    |
| ------ | ----------------------------------------------------------------------- |
| Given  | parse the doc string, validate it against the input schema              |
| When   | call your binding of the verb under the Given's `<jurisdiction>`, passed as your binding takes options |
| Then   | read `reading` from the result; its `applied` ids must equal the table's rows, and `modalities[entry]` each filled `modality`; an appraisal table covers only the categories `expect_scope` names in `fixtures/situation-fixtures.json` |

A scenario tagged `@illustrative` is not yet binding; skip it.
