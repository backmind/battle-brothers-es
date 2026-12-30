// Hook for Stronghold. The preload includes it from its late queue, only if
// Stronghold is present and after Rosetta, because it wraps from the outside
// two functions that Rosetta already wrapped to translate.
//
// "Stronghold" is both the name of the mod, which stays in English, and level 4
// of the base, which is "Bastión". The corpus can only give one translation to
// the string on its own, and it gives that of the level, which comes up in many
// more places. Here the name of the mod is put back in the two places where it
// is the mod: the tab of the MSU settings screen and the title of the retinue
// button ("Click here to learn more about Stronghold.").
local mod = ::Hooks.getMod("mod_battle_brothers_es");
local id = ::Stronghold.ID;

// Two texts share their literal with Legends and call for different Spanish:
// there "Collector" is a trait of the noble houses (Coleccionista) and here the
// building that gathers plants and creature remains (Recolector). There
// "Incoming!" is a skill (¡A cubierto!, "Take cover!") and here the warning of
// an attack (¡Ahí vienen!, "Here they come!"). The corpus is global, so the
// Stronghold one does not have those pairs and their Spanish is set here, in
// each place where the mod shows them.
local esRecolector = @(_s) _s == "Collector" || _s == ::Rosetta.translate("Collector");

local getUIData = ::MSU.Class.SettingsPanel.getUIData;
::MSU.Class.SettingsPanel.getUIData <- function (_flags = []) {
    local ret = getUIData.call(this, _flags);
    if (this.ID != id) return ret;
    ret.name = this.Name;
    foreach (pagina in ret.pages)
        foreach (ajuste in pagina.settings)
            if (esRecolector(ajuste.name)) ajuste.name = "Recolector";
    return ret;
}

// The levels of the base ("Puesto avanzado", "Fuerte"...) are capitalized as a
// name (that of the base on the map, the label of the level), but inside a
// sentence they go in lowercase: "Tu puesto avanzado", "Defender tu fuerte".
// Rosetta only knows how to translate a gap (<x:t>), so the corpus marks these
// with <x:m>, and here they are translated and put in lowercase before Rosetta
// builds the sentence, because it inserts a gap without the t flag exactly as
// it is. If what was captured has no translation, the rule fails just as with
// <x:t>.
local useRule = ::Rosetta.useRule;
::Rosetta.useRule = function (_rule, _str, _matches, ...) {
    if (!("minuscula" in _rule)) {
        _rule.minuscula <- [];
        foreach (v in _rule)
            if (typeof v == "array")
                foreach (p in v)
                    if (typeof p == "table" && "flags" in p && p.flags == "m") _rule.minuscula.push(p.name);
    }
    foreach (k in _rule.minuscula) {
        local t = _matches[k], tt = this.translate(t);
        if (tt == t && this._isInteresting(t)) return null;
        _matches[k] = tt.slice(0, 1).tolower() + tt.slice(1);
    }
    local args = [this, _rule, _str, _matches];
    args.extend(vargv);  // since Rosetta 0.7.0 one more argument arrives
    return useRule.acall(args);
}

// The base screen sends the definitions of the mod (::Stronghold.Buildings,
// Locations, VisualsMap) to the JS with the English text as it is: no Rosetta
// getter goes through there. The screen cannot be hooked: Stronghold creates
// it, with its modules, inside its queue, and Modern Hooks applies the hooks to
// a class when all the queues have finished, when that instance already exists
// and does not accept changes. So the definitions, which are only read to be
// drawn, are translated in place. Only the visible text: the ids, paths, images
// and the IsValid functions of the requirements are not touched. Neither are
// the levels (::Stronghold.BaseTiers): their English name is used to compose
// that of the base, which the corpus patterns translate.
local traduceDefinicion = function (_def) {
    foreach (k in ["Name", "Description"])
        if (k in _def && typeof _def[k] == "string") _def[k] = ::Rosetta.translate(_def[k]);
    if ("Requirements" in _def)
        foreach (r in _def.Requirements)
            if ("Text" in r) r.Text = ::Rosetta.translate(r.Text);
    // It is ::Const.MoodStateName by reference: a copy, without touching the
    // one of the game.
    if ("MoodStateNames" in _def)
        _def.MoodStateNames = _def.MoodStateNames.map(@(_s) ::Rosetta.translate(_s));
}
foreach (d in ::Stronghold.Buildings) traduceDefinicion(d);
foreach (d in ::Stronghold.Locations) traduceDefinicion(d);
if ("Collector" in ::Stronghold.Locations) ::Stronghold.Locations.Collector.Name = "Recolector";
mod.hook("scripts/entity/world/attached_location/collector_location", function (q) {
    q.getName = @(__original) function () {
        local n = __original();
        return esRecolector(n) ? "Recolector" : n;
    }
    q.getRealName = @(__original) function () {
        local n = __original();
        return esRecolector(n) ? "Recolector" : n;
    }
});
mod.hook("scripts/contracts/contracts/stronghold_defeat_assailant_contract", function (q) {
    q.createScreens = @(__original) function () {
        __original();
        foreach (s in this.m.Screens)
            if ("Title" in s && s.Title == "Incoming!") s.Title = "¡Ahí vienen!";
    }
});
// The author of the look is a proper name.
foreach (d in ::Stronghold.VisualsMap) d.Name = ::Rosetta.translate(d.Name);

// The Varios (miscellaneous) section (roads and gifts) lists the factions with
// faction.getName() and getPlayerRelationAsText(), and the gifts with
// item.m.Name: none of that goes through Rosetta, and "Free City of Maknes"
// came out (QA 29 Oct). The pack translates them in each game screen that shows
// them (Case 25 of the hooks), not in the getter, because there is code that
// compares. Here the module cannot be hooked, but the screen looks it up in its
// m.Modules table every time (getModule), and that table can be touched: its
// place is taken by a wrapper that forwards everything to the module, with the
// module as this (connectUI passes this to the engine), except getUIData, which
// translates what the module fills in. Only the text of those three keys. If
// the table is not there, nothing is done.
local claves = {Name = 1, FactionName = 1, Relation = 1};
local traduceEnSitio;
traduceEnSitio = function (_v) {
    if (typeof _v == "array") foreach (e in _v) traduceEnSitio(e);
    else if (typeof _v == "table")
        foreach (k, e in _v) {
            if (typeof e == "string") { if (k in claves) _v[k] = ::Rosetta.translate(e); }
            else traduceEnSitio(e);
        }
}
local envuelveModulo = function (_original) {
    local envoltorio = {
        getUIData = function (_ret) {
            local ret = _original.getUIData(_ret);
            traduceEnSitio(_ret);
            return ret;
        }
    };
    envoltorio.setdelegate({
        _get = function (_k) {
            local v = _original[_k];
            if (typeof v != "function") return v;
            return function (...) {
                local args = [_original];
                args.extend(vargv);
                return v.acall(args);
            };
        }
    });
    return envoltorio;
}
::BattleBrothersEs.envuelveModuloStronghold <- envuelveModulo;
try {
    local entrada = ::Stronghold.StrongholdScreen.m.Modules.MiscModule;
    entrada.Module = envuelveModulo(entrada.Module);
} catch (e) {}

// The label of the base and of its hamlet on the map. updateTown writes it with
// getName() in UTF-8, and the engine draws it in cp1252: the accent mark and
// the ñ came out broken. It is converted as in Case 34 of the hooks. These can
// be hooked: they are created in play, not in the queue. Changing the name from
// the base screen writes the label without going through here. It is fixed at
// the next updateTown (on loading the campaign or on upgrading the base). The
// faction of the base is called "The " + company (stronghold_various.nut,
// buildMainBase), and it came out in the tooltips as "Desde The Battle
// Brothers". The English article is removed when it is read, not when it is
// created: the name is saved with the campaign, and this way it also works for
// those already started.
mod.hook("scripts/factions/stronghold_player_faction", function (q) {
    q.getName = @(__original) function () {
        local n = __original(), c = ::World.Assets.getName();
        return n == "The " + c ? c : n;
    }
});

foreach (src in ["stronghold_player_base", "stronghold_hamlet"])
    mod.hook("scripts/entity/world/settlements/" + src, function (q) {
        q.updateTown = @(__original) function () {
            __original();
            try {
                if (this.hasLabel("name")) {
                    local l = this.getLabel("name");
                    l.Text = ::BattleBrothersEs.aLatin1(l.Text);
                }
            } catch (e) {}
        }
    });

// The situation of the player's base is called "The " + company + "'s boon",
// and for the English possessive the mod removes the final "s" of the company:
// "Los Halcones Negros" would become "Los Halcones Negro", and a pattern cannot
// put that back. It is composed here in Spanish, with the whole name. It is
// "Comercio" (trade) and not "Bendición" (blessing): the situation sets the
// market prices according to the level, and at the outpost its description says
// that the merchants have little to gain. The notices of gaining and losing it
// would go through the base game rule "<actor> now has <name:t>", which says
// "sufre de" ("suffers from") and does not match a name with no pair. They go
// here too.
mod.hook("scripts/entity/world/settlements/situations/stronghold_well_supplied_situation", function (q) {
    q.defineName = @(__original) function () {
        return "Comercio de " + ::World.Assets.getName();
    }
    q.getAddedString = @(__original) function (_s) {
        return _s + " cuenta ahora con " + this.m.Name;
    }
    q.getRemovedString = @(__original) function (_s) {
        return _s + " ya no cuenta con " + this.m.Name;
    }
});

mod.hook("scripts/ui/screens/tooltip/tooltip_events", function (q) {
    // With vargv, like the Rosetta wrapper: Modern Hooks warns if a function
    // with vargv is wrapped with fixed parameters.
    q.onQueryUIElementTooltipData = @(__original) function (...) {
        local args = [this];
        args.extend(vargv);
        local ret = __original.acall(args);
        local id = vargv.len() > 1 ? vargv[1] : null;
        if (id == "stronghold-retinue-button" && ret != null && ret.len() > 0 && ret[0].type == "title")
            ret[0].text = "Stronghold";
        return ret;
    }
});
