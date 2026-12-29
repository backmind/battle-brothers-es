// Traduccion del juego base Battle Brothers al castellano, via Rosetta.
// Requiere: Modern Hooks, MSU >= 1.6.0, stdlib >= 2.5, Rosetta >= 0.5.0
// (el pack de hooks retiro sus copias de los conductos que la 0.5.0 ya
// lleva, asi que con un runtime menor se apagarian pantallas enteras).
// Las strings sin par registrado se muestran en ingles: este mod no se
// rompe con las actualizaciones del juego.
if (!("Rosetta" in getroottable())) return;

local def = {
    ID = "mod_battle_brothers_es"
    Name = "Battle Brothers en Español"
    Version = "6.0.0-beta.1"
    // Contra qué build del juego y de cada mod se verificó. Los tests exigen
    // que coincidan con build_dist.py y con el fuente.toml de cada mod.
    GameVersion = "1.5.2.3"
    LegendsVersion = "20.0.13"
    StrongholdVersion = "2.18.1"
    SellswordsVersion = "9.1.6"
    FantasybroVersion = "7.2b"
    ReforgedVersion = "0.10.0"
}
local mod = ::Hooks.register(def.ID, def.Version, def.Name);
mod.require("mod_rosetta >= 0.5.0");

// Estilos de pantallas del juego base donde el castellano no cabe.
::Hooks.registerLateJS("ui/mods/mod_battle_brothers_es/anchos_es.js");

// Registrarse en MSU avisa al jugador cuando sale una release en GitHub, y la
// página de información pone el pack en la pantalla de mods de MSU, que es
// donde el jugador mira si algo cargó (sin página, MSU no lo lista).
// MSU exige semver puro en la etiqueta: 1.2.3, nunca v1.2.3.
mod.queue(">mod_msu", function () {
    if (!::Hooks.hasMod("mod_msu")) return;
    // Los avisos de la ventana de MSU (los de mods incompatibles de Legends 20).
    ::include("mod_battle_brothers_es/msu_avisos");
    ::Hooks.registerLateJS("ui/mods/mod_battle_brothers_es/msu_es.js");
    ::Hooks.registerLateJS("ui/mods/mod_battle_brothers_es/portada_es.js");
    local msu = ::MSU.Class.Mod(def.ID, def.Version, def.Name);
    local dominio = ::MSU.System.Registry.ModSourceDomain;
    msu.Registry.addModSource(dominio.GitHub, "https://github.com/backmind/battle-brothers-es");
    msu.Registry.setUpdateSource(dominio.GitHub);
    // La página no tiene ajustes: es la ficha del mod. MSU pinta el nombre de
    // un título como HTML tal cual, así que los párrafos y los enlaces van ahí
    // (openURL es la función del juego que la propia MSU usa en sus avisos).
    local repo = "https://github.com/backmind/battle-brothers-es";
    local nexus = "https://www.nexusmods.com/battlebrothers/mods/640";
    local enlace = @(texto, url) format("<span style='color: lightblue; text-decoration: underline; cursor: pointer;' onclick='openURL(%c%s%c)'>%s</span>", 34, url, 34, texto);
    local parrafo = @(html) "<div class='es-parrafo text-font-normal font-color-description' style='font-weight: normal; white-space: normal; width: 100%;'>" + html + "</div>";
    // Todo alineado a la izquierda y poco texto: el panel es estrecho. Los
    // títulos de sección van subrayados en el dorado de los títulos del juego,
    // y lo que se quiere resaltar, en ese mismo dorado sin negrita.
    local dorado = @(s) "<span class='font-color-title'>" + s + "</span>";
    local seccion = @(titulo, filas) parrafo("<div class='title-font-normal font-bold font-color-title' style='text-decoration: underline; margin-bottom: 0.3rem;'>" + titulo + "</div>" + filas);
    local fila = @(html) "<div style='margin: 0.15rem 0;'>" + html + "</div>";
    local pagina = msu.ModSettings.addPage("Informacion", "Información");
    pagina.addTitle("Cabecera", parrafo("<div class='title-font-big font-bold font-color-title'>" + def.Name + " " + def.Version + "</div>"
        + fila("La traducción al castellano de " + dorado("Battle Brothers") + ", " + dorado("sus expansiones") + " y " + dorado("cinco de sus mods") + ".")));
    pagina.addTitle("Incluye", seccion("Qué incluye",
        fila("Battle Brothers " + dorado(def.GameVersion) + " y sus expansiones.")
        + fila("Legends " + dorado(def.LegendsVersion) + ".")
        + fila("Stronghold " + dorado(def.StrongholdVersion) + ".")
        + fila("Sellswords Updated " + dorado(def.SellswordsVersion) + ".")
        + fila("Fantasy Brothers " + dorado(def.FantasybroVersion) + ".")
        + fila("Reforged " + dorado(def.ReforgedVersion) + " y los mods que necesita.")
        + fila("MSU, Jimmy's Tooltips y Swifter.")
        + fila("Cada mod sale en castellano solo si está instalado.")));
    pagina.addTitle("Autores", seccion("Autores",
        fila(dorado("AMarauder") + ", " + dorado("MagnusLioncaster") + " y " + dorado("Hjensikk") + ": la traducción original.")
        + fila(dorado("ElGranFoca") + ": la adaptación a los parches y la traducción nueva de la 3.0.4 y la 3.0.5.")
        + fila(dorado("hda (backmind)") + ": la traducción sobre Rosetta desde la 4.0.0, la de Legends y la de los demás mods.")
        + fila("Framework: " + dorado("Rosetta") + ", de hackflow.")));
    pagina.addTitle("Enlaces", seccion("Enlaces", fila(enlace("Nexus", nexus) + " · " + enlace("GitHub", repo)
        + " · " + enlace("Informar de un error", repo + "/issues/new/choose"))));
});

::include("mod_battle_brothers_es/base_es");
::include("mod_battle_brothers_es/ids_es");
::include("mod_battle_brothers_es/piezas");

// Orden de las reglas de patrón. Rosetta guarda cada regla bajo su primera
// palabra y las prueba en orden de carga, así que una con un <x:str> abierto
// ("You gain <item:str>") casaba antes que cualquier otra más concreta que
// viniera detrás, también las de Legends, que se cargan después del base:
// «You gain 5 Crowns and 3 Experience» salía «Ganas 5 Crowns and 3
// Experience». Aquí, en cada clave, primero van las reglas sin <x:str>, en su
// orden, y después las golosas, de la de más texto literal a la de menos
// (empate: su orden). Rosetta compara las reglas por identidad, así que
// reordenarlas no cambia nada más. Se llama tras cargar cada corpus.
if (!("BattleBrothersEs" in getroottable())) ::BattleBrothersEs <- {};
::BattleBrothersEs.ordenaReglas <- function () {
    // La regla propia (piezas.nut) va la primera en todas las claves, para que
    // se pruebe antes que ninguna otra sea cual sea la palabra con que empiece.
    local propia = "ReglaPropia" in ::BattleBrothersEs ? ::BattleBrothersEs.ReglaPropia : null;
    foreach (clave, lista in ::Rosetta.maps.es.rules) {
        local libres = propia == null ? [] : [propia], golosas = [];
        foreach (i, r in lista) {
            if (r == propia) continue;
            local abierta = false, n = 0;
            if ("parts" in r)
                foreach (p in r.parts) {
                    if (typeof p == "string") n += p.len();
                    else if ("sub" in p && p.sub == "str") abierta = true;
                }
            if (abierta) golosas.push({r = r, n = n, i = i});
            else libres.push(r);
        }
        golosas.sort(function (a, b) {
            local c = b.n <=> a.n;
            return c != 0 ? c : a.i <=> b.i;
        });
        foreach (g in golosas) libres.push(g.r);
        ::Rosetta.maps.es.rules[clave] = libres;
    }
};

// Ordenar y activar el castellano va en una cola, no aquí. Desde Rosetta 0.6.0,
// add() deja pendientes los pares de un mod que Modern Hooks aún no ha
// registrado y los carga en su cola (addPending, bucket First); "vanilla" lo
// registra mod_modern_hooks.nut, que corre después de este preload, así que
// aquí ::Rosetta.maps.es todavía no existe. La 5.1.0 llamaba a ordenaReglas()
// en este punto: el preload abortaba y el juego salía entero en inglés. Esta
// cola va en First, tras la de Rosetta, y por tanto antes de la de Legends y
// de cualquier otra en Normal. Con Rosetta 0.5.x los pares ya están cargados
// y da igual.
//
// El juego instalado esta en ingles, asi que la autodeteccion de idioma
// de Rosetta (que mira strings ya traducidas) no aplica: activamos es.
mod.queue(">mod_rosetta", function () {
    ::BattleBrothersEs.ordenaReglas();
    ::Rosetta.activate("es");
}, ::Hooks.QueueBucket.First);

// Memoria de translate() durante una traducción, contra el cuelgue de las
// reglas golosas con :t.
//
// Las reglas del tipo "<actor:str> has <name:str>" (con <name:t>) casan con
// cualquier texto que contenga " has ", y Rosetta traduce la cola para decidir
// si la regla vale. Esa cola vuelve a casar con "has", "had", "'s"... y cada
// regla la parte por su primera aparición, así que el número de llamadas crece
// de forma exponencial con los separadores: un texto inglés sin par de 86
// caracteres con doce "has"/"had" alternos ya costaba 15 s, y un evento largo
// de Legends, minutos. Casi todas esas llamadas traducen colas repetidas.
//
// translate() es una función pura del texto mientras dura una traducción (el
// mapa y el idioma no cambian a mitad), así que basta con recordar lo que ya
// se tradujo dentro de la misma llamada exterior: el resultado es idéntico y
// cada cola se traduce una sola vez. La memoria se vacía al salir, de modo que
// no crece durante la partida. Las llamadas con id o con regla a saltar (las
// de las reglas split) van directas, sin memoria.
//
// Los textos que el pack monta ya en castellano (los consejos del campamento
// de Legends) se apuntan en ::BattleBrothersEs.Hechos y salen tal cual: sin
// par, las reglas golosas los recorrían trozo a trozo hasta agotar la pila.
//
// Ojo: ::Rosetta._ y el «_» de sus hooks quedan enlazados a la función original
// antes de que cargue este fichero, así que la primera llamada por ese camino
// NO pasa por aquí (las de dentro, sí). Lo que haya que hacer con todo texto va
// en la regla de piezas.nut, que ven los dos caminos.
if (!("BattleBrothersEs" in getroottable())) ::BattleBrothersEs <- {};
::BattleBrothersEs.Hechos <- {};
(function (_def) {
    local translate = _def.translate, memo = null, hechos = ::BattleBrothersEs.Hechos;
    _def.translate <- function (_str, _id = null, _skip_rule = null) {
        if (typeof _str == "string" && _str in hechos) return _str;
        if (_id != null || _skip_rule != null || typeof _str != "string")
            return translate.call(this, _str, _id, _skip_rule);
        if (memo != null) {
            if (!(_str in memo)) memo[_str] <- translate.call(this, _str);
            return memo[_str];
        }
        memo = {};
        try {
            local ret = translate.call(this, _str);
            memo = null;
            return ret;
        } catch (e) {
            memo = null;
            throw e;
        }
    };
})(::Rosetta);

// Swifter: sus ajustes y atajos de MSU y un tooltip (swifter.nut). Va tras
// Swifter, que los crea en su cola.
mod.queue(">mod_swifter", ">mod_msu", function () {
    if (!::Hooks.hasMod("mod_swifter") || !("Swifter" in getroottable()) || !("Mod" in ::Swifter)) return;
    ::include("mod_battle_brothers_es/swifter");
});

// La traducción de cada mod viaja en este zip y solo se carga si el mod está.
// Va en la cola y después del mod porque el enganche amplía lo que el mod
// define en la suya, y después de Rosetta porque envuelve sus getters;
// build_dist.MODS lista los mods y un test exige que estén todos aquí.
mod.queue(">mod_legends", ">mod_rosetta", ">mod_Jimmys_Tooltips_legends", function () {
    if (!::Hooks.hasMod("mod_legends")) return;
    // Los textos de la interfaz de Legends que no pasan por Rosetta (menú,
    // nueva campaña, botones de ajustes). Va tarde para envolver sus módulos.
    ::Hooks.registerLateJS("ui/mods/mod_battle_brothers_es/legends_es.js");
    ::include("mod_battle_brothers_es/claves");
    ::include("mod_battle_brothers_es/mod_legends_es");
    ::BattleBrothersEs.ordenaReglas();
    ::include("mod_battle_brothers_es/titulos_es");
    ::include("mod_battle_brothers_es/legends");
});

mod.queue(">mod_stronghold", ">mod_rosetta", function () {
    if (!::Hooks.hasMod("mod_stronghold")) return;
    // Los textos de la pantalla de la base escritos en su JS. Va tarde para
    // retocar la pantalla, que Stronghold crea al cargar el suyo.
    ::Hooks.registerLateJS("ui/mods/mod_battle_brothers_es/stronghold_es.js");
    ::include("mod_battle_brothers_es/claves");
    ::include("mod_battle_brothers_es/mod_stronghold_es");
    ::BattleBrothersEs.ordenaReglas();
});
// El enganche va en la cola tardía, tras la de Rosetta, porque envuelve por
// fuera lo que ella envuelve ahí (los ajustes de MSU y los tooltips).
mod.queue(">mod_stronghold", ">mod_rosetta", ">mod_msu", function () {
    if (!::Hooks.hasMod("mod_stronghold") || !("Stronghold" in getroottable())) return;
    ::include("mod_battle_brothers_es/stronghold");
}, ::Hooks.QueueBucket.Late);

// Fantasy Brothers se registra con el mod_hooks antiguo, que Modern Hooks
// emula, y se encola tras Legends: esta cola va después de él (y de Legends,
// si está). fantasybro.nut envuelve ::buildTextFromTemplate encadenado. La guía
// de habilidades es un mod aparte con su ventana: su enganche va detrás de ella.
mod.queue(">mod_fantasybro", ">mod_fantasy_skill_guide", ">mod_rosetta", function () {
    if (!::Hooks.hasMod("mod_fantasybro")) return;
    ::include("mod_battle_brothers_es/claves");
    ::include("mod_battle_brothers_es/mod_fantasybro_es");
    ::BattleBrothersEs.ordenaReglas();
    ::include("mod_battle_brothers_es/fantasybro");
    if (!::Hooks.hasMod("mod_fantasy_skill_guide")) return;
    ::Hooks.registerLateJS("ui/mods/mod_battle_brothers_es/fantasybro_guia_es.js");
    ::Hooks.registerCSS("ui/mods/mod_battle_brothers_es/fantasybro_guia_es.css");
    ::include("mod_battle_brothers_es/fantasybro_guia");
});

// Sellswords Updated es un submod de Legends: su corpus y su enganche van tras
// él y tras Legends, que ya ha cargado el corpus de Legends y su enganche. Sus
// ajustes de lista los traduce la capa JS de MSU (msu_es.js).
mod.queue(">mod_sellswords", ">mod_legends", ">mod_rosetta", function () {
    if (!::Hooks.hasMod("mod_sellswords") || !::Hooks.hasMod("mod_legends")) return;
    ::include("mod_battle_brothers_es/claves");
    ::include("mod_battle_brothers_es/mod_sellswords_es");
    ::BattleBrothersEs.ordenaReglas();
    ::include("mod_battle_brothers_es/sellswords");
});

// Reforged y las dependencias suyas que traen texto propio. Cada dependencia es
// un mod que pueden usar otros, así que lleva su corpus y se carga si está.
mod.queue(">mod_modular_vanilla", ">mod_rosetta", function () {
    if (!::Hooks.hasMod("mod_modular_vanilla")) return;
    ::include("mod_battle_brothers_es/claves");
    ::include("mod_battle_brothers_es/mod_modular_vanilla_es");
    ::BattleBrothersEs.ordenaReglas();
});

mod.queue(">mod_stack_based_skills", ">mod_rosetta", function () {
    if (!::Hooks.hasMod("mod_stack_based_skills")) return;
    ::include("mod_battle_brothers_es/claves");
    ::include("mod_battle_brothers_es/mod_stack_based_skills_es");
    ::BattleBrothersEs.ordenaReglas();
});

// Antes de Reforged: Reforged ya pasa textos por parseString mientras carga.
mod.queue(">mod_nested_tooltips", ">mod_rosetta", "<mod_reforged", function () {
    if (!::Hooks.hasMod("mod_nested_tooltips")) return;
    ::include("mod_battle_brothers_es/claves");
    ::include("mod_battle_brothers_es/mod_nested_tooltips_es");
    ::BattleBrothersEs.ordenaReglas();
    ::include("mod_battle_brothers_es/nested_tooltips");
});

mod.queue(">mod_dynamic_perks", ">mod_rosetta", function () {
    if (!::Hooks.hasMod("mod_dynamic_perks")) return;
    // Textos escritos en el JS de Dynamic Perks y de Reforged.
    ::Hooks.registerLateJS("ui/mods/mod_battle_brothers_es/reforged_es.js");
    ::include("mod_battle_brothers_es/claves");
    ::include("mod_battle_brothers_es/mod_dynamic_perks_es");
    ::BattleBrothersEs.ordenaReglas();
    ::include("mod_battle_brothers_es/dynamic_perks");
});

// Después del envoltorio de ::UPD.getDescription de Rosetta y antes de Reforged,
// que compone sus descripciones de ventajas al cargar.
mod.queue(">mod_upd", ">mod_rosetta", "<mod_reforged", function () {
    if (!::Hooks.hasMod("mod_upd")) return;
    ::include("mod_battle_brothers_es/claves");
    ::include("mod_battle_brothers_es/mod_upd_es");
    ::BattleBrothersEs.ordenaReglas();
    ::include("mod_battle_brothers_es/upd");
});

// El corpus de Reforged va antes de Reforged, no después como el de Legends:
// Rosetta traduce cada trozo de una descripción de ventaja cuando Reforged la
// compone, y eso pasa mientras Reforged carga.
mod.queue("<mod_reforged", ">mod_rosetta", ">mod_upd", ">mod_nested_tooltips", function () {
    if (!::Hooks.hasMod("mod_reforged")) return;
    ::include("mod_battle_brothers_es/claves");
    ::include("mod_battle_brothers_es/mod_reforged_es");
    ::BattleBrothersEs.ordenaReglas();
});

mod.queue(">mod_reforged", function () {
    if (!::Hooks.hasMod("mod_reforged")) return;
    ::include("mod_battle_brothers_es/reforged");
});

// Reforged crea su conexión con el JS en esta cola.
mod.queue(">mod_reforged", function () {
    if (::Hooks.hasMod("mod_reforged") && "UI" in ::Reforged && "JSConnection" in ::Reforged.UI)
        ::BattleBrothersEs.Reforged.traduceComparacion(::Reforged.UI.JSConnection);
}, ::Hooks.QueueBucket.AfterHooks);
