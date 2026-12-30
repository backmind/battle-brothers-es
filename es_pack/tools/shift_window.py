"""Extends each shift hit until it finds its real boundaries.

Validated on 23 Aug 2026 against the acceptance plan at the end of the docstring:
all six cases pass. Two defects that the first pass exposed are fixed: the repair
declared an entry orphan when its source was in the uncertain extension (it
denied Madness its "Locura" when it was right next to it), and two overlapping
windows with a different k were reported as independent when one of them is
necessarily false.

The problem it solves: a `shift_detect.py` hit gives away ONE point of the shift,
not its extent. The 56-59 window of `item_names` was detected through indexes 57
and 59; the real ends were invisible because their words have no lexical support.
And the other way round, the blind census sees one concrete crossing (the armor
at 25-26 of `character.nut`) but nothing tells it whether the run goes on. No
other tool answers today "where does it start and where does it end?". This takes
each seed and grows upwards and downwards until it hits evidence of recovery.

Usage:
    PYTHONUTF8=1 uv run python es_pack/tools/shift_window.py
    PYTHONUTF8=1 uv run python es_pack/tools/shift_window.py --fichero item_names
    PYTHONUTF8=1 uv run python es_pack/tools/shift_window.py \
        --semilla character.nut:25:1
The --semilla option allows seeding from a human verdict of the blind census, not
only from the statistical hits: the two sources converge here.

It does not write to the corpus: it only reports. A person decides the repair.

## The four design decisions, and why

1. HYSTERESIS. Seeding requires the high margin of shift_detect (15.0): there is no
   context there and a false start contaminates everything that grows from it. But inside
   an already seeded window the prior probability of the neighbor is not that of just any
   pair, so extending asks for less (3.0). With a single threshold the extension dies at
   the first neighbor with a weak signal and we are back to the truncated windows that
   motivated this.

2. BLIND ENTRIES DO NOT STOP IT, BUT THEY ARE BOUNDED. The shift goes through entries with
   no signal: that is what needs fixing. Without a cap, in a file that is 59% blind like
   item_names a window would grow to the whole table. After MAX_CIEGOS_SEGUIDOS without a
   single support it is cut, and that boundary is declared INCIERTA (uncertain): there the
   judge is the human census, not this tool.

3. STOPPING REQUIRES POSITIVE EVIDENCE OF RECOVERY. A firm boundary is "the current
   alignment of the neighbor is attested and the displaced one does not improve it". No
   signal is NOT a boundary: confusing "I see no shift" with "there is none" is the mistake
   that already gave us a detector that stayed silent (MINIMO_TRAMO=2).

4. CONSTANT k PER WINDOW. A shift comes from an insertion or a deletion, so the offset
   does not change inside it. Two neighboring runs with a different k are two windows (an
   insertion plus a deletion close to each other) and are reported separately; merging them
   would hide the real structure.

## What it reports about each window

- The core: indexes with support, or blind ones BETWEEN supports. The mechanical repair
  (es[i] <- es[i+k]) is only proposed here.
- The uncertain extensions: tails of blind entries between the last support and the
  boundary. They may belong to the window (56 did) but the machine cannot assert it: they
  are marked for the census.
- The orphans: with k<0 the first |k| entries of the core have no source value (their
  correct text does not exist in the file); with k>0, the last ones. Filling them in is
  translating, not repairing.
- The leftovers: the current values that no entry claims after the repair (the
  "Buscatripas" at the end of 56-59).

## Acceptance plan, with its result (23 Aug 2026)

1. 56-59 of item_names: core 57-59, 56 in the uncertain extension, leftover "Buscatripas",
   and the complete repair (57 Locura, 58 Escultor, 59 Cuchillo de guerra). PASSES.
2. 86-88: the machine cannot seed there (an entirely blind zone, the values are unique
   compounds), so the original plan was badly written: the legitimate seed is the verdict
   of the census. Seeding item_names.nut:87:+1 produces core 87 with 86 and 88 in
   extensions and the proposal 87 Llevamuerte, compatible with the census and without
   swallowing 89. PASSES with that honest limit.
3. 130-131 (Pole/Staff): it proposes 131 Bastón with its source in the uncertain zone and
   recovers on both sides. PASSES.
4. 462/464: two windows with a different k come out AND BOTH MARKED IN CONFLICT, which is
   correct: the k=-2 one comes from a semantic coincidence (Sellsword's resembles
   Mercenary's) and they cannot both be true. The original plan asked for "one window", and
   that was asking the tool to decide what is up to the census. PASSES as reformulated.
5. character.nut:25:+1 (the armor): it proposes 25 Abollada and does not swallow the scale;
   firm boundaries on both sides. PASSES.
6. No window in the healthy stretches (the possessives, "of the South".."of the Moon").
   PASSES.

The numerals of strings.nut (51-57) come out as windows and are the known false
positive class of shift_detect: Twenty-two shares "twenty" with the whole
stretch. They are discarded by hand in seconds; they are not filtered out
silently.
"""
import sys
from pathlib import Path

REPO = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(REPO / "es_pack" / "tools"))
import shift_detect as sd  # noqa: E402
from align_score import VACIAS_EN, VACIAS_ES, palabras  # noqa: E402

UMBRAL_SEMILLA = sd.MARGEN
UMBRAL_EXTENSION = 3.0
"""Hysteresis: inside a seeded window, extending asks for less than seeding."""

MAX_CIEGOS_SEGUIDOS = 4
"""How many entries with no signal are crossed before the boundary is declared
uncertain. It bounds the growth in mostly blind files."""

APOYA = "apoya"
CIEGO = "ciego"
RECUPERA = "recupera"
BORDE = "borde"


def evidencia(t, apoyo, pal, base, i, k, n):
    """What entry i says about offset k.

        APOYA     (supports) the displaced one is attested and clearly wins
        RECUPERA  (recovers) the current alignment is attested and the displaced one
                  does not improve it: positive evidence that the shift does not
                  reach here
        CIEGO     (blind) neither one nor the other: it does not stop the growth, but
                  it counts
        BORDE     (edge) the displaced one would fall outside the table
    """
    j = i + k
    if not (0 <= j < n):
        return BORDE
    if base[i] is None:
        return CIEGO
    des = sd.puntua(t, apoyo, pal[i][0], pal[j][1])
    des_atestiguado = des is not None and des >= sd.ABS_MIN
    if des_atestiguado and des - base[i] >= UMBRAL_EXTENSION:
        return APOYA
    defendible = base[i] > sd.PISO
    if defendible and (des is None or des <= base[i]):
        return RECUPERA
    return CIEGO


def crece(t, apoyo, pal, base, semilla, k):
    """Extends from the seed in both directions up to a boundary or the cap.

    Returns a dict with states by index, core, uncertain extensions and the
    reason for each boundary.
    """
    n = len(pal)
    estados = {semilla: APOYA}
    fronteras = {}
    for paso in (-1, +1):
        i = semilla + paso
        ciegos_seguidos = 0
        while True:
            if not (0 <= i < n):
                fronteras[paso] = BORDE
                break
            e = evidencia(t, apoyo, pal, base, i, k, n)
            if e == APOYA:
                estados[i] = APOYA
                ciegos_seguidos = 0
            elif e == CIEGO:
                estados[i] = CIEGO
                ciegos_seguidos += 1
                if ciegos_seguidos > MAX_CIEGOS_SEGUIDOS:
                    fronteras[paso] = "incierta"
                    break
            else:
                fronteras[paso] = e  # RECUPERA or BORDE: firm boundary
                break
            i += paso

    indices = sorted(estados)
    apoyos = [i for i in indices if estados[i] == APOYA]
    lo, hi = apoyos[0], apoyos[-1]
    nucleo = [i for i in indices if lo <= i <= hi]
    return {
        "k": k,
        "semilla": semilla,
        "estados": estados,
        "nucleo": nucleo,
        "ext_arriba": [i for i in indices if i < lo],
        "ext_abajo": [i for i in indices if i > hi],
        "fronteras": fronteras,
    }


def reparacion(ventana, pares):
    """The mechanical proposal over the core: es[i] <- es[i+k].

    Each entry of the core is classified by where its source is:
      firme      (firm) the source is in the core itself
      incierto   (uncertain) the source is in the uncertain extension: the value
                 exists and the move is coherent, but it confirms that this zone
                 belongs to the window, so the census ratifies it
      huerfana   (orphan) the source falls beyond the boundary, in well aligned
                 territory: its value belongs to another entry and cannot be
                 taken. The correct text does not exist in the file.

    The leftovers are the values of the core that nobody claims after the move
    (the "Buscatripas" at the end of 56-59).

    The first version marked as orphan every entry whose source was outside the
    core, and the acceptance proved it wrong: it declared Madness (57) an orphan
    with "Locura" right there, at 56 of the extension.
    """
    k = ventana["k"]
    nucleo = set(ventana["nucleo"])
    conocidos = set(ventana["estados"])  # core + uncertain extensions
    firmes, inciertos, huerfanas = [], [], []
    for i in sorted(nucleo):
        j = i + k
        if j in nucleo:
            firmes.append((i, pares[i][1], pares[j][1]))
        elif j in conocidos and 0 <= j < len(pares):
            inciertos.append((i, pares[i][1], pares[j][1]))
        else:
            huerfanas.append((i, pares[i][0]))
    reclamados = {i + k for i, _, _ in firmes + inciertos}
    sobrantes = [(i, pares[i][1]) for i in sorted(nucleo)
                 if i not in reclamados]
    return {
        "mueve": firmes,
        "mueve_incierto": inciertos,
        "huerfanas": huerfanas,
        "sobrantes": sobrantes,
    }


def marca_conflictos(ventanas):
    """Two windows of the same file that overlap with a different k cannot both
    be true: an insertion does not produce that. Both are marked and the census
    decides. The acceptance found it in 462 (k=-2, a semantic coincidence:
    Sellsword's resembles Mercenary's) against 464 (k=-1, the real shift)."""
    for a in ventanas:
        alcance_a = set(a["estados"])
        for b in ventanas:
            if b is a or b["fichero"] != a["fichero"] or b["k"] == a["k"]:
                continue
            if alcance_a & set(b["estados"]):
                a.setdefault("conflictos", []).append(b["k"])


def semillas_de_detector(grupos, t, apoyo):
    """Each shift_detect hit as a seed: (file, index, k)."""
    salida = []
    for h in sd.revisa(grupos, t, apoyo, UMBRAL_SEMILLA):
        for i in h["indices"]:
            salida.append((h["fichero"], i, h["k"]))
    return salida


def agrupa_ventanas(grupos, t, apoyo, semillas):
    """Grows each seed and merges those that fall in the same window with the
    same k."""
    por_fichero = {n: p for n, p in grupos}
    hechas = []
    cubiertos = set()  # (file, k, index) already inside a grown window
    for fichero, indice, k in sorted(semillas):
        if (fichero, k, indice) in cubiertos:
            continue
        pares = por_fichero.get(fichero)
        if not pares:
            continue
        pal = [(palabras(en, VACIAS_EN), palabras(es, VACIAS_ES))
               for en, es in pares]
        base = [sd.puntua(t, apoyo, pe, ps) for pe, ps in pal]
        v = crece(t, apoyo, pal, base, indice, k)
        v["fichero"] = fichero
        for i in v["estados"]:
            cubiertos.add((fichero, k, i))
        hechas.append(v)
    return hechas


def informa(ventana, pares):
    v = ventana
    print("%s  k=%+d  nucleo %d-%d" % (v["fichero"], v["k"],
                                       v["nucleo"][0], v["nucleo"][-1]))
    if v.get("conflictos"):
        print("   CONFLICTO: solapa con ventana(s) de k=%s en el mismo "
              "fichero; no pueden ser verdad las dos, decide el censo"
              % ", ".join("%+d" % k for k in v["conflictos"]))
    print("   fronteras: arriba %s, abajo %s"
          % (v["fronteras"].get(-1, "?"), v["fronteras"].get(+1, "?")))
    for etiqueta, ext in (("arriba", v["ext_arriba"]), ("abajo", v["ext_abajo"])):
        if ext:
            print("   extension incierta %s: %s (para el censo humano)"
                  % (etiqueta, ext))
    rep = reparacion(v, pares)
    for i, ahora, propuesto in rep["mueve"]:
        print("   %4d  %-26s ahora %-26s propuesta %s"
              % (i, pares[i][0][:26], ahora[:26], propuesto[:26]))
    for i, ahora, propuesto in rep["mueve_incierto"]:
        print("   %4d  %-26s ahora %-26s propuesta %s  [fuente en zona "
              "incierta: ratificar en censo]"
              % (i, pares[i][0][:26], ahora[:26], propuesto[:26]))
    for i, en in rep["huerfanas"]:
        print("   %4d  %-26s HUERFANA: pide traduccion nueva" % (i, en[:26]))
    for i, valor in rep["sobrantes"]:
        print("   sobrante: %r (estaba en %d)" % (valor[:30], i))
    if rep["mueve_incierto"]:
        print("   nota: si el censo confirma la extension, la huerfana real "
              "pasa al extremo de la extension confirmada")
    print()


def main(argv):
    filtro = None
    manuales = []
    if "--fichero" in argv:
        i = argv.index("--fichero")
        filtro = argv[i + 1]
        argv = argv[:i] + argv[i + 2:]
    while "--semilla" in argv:
        i = argv.index("--semilla")
        fichero, indice, k = argv[i + 1].rsplit(":", 2)
        manuales.append((fichero, int(indice), int(k)))
        argv = argv[:i] + argv[i + 2:]

    grupos = sd.pares_por_fichero()
    t, apoyo = sd.modelo(grupos)
    semillas = semillas_de_detector(grupos, t, apoyo) + manuales
    if filtro:
        semillas = [s for s in semillas if filtro in s[0]]
    print("semillas: %d" % len(semillas))
    print()

    por_fichero = {n: p for n, p in grupos}
    ventanas = agrupa_ventanas(grupos, t, apoyo, semillas)
    marca_conflictos(ventanas)
    for v in ventanas:
        informa(v, por_fichero[v["fichero"]])
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
