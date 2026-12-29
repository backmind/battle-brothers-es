// Comprueba el enganche con Legends (src/mod_battle_brothers_es/legends.nut)
// contra el código real de Legends, sin arrancar el juego.
//
// Carga el z_legends_language.nut de la fuente fijada (es_pack/legends/), una
// tabla de títulos generada por tools/titulos.py y el enganche, y mira dos
// cosas: que extendVarsWithPronouns rellena los tokens castellanos con la forma
// de cada género (mayúsculas incluidas, que Legends pone byte a byte), y que
// los getters de título y nombre pasan a femenino solo a las mujeres.
//
// Uso (lo lanza test_build_dist.py, que genera la tabla):
//   ROSETTA_DIR=<raiz_repo> LEGENDS_DIR=<fuente de Legends> TITULOS_NUT=<tabla> \
//     sq.exe es_pack/tools/sq_probe_legends.nut
// Al final imprime "FALLOS: <n>".

local raiz = getenv("ROSETTA_DIR");
::probe <- {fallos = 0, hook = null};

// Lo poco del juego y de los mods que tocan los dos ficheros.
::Const <- {};
// El enganche también envuelve ::Legends.tooltip y engancha las armaduras por
// capas; aquí solo se mira el hook del actor (los textos, en sq_probe_legends_textos.nut).
::Legends <- {S = {isNull = @(_x) _x == null}, tooltip = @(_t, ...) _t};
::probe.hooks <- {};
local enganche = function (_src, _f) {
    if (_src == "scripts/entity/tactical/actor") ::probe.hook = _f;
    if (!(_src in ::probe.hooks)) ::probe.hooks[_src] <- [];
    ::probe.hooks[_src].push(_f);
};
// La versión de Legends, como la compara MH (aquí, un entero por tramo).
local version = @(_v) split(_v, ".").reduce(@(a, b) a.tointeger() * 1000 + b.tointeger());
::Hooks <- {getMod = @(_id) {hookTree = enganche, hook = enganche, getVersion = @() version("20.0.13")},
            SQClass = {ModVersion = version}};
::mods_hookNewObject <- @(_src, _f) null;
::mods_hookNewObjectOnce <- @(_src, _f) null;
::mods_hookBaseClass <- @(_src, _f) null;
::mods_hookExactClass <- @(_src, _f) null;
local tr = {["the Brave"] = "el Valiente", ["the Old Wolf"] = "el Viejo Lobo",
            ["the White"] = "el Blanco",
            ["the Shieldmaiden"] = "la Escudera", Crafting = "Fabricación", Cooking = "Cocina"};
::Rosetta <- {_ = @(_s, _id = null) _s in tr ? tr[_s] : _s};

dofile(getenv("LEGENDS_DIR") + "/mod_legends/config/z_legends_language.nut", true);
dofile(getenv("TITULOS_NUT"), true);
dofile(raiz + "/es_pack/src/mod_battle_brothers_es/piezas.nut", true);
dofile(raiz + "/es_pack/src/mod_battle_brothers_es/legends.nut", true);

function comprueba( _titulo, _obtenido, _esperado ) {
    local ok = _obtenido == _esperado;
    if (!ok) ::probe.fallos++;
    print((ok ? "  ok     " : "  FALLO  ") + _titulo + ": \"" + _obtenido + "\""
          + (ok ? "" : ", esperado \"" + _esperado + "\"") + "\n");
}

print("=== tokens de género, con sufijo de personaje ===\n");
local esperado = {
    o = ["o", "o", "a"], el = ["él", "él", "ella"], lo = ["lo", "lo", "la"],
    Lo = ["Lo", "Lo", "La"], un = ["un", "un", "una"], Un = ["Un", "Un", "Una"],
    hombre = ["hombre", "hombre", "mujer"], Hombre = ["Hombre", "Hombre", "Mujer"],
    art = ["el", "el", "la"], Art = ["El", "El", "La"], del = ["del", "del", "de la"],
    Del = ["Del", "Del", "De la"], al = ["al", "al", "a la"], Al = ["Al", "Al", "A la"],
    ese = ["ese", "ese", "esa"], Ese = ["Ese", "Ese", "Esa"], they = ["they", "he", "she"]
};
// Legends 20 trae %partner% (la pareja del personaje: el hombre tiene esposa) y
// %viscount%; el pack añade sus equivalentes castellanos.
if ("partner" in ::Const.LegendMod.PronounTable) {
    esperado.pareja <- ["pareja", "esposa", "esposo"];
    esperado.Pareja <- ["Pareja", "Esposa", "Esposo"];
    esperado.vizconde <- ["vizconde", "vizconde", "vizcondesa"];
    esperado.Vizconde <- ["Vizconde", "Vizconde", "Vizcondesa"];
}
foreach (genero in [-1, 0, 1]) {
    local vars = [];
    ::Const.LegendMod.extendVarsWithPronouns(vars, genero, "bro");
    local t = {};
    foreach (v in vars) t[v[0]] <- v[1];
    foreach (clave, formas in esperado) {
        local k = clave + "_bro";
        comprueba(k + " (género " + genero + ")", k in t ? t[k] : "<sin token>", formas[genero + 1]);
    }
}

print("=== títulos ===\n");
// Como el q de Modern Hooks, admite asignar con = un getter que no existía.
local q = {};
q.setdelegate({_set = function (_k, _v) { this.rawset(_k, _v); }});
::probe.hook(q);
local getTitle = q.getTitle(function () { return ::Rosetta._(this.m.Title); });
local getName = q.getName(function () {
    return this.m.Title == "" ? ::Rosetta._(this.m.Name)
        : ::Rosetta._(this.m.Name) + " " + ::Rosetta._(this.m.Title);
});
local function actor( _nombre, _titulo, _genero ) {
    return {m = {Name = _nombre, Title = _titulo}, g = _genero, getGender = function () { return g; }};
}
foreach (caso in [
    ["mujer", actor("Ana", "the Brave", 1), "la Valiente", "Ana la Valiente"],
    ["mujer, título de varias palabras", actor("Ana", "the Old Wolf", 1), "la Vieja Loba", "Ana la Vieja Loba"],
    ["vidente", actor("Ana", "the White", 1), "la Blanca", "Ana la Blanca"],
    ["hombre", actor("Hans", "the Brave", 0), "el Valiente", "Hans el Valiente"],
    ["sin género (neutro)", actor("Hans", "the Brave", -1), "el Valiente", "Hans el Valiente"],
    ["mujer con título ya femenino", actor("Ana", "the Shieldmaiden", 1), "la Escudera", "Ana la Escudera"],
    ["mujer sin título", actor("Ana", "", 1), "", "Ana"],
]) {
    comprueba("getTitle, " + caso[0], getTitle.call(caso[1]), caso[2]);
    comprueba("getName, " + caso[0], getName.call(caso[1]), caso[3]);
}

print("=== título de la tienda de fabricación ===\n");
// El JS de Legends decide sus filtros por el título inglés: viaja en TitleEn.
local fabricacion = "scripts/ui/screens/world/modules/camp_screen/camp_crafting_dialog_module";
local qf = {};
qf.setdelegate({_set = function (_k, _v) { this.rawset(_k, _v); }});
foreach (f in (fabricacion in ::probe.hooks ? ::probe.hooks[fabricacion] : [])) f(qf);
if ("queryLoad" in qf) {
    local datos = qf.queryLoad(@() {Title = "Crafting", SubTitle = "Crafting"})();
    comprueba("Title", datos.Title, "Fabricación");
    comprueba("TitleEn", "TitleEn" in datos ? datos.TitleEn : "<sin TitleEn>", "Crafting");
}
else comprueba("queryLoad enganchado", "no", "sí");

print("=== título de la cocina del campamento (Legends 20) ===\n");
local cocina = "scripts/ui/screens/world/modules/camp_screen/camp_kitchen_dialog_module";
local qk = {};
qk.setdelegate({_set = function (_k, _v) { this.rawset(_k, _v); }});
foreach (f in (cocina in ::probe.hooks ? ::probe.hooks[cocina] : [])) f(qk);
if ("queryLoad" in qk) {
    local datos = qk.queryLoad(@() {Title = "Cooking", SubTitle = "Cook food while encamped."})();
    comprueba("Title de la cocina", datos.Title, "Cocina");
}
else comprueba("queryLoad de la cocina enganchado", "no", "sí");

print("=== clases de Legends 19 que la 20 quitó ===\n");
// Engancharlas con la 20 deja «was never proceessed for hooks» en el log de MH.
local CB = "scripts/entity/world/camp/buildings/";
comprueba("sin enganche a perk_legend_adaptive", "scripts/skills/perks/perk_legend_adaptive" in ::probe.hooks, false);
comprueba("sin enganche a hunter_building", CB + "hunter_building" in ::probe.hooks, false);
comprueba("con enganche a gatherer_building", CB + "gatherer_building" in ::probe.hooks, true);

print("FALLOS: " + ::probe.fallos + "\n");
