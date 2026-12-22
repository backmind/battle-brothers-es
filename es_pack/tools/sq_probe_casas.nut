// Sonda de los nombres de casa noble, los del base y los de Legends.
//
// Rosetta traduce por literal global, y hay casas que se llaman como un arma,
// un pueblo o una región («Lance», «Schwarzburg», «Everwinter»). Con el runtime
// real, los packs del zip y el fichero de hooks, comprueba en todas las formas
// en que el juego compone el nombre de una casa que sale el castellano de
// legends/casas_nobles.tsv, y no el de otro texto ni el inglés «House X».
//
// Uso (lo lanza test_build_dist.py):
//   ROSETTA_DIR=<raiz_repo> STDLIB_DIR=<stdlib descomprimido>
//   SONDA_PACKS=<base_es.nut;ids_es.nut;claves.nut;mod_legends_es.nut>
//   SONDA_ORDEN=<ordenaReglas del preload> SONDA_CASAS=<casas.nut> sq.exe <esta sonda>
// Al final imprime "CASAS: <n>" y "FALLOS: <n>".

local raiz = getenv("ROSETTA_DIR");
dofile(raiz + "/es_pack/tools/sq_bootstrap.nut", true);
foreach (p in split(getenv("SONDA_PACKS"), ";")) dofile(p, true);
dofile(getenv("SONDA_ORDEN"), true);
::BattleBrothersEs.ordenaReglas();
::Rosetta.activate("es");

// Lo poco de Modern Hooks y del juego que toca el fichero de hooks al cargarse.
local modo = {
    require = function (...) {}
    hook = function (_src, _f) {}
    hookTree = function (_src, _f) {}
    queue = function (...) { vargv[vargv.len() - 1](); }
};
::Hooks <- {register = @(_id, _v, _n) modo, QueueBucket = {Late = 1}};
::buildTextFromTemplate <- function (_text, _vars) {
    foreach (v in _vars) _text = ::std.Str.replace(_text, "%" + v[0] + "%", v[1]);
    return _text;
};
::Const <- {Strings = {}};
dofile(raiz + "/es_pack/src/scripts/!mods_preload/mod_battle_brothers_es_hooks.nut", true);

local fallos = 0, casas = dofile(getenv("SONDA_CASAS"), true);
local function iguales(_en, _obtenido, _esperado) {
    if (_obtenido == _esperado) return;
    fallos++;
    print("  FALLO \"" + _en + "\": «" + _obtenido + "», y tenía que ser «" + _esperado + "»\n");
}
local _ = @(_s) ::Rosetta._(_s);
local plantilla = @(_clave, _valor) ::buildTextFromTemplate("[%" + _clave + "%]", [[_clave, _valor]]);
foreach (c in casas) {
    local en = c[0], es = c[1], casa = "House " + en, bien = "Casa " + es;
    // noble_faction.getName y el título de sus nobles.
    iguales(casa, _(casa), bien);
    iguales("von " + en, _("von " + en), "von " + es);
    // Lo que se compone con getName: ejércitos, relaciones y objetivos.
    // El ejército va siempre numerado (faction.getUniqueName).
    foreach (o in [["1st", "Primer"], ["2nd", "Segundo"], ["3rd", "Tercer"], ["4th", "Cuarto"],
                   ["5th", "Quinto"], ["6th", "Sexto"]])
        iguales(o[0] + " " + casa + " Army", _(o[0] + " " + casa + " Army"), o[1] + " Ejército de " + bien);
    iguales("relations", _("Your relations to " + casa + " improve"), "Tus relaciones con " + bien + " han mejorado");
    iguales("relation", _("Your relation to " + casa + " has suffered"), "Tu relación con " + bien + " ha menguado");
    iguales("return", _("Return to any town of " + casa), "Regresa a cualquier ciudad de " + bien);
    iguales("return paid", _("Return to any town of " + casa + " to get paid"),
            "Regresa a cualquier ciudad de " + bien + " para cobrar");
    // Los valores de plantilla, con getNameOnly y con getName.
    foreach (k in ["noblehousename", "othernoblehouse", "randomnoblehouse", "noblehouse", "noblehouse1",
                   "noblehouse2", "enemynoblehouse"]) {
        iguales(k + " " + en, plantilla(k, en), "[" + es + "]");
        iguales(k + " " + casa, plantilla(k, casa), "[" + bien + "]");
    }
    iguales("rivalhouse " + casa, plantilla("rivalhouse", casa), "[" + bien + "]");
    iguales("noble " + en, plantilla("noble", "Ulrich von " + en), "[Ulrich von " + es + "]");
}
// Una casa o un pueblo sin par siguen valiendo en las reglas que comparten.
iguales("sin par", _("House Xyzzyburg"), "Casa Xyzzyburg");
iguales("sin par", _("Your relations to Xyzzyburg improve"), "Tus relaciones con Xyzzyburg han mejorado");
iguales("sin par", _("Return to any town of Xyzzyburg"), "Regresa a cualquier ciudad de Xyzzyburg");
print("CASAS: " + casas.len() + "\n");
print("FALLOS: " + fallos + "\n");
