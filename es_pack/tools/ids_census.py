"""Census of m.Name homographs for the id pairs of Rosetta 0.5.0.

The problem it solves: until 0.5.0, getName of items, skills and entities did
not pass an id, so one English literal used by two different classes could only
have ONE translation (the literal pair), and each homograph was settled by
giving the value to the visible use and sacrificing the other. 0.5.0 passes
`<ruta del script>.Name` ("script path") as the id and `translate()` looks at
that map before the literal, so the sacrificed use can be recovered pair by
pair without touching the literal pair, which still serves the consumers
without an id (config tables, concatenations).

What it does: it goes through the comparison trees (the English one and that of
the reference translation, the same fixed paths as gt_align.py), takes the
`m.Name` values of each file in the trees with an id text path (items, skills,
entity), matches them BY POSITION with those of the twin file of the reference
(same path, same order; if the counts differ the file is AMBIGUOUS and nothing
is proposed), and compares the reference value with the one our literal pair in
the corpus gives today.

The classification, and the reason for it:

- `cubierto` ("covered"): the reference matches the corpus (folding accents: a
  difference only in accents is our own curation and not a discrepancy). The
  literal pair already serves that file and no id is needed.
- `candidato` ("candidate"): the literal appears in SEVERAL files of the scope and
  for this one the reference gives a different value from the corpus. It is the
  sacrificed use with a text path: a pair `{id = "<ruta>.Name", es = "<valor>"}`
  recovers it. The value comes from the reference, that is, NOT reviewed: it is
  applied with review, not in bulk.
- `discrepancia-solitaria` ("lone discrepancy"): the literal only appears in one
  file and even so the reference differs from the corpus. That is our own curation
  (the pair was aligned with that same file and improved later): it is NOT touched,
  it is listed so that we know. It is the lesson of git log -S: faced with a value
  that stands apart, history before correction.
- `sin-par` ("no pair"): the literal is not in the corpus. Informative.

What this census does NOT propose: flipping the literal pair to give its value
to the use without a text path (the Dagger/"Último Beso" case, where the other
side is a config list with no id). That flip would poison any consumer of the
same literal without an id (e.g. the Const tables that hooks.nut translates in
place), so those uses are still waiting for the composed names route (issue
#6).

Usage:
    PYTHONUTF8=1 uv run python es_pack/tools/ids_census.py
    PYTHONUTF8=1 uv run python es_pack/tools/ids_census.py --tsv

With --tsv it dumps the detail to es_pack/build/ids_census.tsv (build is not
versioned). Without it, it prints the summary and the candidates.
"""
import re
import sys
import unicodedata
from collections import defaultdict
from pathlib import Path

REPO = Path(__file__).resolve().parents[2]
from rutas import ARBOLES  # noqa: E402  see rutas.py
EN = ARBOLES / "original_current"
FAN = ARBOLES / "spanish_tr"
CORPUS = REPO / "es_pack" / "corpus" / "base_es.nut"

# The trees with an id text path in 0.5.0: getName uses makeGetter("Name") in
# items, skills, actors and world entities (rosetta/hooks.nut). The scenarios
# already went by id before that and their pairs are aligned; config has no
# text path.
AMBITO = ["scripts/items", "scripts/skills", "scripts/entity"]

NAME_RE = re.compile(r'\bm\.Name\s*=\s*"((?:[^"\\]|\\.)*)"')
PAR_RE = re.compile(r'\ben\s*=\s*"((?:[^"\\]|\\.)*)"\s*\n\s*es\s*=\s*"((?:[^"\\]|\\.)*)"')


def plegar(texto):
    """Without accent marks, keeping the case: a difference only in accents is
    our own curation, not a discrepancy with the reference."""
    return "".join(c for c in unicodedata.normalize("NFD", texto)
                   if unicodedata.category(c) != "Mn")


def desescapa(texto):
    """The decompiled tree escapes single quotes (\\') that the corpus stores
    unescaped; without normalizing, every name with a possessive comes out as
    sin-par."""
    return texto.replace("\\'", "'").replace('\\"', '"')


def carga_corpus():
    pares = {}
    for m in PAR_RE.finditer(CORPUS.read_text(encoding="utf-8")):
        pares.setdefault(desescapa(m.group(1)), desescapa(m.group(2)))
    return pares


def nombres_de(ruta):
    try:
        texto = ruta.read_text(encoding="utf-8", errors="replace")
    except OSError:
        return None
    return [desescapa(n) for n in NAME_RE.findall(texto)]


def censa():
    corpus = carga_corpus()
    usos = []          # (relpath without .nut, en, fan_es | None if ambiguous)
    ambiguos = []
    sin_gemelo = []
    for raiz in AMBITO:
        for f in sorted((EN / raiz).rglob("*.nut")):
            en_names = nombres_de(f)
            if not en_names:
                continue
            rel = f.relative_to(EN).as_posix()[:-len(".nut")]
            fan_names = nombres_de(FAN / f.relative_to(EN))
            if fan_names is None:
                sin_gemelo.append(rel)
                fan_names = []
            if len(fan_names) != len(en_names):
                ambiguos.append((rel, len(en_names), len(fan_names)))
                fan_names = [None] * len(en_names)
            for en_lit, fan_es in zip(en_names, fan_names):
                if en_lit:  # m.Name = "" is an internal name, not a text
                    usos.append((rel, en_lit, fan_es))

    por_literal = defaultdict(list)
    for rel, en_lit, fan_es in usos:
        por_literal[en_lit].append((rel, fan_es))

    filas = []  # (class, en, rel, fan_es, corpus_es)
    for en_lit, sitios in sorted(por_literal.items()):
        corpus_es = corpus.get(en_lit)
        homografo = len({rel for rel, _ in sitios}) > 1
        for rel, fan_es in sitios:
            if corpus_es is None:
                clase = "sin-par"
            elif fan_es is None:
                clase = "ambiguo"
            elif plegar(fan_es) == plegar(corpus_es):
                clase = "cubierto"
            elif fan_es == en_lit:
                # The reference left it in English: it adds no value for this
                # use, and the literal pair already gives it the Spanish we
                # have.
                clase = "ref-sin-traducir"
            elif plegar(fan_es).lower() == plegar(corpus_es).lower():
                # Only the case differs: our own curation, not a sacrificed
                # use.
                clase = "cubierto"
            elif homografo:
                clase = "candidato"
            else:
                clase = "discrepancia-solitaria"
            filas.append((clase, en_lit, rel, fan_es or "", corpus_es or ""))
    return filas, ambiguos, sin_gemelo


def main(argv):
    filas, ambiguos, sin_gemelo = censa()
    cuentas = defaultdict(int)
    for clase, *_ in filas:
        cuentas[clase] += 1
    print("usos de m.Name en el ámbito:", len(filas))
    for clase in ("cubierto", "candidato", "discrepancia-solitaria",
                  "ref-sin-traducir", "sin-par", "ambiguo"):
        print("  %-24s %d" % (clase, cuentas[clase]))
    if ambiguos:
        print("ficheros ambiguos (recuentos en/fan distintos):")
        for rel, ne, nf in ambiguos:
            print("  %s (%d vs %d)" % (rel, ne, nf))
    if sin_gemelo:
        print("sin gemelo en la referencia: %d" % len(sin_gemelo))

    if "--tsv" in argv:
        salida = REPO / "es_pack" / "build" / "ids_census.tsv"
        salida.parent.mkdir(parents=True, exist_ok=True)
        with open(salida, "w", encoding="utf-8", newline="") as fd:
            fd.write("clase\ten\tfichero\treferencia\tcorpus\n")
            for fila in filas:
                fd.write("\t".join(fila) + "\n")
        print("detalle:", salida)
    else:
        print()
        for clase, en_lit, rel, fan_es, corpus_es in filas:
            if clase == "candidato":
                print("CANDIDATO  %-28s %s\n           ref: %-30s corpus: %s"
                      % (en_lit, rel, fan_es, corpus_es))
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
