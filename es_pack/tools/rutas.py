"""The paths of this machine: the installed game and the decompiling tools.

No tool has a disk path written in it. They are configured in the `.env` at the root
of the repo (there is a `.env.example`) or as environment variables:

    DATA_DIR         the game's data folder
    BB_HERRAMIENTAS  the folder of the decompiling tools: sq.exe,
                     bbsq.exe and comparer/ with the decompiled trees
                     (original, original_current, spanish_tr, spanish_305)

The tools that only work with the corpus (the build, the checks, the tests) need
none of this. The others fail with a clear message if the path they ask for does not
exist.
"""
import os
from pathlib import Path

REPO = Path(__file__).resolve().parents[2]
ENV = REPO / ".env"
SIN_CONFIGURAR = Path("<sin configurar>")


def valor(nombre):
    """The environment variable, or the NOMBRE=valor line of the .env, or None."""
    v = os.environ.get(nombre)
    if v:
        return v
    if ENV.is_file():
        for linea in ENV.read_text(encoding="utf-8", errors="replace").splitlines():
            if linea.startswith(nombre + "="):
                return linea.split("=", 1)[1].strip().strip('"').replace("\\ ", " ")
    return None


def ruta(nombre):
    v = valor(nombre)
    return Path(v) if v else SIN_CONFIGURAR


DATA = ruta("DATA_DIR")
HERRAMIENTAS = ruta("BB_HERRAMIENTAS")
ARBOLES = HERRAMIENTAS / "comparer"
