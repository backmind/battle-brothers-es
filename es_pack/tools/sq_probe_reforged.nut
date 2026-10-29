// Comprueba contra el runtime real de Rosetta, los packs construidos y el
// código real de Nested Tooltips y de UPD los enganches de Reforged y sus
// dependencias (src/mod_battle_brothers_es/nested_tooltips.nut, upd.nut y
// reforged.nut), y que los pares a mano de las coletillas casan:
//
// - parseString traduce la cadena con los enlaces en claro y la codifica ya
//   traducida, también en una instancia creada antes del enganche;
// - los "[$ $|...]" salen con el nombre traducido;
// - UPD compone con las cabeceras en castellano y, al volver a incluir sus
//   ventajas vanilla, pasa cada trozo por el envoltorio de Rosetta;
// - con Reforged, "Reach Advantage" es el concepto y no la ventaja del base;
// - las descripciones de origen con la línea de Reforged y las coletillas de
//   tooltips (pelaje de lobo huargo, handgonne) salen enteras.
//
// Lo que no prueba: el orden de las colas en el juego, los hookTree de
// dynamic_perks.nut (necesitan Modern Hooks) ni reforged_es.js.
//
// Uso (lo lanza test_build_dist.py, que construye los packs en un temporal):
//   ROSETTA_DIR=<raiz_repo> STDLIB_DIR=<stdlib> NT_DIR=<fuente de Nested Tooltips>
//   UPD_DIR=<fuente de UPD> SONDA_PACKS=<packs separados por ;> sq.exe <esta sonda>
// Al final imprime "FALLOS: <n>".

local raiz = getenv("ROSETTA_DIR"), nt = getenv("NT_DIR") + "/", upd = getenv("UPD_DIR") + "/";
dofile(raiz + "/es_pack/tools/sq_bootstrap.nut", true);
foreach (p in split(getenv("SONDA_PACKS"), ";")) dofile(p, true);
::Rosetta.activate("es");
local src = raiz + "/es_pack/src/mod_battle_brothers_es/";
local Str = ::std.Str;
::probe <- {fallos = 0, upd = {}};

local function esc( _s ) {
    return Str.replace(Str.replace(_s, "\n", "\\n"), "\t", "\\t");
}
local function comprueba( _titulo, _obtenido, _esperado ) {
    local ok = _obtenido == _esperado;
    if (!ok) ::probe.fallos++;
    print((ok ? "  ok     " : "  FALLO  ") + _titulo + (ok ? "" : "\n           obtenido: \""
          + esc("" + _obtenido) + "\"\n           esperado: \"" + esc("" + _esperado) + "\"") + "\n");
}

// Pares de prueba para lo que el corpus aún no traduce (Reforged y UPD están
// pendientes de la traducción por lotes). Se cargan aparte, con su propio id.
::Rosetta.add({mod = {id = "sonda", version = "0"}, author = "sonda", lang = "es"}, [
    {en = "Gain [Resolve|Concept.Bravery] during your [turn|Concept.Turn].",
     es = "Gana [Resolución|Concept.Bravery] durante tu [turno|Concept.Turn]."}
    {en = "Don\'t slow down!", es = "¡No aflojes!"}
    {en = "Using the \'Wait\' command will no longer give you a penalty to Initiative in the next round.",
     es = "Usar la orden «Esperar» ya no te penaliza la Iniciativa en la ronda siguiente."}
]);

// ---------------------------------------------------------------- Nested Tooltips
// Lo justo de MSU para cargar tooltips_mod_addon.nut tal cual.
::MSU <- {
    ID = "mod_msu"
    Class = {}
    System = {Tooltips = {
        function hasKey( _mod, _key ) { return _mod == "mod_reforged"; }
    }}
};
::MSU.Class.TooltipsModAddon <- class {
    Mod = null
    constructor( _mod ) { this.Mod = _mod; }
    function getMod() { return this.Mod; }
};
dofile(nt + "msu/systems/tooltips/~nested_tooltips/tooltips_mod_addon.nut", true);
local clase = ::MSU.Class.TooltipsModAddon;
// El nombre dinámico real lee objetos del juego; aquí devuelve el campo crudo.
clase.__generateNestedTextFromObj <- function ( _field, _key, _extraData ) { return "Stunned"; };
local addon = clase({function getID() { return "mod_reforged"; }});
local parseOriginal = clase.parseString;
dofile(src + "nested_tooltips.nut", true);

comprueba("parseString traduce antes de codificar",
          addon.parseString("Gain [Resolve|Concept.Bravery] during your [turn|Concept.Turn]."),
          parseOriginal.call(addon, "Gana [Resolución|Concept.Bravery] durante tu [turno|Concept.Turn]."));
comprueba("lo codificado no lleva el inglés",
          addon.parseString("Gain [Resolve|Concept.Bravery] during your [turn|Concept.Turn].").find("Resolve") == null, true);
comprueba("sin par, parseString deja el texto como estaba",
          addon.parseString("Nothing to see [here|Concept.Turn]"),
          parseOriginal.call(addon, "Nothing to see [here|Concept.Turn]"));
comprueba("[$ $|...] sale con el nombre traducido",
          addon.__generateNestedTextFromObj("Name", "Skill", ""), ::Rosetta.translate("Stunned"));
comprueba("pelaje de lobo huargo: enlaces y coletilla",
          addon.parseString("Reduces the [Resolve|Concept.Bravery] of any opponent [engaged|Concept.ZoneOfControl] in melee by [color=#ff0000]-5[/color] during [morale checks|Concept.Morale]"),
          parseOriginal.call(addon, "Reduce la [Resolución|Concept.Bravery] de cualquier oponente [trabado|Concept.ZoneOfControl] en combate cuerpo a cuerpo en [color=#ff0000]-5[/color] durante las [pruebas de moral|Concept.Morale]"));

// ---------------------------------------------------------------- UPD
::MSU.Text <- {function color( _c, _s ) { return "[color=" + _c + "]" + _s + "[/color]"; }};
::MSU.Table <- {function merge( _a, _b ) { foreach (k, v in _b) _a[k] <- v; return _a; }};
::MSU.Exception <- {function InvalidValue( _v ) { return "valor no válido: " + _v; }};
::UPD <- {};
dofile(upd + "upd/config.nut", true);
::UPD.setDescription = function ( _id, _key, _desc ) { ::probe.upd[_id] <- _desc; };
dofile(upd + "upd/vanilla_perk_descriptions.nut", true);
local antes = ::probe.upd["perk.relentless"];
// El envoltorio de ::UPD.getDescription de Rosetta 0.5.0 (rosetta/hooks.nut),
// copiado: en el juego lo pone su cola >mod_upd, que aquí no corre.
local UPD_getDescription = ::UPD.getDescription;
::UPD.getDescription = function ( _info ) {
    foreach (key in ["Fluff" "Requirement" "Footer"]) {
        local val = ::std.Table.get(_info, key, "");
        if (val != "") _info[key] = ::Rosetta.translate(val);
    }
    if ("Effects" in _info)
        foreach (effect in _info.Effects) effect.Description.apply(@(s) ::Rosetta.translate(s));
    return UPD_getDescription(_info);
};
local include = ::include;
::include = function ( _p ) {
    if (_p.find("upd/") == 0) dofile(upd + _p + ".nut", true);
    else include(_p);
};
dofile(src + "upd.nut", true);
::include = include;
local despues = ::probe.upd["perk.relentless"];
comprueba("UPD: antes del enganche, en inglés", antes.find("Don't slow down!") != null && antes.find("[u]Passive:[/u]") != null, true);
comprueba("UPD: cabecera en castellano", despues.find("[u]Pasiva:[/u]") != null && despues.find("Passive") == null, true);
comprueba("UPD: la frase de ambiente pasa por Rosetta", despues.find("¡No aflojes!") != null, true);
comprueba("UPD: cada línea de efecto pasa por Rosetta", despues.find("ya no te penaliza la Iniciativa") != null, true);
comprueba("UPD: el requisito lleva su cabecera",
          ::UPD.buildDescription({Requirement = "Flail", Fluff = "", Passives = [], Actives = [], OneTimeEffects = [], Footer = ""}).find("[u]Requiere:[/u]") != null, true);

// ---------------------------------------------------------------- Reforged
comprueba("sin Reforged, Reach Advantage es la ventaja del base", ::Rosetta.translate("Reach Advantage"), "Ventaja del alcance");
// Lo justo del juego y de Reforged para cargar reforged.nut: los enganches de
// contratos se registran pero no corren (necesitan Modern Hooks y el mapa).
::probe.ganchos <- [];
::Hooks.getMod <- function ( _id ) {
    return {function hook( _ruta, _f ) { ::probe.ganchos.push(_ruta); }};
};
::World <- {function getTime() { return {SecondsPerDay = 100}; }};
::Reforged <- {Text = {
    function getNumberAsText( _n ) { return "english"; }
    function getDaysAndHalf( _s ) { return "english"; }
}};
dofile(src + "reforged.nut", true);
comprueba("con Reforged, Reach Advantage es el concepto", ::Rosetta.translate("Reach Advantage"), "Superioridad de envergadura");

local R = ::BattleBrothersEs.Reforged;
foreach (n, esperado in {
    [0] = "cero", [1] = "uno", [16] = "dieciséis", [21] = "veintiuno", [22] = "veintidós", [31] = "treinta y uno",
    [100] = "cien", [101] = "ciento uno", [115] = "ciento quince", [500] = "quinientos", [999] = "novecientos noventa y nueve",
    [1000] = "mil", [1001] = "mil uno", [2000] = "dos mil", [21000] = "veintiún mil", [100000] = "cien mil",
    [101000] = "ciento un mil", [1000000] = "un millón", [2500000] = "dos millones quinientos mil",
    [21000001] = "veintiún millones uno", [-5] = "menos cinco"
}) comprueba("número " + n, ::Reforged.Text.getNumberAsText(n), esperado);
comprueba("número con apócope", R.numero(21, true), "veintiún");
foreach (segundos, esperado in {[50] = "un día", [100] = "un día", [150] = "un día y medio", [250] = "dos días y medio",
                                [300] = "3 días", [2150] = "veintiún días y medio"})
    comprueba("getDaysAndHalf " + segundos, ::Reforged.Text.getDaysAndHalf(segundos), esperado);
comprueba("ofrecido por, completo", R.ofrecidoPor("[Ana|T+1]", "[Casa Ulm|F+2]", "[Berg|W+3]", false),
          "Lo ofrece [Ana|T+1] de [Casa Ulm|F+2] en [Berg|W+3]");
comprueba("ofrecido por, sin nada", R.ofrecidoPor(null, null, null, true), "Lo ofrece alguien en algún lugar");
comprueba("región con terreno", R.region(true, "Steppe", "Nowhere"), "Alrededor de la región de Nowhere (Estepa)");
comprueba("región sin terreno que sea nombre", R.region(false, "Desert", "Nowhere"), "alrededor de la región de Nowhere");
comprueba("a distancia", R.aDistancia("dos días y medio", "north-east"), " a unos dos días y medio al nordeste de ");
comprueba("enganches de contratos registrados", ::probe.ganchos.find("scripts/contracts/contract") != null, true);

// Un pie de ventaja entero dentro de color pasa por el envoltorio de UPD con
// su patrón <o:tag>texto<c:tag> del corpus.
local pie = ::UPD.getDescription({Footer = "[color=#8f1e1e]This perk cannot be refunded.[/color]"});
comprueba("pie de ventaja entero dentro de color", pie.find("[color=#8f1e1e]Esta ventaja no se puede reembolsar.[/color]") != null, true);

// Las coletillas: el oráculo es el par a mano del corpus, por su `en`.
local amap = ::Rosetta.maps.es;
local n = 0;
foreach (en, es in amap.strs) {
    if (en.find("All recruits have access to the") == null || en.find("[p=c][img]") != 0) continue;
    n++;
    comprueba("origen con la línea de Reforged: " + en.slice(0, 40), ::Rosetta.translate(en), es);
}
comprueba("descripciones de origen con la línea de Reforged", n, 4);
comprueba("handgonne: coletilla sobre la línea vanilla",
          ::Rosetta.translate("Has a [color=#ff0000]50%[/color] chance to hit bystanders at the same or lower height level as well. This chance is unaffected by objects or characters in the line of fire"),
          "Tiene una probabilidad del [color=#ff0000]50%[/color] de golpear a adyacentes en el mismo nivel de altura o en uno inferior. Esta probabilidad no se ve afectada por objetos ni personajes en la línea de fuego");

print("FALLOS: " + ::probe.fallos + "\n");
