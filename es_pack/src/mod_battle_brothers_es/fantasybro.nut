// Hook for Fantasy Brothers (mod_fantasybro, by cocowing). The preload includes
// it from its queue, only if the mod is present, after it and after Rosetta.
//
// What the mod writes in play does not need a hook:
// - The descriptions of the Fantasy Town recruits (xxfantasytown.nut) are a random
//   sentence from one list joined to another from another list, and the corpus has each
//   one separately: the concatenation is translated by the general rule of piezas.nut.
// - The name, the motto and the description of the Fantasy Town faction, which the mod
//   sets with setName/setMotto/setDescription in asset_manager.update and which are
//   saved in the campaign in English, are translated when drawn: the relations screen
//   passes them through Rosetta (the world_relations_screen case) and the name of the
//   settlement comes out through the getName of world_entity.
// - The suffixes of tactical names (" (Rage)", " (Tamed)") go in m.Name, which the
//   getName of actor translates whole: the patterns of the corpus cover them.
// - "Rage", which the base game translates as "Furia berserker", is only the name of a
//   hidden passive (ai_damaged_passive, IsHidden): it does not show on screen.
local strs = ::Rosetta.maps.es.strs;

// Buttons that clash with a base game pair. Rosetta has a single table keyed by
// `en`, and two buttons of the mod are a single word that the base game already
// translates in another sense: "Good" (the approval after reading a skill book or
// drinking a potion) is "Bondadoso" ("kind"), the moral reputation, and "Armor"
// (choosing what a scroll improves) is "Armadura de trol" ("troll armor"), the
// name of an item. The text of the button arrives already translated from
// event.getUIButtons, which passes it through buildTextFromTemplate. Here it is
// corrected on the way out, only in the events of the mod. The base class is
// hooked because the events do not redefine the method.
local eventos = {};
foreach (id in ["changepotion", "chaospotion", "skillbook", "skillbook2", "skillbookz", "uscroll"])
    eventos["event.xxzz" + id + "_event"] <- true;
local botones = {};
foreach (en, es in {Good = "Bien", Armor = "Armadura"})
    if (en in strs) botones[strs[en]] <- es;

local function retocaBotones( _id, _botones ) {
    if (!(_id in eventos)) return _botones;
    foreach (b in _botones)
        if ("text" in b && b.text in botones) b.text = botones[b.text];
    return _botones;
}
::BattleBrothersEs.retocaBotonesFantasyBro <- retocaBotones;

// The "Vigilante" past (Justiciero) of fantasy_monster_encounter_12_event cannot
// have a pair: it is also the Spanish for "Vigilant" and "Watchful". The event
// shows it in the list ("<nombre> was a Vigilante") and gives it to the brother
// as a title, and that title is saved in the campaign. It is changed only when
// shown: m.Title stays in English and the campaign does not depend on the pack.
// The PastDone flag, which the same event sets, tells that title from another
// identical one. Only Legends has women with their own gender (getGender).
local conLegends = ::Hooks.hasMod("mod_legends");
local justiciero = @(_bro) conLegends && _bro.getGender() == 1 ? "Justiciera" : "Justiciero";
local COLA = " was a Vigilante";

local mod = ::Hooks.getMod("mod_battle_brothers_es");
mod.hook("scripts/events/event", function ( q ) {
    q.getUIButtons = @(__original) function () {
        return retocaBotones(this.m.ID, __original());
    }
    q.getUIList = @(__original) function () {
        local ret = __original();
        if (this.m.ID != "event.fantasy_monster_encounter_12_event") return ret;
        foreach (lista in ret)
            foreach (item in lista.items) {
                local n = item.text.len() - COLA.len();
                if (n < 0 || item.text.slice(n) != COLA) continue;
                local es = justiciero(this.m.HedgeKnight1);
                item.text = item.text.slice(0, n) + (es == "Justiciera" ? " era una " : " era un ") + es;
            }
        return ret;
    }
});
mod.hookTree("scripts/entity/tactical/actor", function ( q ) {
    q.getTitle = @(__original) function () {
        local ret = __original();
        return ret == "Vigilante" && this.m.Title == ret && this.getFlags().has("PastDone") ? justiciero(this) : ret;
    }
    q.getName = @(__original) function () {
        local ret = __original();
        if (this.m.Title != "Vigilante" || !this.getFlags().has("PastDone")) return ret;
        local n = ret.len() - " Vigilante".len();
        return n >= 0 && ret.slice(n) == " Vigilante" ? ret.slice(0, n) + " " + justiciero(this) : ret;
    }
});

// The portal, which leads to any town with the harbor window.
mod.hook("scripts/entity/world/settlements/buildings/xxport_building", function ( q ) {
    q.getUITravelRoster = @(__original) function () {
        return ::BattleBrothersEs.destinos(__original());
    }
});

// The end of campaign of fantasy_monster_encounter_2_event calls the screen with
// its own data, without going through getGameFinishData: the epilogue comes out
// in Spanish through buildTextFromTemplate, but the score and the last line,
// which the mod adds afterwards, do not go through Rosetta. The title in that
// line already comes translated.
mod.hook("scripts/ui/screens/world/world_game_finish_screen", function ( q ) {
    q.show = @(__original) function ( _data ) {
        if (typeof _data == "table" && "Text" in _data && "Score" in _data) {
            _data.Score = ::Rosetta._(_data.Score);
            local i = _data.Text.find("\n\n[color=#bfbfbf]- The tale of the '");
            if (i != null) _data.Text = _data.Text.slice(0, i) + ::Rosetta._(_data.Text.slice(i));
        }
        return __original(_data);
    }
});
