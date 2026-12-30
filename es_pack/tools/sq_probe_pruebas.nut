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
class Simple { titulo = null; constructor(_t) { this.titulo = _t; } function getUIData(_d) { return [{text = this.titulo}]; } }
class Propia { titulo = null; constructor(_t) { this.titulo = _t; } function getUIData(_d) { return [{text = this.titulo}]; } }
local ajuste = @(_id, _nombre) {getID = @() _id, getName = @() _nombre, getDescription = @() "para " + _id};
::MSU <- {
    System = {
        Tooltips = {Mods = {mod_x = {Concept = {Turno = Propia("Turno"), Dentro = {Otro = Simple("Otro")}}, Skill = Propia("no se pide"), Suelta = Simple("Suelta")}}},
        ModSettings = {getAllElementsAsArray = @() [ajuste("Uno", "Primero"), ajuste("raya", "raya")]}
    },
    Class = {BasicTooltip = Simple, Mod = @(...) {ModSettings = {addPage = @(...) {
    addButtonSetting = @(_id, ...) {addCallback = function (_f) { botones[_id] <- _f; }}
}}}}};
::Hooks <- {hasMod = @(_id) true};
::Rosetta <- {translateTooltip = @(_t) _t, _ = @(_t) _t == "Known" ? "Conocido" : _t, translatePerk = @(_p) _p};
::BattleBrothersEs <- {};
::Legends <- {tooltip = @(_t, _con) _t};
::DynamicPerks <- {PerkGroups = {getAll = @() {pg_a = {getID = @() "pg_a", getName = @() "Grupo", getTooltip = @() [{text = "ficha"}]}}}};
::Math <- {rand = @(_a, _b) _a};
::Stronghold <- {GeneralSettings = {PriceMult = 1000}, Misc = {RenownCost = 500}};

// Como en el juego, las funciones son heredadas: «"getTooltip" in objeto» da falso.
local cosa = null, historias = 0;
cosa = @(_nombre) {
    m = {Screens = [{ID = "A", Title = "Known", Text = "Pending & <b>", Options = [{Text = "Known"}, {Text = "Option"}]}], Buildings = [], NameList = ["Hoja"], Name = "", Skills = []},
    getID = @() 7, getName = @() _nombre, getNameOnly = @() _nombre, getTypeID = @() "location.x",
    isItemType = @(_t) _nombre.find("named") != null, getIcon = @() "x.png", getDescription = @() "desc", getMotto = @() "lema", isHidden = @() false,
    isType = @(_t) _nombre.find("una") != null, buildDescription = function () { historias++; }, getSuccessText = @() "s",
    getTooltip = @() [{id = 1, text = "línea\nde " + _nombre, children = [{text = "hija"}]}, {id = 2}],
    onAddedToStash = function (_id) {}, setContainer = function (_c) {},
    getSkills = @() {m = {Skills = [cosa("efecto")]}}, getSituations = @() [cosa("situación")],
    getAttachedLocations = @() [cosa("ubicación")], getUnits = @() [cosa("grupo")], getEffects = @() ["efecto"],
    getRequirements = @() [{Text = "requisito"}], getButtonText = @() "b", getUIText = @() "u", getTooltipText = @() "t"
};
local hereda = @(_o) {m = _o.m}.setdelegate(_o);
comprueba("el juego de mentira hereda", !("getTooltip" in hereda(cosa("x"))));
local bolsa = [], dadas = 0;
::new <- function (_f) {
    if (_f == "scripts/items/rota") throw "rota";
    local ret = cosa(_f);
    if (_f == "scripts/items/named_sin_icono") ret.getIcon = @() "";
    if (_f == "scripts/items/named_sin_id") ret.getID = @() "";
    if (_f == "scripts/items/named_rota") throw "rota";
    return hereda(ret);
};
::IO <- {enumerateFiles = function (_d) {
    if (_d == "scripts/encounters/") return null;  // la carpeta es de Legends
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
local arbol = [], menus = 1, espera = [], lanzados = [];
bro.getBackground <- @() {addPerk = @(_p, _fila) arbol.push(_p + "/" + _fila)};
::TimeUnit <- {Real = 1};
::Time <- {scheduleEvent = @(_u, _ms, _f, _dato) espera.push([_f, _dato])};
::World <- {
    Assets = {m = {Money = 0, BusinessReputation = 0}, getStash = @() {hasEmptySlot = @() bolsa.len() < 30, add = @(_i) bolsa.push(_i),
        getItemByID = function (_id) { foreach (i in bolsa) if (i.getID() == _id) return i; return null; }}},
    State = {updateTopbarAssets = function () {}, isNull = @() false, getMenuStack = @() {hasBacksteps = @() menus > 0},
        getEventScreen = @() {isVisible = @() false, isAnimating = @() false}},
    getPlayerRoster = @() {getSize = @() 1, getAll = @() [bro]},
    FactionManager = {getFactionsOfType = @(_t) [casa], getFactions = @() [null, cosa("Casa")]},
    EntityManager = {getSettlements = @() [pueblo], getLocations = @() [cosa("Ruinas")]},
    Crafting = {m = {Blueprints = [cosa("Receta")]}}, Retinue = {m = {Followers = [cosa("Cocinero")]}},
    Ambitions = {m = {Ambitions = [cosa("Ambición")]}}, Events = {m = {Events = [cosa("Evento")]}, fire = function (_id) { lanzados.push(_id); return true; }}
};
::Legends.Perk <- {SsuTakeAim = 33};
::Const <- {FactionType = {NobleHouse = 1}, Perks = {PerkDefObjects = [null, {ID = "perk.x", Name = "Ventaja", Tooltip = "texto"}]},
    Items = {ItemType = {Named = 1}}, SkillType = {Background = 1}, Strings = {Uno = "Known", Dos = {a = ["Known", "Loose"]}},
    ScenarioManager = {getScenariosForUI = @() [{ID = "o", Name = "Origen", Description = "d"}]}};
::TooltipScreen <- {m = {TooltipEvents = {
    onQueryUIPerkTooltipData = @(_e, _p) [{text = "ventaja"}], onQueryStatusEffectTooltipData = @(_e, _s) [{text = "efecto"}],
    onQueryUIElementTooltipData = @(_e, _id, _de) _id == "Name" ? null : [{text = "rótulo"}]
}}};

foreach (f in ["interfaz", "pruebas"]) dofile(getenv("ROSETTA_DIR") + "/es_pack/depuracion/mod_battle_brothers_es_depuracion/" + f + ".nut", true);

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
// Las capturas: con el inventario lleno no mete nada; con sitio, cada arma una
// vez, y el evento espera a que no quede ningún menú abierto.
botones.Capturas();
comprueba("capturas: no se pasa del inventario", bolsa.len() == 30);
bolsa.clear();
local nueva = ::new;
::new = function (_f) { local ret = nueva(_f); ret.getdelegate().getID = @() _f; return ret; };
botones.Capturas();
botones.Capturas();
::new = nueva;
comprueba("capturas: cuatro armas sin repetir (" + bolsa.len() + ")", bolsa.len() == 4);
comprueba("capturas: Apuntar en la primera fila", arbol.len() == 3 && arbol[0] == "33/0");
local pasa = function () { local ahora = clone espera; espera.clear(); foreach (e in ahora) e[0](e[1]); };
pasa();
comprueba("capturas: con un menú abierto espera, y solo la última pulsación", lanzados.len() == 0 && espera.len() == 1);
menus = 0;
pasa();
comprueba("capturas: en el mapa abre La Hoja una vez", lanzados.len() == 1 && lanzados[0] == "event.ssu_blade_scenario_intro" && espera.len() == 0);
log.clear();
botones.Bateria();
local grupos = 0;
foreach (l in log) {
    if (l.find("[es-bateria] ") == 0 && l.find(" con texto, ") != null) {
        grupos++;
        local fallidos = l.find("objeto") != null ? "2 con fallo" : "0 con fallo", encuentro = l.find("encuentro") != null;
        comprueba(l, l.find(fallidos) != null && (l.find(": 0 con texto") != null) == encuentro);
    }
    comprueba("salto de línea en el log", l.find("\n") == null);
}
comprueba("grupos recorridos: " + grupos, grupos == 20);
local dice = @(_linea) log.find(_linea) != null;
comprueba("una pieza famosa sortea cuatro nombres", dice("[es-bateria] objeto | scripts/items/named_0 | " + "scripts/items/named_0 | scripts/items/named_0 | scripts/items/named_0 | scripts/items/named_0 | scripts/items/named_0 | línea\\nde scripts/items/named_0 | hija"));
comprueba("de un evento, solo lo que no tiene traducción", dice("[es-bateria] evento | 7 | Pending &amp; &lt;b> | Option"));
comprueba("de las cadenas del juego, igual", dice("[es-bateria] cadenas | Dos | Loose") && dice("[es-bateria] cadenas: 1 con texto, 1 sin nada pendiente, 0 con fallo"));
comprueba("un rótulo sin ficha cuenta como vacío", dice("[es-bateria] interfaz: " + (::BattleBrothersEsInterfaz.len() - 1) + " con texto, 1 vacíos, 0 con fallo"));
comprueba("los trasfondos escriben su historia", historias == 1);
comprueba("conceptos, propios y simples", dice("[es-bateria] concepto | mod_x.Concept.Turno | Turno") && dice("[es-bateria] concepto | mod_x.Concept.Dentro.Otro | Otro")
    && dice("[es-bateria] concepto | mod_x.Suelta | Suelta") && !dice("[es-bateria] concepto | mod_x.Skill | no se pide"));
comprueba("los ajustes, sin repetir el id de una raya", dice("[es-bateria] ajuste | Uno | Primero | para Uno") && dice("[es-bateria] ajuste | raya | para raya"));
comprueba("las ventajas de Legends", dice("[es-bateria] ventaja | perk.x | Ventaja | texto"));
// PerkDefObjects es de Legends: sin él, las ventajas están en LookupMap.
delete ::Const.Perks.PerkDefObjects;
::Const.Perks.LookupMap <- {["perk.y"] = {ID = "perk.y", Name = "Otra", Tooltip = "texto"}};
log.clear();
botones.Bateria();
comprueba("las ventajas sin Legends", dice("[es-bateria] ventaja | perk.y | Otra | texto"));
print("FALLOS: " + fallos + "\n");
