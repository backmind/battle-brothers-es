"""Typo detector that needs no dictionary.

The corpus is its own dictionary: it is 15,000 pairs and a million and a half
characters of Spanish, so a correct word appears many times and a typo appears
only once. That is the rule: a word that appears once or twice and that is one
slip away from another that appears many times is a typo candidate.

That is how "suficietnes" for suficientes, "siemrpe" for siempre, "hueargo" for
huargo and "Danzarínes" for Danzarines turned up, which no previous sweep saw
because the checks looked at specific classes (accent marks, duplicates,
tokens) and not at the vocabulary.

The slips are three: an extra letter, two adjacent letters swapped and a
missing accent mark. For the first two, the rare word is tried with one letter
less and with each pair of letters swapped, and the result is looked up among
the frequent ones.

Usage:
    PYTHONUTF8=1 uv run python es_pack/tools/erratas.py [minimo_frecuente]
"""
import re
import sys
import unicodedata
from collections import Counter, defaultdict
from pathlib import Path

REPO = Path(__file__).resolve().parents[2]
CORPUS = REPO / "es_pack" / "corpus" / "base_es.nut"

CAMPO = re.compile(r'^\s*(es|n1|n2|n5)\s*=\s*"(.*)"\s*$')
# drop tags, markers, images and placeholders
LIMPIA = re.compile(r"\[[^\]]*\]|<[^>]*>|%\w+%|\\x[0-9a-f]{2}|\\n|&\w+;")
PALABRA = re.compile(r"[A-Za-zÁÉÍÓÚÜÑáéíóúüñ]{4,}")


def deleciones(p):
    return {p[:i] + p[i + 1:] for i in range(len(p))}


def main():
    verbose = "-v" in sys.argv
    minimo = next((int(a) for a in sys.argv[1:] if a.isdigit()), 8)
    cuenta = Counter()
    donde = {}
    for i, linea in enumerate(CORPUS.read_text(encoding="utf-8").split("\n")):
        m = CAMPO.match(linea)
        if not m:
            continue
        for p in PALABRA.findall(LIMPIA.sub(" ", m.group(2))):
            cuenta[p] += 1
            donde.setdefault(p, i + 1)

    print(f"palabras distintas en el lado castellano: {len(cuenta)}")
    frecuentes = {p for p, n in cuenta.items() if n >= minimo}
    raras = [p for p, n in cuenta.items() if n <= 2 and len(p) >= 5]
    print(f"   frecuentes (>= {minimo}): {len(frecuentes)}   raras (<= 2): {len(raras)}")

    # Only two operations, which are the ones a finger makes and morphology
    # does not: swapping two adjacent letters, and doubling a letter or
    # slipping one in. With plain edit distance this gave 4425 candidates,
    # almost all of them legitimate inflections ("preparando" against
    # "preparado").
    porbajo = {p.lower(): p for p in frecuentes}

    def transpuestas(b):
        return {b[:i] + b[i + 1] + b[i] + b[i + 2:] for i in range(len(b) - 1)}

    # A Spanish dictionary, if available, as the last filter: if the rare word
    # EXISTS, it is not a typo even if it resembles another one ("preparando"
    # versus "preparado"). The dictionary is only used to discard, never to
    # accuse, which is where it fails: its list is short and has no
    # inflections.
    conocidas = None
    try:
        from spellchecker import SpellChecker
        conocidas = SpellChecker(language="es").word_frequency.dictionary
        print(f"   filtro de diccionario activo ({len(conocidas)} palabras)")
    except ImportError:
        print("   sin diccionario (uv run --with pyspellchecker para afinar)")

    hallazgos = []
    for r in raras:
        b = r.lower()
        if conocidas is not None and b in conocidas:
            continue
        cands = {porbajo[t] for t in transpuestas(b) if t in porbajo}
        op = "cambiadas" if cands else ""
        for d in deleciones(b):          # one letter too many in the rare one
            if d not in porbajo:
                continue
            # if the extra letter is at the end it is inflection, not a typo
            i = next((k for k in range(min(len(b), len(d))) if b[k] != d[k]), len(d))
            if i >= len(b) - 1:
                continue
            cands.add(porbajo[d])
            op = op or "letra de mas"
        if cands:
            hallazgos.append((r, cuenta[r], sorted(cands, key=lambda c: -cuenta[c])[:3], donde[r], op))

    def pelada(s):
        return "".join(c for c in unicodedata.normalize("NFD", s.lower())
                       if unicodedata.category(c) != "Mn")

    # A separate class with its own search: the same word written with and
    # without the accent mark. The operations above do not find it, because
    # changing i to accented i is a substitution, not a transposition or an
    # extra letter. That is how "cosas como aqui" in the town tooltip turned
    # up.
    porforma = defaultdict(set)
    for p in cuenta:
        porforma[pelada(p)].add(p)
    acentos = []
    for forma, variantes in porforma.items():
        if len(variantes) < 2:
            continue
        conacento = {v for v in variantes if v.lower() != pelada(v)}
        sinacento = variantes - conacento
        if not conacento or not sinacento:
            continue
        mejor = max(conacento, key=lambda v: cuenta[v])
        for v in sinacento:
            # only if the accented form clearly dominates
            if cuenta[mejor] >= max(4, cuenta[v] * 3):
                acentos.append((v, cuenta[v], [mejor], donde[v], "tilde"))

    tildes = acentos
    resto = hallazgos
    # swapped letters are the clean class: Spanish morphology does not swap
    # adjacent letters, a finger does
    cambiadas = [h for h in resto if h[4] == "cambiadas"]
    demas = [h for h in resto if h[4] != "cambiadas"]

    def volcar(titulo, lista):
        print(f"\n=== {titulo} ({len(lista)}) ===")
        for r, n, cands, ln, _op in sorted(lista, key=lambda h: h[3]):
            print(f"  l{ln:<6} {r!r} x{n}   ->  " + ", ".join(f"{c} x{cuenta[c]}" for c in cands))

    volcar("LETRAS INTERCAMBIADAS (la clase limpia)", cambiadas)
    volcar("SOLO LA TILDE", tildes)
    if verbose:
        volcar("UNA LETRA DE MAS (ruidosa: mira antes de tocar)", demas)
    else:
        print(f"\n=== UNA LETRA DE MAS: {len(demas)} (con -v se listan; son ruidosas) ===")
    return 0


if __name__ == "__main__":
    sys.exit(main())
