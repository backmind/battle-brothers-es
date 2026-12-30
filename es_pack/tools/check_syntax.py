"""Squirrel syntax check of the generated pack.

The Makefile of the original project runs `squirrel -c` on each .nut, but there
was no interpreter installed here, so that step was being skipped. If one is
available it is used; if not, it says so and nothing is blocked.

The interpreter that works is the Squirrel 3.0.7 that comes with the game's
decompiling tools (sq.exe). It is looked for in this order:
  1. environment variable SQ_BIN
  2. sq.exe / squirrel in the PATH
  3. known paths of the game's tools tree

Direct use:  uv run python es_pack/tools/check_syntax.py [file.nut ...]

With no arguments it checks the artifacts that build_dist generates.
"""
import os
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path

REPO = Path(__file__).resolve().parents[2]
BUILD = REPO / "es_pack" / "build"

from rutas import HERRAMIENTAS  # noqa: E402  see rutas.py
RUTAS_CONOCIDAS = [HERRAMIENTAS / "sq.exe"]


def es_squirrel(ruta):
    try:
        r = subprocess.run([str(ruta), "-v"], capture_output=True, text=True, timeout=10)
    except (OSError, subprocess.SubprocessError):
        return False
    return "Squirrel" in (r.stdout + r.stderr)


def localiza_interprete():
    ruta = os.environ.get("SQ_BIN")
    if ruta and Path(ruta).is_file():
        return Path(ruta)
    for nombre in ("sq", "sq.exe", "squirrel", "squirrel.exe"):
        encontrado = shutil.which(nombre)
        # Other programs have the same name (the squirrel.exe of Electron
        # installers, the sq of Sequoia PGP on Debian): it only counts if it
        # says it is Squirrel.
        if encontrado and es_squirrel(encontrado):
            return Path(encontrado)
    for ruta in RUTAS_CONOCIDAS:
        if ruta.is_file():
            return ruta
    return None


def comprueba(ficheros, interprete=None):
    """Returns (interpreter, [(file, error_output)]).

    If there is no interpreter, it returns (None, []) and the caller decides.
    """
    interprete = interprete or localiza_interprete()
    if interprete is None:
        return None, []
    fallos = []
    with tempfile.TemporaryDirectory() as tmp:
        salida = Path(tmp) / "out.cnut"
        for f in ficheros:
            if not Path(f).is_file():
                fallos.append((str(f), "no existe"))
                continue
            r = subprocess.run(
                [str(interprete), "-c", "-o", str(salida), str(f)],
                capture_output=True, text=True, errors="replace")
            if r.returncode != 0 or "ERROR" in (r.stdout + r.stderr).upper():
                fallos.append((str(f), (r.stdout + r.stderr).strip()[:400]))
    return interprete, fallos


def artefactos():
    # The preloads of the build come from everything copied from src/scripts,
    # not from a fixed list: that way new hooks enter the check on their own.
    if (BUILD / "scripts").is_dir():
        preloads = sorted((BUILD / "scripts").rglob("*.nut"))
    else:
        preloads = [BUILD / "scripts" / "!mods_preload" / "mod_battle_brothers_es.nut"]
    # The same with what the preload includes: the pairs of each corpus, the
    # ids, the table of titles and the hooking into each mod.
    incluidos = sorted((BUILD / "mod_battle_brothers_es").glob("*.nut"))
    return (incluidos or [BUILD / "mod_battle_brothers_es" / "base_es.nut"]) + preloads + [
        BUILD / "patterns_wip.nut",
    ]


def main():
    ficheros = [Path(a) for a in sys.argv[1:]] or artefactos()
    interprete, fallos = comprueba(ficheros)
    if interprete is None:
        print("sintaxis: sin interprete Squirrel disponible, no se comprueba")
        print("  (indica uno con SQ_BIN=/ruta/a/sq.exe)")
        return 0
    print("sintaxis: %s" % interprete.name)
    for f, err in fallos:
        print("  FALLA %s\n    %s" % (Path(f).name, err))
    if not fallos:
        print("  %d ficheros compilan" % len(ficheros))
    return 1 if fallos else 0


if __name__ == "__main__":
    sys.exit(main())
