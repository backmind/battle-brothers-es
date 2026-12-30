"""Builds the zip of the debug mode, only for testing.

Usage:
    PYTHONUTF8=1 uv run python es_pack/tools/build_depuracion.py

 Reads   es_pack/depuracion/**
 Writes  es_pack/build/mod_battle_brothers_es_depuracion.zip

With the zip in data, each text visible on screen that looks like English comes
out once in the log as "[es-depuracion] ...", whether it goes through Rosetta
or not. It is not part of the release: take it out of data to play normally.
"""
import zipfile
from pathlib import Path

RAIZ = Path(__file__).resolve().parents[1]
ORIGEN = RAIZ / "depuracion"
DESTINO = RAIZ / "build" / "mod_battle_brothers_es_depuracion.zip"


def main():
    DESTINO.parent.mkdir(exist_ok=True)
    ficheros = sorted(p for p in ORIGEN.rglob("*") if p.is_file())
    with zipfile.ZipFile(DESTINO, "w", zipfile.ZIP_DEFLATED) as z:
        for p in ficheros:
            z.write(p, p.relative_to(ORIGEN).as_posix())
    print("zip:", DESTINO, "(%d ficheros)" % len(ficheros))


if __name__ == "__main__":
    main()
