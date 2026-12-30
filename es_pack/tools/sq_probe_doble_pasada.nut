// Double pass probe: a text already in Spanish does not change if it goes
// through the translator again.
//
// That happens to it often. Rosetta wraps ::buildTextFromTemplate with
// ::Rosetta._ (hooks.nut), and in Legends 20 each tooltip line, already
// translated, goes through patchTooltip -> ::Legends.tooltip ->
// ::buildTextFromTemplate. If an "es" matches the "en" of another pair or a
// rule, the player reads the second translation: "El King's Bounty" came out as
// "Recompensa de El King" ("Bounty of El King"), because the "'s" matched the
// possessive rule.
//
// With the real runtime, the packs just as they go into the zip and in the
// order of the preload (base, ids, rule order, activate, translate() memo,
// keys, the mods, rule order), it passes each literal "es" value and each id
// value again through ::Rosetta._, which is Rosetta's original translate. It
// counts as a failure if the value changes, if it goes over SONDA_TOPE calls to
// translate() or if it throws an error.
//
// Usage (run by test_build_dist.py):
//   ROSETTA_DIR=<repo root> STDLIB_DIR=<unzipped stdlib>
//   SONDA_PACKS=<base_es.nut;ids_es.nut;claves.nut;the pack of each mod>
//   SONDA_ORDEN=<ordenaReglas from the preload> SONDA_MEMO=<memo from the preload>
//   SONDA_TOPE=<calls> sq.exe <this probe>
// At the end it prints "FALLOS: <n>".

dofile(getenv("ROSETTA_DIR") + "/es_pack/tools/sq_bootstrap.nut", true);

// Exceptions: values that change when passed again and do no harm, each one
// with its reason.
local EXCEPCIONES = {
    // "no" is Const.Strings.AmountC[0] ("No", the %numberC% of the arena
    // contract) and as en it is the key of Amount[0] ("no" -> "ningún", its
    // %number%). No tooltip line or text line of the game or of Legends is
    // exactly "No", and inside a sentence it does not match: a literal only
    // matches the whole text.
    ["no"] = "ningún"
};

local packs = split(getenv("SONDA_PACKS"), ";");
dofile(packs[0], true);
dofile(packs[1], true);
dofile(getenv("SONDA_ORDEN"), true);
::BattleBrothersEs.ordenaReglas();
::Rosetta.activate("es");
dofile(getenv("SONDA_MEMO"), true);
for (local i = 2; i < packs.len(); i++) dofile(packs[i], true);
::BattleBrothersEs.ordenaReglas();

local tope = getenv("SONDA_TOPE").tointeger();
local translate = ::Rosetta.translate;
::sondaLlamadas <- 0;
::Rosetta.translate <- function (_str, _id = null, _skip_rule = null) {
    if (++::sondaLlamadas > tope) throw "TOPE";
    return translate.call(this, _str, _id, _skip_rule);
};

local fallos = 0, peor = 0, peorTxt = "", vistas = {};
local function corto( _s ) {
    return _s.len() <= 100 ? _s : _s.slice(0, 100) + "...";
}
local function repasa( _origen, _es ) {
    if (typeof _es != "string" || _es == "" || _es in vistas) return 0;
    vistas[_es] <- true;
    ::sondaLlamadas = 0;
    local r = null, err = null;
    try { r = ::Rosetta._(_es); } catch (e) { err = e; }
    if (::sondaLlamadas > peor) { peor = ::sondaLlamadas; peorTxt = _es; }
    if (err == "TOPE") {
        fallos++;
        print("  FALLO  " + _origen + ": más de " + tope + " llamadas: «" + corto(_es) + "»\n");
    } else if (err != null) {
        fallos++;
        print("  FALLO  " + _origen + ": error " + err + ": «" + corto(_es) + "»\n");
    } else if (r != _es && !(_es in EXCEPCIONES && EXCEPCIONES[_es] == r)) {
        fallos++;
        print("  FALLO  " + _origen + ": «" + corto(_es) + "» -> «" + corto(r) + "»\n");
    }
    return 1;
}

local inicio = clock(), n = 0, m = 0;
foreach (en, es in ::Rosetta.maps.es.strs) n += repasa("literal", es);
foreach (id, es in ::Rosetta.maps.es.ids) m += repasa("id " + id, es);
foreach (es, r in EXCEPCIONES)
    if (!(es in vistas)) {
        fallos++;
        print("  FALLO  la excepción «" + es + "» ya no es el valor de ningún par: quítala\n");
    }
print("  valores repasados: " + n + " literales y " + m + " por id, en "
      + format("%.1f", clock() - inicio) + " s; peor caso " + peor
      + " llamadas («" + corto(peorTxt) + "»)\n");
print("FALLOS: " + fallos + "\n");
