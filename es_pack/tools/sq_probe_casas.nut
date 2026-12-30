// Probe of the noble house names, those of the base game and those of Legends.
//
// Rosetta translates by global literal, and there are houses named like a weapon, a
// town or a region ("Lance", "Schwarzburg", "Everwinter"). With the real runtime, the
// packs of the zip and the hooks file, it checks, in every form in which the game
// composes the name of a house, that the Spanish of legends/casas_nobles.tsv comes
// out, and not that of another text nor the English "House X".
//
// Usage (run by test_build_dist.py):
//   ROSETTA_DIR=<repo root> STDLIB_DIR=<unzipped stdlib>
//   SONDA_PACKS=<base_es.nut;ids_es.nut;claves.nut;the pack of each mod>
//   SONDA_ORDEN=<ordenaReglas from the preload> SONDA_CASAS=<casas.nut> sq.exe <this probe>
// At the end it prints "CASAS: <n>" and "FALLOS: <n>".

local raiz = getenv("ROSETTA_DIR");
dofile(raiz + "/es_pack/tools/sq_bootstrap.nut", true);
foreach (p in split(getenv("SONDA_PACKS"), ";")) dofile(p, true);
dofile(getenv("SONDA_ORDEN"), true);
::BattleBrothersEs.ordenaReglas();
::Rosetta.activate("es");

// The little of Modern Hooks and of the game that the hooks file touches while
// loading.
local enganches = {};
local modo = {
    require = function (...) {}
    hook = function (_src, _f) {}
    hookTree = function (_src, _f) {
        if (!(_src in enganches)) enganches[_src] <- [];
        enganches[_src].push(_f);
    }
    queue = function (...) { vargv[vargv.len() - 1](); }
};
::Hooks <- {register = @(_id, _v, _n) modo, QueueBucket = {Late = 1}};
::buildTextFromTemplate <- function (_text, _vars) {
    foreach (v in _vars) _text = ::std.Str.replace(_text, "%" + v[0] + "%", v[1]);
    return _text;
};
::Const <- {Strings = {}};
dofile(raiz + "/es_pack/src/mod_battle_brothers_es/piezas.nut", true);
dofile(raiz + "/es_pack/src/scripts/!mods_preload/mod_battle_brothers_es_hooks.nut", true);

local fallos = 0, casas = dofile(getenv("SONDA_CASAS"), true);
local function iguales(_en, _obtenido, _esperado) {
    if (_obtenido == _esperado) return;
    fallos++;
    print("  FALLO \"" + _en + "\": «" + _obtenido + "», y tenía que ser «" + _esperado + "»\n");
}
local _ = @(_s) ::Rosetta._(_s);
local plantilla = @(_clave, _valor) ::buildTextFromTemplate("[%" + _clave + "%]", [[_clave, _valor]]);
// The tooltip of a map party and that of a settlement, with what Legends appends to
// the house name, and then Rosetta's generic text path.
local function tooltip(_src, _texto) {
    local orig = @() [{id = 50, type = "hint", text = _texto}];
    foreach (f in enganches[_src]) {
        local q = {};
        q.setdelegate({_set = function (_k, _v) { this.rawset(_k, _v); }});
        f(q);
        if ("getTooltip" in q) orig = q.getTooltip(orig);
    }
    return ::Rosetta.translateTooltip(orig.call({}))[0].text;
}
local PARTY = "scripts/entity/world/party", PUEBLO = "scripts/entity/world/settlement";
local lema = "\n[i]\"I soar\"[/i]\n[color=#00ff00]Ambitious[/color], Warmonger";
local lemaEs = "\n[i]" + _("\"I soar\"") + "[/i]\n[color=#00ff00]" + _("Ambitious") + "[/color], " + _("Warmonger");
foreach (c in ["I soar", "Ambitious", "Warmonger"])
    if (_(c) == c) iguales("lema de Legends", c, "(con par)");
foreach (r in ["Friendly", "Hostile"]) {
    local es = tooltip(PUEBLO, "Relations: " + r);
    if (es == "Relations: " + r) iguales("relaciones", es, "(en castellano)");
    iguales("pueblo + lema", tooltip(PUEBLO, "Relations: " + r + lema), es + lemaEs);
}
foreach (c in casas) {
    local en = c[0], es = c[1], casa = "House " + en, bien = "Casa " + es;
    // noble_faction.getName and the title of its nobles.
    iguales(casa, _(casa), bien);
    // With a Spanish name, "de"; with its usual one, "von".
    local von = (en == es ? "von " : "de ") + es;
    iguales("von " + en, _("von " + en), von);
    iguales("From " + casa, tooltip(PARTY, "From " + casa), "Desde " + bien);
    iguales("Hired by " + casa, tooltip(PARTY, "Hired by " + casa), "Contratados por " + bien);
    iguales("From + lema " + casa, tooltip(PARTY, "From " + casa + lema), "Desde " + bien + lemaEs);
    // What is composed with getName: armies, relations and objectives. The army is
    // always numbered (faction.getUniqueName).
    foreach (o in [["1st", "Primer"], ["2nd", "Segundo"], ["3rd", "Tercer"], ["4th", "Cuarto"],
                   ["5th", "Quinto"], ["6th", "Sexto"]])
        iguales(o[0] + " " + casa + " Army", _(o[0] + " " + casa + " Army"), o[1] + " Ejército de " + bien);
    iguales("relations", _("Your relations to " + casa + " improve"), "Tus relaciones con " + bien + " han mejorado");
    iguales("relation", _("Your relation to " + casa + " has suffered"), "Tu relación con " + bien + " ha menguado");
    iguales("return", _("Return to any town of " + casa), "Regresa a cualquier ciudad de " + bien);
    iguales("return paid", _("Return to any town of " + casa + " to get paid"),
            "Regresa a cualquier ciudad de " + bien + " para cobrar");
    // The template values, with getNameOnly and with getName.
    foreach (k in ["noblehousename", "othernoblehouse", "randomnoblehouse", "noblehouse", "noblehouse1",
                   "noblehouse2", "enemynoblehouse"]) {
        iguales(k + " " + en, plantilla(k, en), "[" + es + "]");
        iguales(k + " " + casa, plantilla(k, casa), "[" + bien + "]");
    }
    iguales("rivalhouse " + casa, plantilla("rivalhouse", casa), "[" + bien + "]");
    iguales("noble " + en, plantilla("noble", "Ulrich von " + en), "[Ulrich " + von + "]");
}
// A house or a town with no pair still works in the rules they share.
iguales("sin par", _("House Xyzzyburg"), "Casa Xyzzyburg");
iguales("sin par", _("Your relations to Xyzzyburg improve"), "Tus relaciones con Xyzzyburg han mejorado");
iguales("sin par", _("Return to any town of Xyzzyburg"), "Regresa a cualquier ciudad de Xyzzyburg");
print("CASAS: " + casas.len() + "\n");
print("FALLOS: " + fallos + "\n");
