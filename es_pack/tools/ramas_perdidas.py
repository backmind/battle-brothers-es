"""Work queue of the dialog branches missing in the Spanish.

Event texts are written with blocks of variants, `{a|b|c}`, and the game picks a
branch at random. There are texts where the Spanish has fewer branches than the
English, so the Spanish version offers less variety. It breaks nothing: you just
see less.

THE QUEUE IS DERIVED FROM THE CORPUS, not from a saved list. A text stops
appearing as soon as it has as many branches as the English, so progress is
implicit and there is no state file that can get out of sync. To resume
interrupted work, just run this again.

Usage:
    PYTHONUTF8=1 uv run python es_pack/tools/ramas_perdidas.py
        lists the pending texts, in a stable order

    PYTHONUTF8=1 uv run python es_pack/tools/ramas_perdidas.py N
        dumps text N in full, English and Spanish, with the branches separated
        and numbered, which is how you see which one is missing
"""
import re
import sys
from pathlib import Path

REPO = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(REPO / "es_pack" / "tools"))
from checks import ABRE_RE  # noqa: E402

CORPUS = REPO / "es_pack" / "corpus" / "base_es.nut"
from rutas import ARBOLES  # noqa: E402  see rutas.py
ANTIGUO = ARBOLES / "original"
PAR_RE = re.compile(r'\ben\s*=\s*"((?:[^"\\]|\\.)*)"\s*\n\s*es\s*=\s*"((?:[^"\\]|\\.)*)"')


def pendientes():
    """Texts where the Spanish has fewer branches than the English, in a stable
    order.

    The order is that of the corpus, which only changes if it is regenerated, so
    two runs in a row give the same numbering.
    """
    vistos, salida = set(), []
    for m in PAR_RE.finditer(CORPUS.read_text(encoding="utf-8")):
        en, es = m.group(1), m.group(2)
        if en in vistos or not es:
            continue
        vistos.add(en)
        if not (ABRE_RE.search(en) or "|" in en):
            continue
        faltan = en.count("|") - es.count("|")
        if faltan > 0:
            salida.append((en, es, faltan))
    return salida


def ramas(texto):
    """Splits at every bar, whatever its brace level, keeping the rest intact."""
    return texto.split("|")


def main():
    cola = pendientes()
    if len(sys.argv) > 1:
        n = int(sys.argv[1])
        if not 1 <= n <= len(cola):
            raise SystemExit(f"hay {len(cola)} textos pendientes; pide entre 1 y {len(cola)}")
        en, es, faltan = cola[n - 1]
        print(f"TEXTO {n} de {len(cola)}: al español le faltan {faltan} rama(s)\n")
        for etiqueta, txt in (("INGLÉS", en), ("ESPAÑOL", es)):
            trozos = ramas(txt)
            print(f"===== {etiqueta}: {len(trozos)} rama(s) =====")
            for i, t in enumerate(trozos, 1):
                print(f"--- rama {i} ---")
                print(t)
            print()
        return 0

    total = sum(f for _, _, f in cola)
    print(f"textos pendientes: {len(cola)}   ramas que faltan: {total}\n")
    print(f"{'#':>3}  {'faltan':>6}  {'ramas en':>8}  texto")
    print(f"{'':>3}  {'':>6}  {'en / es':>8}")
    print("-" * 100)
    for i, (en, es, faltan) in enumerate(cola, 1):
        print(f"{i:3d}  {faltan:6d}  {en.count('|') + 1:3d} /{es.count('|') + 1:3d}  {en[:70]}")
    print()
    print("Para ver uno entero:  ramas_perdidas.py <numero>")
    return 0


if __name__ == "__main__":
    sys.exit(main())
