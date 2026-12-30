"""Fills the pairs with an empty es from elgranfoca's 3.0.5 source.

Decision of the maintainer, 25 Aug 2026: the empty ones are filled BEFORE v1 with the 3.0.5 translation (2 Aug
2026), ONLY the empty ones and never overwriting a curated pair. The 3.0.5 tree is decompiled with the bbros
kit (massdecompile.ps1) to `spanish_305`, a sibling of `spanish_tr`, and this script aligns the same way as
`gt_align.py`: same files, same literals in the same order, difflib gives anchors and gaps, and it only
proposes inside anchors and inside gaps of the same size. Whatever is ambiguous is not proposed: solving by
elimination has already proved to be guesswork.

Guards, all of them deliberate:

- Only pairs whose es is exactly "" and whose en has no <> placeholders (empty
  patterns are manual work, not alignment work).
- If the same en already has a non-empty es in another entry of the corpus, it is
  skipped: the build deduplicates by en and that entry is already served. Filling it
  with another value could only create variants.
- If the source gives different values for the same en in different files, it is
  skipped and reported: a conflict, not evidence.
- If the value in the source is the same as the English, it is skipped: it is not a
  translation.

Usage:
    PYTHONUTF8=1 uv run python es_pack/tools/relleno_305.py
        proposes, writes build/relleno_305.tsv
    PYTHONUTF8=1 uv run python es_pack/tools/relleno_305.py --aplicar --prefijo scripts/events
        applies only that section to the corpus
"""
import re
import sys
from difflib import SequenceMatcher
from pathlib import Path

REPO = Path(__file__).resolve().parents[2]
from rutas import ARBOLES  # noqa: E402  see rutas.py
EN = ARBOLES / "original_current"
NUEVA = ARBOLES / "spanish_305"
CORPUS = REPO / "es_pack" / "corpus" / "base_es.nut"
SALIDA = REPO / "es_pack" / "build" / "relleno_305.tsv"

LITERAL_RE = re.compile(r'"((?:[^"\\\n]|\\.)*)"')
EN_LINEA_RE = re.compile(r'^(\s*)en = "((?:[^"\\]|\\.)*)"\s*$')
ES_VACIO_RE = re.compile(r'^(\s*)es = ""\s*$')
ES_LINEA_RE = re.compile(r'^(\s*)es = "((?:[^"\\]|\\.)*)"\s*$')
FILE_RE = re.compile(r'^\s*// FILE: (?:.*?[\\/]original_current[\\/])?(.*)$')


def alinea(a, b):
    pares = []
    for tag, i1, i2, j1, j2 in SequenceMatcher(None, a, b, autojunk=False).get_opcodes():
        if tag == "equal" or (tag == "replace" and i2 - i1 == j2 - j1):
            pares += list(zip(range(i1, i2), range(j1, j2)))
    return pares


def carga_corpus_lineas():
    return CORPUS.read_text(encoding="utf-8").splitlines(keepends=True)


def recorre(lineas):
    """Yields (es_line_index, relative_file, en) for each pair with an empty es."""
    fichero = None
    for n, linea in enumerate(lineas):
        m = FILE_RE.match(linea)
        if m:
            fichero = m.group(1).replace("\\", "/")
            continue
        m = EN_LINEA_RE.match(linea)
        if m and n + 1 < len(lineas) and ES_VACIO_RE.match(lineas[n + 1]):
            yield n + 1, fichero, m.group(2)


def valores_no_vacios(lineas):
    """All the en strings that already have some non-empty es in the corpus."""
    servidos = set()
    for n, linea in enumerate(lineas):
        m = EN_LINEA_RE.match(linea)
        if m and n + 1 < len(lineas):
            m2 = ES_LINEA_RE.match(lineas[n + 1])
            if m2 and m2.group(2) != "":
                servidos.add(m.group(2))
    return servidos


def propone():
    lineas = carga_corpus_lineas()
    servidos = valores_no_vacios(lineas)
    vacios = list(recorre(lineas))
    print(f"pares con es vacío: {len(vacios)}")

    con_hueco = [(n, f, en) for n, f, en in vacios
                 if "<" not in en and ">" not in en and en not in servidos]
    omitidos_patron = sum(1 for _, _, en in vacios if "<" in en or ">" in en)
    omitidos_servidos = len(vacios) - len(con_hueco) - omitidos_patron
    print(f"  con placeholders, fuera: {omitidos_patron}")
    print(f"  ya servidos por otra entrada, fuera: {omitidos_servidos}")
    print(f"  candidatos de verdad: {len(con_hueco)}")

    por_fichero = {}
    for n, f, en in con_hueco:
        por_fichero.setdefault(f, []).append(en)

    propuestas = {}      # en -> value
    conflictos = {}      # en -> {values}
    sin_gemelo = sin_ancla = iguales = 0
    for rel, enes in sorted(por_fichero.items()):
        if rel is None:
            continue
        f_en, f_es = EN / rel, NUEVA / rel
        if not f_en.exists() or not f_es.exists():
            sin_gemelo += len(enes)
            continue
        a = LITERAL_RE.findall(f_en.read_text(encoding="utf-8", errors="replace"))
        b = LITERAL_RE.findall(f_es.read_text(encoding="utf-8", errors="replace"))
        mapa = {}
        for i, j in alinea(a, b):
            mapa.setdefault(a[i], set()).add(b[j])
        for en in enes:
            valores = mapa.get(en)
            if not valores:
                sin_ancla += 1
                continue
            if len(valores) > 1:
                conflictos.setdefault(en, set()).update(valores)
                continue
            valor = next(iter(valores))
            if valor == en or valor == "":
                iguales += 1
                continue
            if en in propuestas and propuestas[en] != valor:
                conflictos.setdefault(en, set()).update({propuestas[en], valor})
                continue
            propuestas[en] = valor

    for en in conflictos:
        propuestas.pop(en, None)

    print(f"  sin fichero gemelo en 3.0.5: {sin_gemelo}")
    print(f"  sin alineamiento para su en: {sin_ancla}")
    print(f"  la fuente los deja en inglés: {iguales}")
    print(f"  conflictos entre ficheros, fuera: {len(conflictos)}")
    print(f"PROPUESTAS: {len(propuestas)}")

    SALIDA.parent.mkdir(exist_ok=True)
    with SALIDA.open("w", encoding="utf-8", newline="") as fh:
        for en, valor in sorted(propuestas.items()):
            fh.write(f"{en}\t{valor}\n")
    print(f"escritas en {SALIDA.relative_to(REPO)}")
    if conflictos:
        print("conflictos (los decide el propietario):")
        for en, vs in sorted(conflictos.items())[:20]:
            print(f"  {en[:60]!r}: " + " | ".join(repr(v[:40]) for v in sorted(vs)))
    return propuestas


def aplica(prefijo):
    propuestas = {}
    for linea in SALIDA.read_text(encoding="utf-8").splitlines():
        en, _, valor = linea.partition("\t")
        if valor:
            propuestas[en] = valor
    lineas = carga_corpus_lineas()
    aplicadas = 0
    for n_es, rel, en in list(recorre(lineas)):
        if rel is None or not rel.startswith(prefijo):
            continue
        valor = propuestas.get(en)
        if not valor:
            continue
        sangria = ES_VACIO_RE.match(lineas[n_es]).group(1)
        fin = "\r\n" if lineas[n_es].endswith("\r\n") else "\n"
        lineas[n_es] = f'{sangria}es = "{valor}"{fin}'
        aplicadas += 1
    CORPUS.write_text("".join(lineas), encoding="utf-8", newline="")
    print(f"aplicadas {aplicadas} bajo {prefijo!r}")


if __name__ == "__main__":
    if "--aplicar" in sys.argv:
        i = sys.argv.index("--prefijo") if "--prefijo" in sys.argv else None
        prefijo = sys.argv[i + 1] if i is not None else ""
        aplica(prefijo)
    else:
        propone()
