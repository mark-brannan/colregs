# Gherkin steps for implementers

Bind these three steps in any language and replay `fixtures/*.feature` to show conformance ([ADR 0014](adr/0014-engine-interface-owned-by-colregs.md)). `scripts/gherkin.mjs` generates them; never edit.

| Step                                               | Binds to in `data/operations.json`                                         |
| -------------------------------------------------- | -------------------------------------------------------------------------- |
| `Given the <input> under "<jurisdiction>":`        | `operations.<verb>.inputs[0]`: `name` is `<input>`, `schema` validates it  |
| `When the verb "<verb>" is evaluated`              | the key under `operations`, today `evaluate`                               |
| `Then self's signals are exactly:`                 | the `fixtures[]` entry whose `reading` is `signals`                        |
| `Then the appraisal against the other is exactly:` | the `fixtures[]` entry whose `reading` is `appraisal.others[0].evaluation` |

Each `Then` table's rows match `fixtures[].expect`; a blank `modality` means none.

| Replay | Does                                                                    |
| ------ | ----------------------------------------------------------------------- |
| Given  | parse the doc string, validate it against the input schema              |
| When   | call your engine's binding of the verb                                  |
| Then   | read `reading` from the result; its entries must equal the table's rows |

A scenario tagged `@illustrative` is not yet binding; skip it.
