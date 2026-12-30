// Enganche con Fantasy Brothers (mod_fantasybro, de cocowing). Lo incluye el
// preload desde su cola, solo si el mod está, después de él y de Rosetta.
//
// Lo que el mod escribe en partida no necesita enganche:
// - Las descripciones de los reclutas de Fantasy Town (xxfantasytown.nut) son una
//   frase al azar de una lista pegada a otra de otra lista, y el corpus tiene
//   cada una por separado: la suma la traduce la regla general de piezas.nut.
// - El nombre, el lema y la descripción de la facción de Fantasy Town, que el
//   mod pone con setName/setMotto/setDescription en asset_manager.update y se
//   guardan en la partida en inglés, se traducen al pintarse: la pantalla de
//   relaciones los pasa por Rosetta (caso de world_relations_screen) y el
//   nombre del asentamiento sale por el getName de world_entity.
// - Las coletillas de nombres tácticos (" (Rage)", " (Tamed)") van en
//   m.Name, que el getName de actor traduce entero: las cubren los patrones
//   del corpus.
// - «Rage», que el base traduce «Furia berserker», solo es el nombre de una
//   pasiva oculta (ai_damaged_passive, IsHidden): no sale en pantalla.
local strs = ::Rosetta.maps.es.strs;

// Botones que chocan con un par del base. Rosetta tiene una sola tabla por
// `en`, y dos botones del mod son una palabra suelta que el base ya traduce
// con otro sentido: «Good» (el visto bueno tras leer un libro de habilidades o
// beber una poción) es «Bondadoso», la reputación moral, y «Armor» (elegir
// qué mejora un pergamino) es «Armadura de trol», el nombre de un objeto. El
// texto del botón llega ya traducido de event.getUIButtons, que lo pasa por
// buildTextFromTemplate; aquí se corrige a la salida, solo en los eventos del
// mod. Se engancha la clase base porque los eventos no redefinen el método.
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

// El pasado «Vigilante» (Justiciero) de fantasy_monster_encounter_12_event no
// puede llevar par: es también el castellano de «Vigilant» y «Watchful». El
// evento lo enseña en la lista («<nombre> was a Vigilante») y se lo pone de
// título al hermano, y ese título se guarda en la partida. Se cambia solo al
// mostrarlo: m.Title sigue en inglés y la partida no depende del pack. La marca
// PastDone, que pone el mismo evento, distingue ese título de otro igual. Solo
// Legends tiene mujeres con género propio (getGender).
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

// El portal, que lleva a cualquier ciudad con la ventana del puerto.
mod.hook("scripts/entity/world/settlements/buildings/xxport_building", function ( q ) {
    q.getUITravelRoster = @(__original) function () {
        return ::BattleBrothersEs.destinos(__original());
    }
});

// El final de campaña de fantasy_monster_encounter_2_event llama a la pantalla
// con sus propios datos, sin pasar por getGameFinishData: el epílogo sale en
// castellano por buildTextFromTemplate, pero la puntuación y la última línea,
// que el mod pega después, no pasan por Rosetta. El título de esa línea ya
// viene traducido.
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
