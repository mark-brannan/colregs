"""Smoke test run against the built wheel: the data is inside it and parses."""

import json

import colregs


def test_data_ships():
    assert json.loads((colregs.DATA / "version.json").read_text())["version"] == colregs.__version__
    assert (colregs.DATA / "rules.json").is_file()
    assert any(colregs.SCHEMA.glob("*.json"))
    assert (colregs.FIXTURES / "applicability-fixtures.json").is_file()
    images = json.loads((colregs.DATA / "images.json").read_text())["images"]
    assert all((colregs.IMAGES / name).is_file() for name in images)
