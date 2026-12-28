// Traduce una lista de frases tal como las muestra el juego, con el Rosetta
// real, los packs construidos y el orden de reglas y la memoria del preload, y
// devuelve la traducción de cada una. La usan barrido_frases.py y test_frases_compuestas.
//
// Uso: ROSETTA_DIR=<raiz_repo> STDLIB_DIR=<stdlib descomprimido>
//   SONDA_PACKS=<packs separados por ;> SONDA_ORDEN=<orden y memoria del preload>
//   SONDA_FRASES=<.nut con ::FRASES <- [...]> sq.exe <esta sonda>
// Salida, una línea por frase: "<índice>\t<OK|HUECO>\t<traducción>".

dofile(getenv("ROSETTA_DIR") + "/es_pack/tools/sq_bootstrap.nut", true);
foreach (p in split(getenv("SONDA_PACKS"), ";")) dofile(p, true);
if (!("BattleBrothersEs" in getroottable())) ::BattleBrothersEs <- {};
dofile(getenv("SONDA_ORDEN"), true);
::Rosetta.activate("es");
dofile(getenv("SONDA_FRASES"), true);

local Str = ::std.Str;
local escapa = @(_s) Str.replace(Str.replace(Str.replace(_s, "\n", "\\n"), "\t", " "), "\r", "");
foreach (i, en in ::FRASES) {
    local es = ::Rosetta.translate(en);
    // Un par cuyo castellano es igual al inglés (un nombre propio) también vale.
    print(i + "\t" + (es != en || en in ::Rosetta.maps.es.strs ? "OK" : "HUECO") + "\t" + escapa(es) + "\n");
}
