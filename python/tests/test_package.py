"""Smoke test run against the built wheel: the data is inside it and parses."""

import json

import colregs


def test_data_ships():
    assert json.loads((colregs.DATA / "version.json").read_text())["version"] == colregs.__version__
    assert (colregs.DATA / "rules.json").is_file()
    assert any(colregs.SCHEMA.glob("*.json"))
    assert (colregs.FIXTURES / "applicability-fixtures.json").is_file()
