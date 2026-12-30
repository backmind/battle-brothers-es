"""Warns when a version of MSU touches something the pack depends on.

The pack translates MSU in two ways, and neither replaces any of its files:

- **Its Squirrel texts** (tooltips, settings, keybinds) go through Rosetta like
  the rest of the game, with pairs in the corpus. If MSU changes or adds a text,
  nothing breaks: that text comes out in English. This tool detects it before a
  player does.
- **Its JS texts** (buttons and header of the settings screen, the
  "Mod Options" button) are changed by
  `src/ui/mods/mod_battle_brothers_es/msu_es.js`, which wraps MSU methods. It is
  written so that, if MSU renames something, the texts go back to English without
  breaking its screen. This tool checks that every piece it touches still exists,
  and also the Squirrel API the preload uses for the pack's info page.

Usage:
    PYTHONUTF8=1 uv run python es_pack/tools/check_msu_drift.py [mod_msu.zip | folder]

With no argument it reads `mod_msu.zip` from DATA_DIR (see `rutas.py`). CI passes it
the latest MSU release every week (`.github/workflows/vigilancia.yml`).

Returns 0 if everything matches and 1 if there is something to look at.
"""
import re
import sys
import zipfile
from pathlib import Path

import rutas

CORPUS = rutas.REPO / "es_pack" / "corpus" / "base_es.nut"

# (MSU file, text that has to still be there, who depends on it)
PIEZAS = [
    ("ui/mods/msu/mod_settings/settings_screen.js", "ModSettingsScreen.prototype.createDIV = function", "msu_es.js"),
    ("ui/mods/msu/mod_settings/settings_screen.js", "ModSettingsScreen.prototype.hide = function", "msu_es.js"),
    ("ui/mods/msu/mod_settings/settings_screen.js", "ModSettingsScreen.prototype.switchToPage = function (_panel, _page)", "msu_es.js"),
    ("ui/mods/msu/mod_settings/settings_screen.js", "this.mActiveSettings", "msu_es.js"),
    ("ui/mods/msu/mod_settings/settings_screen.js", "'main-cancel-button'", "msu_es.js"),
    ("ui/mods/msu/mod_settings/settings_screen.js", "'main-reset-button'", "msu_es.js"),
    ("ui/mods/msu/mod_settings/settings_screen.js", "'main-apply-button'", "msu_es.js"),
    ("ui/mods/msu/mod_settings/settings_screen.js", "'main-save-button'", "msu_es.js"),
    ("ui/mods/msu/mod_settings/settings_screen.js", "'Mod Settings'", "msu_es.js"),
    ("ui/mods/msu/mod_settings/settings_screen.js", '"Select a Mod From the List"', "msu_es.js"),
    ("ui/mods/msu/mod_settings/title_setting.js", "var TitleSetting = function", "msu_es.js"),
    ("ui/mods/msu/mod_settings/title_setting.js", "this.title = $(", "msu_es.js"),
    ("ui/mods/msu/mod_settings/title_setting.js", "this.layout = $(", "msu_es.js"),
    ("ui/mods/msu/mod_settings/title_setting.js", "' + _setting.name + '", "ficha del preload (el nombre se pinta como HTML)"),
    ("ui/mods/msu/ui_hooks/main_menu_module.js", "MainMenuModule.prototype.addModOptionsButton = function", "msu_es.js"),
    ("ui/mods/msu/ui_hooks/main_menu_module.js", 'createTextButton("Mod Options"', "msu_es.js"),
    ("msu/systems/mod_settings/mod_settings_mod_addon.nut", "function addPage( _pageID, _pageName = null )", "preload"),
    ("msu/systems/mod_settings/settings_page.nut", "function addTitle( _id, _name, _description = null )", "preload"),
    ("msu/systems/mod_settings/settings_page.nut", "function addDivider( _id )", "preload"),
    ("msu/systems/registry/registry_mod_addon.nut", "function addModSource( _domain, _url, _opts = null )", "preload"),
    ("msu/systems/registry/registry_mod_addon.nut", "function setUpdateSource( _domain )", "preload"),
]

# MSU files with texts the player sees.
FICHEROS_TEXTO = [
    r"msu/msu_mod/[^/]+\.nut",
    r"msu/vanilla_mod/[^/]+\.nut",
    r"msu/systems/keybinds/[^/]+\.nut",
    r"msu/systems/mod_settings/[^/]+\.nut",
    r"msu/hooks/states/[^/]+\.nut",
]

# Literals of those files that look like text and are not: ids, flag keys, log traces
# and mod names (which are left with no pair on purpose, see the MSU section of the
# corpus). Reviewed one by one against MSU 1.9.0.
NO_SON_TEXTO = {
    "Abstract", "Calling keybind", "Checking keybind: ", "ClosePopup",
    "Creating Keybind array for key: ", "Element", "ExpandedItemTooltips",
    "ExpandedSkillTooltips", "Final key string: ", "Keybind", "LocationBattle",
    "LockReason", "Locked", "Log", "ModSetting", "ModSetting.", "ModSettings",
    "Name: ", "NewCampaign", "NewCampaignOnly", "Removing Keybind",
    "ResetAllSettings", "Returning after keybind call returned true.",
    "ShowPopup", "SuppressBaseKeybinds", "Type: ", "Value", "Vanilla (MSU)",
    "VanillaBBCode", "Version",
}

LITERAL = re.compile(r'"((?:[^"\\]|\\.)*)"')
FORMA_DE_TEXTO = re.compile(r"[A-Za-z][A-Za-z ]*[a-z][A-Za-z0-9 .,'()&!?:\\-]*")
LINEA_DE_LOG = re.compile(r"(//|::log(Info|Error|Warning)|throw)")


class Fuente:
    """The MSU files, from its zip or from an unzipped folder."""

    def __init__(self, ruta):
        self.ruta = Path(ruta)
        if self.ruta.is_file():
            self.zip = zipfile.ZipFile(self.ruta)
            self.nombres = [n for n in self.zip.namelist() if not n.endswith("/")]
        elif self.ruta.is_dir():
            self.zip = None
            self.nombres = [p.relative_to(self.ruta).as_posix()
                            for p in self.ruta.rglob("*") if p.is_file()]
        else:
            raise SystemExit("no encuentro MSU en %s" % self.ruta)

    def lee(self, nombre):
        if nombre not in self.nombres:
            return None
        datos = self.zip.read(nombre) if self.zip else (self.ruta / nombre).read_bytes()
        return datos.decode("utf-8", errors="replace")


def piezas_que_faltan(fuente):
    faltan = []
    for fichero, texto, quien in PIEZAS:
        contenido = fuente.lee(fichero)
        if contenido is None:
            faltan.append((fichero, "el fichero ya no existe", quien))
        elif texto not in contenido:
            faltan.append((fichero, texto, quien))
    return faltan


def textos_de_msu(fuente):
    """{literal that looks like text: 'file:line' of its first appearance}."""
    vistos = {}
    for nombre in sorted(fuente.nombres):
        if not any(re.fullmatch(p, nombre) for p in FICHEROS_TEXTO):
            continue
        for i, linea in enumerate(fuente.lee(nombre).splitlines(), 1):
            if LINEA_DE_LOG.match(linea.strip()):
                continue
            for s in LITERAL.findall(linea):
                if FORMA_DE_TEXTO.fullmatch(s) and (" " in s or s[0].isupper()):
                    vistos.setdefault(s, "%s:%d" % (nombre, i))
    return vistos


def textos_sin_par(fuente, corpus_texto):
    con_par = set(re.findall(r'^\s*en = "((?:[^"\\]|\\.)*)"', corpus_texto, re.M))
    return sorted((s, donde) for s, donde in textos_de_msu(fuente).items()
                  if s not in con_par and s not in NO_SON_TEXTO)


def main(argv):
    origen = Path(argv[0]) if argv else rutas.DATA / "mod_msu.zip"
    fuente = Fuente(origen)
    faltan = piezas_que_faltan(fuente)
    sin_par = textos_sin_par(fuente, CORPUS.read_text(encoding="utf-8"))

    print("MSU: %s" % origen)
    if not faltan and not sin_par:
        print("Todo lo que el pack toca de MSU sigue en su sitio, y todos sus textos tienen par.")
        return 0
    for fichero, texto, quien in faltan:
        print("PIEZA  %s" % fichero)
        print("   ya no contiene: %s" % texto)
        print("   depende de ello: %s (esos textos vuelven al inglés)" % quien)
    for s, donde in sin_par:
        print("TEXTO  %s" % donde)
        print("   sin par: %s" % s)
    print()
    print("Una pieza que falta deja en inglés lo que toca, sin romper MSU. Un texto")
    print("sin par se traduce en la sección de MSU del corpus; si no es texto, va a")
    print("NO_SON_TEXTO con el motivo.")
    return 1


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
