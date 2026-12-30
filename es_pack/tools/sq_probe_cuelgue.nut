// Probe of the translate() hang (4.0.1): with the real Rosetta runtime, the
// pack and its memo (the block of the preload mod_battle_brothers_es.nut that
// starts with "Memoria de translate()", which the test copies separately), no
// translation may trigger the exponential recursion of the greedy rules with
// :t ("<actor:str> has <name:str>" and the like).
//
// It counts the calls to translate() for each text, memo included, and cuts
// off at SONDA_TOPE: that way the probe fails in seconds instead of hanging if
// the memo is missing or stops working. It measures two things:
//   - an English sentence with no pair and alternating "has" and "had" (without
//     the memo, twelve separators were already 150,000 calls and 15 s);
//   - each already translated text of the pack passed again through translate(), as
//     when the game repaints something that already came out in Spanish (without
//     the memo, the morale tooltip was 13,700 calls and 4 s).
//
// Usage (run by test_build_dist.py):
//   ROSETTA_DIR=<repo root> STDLIB_DIR=<unzipped stdlib>
//   SONDA_PACKS=<base_es.nut;...> SONDA_MEMO=<that block, in a .nut>
//   SONDA_TOPE=<calls> sq.exe <this probe>
// An empty SONDA_MEMO loads the pack without the memo (to see the probe fail).
// At the end it prints "FALLOS: <n>".

dofile(getenv("ROSETTA_DIR") + "/es_pack/tools/sq_bootstrap.nut", true);
foreach (p in split(getenv("SONDA_PACKS"), ";")) dofile(p, true);
::Rosetta.activate("es");
local memo = getenv("SONDA_MEMO");
if (memo != null && memo != "") dofile(memo, true);

local tope = getenv("SONDA_TOPE").tointeger();
local translate = ::Rosetta.translate;
::sondaLlamadas <- 0;
::Rosetta.translate <- function (_str, _id = null, _skip_rule = null) {
    if (++::sondaLlamadas > tope) throw "TOPE";
    return translate.call(this, _str, _id, _skip_rule);
};

local fallos = 0;
local function mide( _titulo, _str ) {
    ::sondaLlamadas = 0;
    local r = null;
    try { r = ::Rosetta.translate(_str); } catch (e) { if (e != "TOPE") throw e; }
    if (r == null) {
        fallos++;
        print("  FALLO  " + _titulo + ": más de " + tope + " llamadas\n");
    }
    return ::sondaLlamadas;
}

local s = "Zq";
for (local i = 0; i < 24; i++) s += (i % 2 == 0 ? " has Zq" : " had Zq");
print("  frase con 24 has/had: " + mide("frase con 24 has/had", s) + " llamadas\n");

local n = 0, peor = 0;
foreach (en, es in ::Rosetta.maps.es.strs) {
    n++;
    local c = mide("retraducción de \"" + es.slice(0, es.len() < 60 ? es.len() : 60) + "\"", es);
    if (c > peor) peor = c;
}
print("  textos ya traducidos: " + n + ", peor caso " + peor + " llamadas\n");
print("FALLOS: " + fallos + "\n");
