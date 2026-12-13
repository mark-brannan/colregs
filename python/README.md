# colregs

COLREGS 72 and its national amalgamations as language-neutral JSON, the same
data the npm package `colregs` carries, for Python.

> **Status: pre-release.** Not complete, and not fit for navigation. Navigate
> by the published rules.

```python
import json
import colregs

rules = json.loads((colregs.DATA / "rules.json").read_text())
fixtures = colregs.FIXTURES / "applicability-fixtures.json"
```

`colregs.DATA`, `colregs.SCHEMA`, `colregs.FIXTURES` and `colregs.IMAGES` are
`pathlib.Path`s to the `data/`, `schema/`, `fixtures/` and `images/` directories of
[mark-brannan/colregs](https://github.com/mark-brannan/colregs). What the files
mean is described there.
