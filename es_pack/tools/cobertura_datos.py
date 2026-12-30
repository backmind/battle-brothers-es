"""Sweep E: the text the game pushes to the interface from OUTSIDE the screens.

Class B of cobertura.py looks at `scripts/ui/`, which is where one expects to find the
labels. But the game also composes interface tables in the logic:
`skill.getHitFactors()` returns the rows of why you are more or less likely to hit,
`party.getTooltip()` the card of a map party, `world_entity.getTroopComposition()` the
list of troops. None of them is in `scripts/ui/`, none goes through a translated
getter, and so the previous sweep saw none of them. That is how "Surrounded", "Armed
with shield" and "Distance of 2" got past us, which had their pair in the corpus from
the start (QA 30 Aug).

What it does: it goes through the whole tree, looks for functions that assign
user-facing text to an interface key (text, Title, SubTitle, name, tooltip,
Description, error...), and cross-checks them with the hooks that the pack and the
runtime install. What is left unmatched is a candidate text path.

What it CANNOT decide: whether that text is ever seen. Many functions compose text
that another getter, already translated, returns later. That is why the report is
sorted by quantity and has to be read, not applied blindly.

Usage:
    PYTHONUTF8=1 uv run python es_pack/tools/cobertura_datos.py [-v]
"""
import re
import sys
from collections import defaultdict
from pathlib import Path

REPO = Path(__file__).resolve().parents[2]
from rutas import ARBOLES  # noqa: E402  see rutas.py
ARBOL = ARBOLES / "original_current" / "scripts"
HOOKS_PACK = REPO / "es_pack" / "src" / "scripts" / "!mods_preload" / "mod_battle_brothers_es_hooks.nut"
HOOKS_UP = REPO / "vendor" / "rosetta" / "rosetta" / "hooks.nut"

# interface keys: if a user-facing string is assigned to one of these, it gets painted
# somewhere
CLAVE = re.compile(r'^\s*(text|Text|Title|SubTitle|name|Name|tooltip|Tooltip|'
                   r'Description|description|error|label|header|Header)\s*=\s*"'
                   r'((?:[^"\\]|\\.)*)"')
FUNCION = re.compile(r'^\s*function\s+(\w+)\s*\(')
# what looks like user-facing text and not an internal identifier
RUIDO = re.compile(r'^(ui/|gfx/|scripts/|[a-z_]+\.[a-z_]+|[a-z]+(_[a-z0-9]+)+$)|'
                   r'\.(png|nut|jpg|ogg)$|^\s*$')


def texto_de_usuario(s):
    if len(s) < 3 or RUIDO.search(s):
        return False
    if not re.search(r"[A-Za-z]", s):
        return False
    # a single lowercase word is usually an internal key
    if " " not in s and s[0].islower():
        return False
    return True


# Covered by design, with the reason. It is not a list of excuses: each line is a
# generic text path that the runtime or the pack already wrap, so all the text that
# goes through there is translated without a hook of its own.
CUBIERTO = [
    ("scripts/contracts/", "el texto de contrato viaja por buildTextFromTemplate "
                           "y por getUIList/getUIButtons, los tres envueltos"),
    ("scripts/events/", "igual que los contratos: el sistema de eventos los pasa "
                        "por el envoltorio de plantillas"),
    ("scripts/ui/screens/tooltip/tooltip_events", "onQueryUI*TooltipData envuelto "
                                                  "por el runtime (hooks.nut:134)"),
    ("scripts/config/", "tablas de datos: se traducen enteras en el primer uso "
                        "(rumores) o casan par literal por getName"),
]


# Functions that the generic tooltip text path already covers by their name: the
# runtime's onQuery*TooltipData returns their rows and translateTooltip translates
# their `text`. CAREFUL: only the first level one. Rosetta 0.6.0 does NOT translate
# whatever hangs from `children`, and that is how the hit factors of getHitFactors
# slipped through. Today piezas.nut wraps translateTooltip and does.
PORNOMBRE = {
    "getTooltip": "lo recoge onQuery*TooltipData y lo pasa por translateTooltip",
    "getRosterTooltip": "igual, por la consulta de tooltip del sequito",
    "getDescription": "getter envuelto en el runtime (item, skill, background)",
    "getName": "getter envuelto en el runtime",
}


def cubierto_por_diseno(ruta, fn):
    for pref, razon in CUBIERTO:
        if ruta.startswith(pref):
            return razon
    return PORNOMBRE.get(fn)


def hookeados():
    """(script path, function name) that someone already wraps"""
    out = set()
    globales = set()
    for f in (HOOKS_PACK, HOOKS_UP):
        if not f.exists():
            continue
        txt = f.read_text(encoding="utf-8", errors="replace")
        for m in re.finditer(r'mod\.hook(?:Tree)?\(\s*"([^"]+)"(.*?)\n    \}\)',
                             txt, re.S):
            ruta, cuerpo = m.group(1), m.group(2)
            for fn in re.findall(r"\bq\.(\w+)\s*=", cuerpo):
                out.add((ruta, fn))
        # wrappers of globals, which cover a whole class
        globales.update(re.findall(r"::(\w+)\s*=\s*function", txt))
    return out, globales


def main():
    verbose = "-v" in sys.argv
    if not ARBOL.exists():
        raise SystemExit(f"no encuentro el arbol de referencia: {ARBOL}")

    hooks, globales = hookeados()
    # hookTree on a base covers its children; approximated by path prefix
    bases = {r for r, _ in hooks}

    por_funcion = defaultdict(list)
    for p in sorted(ARBOL.rglob("*.nut")):
        ruta = "scripts/" + p.relative_to(ARBOL).as_posix()[:-4]
        fn = "?"
        for linea in p.read_text(encoding="utf-8", errors="replace").split("\n"):
            mf = FUNCION.match(linea)
            if mf:
                fn = mf.group(1)
                continue
            mc = CLAVE.match(linea)
            if mc and texto_de_usuario(mc.group(2).replace("\\'", "'")):
                por_funcion[(ruta, fn)].append(mc.group(2))

    cubiertos, disenno, sueltos = [], [], []
    for clave, lits in por_funcion.items():
        ruta, fn = clave
        # covered if someone hooks that function in that file, or in a base whose path
        # is a prefix (hookTree)
        ok = clave in hooks or any(
            (b, fn) in hooks and (ruta.startswith(b.rsplit("/", 1)[0] + "/"))
            for b in bases)
        fila = (len(lits), ruta, fn, lits)
        if ok:
            cubiertos.append(fila)
        elif cubierto_por_diseno(ruta, fn):
            disenno.append(fila)
        else:
            sueltos.append(fila)

    sueltos.sort(reverse=True)
    print(f"funciones que componen texto de usuario: {len(por_funcion)}")
    print(f"   envueltas por un hook con nombre:     {len(cubiertos)}")
    print(f"   cubiertas por un conducto generico:   {len(disenno)}")
    print(f"   SIN cubrir:                           {len(sueltos)}")
    print(f"   envoltorios de globales detectados:   {sorted(globales)}\n")
    print("=== candidatas, de mas texto a menos ===")
    for n, ruta, fn, lits in sueltos:
        if n < 2 and not verbose:
            continue
        print(f"  {n:>3}  {ruta}.{fn}()")
        for s in (lits if verbose else lits[:3]):
            print(f"          {s[:100]}")
    if not verbose:
        n1 = sum(1 for n, *_ in sueltos if n < 2)
        print(f"\n({n1} con un solo literal, ocultas; con -v se listan)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
