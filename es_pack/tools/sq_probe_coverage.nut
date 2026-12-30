// Coverage probe: runs Rosetta's REAL matcher over the list of literals that
// measure_coverage.py extracted from the game tree, and classifies each one with
// the real functions of the runtime, not by comparing text.
//
// Why translate() alone is not enough for everything: a STATIC literal (with no
// concatenation) is the game's real string, and passing it to translate() is the
// correct measurement. But a PATTERN literal (extracted from a concatenation,
// "<actor> gains <v> Experience") is an untyped TEMPLATE, not a string that will
// ever exist in the game as it is: the runtime would need the real value
// ("Anatomist", "[color=..]+100[/color]") for matchParts() to match the typed
// capture of the corpus (<v:val_tag> requires brackets). Passing the raw template
// to translate() gives systematic false negatives and would be the same underlying
// mistake as comparing strings. The piece that DOES work without a real value is
// _iterKeys(), the function translate() uses to decide which rules to try: if no
// non-empty key of the template has rules in the map, there is no rule that could
// apply, with certainty (real gap). If some key does have rules, there is a real
// candidate, although the full match with types is not proven without the real
// value (candidate, not confirmed).
//
// The empty key that _iterKeys() always adds at the end is discarded on purpose:
// it is a catch-all shared by unrelated rules (all the rules whose en is reduced
// to pure stopwords), and counting it would bring in the same kind of false
// positive as the string comparison that this task forbids.
//
// Input, all through environment variables (see measure_coverage.py):
//   ROSETTA_DIR, STDLIB_DIR   as in sq_bootstrap.nut
//   COV_PACK                  the built packs to load, separated by ";"
//                             (base_es.nut, and the mod's one if a mod is measured)
//   COV_ORDEN                 the rule order and the memo from the preload
//   COV_DATOS                 .nut that defines COV_LITERALES, COV_DROP_PATTERN_EN
//                             and COV_WIP_PATTERN_EN (measure_coverage.py generates it)
//
// Output: one line per literal in COV_LITERALES, in the same order (0-based
// index), separated by tabs: "<indice>\t<clase>\t<detalle>" (index, class,
// detail). The text of the literal does not travel back: measure_coverage.py
// already has it in memory at that same position, and this avoids having to escape
// and unescape real tabs and line breaks in the output.
//
// Classes for static literals (mode other than "pattern"):
//   OK_DIRECTO   translate(en) returned something different: covered, direct measurement
//   OK_IDENTICO  translate(en) returned en itself, but en is a key of the strs
//                map: covered pair whose es is equal to the en (proper names)
//   HUECO        translate(en) returned en itself and en is not in strs: real gap
//
// Classes for pattern literals (mode == "pattern"):
//   PAT_OK_DIRECTO  translate() on the raw template already gave something else
//                   (rare: it would imply that the untyped placeholder itself
//                   matches a rule, but it is recorded if it happens)
//   PAT_CANDIDATO   some non-empty key has real rules in the map
//   PAT_HUECO       no non-empty key has rules: real gap. The detail carries
//                   "drop" or "wip" if that same key is explained by a corpus
//                   pattern that is untranslated or in quarantine
//                   (translation debt, not coverage debt)

::SQ_STDLIB <- getenv("STDLIB_DIR");
::SQ_ROSETTA <- getenv("ROSETTA_DIR");
local covPack = getenv("COV_PACK");
local covDatos = getenv("COV_DATOS");
if (covPack == null || covPack == "") throw "falta COV_PACK";
if (covDatos == null || covDatos == "") throw "falta COV_DATOS";

dofile(::SQ_ROSETTA + "/es_pack/tools/sq_bootstrap.nut", true);
foreach (p in split(covPack, ";")) dofile(p, true);
if (!("BattleBrothersEs" in getroottable())) ::BattleBrothersEs <- {};
dofile(getenv("COV_ORDEN"), true);
::Rosetta.activate("es");
dofile(covDatos, true);

local amap = ::Rosetta.maps["es"];

function clavesNoVacias(_str) {
    // Since Rosetta 0.7.0, _words instead of _iterKeys.
    local ks = [];
    foreach (k in "_iterKeys" in ::Rosetta ? ::Rosetta._iterKeys(_str) : ::Rosetta._words(_str)) if (k != "") ks.push(k);
    return ks;
}

function algunaClaveEnReglas(_claves) {
    foreach (k in _claves) {
        if (k in amap.rules && amap.rules[k].len() > 0) return true;
    }
    return false;
}

// Keys that ALREADY have a corpus pattern that is not shipped (drop: untranslated;
// wip: in quarantine because of its syntax). They only serve to mark a PAT_HUECO
// as translation debt instead of a real absence, never to count coverage: those
// patterns are not in the loaded pack, so translate() never uses them.
local dropKeys = {}, wipKeys = {};
foreach (en in ::COV_DROP_PATTERN_EN) dropKeys[::Rosetta._ruleKey(en)] <- true;
foreach (en in ::COV_WIP_PATTERN_EN) wipKeys[::Rosetta._ruleKey(en)] <- true;

local total = ::COV_LITERALES.len();
for (local i = 0; i < total; i++) {
    local item = ::COV_LITERALES[i];
    local en = item.en;

    if (item.mode == "pattern") {
        local claves = clavesNoVacias(en);
        local traducido = ::Rosetta.translate(en);
        if (traducido != en) {
            print(i + "\tPAT_OK_DIRECTO\t\n");
        } else if (algunaClaveEnReglas(claves)) {
            print(i + "\tPAT_CANDIDATO\t\n");
        } else {
            local anota = "";
            foreach (k in claves) {
                if (k in dropKeys) { anota = "drop"; break; }
                if (k in wipKeys) { anota = "wip"; break; }
            }
            print(i + "\tPAT_HUECO\t" + anota + "\n");
        }
    } else {
        local traducido = ::Rosetta.translate(en);
        if (traducido != en) {
            print(i + "\tOK_DIRECTO\t\n");
        } else if (en in amap.strs) {
            print(i + "\tOK_IDENTICO\t\n");
        } else {
            print(i + "\tHUECO\t\n");
        }
    }
}
