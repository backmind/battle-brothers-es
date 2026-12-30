"""Builds the interface addon zip: the pack's JS layer in Spanish.

The problem it solves: part of the Battle Brothers interface is not drawn by
the scripts but by JavaScript modules, and those do not go through Rosetta.
They showed up in English unless the player installed `trad303.zip`, the
package of the original translation, by hand. With this the pack carries its
own layer and does not depend on that manual installation.

Usage:
    PYTHONUTF8=1 uv run python es_pack/tools/build_ui_addon.py

 Reads   es_pack/src/ui/**/*.js and *.css
 Writes  es_pack/build/mod_battle_brothers_es_ui_<version>.zip (only to
         review it on its own: since 5.0.0 the release does not publish it,
         because build_dist puts these same .js files in the pack zip, with
         the same validation from comprueba())

## The zip carries only ui/, and that is not a style detail

Nothing that is not `ui/` goes in here, and in particular no fonts. The game
requests two of them with an extra `data/` in the path
(`coui://data/gfx/fonts/cinzel/...`), which only resolves if the file is loose
on disk: inside a zip there is no way to satisfy that URL. That happens in the
game without mods and is not our doing. Besides, the fonts are byte for byte
the ones the game already ships packed, so the pack has no reason to distribute
them. The details are in `corpus/KNOWN_ISSUES.md`, "Ruido en el log" ("Noise in
the log").

## This layer is the pack's only hard dependency

The corpus pairs are a soft dependency: if the game changes, Rosetta leaves the
new sentences in English and breaks nothing. These `.js` files **replace** game
files (all except the ones in `ui/mods/`, which are ours and wrap the screens
without replacing them), so an update that touches one of these modules is
silently covered up by our copy. That is what `check_ui_drift.py` is for, and
it has to be run after each game update.

## Where it comes from

36 of the `.js` files in `es_pack/src/ui/` come from `trad303.zip` (sha256
2aa289097ff590094eeee5b501bf9805ae7ff888ef7091b2dabebfdfb170da0b), which had
38. The permission to redistribute them is granted by the maintainers of the
original translation; the credits are in the README.

Before that there was a `mod_rosetta_base_es_ui_0.1.0.zip` put together by
hand, with all 38, which is the one that was tested in play on 16 Aug 2026.
Nothing here generates that one and its numbering is not continued: it has
different content (see below) and a version that does not say which build of
the game it was verified against.

## The two that are missing, and why

The 38 were compared with the `ui/` the game ships today (`data_001.dat`),
masking the string literals to separate translation from code. 36 only change
text. Of the other two:

  world_screen_topbar_daytime_module.js
      The trad303 one dated from before the fourth speed button and was
      excluded for that reason. On 29 Aug 2026 it was REBASED: a copy of the
      game's current file (extracted from data_001.dat, with the button)
      changing only three literals ("Día", "PAUSADO", "(Presiona Espacio)",
      the last two copying the corpus pairs). It is distributed again.

  character_screen_paperdoll_module.js
      Byte for byte identical to the game's: it does not translate a single
      word. Replacing a file with itself adds nothing and freezes that copy
      when the game is updated. It stays in EXCLUIDOS so that its coming back
      in `src/ui/` is a build failure and not a silent regression.

Added on 29 Aug 2026, outside the trad303 inheritance:

  controls/popup_dialog.js
      The shared component of the popups (unlocking a perk, leveling up): a
      copy of the game's current file with its two literals ('Aceptar',
      'Cancelar'). It was the source of the English "Ok"/"Cancel" buttons in
      the QA of 28 Aug.

Added on 16 Oct 2026, by the maintainer's decision:

  screens/menu/main_menu_screen.js
      A copy of the game's current file (data_001.dat, 13 KB) with a single
      literal changed: the "Wishlist our new game!" call in the main menu,
      the only user-facing label of the JS layer that was still in English.
      It reads "¡A tu lista de deseados!" ("Onto your wishlist!") because the
      gap measures 24 rem at a 1.6 rem font and does not take more than about
      27 characters on one line. A whole file for one line, accepted
      knowingly; check_ui_drift.py watches the dependency like the others.
"""
import sys
import zipfile
from pathlib import Path

REPO = Path(__file__).resolve().parents[2]
SRC = REPO / "es_pack" / "src" / "ui"
BUILD = REPO / "es_pack" / "build"

# Since 1.0.0 the two zips carry the version of the pack, and the version of
# the game this layer was verified against goes on the title screen and in the
# changelog. It used to go in the name, because this layer replaces game files.
# Now that warning comes from check_ui_drift.py, which has to be run after each
# game update.
from build_dist import PACK_VERSION as UI_VERSION, entrada_zip  # noqa: E402

EXCLUIDOS = {
    "ui/screens/character/modules/character_screen_left_panel/"
    "character_screen_paperdoll_module.js":
        "byte a byte idéntico al del juego, no traduce nada",
}


def ficheros():
    """The .js and .css files to package, with their path inside the zip, in a
    stable order."""
    if not SRC.is_dir():
        raise SystemExit("no encuentro %s" % SRC)
    salida = []
    for ruta in sorted(r for r in SRC.rglob("*") if r.suffix in (".js", ".css")):
        arco = ruta.relative_to(SRC.parent).as_posix()
        salida.append((ruta, arco))
    return salida


def comprueba(entradas):
    """Aborts if the content is not what the addon must carry.

    It is worth aborting instead of warning: a malformed zip here only shows up
    while playing, and the two errors this detects (packaging what does not
    belong, or putting an excluded file back in) have already been made by hand
    once.
    """
    if not entradas:
        raise SystemExit("no hay ningún .js en %s" % SRC)
    for _, arco in entradas:
        if not arco.startswith("ui/"):
            raise SystemExit("el addon sólo puede llevar ui/: %s" % arco)
        if arco in EXCLUIDOS:
            raise SystemExit(
                "%s está excluido a propósito (%s). Si de verdad hay que "
                "distribuirlo, quítalo de EXCLUIDOS en %s y di por qué."
                % (arco, EXCLUIDOS[arco], Path(__file__).name))
    vacios = [a for r, a in entradas if r.stat().st_size == 0]
    if vacios:
        raise SystemExit("ficheros vacíos: %s" % ", ".join(vacios))


def construye(destino, entradas=None):
    """Writes the addon zip to `destino` and returns the paths it carries.

    Without directory entries: the game does not need them, and this way the
    content of the zip is exactly the list of files.
    """
    entradas = ficheros() if entradas is None else entradas
    comprueba(entradas)
    destino.parent.mkdir(parents=True, exist_ok=True)
    with zipfile.ZipFile(destino, "w", zipfile.ZIP_DEFLATED) as z:
        for ruta, arco in entradas:
            z.writestr(entrada_zip(arco), ruta.read_bytes())
    return [arco for _, arco in entradas]


def main():
    entradas = ficheros()
    destino = BUILD / ("mod_battle_brothers_es_ui_%s.zip" % UI_VERSION)
    arcos = construye(destino, entradas)
    crudo = sum(r.stat().st_size for r, _ in entradas)

    print("ficheros:  %d  (%.0f KB de js)" % (len(arcos), crudo / 1024))
    print("excluidos: %d  (ver el docstring de %s)"
          % (len(EXCLUIDOS), Path(__file__).name))
    print("zip:       %s  (%.0f KB)"
          % (destino, destino.stat().st_size / 1024))
    print()
    print("Desde la 5.0.0 esta capa va dentro del zip del pack (build_dist):")
    print("este zip suelto es solo para revisarla, no se instala ni se publica.")
    print()
    print("Estos .js sustituyen ficheros del juego, así que son la única parte")
    print("del pack que una actualización puede tapar en silencio. Después de")
    print("cada actualización, pasa check_ui_drift.py.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
