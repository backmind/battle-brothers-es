"""OBSOLETE since 18 August 2026, kept as a historical reference.

Upstream fixed the bug in b671320 ("fix empty _code for a lone string, no crash
anymore on -r"), by building the code slice properly instead of tolerating the empty
one. Checked on the case that motivated it: plain rosetta.py processes the 45 files of
settlements/situations without aborting and its output is byte for byte identical to
this wrapper's. Use rosetta.py directly for new regenerations.

Launcher for rosetta.py with a workaround for an upstream bug: _prepare_code(code)
crashes with min() on an empty list when a reference block is refreshed with an empty
_code, and the whole file loses its extraction. Here it is patched in memory (the
upstream file is not touched); the bug will be reported upstream. Used exactly like
rosetta.py:

    PYTHONUTF8=1 uv run python es_pack/tools/extract_wrapper.py <dir> -les -r <ref> -q
"""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[2] / "vendor" / "rosetta"))
import rosetta

_orig_prepare_code = rosetta._prepare_code


def _safe_prepare_code(code):
    if not code:
        return ""
    return _orig_prepare_code(code)


rosetta._prepare_code = _safe_prepare_code

if __name__ == "__main__":
    rosetta.main()
