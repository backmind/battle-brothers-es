// Enganche con Fantasy Brothers (mod_fantasybro, de cocowing). Lo incluye el
// preload desde su cola, solo si el mod está, después de él y de Rosetta.
//
// Las descripciones de los reclutas de Fantasy Town (xxfantasytown.nut, en el
// relleno de la plantilla de contratación) se arman pegando una frase al azar
// de la lista oneG y otra de twoG, y pasando el resultado por
// buildTextFromTemplate:
//
//     bg.m.RawDescription = this.buildTextFromTemplate(oneG[i] + twoG[j], vars);
//
// El wrapper global del runtime traduce la plantilla entera, y la plantilla
// pegada no tiene par: el corpus tiene cada fragmento por separado (11 y 12,
// que dan 132 combinaciones). Aquí se envuelve el global una vez más,
// encadenado como el caso 28 del pack: si la plantilla no tiene par y se parte
// por su primer ". " en dos fragmentos que sí lo tienen (el segundo empieza
// por espacio, en inglés y en castellano), se pega la traducción de cada uno.
// Los valores (%job%, %hom%, %nmy%) los traduce el caso 28; el nombre, no.
//
// La plantilla castellana se apunta en ::BattleBrothersEs.Hechos para que el
// wrapper del runtime no la recorra con las reglas golosas: no tiene par, y
// sin la marca la trocearía buscando uno.
//
// Lo demás que el mod escribe en partida no necesita enganche:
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
local hechos = ::BattleBrothersEs.Hechos;

local function fragmentos( _text ) {
    if (typeof _text != "string" || _text in strs) return null;
    local i = _text.find(". ");
    if (i == null) return null;
    local a = _text.slice(0, i + 1), b = _text.slice(i + 1);
    if (!(a in strs) || !(b in strs)) return null;
    return strs[a] + strs[b];
}
::BattleBrothersEs.fragmentosFantasyBro <- fragmentos;

local previa = ::buildTextFromTemplate;
::buildTextFromTemplate = function ( _text, _vars ) {
    local es = fragmentos(_text);
    if (es == null) return previa(_text, _vars);
    hechos[es] <- true;
    return previa(es, _vars);
}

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

::Hooks.getMod("mod_battle_brothers_es").hook("scripts/events/event", function ( q ) {
    q.getUIButtons = @(__original) function () {
        return retocaBotones(this.m.ID, __original());
    }
});
