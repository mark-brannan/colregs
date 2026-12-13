"""COLREGS data: the JSON files, schemas and fixtures of the colregs repository.

The package holds no logic. It locates the files; reading them is the
consumer's business.
"""

from importlib.metadata import version as _version
from pathlib import Path

__version__ = _version("colregs")

ROOT = Path(__file__).resolve().parent
DATA = ROOT / "data"
SCHEMA = ROOT / "schema"
FIXTURES = ROOT / "fixtures"
IMAGES = ROOT / "images"

__all__ = ["__version__", "ROOT", "DATA", "SCHEMA", "FIXTURES", "IMAGES"]
