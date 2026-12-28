// Pulsa todos los botones de la página de pruebas del zip de depuración con un
// juego de mentira: que ninguno falle, que el dinero y el renombre no pasen por
// las funciones que dan logros, que una pieza sin nombre o sin icono no llegue
// al inventario (cerró el juego el 28/12) y que la batería escriba cada grupo.
//
// Uso: ROSETTA_DIR=<raiz_repo> STDLIB_DIR=<stdlib> sq.exe <esta sonda>
// Al final imprime "FALLOS: <n>".
dofile(getenv("ROSETTA_DIR") + "/es_pack/tools/sq_bootstrap.nut", true);

local fallos = 0, log = [], botones = {};
local comprueba = function (_que, _bien) {
    if (_bien) return;
    fallos++;
    print("  FALLO  " + _que + "\n");
};
::logInfo <- ::logWarning <- @(_t) log.push(_t);
::logError <- function (_t) { log.push(_t); fallos++; print("  FALLO  " + _t + "\n"); };
::updateAchievement <- function (...) { throw "logro"; };
::MSU <- {Class = {Mod = @(...) {ModSettings = {addPage = @(...) {
    addButtonSetting = @(_id, ...) {addCallback = function (_f) { botones[_id] <- _f; }}
}}}}};
::Hooks <- {hasMod = @(_id) true};
::Rosetta <- {translateTooltip = @(_t) _t, _ = @(_t) _t, translatePerk = @(_p) _p};
::BattleBrothersEs <- {};
::Legends <- {tooltip = @(_t, _con) _t};
::Math <- {rand = @(_a, _b) _a};
::Stronghold <- {GeneralSettings = {PriceMult = 1000}, Misc = {RenownCost = 500}};

local cosa = null;
cosa = @(_nombre) {
    m = {Buildings = [], NameList = ["Hoja"], Name = "", Skills = []},
    getID = @() 7, getName = @() _nombre, getNameOnly = @() _nombre, getTypeID = @() "location.x",
    isItemType = @(_t) _nombre.find("named") != null, getIcon = @() "x.png", getDescription = @() "desc", getMotto = @() "lema", isHidden = @() false,
    getTooltip = @() [{id = 1, text = "línea\nde " + _nombre, children = [{text = "hija"}]}, {id = 2}],
    onAddedToStash = function (_id) {}, setContainer = function (_c) {},
    getSkills = @() {m = {Skills = [cosa("efecto")]}}, getSituations = @() [cosa("situación")],
    getAttachedLocations = @() [cosa("ubicación")], getUnits = @() [cosa("grupo")], getEffects = @() ["efecto"],
    getRequirements = @() [{Text = "requisito"}], getButtonText = @() "b", getUIText = @() "u", getTooltipText = @() "t"
};
local bolsa = [], dadas = 0;
::new <- function (_f) {
    if (_f == "scripts/items/rota") throw "rota";
    local ret = cosa(_f);
    if (_f == "scripts/items/named_sin_icono") ret.getIcon = @() "";
    if (_f == "scripts/items/named_sin_id") ret.getID = @() "";
    if (_f == "scripts/items/named_rota") throw "rota";
    return ret;
};
::IO <- {enumerateFiles = function (_d) {
    local ret = [_d + "una", _d + "rota"];
    if (_d == "scripts/items/") {
        ret.extend([_d + "named_sin_icono", _d + "named_sin_id", _d + "named_rota", _d + "armor/named/coraza"]);
        for (local i = 0; i < 40; i++) ret.push(_d + "named_" + i);
    }
    return ret;
}};
local bro = cosa("Hans"), casa = {r = 50.0, getPlayerRelation = @() this.r, addPlayerRelation = function (_n, _t) { this.r += _n; }};
bro.m.PerkPoints <- 0;
local pueblo = cosa("Pueblo");
pueblo.m.Buildings = [null, cosa("Taberna")];
::World <- {
    Assets = {m = {Money = 0, BusinessReputation = 0}, getStash = @() {hasEmptySlot = @() bolsa.len() < 30, add = @(_i) bolsa.push(_i)}},
    State = {updateTopbarAssets = function () {}},
    getPlayerRoster = @() {getSize = @() 1, getAll = @() [bro]},
    FactionManager = {getFactionsOfType = @(_t) [casa], getFactions = @() [null, cosa("Casa")]},
    EntityManager = {getSettlements = @() [pueblo], getLocations = @() [cosa("Ruinas")]},
    Crafting = {m = {Blueprints = [cosa("Receta")]}}, Retinue = {m = {Followers = [cosa("Cocinero")]}},
    Ambitions = {m = {Ambitions = [cosa("Ambición")]}}
};
::Const <- {FactionType = {NobleHouse = 1}, Perks = {PerkDefObjects = [null, {ID = "perk.x", Name = "Ventaja", Tooltip = "texto"}]},
    Items = {ItemType = {Named = 1}},
    ScenarioManager = {getScenariosForUI = @() [{ID = "o", Name = "Origen", Description = "d"}]}};
::TooltipScreen <- {m = {TooltipEvents = {
    onQueryUIPerkTooltipData = @(_e, _p) [{text = "ventaja"}], onQueryStatusEffectTooltipData = @(_e, _s) [{text = "efecto"}]
}}};

dofile(getenv("ROSETTA_DIR") + "/es_pack/depuracion/mod_battle_brothers_es_depuracion/pruebas.nut", true);

botones.Preparar();
comprueba("dinero y renombre", ::World.Assets.m.Money > 0 && ::World.Assets.m.BusinessReputation > 0);
comprueba("los logros quedan anulados", ::updateAchievement("x", 1, 1) == null);
comprueba("llegan veinte piezas (" + bolsa.len() + ")", bolsa.len() == 20);
foreach (p in bolsa) {
    comprueba("pieza sin icono o sin id en el inventario", p.getIcon() != "" && p.getID() != "");
    comprueba("armadura de una pieza con Legends", p.getName().find("items/armor/") == null);
}
botones.Piezas();
comprueba("no se pasa del inventario", bolsa.len() == 30);
botones.Casas();
comprueba("casas enemistadas", casa.r < 25.0);
botones.Casas();
comprueba("casas reconciliadas", casa.r > 25.0);
botones.Stronghold();
comprueba("Stronghold barato", ::Stronghold.GeneralSettings.PriceMult == 1 && ::Stronghold.Misc.RenownCost == 0);
log.clear();
botones.Bateria();
local grupos = 0;
foreach (l in log) {
    if (l.find("[es-bateria] ") == 0 && l.find(" bien, ") != null) {
        grupos++;
        local fallidos = l.find("objeto") != null ? "2 con fallo" : "0 con fallo";
        comprueba(l, l.find(fallidos) != null && l.find(": 0 bien") == null);
    }
    comprueba("salto de línea en el log", l.find("\n") == null);
}
comprueba("grupos recorridos: " + grupos, grupos == 11);
print("FALLOS: " + fallos + "\n");
