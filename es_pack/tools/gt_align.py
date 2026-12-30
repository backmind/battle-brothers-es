"""Anchored audit of the whole corpus against the January tree.

Idea: the files of the fan tree are the SAME game files, translated, so their
literals are in the same order. Aligning the two sequences of literals gives,
for each English string, what the translator put in that exact position. That is
ground truth for ALIGNMENT, not for quality.

The alignment is done with difflib, which gives equal blocks (anchors) and
replaced blocks (gaps). Inside a gap of the same size on both sides, the
correspondence is one to one; if the sizes differ, it is AMBIGUOUS and nothing
is proposed, because resolving an ambiguous gap by elimination has already
proved to be conjecture, not evidence.

The high-value signal is not "differs from the source", which almost always
means we improved it, but SHIFTED: our value for an entry is exactly the one the
source gives to ANOTHER entry of the same file. That is the signature of the
shift, and it is the one that found Lindwurms called "Trols".

The comparisons FOLD the accents, for two reasons. One, that a shift with one
accent mark of difference looked like a plain difference and got away. And two,
that this way the differences that are only in accents come out in their own
count instead of inflating the one of real differences: there are about a
hundred, and in almost all of them we have the accent and the source does not.

Usage:
    PYTHONUTF8=1 uv run python es_pack/tools/gt_align.py [--todos]
"""
import re
import sys
import unicodedata
from difflib import SequenceMatcher
from pathlib import Path

REPO = Path(__file__).resolve().parents[2]
from rutas import ARBOLES  # noqa: E402  see rutas.py
EN = ARBOLES / "original_current"
FAN = ARBOLES / "spanish_tr"
CORPUS = REPO / "es_pack" / "corpus" / "base_es.nut"

LITERAL_RE = re.compile(r'"((?:[^"\\\n]|\\.)*)"')
PAR_RE = re.compile(r'\ben\s*=\s*"((?:[^"\\]|\\.)*)"\s*\n\s*es\s*=\s*"((?:[^"\\]|\\.)*)"')


def plegar(texto):
    """Removes accent marks and the tilde of the ñ, keeping the case.

    They are compared this way so that one accent mark of difference does not
    hide a shift: our value can be the one the source gives to another entry and
    also have a lost accent, and without folding the two facts cover each other
    up.
    """
    return "".join(c for c in unicodedata.normalize("NFD", texto)
                   if unicodedata.category(c) != "Mn")


def carga_corpus():
    pares = {}
    for m in PAR_RE.finditer(CORPUS.read_text(encoding="utf-8")):
        pares.setdefault(m.group(1), m.group(2))
    return pares


def alinea(a, b):
    """Returns [(i, j)] matching literal i of `a` with literal j of `b`.

    It only matches inside equal blocks (anchors) and inside replaced blocks of
    the SAME size. Gaps of different size are left out.
    """
    pares, ambiguos = [], 0
    for tag, i1, i2, j1, j2 in SequenceMatcher(None, a, b, autojunk=False).get_opcodes():
        if tag == "equal":
            pares += [(i, j) for i, j in zip(range(i1, i2), range(j1, j2))]
        elif tag == "replace":
            if i2 - i1 == j2 - j1:
                pares += [(i, j) for i, j in zip(range(i1, i2), range(j1, j2))]
            else:
                ambiguos += i2 - i1
    return pares, ambiguos


def main():
    todos = "--todos" in sys.argv
    pares = carga_corpus()
    print(f"pares del corpus: {len(pares)}")

    n_fich = n_sin_gemelo = ambiguos_tot = 0
    coincide = distinto = 0
    desplazados, solo_acentos = [], []
    vistos = set()

    for f in sorted(EN.rglob("*.nut")):
        rel = f.relative_to(EN).as_posix()
        gemelo = FAN / rel
        if not gemelo.exists():
            n_sin_gemelo += 1
            continue
        n_fich += 1
        try:
            a = LITERAL_RE.findall(f.read_text(encoding="utf-8", errors="replace"))
            b = LITERAL_RE.findall(gemelo.read_text(encoding="utf-8", errors="replace"))
        except OSError:
            continue
        emparejados, amb = alinea(a, b)
        ambiguos_tot += amb
        # which other positions this file offers, to detect a shift. It is
        # indexed by the folded form so that one accent mark of difference does
        # not hide the shift.
        fan_por_valor = {}
        for i, j in emparejados:
            fan_por_valor.setdefault(plegar(b[j]), []).append(i)

        for i, j in emparejados:
            en, gt = a[i], b[j]
            es = pares.get(en)
            if not es or (en, rel) in vistos:
                continue
            vistos.add((en, rel))
            if es == gt:
                coincide += 1
                continue
            if plegar(es) == plegar(gt):
                solo_acentos.append((rel, en, es, gt))
                continue
            distinto += 1
            duenos = [k for k in fan_por_valor.get(plegar(es), []) if a[k] != en]
            if duenos:
                desplazados.append((rel, en, es, gt, a[duenos[0]]))

    print(f"ficheros con gemelo en la fuente: {n_fich} (sin gemelo: {n_sin_gemelo})")
    print(f"literales en huecos ambiguos, omitidos: {ambiguos_tot}")
    print()
    print(f"cadenas alineadas y presentes en el corpus:")
    print(f"   coinciden con la fuente:  {coincide}")
    print(f"   sólo difieren en acentos: {len(solo_acentos)}")
    print(f"   difieren de verdad:       {distinto}")
    print(f"   de las que DESPLAZADAS:   {len(desplazados)}")
    print()
    if solo_acentos:
        print("SÓLO ACENTOS (una de las dos lleva una tilde que la otra no):")
        for rel, en, es, gt in (solo_acentos if todos else solo_acentos[:15]):
            print(f"  {en[:34]:36s} nuestro: {es[:30]:32s} fuente: {gt[:30]}")
        if not todos and len(solo_acentos) > 15:
            print(f"  ... y {len(solo_acentos) - 15} más (usa --todos)")
        print()
    print("DESPLAZADAS (nuestro valor es el que la fuente da a otra entrada del mismo fichero):")
    print(f"{'fichero':44s} {'en':22s} {'nuestro es':24s} {'la fuente pone':24s} y ese valor es de")
    print("-" * 150)
    for rel, en, es, gt, otro in (desplazados if todos else desplazados[:60]):
        print(f"{rel[-43:]:44s} {en[:21]:22s} {es[:23]:24s} {gt[:23]:24s} {otro[:28]}")
    if not todos and len(desplazados) > 60:
        print(f"... y {len(desplazados) - 60} más (usa --todos)")


if __name__ == "__main__":
    main()
