// Traduce una lista de frases tal como las muestra el juego, con el Rosetta
// real, los packs construidos y el orden de reglas y la memoria del preload, y
// devuelve la traducción de cada una. La usan barrido_frases.py y test_frases_compuestas.
//
// Uso: ROSETTA_DIR=<raiz_repo> STDLIB_DIR=<stdlib descomprimido>
//   SONDA_PACKS=<packs separados por ;> SONDA_ORDEN=<orden y memoria del preload>
//   SONDA_FRASES=<.nut con ::FRASES <- [...]> sq.exe <esta sonda>
// Salida, una línea por frase: "<índice>\t<OK|HUECO>\t<traducción>".

dofile(getenv("ROSETTA_DIR") + "/es_pack/tools/sq_bootstrap.nut", true);
// Como el preload: el corpus del juego base se carga con las claves de Rosetta y
// los de los mods, con las de claves.nut.
foreach (p in split(getenv("SONDA_PACKS"), ";")) {
    if (p.find("base_es") == null) dofile(getenv("ROSETTA_DIR") + "/es_pack/src/mod_battle_brothers_es/claves.nut", true);
    dofile(p, true);
}
if (!("BattleBrothersEs" in getroottable())) ::BattleBrothersEs <- {};
dofile(getenv("SONDA_ORDEN"), true);
::Rosetta.activate("es");
dofile(getenv("SONDA_FRASES"), true);

local Str = ::std.Str, dosCaminos = getenv("SONDA_DOS_CAMINOS") != null;
local escapa = @(_s) Str.replace(Str.replace(Str.replace(_s, "\n", "\\n"), "\t", " "), "\r", "");
foreach (i, en in ::FRASES) {
    local es = ::Rosetta.translate(en);
    // El otro camino del juego: ::Rosetta._ no pasa por la envoltura del preload.
    if (dosCaminos && ::Rosetta._(en) != es) es = "DISTINTO por _: " + ::Rosetta._(en);
    // Un par cuyo castellano es igual al inglés (un nombre propio) también vale.
    print(i + "\t" + (es != en || en in ::Rosetta.maps.es.strs ? "OK" : "HUECO") + "\t" + escapa(es) + "\n");
}
