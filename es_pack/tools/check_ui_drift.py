"""Warns when the game has moved underneath the JS layer.

The problem it solves: the corpus pairs are a soft dependency. If the game
changes, Rosetta leaves the new sentences in English and nothing breaks. The
`.js` files in `src/ui/` are the opposite, a hard dependency: they **replace**
game files, so an update that touches one of those modules is silently covered
up by our older copy. There is no warning, there is no error in the log, and
what is lost is functionality.

That this is not theoretical has already been proved: of the 38 modules in
`trad303.zip`, 37 still matched the current game and one did not, the clock in
the top bar, which was missing the fourth speed button of the whole map. A
campaign was played without that button and nobody noticed.

Usage:
    PYTHONUTF8=1 uv run python es_pack/tools/check_ui_drift.py <ruta>
    PYTHONUTF8=1 uv run python es_pack/tools/check_ui_drift.py <ruta> --detalle

`<ruta>` is the game's `data` folder or directly the `.dat` that holds `ui/`
(today `data_001.dat`). With no argument it uses DATA_DIR from the `.env` if
there is one.

Returns 0 if the layer still matches and 1 if there is something to look at, so
that it can be placed in front of a release.

## How it tells translation from code

It replaces each string literal with a marker and normalizes the spaces:
whatever difference remains is code. Translating changes literals, and that does
not count as a divergence. What does count is that our copy lacks lines the game
has.

CODIGO warnings with small, symmetrical counts are usually noise from the diff
alignment when a translated line splits the literals of another in a different
way. That is why the warning does not say "broken" but "look at it": `--detalle`
prints the masked diff and it can be judged in seconds.
"""
import difflib
import re
import sys
import zipfile
from pathlib import Path

REPO = Path(__file__).resolve().parents[2]
SRC = REPO / "es_pack" / "src" / "ui"
ENV = REPO / ".env"

# Without DOTALL on purpose: none of these .js files splits a literal over
# several lines, and there are 12 apostrophes inside comments ("don't"). With
# DOTALL one of those could pair up with another distant quote and cover up real
# code as if it were a string, which is exactly the false negative this tool
# exists to avoid. Checked: today DOTALL does not change the masking of a single
# file.
STR_RE = re.compile(r"'(?:[^'\\]|\\.)*'|\"(?:[^\"\\]|\\.)*\"")

AUSENTE = "AUSENTE"
CODIGO = "CODIGO"
SIN_TRADUCIR = "SIN_TRADUCIR"

ACEPTADOS = {
    ("ui/screens/character/modules/character_screen_left_panel/"
     "character_screen_left_panel_header_module.js"): (
        (2, 2),
        "el traductor renombró dos claves de objeto, Hitpoints a Vida y "
        "Fatigue a Fatiga, en mLevelUpLeftStatsRows. Inofensivo y también "
        "inútil: la clave se escribe y se lee dentro del mismo fichero "
        "(data('stat', _key) en createLevelUpDialogContentRow, leída en "
        "increaseLevelUpStatValue) y nunca se muestra al jugador, que ve el "
        "icono y el tooltip. Comprobado que MSU no toca esas claves."),
    "ui/screens/world/world_obituary_screen.js": (
        (0, 8),
        "las ocho líneas de más son un comentario nuestro, no código: explica "
        "el reparto de ancho de las tres cabeceras de columna que se corrigió "
        "en la QA del 30/08. El enmascarado quita literales, no comentarios, "
        "y por eso suena. Si el juego mueve ese fichero, las cuentas cambian "
        "y el aviso vuelve."),
}
"""Warnings already judged, with the counts they had when they were judged.

It exists so that the exit code means something: a settled warning cannot keep
going off, or people learn to ignore the whole tool. The counts are pinned on
purpose, so if the game moves that same file again, the counts change and the
warning comes back for someone to look at it again.
"""


def esqueleto(datos):
    """The file without string literals and without extra spaces."""
    texto = STR_RE.sub("@S@", datos.decode("utf-8", errors="replace"))
    return [re.sub(r"\s+", " ", ln).strip()
            for ln in texto.splitlines() if ln.strip()]


def abre_datos(ruta):
    """The game zip that holds ui/, whether given the data folder or the
    specific .dat."""
    p = Path(ruta)
    if p.is_dir():
        candidatos = sorted(p.glob("data_*.dat"))
        if not candidatos:
            raise SystemExit("no hay ningún data_*.dat en %s" % p)
        for c in candidatos:
            if zipfile.is_zipfile(c):
                z = zipfile.ZipFile(c)
                if any(n.startswith("ui/") for n in z.namelist()):
                    return c, z
        raise SystemExit("ninguno de los data_*.dat de %s lleva ui/" % p)
    if not p.is_file():
        raise SystemExit("no encuentro %s" % p)
    if not zipfile.is_zipfile(p):
        raise SystemExit("%s no es un archivo que se pueda abrir" % p)
    return p, zipfile.ZipFile(p)


def data_dir_del_env():
    if not ENV.is_file():
        return None
    for linea in ENV.read_text(encoding="utf-8", errors="replace").splitlines():
        if linea.startswith("DATA_DIR="):
            return linea.split("=", 1)[1].strip().replace("\\ ", " ").strip('"')
    return None


def revisa(zjuego, src=None):
    """Compares each .js in src/ui with the game's. Returns the list of
    warnings."""
    src = SRC if src is None else src
    dentro = set(zjuego.namelist())
    avisos = []
    for ruta in sorted(src.rglob("*.js")):
        arco = ruta.relative_to(src.parent).as_posix()
        if arco.startswith("ui/mods/"):
            continue  # our own scripts: they replace nothing of the game
        if arco not in dentro:
            avisos.append((AUSENTE, arco, 0, 0))
            continue
        nuestro, suyo = ruta.read_bytes(), zjuego.read(arco)
        # Ignoring line endings on purpose: a file that only differs in CRLF
        # versus LF does not translate anything either, and is just as much dead
        # weight.
        if nuestro.replace(b"\r\n", b"\n") == suyo.replace(b"\r\n", b"\n"):
            avisos.append((SIN_TRADUCIR, arco, 0, 0))
            continue
        v, e = esqueleto(suyo), esqueleto(nuestro)
        quita = anade = 0
        for tag, i1, i2, j1, j2 in difflib.SequenceMatcher(
                None, v, e, autojunk=False).get_opcodes():
            if tag in ("delete", "replace"):
                quita += i2 - i1
            if tag in ("insert", "replace"):
                anade += j2 - j1
        if quita or anade:
            avisos.append((CODIGO, arco, quita, anade))
    return avisos


MOTIVOS = {
    AUSENTE: "el juego ya no tiene ese fichero: nuestra copia no sustituye nada",
    CODIGO: "el fichero del juego tiene código que nuestra copia no; míralo",
    SIN_TRADUCIR: "idéntico al del juego: ya no traduce nada, quítalo del pack",
}


def detalle(zjuego, arco):
    v = esqueleto(zjuego.read(arco))
    e = esqueleto((SRC.parent / arco).read_bytes())
    for ln in difflib.unified_diff(v, e, "juego", "pack", lineterm="", n=1):
        if ln.startswith(("+", "-", "@")):
            print("      " + ln[:160])


def esta_aceptado(clase, arco, quita, anade):
    """True if that exact warning was already judged, with the same counts."""
    if clase != CODIGO or arco not in ACEPTADOS:
        return False
    return ACEPTADOS[arco][0] == (quita, anade)


def main(argv):
    args = [a for a in argv if not a.startswith("--")]
    ver_detalle = "--detalle" in argv
    ruta = args[0] if args else data_dir_del_env()
    if not ruta:
        raise SystemExit(
            "dime dónde está el juego: pasa la carpeta data o el data_*.dat, "
            "o pon DATA_DIR en .env")

    fichero, zjuego = abre_datos(ruta)
    total = sum(1 for _ in SRC.rglob("*.js"))
    todos = revisa(zjuego)
    aceptados = [a for a in todos if esta_aceptado(*a)]
    avisos = [a for a in todos if not esta_aceptado(*a)]

    print("juego:  %s" % fichero)
    print("capa:   %d ficheros en %s" % (total, SRC))
    if aceptados:
        print("ya juzgados y aceptados: %d (no cuentan; ACEPTADOS en %s)"
              % (len(aceptados), Path(__file__).name))
    if not avisos:
        print()
        print("Sin divergencias nuevas: los %d cuadran con el juego." % total)
        return 0

    print()
    for clase in (AUSENTE, CODIGO, SIN_TRADUCIR):
        de_esa = [a for a in avisos if a[0] == clase]
        if not de_esa:
            continue
        print("%s (%d): %s" % (clase, len(de_esa), MOTIVOS[clase]))
        for _, arco, quita, anade in de_esa:
            cuenta = "  -%d/+%d" % (quita, anade) if clase == CODIGO else ""
            print("   %s%s" % (arco, cuenta))
            if arco in ACEPTADOS:
                print("      OJO: este fichero ya estaba juzgado con "
                      "-%d/+%d. Las cuentas han cambiado, así que el juego "
                      "lo ha vuelto a mover." % ACEPTADOS[arco][0])
            if ver_detalle and clase == CODIGO:
                detalle(zjuego, arco)
        print()
    print("%d aviso(s) nuevo(s). Nada de esto rompe el juego solo, pero cada"
          % len(avisos))
    print("uno es funcionalidad tapada o peso muerto. Cuando uno se juzgue y")
    print("resulte aceptable, su sitio es ACEPTADOS, con el motivo escrito.")
    return 1


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
