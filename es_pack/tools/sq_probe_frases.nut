// Translates a list of sentences just as the game shows them, with the real Rosetta, the
// built packs and the rule order and memo from the preload, and returns the translation
// of each one. It is used by barrido_frases.py and test_frases_compuestas.
//
// Usage: ROSETTA_DIR=<repo root> STDLIB_DIR=<unzipped stdlib>
//   SONDA_PACKS=<packs separated by ;> SONDA_ORDEN=<order and memo from the preload>
//   SONDA_FRASES=<.nut with ::FRASES <- [...]> sq.exe <this probe>
// Output, one line per sentence: "<índice>\t<OK|HUECO>\t<traducción>" (index, OK or gap,
// translation).

dofile(getenv("ROSETTA_DIR") + "/es_pack/tools/sq_bootstrap.nut", true);
// Like the preload: the base game corpus is loaded with Rosetta's keys, and those of the
// mods with the ones from claves.nut.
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
    // The game's other route: ::Rosetta._ does not go through the preload's wrapper.
    if (dosCaminos && ::Rosetta._(en) != es) es = "DISTINTO por _: " + ::Rosetta._(en);
    // A pair whose Spanish is equal to the English (a proper name) is also valid.
    print(i + "\t" + (es != en || en in ::Rosetta.maps.es.strs ? "OK" : "HUECO") + "\t" + escapa(es) + "\n");
}
