"""The three sweeps of REAL coverage, which is different from the coverage of
the corpus.

The build says "dist 15410, wip 0" and it sounds like 100%, but that measures
something else: that everything the extractor found has a translation. There
are three ways a line can come out in English on screen, and only the first one
shows in the usual metrics:

  A. UNIVERSE. The string is in a file that the reference tree does not have,
     so the extraction never saw it. It appears neither in the corpus nor in
     the log: it does not exist for us. That is how the 71 tips of the five
     DLC files were lost.

  B. WINDOW (text path). The pair exists and is fine, but the game pushes that
     text to the interface without passing it through Rosetta. It does not come
     out as NOT FOUND in the log because nobody asks. That is how the
     negotiation window, the two dialogs of tactical combat and the ambition
     tooltips came out in English.

  C. COMPOSITION. The game joins the literal to a variable and the runtime
     receives the CONCATENATION, which matches no single pair. That is how
     "Cut down by Hoggart la Comadreja" came out, and how the entries of the
     relation history were still in English.

Usage:  PYTHONUTF8=1 uv run python es_pack/tools/cobertura.py [a|b|c]

With no argument it runs all three.
"""
import re
import sys
import zipfile
from collections import defaultdict
from pathlib import Path

REPO = Path(__file__).resolve().parents[2]
from rutas import ARBOLES, DATA  # noqa: E402  see rutas.py
ARBOL = ARBOLES / "original_current"
CORPUS = REPO / "es_pack" / "corpus" / "base_es.nut"
HOOKS_UP = REPO / "vendor" / "rosetta" / "rosetta" / "hooks.nut"
HOOKS_PACK = REPO / "es_pack" / "src" / "scripts" / "!mods_preload" / "mod_battle_brothers_es_hooks.nut"


def _corpus():
    """literals and literal fragments of the patterns"""
    literales, trozos = set(), []
    for l in CORPUS.read_text(encoding="utf-8").split("\n"):
        s = l.strip()
        if not (s.startswith('en = "') and s.endswith('"')):
            continue
        v = (s[6:-1].replace("\\'", "'").replace("\\x7b", "{")
             .replace("\\x7d", "}").replace("\\x22", '"'))
        if "<" in v and ">" in v:
            trozos += [t.strip() for t in re.split(r"<[^>]+>", v) if len(t.strip()) >= 4]
        else:
            literales.add(v)
    return literales, "\n".join(trozos)


def barrido_a():
    """Universe: scripts the game loads versus those in the tree."""
    print("== A. UNIVERSO DE EXTRACCION ==")
    if not DATA.exists():
        print("   (sin acceso a la carpeta data del juego, se salta)")
        return
    juego = set()
    for dat in sorted(DATA.glob("data_*.dat")):
        with zipfile.ZipFile(dat) as z:
            juego |= {n[:-5] for n in z.namelist() if n.endswith(".cnut")}
    arbol = {str(p.relative_to(ARBOL).as_posix())[:-4] for p in ARBOL.rglob("*.nut")}
    faltan = sorted(juego - arbol)
    print(f"   scripts en el juego: {len(juego)}   en el arbol: {len(arbol)}")
    print(f"   EN EL JUEGO Y NO EN EL ARBOL: {len(faltan)}")
    for f in faltan:
        print(f"      {f}")


def barrido_b():
    """Windows: points where text is pushed to the interface and whether they
    are hooked."""
    print("\n== B. VENTANAS (conductos sin hookear) ==")
    hookeado = HOOKS_UP.read_text(encoding="utf-8") + "\n" + HOOKS_PACK.read_text(encoding="utf-8")
    FUNC = re.compile(r"function\s+(\w+)\s*\(", re.M)
    LITERAL = re.compile(r'"([A-Z][^"\\]{5,}|[^"\\]*\s[^"\\]{5,})"')
    CAMPO = re.compile(r"\b(Title|SubTitle|Text|Name|Description|Tooltip|Header|Label)\s*=")
    filas = []
    for f in sorted(ARBOL.rglob("*.nut")):
        rel = str(f.relative_to(ARBOL).as_posix())
        if not (rel.startswith("scripts/ui/") or rel.endswith("data_helper.nut")):
            continue
        txt = f.read_text(encoding="utf-8", errors="replace")
        pos = [(m.group(1), m.start()) for m in FUNC.finditer(txt)]
        for k, (nombre, ini) in enumerate(pos):
            fin = pos[k + 1][1] if k + 1 < len(pos) else len(txt)
            cuerpo = txt[ini:fin]
            lits = [x for x in LITERAL.findall(cuerpo)
                    if not x.startswith(("gfx/", "ui/", "sounds/", "scripts/"))]
            if not lits and not CAMPO.search(cuerpo):
                continue
            modulo = rel[:-4].split("/")[-1]
            filas.append((rel, nombre, modulo in hookeado, len(lits)))
    sin = defaultdict(int)
    for rel, nombre, hk, n in filas:
        if not hk:
            sin[rel] += n * 2 + 1
    print(f"   funciones de interfaz con texto: {len(filas)}")
    print(f"   en modulos hookeados:            {sum(1 for x in filas if x[2])}")
    print(f"   en modulos SIN hookear:          {sum(1 for x in filas if not x[2])}")
    for rel in sorted(sin, key=lambda k: -sin[k])[:8]:
        print(f"      {rel}")


def barrido_c():
    """Compositions: literals joined with + with no pattern to match them."""
    print("\n== C. COMPOSICIONES ==")
    literales, trozos = _corpus()
    COMPO = re.compile(r'"((?:[^"\\]|\\.){4,120})"\s*\+|\+\s*"((?:[^"\\]|\\.){4,120})"')
    TEC = re.compile(r"^[a-z_.]+$|^gfx/|^sounds/|^scripts/|\.png$|\.nut$|^[A-Z_]+$|^\W+$")
    PROSA = re.compile(r"^ ?[A-Za-z][A-Za-z',.!?%\- ]{8,}$")
    sitios = defaultdict(list)
    for f in ARBOL.rglob("*.nut"):
        rel = str(f.relative_to(ARBOL).as_posix())
        for m in COMPO.finditer(f.read_text(encoding="utf-8", errors="replace")):
            lit = (m.group(1) or m.group(2)).replace("\\'", "'")
            if TEC.match(lit) or " " not in lit:
                continue
            sitios[lit].append(rel)
    cubiertos = riesgo = 0
    resto = []
    for lit, files in sitios.items():
        n = lit.strip()
        if n in trozos:
            cubiertos += 1
        elif n in literales:
            riesgo += 1
        elif PROSA.match(lit):
            resto.append((lit, files[0]))
    print(f"   literales concatenados: {len(sitios)}")
    print(f"      con patron que los case:              {cubiertos}")
    print(f"      con par suelto pero sin patron:       {riesgo}")
    print(f"      prosa sin par ni patron:              {len(resto)}")
    por_f = defaultdict(list)
    for lit, f in resto:
        por_f[f].append(lit)
    for f in sorted(por_f, key=lambda k: -len(por_f[k]))[:8]:
        print(f"      {f}  ({len(por_f[f])})")


def main():
    cual = sys.argv[1].lower() if len(sys.argv) > 1 else ""
    if cual in ("", "a"):
        barrido_a()
    if cual in ("", "b"):
        barrido_b()
    if cual in ("", "c"):
        barrido_c()
    return 0


if __name__ == "__main__":
    sys.exit(main())
