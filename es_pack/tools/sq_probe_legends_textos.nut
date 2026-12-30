// Comprueba contra el runtime real de Rosetta, los packs construidos y el
// código real de Legends que los textos que Legends monta en ejecución salen en
// castellano: las descripciones de ventajas y de runas (que pasan por
// ::Legends.tooltip, enganchado en src/mod_battle_brothers_es/legends.nut), la
// línea «From the X perk group» que les suma afterHooks/perk_tooltips.nut, los
// mensajes de la tienda de entrenamiento y la descripción de la de reparaciones,
// las líneas de las piezas con nombre con su rango, el lema de las casas nobles,
// y que las reglas que antes casaban con cualquier frase ya no lo hacen.
//
// El oráculo de cada descripción es el par del corpus, leído del mapa de
// Rosetta, no una llamada a translate(): así la sonda falla si el enganche deja
// de traducir el texto crudo.
//
// Uso (lo lanza test_build_dist.py, que construye los packs en un temporal):
//   ROSETTA_DIR=<raiz_repo> STDLIB_DIR=<stdlib descomprimido> LEGENDS_DIR=<fuente>
//   SONDA_PACKS=<base_es.nut;ids_es.nut;mod_legends_es.nut> sq.exe <esta sonda>
// Al final imprime "FALLOS: <n>".

local raiz = getenv("ROSETTA_DIR"), fuente = getenv("LEGENDS_DIR") + "/mod_legends/";
dofile(raiz + "/es_pack/tools/sq_bootstrap.nut", true);
foreach (p in split(getenv("SONDA_PACKS"), ";")) dofile(p, true);
::Rosetta.activate("es");
local Str = ::std.Str;
::probe <- {fallos = 0};

local function esc( _s ) {
    if (typeof _s != "string") return "" + _s;  // las comprobaciones de sí o no
    return Str.replace(Str.replace(_s, "\n", "\\n"), "\t", "\\t");
}
local function comprueba( _titulo, _obtenido, _esperado, _callado = false ) {
    local ok = _obtenido == _esperado;
    if (!ok) ::probe.fallos++;
    if (!ok || !_callado)
        print((ok ? "  ok     " : "  FALLO  ") + _titulo + (ok ? "" : "\n           obtenido: \""
              + esc(_obtenido) + "\"\n           esperado: \"" + esc(_esperado) + "\"") + "\n");
    return ok;
}

// La traducción que el corpus da a una cadena, sin pasar por translate():
// literal en strs, o regla sin capturas cuyo único trozo es la cadena.
local amap = ::Rosetta.maps.es;
local function esDe( _en ) {
    if (_en in amap.strs) return amap.strs[_en];
    foreach (k, reglas in amap.rules)
        foreach (r in reglas)
            if (r.parts.len() == 1 && r.parts[0] == _en) return r.es.reduce(@(a, b) a + b);
    return null;
}

// Lo poco del juego y de los mods que tocan los ficheros que se cargan.
foreach (k, v in {PositiveEventValue = "#00ff01", NegativeEventValue = "#ff0001"}) ::Const.UI.Color[k] <- v;
// Legends 20 lee estos colores de sus ajustes de MSU (register/modsettings.nut).
::Const.UI.Color.getHighlightLightBackgroundValue <- @() "#1e468f";
::Const.UI.Color.getHighlightDarkBackgroundValue <- @() "#6f91c9";
::Const.UI.Color.getFadeDarkBackgroundValue <- @() "#808080";
// Las runas de Legends 20 calculan sus márgenes con ::Math y la ventaja de oficio
// Conocimiento antiguo (config/runes.nut).
if (!("Math" in getroottable())) ::Math <- {};
foreach (k, f in {floor = @(_x) _x.tointeger(), round = @(_x) (_x + 0.5).tointeger(), rand = @(_a, _b) _a})
    if (!(k in ::Math)) ::Math[k] <- f;
if (!("World" in getroottable())) ::World <- {Assets = {m = {ProfessionEffect = {LegendAncientKnowledge = 0}}}};
local function existe( _ruta ) {
    try { file(_ruta, "r").close(); return true; } catch (e) { return false; }
}
::Const.Items.ItemType <- {Shield = 1, Helmet = 2, Armor = 3, Weapon = 4, MeleeWeapon = 4, RangedWeapon = 4};
::Const.Strings.PerkName <- {}.setdelegate({_get = @(_k) _k});
::Const.Strings.PerkDescription <- {};
::Const.LegendMod <- {};
dofile(getenv("LEGENDS_DIR") + "/mod_legends/config/z_legends_language.nut", true);
::BattleBrothersEs <- {TitulosFemeninos = {}, Hechos = {}};
::MSU <- {String = {replace = function ( _s, _find, _rep ) {
    local i = _s.find(_find);
    return i == null ? _s : _s.slice(0, i) + _rep + _s.slice(i + _find.len());
}}};
local porNombre = {}.setdelegate({_get = @(_k) _k});
::Legends <- {Perk = porNombre, Effect = porNombre};
local enganches = {};
// Si un fichero se engancha dos veces (hookTree de camp_building), se encadenan.
local engancha = function ( _src, _f ) {
    if (!(_src in enganches)) { enganches[_src] <- _f; return; }
    local antes = enganches[_src];
    enganches[_src] = function ( _q ) { antes(_q); _f(_q); };
};
// Versión 19: así legends.nut engancha también las clases que la 20 quitó
// (Adaptativo, el campamento de caza) y sus comprobaciones siguen corriendo.
// Que con la 20 no se enganchan lo mira sq_probe_legends.nut.
::Hooks.getMod <- @(_id) {hookTree = engancha, hook = engancha, getVersion = @() ::Hooks.SQClass.ModVersion("19.4.22")};
::mods_hookNewObject <- engancha;
::mods_hookNewObjectOnce <- engancha;
::mods_hookBaseClass <- engancha;
::mods_hookExactClass <- engancha;
// La plantilla del juego, sin Rosetta: el wrapper de Rosetta se emula aparte.
local function plantilla( _text, _vars ) {
    foreach (v in _vars) _text = Str.replace(_text, "%" + v[0] + "%", "" + v[1]);
    return _text;
}
::buildTextFromTemplate <- @(_text, _vars) plantilla(::Rosetta._(_text), _vars);

dofile(fuente + "!!config/_color_ui.nut", true);
dofile(fuente + "!!config/_tooltip_templates.nut", true);
// Jimmy's Tooltips va integrado en Legends 20: se carga la tabla real y se
// sustituye su modTacticalTooltip por uno que devuelve las filas tal cual (el
// real necesita una partida en curso). ::ModJimmysTooltips, el mod suelto de la
// 19, no existe. Sus ajustes son de Legends: getSetting da una tabla por id.
dofile(fuente + "helper/jimmys_tooltips.nut", true);
comprueba("JT: la tabla de Legends 20 existe", "modTacticalTooltip" in ::Legends.JimmysTooltips, true);
::Legends.JimmysTooltips.modTacticalTooltip = @(_t, _s, _e) _t;
local ajustesJimmy = {};
::Legends.Mod <- {ModSettings = {getSetting = function (_id) {
    if (!(_id in ajustesJimmy)) ajustesJimmy[_id] <- {Name = _id};
    return ajustesJimmy[_id];
}}};
local original = ::Legends.tooltip;
// Las profesiones reales de Legends 20: legends.nut envuelve Branches.getNames.
dofile(fuente + "!!config/profession_strings.nut", true);
::Legends.Professions <- {ProfessionDefObjects = [], Trees = {}, ProfessionsTreeTemplate = {Map = {}}, Branches = {}};
::Legends.Professions.Branches.getNames <- function (_professions, _last) {
    local text = "";
    foreach (i, p in _professions)
        text += (i == 0 ? "" : i == _professions.len() - 1 ? _last : ", ") + ::Legends.Professions.ProfessionDefObjects[p].Name;
    return text;
}
dofile(raiz + "/es_pack/src/mod_battle_brothers_es/piezas.nut", true);
// La regla propia, la primera en todas las claves, como la deja ordenaReglas en el preload.
foreach (reglas in amap.rules) reglas.insert(0, ::BattleBrothersEs.ReglaPropia);
dofile(raiz + "/es_pack/src/mod_battle_brothers_es/legends.nut", true);
comprueba("legends.nut envuelve ::Legends.tooltip", ::Legends.tooltip != original, true);
// legends.nut pone su propio color a los nombres de ventaja (%perk%).
local PERK = "#00594a";

print("=== descripciones de ventajas (perk_strings.nut, las dos) ===\n");
::Const.Perks <- {PerkDefObjects = {}.setdelegate({_get = function ( _k ) {
    local t = {Tooltip = "", Name = ""};
    this.rawset(_k, t);
    return t;
}})};
dofile(fuente + "!!config/perk_strings.nut", true);
dofile(fuente + "hooks/config/perk_strings.nut", true);
local n = 0, bien = 0, sinPar = [];
foreach (k, crudo in ::Const.Strings.PerkDescription) {
    local es = esDe(crudo);
    if (es == null) { sinPar.push(k); continue; }
    n++;
    // Lo que Legends habría mostrado con el par: el castellano recortado y con sus colores.
    if (comprueba("ventaja " + k, ::Legends.tooltip(crudo, []), original(es, [["perk", PERK]]), true)) bien++;
}
print("  ventajas en castellano: " + bien + " / " + n + "\n");
print("  sin par en el corpus: " + sinPar.len() + (sinPar.len() ? " (" + sinPar.reduce(@(a, b) a + ", " + b) + ")" : "") + "\n");

print("=== runas (runes_*.nut) ===\n");
local objeto = {getRuneBonus1 = @() 5, getRuneBonus2 = @() 7, isUpgraded = @() false};
local cuentaRunas = {n = 0, bien = 0};
// Las variables que monta la propia runa se capturan con un tooltip de paso;
// el oráculo es el par del texto crudo con esas variables.
local function compruebaRuna( _nombre, _crudo, _llamada ) {
    local capturado = [], enganchado = ::Legends.tooltip;
    ::Legends.tooltip = function ( _t, _v = [] ) { capturado = clone _v; return ""; };
    _llamada();
    ::Legends.tooltip = enganchado;
    cuentaRunas.n++;
    local es = esDe(_crudo);
    if (es == null) { comprueba("runa " + _nombre + " tiene par", "no", "sí"); return; }
    local v = [["perk", PERK]];
    v.extend(capturado);
    if (comprueba("runa " + _nombre, _llamada(), original(es, v), true)) cuentaRunas.bien++;
}
dofile(fuente + "config/runes.nut", true);
if ("getRuneTooltip" in ::Legends.Runes) {
    // Legends 20: las runas son definiciones y sus tooltips los monta ::Legends.Runes.
    foreach (f in ["runes_weapon", "runes_helmet", "runes_shield", "runes_armor"]) dofile(fuente + "config/" + f + ".nut", true);
    foreach (def in ::Legends.Runes.Defs) {
        // Resiliencia no tiene EffectValues: Legends la retiró («not supposed to drop»).
        if (!("EffectValues" in def)) continue;
        local d = def;
        compruebaRuna(d.Name + ".Tooltip", d.Tooltip, @() ::Legends.Runes.getTooltip(objeto, d));
        if ("ShortTooltip" in d)
            compruebaRuna(d.Name + ".ShortTooltip", d.ShortTooltip, @() ::Legends.Runes.getTooltip(objeto, d, true));
        compruebaRuna(d.Name + ".RuneTooltip", d.RuneTooltip, @() ::Legends.Runes.getRuneTooltip(d, false));
    }
} else {
    // Legends 19: cada runa trae sus getTooltip y getRuneTooltip.
    local runas = [];
    ::Legends.Rune <- {};
    ::Legends.Runes <- {Target = {Weapon = 0, Helmet = 1, Shield = 2, Armor = 3},
                        add = function ( _r ) { runas.push(_r); return runas.len() - 1; }};
    foreach (f in ["runes_weapon", "runes_helmet", "runes_shield", "runes_armor"]) dofile(fuente + "config/" + f + ".nut", true);
    foreach (r in runas) {
        local runa = r;
        foreach (campo, metodo in {Tooltip = "getTooltip", RuneTooltip = "getRuneTooltip"}) {
            if (!(metodo in runa)) continue;
            local m = metodo;
            compruebaRuna(runa.Name + "." + campo, runa[campo], @() runa[m](objeto));
        }
    }
}
print("  runas en castellano: " + cuentaRunas.bien + " / " + cuentaRunas.n + "\n");

print("=== línea de grupos de ventajas (afterHooks/perk_tooltips.nut) ===\n");
local perks = ["LegendAnchor", "LegendFirstBlood", "LegendBallistics", "LegendBackswing", "LegendDebilitate"];
::Const.Perks <- {
    ShieldTree = {Name = "Shield", Tree = [[0, 1]]},
    SwordTree = {Name = "Sword", Tree = [[1, 2]]},
    AxeTree = {Name = "Axe", Tree = [[2]]},
    MaceTree = {Name = "Mace", Tree = [[2]]},
    InventorClassTree = {Name = "Inventor", Tree = [[3]]},
    BowTree = {Name = "Bow", Tree = []},
    PerkDefObjects = perks.map(@(c) {Const = c, Tooltip = ""})
};
// El castellano esperado: la descripción del par, los saltos que haya puesto
// Legends y la línea con cada grupo traducido por su par, en el orden en que
// Legends los haya enumerado.
local GRUPO = "[color=#0b0084]From the ";
local function esperado( _tooltip, _desc ) {
    local i = _tooltip.find(GRUPO), j = _tooltip.find(" perk group", i), k = i;
    while (k > 0 && _tooltip[k - 1] <= ' ') k--;
    local nombres = Str.split(" or ", _tooltip.slice(i + GRUPO.len(), j));
    local lista = nombres;
    if (nombres.len() > 1) {
        lista = Str.split(", ", nombres[0]);
        lista.push(nombres[1]);
    }
    // Tres grupos tienen nombre propio, distinto del par global del juego base.
    local propios = {Sword = "Espada", Polearm = "Arma de asta", Sturdy = "Recio"};
    local es = lista.map(@(g) g in propios ? propios[g] : ::Rosetta.translate(g));
    local cab = es.len() == 1 ? "Del grupo de ventajas " + es[0]
        : "De los grupos de ventajas " + Str.join(", ", es.slice(0, -1)) + " o " + es.top();
    return _desc + _tooltip.slice(k, i) + "[color=#0b0084]" + cab + "[/color]";
}
local crudos = clone ::Const.Strings.PerkDescription;
// Legends 20: al cargar recorre los trasfondos para ver si alguno revienta
// (::Legends.Backgrounds.getStats); sin trasfondos no hace nada. Y cambia
// this.MSU.String.replace por ::String.replace.
::Legends.Background <- {};
if (!("String" in getroottable())) ::String <- {replace = ::MSU.String.replace};
foreach (vuelta in ["primera carga", "vuelta al menú principal"]) {
    dofile(fuente + "afterHooks/perk_tooltips.nut", true);
    foreach (i, c in perks) {
        local tt = ::Const.Perks.PerkDefObjects[i].Tooltip;
        if (tt == "") continue;  // ventaja sin grupo en este árbol de prueba
        comprueba(vuelta + ", " + c + ": una sola línea de grupos", Str.split(GRUPO, tt).len() - 1, 1);
        // translatePerk y el tooltip de la ventaja traducen el Tooltip entero.
        local es = esDe(crudos[c]);
        if (es == null) { comprueba(vuelta + ", " + c + " tiene par", "no", "sí"); continue; }
        comprueba(vuelta + ", " + c, ::Rosetta.translate(tt), esperado(tt, original(es, [])));
    }
}

print("=== tienda de entrenamiento y de reparaciones ===\n");
local verde = "[color=#00ff01]";
foreach (caso in [
    ["After practicing Short Guard for hours, Hackett feels ready for a fight and gains " + verde + "120[/color] XP.",
     "Tras practicar la Guardia corta durante horas, Hackett se siente a punto para pelear y gana " + verde + "120[/color] de experiencia."],
    ["After practicing hand to hand combat as long as possible, Hackett el Valiente is ready for a scrap and gains a " + verde + "10%[/color] xp increase for the next battle.",
     "Tras practicar combate cuerpo a cuerpo todo lo posible, Hackett el Valiente está a punto para una buena trifulca y gana un " + verde + "10%[/color] más de experiencia en la próxima batalla."],
    ["Hackett finds a stance that feels more natural and gains " + verde + "80[/color] XP.",
     "Hackett encuentra una postura que le resulta más natural y gana " + verde + "80[/color] de experiencia."],
    ["Hackett is ready to learn more in the next battle and gains a " + verde + "10%[/color] xp increase for the next battle.",
     "Hackett tiene ganas de aprender más en la próxima batalla y gana un " + verde + "10%[/color] más de experiencia en la próxima batalla."],
]) comprueba(caso[0], ::Rosetta.translate(caso[0]), caso[1]);
local rep = "This tent repairs damaged items in your stash and equipped fighers. Equipment is repaired one item at time in the order they were queued.At the end of a battle, any damaged equipped gear is added to the front of the repair queue.\n\nItems will repair very slowly when not camped. Camping increases the speed even with no one assigned. Default repair speed is based on game combat difficulty.The more people assigned to the repair tent, the quicker the repairs. Mercenaries with repair skills increase the speed even further and may save you tools.\n\nBuying an upgraded tent from a settlement will increase repair speed by " + verde + "33%[/color] and increase tool efficiency by " + verde + "33%[/color] (1 tool repairs 20 instead of 15).";
local r = ::Rosetta.translate(rep);
comprueba("tienda de reparaciones en castellano", r.find("Esta tienda repara") == 0 && r.find(verde + "33%[/color] (1 herramienta") != null, true);

print("=== reglas que casaban con cualquier frase ===\n");
local azul = "[color=#1e468f]";
foreach (caso in [
    ["Something nobody translated and left alone", "Something nobody translated and left alone"],
    ["Something nobody translated on purpose", "Something nobody translated on purpose"],
    ["Hackett finds something nobody translated", "Hackett finds something nobody translated"],
    // Con " has ": el rasgo de foso de la 1.0.1 ya traduce su propio texto, así
    // que la guardia va con una frase que no es de nadie.
    ["This character has done something nobody translated and did so twice.",
     "This character has done something nobody translated and did so twice."],
    [azul + "Hackett[/color] imbued " + azul + "Bors[/color]", azul + "Hackett[/color] imbuyó de poder a " + azul + "Bors[/color]"],
    [azul + "Hackett[/color] levitated " + azul + "Bors[/color] leaving them free to move", azul + "Hackett[/color] hizo levitar a " + azul + "Bors[/color], que ahora puede moverse libremente"],
    [azul + "Hackett[/color] levitated " + azul + "Bors[/color]", azul + "Hackett[/color] hizo levitar a " + azul + "Bors[/color]"],
    [azul + "Hackett[/color] gives Venda to " + azul + "Bors[/color]", azul + "Hackett[/color] da Venda a " + azul + "Bors[/color]"],
    ["Hackett finds Pergamino antiguo", "Hackett encuentra Pergamino antiguo"],
    ["Hackett receives a Prosthetic Ear", "Hackett recibe " + ::Rosetta.translate("Prosthetic Ear")],
]) comprueba(caso[0], ::Rosetta.translate(caso[0]), caso[1]);
foreach (clase in ["scripts/items/legend_armor/legend_armor", "scripts/items/legend_helmets/legend_helmet"]) {
    local q = {};
    q.setdelegate({_set = function ( _k, _v ) { this.rawset(_k, _v); }});
    enganches[clase](q);
    comprueba(clase + ".makeName", q.makeName(@() "Hombreras de cuero on Sobrevesta acolchada")(),
              "Hombreras de cuero sobre Sobrevesta acolchada");
}

print("=== nombres de grupo propios (Sword, Polearm, Sturdy) ===\n");
local linea = "Hola.\n[color=#0b0084]";
foreach (caso in [
    ["Sword perk group", "Del grupo de ventajas Espada"],
    ["Shield or Sword perk groups", "De los grupos de ventajas Escudo o Espada"],
    ["Polearm, Shield or Axe perk groups", "De los grupos de ventajas Arma de asta, Escudo o Hacha"],
    ["Shield, Axe, Mace or Sturdy perk groups", "De los grupos de ventajas Escudo, Hacha, Maza o Recio"],
    ["Shield, Berserker or Axe perk groups", "De los grupos de ventajas Escudo, Berserker o Hacha"],
    // Dos que chocan, y cinco grupos: con las reglas del corpus se quedaban en inglés (28/12).
    ["Sword or Polearm perk groups", "De los grupos de ventajas Espada o Arma de asta"],
    ["Sparring, Trained, Fast, Juggler or Agile perk groups", "De los grupos de ventajas Práctica de combate, Entrenado, Rápido, Malabarista o Agilidad"],
]) comprueba("línea «" + caso[0] + "»", ::Rosetta.translate(linea + "From the " + caso[0] + "[/color]"),
             linea + caso[1] + "[/color]");
// Los pares globales no cambian: siguen siendo el objeto y el adjetivo.
foreach (en, es in {Sword = "Espada recta", Polearm = "Alabarda", Sturdy = "de recio porte"})
    comprueba("par global " + en, ::Rosetta.translate(en), es);
{
    local q = {};
    q.setdelegate({_set = function ( _k, _v ) { this.rawset(_k, _v); }});
    enganches["scripts/skills/backgrounds/character_background"](q);
    local filas = [{id = 1, type = "text", text = "Sword"}];
    q.extendKnownPerksTooltip(function ( _arr ) {
        foreach (g in ["Sword", "Polearm", "Sturdy", "Shield"]) _arr.push({id = 2, type = "textDualColumn", text = g});
    })(filas);
    comprueba("grupos conocidos del personaje",
              Str.join(", ", filas.map(@(f) ::Rosetta.translate(f.text))), "Espada recta, Espada, Arma de asta, Recio, Escudo");
    filas = [{id = 1, type = "text", text = "x"}];
    q.extendKnownPerksTooltip(function ( _arr ) {
        _arr.push({id = 2, type = "text", text = "\n[u]Weapon[/u]"});
        foreach (g in ["Trained", "Swordsman"]) _arr.push({id = 2, type = "textDualColumn", text = g});
        _arr.push({id = 3, type = "text", text = "\n[u]Enemy[/u]"});
    })(filas);
    comprueba("cabeceras y grupos sin par", Str.join("|", filas.slice(1).map(@(f) f.text)),
              "\n[u]Armas[/u]|Entrenado|Espadachín|\n[u]Enemigos[/u]");
    comprueba("tipo de trasfondo", ::Rosetta.translate("[color=%negative%]Background Type: Female, Crusader[/color]"),
              "[color=%negative%]Tipo de trasfondo: " + ::Rosetta._("Female") + ", " + ::Rosetta._("Crusader") + "[/color]");
    local terreno = q.getBackgroundDescriptionTooltip(@(_d) [
        {id = 6, type = "hint", text = "[u]Terrain Movement Modifiers[/u]"},
        {id = 6, type = "hint", icon = "ui/icons/tracking_disabled.png", text = "Swamps [color=#135213]+25%[/color]"}])(false);
    comprueba("línea de terreno", terreno[1].text, ::Rosetta._("Swamps") + " [color=#135213]+25%[/color]");
    // Línea de aptitudes: una descripción por grupo, para que el sorteo no importe.
    if (!("Math" in getroottable())) ::Math <- {rand = @(_a, _b) _a};
    local grupos = ["heavy armor", "light armor", "cloth armor"].map(@(d) {Descriptions = [d]});
    local aptitud = q.getPerkTreeGroupDescription(null);
    comprueba("aptitudes, un grupo", aptitud(grupos.slice(0, 1), "Likes wearing"), "Le gusta llevar armadura pesada.\n");
    comprueba("aptitudes, dos grupos", aptitud(grupos.slice(0, 2), "Likes wearing"),
              "Le gusta llevar armadura pesada y armadura ligera.\n");
    comprueba("aptitudes, tres grupos", aptitud(grupos, "Likes wearing"),
              "Le gusta llevar armadura pesada, armadura ligera y armadura de tela.\n");
    comprueba("aptitudes, sin prefijo", aptitud(grupos.slice(0, 1)), " armadura pesada.\n");
    comprueba("aptitudes, sin grupos", aptitud([], "Likes wearing"), "");
}
{
    local q = {};
    q.setdelegate({_set = function ( _k, _v ) { this.rawset(_k, _v); }});
    enganches["scripts/entity/tactical/legends_player_horserider"](q);
    local jinete = {m = {Name = ""}, getHorse = @() {getName = @() "Rocinante"}};
    q.setScenarioValues(function () { this.m.Name = "Hackett el Valiente and Rocinante"; }).call(jinete);
    comprueba("nombre del jinete y su caballo", jinete.m.Name, "Hackett el Valiente y Rocinante");
}
comprueba("ventaja del libro", ::Rosetta.translate("[leg_img](gfx/ui/perks/clarity.png,height=20px,width=20px)[/leg_img] [color=%perk%]Clarity[/color]"),
          "[leg_img](gfx/ui/perks/clarity.png,height=20px,width=20px)[/leg_img] [color=%perk%]" + ::Rosetta.translate("Clarity") + "[/color]");

print("=== textos montados con colores o format() ===\n");
::Const.UI.getColorized = @(_t, _c) "[color=" + _c + "]" + _t + "[/color]";
::Const.UI.Color.PositiveValue <- "#135213";
if (!existe(getenv("LEGENDS_DIR") + "/scripts/entity/world/camp/buildings/hunter_building.nut"))
    print("  sin hunter_building.nut: Legends 20 quitó el campamento de caza\n");
else {
    // La descripción de la Cocina del campamento sale del getDescription real de Legends.
    local f = file(getenv("LEGENDS_DIR") + "/scripts/entity/world/camp/buildings/hunter_building.nut", "r");
    local src = "", b = f.readblob(f.len());
    foreach (c in b) src += c.tochar();
    local ini = src.find("local desc"), fin = src.find("return desc;", ini);
    ::Const.HuntingLoot <- {ExpertHunterBackgrounds = [0, 1], RequiredBackgrounds = ["Hunter", "Poacher"]};
    local r = ::Rosetta.translate(compilestring(src.slice(ini, fin + "return desc;".len()))());
    comprueba("Cocina del campamento en castellano", r.find("Las partidas de caza") == 0
              && r.find("[color=#1e468f]Destiladores[/color]") != null && r.find(::Rosetta._("Hunter") + " y " + ::Rosetta._("Poacher") + "\n\nTrasfondos de cocina") != null, true);
}
foreach (caso in [
    // skill.getName() ya llega traducido (Rosetta engancha getName de las habilidades):
    // un <skill:t> sobre el nombre en castellano tumbaría la regla.
    ["Hackett has received a " + ::Rosetta.translate("Voice of Davkul"), "Hackett ha recibido " + ::Rosetta.translate("Voice of Davkul")],
    ["Hackett and Bors leave your party", "Hackett and Bors abandonan tu grupo"],
    ["You spend [color=#ff0001]12[/color] Tools and Supplies", "Gastas [color=#ff0001]12[/color] Herramientas y suministros"],
    ["[color=#135213]15%[/color] Favoured Enemy (also grants [color=#135213]+15%[/color] max damage)",
     "[color=#135213]15%[/color] Enemigo predilecto (además otorga [color=#135213]+15%[/color] de daño máximo)"],
    ["[color=%negative%]Can't loot any equipment from this entity[/color]", "[color=%negative%]No se puede saquear su equipo[/color]"],
    ["<span style=\"color:%negative%;\"><u>No Brewers</u></span>", "<span style=\"color:%negative%;\"><u>Sin destiladores</u></span>"],
    // Reglas con la captura dentro de una etiqueta: claves.nut las archiva bajo una palabra real.
    ["[color=%positive%]3[/color] Perk point", "[color=%positive%]3[/color] punto de ventaja"],
    ["[color=%negative%]-2[/color] Vision", "[color=%negative%]-2[/color] Visión"],
    ["+[color=%positive%]10%[/color] Melee Damage", "+[color=%positive%]10%[/color] Daño cuerpo a cuerpo"],
    ["Preset Slot 8", "Ranura de preajuste 8"],
    // QA del 22/10.
    ["Contract Category: [color=%positive%]Battle[/color]", "Categoría del contrato: [color=%positive%]Batalla[/color]"],
    ["Successful hunt will take approximately [color=%positive%]inf[/color] hours.", "Sin nadie asignado a la tienda, la caza no terminará nunca."],
    ["Shieldmaiden", "Doncella escudera"],
    ["His wife's cherished [color=#0237bd]Ceremonial Staff[/color] has been stolen. This nobleman needs you to track it down or he'll never hear the end of it.",
     "Han robado [color=#0237bd]" + ::Rosetta._("Ceremonial Staff") + "[/color], la posesión más querida de la esposa de este noble. Necesita que des con ella o tendrá que oír reproches el resto de su vida."],
]) comprueba(caso[0], ::Rosetta.translate(caso[0]), caso[1]);
{
    // La negociación por objetos suma la entrada y el apéndice (contract_template_items.nut).
    local src = "", f = file(fuente + "!!config/contract_template__flavors_items.nut", "r"), b = f.readblob(f.len());
    foreach (ch in b) src += ch.tochar();
    ::Legends.ContractTemplate <- {};
    compilestring(src)();
    local h = ::Legends.ContractTemplate.Items.FlavorCampHuman;
    local r = ::Rosetta.translate(h.IsNegotiatingText + h.MultipleOfferAppendix);
    comprueba("negociación por objetos en castellano", r.find("este montón de %reward_item_count% objetos") != null && r.find("Yes. Good") == null, true);
}
{
    // Los consejos del campamento: uno por párrafo, cabecera y términos en color.
    local q = {};
    q.setdelegate({_set = function ( _k, _v ) { this.rawset(_k, _v); }});
    enganches["scripts/encounters/encounter"](q);
    ::Const.TipOfTheDay <- ["If you are having trouble killing trees, try bringing axes.",
        "Shields take minor damage each time they are used to deflect an attack, shield expert reduces this damage significantly."];
    local orig = @(_t, _f = true) "original: " + _t;
    local enc = {m = {Type = "encounter.legend_tips_encounter"}};
    local bt = q.buildText(orig);
    local primero = bt.call(enc, "Here are some tips for you:\n- a\n- b");
    comprueba("consejos: segundo clic igual", bt.call(enc, primero), primero);
    comprueba("consejos: el título va al original", bt.call(enc, "Tips"), "original: Tips");
    comprueba("consejos: otro encuentro va al original", bt.call({m = {Type = "x"}}, "Here are some tips for you:"), "original: Here are some tips for you:");
    local az = "[color=#6f91c9]";
    comprueba("consejos del campamento", primero,
        az + "Aquí tienes algunos consejos:[/color]\n\n- Si te cuesta matar árboles, intenta llevar hachas.\n\n- Los escudos sufren un daño leve cada vez que se usan para desviar un ataque; la "
        + az + "ventaja[/color] Experto en escudos reduce considerablemente ese daño.");
    comprueba("consejos apuntados como ya traducidos", primero in ::BattleBrothersEs.Hechos, true);
}

{
    // El tooltip táctico de Jimmy's Tooltips: cabeceras y lista de ventajas.
    local f = @(_t) "[u][size=14]" + _t + "[/size][/u]";
    local filas = ::Legends.JimmysTooltips.modTacticalTooltip([
        {id = 150, type = "text", text = f("Status perks")},
        {id = 300, type = "text", text = f("Perks")},
        {id = 301, type = "text", icon = "ui/icons/perks.png", text = "[color=%negative%]F[/color]earsome, [color=%negative%]R[/color]otation"},
        {id = 400, type = "text", text = f("Equipped Items:")},
        {id = 701, type = "text", text = "Throwing Spear Ammo: infinite"},
        {id = 700, type = "hint", text = f("Chance to loot equipment:")},
        // Lo nuevo de Legends 20.
        {id = 100, type = "text", text = f("Status effects")},
        {id = 250, type = "text", text = f("Immunities")},
        {id = 199, type = "text", icon = "ui/icons/immunity.png", text = "[color=%negative%]S[/color]tun, [color=%negative%]K[/color]nockback"},
        {id = 700, type = "text", text = f("Items on the ground")},
        {id = 700, type = "text", text = f("Item on the ground")}], null, null);
    comprueba("JT: cabecera de estado", filas[0].text, f("Ventajas de estado"));
    comprueba("JT: cabecera de ventajas", filas[1].text, f("Ventajas"));
    comprueba("JT: lista de ventajas", filas[2].text, "[color=%negative%]T[/color]emible, [color=%negative%]R[/color]otación");
    comprueba("JT: objetos equipados sin dos puntos", filas[3].text, f("Objetos equipados"));
    comprueba("JT: munición", filas[4].text, "Throwing Spear Munición: infinita");
    comprueba("JT: botín", filas[5].text, f("Probabilidad de saquear el equipo"));
    comprueba("JT: efectos de estado", filas[6].text, f("Efectos de estado"));
    comprueba("JT: inmunidades", filas[7].text, f("Inmunidades"));
    comprueba("JT: lista de inmunidades", filas[8].text, "[color=%negative%]A[/color]turdir, [color=%negative%]E[/color]mpujones");
    comprueba("JT: objetos en el suelo", filas[9].text, f("Objetos en el suelo"));
    comprueba("JT: objeto en el suelo", filas[10].text, f("Objeto en el suelo"));
    // Los ajustes sin nombre de la página «Tooltips / UI».
    comprueba("JT: ajuste DefaultTooltip con nombre", ajustesJimmy.DefaultTooltip.Name, "Ficha por defecto");
    comprueba("JT: ajuste ItemDurability con nombre", ajustesJimmy.ItemDurability.Name, "Durabilidad de objetos");
}

comprueba("tropa con cifra exacta", ::Rosetta.translate("2 Ancient Auxiliaries"), "2 Soldados auxiliares ancestrales");

{
    // Las tiendas del campamento: traducidas, con cifras y términos en color,
    // y apuntadas como ya hechas.
    local q = {};
    q.setdelegate({_set = function ( _k, _v ) { this.rawset(_k, _v); }});
    enganches["scripts/entity/world/camp/camp_building"](q);
    local en = "Repairing equipment takes tools. Break down and reuse equipment in your stash to create tools to repair other gear. Once an item reaches zero durability, it will be consumed and destroyed. Every 30 durability equals a tool. \n\nThe more people assigned to the tent, the quicker items will be salvaged. People with salvage skills increase the speed further.\n\nThe salvage tent can be upgraded by purchasing a salvage cart from a settlement merchant. An upgraded tent has a 15% increase in salvage speed and every 10 durability equals a tool.\n\nHolding Alt and right clicking on an item in your inventory can send it to your repair or salvage queues";
    local filas = q.getTooltip(@() [{id = 1, type = "title", text = "x"}, {id = 2, type = "description", text = en}]).call({});
    local s = filas[1].text, az = "[color=#1e468f]", ve = "[color=#135213]";
    print("  tienda de desguace: " + s + "\n");
    comprueba("campamento: herramientas en color", s.find(az + "herramientas[/color]") != null, true);
    comprueba("campamento: durabilidad en color", s.find(az + "durabilidad[/color]") != null, true);
    comprueba("campamento: tienda mejorada en color", s.find(az + "tienda mejorada[/color]") != null, true);
    comprueba("campamento: 15% en color", s.find(ve + "15%[/color]") != null, true);
    comprueba("campamento: 30 en color", s.find(ve + "30[/color]") != null, true);
    comprueba("campamento: apuntada como hecha", s in ::BattleBrothersEs.Hechos, true);
    local sinPar = q.getTooltip(@() [{type = "description", text = "Zzz no pair 15%"}]).call({});
    comprueba("campamento: sin par, intacta", sinPar[0].text, "Zzz no pair 15%");
}

{
    // Requisitos del séquito de Legends (getRequirementsForUI).
    local o = {m = {ID = "follower.x"}, getRequirementsForUI = @() [{Text = "Discovered a legendary location", IsSatisfied = false}]};
    enganches["retinue/follower"](o);
    local r = o.getRequirementsForUI()[0].Text;
    comprueba("séquito: requisito traducido", r != "Discovered a legendary location" && r == ::Rosetta.translate("Discovered a legendary location"), true);
}

{
    // Título de encuentro (getUITitle) y oponente del obituario.
    local q = {};
    q.setdelegate({_set = function ( _k, _v ) { this.rawset(_k, _v); }});
    enganches["scripts/encounters/encounter"](q);
    comprueba("título de encuentro traducido", q.getUITitle(@() "Walking through the market...")(), ::Rosetta.translate("Walking through the market..."));
    local s = {MostPowerfulVanquished = "a Bandit Rabble Poacher"};
    local o = {m = {LifetimeStats = s}, getRosterTooltip = @() this.m.LifetimeStats.MostPowerfulVanquished};
    enganches["entity/tactical/player"](o);
    comprueba("obituario: oponente traducido", o.getRosterTooltip(), "un cazador furtivo de la chusma");
    comprueba("obituario: cabeza con cola ya traducida",
        ::Rosetta.translate("With the company for 3 days. El oponente más poderoso que venció fue un cazador furtivo de la chusma.").find("With the company") == null, true);
    comprueba("Hired by con nombre que no cambia", ::Rosetta.translate("Hired by Harlingen"), "Contratados por Harlingen");
    comprueba("renombre del campamento", ::Rosetta.translate("Your company lacks the renown necessary to accommodate more equipment in your camp. Attain at least 'Reputable' (1400) renown in order to unlock this space. Gain renown by completing ambitions and contracts, as well as by winning battles.").find("Your company") == null, true);
    comprueba("You gain a con artículo inglés", ::Rosetta.translate("You gain a Pico militar"), "Ganas Pico militar");
}

comprueba("objeto con runas", ::Rosetta.translate("Arming Sword[color=#bf2aac] (Runed)[/color]").find("(Runed)") == null, true);

{
    // Si una versión de Legends quita o renombra una función, su enganche no
    // hace nada: la clase carga sin error.
    local vacio = {m = {ID = "x"}};
    local ok = true;
    foreach (ruta in ["ui/screens/loading/loading_screen", "states/world/asset_manager", "entity/tactical/player"])
        try { enganches[ruta](vacio); } catch (e) { ok = false; print("  " + ruta + ": " + e + "\n"); }
    comprueba("enganche sin la función de Legends no falla", ok, true);
}

comprueba("factor de acierto con la descripción inglesa", ::Rosetta.translate("Line of fire blocked\n([color=%negative%]-25%[/color] Total hit chance)").find("Line of fire") == null, true);

{
    // Nombres de ventaja con el color legible y lugares legendarios línea a línea.
    comprueba("color de ventaja legible", ::Legends.tooltip("Si tienes [color=%perk%]Implacable[/color]").find("#00594a") != null, true);
    local t = ::Rosetta.translate("[img]gfx/ui/events/event_16.png[/img] These locations are missing:\nSunken Library\nThe Oracle\n\nIf you're not concerned about them, you can continue playing.");
    comprueba("lugares legendarios en castellano", t.find("missing") == null && t.find("Oracle") == null && t.find("concerned") == null, true);
}

// Funciones que Legends rehace en la instancia (mods_hookNewObject y Once):
// el enganche se registra después del suyo y traduce lo que devuelven.
{
    // El árbol de ventajas es compartido: el enganche tiene que devolver copias.
    local arbol = [[{ID = "perk.a", Name = "Pathfinder"}, {ID = "perk.b", Name = "Relentless"}]];
    // Legends 20: el árbol de profesiones y las velocidades del campamento.
    local alcohol = "\nAny camp worth its salt has an alcohol still fashioned out of whatever could be pulled together.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Craft alcohol while camping.\n\n• Increases the crafting speed of alcohol.\n";
    local profesiones = [[{ID = "profession.legend_alcohol_preparation", Name = "Alcohol Preparation", Tooltip = alcohol}]];
    local o = {addStatsToUIData = function (_e, _t) { _t.moraleLabel <- "Steady"; },
        convertCampaignStorageToUIData = @(_m) {dayName = _m[0], legendsVersion = _m[1]},
        convertEntityToUIData = @(_e, _a) {perkTree = arbol, professionTree = profesiones,
            CampWorkSpeeds = [{Name = "Salvaging", Speed = 100}, {Name = "Repairing", Speed = 90}]},
        convertEntityHireInformationToUIData = @(_e) {perkTree = arbol, professionTree = profesiones}};
    enganches["ui/global/data_helper"](o);
    local t = {};
    o.addStatsToUIData(null, t);
    comprueba("etiqueta de moral traducida", t.moraleLabel != "Steady" && t.moraleLabel == ::Rosetta.translate("Steady"), true);
    foreach (caso in [
        [["Day 14 (Veteran/Expert Ironman)", "Legends Version: 19.4.22"],
         [::Rosetta._("Veteran"), ::Rosetta._("Expert")], "Día 14 (%s/%s, Hombre de hierro)", "Versión de Legends: 19.4.22"],
        [["Day 3 (Beginner/Legendary)", ""], [::Rosetta._("Beginner"), ::Rosetta._("Legendary")], "Día 3 (%s/%s)", ""],
    ]) {
        local r = o.convertCampaignStorageToUIData(caso[0]);
        comprueba("partida guardada: " + caso[0][0], r.dayName, format(caso[2], caso[1][0], caso[1][1]));
        comprueba("partida guardada: versión", r.legendsVersion, caso[3]);
    }
    comprueba("partida guardada: dificultades traducidas", ::Rosetta._("Veteran") != "Veteran" && ::Rosetta._("Legendary") != "Legendary", true);
    foreach (fn, r in [o.convertEntityToUIData(null, null), o.convertEntityHireInformationToUIData(null)])
        comprueba("árbol de ventajas (" + ["ficha", "contratación"][fn] + ")", r.perkTree[0][0].Name + ", " + r.perkTree[0][1].Name,
                  ::Rosetta.translate("Pathfinder") + ", " + ::Rosetta.translate("Relentless"));
    comprueba("árbol de ventajas: nombre traducido", ::Rosetta.translate("Pathfinder") != "Pathfinder", true);
    comprueba("árbol de ventajas: el original no cambia", arbol[0][0].Name, "Pathfinder");
    foreach (fn, r in [o.convertEntityToUIData(null, null), o.convertEntityHireInformationToUIData(null)]) {
        local donde = ["ficha", "contratación"][fn];
        comprueba("profesión: nombre (" + donde + ")", r.professionTree[0][0].Name, "Preparación de alcohol");
        comprueba("profesión: descripción traducida (" + donde + ")", r.professionTree[0][0].Tooltip.find("Any camp") == null
            && r.professionTree[0][0].Tooltip == ::Rosetta._(alcohol), true);
    }
    comprueba("profesión: el original no cambia", profesiones[0][0].Name, "Alcohol Preparation");
    local velocidades = o.convertEntityToUIData(null, null).CampWorkSpeeds;
    comprueba("velocidades del campamento", velocidades[0].Name + ", " + velocidades[1].Name, "Desguace, Reparación");
    local renombre = [{id = 1, type = "title", text = "Insufficient Renown"}];
    local cambio = [{id = 1, type = "title", text = "Switch to Wooden Shield"},
        {id = 2, type = "description", text = "Quickly switch to another item from your bag"},
        {id = 3, type = "text", text = "Costs [b][color=%positive%] 4[/color][/b] AP to switch"}];
    local te = {onQueryUIElementTooltipData = @(_e, _id, _o) clone renombre, onQueryFollowerTooltipData = @(_f) clone renombre,
        onQueryUIProfessionTooltipData = @(_e, _p) [{id = 1, type = "title", text = "Alcohol Preparation"}],
        onQuerySkillTooltipData = @(_e, _s) _s == "objeto" ? cambio.map(@(f) clone f) : [{id = 1, type = "title", text = "Insufficient Renown"}]};
    enganches["ui/screens/tooltip/tooltip_events"](te);
    comprueba("tooltip propio de Legends (obituario)", te.onQueryUIElementTooltipData(0, "x", "y")[0].text, "Renombre insuficiente");
    // El pergamino: la frase montada con format y el nombre del personaje.
    {
        local q = {};
        q.setdelegate({_set = function ( _k, _v ) { this.rawset(_k, _v); }});
        enganches["scripts/items/misc/legend_scroll_item"](q);
        comprueba("pergamino: experiencia", q.applyScrollEffect(@(_r, _a) "Hans gains [color=#135213]125[/color] experience.")(3, null),
            "Hans obtiene [color=#135213]125[/color] de experiencia.");
        local efecto = q.applyScrollEffect(@(_r, _a) "Hans gains [color=#8f1e1e]Dodge[/color] effect that lasts for at least 3 battles.")(2, null);
        comprueba("pergamino: el efecto, con su nombre", efecto, "Hans obtiene el efecto [color=#8f1e1e]" + ::Rosetta._("Dodge") + "[/color], que dura al menos 3 batallas.");
        comprueba("pergamino: nada", q.applyScrollEffect(@(_r, _a) "Nothing happens.")(0, null) != "Nothing happens.", true);
    }
    // Las habilidades del caído (20.0.10): Legends quita los «%» de la descripción.
    {
        local habilidades = {
            ["scripts/skills/injury_permanent/brain_damage_injury"] = "A hard hit to the head shook some things up and didn\'t exactly benefit this character\'s cognitive skills. On the bright side, %they% may now be just too stupid to realize when it\'s time to run.",
            ["scripts/skills/traits/legend_arena_invictus_trait"] = "With a single fist raised, %fullname% stops the crowd cheering. With both raised, they shout %their% name from the stands. Gladiators rather wrestle a Lindwurm than fight %them% in the arena.",
            ["scripts/skills/traits/sin_par"] = "Untouched text."};
        local habia = "new" in getroottable() ? ::new : null;
        ::new <- @(_s) {m = {Description = habilidades[_s]}, getID = @() _s};
        local ob = {onQueryUIElementTooltipData = @(_e, _s, _o) [{id = 1, type = "title", text = "Dodge"},
            {id = 2, type = "description", text = ::std.Str.replace(habilidades[_s], "%", "")}]};
        enganches["ui/screens/tooltip/tooltip_events"](ob);
        local da = @(_s) ob.onQueryUIElementTooltipData(null, _s, null)[1].text;
        local cerebro = da("scripts/skills/injury_permanent/brain_damage_injury");
        comprueba("obituario: lesión con género neutro", cerebro.find("demasiado estúpido para darse cuenta") != null, true);
        local invicto = da("scripts/skills/traits/legend_arena_invictus_trait");
        comprueba("obituario: rasgo sin nombre", invicto.find("este personaje acalla") != null && invicto.find("a él en la arena") != null
            && invicto.find("%") == null, true);
        comprueba("obituario: sin «%» no se toca", da("scripts/skills/traits/sin_par"), "Untouched text.");
        if (habia != null) ::new <- habia; else delete ::new;
    }
    comprueba("tooltip propio de Legends (séquito)", te.onQueryFollowerTooltipData(3)[0].text, "Renombre insuficiente");
    comprueba("tooltip de profesión (Legends 20)", te.onQueryUIProfessionTooltipData(1, "profession.x")[0].text, "Preparación de alcohol");

    // Las 89 descripciones, con la línea del árbol que les suma el fichero real
    // de afterHooks: en la ficha (professionTree) y en la consulta del tooltip.
    local P = ::Legends.Professions, defs = [];
    foreach (k, d in ::Const.Strings.ProfessionDescription)
        defs.push({Const = k, ID = "profession." + k, Name = "Dodge", Tooltip = d, Script = ""});
    P.ProfessionDefObjects = defs;
    local todos = [];
    foreach (i, d in defs) todos.push(i);
    P.Trees = {DefaultProfessionTree = [todos], OrganizedProfessionTree = [[0]], TrainerProfessionTree = [[1]], SweetTalkerProfessionTree = [[1]]};
    ::Legends.DefsHelpers <- {tokenizeConst = @(_k) [{Default = "Default", Organized = "Organized", Trainer = "Trainer", Sweet = "Sweet"}[
        Str.startswith(_k, "Sweet") ? "Sweet" : _k.slice(0, _k.find("Profession"))]]};
    local crudas = clone ::Const.Strings.ProfessionDescription;
    foreach (vuelta in [1, 2]) {   // Legends rehace la línea en cada paso por el menú
        dofile(fuente + "afterHooks/profession_tooltips.nut", true);
        foreach (d in defs) d.Tooltip = ::Const.Strings.ProfessionDescription[d.Const];
        profesiones = [defs];
        local fila = o.convertEntityToUIData(null, null).professionTree[0], bien = 0;
        foreach (i, d in defs) {
            local cab = esDe(crudas[d.Const]);
            if (comprueba("profesión " + d.Const + " tiene par", cab != null, true, true)
                && comprueba("profesión " + d.Const, fila[i].Tooltip.find(strip(cab)) == 0 && fila[i].Tooltip.find("profession tree") == null, true, true)) bien++;
        }
        comprueba("profesiones en castellano, vuelta " + vuelta, bien + "/" + defs.len(), defs.len() + "/" + defs.len());
        local cola = function (_i) { local t = fila[_i].Tooltip; return t.slice(t.find("[color=#0b0084]")); }
        comprueba("un árbol", cola(2), "[color=#0b0084]Del árbol de profesiones Básico[/color]");
        comprueba("dos árboles, con «u»", cola(0), "[color=#0b0084]De los árboles de profesiones Básico u Organizado[/color]");
        local tres = cola(1);
        comprueba("tres árboles", tres.find("Básico") != null && tres.find("Entrenador") != null && tres.find("Zalamero") != null
            && tres.find(" o ") != null && tres.find(", ") != null, true);
    }
    // En la hoja del personaje la ficha llega por ::Legends.tooltip, en inglés.
    {
        local fila = o.convertEntityToUIData(null, null).professionTree[0], bien = 0;
        foreach (i, d in defs) if (::Legends.tooltip(d.Tooltip, []) == original(fila[i].Tooltip, [])) bien++;
        comprueba("profesiones en la hoja del personaje", bien + "/" + defs.len(), defs.len() + "/" + defs.len());
    }
    local crudo = defs[0].Tooltip, visto = null;
    ::Tactical <- {getEntityByID = @(_id) {getBackground = @() {getProfession = @(_p) defs[0]}}};
    local consulta = {general_queryUIProfessionTooltipData = function (_e, _p) {
        if (_p == "falla") throw "fallo de Legends";
        return [{id = 2, type = "description", text = defs[0].Tooltip}];
    }};
    enganches["ui/screens/tooltip/tooltip_events"](consulta);
    comprueba("consulta de profesión", consulta.general_queryUIProfessionTooltipData(1, "x")[0].text,
              o.convertEntityToUIData(null, null).professionTree[0][0].Tooltip);
    comprueba("consulta de profesión: el original no cambia", defs[0].Tooltip, crudo);
    try { consulta.general_queryUIProfessionTooltipData(1, "falla"); } catch (e) { visto = e; }
    comprueba("consulta de profesión: el fallo de Legends sale igual", visto, "fallo de Legends");
    comprueba("consulta de profesión: y el original tampoco cambia", defs[0].Tooltip, crudo);
    // Al contratar, una profesión de rama que el personaje no tiene en su árbol
    // sale de Branches.getProfession (la función real de Legends), que clona el
    // compartido en cada llamada: la consulta no recibe el objeto del pack.
    {
        local B = P.Branches, nombres = B.getNames;
        dofile(fuente + "helper/skills/profession_branches.nut", true);
        B.getNames = nombres;
        P.ProfessionDefs <- {}; P.LookupMap <- {}; B.Depth <- {};
        foreach (i, d in defs) { P.ProfessionDefs[d.Const] <- i; P.LookupMap[d.ID] <- d; }
        local pide = function (_id) { return ::Tactical.getEntityByID(1).getBackground().getProfession(_id); }
        ::Tactical.getEntityByID = @(_id) {getBackground = @() {m = {ProfessionTreeMap = {}}, getProfession = function (_p) {
            return _p in this.m.ProfessionTreeMap ? this.m.ProfessionTreeMap[_p] : ::Legends.Professions.Branches.getProfession(_p);
        }}};
        local rama = {general_queryUIProfessionTooltipData = function (_e, _p) {
            local p = pide(_p);
            if (_e == "falla") throw "fallo de Legends";
            return [{id = 2, type = "description", text = p.Tooltip}];
        }};
        enganches["ui/screens/tooltip/tooltip_events"](rama);
        local real = B.getProfession, id = defs[0].ID;
        comprueba("profesión de rama: Legends da un clon", pide(id) != pide(id), true);
        comprueba("profesión de rama: descripción en castellano", rama.general_queryUIProfessionTooltipData(1, id)[0].text,
                  o.convertEntityToUIData(null, null).professionTree[0][0].Tooltip);
        comprueba("profesión de rama: el compartido no cambia", defs[0].Tooltip, crudo);
        comprueba("profesión de rama: Legends recupera su función", B.getProfession == real, true);
        visto = null;
        try { rama.general_queryUIProfessionTooltipData("falla", id); } catch (e) { visto = e; }
        comprueba("profesión de rama: el fallo de Legends sale igual", visto, "fallo de Legends");
        comprueba("profesión de rama: y también recupera su función", B.getProfession == real && pide(id).Tooltip == crudo, true);
    }
    // El obituario con el código real de Legends: obituary_tooltips.nut saca la
    // descripción y tooltip_events.nut la pasa entera por ::Legends.tooltip
    // (patchTooltip), que resuelve los colores antes de que el pack la vea.
    {
        local ganchos = [], hook = ::mods_hookNewObject, nuevo = "new" in getroottable() ? ::new : null, tipos = {};
        ::mods_hookNewObject = @(_c, _f) ganchos.push(_f);
        foreach (f in ["obituary_tooltips", "tooltip_events"]) dofile(fuente + "hooks/ui/screens/tooltip/" + f + ".nut", true);
        ::mods_hookNewObject = hook;
        // ::String.replace es del motor y cambia todas las apariciones.
        local habiaTipos = "SkillType" in ::Const, cadenas = ::String;
        if (!habiaTipos) ::Const.SkillType <- {Background = 1, PermanentInjury = 2, TemporaryInjury = 4, Trait = 8, Perk = 16, Profession = 32};
        ::String <- {replace = @(_t, _a, _b) ::std.Str.replace(_t, _a, _b)};
        if (!("Obituary" in ::Legends)) ::Legends.Obituary <- {Tooltip = {}};
        local caidos = {}, TIPO = ::Const.SkillType;
        ::new <- @(_s) caidos[_s];
        local anade = function (_id, _tipo, _texto) {
            caidos["scripts/skills/" + _id] <- {m = {ID = _id, Description = _texto}, isType = @(_t) _t == _tipo,
                getID = @() _id, getName = @() "Dodge"};
        }
        P.LookupMap <- {};
        foreach (d in defs) { P.LookupMap[d.ID] <- d; anade(d.ID, TIPO.Profession, ""); }
        anade("cerebro", TIPO.PermanentInjury, "A hard hit to the head shook some things up and didn\'t exactly benefit this character\'s cognitive skills. On the bright side, %they% may now be just too stupid to realize when it\'s time to run.");
        anade("invicto", TIPO.Trait, "With a single fist raised, %fullname% stops the crowd cheering. With both raised, they shout %their% name from the stands. Gladiators rather wrestle a Lindwurm than fight %them% in the arena.");
        // Las consultas del juego base: las que Legends pisa tienen que existir.
        local ob = {}.setdelegate({_get = function (_k) { if (_k.find("ooltip") == null) throw null; return @(...) null; }});
        foreach (f in ["onQueryTile", "onQueryEntity", "onQueryRosterEntity", "onQuerySkill", "onQueryStatusEffect", "onQuerySettlementStatusEffect",
                       "onQueryUIItem", "onQueryUIPerk", "onQueryUIElement", "onQueryFollower", "general_queryUIElement", "general_queryUIPerk",
                       "strategic_queryTile", "strategic_queryUIItem", "tactical_queryUIItem"]) ob[f + "TooltipData"] <- @(...) null;
        foreach (f in ["addHintsToTooltip", "getEntityTooltip"]) ob["tactical_helper_" + f] <- @(...) null;
        foreach (f in ganchos) f.call(ob, ob);
        enganches["ui/screens/tooltip/tooltip_events"](ob);
        local da = @(_id) ob.onQueryUIElementTooltipData(null, "scripts/skills/" + _id, null)[1].text, bien = 0;
        // Con línea de árbol y sin ella; lo esperado es lo que enseña la ficha viva.
        foreach (linea in [true, false]) {
            foreach (d in defs) d.Tooltip = linea ? ::Const.Strings.ProfessionDescription[d.Const] : crudas[d.Const];
            local fila = o.convertEntityToUIData(null, null).professionTree[0];
            foreach (i, d in defs)
                if (comprueba("obituario: profesión " + d.Const, da(d.ID) == ::Legends.tooltip(fila[i].Tooltip)
                    && da(d.ID).find(strip(::Legends.tooltip(esDe(crudas[d.Const])))) == 0, true, true)) bien++;
        }
        comprueba("obituario: profesiones en castellano", bien, defs.len() * 2);
        foreach (d in defs) d.Tooltip = ::Const.Strings.ProfessionDescription[d.Const];
        comprueba("obituario real: lesión", da("cerebro").find("demasiado estúpido para darse cuenta") != null, true);
        comprueba("obituario real: rasgo", da("invicto").find("este personaje acalla") != null, true);
        if (nuevo != null) ::new <- nuevo; else delete ::new;
        if (!habiaTipos) delete ::Const.SkillType;
        ::String <- cadenas;
    }
    foreach (i, n in ["Meal Preparation", "Alcohol Preparation", "Hunting"]) defs[i].Name = n;
    local tr = @(_s) ::Rosetta.translate(_s);
    comprueba("ramas de una profesión", tr("Leads to " + P.Branches.getNames([0, 1], " and ")), "Conduce a Preparación de comidas y Preparación de alcohol");
    comprueba("requisitos de una profesión", tr("Locked until " + P.Branches.getNames([2, 0, 1], " or ") + " is learned"),
              "Bloqueado hasta aprender Caza, Preparación de comidas o Preparación de alcohol");

    // Factores de acierto que modGetHitFactors (hooks/skills/skill.nut) compone
    // con el efecto de la noche o del pantano (night_effect, swamp_effect).
    local resta = @(_n, _que) "[color=%negative%]-" + _n + "%[/color] " + _que;
    foreach (que in ["Fast Adaptation", "Underdog"]) comprueba("acierto: " + que, tr("30% " + que), "30% " + ::Rosetta._(que));
    comprueba("acierto: de noche", tr("Nighttime\n(" + resta(30, "Ranged Skill") + ")"), "De noche\n(" + tr(resta(30, "Ranged Skill")) + ")");
    foreach (que in ["Melee Skill", "Melee Defense", "Ranged Defense"]) {
        comprueba("acierto: " + que + " tiene par", tr(resta(25, que)) != resta(25, que), true);
        comprueba("acierto: en mal terreno, " + que, tr("On bad terrain (" + resta(25, que) + ")"), "En mal terreno (" + tr(resta(25, que)) + ")");
        comprueba("acierto: objetivo en mal terreno, " + que, tr("Target on bad terrain (" + resta(25, que) + ")"),
                  "Objetivo en mal terreno (" + tr(resta(25, que)) + ")");
    }

    // Las ventajas de un libro son un nombre suelto en color.
    comprueba("libro: ventaja en color", ::Legends.tooltip("[color=%perk%]Dodge[/color]"), "[color=" + PERK + "]Esquivar[/color]");
    comprueba("nombre en color sin par", ::Legends.tooltip("[color=%perk%]Xyzzy[/color]"), "[color=" + PERK + "]Xyzzy[/color]");
    comprueba("dos nombres en color", ::Legends.tooltip("[color=%perk%]Dodge[/color] [color=%perk%]Dodge[/color]"),
              "[color=" + PERK + "]Esquivar[/color] [color=" + PERK + "]Esquivar[/color]");

    // El envoltorio de ::Legends.tooltip traduce con ::Rosetta.translate, que en
    // el juego es la del preload (deja tal cual los textos de Hechos), no con
    // ::Rosetta._, que es la original de Rosetta.
    local translate = ::Rosetta.translate, llamadas = [];
    ::Rosetta.translate = function (_s, _id = null, _r = null) { llamadas.push(_s); return translate.call(::Rosetta, _s, _id, _r); };
    local fuera = ::Legends.tooltip("Steady");
    ::Rosetta.translate = translate;
    comprueba("::Legends.tooltip traduce con translate", llamadas.find("Steady") != null, true);
    comprueba("::Legends.tooltip: el texto sale traducido", fuera, ::Rosetta.translate("Steady"));
    comprueba("cambio de objeto de la bolsa", Str.join(" | ", te.onQuerySkillTooltipData(1, "objeto").map(@(f) f.text)),
        "Cambiar a Wooden Shield | Cambia rápidamente a otro objeto de tu bolsa | Cambiar cuesta [b][color=%positive%] 4[/color][/b] PA");
    comprueba("tooltip de habilidad, sin tocar", te.onQuerySkillTooltipData(1, "skill")[0].text, "Insufficient Renown");

    // El pago: lo que devuelve el envoltorio de Legends cuando el del base ya
    // ha puesto "Pago" (bloque inglés aparte y coronas de relleno).
    foreach (bolsa in [0, 500]) {
        local c = {m = {ID = "x", Payment = {Pool = bolsa}}};
        c.getUIBulletpoints <- @(_o = true, _p = true) [
            {title = "Pago", items = [{icon = "", text = "Obtendrás 100 coronas"}]},
            {title = "Payment", items = [{icon = "", text = "You gain 2x Collar de cuentas on completion"}], fixed = true}];
        enganches["contracts/contract"](c);
        local r = c.getUIBulletpoints();
        comprueba("pago con bolsa " + bolsa, Str.join(" | ", r.map(@(e) e.title + ": " + Str.join(", ", e.items.map(@(i) i.text)))),
                  "Pago: " + (bolsa == 0 ? "" : "Obtendrás 100 coronas, ") + "Ganas 2x Collar de cuentas al completar");
    }
}
foreach (clase in ["scripts/items/legend_armor/legend_armor_upgrade", "scripts/items/legend_helmets/legend_helmet_upgrade"]) {
    local q = {};
    q.setdelegate({_set = function ( _k, _v ) { this.rawset(_k, _v); }});
    enganches[clase](q);
    comprueba(clase + ".getArmorDescription", q.getArmorDescription(@() "Insufficient Renown")(), "Renombre insuficiente");
}

print("=== listas de Legends y frases con HTML ===\n");
local lista = ::Const.LegendMod.Language.arrayToText;
comprueba("lista con y", lista(["Hackett", "Bors", "Otto"]), "Hackett, Bors y Otto");
comprueba("lista con e", lista(["Hackett", "Ivo"]), "Hackett e Ivo");
comprueba("lista con y ante hie-", lista(["Hackett", "Hierro"]), "Hackett y Hierro");
comprueba("lista con u", lista(["Bors", "Otto"], "or"), "Bors u Otto");
comprueba("lista de trasfondos", lista(["Barbarian", "Poacher"], "or"), "Bárbaro o " + ::Rosetta._("Poacher"));
local c = @(_t) "[color=#1e468f]" + _t + "[/color]";
foreach (caso in [
    ["[color=#8f1e1e]Imported[/color] from " + c("Tuchow") + " to " + c("Berg"),
     "[color=#8f1e1e]Importado[/color] de " + c("Tuchow") + " a " + c("Berg")],
    ["[color=#8f1e1e]Imported[/color] from " + c("Tuchow") + " to " + c("Berg") + " via " + lista(["Ulm", "Ivo"]),
     "[color=#8f1e1e]Importado[/color] de " + c("Tuchow") + " a " + c("Berg") + " pasando por Ulm e Ivo"],
    ["Requires Hunt Tier 3", "Requiere nivel de caza 3"],
]) comprueba(caso[0], ::Rosetta.translate(caso[0]), caso[1]);
{
    local q = {};
    q.setdelegate({_set = function ( _k, _v ) { this.rawset(_k, _v); }});
    enganches["scripts/entity/world/camp/buildings/hunter_building"](q);
    local rojo = "<span style=\"color:%negative%; padding-left: 2rem;\">";
    local info = q.getInfo(@() [
        "Current mode: <span style=\"color:#1e468f;\">Hunt</span>",
        "Current biome: <span style=\"color:#1e468f;\">on the plains</span>",
        "<s>- Wolf (around 3 hours)</s>",
        rojo + "Requires Hunt Tier 2</span>",
        rojo + "Requires " + lista(["Hunter", "Poacher"], "or") + "</span>",
        "<u>Forageable</u>",
    ])();
    foreach (i, esperado in [
        "Modo actual: <span style=\"color:#1e468f;\">Caza</span>",
        "Bioma actual: <span style=\"color:#1e468f;\">en las llanuras</span>",
        "<s>" + ::Rosetta._("- Wolf (around 3 hours)") + "</s>",
        rojo + "Requiere nivel de caza 2</span>",
        rojo + "Requiere " + ::Rosetta._("Hunter") + " o " + ::Rosetta._("Poacher") + "</span>",
        "<u>Recolectable</u>",
    ]) comprueba("campamento de caza, línea " + i, info[i], esperado);

    // Legends 20: las mismas líneas salen del edificio de recolección.
    local g = {};
    g.setdelegate({_set = function ( _k, _v ) { this.rawset(_k, _v); }});
    enganches["scripts/entity/world/camp/buildings/gatherer_building"](g);
    local rojo20 = "<span style=\"color:%negative%; display: inline-block; padding-left: 2rem;\">";
    local info20 = g.getInfo(@() [
        "Hunting Tier: 2",
        "Current biome: <span style=\"color:#1e468f;\">on the plains</span>",
        rojo20 + "Requires Hunting Tier 3</span>",
        "No resources available in this location.",
    ])();
    foreach (i, esperado in [
        "Nivel de caza: 2",
        "Bioma actual: <span style=\"color:#1e468f;\">en las llanuras</span>",
        rojo20 + "Requiere nivel de caza 3</span>",
        "No hay recursos disponibles en este lugar.",
    ]) comprueba("recolección (Legends 20), línea " + i, info20[i], esperado);

    local bloque = @(_a, _b) "<div style='display: block;'><span style='font-size: 18px;'>" + _a + "</span><br><span style='color:#135213;'>" + _b + "</span></div>";
    local o = {queryRosterInformation = @() {Title = "Training Hall", SubTitle = "Have your men train for combat and learn from veterans",
        Roster = [{Training = [{name = bloque("Merciless Regimen", "Current: Iron Lungs")}, {name = "Thorough Training"}]}]},
        showTraitPopup = @(_t) _t};
    enganches["ui/screens/world/modules/world_town_screen/town_training_dialog_module"](o);
    local r = o.queryRosterInformation();
    comprueba("sala de entrenamiento: título", r.Title, ::Rosetta.translate("Training Hall"));
    comprueba("sala de entrenamiento: título traducido", r.Title != "Training Hall", true);
    comprueba("Merciless Regimen", r.Roster[0].Training[0].name, bloque("Régimen despiadado", "Actual: Iron Lungs"));
    comprueba("nombre de entrenamiento", r.Roster[0].Training[1].name, "Entrenamiento a fondo");
    local ve = "[color=#135213]";
    comprueba("aviso de rasgo entrenado", o.showTraitPopup("Trait " + ve + "Frugal[/color] gained. " + ve + "1[/color] perk point granted."),
        "Rasgo " + ve + "Frugal[/color] obtenido. Se otorga " + ve + "1[/color] punto de ventaja.");
    comprueba("aviso de rasgo cambiado", o.showTraitPopup("Trained trait changed to " + ve + "Frugal[/color]."),
        "El rasgo entrenado ha cambiado a " + ve + "Frugal[/color].");
}

print("=== barbero y taxidermista, con los módulos reales de Legends ===\n");
{
    // Cada enganche tiene que traducir la función de su módulo. Se registraban en
    // un foreach y la variable se comparte entre vueltas, así que todos acababan
    // con la función del último: el taxidermista salía en inglés.
    local antes = {World = ::World, hook = ::mods_hookExactClass, MSU = ::MSU, defs = ::Legends.Professions.ProfessionDefObjects};
    ::World <- {
        State = {getCurrentTown = @() {getBuilding = @(_id) {m = {TaxidermistSpecialization = 0}}}},
        Crafting = {getQualifiedBlueprintsForUI = @(_filtro) []}
    };
    ::MSU <- {isKindOf = @(_o, _clase) false};
    ::Legends.Professions.ProfessionDefObjects = [{Name = "Woodworking"}];
    local real = null;
    ::mods_hookExactClass <- function ( _src, _f ) { real = _f; };
    local MODULOS = "ui/screens/world/modules/world_town_screen/";
    local abre = function ( _modulo, _funcion ) {
        // onUpdateAppearance y onCraft son del juego, y Legends las sustituye.
        local o = {m = {}, onUpdateAppearance = null, onCraft = null};
        o[_funcion] <- @() {Title = "", SubTitle = "", Blueprints = []};
        dofile(fuente + "hooks/" + MODULOS + _modulo + ".nut", true);
        real(o);
        enganches[MODULOS + _modulo](o);
        return o[_funcion]();
    };
    local barbero = "Customize the appearance of your mercenaries at the barber";
    local taxidermista = "A taxidermist can create useful items from all kinds of beast trophies that you bring";
    local subtitulo = abre("town_barber_dialog_module", "queryRosterInformation").SubTitle;
    comprueba("barbero: subtítulo", subtitulo, ::Rosetta.translate(barbero));
    comprueba("barbero: subtítulo traducido", subtitulo != barbero, true);
    local r = abre("town_taxidermist_dialog_module", "queryBlueprints");
    comprueba("taxidermista: subtítulo", r.SubTitle, ::Rosetta.translate(taxidermista));
    comprueba("taxidermista: subtítulo traducido", r.SubTitle != taxidermista, true);
    comprueba("taxidermista: título", r.Title, "Taxidermista (Carpintería)");
    ::World <- antes.World;
    ::MSU <- antes.MSU;
    ::mods_hookExactClass <- antes.hook;
    ::Legends.Professions.ProfessionDefObjects = antes.defs;
}

print("=== pantallas que Legends rehace o añade ===\n");
{
    local o = {queryData = @() {RightInfo = "Pay a round for your mercenaries to get their spirits up ([img]gfx/ui/tooltips/money.png[/img]35)."}};
    enganches["ui/screens/world/modules/world_town_screen/town_tavern_dialog_module"](o);
    comprueba("taberna: ronda", o.queryData().RightInfo,
        "Paga una ronda a tus mercenarios para levantarles el ánimo ([img]gfx/ui/tooltips/money.png[/img]35).");

    local en = [{id = 41, name = "Basilisks", description = "[p=c][img]gfx/ui/events/event_05.png[/img][/p]\n[p=c]Fight against Basilisk Drones[/p]"}];
    o = {scenario_menu_module_onQueryData = @() en.map(@(e) clone e)};
    enganches["states/main_menu_state"](o);
    local r = o.scenario_menu_module_onQueryData()[0];
    comprueba("escenarios: nombre y descripción", r.name != en[0].name && r.description != en[0].description
        && r.name == ::Rosetta.translate(en[0].name) && r.description == ::Rosetta.translate(en[0].description), true);

    o = {queryData = @() {brothers = [], formationName = "Formation 3"}};
    enganches["ui/screens/character/character_screen"](o);
    comprueba("formación por defecto", o.queryData().formationName, "Formación 3");
    o = {queryData = @() {brothers = [], formationName = "Muro de escudos"}};
    enganches["ui/screens/character/character_screen"](o);
    comprueba("formación con nombre del jugador", o.queryData().formationName, "Muro de escudos");

    o = {updateProgress = @(_t) _t};
    enganches["ui/screens/loading/loading_screen"](o);
    comprueba("pantalla de carga", o.updateProgress("Building Settlements ..."), "Construyendo asentamientos ...");

    local q = {};
    q.setdelegate({_set = function ( _k, _v ) { this.rawset(_k, _v); }});
    enganches["scripts/entity/world/camp/buildings/healer_building"](q);
    local roster = q.getRoster(@() [{ID = 1, Injuries = [{id = "injury.x", name = "Pierced Hand"}]}])();
    comprueba("curandero del campamento: lesión", roster[0].Injuries[0].name, "Mano perforada");

    o = {addBrotherEnding = @(_b, _e, _p) _p ? "\n\nHackett se retiró." : ""};
    enganches["states/world/asset_manager"](o);
    local M = format("%c", 1);
    comprueba("epílogo: final de hermano marcado", o.addBrotherEnding([], [], true), M + "\n\nHackett se retiró." + M);
    comprueba("epílogo: sin final, sin marca", o.addBrotherEnding([], [], false), "");

    // Encuentros: filas de resultado, sin tocar la lista de la pantalla.
    q = {};
    q.setdelegate({_set = function ( _k, _v ) { this.rawset(_k, _v); }});
    enganches["scripts/encounters/encounter"](q);
    local filas = [{id = 10, icon = "ui/icons/special.png", text = "Barbering unlocked in camp"}];
    local lista = q.getUIList(@() [{title = "", items = filas, fixed = false}])();
    comprueba("encuentro: fila de resultado", lista[0].items[0].text, "Barbería desbloqueada en el campamento");
    comprueba("encuentro: lista de la pantalla intacta", filas[0].text, "Barbering unlocked in camp");
}
{
    // Jimmy's Tooltips: efectos de cada herida en children.
    local filas = ::Legends.JimmysTooltips.modTacticalTooltip([
        {id = 200, type = "text", text = "Pierced Hand", children = [{id = 1, type = "text", text = "[color=%negative%]-10[/color] Melee Skill"}]}], null, null);
    filas = ::Rosetta.translateTooltip(filas);  // la envoltura de piezas.nut entra en children
    comprueba("JT: efecto de herida", filas[0].children[0].text, ::Rosetta.translate("[color=%negative%]-10[/color] Melee Skill"));
    comprueba("JT: efecto de herida traducido", filas[0].children[0].text.find("Melee Skill") == null, true);
}
{
    // La ventaja Adaptativo sin activar: lista de grupos de cualquier tamaño.
    local q = {};
    q.setdelegate({_set = function ( _k, _v ) { this.rawset(_k, _v); }});
    enganches["scripts/skills/perks/perk_legend_adaptive"](q);
    local hints = @(_lista) q.getUnactivatedPerkTooltipHints(@(_a = null) [{id = 3, type = "hint", icon = "ui/tooltips/positive.png",
        text = "Activating this Perk will randomly grant one of the following Perk Groups:\n[color=#0b0084]" + _lista + "[/color]"}])()[0].text;
    local cab = "Activar esta ventaja otorgará al azar uno de los siguientes grupos de ventajas:\n[color=#0b0084]";
    local g = @(_n) ::Rosetta._(_n);
    comprueba("Adaptativo, cinco grupos", hints("Agile, Tenacious, Martyr, Vicious, or Trained"),
        cab + g("Agile") + ", " + g("Tenacious") + ", " + g("Martyr") + ", " + g("Vicious") + " o Entrenado[/color]");
    comprueba("Adaptativo, dos grupos con nombre propio", hints("Sword, or Polearm"), cab + "Espada o Arma de asta[/color]");
    local uno = "Activating this Perk will grant the following Perk Group:\n[color=#0b0084]Sword[/color]";
    comprueba("Adaptativo, un grupo: lo deja al corpus", q.getUnactivatedPerkTooltipHints(@(_a = null) [{type = "hint", text = uno}])()[0].text, uno);
}
{
    // Avisos de compatibilidad de compat.nut, con el <br> que el patrón no puede
    // llevar literal y las versiones que se suman detrás.
    local t = @(_s) ::Rosetta.translate(_s);
    comprueba("compat: sin id", t("Mod Foo<br>is NOT compatible and will crash your game."),
              "Mod Foo<br>NO es compatible y hará que el juego falle.");
    comprueba("compat: con id", t("Mod Foo(mod_foo)<br>is NOT compatible and will crash your game."),
              "Mod Foo(mod_foo)<br>NO es compatible y hará que el juego falle.");
    comprueba("compat: otras versiones", t("Mod Foo(mod_foo)<br>is NOT compatible, but has different version(s) that might work, check 1.2,1.3,"),
              "Mod Foo(mod_foo)<br>NO es compatible, pero tiene otras versiones que podrían funcionar; consulta 1.2,1.3,");
}

{
    // Textos que Legends monta por trozos y llegan enteros a Rosetta
    // (prueba del 21/12: salían en inglés con los trozos traducidos).
    local t = @(_s) ::Rosetta.translate(_s), ICONO = "[leg_img](x)[/leg_img]";
    foreach (caso in [
        ["Haggling [color=%positive%]+3%[/color]", "Regateo [color=%positive%]+3%[/color]"],
        ["Cooking [color=%positive%]+3%[/color]", "Cocina [color=%positive%]+3%[/color]"],
        ["Has [color=%positive%]+%_hitChanceBonus%%[/color] chance to hit, and [color=%negative%]%_additionalHitchance%[/color] per tile of distance",
         "Tiene un [color=%positive%]+%_hitChanceBonus%%[/color] de probabilidad de acertar, y [color=%negative%]%_additionalHitchance%[/color] por casilla de distancia"],
        ["Injuries Treated ... 3 of 5\n33.5% of Brazo roto healed", "Heridas tratadas ... 3 de 5\nTratamiento de Brazo roto: 33.5%"],
        // El parte del campamento: el hospital une las suyas con </br>, y los
        // porcentajes llevan decimales (partida del 30/12).
        ["Injuries Treated ... 2 of 2</br>Health points ... 100%", "Heridas tratadas ... 2 de 2</br>Puntos de vida ... 100%"],
        ["Injuries Treated ... 0 of 2\n43.62% of Costillas expuestas healed</br>Health points ... 87%",
         "Heridas tratadas ... 0 de 2\nTratamiento de Costillas expuestas: 43.62%</br>Puntos de vida ... 87%"],
        ["Hunting Boar ... 2 hours", "Cazando Jabalí ... 2 horas"],
        ["Hunting Hexen ... 1 hour", "Cazando Hexen ... 1 hora"],
        ["Hunted Webknecht! ... 3 hours", "¡Caza de Webknecht completada! ... 3 horas"],
        ["Repaired ... 45.47%", "Reparado ... 45.47%"],
        ["Repaired ... 45.47%(No tools left!)", "Reparado ... 45.47% (¡No quedan herramientas!)"],
        ["Current Fatigue is reduced by [color=%positive%]69.12%[/color] of maximum fatigue",
         "La Fatiga actual se reduce en un [color=%positive%]69.12%[/color] de la Fatiga máxima"],
        ["Reputation: Notorious (30)", "Reputación: Infame (30)"],
        ["Reputation: Cruel (15)", "Reputación: Cruel (15)"],
        ["Reputation: Neutral (50)", "Reputación: Neutral (50)"],
        // «the Wolf» es también el apellido de los lobos amaestrados.
        ["Sir Albrecht's Helmet of the Wolf", "Yelmo de Lobo de Sir Albrecht"],
        ["Spike the Wolf", "Spike el Lobo"],
        ["Ballesta Ammo: 3 / 10 " + ICONO, "Ballesta Munición: 3 / 10 " + ICONO],
        ["[color=%negative%]-35%[/color] " + ICONO + ", unable to move, [color=%negative%]10-20[/color] " + ICONO + " every turn",
         "[color=%negative%]-35%[/color] " + ICONO + ", no puede moverse, [color=%negative%]10-20[/color] " + ICONO + " cada turno"],
        [ICONO + " to Zone of Control if " + ICONO + " < [color=%positive%]50%[/color]",
         ICONO + " a la Zona de Control si " + ICONO + " < [color=%positive%]50%[/color]"],
    ]) comprueba("suma: " + caso[0], t(caso[0]), caso[1]);
    local s = "Assorted tools and supplies to keep your weapons, armor, helmets, and shields in good condition. Running out of supplies may result in weapons breaking during combat and will leave your armor damaged and useless. More tools can be purchased in town or salvaged from equipment while camping."
        + "\n\nItems can be repaired while camping or out in the open. However, in that case, only one item can be repaired at a time per bro."
        + "\n\nYou can carry [color=%positive%]150[/color] units at most."
        + "\n\nTool efficiency when repairing damaged items may be increased by recruiting specialized backgrounds. Tool efficiency is capped at [color=%negative%]50%[/color].";
    comprueba("suma: suministros", t(s).find("Herramientas y suministros") == 0 && t(s).find("150") != null && t(s).find("Tool efficiency") == null, true);

    // «Desert»: sufijo en las armas, terreno en la ficha y en la plantilla.
    comprueba("Desert en un arma", t("Desert"), "del desierto");
    local q = {};
    q.setdelegate({_set = function ( _k, _v ) { this.rawset(_k, _v); }});
    enganches["scripts/states/world/asset_manager"](q);
    comprueba("Desert en la plantilla", q.getRosterDescription(@() {TerrainModifiers = [["Desert", 76], ["Plains", 50]]})().TerrainModifiers[0][0], "Desierto");
    q = {};
    q.setdelegate({_set = function ( _k, _v ) { this.rawset(_k, _v); }});
    enganches["scripts/skills/backgrounds/character_background"](q);
    comprueba("Desert en el trasfondo", q.getBackgroundDescriptionTooltip(@(_d) [{icon = "ui/icons/tracking_disabled.png", text = "Desert [color=#1]+1%[/color]"}])("")[0].text,
              "Desierto [color=#1]+1%[/color]");
    // La batería del 28/12 encontró los oficios de la situación en inglés.
    comprueba("reclutas de una situación", ::Rosetta.translate("More likely recruits: Witchhunter, Beast Slayer"),
              "Reclutas más probables: " + t("Witchhunter") + ", " + t("Beast Slayer"));
    comprueba("un solo recluta", ::Rosetta.translate("More likely recruits: Witchhunter"), "Reclutas más probables: " + t("Witchhunter"));
    comprueba("oficio con par", t("Witchhunter") != "Witchhunter" && t("Beast Slayer") != "Beast Slayer", true);
    local r = {};
    r.setdelegate({_set = function ( _k, _v ) { this.rawset(_k, _v); }});
    enganches["scripts/entity/world/camp/buildings/gatherer_building"](r);
    comprueba("recolección permitida", r.getInfo(@() ["Allowed gathering: <span style=\"color:#1;\">Caza y Forrajeo</span>"])()[0],
              "Recolección permitida: <span style=\"color:#1;\">Caza y Forrajeo</span>");
}

print("=== piezas con nombre: el rango posible detrás de cada línea ===\n");
// Con el código real de Legends (helper/inventory/items_named.nut) y las líneas
// de arma, escudo, guante, armadura y casco a las que se lo pega.
if (!("Items" in ::Legends)) ::Legends.Items <- {};
dofile(fuente + "helper/inventory/items_named.nut", true);
::Legends.Mod.ModSettings.getSetting = @(_id) {getValue = @() true, Name = _id};
local rango = function (_en, _es, _cola, _colaEs) {
    comprueba(_en, ::Legends.tooltip(_en + _cola, []), original(_es + _colaEs, []), true);
    comprueba(_en + " sin rango", ::Legends.tooltip(_en, []), original(_es, []), true);
};
local envuelve = ::Legends.Items.Named.wrapTooltip;
local efecto = {m = {EffectBounds = [[20, 40]], PossibleEffectIdx = 0}};
local conPct = ::Legends.Items.Named.getRangeOfSpecialEffect(efecto), sinPct = ::Legends.Items.Named.getRangeOfSpecialEffect(efecto, false);
local M = "[color=%positive%]+20%[/color] ", B = "[color=%positive%]+5[/color] ";
foreach (c in [
    ["Fatigue Weight Penalty: [color=%negative%]-5[/color]", null, envuelve("4 to 8"), envuelve("4 a 8")],
    ["Damage of [color=%damage%]40[/color] - [color=%damage%]60[/color]", null, envuelve("30-50 to 45-70"), envuelve("30-50 a 45-70")],
    ["[color=%damage%]30%[/color] of damage ignores armor", null, envuelve("28% - 36%"), envuelve("28% - 36%")],
    ["Shield damage of [color=%damage%]36[/color]", null, envuelve("30 to 40"), envuelve("30 a 40")],
    ["72 / 72", "72 / 72", " [100 to 140]", " [100 a 140]"],
    ["72 / 72", "72 / 72", " [color=%positiveLighter%][100 to 140][/color]", " [color=%positiveLighter%][100 a 140][/color]"],
    [M + "Damage to Head", M + "de daño a la cabeza", conPct, Str.replace(conPct, " to ", " a ")],
    [M + "Stun Chance", M + "de probabilidad de aturdir", conPct, Str.replace(conPct, " to ", " a ")],
    [M + "Stagger Chance", M + "de probabilidad de hacer tambalear", conPct, Str.replace(conPct, " to ", " a ")],
    [M + "Lowered Injury Threshold", "Reduce el umbral de lesiones en un [color=%positive%]20%[/color]", conPct, Str.replace(conPct, " to ", " a ")],
    [M + "to apply Bleeding to the Target on Hit", M + "de probabilidad de hacer sangrar al objetivo al impactar", conPct, Str.replace(conPct, " to ", " a ")],
    [M + "to apply Parried to the Target on Hit", M + "de probabilidad de aplicar Contrarrestado al objetivo al impactar", conPct, Str.replace(conPct, " to ", " a ")],
    [B + "Block in melee", B + "de Bloqueo cuerpo a cuerpo", sinPct, Str.replace(sinPct, " to ", " a ")],
    ["[color=%skill%]War Chant[/color] recovers [color=%positive%]+5[/color] Fatigue", "[color=%skill%]Canto de guerra[/color] recupera [color=%positive%]+5[/color] de Fatiga", sinPct, Str.replace(sinPct, " to ", " a ")],
]) {
    if (c[1] == null) {
        c[1] = ::Rosetta.translate(c[0]);
        comprueba(c[0] + " tiene par", c[1] != c[0], true, true);
    }
    rango(c[0], c[1], c[2], c[3]);
}

print("=== lema y rasgos de la casa noble ===\n");
local lema = "\n[i]\"Virtue under strength\"[/i]\n[color=#8f1e1e]Arrogant[/color], [color=#1e8f1e]Ambitious[/color]";
comprueba("casa con lema y rasgos", ::Rosetta.translate("House Falk" + lema),
    "Casa Falk\n[i]" + ::Rosetta.translate("\"Virtue under strength\"") + "[/i]\n[color=#8f1e1e]" + esDe("Arrogant") + "[/color], [color=#1e8f1e]" + esDe("Ambitious") + "[/color]");

print("FALLOS: " + ::probe.fallos + "\n");
