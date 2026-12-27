// Comprueba contra el runtime real de Rosetta y los packs construidos que lo que
// Fantasy Brothers compone en partida sale en castellano: la descripción de un
// recluta de Fantasy Town (dos fragmentos pegados que pasan por
// buildTextFromTemplate, el caso de fantasybro.nut), la facción del pueblo
// (nombre, lema y descripción, que se traducen al pintarse) y las coletillas de
// los nombres tácticos.
//
// Uso (lo lanza test_build_dist.py, que construye los packs en un temporal):
//   ROSETTA_DIR=<raiz_repo> STDLIB_DIR=<stdlib descomprimido>
//   SONDA_PACKS=<base_es.nut;ids_es.nut;mod_fantasybro_es.nut>
//   SONDA_ORDEN=<ordenaReglas del preload, en un .nut> sq.exe <esta sonda>
// Al final imprime "FALLOS: <n>".

local raiz = getenv("ROSETTA_DIR");
dofile(raiz + "/es_pack/tools/sq_bootstrap.nut", true);
foreach (p in split(getenv("SONDA_PACKS"), ";")) dofile(p, true);
::BattleBrothersEs <- {Hechos = {}};
dofile(getenv("SONDA_ORDEN"), true);
::BattleBrothersEs.ordenaReglas();
::Rosetta.activate("es");
local Str = ::std.Str;
local strs = ::Rosetta.maps.es.strs;
::probe <- {fallos = 0};

local function esc( _s ) {
    return Str.replace(Str.replace(_s, "\n", "\\n"), "\t", "\\t");
}
local function igual( _titulo, _obtenido, _esperado ) {
    local ok = _obtenido == _esperado;
    if (!ok) ::probe.fallos++;
    print((ok ? "  ok     " : "  FALLO  ") + _titulo + (ok ? "" : "\n           obtenido: \""
          + esc("" + _obtenido) + "\"\n           esperado: \"" + esc("" + _esperado) + "\"") + "\n");
}
local function traducido( _titulo, _en ) {
    local es = ::Rosetta.translate(_en);
    local ok = es != _en;
    if (!ok) ::probe.fallos++;
    print((ok ? "  ok     " : "  FALLO  ") + _titulo + (ok ? " -> " + esc(es) : " sigue en inglés: \"" + esc(_en) + "\"") + "\n");
    return es;
}

// La plantilla del juego, y encima el wrapper del runtime, como en partida.
local function plantilla( _text, _vars ) {
    foreach (v in _vars) _text = Str.replace(_text, "%" + v[0] + "%", "" + v[1]);
    return _text;
}
::buildTextFromTemplate <- @(_text, _vars) plantilla(::Rosetta._(_text), _vars);
local delRuntime = ::buildTextFromTemplate;
// Modern Hooks: se guarda el enganche para aplicarlo a mano a una clase falsa.
local enganches = {};
::Hooks.getMod <- @(_id) {hook = function ( _src, _f ) { enganches[_src] <- _f; }
                          hookTree = function ( _src, _f ) { enganches[_src] <- _f; }};
::Hooks.hasMod <- @(_id) _id == "mod_legends";
dofile(raiz + "/es_pack/src/mod_battle_brothers_es/fantasybro.nut", true);
igual("fantasybro.nut envuelve ::buildTextFromTemplate", ::buildTextFromTemplate != delRuntime, true);

print("=== recluta de Fantasy Town (xxfantasytown.nut, oneG + twoG) ===\n");
local uno = "%nam% is a local %job% born and raised right here in Fantasy Town.";
local dos = " His past is shrouded in mystery. He simply waits for an employer while silently tending to his gear.";
local unoEs = traducido("primer fragmento", uno);
local dosEs = traducido("segundo fragmento", dos);
igual("el segundo fragmento empieza por espacio", dosEs.slice(0, 1), " ");
local vars = [["nam", "Hans"], ["job", "Farmhand"], ["hom", "Bremen"], ["nmy", "House Ulmen"]];
local hecho = ::buildTextFromTemplate(uno + dos, vars);
igual("la plantilla pegada sale de sus dos fragmentos", hecho, plantilla(unoEs + dosEs, vars));
igual("y queda apuntada como hecha", (unoEs + dosEs) in ::BattleBrothersEs.Hechos, true);
igual("una plantilla con par entero no se toca",
      ::buildTextFromTemplate(uno, vars), plantilla(unoEs, vars));
local suelta = "Nothing here. Nothing there.";
igual("sin par en los fragmentos, sigue igual", ::buildTextFromTemplate(suelta, []), suelta);

print("=== facción de Fantasy Town (asset_manager.update) ===\n");
traducido("nombre", "Fantasy Town");
traducido("descripción", "A neutral large city with various races and abhuman coexist. This place, which is not ruled by Nobles, is a place where mysterious and dangerous people gather for their own purposes.");
foreach (lema in ["\"Deeper than Blood, Harder than Steel\"", "\"One Will, Many Origins\"", "\"Many Roots, One Tree\""])
    traducido("lema " + lema, lema);

print("=== botones que chocan con el base (event.getUIButtons) ===\n");
igual("engancha scripts/events/event", "scripts/events/event" in enganches, true);
local q = {getUIButtons = null, getUIList = null};
enganches["scripts/events/event"](q);
local function botonesDe( _id, _textos ) {
    local evento = {m = {ID = _id}};
    local original = function () { return _textos.map(@(_t) {id = 0, text = ::Rosetta.translate(_t)}); };
    return q.getUIButtons(original).bindenv(evento)().map(@(_b) _b.text);
}
igual("«Good» tras leer un libro", botonesDe("event.xxzzskillbook_event", ["Good"])[0], "Bien");
local pergamino = botonesDe("event.xxzzuscroll_event", ["Armor", "Helmet"]);
igual("«Armor» en el pergamino", pergamino[0], "Armadura");
igual("«Helmet» en el pergamino, el del base", pergamino[1], ::Rosetta.translate("Helmet"));
igual("fuera de los eventos del mod, el par del base",
      botonesDe("event.other_event", ["Good"])[0], ::Rosetta.translate("Good"));

print("=== el pasado Vigilante (fantasy_monster_encounter_12_event) ===\n");
local a = {getTitle = null, getName = null};
enganches["scripts/entity/tactical/actor"](a);
// Debajo, los getters de Rosetta (rosetta/hooks.nut).
local getTitle = a.getTitle(function () { return ::Rosetta._(this.m.Title); });
local getName = a.getName(function () { return ::Rosetta._(this.m.Name) + " " + ::Rosetta._(this.m.Title); });
strs["Vigilant"] <- "Vigilante";  // el par de Legends, que esta sonda no carga
local function hermano( _nombre, _titulo, _genero, _marca ) {
    return {m = {Name = _nombre, Title = _titulo}, getGender = @() _genero,
            getFlags = @() {has = @(_f) _marca && _f == "PastDone"}};
}
foreach (caso in [
    ["hombre", hermano("Hans", "Vigilante", 0, true), "Justiciero"],
    ["mujer", hermano("Ana", "Vigilante", 1, true), "Justiciera"],
    ["sin la marca del evento", hermano("Hans", "Vigilante", 0, false), "Vigilante"],
    ["«Vigilant», con la marca", hermano("Hans", "Vigilant", 0, true), "Vigilante"],
    ["otro pasado", hermano("Hans", "Orphan", 0, true), "Huérfano"],
]) {
    local en = caso[1].m.Title;
    igual("título, " + caso[0], getTitle.call(caso[1]), caso[2]);
    igual("nombre, " + caso[0], getName.call(caso[1]), caso[1].m.Name + " " + caso[2]);
    igual("lo guardado no cambia, " + caso[0], caso[1].m.Title, en);
}
local function lineaDe( _id, _bro, _texto ) {
    local evento = {m = {ID = _id, HedgeKnight1 = _bro}};
    local original = @() [{title = "", items = [{id = 10, text = ::Rosetta._(_texto)}]}];
    return q.getUIList(original).bindenv(evento)()[0].items[0].text;
}
local DOCE = "event.fantasy_monster_encounter_12_event";
igual("lista, hombre", lineaDe(DOCE, hermano("Hans", "", 0, true), "Hans was a Vigilante"), "Hans era un Justiciero");
igual("lista, mujer", lineaDe(DOCE, hermano("Ana", "", 1, true), "Ana was a Vigilante"), "Ana era una Justiciera");
igual("lista, otro pasado", lineaDe(DOCE, hermano("Hans", "", 0, true), "Hans was a Orphan"), "Hans era un Huérfano");
igual("lista, otro evento", lineaDe("event.other", null, "Hans was a Vigilante"), "Hans was a Vigilante");
igual("«Vigilante» sigue sin par", "Vigilante" in strs, false);

print("=== coletillas de nombres tácticos ===\n");
igual("(Rage), xxmob_goblin", ::Rosetta.translate("Goblin Ambusher (Rage)"),
      ::Rosetta.translate("Goblin Ambusher") + " (furia)");
igual("(Tamed), xxmob_orchunter", ::Rosetta.translate("Direwolf (Tamed)"),
      ::Rosetta.translate("Direwolf") + " (domado)");
igual("-Mimic, xxmob_clone", ::Rosetta.translate("Hans-Mimic"), "Hans-Imitador");
igual("el Que no Muere, xxmob_necromancer", ::Rosetta.translate("Wiederganger the Undying"),
      "Wiederganger el Que no Muere");

print("=== final de campaña (fantasy_monster_encounter_2_event) ===\n");
local fin = {show = null};
enganches["scripts/ui/screens/world/world_game_finish_screen"](fin);
local mostrar = fin.show(@(_data) _data);
foreach (en in ["Founding King", "Dread Lord", "Great Hero", "Eternal Legend"]) {
    local d = mostrar({Score = "12 Points", Text = "Epílogo.\n\n[color=#bfbfbf]- The tale of the '" + ::buildTextFromTemplate(en, []) + "' -[/color]"});
    igual("última línea, " + en, d.Text, "Epílogo.\n\n[color=#bfbfbf]- La historia de «" + ::Rosetta._(en) + "» -[/color]");
    igual("con su título en castellano, " + en, ::Rosetta._(en) != en, true);
    igual("puntuación, " + en, d.Score, "12 Puntos");
}
igual("la pantalla del juego base queda igual", mostrar({Text = "Epílogo.", Score = "3 puntos"}).Text, "Epílogo.");

print("=== porcentaje dentro de color (ai_ddebuff_effect) ===\n");
// Squirrel imprime 7 * 0.01 * 100 como «7»; el % va dentro de la captura :val_tag.
local pct = 7 * 0.01 * 100 + "%";
igual("daño recibido", ::Rosetta.translate("[color=#8f1e1e]" + pct + "[/color] More Damage Taken"),
      "[color=#8f1e1e]7%[/color] más de daño recibido");
print("FALLOS: " + ::probe.fallos + "\n");
