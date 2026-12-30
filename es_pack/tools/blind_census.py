"""Produces the work queue of the blind stratum: what `shift_detect.py` cannot judge.

The problem it solves: `shift_detect.py` is exhaustive, but its judge is statistical,
and it needs a word to appear in another pair to have something to compare with.
Measured over the corpus, **13.8% of the pairs have no lexical support either for or
against**, and the blindness is concentrated right where shifts live: 59.5% of
`item_names.nut` and 50.6% of `character_names.nut`. A shift that falls entirely in the
blind area is seen by nobody.

That stratum needs a semantic judge, that is, a person or a model reading. This
prepares the work: it groups it into windows with context, discards what does not have
to be judged and keeps count of what is done, so that it can be done in batches.

Usage:
    PYTHONUTF8=1 uv run python es_pack/tools/blind_census.py
        recomputes the queue (takes about three minutes: it trains the model)

    PYTHONUTF8=1 uv run python es_pack/tools/blind_census.py --lote item_names
        prints the windows of one file, ready to read

    PYTHONUTF8=1 uv run python es_pack/tools/blind_census.py --pendiente
        what is left to judge, according to the record

The queue lives in `es_pack/build/censo_ciego.tsv`, which is regenerated. The verdicts
go in `es_pack/corpus/CENSO_CIEGO.tsv`, which is versioned: it is the record of what
has been judged and what makes it possible to do the census in rounds.

## What does NOT have to be judged

Of the 1,586 blind pairs, only the **470 identical to the English** are set aside:
proper names left as they are, "Skoll" to "Skoll", where there is nothing to decide.

The 23 that look alike without being equal are marked `translit` as a hint, but they go
into the census. They used to be set aside, and that decision hid three real defects,
one of them a shift: see the comment in `clase_trivial`.

## Warning for whoever judges

`character_names.nut` has deliberate nods by the original translator. Sorrel is
"Jaskier", the Dandelion of The Witcher. They are not defects and they do not get
fixed. Faced with a name that seems changed for no reason, the right question is
whether it is a nod before whether it is an error.

And the rule that is never broken: **the `en` side is never touched**. It is the key
Rosetta uses to find the text in the game.
"""
import sys
import unicodedata
from pathlib import Path

REPO = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(REPO / "es_pack" / "tools"))
import shift_detect as sd  # noqa: E402
from align_score import VACIAS_EN, VACIAS_ES, palabras  # noqa: E402

COLA = REPO / "es_pack" / "build" / "censo_ciego.tsv"
REGISTRO = REPO / "es_pack" / "corpus" / "CENSO_CIEGO.tsv"

CONTEXTO = 2
"""Neighbors on each side shown with the window. Without context you cannot tell
whether a value belongs to the entry next to it, which is the question."""

TAM_VENTANA = 5


def pliega(s):
    sin = unicodedata.normalize("NFD", s)
    return "".join(c for c in sin if not unicodedata.combining(c)).lower()


def clase_trivial(en, es):
    """The blind ones that do not have to be judged, and why.

    Only what is IDENTICAL to the English is set aside from the census: a proper name
    that is left as it is leaves nothing to discuss.

    The ones that look alike without being equal are marked `translit` as a hint, but
    they STILL go into the census. The first version set them aside with the rule "one
    contains the other", and it went wrong. Among the 23 set aside were `Barb` to
    "Barba", a false friend that was a real shift; `Parry!` to "¡Parry!", an
    untranslated English literal; and `Tormentor` to "Tormento", which swallows the
    suffix (it is "Atormentador"). The rule holds for `Optimist` to "Optimista", and it
    cannot tell that from a calque.

    Setting 23 entries aside saved minutes and hid defects. It does not pay.
    """
    if pliega(en) == pliega(es):
        return "identico"
    a, b = pliega(en), pliega(es)
    if len(a) > 3 and (a in b or b in a):
        return "translit"
    return "juzgar"


def hay_que_juzgar(clase):
    """Everything except what is identical to the English."""
    return clase != "identico"


def calcula_cola():
    """Goes through the corpus and returns the blind pairs with their class."""
    grupos = sd.pares_por_fichero()
    t, apoyo = sd.modelo(grupos)
    filas = []
    for nombre, pares in grupos:
        pal = [(palabras(en, VACIAS_EN), palabras(es, VACIAS_ES))
               for en, es in pares]
        base = [sd.puntua(t, apoyo, pe, ps) for pe, ps in pal]
        for i in range(len(pares)):
            if base[i] is None or base[i] > sd.PISO:
                continue
            hay_rival = False
            for k in sd.DESPLAZAMIENTOS:
                j = i + k
                if 0 <= j < len(pares):
                    s = sd.puntua(t, apoyo, pal[i][0], pal[j][1])
                    if s is not None and s >= sd.ABS_MIN:
                        hay_rival = True
            if hay_rival:
                continue  # shift_detect covers that, it is not blind
            en, es = pares[i]
            filas.append((nombre, i, en, es, clase_trivial(en, es)))
    return grupos, filas


def escapa(s):
    """The corpus values have real line breaks, not the \\n sequence: get_field
    interprets them when reading. Without escaping them, a single pair with a break
    splits the TSV row and the queue becomes unreadable."""
    return s.replace("\\", "\\\\").replace("\t", "\\t").replace("\n", "\\n")


def desescapa(s):
    salida, i = [], 0
    while i < len(s):
        if s[i] == "\\" and i + 1 < len(s):
            siguiente = s[i + 1]
            salida.append({"n": "\n", "t": "\t", "\\": "\\"}.get(siguiente,
                                                                 "\\" + siguiente))
            i += 2
        else:
            salida.append(s[i])
            i += 1
    return "".join(salida)


def escribe_cola(filas):
    COLA.parent.mkdir(parents=True, exist_ok=True)
    with COLA.open("w", encoding="utf-8", newline="") as f:
        f.write("fichero\tindice\tclase\ten\tes\n")
        for nombre, i, en, es, clase in filas:
            f.write("%s\t%d\t%s\t%s\t%s\n"
                    % (nombre, i, clase, escapa(en), escapa(es)))


def lee_cola():
    if not COLA.is_file():
        raise SystemExit(
            "no hay cola en %s. Genérala primero, sin argumentos." % COLA)
    filas = []
    for linea in COLA.read_text(encoding="utf-8").splitlines()[1:]:
        nombre, i, clase, en, es = linea.split("\t")
        filas.append((nombre, int(i), desescapa(en), desescapa(es), clase))
    return filas


def lee_registro():
    """Verdicts already given, as {(file, en): verdict}.

    They are reconciled by the `en` side, **not by the index**. The index is the
    position of the pair within the block, so as soon as someone adds a pair to a file,
    everything after it moves and the verdicts point to the wrong entries. And it would
    not fail loudly: it would take as judged what is not, and would bring up again what
    has already been seen.

    It is not hypothetical: `measure_coverage.py` finds the literals of the game that
    the corpus does not cover, and the first round of that kind added 23 pairs. The
    index is kept in the file because it helps to read it and to talk about an entry,
    but it does not decide.
    """
    if not REGISTRO.is_file():
        return {}
    hecho = {}
    for linea in REGISTRO.read_text(encoding="utf-8").splitlines()[1:]:
        if not linea.strip():
            continue
        campos = linea.split("\t")
        hecho[(campos[0], desescapa(campos[3]))] = campos[2]
    return hecho


def ventanas(filas, nombre_fichero, hecho):
    """Groups the pending ones of a file into windows with their neighbors."""
    objetivos = sorted(i for f, i, en, _, c in filas
                       if f == nombre_fichero and hay_que_juzgar(c)
                       and (f, en) not in hecho)
    grupos = []
    for i in objetivos:
        if grupos and i - grupos[-1][-1] <= CONTEXTO and len(grupos[-1]) < TAM_VENTANA:
            grupos[-1].append(i)
        else:
            grupos.append([i])
    return grupos


def main(argv):
    if "--pendiente" in argv:
        filas = lee_cola()
        hecho = lee_registro()
        por_fich = {}
        for f, i, en, _, c in filas:
            if not hay_que_juzgar(c):
                continue
            por_fich.setdefault(f, [0, 0])
            por_fich[f][0] += 1
            if (f, en) in hecho:
                por_fich[f][1] += 1
        total = sum(v[0] for v in por_fich.values())
        listo = sum(v[1] for v in por_fich.values())
        print("trabajo real: %d pares | juzgados: %d | quedan: %d"
              % (total, listo, total - listo))
        print()
        for f, (n, ok) in sorted(por_fich.items(), key=lambda x: -(x[1][0] - x[1][1])):
            if n - ok:
                print("   %-34s %4d de %4d pendientes" % (f[:34], n - ok, n))
        return 0

    if "--lote" in argv:
        i = argv.index("--lote")
        patron = argv[i + 1]
        filas = lee_cola()
        hecho = lee_registro()
        grupos_pares = {n: p for n, p in sd.pares_por_fichero()}
        ficheros = sorted({f for f, *_ in filas if patron in f})
        if not ficheros:
            raise SystemExit("ningún fichero coincide con %r" % patron)
        for nombre in ficheros:
            pares = grupos_pares.get(nombre)
            if not pares:
                continue
            vs = ventanas(filas, nombre, hecho)
            if not vs:
                continue
            print("=" * 72)
            print("%s   %d ventanas pendientes" % (nombre, len(vs)))
            print("=" * 72)
            for v in vs:
                lo = max(0, v[0] - CONTEXTO)
                hi = min(len(pares) - 1, v[-1] + CONTEXTO)
                print()
                for j in range(lo, hi + 1):
                    marca = ">>" if j in v else "  "
                    print("%s %4d  %-30s %s"
                          % (marca, j, escapa(pares[j][0])[:30],
                             escapa(pares[j][1])[:44]))
        return 0

    grupos, filas = calcula_cola()
    escribe_cola(filas)
    from collections import Counter
    clases = Counter(c for *_, c in filas)
    print("pares ciegos: %d" % len(filas))
    for c, n in clases.most_common():
        print("   %-12s %5d" % (c, n))
    juzgar = [f for f in filas if f[-1] == "juzgar"]
    por_fich = Counter(f[0] for f in juzgar)
    print()
    print("trabajo real por fichero:")
    for nombre, n in por_fich.most_common(12):
        print("   %-34s %4d" % (nombre[:34], n))
    print()
    print("cola escrita en", COLA)
    print("veredictos en", REGISTRO)
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
