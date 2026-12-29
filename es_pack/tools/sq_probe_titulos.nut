// Comprueba contra el runtime real de Rosetta y el pack construido el caso 44
// de los hooks: los nombres que el juego compone con el título pegado
// (campeones de las tablas de aparición, jefe nómada, noble, y los valores de
// plantilla como %barbarianname%) salen con el título en castellano, y el
// nombre de un personaje común no se toca. Y el caso 41, el tipo de arma.
//
// Uso (lo lanza test_build_dist.py, que construye el pack en un temporal):
//   ROSETTA_DIR=<raiz_repo> STDLIB_DIR=<stdlib descomprimido>
//   SONDA_PACKS=<base_es.nut;ids_es.nut> sq.exe <esta sonda>
// Al final imprime "FALLOS: <n>".

local raiz = getenv("ROSETTA_DIR");
dofile(raiz + "/es_pack/tools/sq_bootstrap.nut", true);
foreach (p in split(getenv("SONDA_PACKS"), ";")) dofile(p, true);
::Rosetta.activate("es");

// Lo poco de Modern Hooks y del juego que toca el fichero de hooks al cargarse:
// cada enganche se guarda para llamarlo a mano y la cola corre en el acto.
local enganches = {}, arboles = {};
local modo = {
    require = function (...) {}
    hook = function (_src, _f) { enganches[_src] <- _f; }
    hookTree = function (_src, _f) { arboles[_src] <- _f; }
    queue = function (...) { vargv[vargv.len() - 1](); }
};
::Hooks <- {register = @(_id, _v, _n) modo, QueueBucket = {Late = 1}};
::buildTextFromTemplate <- function (_text, _vars) {
    foreach (v in _vars) _text = ::std.Str.replace(_text, "%" + v[0] + "%", v[1]);
    return _text;
};
::Const <- {Strings = {
    NomadChampionTitles = ["the Desert Raider", "the Traders' Bane"],
    NobleTitles = ["Count", "Baron"],
    BarbarianTitles = ["the Butcher"]
}};
dofile(raiz + "/es_pack/src/mod_battle_brothers_es/piezas.nut", true);
dofile(raiz + "/es_pack/src/scripts/!mods_preload/mod_battle_brothers_es_hooks.nut", true);

local fallos = 0;
local function iguales( _titulo, _obtenido, _esperado ) {
    local ok = _obtenido == _esperado;
    if (!ok) fallos++;
    print((ok ? "  ok     " : "  FALLO  ") + _titulo + (ok ? "" : "\n           obtenido: \""
          + _obtenido + "\"\n           esperado: \"" + _esperado + "\"") + "\n");
}
local function entidad( _nombre ) {
    return {m = {Name = _nombre}, getNameOnly = function () { return this.m.Name; },
            setName = function ( _v ) { this.m.Name = _v; }};
}
local q = {};
q.setdelegate({_set = function ( _k, _v ) { this.rawset(_k, _v); }});
enganches["scripts/entity/tactical/tactical_entity_manager"](q);
// El setupEntity del juego: le pasa al personaje el nombre de su tropa.
local setup = q.setupEntity(function ( _e, _t ) { if ("Name" in _t && _t.Name != "") _e.setName(_t.Name); });

local titulo = ::Rosetta._("the Desert Raider");
iguales("el título tiene par", titulo != "the Desert Raider", true);
local e = entidad("x");
setup(e, {Name = "Mukhtar the Desert Raider"});
iguales("campeón de tropa, título detrás", e.m.Name, "Mukhtar " + titulo);
e = entidad("Count Hans");
setup(e, {Name = ""});
iguales("noble, título delante", e.m.Name, ::Rosetta._("Count") + " Hans");
e = entidad("Brigand Raider");
setup(e, {Name = ""});
iguales("personaje común sin tocar", e.m.Name, "Brigand Raider");
e = entidad("x");
setup(e, {Name = "Brigand Raider"});
iguales("nombre de tropa suelto con par", e.m.Name, ::Rosetta._("Brigand Raider"));
iguales("título con apóstrofo", ::BattleBrothersEs.traduceTitulo("Ali the Traders' Bane"), "Ali " + ::Rosetta._("the Traders' Bane"));
iguales("plantilla con %barbarianname%",
    ::buildTextFromTemplate("%barbarianname%", [["barbarianname", "Grimbold the Butcher"]]),
    "Grimbold " + ::Rosetta._("the Butcher"));

// Caso 41: la fila del tipo de arma, tal como la deja m.Categories.
q = {};
q.setdelegate({_set = function ( _k, _v ) { this.rawset(_k, _v); }});
arboles["scripts/items/weapons/weapon"](q);
local function tipo( _c ) {
    local o = {m = {Categories = _c}, ficha = q.getTooltip(@() [{id = 1, text = "Daño"}, {id = 64, text = _c}])};
    return o.ficha()[1].text;
}
iguales("un tipo", tipo("Polearm, Two-Handed"), "Arma de asta, Dos manos");
iguales("tipos sumados y repetidos", tipo("Staff/Staff/Polearm, Two-Handed"), "Bastón/Arma de asta, Dos manos");
iguales("como lo escribe Fantasy Brothers", tipo("Dagger/Throwing, One-Handed"), "Daga/Arma arrojadiza, Una mano");
iguales("sin tipo, las armas de los gólems", tipo("Two-Handed"), "Dos manos");
iguales("un tipo que no conocemos se deja entero", tipo("Laser, Two-Handed"), "Laser, Two-Handed");
print("FALLOS: " + fallos + "\n");
