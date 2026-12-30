"""Extracts the strings of a game .cnut, without depending on the decompiled
tree.

The .cnut files come encrypted inside the .dat files; bbsq.exe -d decrypts them
in place, and from there the Squirrel bytecode stores each literal as a length (4
bytes little endian) plus the text. That is all it takes to compare the corpus
with THE GAME instead of with the reference tree, which is a mirror that can get
old (that is how the five DLC files and this event of the cultist origin were
lost).

Usage:
    PYTHONUTF8=1 uv run python es_pack/tools/cnut_strings.py <path/in/the/dat>
    PYTHONUTF8=1 uv run python es_pack/tools/cnut_strings.py --todos > salida.tsv

Requires bbsq.exe, which lives with the game's decompiling tools.
"""
import os
import re
import shutil
import struct
import subprocess
import sys
import tempfile
import zipfile
from pathlib import Path

from rutas import DATA, HERRAMIENTAS as BIN  # noqa: E402  see rutas.py
BBSQ = BIN / "bbsq.exe"


def descifrar(datos):
    """bbsq -d works in place, so it is given a temporary copy"""
    tmp = Path(tempfile.mkdtemp(prefix="cnut_"))
    try:
        p = tmp / "x.cnut"
        p.write_bytes(datos)
        r = subprocess.run([str(BBSQ), "-d", str(p)], capture_output=True, cwd=str(BIN))
        if r.returncode != 0:
            return None
        return p.read_bytes()
    finally:
        shutil.rmtree(tmp, ignore_errors=True)


IMPRIMIBLE = re.compile(rb"[\x09\x0a\x0d\x20-\x7e\x80-\xff]{2,}")


def cadenas(datos):
    """literals with their length in front, which is how Squirrel stores them"""
    out, vistos = [], set()
    for m in IMPRIMIBLE.finditer(datos):
        ini, fin = m.span()
        # the length can be at any earlier position of the block
        for desp in range(0, min(64, fin - ini)):
            pos = ini + desp
            if pos < 4:
                continue
            largo = struct.unpack_from("<i", datos, pos - 4)[0]
            if 2 <= largo <= fin - pos:
                s = datos[pos:pos + largo]
                try:
                    txt = s.decode("utf-8")
                except UnicodeDecodeError:
                    continue
                if txt not in vistos:
                    vistos.add(txt)
                    out.append(txt)
    return out


def del_dat(ruta):
    for dat in sorted(DATA.glob("data_*.dat")):
        with zipfile.ZipFile(dat) as z:
            if ruta in z.namelist():
                return z.read(ruta)
    return None


def main():
    if len(sys.argv) < 2:
        print(__doc__)
        return 2
    if sys.argv[1] == "--todos":
        for dat in sorted(DATA.glob("data_*.dat")):
            with zipfile.ZipFile(dat) as z:
                for n in z.namelist():
                    if not n.endswith(".cnut"):
                        continue
                    d = descifrar(z.read(n))
                    if d is None:
                        print(f"{n}\tERROR", file=sys.stderr)
                        continue
                    for s in cadenas(d):
                        if len(s) > 3 and " " in s:
                            print(f"{n}\t{s}".replace("\n", "\\n"))
        return 0
    datos = del_dat(sys.argv[1])
    if datos is None:
        print("no esta en ningun .dat:", sys.argv[1])
        return 1
    d = descifrar(datos)
    if d is None:
        print("bbsq no pudo descifrarlo")
        return 1
    for s in cadenas(d):
        print(repr(s))
    return 0


if __name__ == "__main__":
    sys.exit(main())
