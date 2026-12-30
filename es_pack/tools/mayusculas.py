"""Detector of capital letters copied from English.

English capitalizes titles: "Orc Warrior", "Blade Dancer", "Beasts of Winter".
Spanish does not: only the first letter of the label, and everything inside in
lowercase except proper names. Translating word by word drags the capital
letter along and leaves "Guerreros Orcos", "Danzarines de Cuchillas", "Bestias
del Invierno".

The trick is the same one erratas.py uses: the corpus is its own dictionary. If
"orcos" appears in lowercase fifty times, then "Orcos" in the middle of a
sentence is a calque, not a proper name. And the other way round, "Davkul" or
"Kayce" never appear in lowercase, so they are never flagged.

Only the words that do NOT open a sentence are looked at: the first word of the
value is discarded, and so is any word that comes after a period, a colon,
quotes, an opening parenthesis, a question or exclamation mark, an image or a
line break.

The report separates two populations because they are not judged the same way:

  ROTULOS   (labels) short values, which are names of units, items and skills.
            Here a capital letter inside is almost always a calque, and this is
            the list to act on.
  PROSA     (prose) descriptions and events, where legitimate proper names
            abound ("el Joven Anselm", "el Rey Nomada"). They are only counted.

Usage:
    PYTHONUTF8=1 uv run python es_pack/tools/mayusculas.py [-v] [minimo]
"""
import re
import sys
from collections import Counter, defaultdict
from pathlib import Path

REPO = Path(__file__).resolve().parents[2]
CORPUS = REPO / "es_pack" / "corpus" / "base_es.nut"

CAMPO = re.compile(r'^\s*(es|n1|n2|n5)\s*=\s*"(.*)"\s*$')
# what opens a paragraph is replaced by the line break, which does open a
# sentence
PARRAFO = re.compile(r"\[img[^\]]*\][^\[]*\[/img\w*\]|\[/?p[^\]]*\]|\\n")
# the rest of the tags and markers open nothing: a plain space
HUECO = re.compile(r"\[[^\]]*\]|<[^>]*>|%\w+%|\\x[0-9a-f]{2}|&\w+;|\\\\")
TOKEN = re.compile(r"([A-Za-zÁÉÍÓÚÜÑáéíóúüñ]{2,})")
ABRE = set(".:!?¿¡\"'([{-–—/|\n")
CORTO = 9   # words: above this it is prose, not a label


def abre_frase(texto, ini):
    i = ini - 1
    while i >= 0 and texto[i] in " \t":
        i -= 1
    return i < 0 or texto[i] in ABRE


def main():
    verbose = "-v" in sys.argv
    minimo = next((int(a) for a in sys.argv[1:] if a.isdigit()), 3)

    valores = []
    for i, linea in enumerate(CORPUS.read_text(encoding="utf-8").split("\n")):
        m = CAMPO.match(linea)
        if m:
            v = HUECO.sub(" ", PARRAFO.sub("\n", m.group(2)))
            valores.append((i + 1, v))

    minus = Counter()
    for _ln, v in valores:
        for m in TOKEN.finditer(v):
            if m.group(1).islower():
                minus[m.group(1)] += 1

    print(f"valores en castellano: {len(valores)}")
    print(f"palabras vistas en minuscula: {len(minus)}")

    rotulos, prosa = defaultdict(list), Counter()
    for ln, v in valores:
        corto = len(v.split()) <= CORTO
        for m in TOKEN.finditer(v):
            w = m.group(1)
            if w[0].islower() or w.upper() == w:      # neither lowercase nor an ACRONYM
                continue
            if abre_frase(v, m.start()):
                continue
            n = minus.get(w.lower(), 0)
            if n < minimo:                             # proper name: never in lowercase
                continue
            if corto:
                rotulos[w].append((ln, n, v))
            else:
                prosa[w] += 1

    tot = sum(len(v) for v in rotulos.values())
    print(f"\n=== ROTULOS: {tot} apariciones en {len(rotulos)} palabras ===\n")
    for w in sorted(rotulos, key=lambda x: (-len(rotulos[x]), x)):
        casos = rotulos[w]
        print(f"  {w!r} x{len(casos)}   (en minuscula {casos[0][1]} veces)")
        for ln, _n, v in (casos if verbose else casos[:4]):
            print(f"       l{ln:<7} {v.strip()}")
    print(f"\n=== PROSA: {sum(prosa.values())} apariciones en {len(prosa)} palabras "
          f"(nombres propios legitimos mezclados; solo se cuenta) ===")
    for w, n in prosa.most_common(25):
        print(f"  {w!r} x{n}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
