// Translation of the base game Battle Brothers into Spanish, through Rosetta.
// Requires: Modern Hooks, MSU >= 1.6.0, stdlib >= 2.5, Rosetta >= 0.5.0 (the
// hooks pack removed its copies of the text paths that 0.5.0 already has, so
// with an older runtime whole screens would go dark). Strings with no registered
// pair are shown in English: this mod does not break with game updates.
if (!("Rosetta" in getroottable())) return;

local def = {
    ID = "mod_battle_brothers_es"
    Name = "Battle Brothers en Español"
    Version = "6.0.0"
    // Which build of the game and of each mod it was verified against. The tests
    // require these to match build_dist.py and the fuente.toml of each mod.
    GameVersion = "1.5.2.3"
    LegendsVersion = "20.0.13"
    StrongholdVersion = "2.18.1"
    SellswordsVersion = "9.1.7"
    FantasybroVersion = "7.2b"
    ReforgedVersion = "0.10.0"
}
local mod = ::Hooks.register(def.ID, def.Version, def.Name);
mod.require("mod_rosetta >= 0.5.0");

// Styles for base game screens where the Spanish does not fit.
::Hooks.registerLateJS("ui/mods/mod_battle_brothers_es/anchos_es.js");

// Registering in MSU tells the player when a release comes out on GitHub, and
// the information page puts the pack on the MSU mods screen, which is where the
// player looks to see whether something loaded (without a page, MSU does not
// list it). MSU requires pure semver in the tag: 1.2.3, never v1.2.3.
mod.queue(">mod_msu", function () {
    if (!::Hooks.hasMod("mod_msu")) return;
    // The notices of the MSU window (those of Legends 20 about incompatible
    // mods).
    ::include("mod_battle_brothers_es/msu_avisos");
    ::Hooks.registerLateJS("ui/mods/mod_battle_brothers_es/msu_es.js");
    ::Hooks.registerLateJS("ui/mods/mod_battle_brothers_es/portada_es.js");
    local msu = ::MSU.Class.Mod(def.ID, def.Version, def.Name);
    local dominio = ::MSU.System.Registry.ModSourceDomain;
    msu.Registry.addModSource(dominio.GitHub, "https://github.com/backmind/battle-brothers-es");
    msu.Registry.setUpdateSource(dominio.GitHub);
    // The page has no settings: it is the info page of the mod. MSU draws the
    // name of a title as raw HTML, so the paragraphs and the links go there
    // (openURL is the game function that MSU itself uses in its notices).
    local repo = "https://github.com/backmind/battle-brothers-es";
    local nexus = "https://www.nexusmods.com/battlebrothers/mods/640";
    local enlace = @(texto, url) format("<span style='color: lightblue; text-decoration: underline; cursor: pointer;' onclick='openURL(%c%s%c)'>%s</span>", 34, url, 34, texto);
    local parrafo = @(html) "<div class='es-parrafo text-font-normal font-color-description' style='font-weight: normal; white-space: normal; width: 100%;'>" + html + "</div>";
    // Everything aligned to the left and little text: the panel is narrow. The
    // section titles are underlined in the gold of the game's titles, and what
    // is to be highlighted goes in that same gold without bold.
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

// Order of the pattern rules. Rosetta stores each rule under its first word and
// tries them in load order, so one with an open <x:str> ("You gain <item:str>")
// matched before any other more specific one that came after it, including those
// of Legends, which are loaded after the base game: "You gain 5 Crowns and 3
// Experience" came out as "Ganas 5 Crowns and 3 Experience". Here, in each key,
// the rules without <x:str> go first, in their order, and then the greedy ones,
// from the one with most literal text to the one with least (tie: their order).
// Rosetta compares rules by identity, so reordering them changes nothing else.
// It is called after loading each corpus.
if (!("BattleBrothersEs" in getroottable())) ::BattleBrothersEs <- {};
::BattleBrothersEs.ordenaReglas <- function () {
    // The pack's own rule (piezas.nut) goes first in every key, so that it is
    // tried before any other whatever word the text starts with.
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

// Sorting and activating Spanish goes in a queue, not here. Since Rosetta 0.6.0,
// add() leaves pending the pairs of a mod that Modern Hooks has not registered
// yet and loads them in its queue (addPending, bucket First). "vanilla" is
// registered by mod_modern_hooks.nut, which runs after this preload, so here
// ::Rosetta.maps.es does not exist yet. 5.1.0 called ordenaReglas() at this
// point: the preload aborted and the whole game came out in English. This queue
// goes in First, after the Rosetta one, and therefore before that of Legends and
// any other in Normal. With Rosetta 0.5.x the pairs are already loaded and it
// makes no difference.
//
// The installed game is in English, so the language autodetection of Rosetta
// (which looks at strings already translated) does not apply: we activate es.
mod.queue(">mod_rosetta", function () {
    ::BattleBrothersEs.ordenaReglas();
    ::Rosetta.activate("es");
}, ::Hooks.QueueBucket.First);

// Memoria de translate() (the translate() memo): it lasts for one translation
// and is there against the hang of the greedy rules with :t.
//
// Rules of the type "<actor:str> has <name:str>" (with <name:t>) match any text
// that contains " has ", and Rosetta translates the tail to decide whether the
// rule is valid. That tail matches again with "has", "had", "'s"... and each
// rule splits it at its first occurrence, so the number of calls grows
// exponentially with the separators: an English text with no pair, 86 characters
// long and with twelve alternating "has"/"had", already took 15 s, and a long
// Legends event, minutes. Almost all of those calls translate repeated tails.
//
// translate() is a pure function of the text while a translation lasts (the map
// and the language do not change halfway), so it is enough to remember what has
// already been translated inside the same outer call: the result is identical
// and each tail is translated only once. The memo is emptied on the way out, so
// it does not grow during the session. Calls with an id or with a rule to skip
// (those of the split rules) go straight through, without the memo.
//
// The texts that the pack builds already in Spanish (the camp tips of Legends)
// are recorded in ::BattleBrothersEs.Hechos and come out as they are: with no
// pair, the greedy rules went through them fragment by fragment until they
// exhausted the stack.
//
// Careful: ::Rosetta._ and the "_" of its hooks are bound to the original
// function before this file loads, so the first call by that path does NOT go
// through here (the inner ones do). Whatever has to be done with every text goes
// in the rule of piezas.nut, which both paths see.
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

// Swifter: its MSU settings and keybinds and one tooltip (swifter.nut). It goes
// after Swifter, which creates them in its queue.
mod.queue(">mod_swifter", ">mod_msu", function () {
    if (!::Hooks.hasMod("mod_swifter") || !("Swifter" in getroottable()) || !("Mod" in ::Swifter)) return;
    ::include("mod_battle_brothers_es/swifter");
});

// The translation of each mod travels in this zip and is loaded only if the mod
// is present. It goes in the queue and after the mod because the hook extends
// what the mod defines in its own, and after Rosetta because it wraps its
// getters. build_dist.MODS lists the mods and a test requires all of them to be
// here.
mod.queue(">mod_legends", ">mod_rosetta", ">mod_Jimmys_Tooltips_legends", function () {
    if (!::Hooks.hasMod("mod_legends")) return;
    // The Legends interface texts that do not go through Rosetta (menu, new
    // campaign, settings buttons). It goes late to wrap its modules.
    ::Hooks.registerLateJS("ui/mods/mod_battle_brothers_es/legends_es.js");
    ::include("mod_battle_brothers_es/claves");
    ::include("mod_battle_brothers_es/mod_legends_es");
    ::BattleBrothersEs.ordenaReglas();
    ::include("mod_battle_brothers_es/titulos_es");
    ::include("mod_battle_brothers_es/legends");
});

mod.queue(">mod_stronghold", ">mod_rosetta", function () {
    if (!::Hooks.hasMod("mod_stronghold")) return;
    // The texts of the base screen that are written in its JS. It goes late to
    // change the screen, which Stronghold creates when loading its own.
    ::Hooks.registerLateJS("ui/mods/mod_battle_brothers_es/stronghold_es.js");
    ::include("mod_battle_brothers_es/claves");
    ::include("mod_battle_brothers_es/mod_stronghold_es");
    ::BattleBrothersEs.ordenaReglas();
});
// The hook goes in the late queue, after the Rosetta one, because it wraps from
// the outside what Rosetta wraps there (the MSU settings and the tooltips).
mod.queue(">mod_stronghold", ">mod_rosetta", ">mod_msu", function () {
    if (!::Hooks.hasMod("mod_stronghold") || !("Stronghold" in getroottable())) return;
    ::include("mod_battle_brothers_es/stronghold");
}, ::Hooks.QueueBucket.Late);

// Fantasy Brothers registers with the old mod_hooks, which Modern Hooks
// emulates, and queues itself after Legends: this queue goes after it (and after
// Legends, if present). fantasybro.nut wraps ::buildTextFromTemplate in a chain.
// The skill guide is a separate mod with its own window: its hook goes after it.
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

// Sellswords Updated is a submod of Legends: its corpus and its hook go after it
// and after Legends, whose corpus and hook are loaded by then. Its list settings
// are translated by the MSU JS layer (msu_es.js).
mod.queue(">mod_sellswords", ">mod_legends", ">mod_rosetta", function () {
    if (!::Hooks.hasMod("mod_sellswords") || !::Hooks.hasMod("mod_legends")) return;
    ::include("mod_battle_brothers_es/claves");
    ::include("mod_battle_brothers_es/mod_sellswords_es");
    ::BattleBrothersEs.ordenaReglas();
    ::include("mod_battle_brothers_es/sellswords");
});

// Reforged and those of its dependencies that bring their own text. Each
// dependency is a mod that others can use, so it has its own corpus and is
// loaded if present.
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

// Before Reforged: Reforged already passes texts through parseString while it
// loads.
mod.queue(">mod_nested_tooltips", ">mod_rosetta", "<mod_reforged", function () {
    if (!::Hooks.hasMod("mod_nested_tooltips")) return;
    ::include("mod_battle_brothers_es/claves");
    ::include("mod_battle_brothers_es/mod_nested_tooltips_es");
    ::BattleBrothersEs.ordenaReglas();
    ::include("mod_battle_brothers_es/nested_tooltips");
});

mod.queue(">mod_dynamic_perks", ">mod_rosetta", function () {
    if (!::Hooks.hasMod("mod_dynamic_perks")) return;
    // Texts written in the JS of Dynamic Perks and of Reforged.
    ::Hooks.registerLateJS("ui/mods/mod_battle_brothers_es/reforged_es.js");
    ::include("mod_battle_brothers_es/claves");
    ::include("mod_battle_brothers_es/mod_dynamic_perks_es");
    ::BattleBrothersEs.ordenaReglas();
    ::include("mod_battle_brothers_es/dynamic_perks");
});

// After the Rosetta wrapper of ::UPD.getDescription and before Reforged, which
// composes its perk descriptions while loading.
mod.queue(">mod_upd", ">mod_rosetta", "<mod_reforged", function () {
    if (!::Hooks.hasMod("mod_upd")) return;
    ::include("mod_battle_brothers_es/claves");
    ::include("mod_battle_brothers_es/mod_upd_es");
    ::BattleBrothersEs.ordenaReglas();
    ::include("mod_battle_brothers_es/upd");
});

// The Reforged corpus goes before Reforged, not after like that of Legends:
// Rosetta translates each fragment of a perk description when Reforged composes
// it, and that happens while Reforged loads.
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

// Reforged creates its connection with the JS in this queue.
mod.queue(">mod_reforged", function () {
    if (::Hooks.hasMod("mod_reforged") && "UI" in ::Reforged && "JSConnection" in ::Reforged.UI)
        ::BattleBrothersEs.Reforged.traduceComparacion(::Reforged.UI.JSConnection);
}, ::Hooks.QueueBucket.AfterHooks);
