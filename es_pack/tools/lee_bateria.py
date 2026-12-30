"""Reads in the game log what the "Batería de textos" (battery of texts) button
left.

    uv run python es_pack/tools/lee_bateria.py <log.html>

The button is in the debug zip (es_pack/depuracion). It prints four things:

- the groups that looked at nothing or have failures. On 28 Dec the skills came out
  empty and nobody saw it, because the count said "1547 bien" ("1547 fine");
- the texts with English in them. The English does not come from a handmade list, which
  only saw "the", "of" and little else, but from the corpus: it is every word that is in
  some `en` and in no `es`. Proper names are in both and do not count;
- the texts that look odd even in Spanish: unfilled variables, "de el" (it has to be
  "del"), repeated words, unbalanced color tags;
- what the debug mode saw in English on screen (es-depuracion).

It decides nothing: there is noise, and each line is looked at by hand.
"""
import html
import re
import sys
from collections import defaultdict
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))

import build_dist  # noqa: E402

PAR = re.compile(r'(?<![\w.])(en|es)\s*=\s*@?"((?:[^"\\]|\\.)*)"', re.S)
PALABRA = re.compile(r"[^\W\d_]{3,}")
MARCAS = re.compile(r"<[^>]*>|\[/?[^\]]*\]|%\w+%|\\[nrt]")
RAROS = {
    "variable sin rellenar": r"%[A-Za-z_]\w*%",
    "valor nulo": r"\(null|\bnan\b|\((?:function|table|instance|array) ?:",
    "contracción": r"(?<!\w)(?:[Dd]e|[Aa]) el (?=[a-záéíóúñ\[])",
    "palabra repetida": r"(?<!\w)([a-záéíóúñ]{2,}) \1(?!\w)",
    "puntuación": r"\w [,.;:](?=\s|$)|,,|(?<!\.)\.\.(?!\.)",
}


def vocabulario(corpus=None):
    """The words that only exist in the `en` strings."""
    en, es = set(), set()
    for f in corpus or sorted(build_dist.CORPUS.parent.glob("*_es.nut")):
        for lado, t in PAR.findall(Path(f).read_text(encoding="utf-8")):
            (en if lado == "en" else es).update(w.lower() for w in PALABRA.findall(MARCAS.sub(" ", t)))
    return en - es


def lineas(texto):
    """The lines of the log. The game writes it in HTML, almost all of it on one
    line."""
    for trozo in re.split(r"</?div[^>]*>", texto):
        t = html.unescape(trozo).strip()
        if t:
            yield t


def lee(texto):
    """(texts, summaries, failures, seen): the texts are {text: (group, id)}."""
    textos, resumenes, fallos, vistos = {}, {}, [], []
    for l in lineas(texto):
        if l.startswith("[es-bateria-fallo] "):
            fallos.append(l[19:])
        elif l.startswith("[es-depuracion] "):
            vistos.append(l[16:])
        elif l.startswith("[es-bateria] "):
            grupo, *resto = l[13:].split(" | ")
            if resto:
                for t in resto[1:]:
                    textos.setdefault(t.strip(), (grupo, resto[0]))
            elif not grupo.endswith(": empieza"):
                nombre, _, cuenta = grupo.partition(": ")
                resumenes[nombre] = cuenta
    return textos, resumenes, fallos, vistos


def ciegos(textos, resumenes):
    """The groups that have not a single text, except those that only write what
    fails."""
    con = {g for g, _ in textos.values()}
    return [g for g, cuenta in resumenes.items() if g not in con and "pendiente" not in cuenta]


def ingles(textos, solo_en):
    for t, de in textos.items():
        # The internal description of a profession, with its mark unresolved: the
        # game shows the tooltip, which the battery collects separately.
        if "[color=%passive%]" in t and de[1].startswith("scripts/skills/professions/"):
            continue
        suyas = sorted({w.lower() for w in PALABRA.findall(MARCAS.sub(" ", t))} & solo_en)
        if suyas:
            yield de, t, suyas


def raros(textos):
    for t, de in textos.items():
        limpio = re.sub(r"\[/?(?:color|b|u|i|img)\b[^\]]*\]", "", t)
        for que, patron in RAROS.items():
            m = re.search(patron, limpio)
            if m:
                yield que, de, limpio[max(0, m.start() - 50):m.end() + 50]
        for e in ("color", "b", "u", "i"):
            if len(re.findall(r"\[%s[=\]]" % e, t)) != t.count("[/%s]" % e):
                yield "etiqueta [%s] descuadrada" % e, de, t[:150]


def main(args):
    if len(args) != 1:
        print(__doc__)
        return 2
    textos, resumenes, fallos, vistos = lee(Path(args[0]).read_text(encoding="utf-8", errors="replace"))
    if not resumenes:
        print("no hay batería en este log")
        return 1
    print("== grupos (%d textos distintos)" % len(textos))
    sin_nada = ciegos(textos, resumenes)
    for g, cuenta in resumenes.items():
        print("  %s: %s%s" % (g, cuenta, "   <-- NO HA MIRADO NADA" if g in sin_nada else ""))
    print("== fallos (%d)" % len(fallos))
    for f in fallos:
        print("  " + f)
    con = list(ingles(textos, vocabulario()))
    print("== con inglés (%d)" % len(con))
    for (g, i), t, suyas in con:
        print("  %s | %s | %s   {%s}" % (g, i, t[:220], ", ".join(suyas[:6])))
    por = defaultdict(list)
    for que, de, t in raros(textos):
        por[que].append((*de, t))
    for que, filas in por.items():
        print("== %s (%d)" % (que, len(filas)))
        for f in filas:
            print("  " + " | ".join(f))
    print("== vistos en pantalla (%d)" % len(vistos))
    for v in vistos:
        print("  " + v)
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
