// Checks the hooks for Reforged and its dependencies
// (src/mod_battle_brothers_es/nested_tooltips.nut, upd.nut and reforged.nut)
// against the real Rosetta runtime, the built packs and the real code of Nested
// Tooltips and UPD, and that the handwritten pairs of the tails match:
//
// - parseString translates the string with the links in the clear and encodes it already
//   translated, also in an instance created before the hook;
// - the "[$ $|...]" come out with the name translated;
// - UPD composes with the headers in Spanish, and its vanilla perks, which it
//   composes before there is a wrapper, are translated afterwards;
// - links built with a raw name come out with the name translated, and
//   the item comparison window goes through Rosetta;
// - with Reforged, "Reach Advantage" is the concept and not the base game perk;
// - the origin descriptions with the Reforged line and the tooltip tails
//   (direwolf pelt, handgonne) come out whole;
// - the sentences that Reforged builds from fragments (contract origins and payments,
//   requirements with a weapon or damage type, HTML around them) match their patterns.
//
// What it does not test: the order of the queues in the game, the hookTree calls
// of dynamic_perks.nut (they need Modern Hooks) or reforged_es.js.
//
// Usage (run by test_build_dist.py, which builds the packs in a temporary folder):
//   ROSETTA_DIR=<repo root> STDLIB_DIR=<stdlib> NT_DIR=<Nested Tooltips source>
//   UPD_DIR=<UPD source> SONDA_PACKS=<packs separated by ;>
//   SONDA_ORDEN=<ordenaReglas from the preload> sq.exe <this probe>
// At the end it prints "FALLOS: <n>".

local raiz = getenv("ROSETTA_DIR"), nt = getenv("NT_DIR") + "/", upd = getenv("UPD_DIR") + "/";
dofile(raiz + "/es_pack/tools/sq_bootstrap.nut", true);
foreach (p in split(getenv("SONDA_PACKS"), ";")) dofile(p, true);
if (!("BattleBrothersEs" in getroottable())) ::BattleBrothersEs <- {};
dofile(getenv("SONDA_ORDEN"), true);
dofile(raiz + "/es_pack/src/mod_battle_brothers_es/piezas.nut", true);
::BattleBrothersEs.ordenaReglas();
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

// Test pairs of Reforged and UPD, from before their corpora existed. They are
// loaded separately, with their own id, and after the packs, so the checks below
// expect these translations.
::Rosetta.add({mod = {id = "sonda", version = "0"}, author = "sonda", lang = "es"}, [
    {en = "Gain [Resolve|Concept.Bravery] during your [turn|Concept.Turn].",
     es = "Gana [Resolución|Concept.Bravery] durante tu [turno|Concept.Turn]."}
    {en = "Don\'t slow down!", es = "¡No aflojes!"}
    {en = "Using the \'Wait\' command will no longer give you a penalty to Initiative in the next round.",
     es = "Usar la orden «Esperar» ya no te penaliza la Iniciativa en la ronda siguiente."}
]);

// ---------------------------------------------------------------- Nested Tooltips
// Just enough of MSU to load tooltips_mod_addon.nut as it is.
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
// The real dynamic name reads game objects; here it returns the raw field.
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
comprueba("enlace con el nombre en crudo dentro de una frase",
          addon.parseString("Can be affected by [Crowded|Skill+rf_polearm_adjacency]"),
          parseOriginal.call(addon, "Puede verse afectado por [" + ::Rosetta.translate("Crowded") + "|Skill+rf_polearm_adjacency]"));
comprueba("enlace suelto con el nombre en crudo y texto de color",
          ::BattleBrothersEs.nombresDeEnlaces("[color=#135213]88%[/color] con [Overhead Strike|Skill+x], [Nadie|Entity+3] y [b]fin[/b]"),
          "[color=#135213]88%[/color] con [" + ::Rosetta.translate("Overhead Strike") + "|Skill+x], [Nadie|Entity+3] y [b]fin[/b]");
comprueba("enlace a una habilidad con par por id",
          ::BattleBrothersEs.nombresDeEnlaces("[Hex|Skill+hex_slave_effect] y [Rally|Skill+rally_the_troops,entityId:3]"),
          "[Maleficio|Skill+hex_slave_effect] y [Arengar|Skill+rally_the_troops,entityId:3]");
comprueba("[$ $|...] con par por id", addon.__generateNestedTextFromObj(" ", "Skill", "hex_slave_effect"), "Maleficio");
comprueba("enlace sin cerrar", ::BattleBrothersEs.nombresDeEnlaces("a [Crowded|x"), "a [Crowded|x");
comprueba("pelaje de lobo huargo: enlaces y coletilla",
          addon.parseString("Reduces the [Resolve|Concept.Bravery] of any opponent [engaged|Concept.ZoneOfControl] in melee by [color=#ff0000]-5[/color] during [morale checks|Concept.Morale]"),
          parseOriginal.call(addon, "Reduce la [Resolución|Concept.Bravery] de cualquier oponente [trabado|Concept.ZoneOfControl] en combate cuerpo a cuerpo en [color=#ff0000]-5[/color] durante las [pruebas de moral|Concept.Morale]"));

// The perk group name arrives already translated by dynamic_perks.nut.
comprueba("grupo de ventajas con el nombre ya en castellano",
          addon.parseString("[Entrenado|PerkGroup+pg.rf_trained] perk group"),
          parseOriginal.call(addon, "Grupo de ventajas [Entrenado|PerkGroup+pg.rf_trained]"));

// The name of a Fantasy Brothers scroll has color, which a link does not allow:
// "Ganas [Pergamino...|Obj+(table : 0x...)]".
comprueba("enlace con color dentro del nombre",
          addon.parseString("[[color=#e61c1c]Skill Scroll:[/color]\n125. Reparación arcana|Obj+(table : 0x418CA5E8),contentType:ui-item]"),
          parseOriginal.call(addon, "[Pergamino de habilidad: 125. Reparación arcana|Obj+(table : 0x418CA5E8),contentType:ui-item]"));
comprueba("color delante de un enlace, sin tocar",
          ::BattleBrothersEs.sinColorEnEnlaces("[[color=#e61c1c]3[/color] con [Fatiga|Concept.Fatigue]"),
          "[[color=#e61c1c]3[/color] con [Fatiga|Concept.Fatigue]");
comprueba("color normal seguido de enlace",
          ::BattleBrothersEs.sinColorEnEnlaces("[color=#e61c1c]3[/color] con [Fatiga|Concept.Fatigue]"),
          "[color=#e61c1c]3[/color] con [Fatiga|Concept.Fatigue]");

// The lines inside a line, at any depth.
local listas = ::Rosetta.translateTooltip([{id = 1, text = "Effects", children = [{id = 2, icon = "a.png"}, {id = 3, text = "Actives", children = [{id = 4, text = "Effects"}]}]}, {id = 5}]);
comprueba("tooltip: children", listas[0].text + " " + listas[0].children[1].text + " " + listas[0].children[1].children[0].text + " " + listas[1].id, "Efectos Activas Efectos 5");
comprueba("tooltip: ajuste bloqueado",
          ::Rosetta.translate("Show MSU-based information in skill tooltips e.g. Damage Type.\n\n[color=#8f1e1e]Locked[/color]\nRequired by Reforged Mod (mod_reforged)"),
          "Muestra en las descripciones emergentes de habilidad información de MSU, como el tipo de daño.\n\n[color=#8f1e1e]Bloqueado[/color]\nRequerido por Reforged Mod (mod_reforged)");

// ---------------------------------------------------------------- UPD
::MSU.Text <- {function color( _c, _s ) { return "[color=" + _c + "]" + _s + "[/color]"; }};
::MSU.Table <- {function merge( _a, _b ) { foreach (k, v in _b) _a[k] <- v; return _a; }};
::MSU.Exception <- {function InvalidValue( _v ) { return "valor no válido: " + _v; }};
::UPD <- {};
// What setDescription touches: the list of texts and the entry of each perk.
local CLAVES = split("Adrenaline Anticipation Backstabber BagsAndBelts BattleFlow BattleForged Berserk Brawny Bullseye Colossus CoupDeGrace CripplingStrikes Dodge Duelist Fearsome Footwork FortifiedMind Gifted HeadHunter HoldOut Indomitable KillingFrenzy LoneWolf Nimble NineLives Overwhelm Pathfinder QuickHands RallyTheTroops ReachAdvantage Recover Relentless Rotation ShieldBash ShieldExpert SteelBrow Student Taunt Underdog SpecAxe SpecBow SpecCleaver SpecCrossbow SpecDagger SpecFlail SpecHammer SpecMace SpecPolearm SpecSpear SpecSword SpecThrowing", " ");
::Const.Strings <- {PerkDescription = {}};
foreach (c in CLAVES) ::Const.Strings.PerkDescription[c] <- "";
::Const.Perks <- {
    LookupMap = {}
    function findById( _id ) {
        if (!(_id in this.LookupMap)) this.LookupMap[_id] <- {ID = _id, Tooltip = ""};
        return this.LookupMap[_id];
    }
};
dofile(upd + "upd/config.nut", true);
dofile(upd + "upd/vanilla_perk_descriptions.nut", true);
local antes = ::Const.Perks.findById("perk.relentless").Tooltip;
// Rosetta 0.5.0's wrapper of ::UPD.getDescription (rosetta/hooks.nut), copied: in
// the game it is set by its >mod_upd queue, which does not run here.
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
dofile(src + "upd.nut", true);
local despues = ::Const.Perks.findById("perk.relentless").Tooltip;
// Translating the already composed description has to give the same as composing
// it again through the wrapper, which is something that can be done here and not
// in the game (it runs each file only once).
local distintas = "", total = 0;
local setDescription = ::UPD.setDescription;
::UPD.setDescription = function ( _id, _key, _desc ) {
    total++;
    if (::Const.Perks.findById(_id).Tooltip != _desc) distintas += _id + " ";
    if (_key in ::Const.Strings.PerkDescription && ::Const.Strings.PerkDescription[_key] != _desc) distintas += _key + " ";
};
dofile(upd + "upd/vanilla_perk_descriptions.nut", true);
::UPD.setDescription = setDescription;
comprueba("UPD: todas las ventajas, como si se compusieran en castellano", total + " " + distintas, "50 ");
comprueba("UPD: antes del enganche, en inglés", antes.find("Don't slow down!") != null && antes.find("[u]Passive:[/u]") != null, true);
comprueba("UPD: cabecera en castellano", despues.find("[u]Pasiva:[/u]") != null && despues.find("Passive") == null, true);
comprueba("UPD: la frase de ambiente pasa por Rosetta", despues.find("¡No aflojes!") != null, true);
comprueba("UPD: cada línea de efecto pasa por Rosetta", despues.find("ya no te penaliza la Iniciativa") != null, true);
comprueba("UPD: el requisito lleva su cabecera",
          ::UPD.buildDescription({Requirement = "Flail", Fluff = "", Passives = [], Actives = [], OneTimeEffects = [], Footer = ""}).find("[u]Requiere:[/u]") != null, true);

// ---------------------------------------------------------------- Reforged
comprueba("sin Reforged, Reach Advantage es la ventaja del base", ::Rosetta.translate("Reach Advantage"), "Ventaja del alcance");
// Just enough of the game and of Reforged to load reforged.nut: the contract hooks
// are registered but do not run (they need Modern Hooks and the map).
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

// A perk footer entirely inside color goes through the UPD wrapper with its
// <o:tag>texto<c:tag> pattern from the corpus.
local pie = ::UPD.getDescription({Footer = "[color=#8f1e1e]This perk cannot be refunded.[/color]"});
comprueba("pie de ventaja entero dentro de color", pie.find("[color=#8f1e1e]Esta ventaja no se puede reembolsar.[/color]") != null, true);

// The tails: the oracle is the handwritten pair of the corpus, by its `en`.
local amap = ::Rosetta.maps.es;
local n = 0;
foreach (en, es in amap.strs) {
    if (en.find("All recruits have access to the") == null || en.find("[p=c][img]") != 0) continue;
    n++;
    comprueba("origen con la línea de Reforged: " + en.slice(0, 40), ::Rosetta.translate(en), es);
}
comprueba("descripciones de origen con la línea de Reforged", n, 4);

// The magic mirror of the witch event: Reforged touches up two screens of the base
// game. The keys come from the base corpus. The fragments are copied from the real
// source, and test_build_dist.py checks that they still match it.
foreach (c in [["You bid the witch adieu", true], ["The witch folds her fingers and nods", false]]) {
    local en = null;
    foreach (k, v in amap.strs) if (k.find("event_115.png[/img]{" + c[0]) != null) en = k;
    comprueba("bruja: la pantalla sigue en el base: " + c[0], en != null, true);
    if (en == null) continue;
    local es = amap.strs[en], cab = "115.png[/img]{";
    local final = "\n\nA final search of the hut reveals a mirror standing in the corner beneath an old cloth. The frame is plain, the craftsmanship good, and the glass clearer than any you have seen in a long while.";
    local suma = c[1] ? en.slice(0, en.find(cab)) + R.EspejoAntes + en.slice(en.find(cab) + cab.len()) : en + final;
    R.parDelEspejo(suma);
    local esperado = c[1] ? es.slice(0, es.find(cab)) + ::Rosetta.translate(R.EspejoAntes) + es.slice(es.find(cab) + cab.len())
                          : es + ::Rosetta.translate(final);
    comprueba("bruja con espejo: " + c[0], ::Rosetta.translate(suma), esperado);
    comprueba("bruja con espejo, en castellano: " + c[0], esperado.find("espejo") != null, true);
}
// Sentences that Reforged builds from fragments and that the corpus translates
// with patterns written from the source (the technical doubts of 29 Oct).
local t = @(_s) ::Rosetta.translate(_s);
local rojo = @(_s) "[color=#8f1e1e]" + _s + "[/color]", verde = @(_s) "[color=#1e861e]" + _s + "[/color]";
comprueba("hasta: «To » + frase genérica", R.hasta("To [Berg|WorldEntity+5] a unos dos días al norte de aquí"),
          "Hasta [Berg|WorldEntity+5] a unos dos días al norte de aquí");
comprueba("hasta: sin «To », igual", R.hasta("Alrededor de aquí"), "Alrededor de aquí");
comprueba("enganches de entrega y escolta registrados",
          ::probe.ganchos.find("scripts/contracts/contracts/deliver_item_contract") != null
          && ::probe.ganchos.find("scripts/contracts/contracts/escort_caravan_contract") != null, true);
local alcance = "<div class='rf_tacticalTooltipReachContainer'><span class='rf_tacticalTooltipReach'>[img]gfx/ui/icons/rf_reach.png[/img] %s</span><span class='rf_tacticalTooltipAttributeEntry rf_tacticalTooltipVision'><img src='coui://gfx/ui/icons/vision.png'/> <span class='rf_tacticalTooltipAttributeValue'>7</span><span class='rf_tacticalTooltipAttributeDelta'></span></span></div>";
comprueba("envergadura: no afectado, entre HTML", t(format(alcance, "Unaffected")), format(alcance, "No afectado"));
comprueba("contrato: plazo", t("Will be available for a couple more days"), "Seguirá disponible un par de días más");
comprueba("contrato: pago de un concepto", t("Offering 500 crowns in advance"), "Se ofrecen 500 coronas por adelantado");
comprueba("contrato: pago de dos conceptos", t("Offering 200 crowns on completion and 20 per head"),
          "Se ofrecen 200 coronas al completarlo y 20 por cabeza");
comprueba("contrato: pago negociado de tres conceptos",
          t("You negotiated this contract for 300 crowns in advance, 200 on completion and 20 per head"),
          "Negociaste este contrato por 300 coronas por adelantado, 200 al completarlo y 20 por cabeza");
comprueba("batalla decisiva, aquí", t("Against [House Ulm|Faction+3] about dos días y medio north-east of here"),
          "Contra [House Ulm|Faction+3], a unos dos días y medio al nordeste de aquí");
comprueba("batalla decisiva, otro pueblo", t("Against [House Ulm|Faction+3] about un día west of [Berg|WorldEntity+5]"),
          "Contra [House Ulm|Faction+3], a unos un día al oeste de [Berg|WorldEntity+5]");
comprueba("asalto a caravana", t("Of [House Ulm|Faction+3] that is going from [Berg|WorldEntity+5] about 3 días south of here to [Tal|WorldEntity+6] about un día y medio east from there"),
          "De [House Ulm|Faction+3], que va desde [Berg|WorldEntity+5] (a unos 3 días al sur de aquí) hasta [Tal|WorldEntity+6] (a unos un día y medio al este de allí)");
comprueba("arrasar", t("[Farm|WorldEntity+7] near [Berg|WorldEntity+5] about dos días south-west of [Tal|WorldEntity+6]"),
          "[Farm|WorldEntity+7] cerca de [Berg|WorldEntity+5], a unos dos días al suroeste de [Tal|WorldEntity+6]");
comprueba("asedio", t("Against [House Ulm|Faction+3] at [Burg|WorldEntity+8] about dos días north of here"),
          "Contra [House Ulm|Faction+3] en [Burg|WorldEntity+8], a unos dos días al norte de aquí");
comprueba("descubrir lugar, nombre y distancia con espacios", t("The Black Monolith far away north-west of here around the region of Hollow Hills"),
          "The Black Monolith, muy lejos al noroeste de aquí, alrededor de la región de Hollow Hills");
comprueba("descubrir lugar, «far» no se come «far away»", t("Old Ruins far south of [Berg|WorldEntity+5] around the region of Moor"),
          "Old Ruins, lejos al sur de [Berg|WorldEntity+5], alrededor de la región de Moor");
comprueba("objeto: habilidades", t("Skills: (" + verde("AP") + ", " + rojo("Fatigue") + ")\n- [Slash|Skill+slash,itemId:1,entityId:default] (4, 10)\n"),
          "Habilidades: (" + verde("PA") + ", " + rojo("Fatiga") + ")\n- [Slash|Skill+slash,itemId:1,entityId:default] (4, 10)\n");
comprueba("gólem: «an»", t("Will spawn an Ifrit adjacent to the target"), "Hace aparecer un Ifrit adyacente al objetivo");
comprueba("proyección de atributos", t("<div class='attributePredictionHeader'>Projection of this character's [base|Concept.BaseAttribute] [attributes|Concept.CharacterAttribute] at [level|Concept.Level] 11 including the effects of traits and [permanent injuries|Concept.InjuryPermanent].</div>"),
          "<div class='attributePredictionHeader'>Proyección de los [atributos|Concept.CharacterAttribute] [base|Concept.BaseAttribute] de este personaje al [nivel|Concept.Level] 11, incluidos los efectos de los rasgos y las [lesiones permanentes|Concept.InjuryPermanent].</div>");
local porCasilla = addon.parseString(" [Action Points|Concept.ActionPoints] per tile");
comprueba("gólem de carne: coletilla ya codificada", t("Moving costs " + rojo("+1") + porCasilla), "Moverse cuesta " + rojo("+1") + porCasilla);
comprueba("trol acorazado, del base", t("Armored Unhold"), "Trol acorazado");
local maestro = "[p=c][img]gfx/ui/events/event_17.png[/img][/p][p]You are a legendary swordmaster, eager to pass on your skills to others! " + rojo("Read the text in the intro event for details on how this origin works!") + "\n\n[color=#bcad8c]Teacher:[/color] Upon leveling up, every recruit has a chance to gain a free Sword perk.\n[color=#bcad8c]Swords Only:[/color] Your company can only use swords but gain special bonuses when using them. Ranged Weapons and Banner are allowed.\n[color=#bcad8c]Handpicked:[/color] Limited to 12 total characters and maximum 9 in battle.\n[color=#bcad8c]Young Blood:[/color] Highly proficient melee backgrounds are not available for hire.\n[color=#bcad8c]Hard Road:[/color] Difficulty surges early and work offered is harder than usual.\n[color=#bcad8c]Avatar:[/color] If your swordmaster dies, the campaign ends.[/p]";
local tm = t(maestro);
comprueba("maestro espadachín: el origen, con sus cifras", tm.find("El evento de introducción explica cómo funciona este origen.\n\n") != null
          && tm.find("más de [color=#a22424]12[/color] luchadores en tu lista ni llevar más de [color=#a22424]9[/color] a la batalla") != null, true);
comprueba("paso de paso: valores de create()", t(rojo("Requires a cutting attack from a double-gripped or two-handed sword")),
          rojo("Requiere un ataque cortante con una espada a dos manos o con agarre a dos manos"));
comprueba("paso de paso: sin exigir la mano libre", t(rojo("Requires a cutting attack from a  sword")), rojo("Requiere un ataque cortante con una espada"));
comprueba("paso de paso: sin arma", t(rojo("Requires a cutting attack")), rojo("Requiere un ataque cortante"));
comprueba("paso de paso: sin daño", t(rojo("Requires an attack from a double-gripped or two-handed sword")),
          rojo("Requiere un ataque con una espada a dos manos o con agarre a dos manos"));
comprueba("agarre invertido", t(rojo("Removes") + " all skills from the currently equipped sword and adds the [Bash|Skill+bash] skills"),
          rojo("Retira") + " todas las habilidades de la espada equipada y añade las habilidades [Bash|Skill+bash]");
comprueba("cortes profundos, más alto", t("The next " + rojo("cutting") + " attack(s) this turn against " + rojo("Hans") + " have a " + verde("20%") + " higher [threshold|Concept.InjuryThreshold] to inflict [injuries|Concept.InjuryTemporary]"),
          "Los siguientes ataques " + rojo("cortantes") + " de este turno contra " + rojo("Hans") + " tienen un [umbral|Concept.InjuryThreshold] un " + verde("20%") + " más alto para causar [lesiones|Concept.InjuryTemporary]");
comprueba("cortes profundos, más bajo", t("The next " + rojo("cutting") + " attack(s) this turn against " + rojo("Hans") + " have a " + verde("20%") + " lower [threshold|Concept.InjuryThreshold] to inflict [injuries|Concept.InjuryTemporary]"),
          "Los siguientes ataques " + rojo("cortantes") + " de este turno contra " + rojo("Hans") + " tienen un [umbral|Concept.InjuryThreshold] un " + verde("20%") + " más bajo para causar [lesiones|Concept.InjuryTemporary]");
comprueba("oportunista: a la mitad", t("The next 2 Throwing Weapon attack(s) during this battle have their [Action Point|Concept.ActionPoints] costs " + verde("halved") + ". This effect expires in " + rojo("3") + " [turn(s)|Concept.Turn]"),
          "Los siguientes 2 ataque(s) de arma arrojadiza en este combate tienen su coste en [Puntos de acción|Concept.ActionPoints] " + verde("reducido a la mitad") + ". Este efecto expira en " + rojo("3") + " [turno(s)|Concept.Turn]");
comprueba("oportunista: sin coste y menos fatiga", t("The next Throwing Weapon attack before [waiting|Concept.Wait] or ending the [turn|Concept.Turn] costs " + verde("no") + " [Action Points|Concept.ActionPoints] and builds " + verde("50%") + " less [Fatigue|Concept.Fatigue]"),
          "El siguiente ataque de arma arrojadiza antes de [esperar|Concept.Wait] o terminar el [turno|Concept.Turn] " + verde("no") + " cuesta [Puntos de acción|Concept.ActionPoints] y acumula un " + verde("50%") + " menos de [Fatiga|Concept.Fatigue]");
comprueba("falange: tipo de daño por <dts:t>", t(verde("+1") + " [Reach|Concept.Reach] when defending or attacking with a piercing attack"),
          verde("+1") + " [Envergadura|Concept.Reach] al defender o al atacar con un ataque perforante");
comprueba("sanguinario: valores de create()", t("The next 2 Cutting attack(s) during your [turn|Concept.Turn] from a Cleaver will recover " + verde("3") + " [Action Points|Concept.ActionPoints] if they cause a fatality"),
          "Los siguientes 2 ataque(s) cortante(s) durante tu [turno|Concept.Turn] con una cuchilla recuperan " + verde("3") + " [Puntos de acción|Concept.ActionPoints] si causan un golpe fatal");
comprueba("sanguinario: sin requisitos", t("The next 1 attack(s) during your [turn|Concept.Turn] will recover " + verde("3") + " [Action Points|Concept.ActionPoints] if they cause a fatality"),
          "Los siguientes 1 ataque(s) durante tu [turno|Concept.Turn] recuperan " + verde("3") + " [Puntos de acción|Concept.ActionPoints] si causan un golpe fatal");
comprueba("potencial prometido: coletilla de la descripción", t("Gerold mendigaba en Berg. Once a dreg of society, with your help, Gerold has grown into a full-fledged mercenary."),
          "Gerold mendigaba en Berg. Antes era la escoria de la sociedad; con tu ayuda, Gerold se ha convertido en un mercenario hecho y derecho.");

comprueba("handgonne: coletilla sobre la línea vanilla",
          ::Rosetta.translate("Has a [color=#ff0000]50%[/color] chance to hit bystanders at the same or lower height level as well. This chance is unaffected by objects or characters in the line of fire"),
          "Tiene una probabilidad del [color=#ff0000]50%[/color] de golpear a adyacentes en el mismo nivel de altura o en uno inferior. Esta probabilidad no se ve afectada por objetos ni personajes en la línea de fuego");

// The unscouted garrison, composed in Spanish (reforged.nut).
local pinta = @(_s) "<" + _s + ">";
foreach (c in [["Brigands", "Brigand", null, "<Un> bandido <desconocido>"], ["Beasts", "Beast", null, "<Una> bestia <desconocida>"],
               ["Beasts", "Beast", "A few", "<Unas pocas> bestias <desconocidas>"], ["Undead", "Undead", "Many", "<Varios> no muertos <desconocidos>"],
               ["Ancient Dead", "Ancient Dead", null, "<Un> muerto ancestral <desconocido>"],
               ["Barrowkin", "Barrowkin", "Lots of", "<Muchos> Barrowkin <desconocidos>"],
               ["Berg", null, null, "<Un enemigo desconocido> de Berg"], ["Berg", null, "Some", "<Algunos enemigos desconocidos> de Berg"],
               ["Kobolds", "Kobold", null, null], ["Orcs", "Orc", "Zillions of", null]])
    comprueba("guarnición: " + c[2] + " " + c[0], R.guarnicionDesconocida(c[0], c[1], c[2], pinta), c[3]);
comprueba("fila con otros tipos", t("<span style=\"color:#8f1e1e\">Varios</span> orcos <span style=\"color:#8f1e1e\">desconocidos</span> and 2 other enemy types"),
          "<span style=\"color:#8f1e1e\">Varios</span> orcos <span style=\"color:#8f1e1e\">desconocidos</span> y 2 tipos de enemigo más");
comprueba("fila con otro tipo", t("<span style=\"color:#8f1e1e\">Guarnición desconocida</span> and 1 other enemy type"),
          "<span style=\"color:#8f1e1e\">Guarnición desconocida</span> y 1 tipo de enemigo más");
// The hit chance view.
comprueba("botón de la vista: opción activa", t(verde("Overlay: Labels next to opponents.")), verde("Capa: etiquetas junto a los oponentes."));
comprueba("botón de la vista: otra opción", t("Off: No hit chances are shown."), "Desactivada: no se muestra ninguna probabilidad de acertar.");
comprueba("previstas en su casilla", t("Predicted chances for Ana de Berg at his current tile."), "Probabilidades previstas para Ana de Berg en su casilla actual.");
comprueba("previstas con habilidad", t("Predicted chances for Ana de Berg at his current tile using Slash."), "Probabilidades previstas para Ana de Berg en su casilla actual al usar Corte.");
comprueba("previstas al moverse", t("Predicted chances for Ana at the tile he is about to move to."), "Probabilidades previstas para Ana en la casilla a la que está a punto de moverse.");
local tajo = "[$ $|Skill+slash,entityId:3]", lanza = "[$ $|Skill+thrust,entityId:9]";
comprueba("movimiento: solo el propio", t(verde("65%") + " with " + tajo), verde("65%") + " con " + tajo);
comprueba("movimiento: los dos", t(verde("65%") + " with " + tajo + ", " + rojo("40%") + " with " + lanza),
          verde("65%") + " con " + tajo + ", " + rojo("40%") + " con " + lanza);
comprueba("movimiento: los dos, siguiente turno", t(verde("65%") + " with " + tajo + ", " + rojo("40%") + " with " + lanza + " (next turn)"),
          verde("65%") + " con " + tajo + ", " + rojo("40%") + " con " + lanza + " (siguiente turno)");
comprueba("movimiento: el enemigo, siguiente turno", t(rojo("40%") + " with " + lanza + " (next turn)"), rojo("40%") + " con " + lanza + " (siguiente turno)");
comprueba("etiqueta: golpe con un ataque", t(rojo("40%") + " to be hit by an attack"), rojo("40%") + " de probabilidad de recibir un golpe con un ataque");
comprueba("etiqueta: golpe, siguiente turno", t(rojo("40%") + " to be hit by an attack (next turn)"), rojo("40%") + " de probabilidad de recibir un golpe con un ataque (siguiente turno)");
comprueba("etiqueta: golpe con habilidad", t(rojo("40%") + " to be hit by " + lanza), rojo("40%") + " de probabilidad de recibir un golpe con " + lanza);
comprueba("etiqueta: golpe con habilidad, siguiente turno", t(rojo("40%") + " to be hit by " + lanza + " (next turn)"),
          rojo("40%") + " de probabilidad de recibir un golpe con " + lanza + " (siguiente turno)");
comprueba("etiqueta: acertar con un ataque", t(verde("65%") + " to hit with an attack"), verde("65%") + " de probabilidad de acertar con un ataque");

// The item comparison window: the connection inherits the function.
local conexion = {propia = true}.setdelegate({
    function queryItemComparisonTooltip( _data ) {
        return _data == null ? null : {Tooltip = [{id = 1, type = "text", text = "Modifier: 0"}], TooltipParams = this.propia};
    }
});
R.traduceComparacion(conexion);
local comparado = conexion.queryItemComparisonTooltip({});
comprueba("comparar objetos: traducido y con su this", comparado.Tooltip[0].text + " " + comparado.TooltipParams, "Modificador: 0 true");
comprueba("comparar objetos: sin objeto equipado", conexion.queryItemComparisonTooltip(null), null);
R.traduceComparacion({});  // another version without that function: it does nothing

print("FALLOS: " + ::probe.fallos + "\n");
