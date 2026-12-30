"""Locates shift windows: stretches where the Spanish is displaced.

The problem it solves: the game's texts live in tables, and the corpus was put
together by aligning two file trees. When the game added or removed an entry,
everything after it moved one position, and each text ended up showing its
neighbor's. You do not see it by reading the corpus, because each line on its own
looks fine. `CONTRIBUTING.md` calls it the most frequent defect of the project.

`align_score.py` scores each pair separately and brings out the unlikely ones, which
is another question: it says "this pair is odd", not "this stretch is displaced".
This tests the shift hypothesis directly.

Usage:
    PYTHONUTF8=1 uv run python es_pack/tools/shift_detect.py [margen]
    PYTHONUTF8=1 uv run python es_pack/tools/shift_detect.py 1.5 --fichero item_names

## Method

A lexical translation model (IBM Model 1) is trained with all the pairs of the
corpus, the same as `align_score.py`. Then, for each file and each offset k, the
score of the current alignment is compared pair by pair with that of the displaced
one:

    d[i] = puntuacion(en[i], es[i+k]) - puntuacion(en[i], es[i])

A continuous stretch with a clearly positive `d` is a shift: the Spanish of those
entries fits the English of another one better. Stretches of a single entry are
discarded, because one isolated entry that scores better when displaced is normal
noise in tables of synonyms.

## Why the support filter is needed

The model is trained on the corpus itself, shifts included. If an English word
appears in only one pair, the model memorizes that match and the current alignment
vouches for itself, whether it is right or wrong. That is why only the links with
**support in two or more different pairs** count: that way the testimony always comes
from outside the pair being judged.

That is also the limit of the method: a word that appears only once in the whole
corpus, like invented compounds of the `Skullsplitter` kind, leaves no signal and its
stretch cannot be judged this way. For those cases the instrument is `gt_align.py`,
which compares against the reference tree.

## Two known classes of false positive

**Compound numerals.** `Twenty-two` comes out marked as if "Veinte" suited it
better, because the tokenizer splits it into "twenty" and "two", and "twenty" appears
translated as "veinte" in dozens of texts. The entry is fine; what fails is that the
detector does not see that "Veintidós" already contains that "veinte". In
`strings.nut` there are about seven entries in a row and they are recognized at a
glance.

**New or unique values.** An entry whose translation resembles nothing in the
rest of the corpus has nothing to defend itself with, so any neighbor that is
attested wins. It happened with the famed item modifiers recently turned into
phrases: "de solera" ("vintage") or "de recio porte" ("of sturdy bearing") did not
appear in any other pair, and the detector marked them. `ABS_MIN` takes care of most
of them, because it requires the displaced candidate to be well attested by itself,
but keep it in mind when reading the output after a round of edits.

Neither of the two is filtered out silently: better to see them and discard them by
hand than to lose a real finding to a filter that is too clever.

## Cost

Training the model on the whole corpus takes about three minutes. There is no cache,
on purpose: it is an audit tool that is run from time to time, and a cache that goes
stale would give false results.
"""
import re
import sys
from collections import defaultdict
from math import log
from pathlib import Path

REPO = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(REPO / "es_pack" / "tools"))
from align_score import (VACIAS_EN, VACIAS_ES, entrena,  # noqa: E402
                         palabras)
from build_dist import CORPUS, get_field  # noqa: E402

DESPLAZAMIENTOS = (-2, -1, 1, 2)

MARGEN = 15.0
"""How much the displaced one has to win by, in average log-probability per word.

15 is not arbitrary. The floor of a word pair with no support is log(1e-9), about
-20.7, so a difference close to 20 means that the current alignment **does not have a
single support** and the displaced one has strong support. That is where the real
shifts are. Below 15 come the cases where neither of the two is well attested, which
are noise."""

ABS_MIN = -5.0
"""Besides the margin, the displaced one has to be well attested by itself. Without
this, any entry whose value is new or unique in the corpus comes out marked: its
current alignment cannot be defended, and then any neighbor wins even if it has no
support either."""

APOYO_MIN = 2
MINIMO_TRAMO = 1
"""One, not two. A shift only leaves a trace in the entries whose words have support,
so it appears in jumps: in the 56-59 window of `item_names` it gives away `Madness`
and `War Cleaver` and stays silent on the two in between, because "Escultor" and
"Carver" appear in no other pair. Requiring two in a row made the detector find
nothing."""

PISO = log(1e-9)

FICHERO_RE = re.compile(r"^    // FILE: (.*)$", re.M)


def pares_por_fichero(ruta=None):
    """The pairs of the corpus grouped by game file, in order."""
    texto = Path(ruta or CORPUS).read_text(encoding="utf-8")
    trozos = FICHERO_RE.split(texto)
    grupos = []
    for i in range(1, len(trozos), 2):
        nombre = Path(trozos[i].strip().replace("\\", "/")).name
        bloques = re.findall(r"\n    \{.*?\n    \}", trozos[i + 1], re.S)
        pares = []
        for b in bloques:
            en, es = get_field(b, "en"), get_field(b, "es")
            if en and es:
                pares.append((en, es))
        if len(pares) >= 4:
            grupos.append((nombre, pares))
    return grupos


def modelo(grupos):
    """Trains the model and counts how many different pairs support each link."""
    datos = []
    for _, pares in grupos:
        for en, es in pares:
            datos.append((palabras(en, VACIAS_EN), palabras(es, VACIAS_ES)))
    entrenables = [(pe, ps) for pe, ps in datos if pe and ps]
    t = entrena(entrenables)

    apoyo = defaultdict(int)
    for pe, ps in entrenables:
        for e in set(pe):
            for s in set(ps):
                apoyo[(e, s)] += 1
    return t, apoyo


def puntua(t, apoyo, en_pal, es_pal):
    """Average log-probability per Spanish word, counting only the links with support
    in two or more pairs. Returns None if there is nothing to judge."""
    if not en_pal or not es_pal:
        return None
    total, contadas = 0.0, 0
    for s in es_pal:
        mejor = 0.0
        for e in en_pal:
            if apoyo.get((e, s), 0) >= APOYO_MIN:
                mejor = max(mejor, t[e][s])
        if mejor > 0.0:
            total += log(mejor)
            contadas += 1
        else:
            total += PISO
            contadas += 1
    return total / contadas if contadas else None


def tramos_positivos(deltas, margen):
    """Continuous stretches of indexes with a delta above the margin."""
    salida, actual = [], []
    for i, d in sorted(deltas.items()):
        if d is not None and d >= margen and (not actual or i == actual[-1] + 1):
            actual.append(i)
        else:
            if len(actual) >= MINIMO_TRAMO:
                salida.append(actual)
            actual = [i] if (d is not None and d >= margen) else []
    if len(actual) >= MINIMO_TRAMO:
        salida.append(actual)
    return salida


def revisa(grupos, t, apoyo, margen=MARGEN):
    """The suspicious stretches, from most to least evidence."""
    hallazgos = []
    for nombre, pares in grupos:
        pal = [(palabras(en, VACIAS_EN), palabras(es, VACIAS_ES))
               for en, es in pares]
        base = [puntua(t, apoyo, pe, ps) for pe, ps in pal]
        for k in DESPLAZAMIENTOS:
            deltas = {}
            for i in range(len(pares)):
                j = i + k
                if not (0 <= j < len(pares)) or base[i] is None:
                    continue
                otro = puntua(t, apoyo, pal[i][0], pal[j][1])
                if otro is None or otro < ABS_MIN:
                    continue  # the displaced one is not attested either: it says nothing
                deltas[i] = otro - base[i]
            for tramo in tramos_positivos(deltas, margen):
                fuerza = sum(deltas[i] for i in tramo) / len(tramo)
                hallazgos.append({
                    "fichero": nombre, "k": k, "indices": tramo,
                    "fuerza": fuerza,
                    "pares": [(i, pares[i][0], pares[i][1], pares[i + k][1])
                              for i in tramo],
                })
    hallazgos.sort(key=lambda h: -h["fuerza"] * len(h["indices"]))
    return hallazgos


def main(argv):
    filtro = None
    if "--fichero" in argv:
        i = argv.index("--fichero")
        filtro = argv[i + 1]
        argv = argv[:i] + argv[i + 2:]
    margen = float(argv[0]) if argv else MARGEN

    grupos = pares_por_fichero()
    print("ficheros con 4 pares o mas: %d" % len(grupos))
    t, apoyo = modelo(grupos)
    print("enlaces con apoyo suficiente: %d de %d"
          % (sum(1 for v in apoyo.values() if v >= APOYO_MIN), len(apoyo)))

    if filtro:
        grupos = [(n, p) for n, p in grupos if filtro in n]
        print("filtrado a: %s" % ", ".join(n for n, _ in grupos))

    hallazgos = revisa(grupos, t, apoyo, margen)
    print("margen: %.1f | tramos sospechosos: %d" % (margen, len(hallazgos)))
    print()
    for h in hallazgos:
        print("%s  desplazamiento %+d  indices %d-%d  fuerza %.2f"
              % (h["fichero"], h["k"], h["indices"][0], h["indices"][-1],
                 h["fuerza"]))
        for i, en, ahora, propuesto in h["pares"]:
            print("   %4d  %-26s ahora %-26s encaja mejor con %s"
                  % (i, en[:26], ahora[:26], propuesto[:30]))
        print()
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
