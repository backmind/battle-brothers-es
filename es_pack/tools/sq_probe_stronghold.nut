// Checks against the real Rosetta runtime and the built packs that the
// sentences Stronghold composes at run time come out in Spanish: the text of
// the intro event (welcome, requirements with coloredText(), port and closing,
// which arrive together in a single string), the name of the base (company +
// "'s " + level) and the patterns that receive a level, a quality or a
// direction. Each sentence is built here the way the mod's source builds it.
//
// Usage (run by test_build_dist.py, which builds the packs in a temporary
// folder):
//   ROSETTA_DIR=<repo root> STDLIB_DIR=<unzipped stdlib>
//   SONDA_PACKS=<base_es.nut;ids_es.nut;mod_stronghold_es.nut>
//   SONDA_ORDEN=<ordenaReglas from the preload, in a .nut> sq.exe <this probe>
// At the end it prints "FALLOS: <n>".

local raiz = getenv("ROSETTA_DIR");
dofile(raiz + "/es_pack/tools/sq_bootstrap.nut", true);
foreach (p in split(getenv("SONDA_PACKS"), ";")) dofile(p, true);
// Like the preload: the greedy rules, at the end of their key.
::BattleBrothersEs <- {};
dofile(getenv("SONDA_ORDEN"), true);
dofile(raiz + "/es_pack/src/mod_battle_brothers_es/piezas.nut", true);
::BattleBrothersEs.ordenaReglas();
::Rosetta.activate("es");
local Str = ::std.Str;
::probe <- {fallos = 0};

local function esc( _s ) {
    return Str.replace(Str.replace(_s, "\n", "\\n"), "\t", "\\t");
}
local function comprueba( _titulo, _en, _esperado ) {
    local obtenido = ::Rosetta.translate(_en);
    local ok = obtenido == _esperado;
    if (!ok) ::probe.fallos++;
    print((ok ? "  ok     " : "  FALLO  ") + _titulo + (ok ? "" : "\n           obtenido: \""
          + esc(obtenido) + "\"\n           esperado: \"" + esc(_esperado) + "\"") + "\n");
}
local function iguales( _titulo, _obtenido, _esperado ) {
    local ok = _obtenido == _esperado;
    if (!ok) ::probe.fallos++;
    print((ok ? "  ok     " : "  FALLO  ") + _titulo + (ok ? "" : "\n           obtenido: \""
          + _obtenido + "\"\n           esperado: \"" + _esperado + "\"") + "\n");
}

// src/mod_battle_brothers_es/stronghold.nut, with the little of Modern Hooks,
// MSU and Stronghold that it touches. Each hook is stored and called by hand
// with a fake original, as in sq_probe_legends_textos.nut. It is loaded before
// the sentences because it sets the Rosetta wrapper that turns the <x:m> slots
// to lowercase (the base level inside a sentence).
local enganches = {};
if (!("Hooks" in getroottable())) ::Hooks <- {};
::Hooks.getMod <- @(_id) {hook = function ( _src, _f ) { enganches[_src] <- _f; }};
class Panel {
    ID = null;
    Name = null;
    constructor( _id, _nombre ) { ID = _id; Name = _nombre; }
    function getUIData( _flags = [] ) {
        return {name = ::Rosetta.translate(this.Name), pages = [{settings = [
            {name = ::Rosetta.translate("Collector")}, {name = ::Rosetta.translate("Price")}]}]};
    }
}
::MSU <- {Class = {SettingsPanel = Panel}};
// The definitions that the screen sends to the JS, which stronghold.nut
// translates in place when it loads. animos stands in for
// ::Const.MoodStateName.
local animos = ["Content", "Angry"];
local validez = @(_town) true;
::Stronghold <- {ID = "mod_stronghold",
    Buildings = {Crowd = {Name = "Recruits", ID = "building.crowd", Path = "crowd_building",
        Requirements = [{Text = "Be connected to other settlements via road.", IsValid = validez}]}},
    Locations = {Troop_Quarters = {Name = "Troop Quarters", ID = "attached_location.troop_quarters",
        Path = "troop_quarters_location", Requirements = [], MoodStateNames = animos},
        Collector = {Name = "Collector", ID = "attached_location.collector",
            Description = "The collector gathers common and rare substances from plants and creatures for use in crafting."}},
    VisualsMap = {Luft_Basic = {ID = "Luft_Basic", Name = "Basic Camp", Author = "Luftwaffle"}}
};
dofile(raiz + "/es_pack/src/mod_battle_brothers_es/stronghold.nut", true);

// stronghold_intro_event.create, with the game's colors.
local verde = "#135213", rojo = "#8f1e1e";
local function coloredText( _text, _condition = true ) {
    return "[color=" + (_condition ? verde : rojo) + "]" + _text + "[/color]";
}
local desbloqueo = "You can construct up to two settlement buildings.\nYou can construct up to four locations, granting various advantages such as storing brothers and items.\nYou will be able to upgrade your base, unlocking more features.";
local function intro( _valido, _costa ) {
    local name = "Outpost";
    local t = "Welcome to Stronghold. Here you can see what you need to build your base. You will start with a small " + name + ", which can later be upgraded to unlock more features.";
    t += format("\n\nBuilding a %s requires: ", name);
    t += coloredText(format("\n-Having at least %s renown (currently: %s).", "1000", "2500"), true)
        + coloredText(format("\n-Price: %s crowns.", "10000"), _valido)
        + coloredText("\n-Standing on an empty tile.", true)
        + coloredText("\n-Not having an active contract.", true);
    t += format("\n\n Building a %s will unlock these features: \n%s", name, desbloqueo);
    t += format("\n\n Also, you %s", _costa ? coloredText("you will be able to build a port here.")
        : coloredText("you won't be able to build a port here, as you're not close enough to the sea.", false));
    t += format("\n\n Once you've built the %s, click the large fortification in the background to open the management menu.", name);
    if (_valido) t += coloredText(format("\n\nYou can build a %s!", name)) + " Do you wish to proceed?";
    else t += coloredText("\n\nYou cannot build a " + name + "!", false) + " Return when you have fulfilled all the requirements.";
    return t;
}
local function introEs( _valido, _costa ) {
    local t = "Ha llegado la hora de fundar tu propia base. Aquí puedes ver lo que necesitas para construir tu base. Empezarás con un puesto avanzado pequeño, que más adelante podrás mejorar para desbloquear más funciones.";
    t += "\n\nConstruir un puesto avanzado requiere: ";
    t += "[color=" + verde + "]\n-Tener al menos 1000 de renombre (ahora: 2500).[/color]"
        + "[color=" + (_valido ? verde : rojo) + "]\n-Precio: 10000 coronas.[/color]"
        + "[color=" + verde + "]\n-Estar en una casilla vacía.[/color]"
        + "[color=" + verde + "]\n-No tener ningún contrato activo.[/color]";
    t += "\n\n Construir un puesto avanzado desbloqueará estas funciones: \n" + ::Rosetta.maps.es.strs[desbloqueo];
    t += "\n\n Además, " + (_costa ? "[color=" + verde + "]podrás construir un puerto aquí.[/color]"
        : "[color=" + rojo + "]no podrás construir un puerto aquí, porque no estás lo bastante cerca del mar.[/color]");
    t += "\n\n Cuando hayas construido el puesto avanzado, haz clic en la gran fortificación del fondo para abrir el menú de gestión.";
    if (_valido) t += "[color=" + verde + "]\n\n¡Puedes construir un puesto avanzado![/color] ¿Quieres continuar?";
    else t += "[color=" + rojo + "]\n\n¡No puedes construir un puesto avanzado![/color] Vuelve cuando cumplas todos los requisitos.";
    return t;
}

print("=== evento de entrada ===\n");
comprueba("se puede construir, en la costa", intro(true, true), introEs(true, true));
comprueba("no se puede construir, tierra adentro", intro(false, false), introEs(false, false));
comprueba("botón", "Yes, build a Outpost here", "Sí, construir aquí un puesto avanzado");

// stronghold_player_base.defineName: "' " if the company ends in s.
print("=== nombre de la base ===\n");
comprueba("'s + Fort", "Los Halcones Negros de Ivo's Fort", "Fuerte de Los Halcones Negros de Ivo");
comprueba("' + Stronghold", "Battle Brothers' Stronghold", "Bastión de Battle Brothers");
comprueba("'s + Outpost", "Ivo's Outpost", "Puesto avanzado de Ivo");
comprueba("'s + Castle", "Ivo's Castle", "Castillo de Ivo");

print("=== patrones con nivel, calidad o dirección ===\n");
comprueba("Your <size>", "Your Castle", "Tu castillo");
comprueba("Your <size>, con tilde", "Your Stronghold", "Tu bastión");
comprueba("Your <size>, sin traducción: no casa", "Your Lair", "Your Lair");
comprueba("Defend your <size>", "Defend your Fort", "Defender tu fuerte");
comprueba("Currently upgrading", "\n Currently upgrading to a Castle", "\n Mejora en curso: castillo");
comprueba("guardia", "Mercenary guards of Puesto avanzado de Ivo", "Guardia mercenaria de Puesto avanzado de Ivo");
comprueba("guardia con ordinal", "2nd Mercenary guards of Puesto avanzado de Ivo", "Segunda guardia mercenaria de Puesto avanzado de Ivo");
comprueba("caravana con ordinal", "3rd Caravan of Fuerte de Ivo", "Tercera caravana de Fuerte de Ivo");
comprueba("liberados con ordinal", "2nd Freed mercenaries", "Segundos mercenarios liberados");
comprueba("objetivo sin color", "Have at least 2,000 crowns", "Tener al menos 2000 coronas");
comprueba("mercenarios de la base","A band of mercenaries defending the Outpost.", "Una banda de mercenarios que defiende tu puesto avanzado.");
comprueba("victoria", "[img]gfx/ui/events/event_24.png[/img]You have defeated all the enemies. Your Fort is now secure.",
    "[img]gfx/ui/events/event_24.png[/img]Has derrotado a todos los enemigos. Tu fuerte ya está a salvo.");
comprueba("dirección", "[img]gfx/ui/events/event_10.png[/img]Your scouts have informed you that the enemies are imminent, hailing from the north",
    "[img]gfx/ui/events/event_10.png[/img]Tus exploradores te informan de que los enemigos están a punto de llegar, procedentes del norte");

// The pattern candidates of measure_coverage.py: sentences with real values.
print("=== candidatos de patrón ===\n");
foreach (caso in [
    ["Maximum amount of buildings for this base level: 2 / 4", "Número máximo de edificios para este nivel de base: 2 / 4"],
    ["Will be gone in 3 days.", "Desaparecerá en 3 días."],
    ["Defend against 2 more attacks.", "Resiste 2 ataques más."],
    ["Hunt down the noble caravan moving from Robledo to Herrera", "Da caza a la caravana noble que va de Robledo a Herrera"],
]) comprueba(caso[0], caso[0], caso[1]);
foreach (en in [
    "Pay [img]gfx/ui/tooltips/money.png[/img]150 to have it repaired",
    "[color=#135213]+5[/color] Hitpoints",
    "[color=#135213]+5[/color] Max Fatigue",
    "[color=#135213]+5[/color] Resolve",
]) {
    local es = ::Rosetta.translate(en), ok = es != en;
    if (!ok) ::probe.fallos++;
    print((ok ? "  ok     " : "  FALLO  ") + en + " -> " + es + "\n");
}

// stronghold_free_trainer_contract.nut is in cp1252: its dash is byte 0x97.
print("=== texto en cp1252 ===\n");
local cp1252 = "[img]gfx/ui/events/event_135.png[/img]{Under thunderous cheers by the northmen, your champions are cut down by the Lord of War and his chosen. The old swordmaster sneers: he knew this would happen. You leave the Fields of War, having achieved nothing \x97 aside from losing some of your best men.}";
local ok = cp1252 in ::Rosetta.maps.es.strs;
if (!ok) ::probe.fallos++;
print((ok ? "  ok     " : "  FALLO  ") + "la clave lleva el byte 0x97\n");

print("=== enganche (stronghold.nut) ===\n");
iguales("pestaña de MSU del mod: Stronghold", Panel("mod_stronghold", "Stronghold").getUIData().name, "Stronghold");
// The two literals it shares with Legends, whose corpus is also loaded here.
iguales("Legends: el rasgo Collector", ::Rosetta.translate("Collector"), "Coleccionista");
iguales("Legends: la habilidad Incoming!", ::Rosetta.translate("Incoming!"), "¡A cubierto!");
iguales("ajustes: el edificio", Panel("mod_stronghold", "Stronghold").getUIData().pages[0].settings[0].name, "Recolector");
iguales("ajustes: los demás no se tocan", Panel("mod_stronghold", "Stronghold").getUIData().pages[0].settings[1].name, "Precio");
iguales("ajustes: otro mod no se toca", Panel("otro", "x").getUIData().pages[0].settings[0].name, "Coleccionista");
iguales("definición del edificio", ::Stronghold.Locations.Collector.Name, "Recolector");
{
    local c = {};
    c.setdelegate({_set = function ( _k, _v ) { this.rawset(_k, _v); }});
    enganches["scripts/entity/world/attached_location/collector_location"](c);
    foreach (f in ["getName", "getRealName"]) {
        iguales("edificio con Legends: " + f, c[f](@() ::Rosetta.translate("Collector"))(), "Recolector");
        iguales("edificio sin Legends: " + f, c[f](@() "Collector")(), "Recolector");
        iguales("edificio en ruinas: " + f, c[f](@() "Ruinas")(), "Ruinas");
    }
    c = {m = {Screens = []}};
    c.setdelegate({_set = function ( _k, _v ) { this.rawset(_k, _v); }});
    enganches["scripts/contracts/contracts/stronghold_defeat_assailant_contract"](c);
    c.createScreens(function () { this.m.Screens = [{ID = "Task"}, {ID = "a", Title = "Incoming!"}, {ID = "b", Title = "Failure!"}]; }).call(c);
    iguales("contrato: título del ataque", ::Rosetta.translate(c.m.Screens[1].Title), "¡Ahí vienen!");
    iguales("contrato: los demás no se tocan", c.m.Screens[2].Title, "Failure!");
}
iguales("otro panel sigue traducido", Panel("otro", "Stronghold").getUIData().name, "Bastión");

local q = {};
q.setdelegate({_set = function ( _k, _v ) { this.rawset(_k, _v); }});
enganches["scripts/ui/screens/tooltip/tooltip_events"](q);
local tooltip = q.onQueryUIElementTooltipData(function ( _e, _id, _o ) {
    return [{id = 1, type = "title", text = "Bastión"}, {id = 2, type = "description", text = "x"}];
});
iguales("título del botón de la comitiva", tooltip(null, "stronghold-retinue-button", null)[0].text, "Stronghold");
iguales("otro tooltip no se toca", tooltip(null, "otro-boton", null)[0].text, "Bastión");

local edificio = ::Stronghold.Buildings.Crowd, ubicacion = ::Stronghold.Locations.Troop_Quarters;
iguales("nombre de edificio", edificio.Name, "Reclutas");
iguales("el id no se traduce", edificio.ID, "building.crowd");
iguales("la ruta no se traduce", ubicacion.Path, "troop_quarters_location");
iguales("requisito", edificio.Requirements[0].Text, ::Rosetta.translate("Be connected to other settlements via road."));
iguales("la validez del requisito sigue", edificio.Requirements[0].IsValid, validez);
iguales("nombre de ubicación", ubicacion.Name, "Alojamiento de tropas");
iguales("lista de ánimos", ubicacion.MoodStateNames[0], ::Rosetta.translate("Content"));
iguales("la lista del juego sigue en inglés", animos[0], "Content");
iguales("aspecto: nombre", ::Stronghold.VisualsMap.Luft_Basic.Name, "Campamento básico");
iguales("aspecto: autor", ::Stronghold.VisualsMap.Luft_Basic.Author, "Luftwaffle");
class Modulo {
    m = null;
    constructor() { m = {ID = "MiscModule", Visto = null}; }
    function soyYo() { return this instanceof Modulo; }
    function guarda(_v) { this.m.Visto = _v; }
    function getUIData(_ret) {
        _ret.Factions <- [{Name = "Free City of Maknes", FactionName = "Free City of Maknes", Relation = "Friendly", ID = 3}];
        _ret.Gifts <- [{Name = "Amber Shards", ID = "misc.amber"}];
        return _ret;
    }
}
local modulo = Modulo();
local envuelto = ::BattleBrothersEs.envuelveModuloStronghold(modulo);
local datos = {};
envuelto.getUIData(datos);
iguales("varios: facción", datos.Factions[0].FactionName, ::Rosetta.translate("Free City of Maknes"));
iguales("varios: la facción tiene par", datos.Factions[0].FactionName != "Free City of Maknes", true);
iguales("varios: relación", datos.Factions[0].Relation, ::Rosetta.translate("Friendly"));
iguales("varios: el id no se toca", datos.Factions[0].ID, 3);
iguales("varios: regalo", datos.Gifts[0].Name, ::Rosetta.translate("Amber Shards"));
iguales("varios: reenvía con el módulo como this", envuelto.soyYo(), true);
envuelto.guarda("x");
iguales("varios: escribe en el módulo", modulo.m.Visto, "x");
iguales("varios: lee los campos del módulo", envuelto.m.ID, "MiscModule");
::BattleBrothersEs.aLatin1 <- @(_s) "cp1252:" + _s;
foreach (src in ["stronghold_player_base", "stronghold_hamlet"]) {
    local rotulo = {Text = "Puesto avanzado de Compañía"};
    q = {hasLabel = @(_l) _l == "name", getLabel = @(_l) rotulo};
    q.setdelegate({_set = function ( _k, _v ) { this.rawset(_k, _v); }});
    enganches["scripts/entity/world/settlements/" + src](q);
    q.updateTown(function () {}).call(q);
    iguales("rótulo en cp1252: " + src, rotulo.Text, "cp1252:Puesto avanzado de Compañía");
}
::World <- {Assets = {getName = @() "Los Halcones Negros"}};
q = {m = {Name = null}};
q.setdelegate({_set = function ( _k, _v ) { this.rawset(_k, _v); }});
enganches["scripts/entity/world/settlements/situations/stronghold_well_supplied_situation"](q);
q.m.Name = q.defineName(null)();
iguales("situación: nombre con la s", q.m.Name, "Comercio de Los Halcones Negros");
iguales("situación: alta", q.getAddedString(null).call(q, "Fuerte de Ivo"), "Fuerte de Ivo cuenta ahora con Comercio de Los Halcones Negros");
iguales("situación: alta, sin regla del base", ::Rosetta.translate("Fuerte de Ivo cuenta ahora con Comercio de Los Halcones Negros"), "Fuerte de Ivo cuenta ahora con Comercio de Los Halcones Negros");
iguales("situación: patrón de reserva", ::Rosetta.translate("The Ivo's boon"), "Comercio de Ivo");
q = {};
q.setdelegate({_set = function ( _k, _v ) { this.rawset(_k, _v); }});
enganches["scripts/factions/stronghold_player_faction"](q);
iguales("facción: sin «The»", q.getName(@() "The Los Halcones Negros")(), "Los Halcones Negros");
iguales("facción: otro nombre no se toca", q.getName(@() "The Ivo")(), "The Ivo");

local ok = ::Rosetta.translate("Content") != "Content" && ::Rosetta.translate("Be connected to other settlements via road.") != "Be connected to other settlements via road.";
if (!ok) ::probe.fallos++;
print((ok ? "  ok     " : "  FALLO  ") + "los textos de prueba tienen par\n");

print("FALLOS: " + ::probe.fallos + "\n");
