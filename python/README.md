# colregs

COLREGS 72 and its national amalgamations as language-neutral JSON, the same
data the npm package `colregs` carries, for Python.

```python
import json
import colregs

rules = json.loads((colregs.DATA / "rules.json").read_text())
fixtures = colregs.FIXTURES / "applicability-fixtures.json"
```

`colregs.DATA`, `colregs.SCHEMA` and `colregs.FIXTURES` are `pathlib.Path`s to
the `data/`, `schema/` and `fixtures/` directories of
[mark-brannan/colregs](https://github.com/mark-brannan/colregs). What the files
mean is described there.
