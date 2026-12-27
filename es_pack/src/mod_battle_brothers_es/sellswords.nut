// Enganche con Sellswords Updated (SSU). Lo incluye el preload desde su cola,
// solo si SSU está y después de él y de Legends.
//
// SSU retoca en su cola descripciones de ventajas de Legends, y el texto
// resultante no tiene par. Las descripciones de ventajas pasan por
// ::Legends.tooltip, que el pack ya envuelve en legends.nut para traducir el
// texto crudo. Aquí se envuelve otra vez: legends.nut recibe el castellano
// (Rosetta lo deja como está). Sirve en cualquier orden de los dos envoltorios:
// si legends.nut queda por fuera, su búsqueda del par falla y el texto llega
// aquí en inglés; si queda por dentro, la línea «From the X perk group» que
// añade Legends al volver al menú viene detrás y se conserva.
//
// Lo que SSU monta en otros sitios (el temporizador de la arena, el daño de
// Muscularity) son patrones del corpus.

// Ventajas en las que SSU cambia una frase con MSU.String.replace. Se deshace
// el cambio para dar con el par de Legends y se rehace en castellano, con la
// frase que usa ese corpus.
local FRASES = [
    // 5 Spec* de armas de asta.
    ["has a reduced penalty", "no longer has a penalty", "ya no tiene penalización", "tiene una penalización reducida"],
    ["have a reduced penalty", "no longer have a penalty", "ya no tienen penalización", "tienen una penalización reducida"],
    // Desde la 9.0, también la Represalia de la maza y el tope de Ligero.
    ["now has [color=%positive%]35%[/color] chance to apply", "now has [color=%positive%]75%[/color] to apply",
     "ahora tiene un [color=%positive%]75%[/color] de probabilidad", "ahora tiene un [color=%positive%]35%[/color] de probabilidad"],
    ["body and head armor above 15, and is gone at 20.", "body and head armor above 15.",
     "de cabeza por encima de 15.", "de cabeza por encima de 15, y desaparece al llegar a 20."],
];

local sustituye = function (_s, _de, _a) {
    local i = _s.find(_de);
    while (i != null) {
        _s = _s.slice(0, i) + _a + _s.slice(i + _de.len());
        i = _s.find(_de, i + _a.len());
    }
    return _s;
}

::BattleBrothersEs.traduceVentajaSellswords <- function (_text) {
    if (typeof _text != "string") return _text;
    local original = _text;
    foreach (s in FRASES) original = sustituye(original, s[0], s[1]);
    if (original == _text) return _text;
    local es = ::Rosetta._(original);
    if (es == original) return _text;
    foreach (s in FRASES) es = sustituye(es, s[2], s[3]);
    return es;
}

// Sellswords 9 guarda sus textos en ::SSU.Strings y rellena los huecos {1}, {2}
// con ::SSU.text. El par del corpus es la plantilla, así que se traduce antes de
// rellenarla; el resultado ya está en castellano y Rosetta lo deja como está.
//
// - Los valores llegan casi siempre traducidos (nombres de personajes, objetos y
//   habilidades) o son números. Los que el mod saca en crudo se traducen según
//   la plantilla: TRADUCIBLES dice qué huecos. No se traducen todos porque un
//   hermano puede llamarse como una palabra con par.
// - El artículo inglés de «You gain {1}{2}» se quita.
// - Las plantillas que dan nombre a algo que se guarda en la partida (la torre
//   de una compañía, la bolsa de un compañero) no se tocan: se guarda el inglés
//   y al mostrarlo casan con su patrón del corpus.
local TRADUCIBLES = {
    ["{1} Fulfilled"] = [0],
    ["{1} shakes off the stun but loses {2}"] = [1],
    ["{1}'s {2} is hit for [b]{3}[/b] damage and suffers {4}!"] = [1, 3],
    ["{1}'s {2} is hit for [b]{3}[/b] damage"] = [1],
    ["{1} uses a feinted {2} and hits {3} (Chance: {4}, Rolled: {5})"] = [1],
    ["{1} uses a feinted {2} and misses {3} (Chance: {4}, Rolled: {5})"] = [1],
    ["{1} gains [color={2}]+{3}[/color] {4}"] = [3],
    ["{1} loses [color={2}]-{3}[/color] {4}"] = [3],
    ["{1} rallies due to {2}"] = [1],
    ["{1} by {2}"] = [0],
    ["{1} learns {2}"] = [1],
    ["Teach %them_student% the {1}."] = [0],
    ["Have already distracted {1}"] = [0],
    ["[color=%positive%]Taking aim:[/color] {1}"] = [0],
    ["{1}[color=%negative%] ({2}[/color]  [color=%positive%]{3}[/color][color=%negative%])[/color]"] = [0],
    ["{1} repaired for {2} points"] = [0],
    ["Headless {1}"] = [0],
    ["{1}'s tail"] = [0],
};
local GUARDADAS = {["{1}’s Tower"] = true, ["{1}'s Bag"] = true};
local ARTICULOS = {["a "] = true, ["an "] = true};

// Un valor puede llegar con su color puesto: [color=#1e468f]Dryad Horns[/color].
local traduceValor = function (_v) {
    local fin = "[/color]";
    if (typeof _v != "string" || _v.find("[color=") != 0 || _v.len() < fin.len() || _v.slice(-fin.len()) != fin)
        return ::Rosetta._(_v);
    local ini = _v.find("]") + 1;
    return _v.slice(0, ini) + ::Rosetta._(_v.slice(ini, -fin.len())) + fin;
}

::BattleBrothersEs.plantillaSellswords <- function (_text, _valores) {
    local strs = ::Rosetta.maps.es.strs;
    if (typeof _text != "string" || _text in GUARDADAS || !(_text in strs)) return _text;
    foreach (i, v in _valores) if (v in ARTICULOS) _valores[i] = "";
    if (_text in TRADUCIBLES)
        foreach (i in TRADUCIBLES[_text]) if (i in _valores) _valores[i] = traduceValor(_valores[i]);
    return strs[_text];
}

if ("SSU" in getroottable() && "text" in ::SSU) {
    // La descripción del origen de mercenarios lleva dentro la ventaja elegida.
    if ("ssu_sellswords_scenario" in ::SSU.Strings)
        TRADUCIBLES[::SSU.Strings.ssu_sellswords_scenario.Description] <- [0];
    local text = ::SSU.text, plantilla = ::BattleBrothersEs.plantillaSellswords;
    ::SSU.text = function (_text, ...) {
        local args = [this, plantilla(_text, vargv)];
        args.extend(vargv);
        return text.acall(args);
    }
}

if ("Legends" in getroottable() && "tooltip" in ::Legends) {
    local tooltip = ::Legends.tooltip, traduce = ::BattleBrothersEs.traduceVentajaSellswords;
    ::Legends.tooltip = function (_text, ...) {
        local args = [this, traduce(_text)];
        args.extend(vargv);
        return tooltip.acall(args);
    }
}

// Textos que SSU suma a uno de Legends o del juego base al crear el evento o el
// origen. Los trozos tienen par y la suma no: se apunta el par de la suma, y
// solo si están todos (mejor inglés entero que mezclado).
local mod = ::Hooks.getMod("mod_battle_brothers_es");

// El alce de la tundra: la pista de la cueva de hielo detrás del texto.
::BattleBrothersEs.parDelAlce <- function (_text) {
    local strs = ::Rosetta.maps.es.strs, pista = ::SSU.Strings.tundra_elk_destroyed_event.Hint;
    local i = _text.find(pista);
    if (i == null || i + pista.len() != _text.len()) return;
    local antes = _text.slice(0, i);
    if (antes in strs && pista in strs) strs[_text] <- strs[antes] + strs[pista];
}
// El origen nómada: una frase cambiada y otra al final, dentro del párrafo.
::BattleBrothersEs.parDelNomada <- function (_text) {
    local strs = ::Rosetta.maps.es.strs, s = ::SSU.Strings.legends_nomad_scenario;
    foreach (t in [s.InterloperOld, s.InterloperNew, s.DirtyFighters]) if (!(t in strs)) return;
    local fin = "\n" + s.DirtyFighters;
    local original = sustituye(sustituye(_text, fin, ""), s.InterloperNew, s.InterloperOld);
    if (original == _text || !(original in strs) || strs[original].find(strs[s.InterloperOld]) == null) return;
    local es = sustituye(strs[original], strs[s.InterloperOld], strs[s.InterloperNew]), n = es.len() - "[/p]".len();
    if (_text.find(fin) != null) {
        if (n < 0 || es.slice(n) != "[/p]") return;
        es = es.slice(0, n) + "\n" + strs[s.DirtyFighters] + "[/p]";
    }
    strs[_text] <- es;
}

if ("SSU" in getroottable() && "Strings" in ::SSU) {
    if ("tundra_elk_destroyed_event" in ::SSU.Strings)
        mod.hook("scripts/events/events/dlc4/location/tundra_elk_destroyed_event", function (q) {
            q.create = @(__original) function () {
                __original();
                foreach (screen in this.m.Screens) if (typeof screen.Text == "string") ::BattleBrothersEs.parDelAlce(screen.Text);
            }
        });
    if ("legends_nomad_scenario" in ::SSU.Strings)
        mod.hook("scripts/scenarios/world/legends_nomad_scenario", function (q) {
            q.create = @(__original) function () {
                __original();
                ::BattleBrothersEs.parDelNomada(this.m.Description);
            }
        });
}

// ssu_explore_treasures_contract rellena %prizetype% con una palabra del
// código: «un objeto afamado de tipo weapon». Suelta no puede llevar par,
// porque es también el nombre de ranuras y sprites.
local TIPOS = {weapon = "arma", shield = "escudo", armor = "armadura", helmet = "casco"};
local previa = ::buildTextFromTemplate;
::buildTextFromTemplate = function (_text, _vars) {
    foreach (i, v in _vars)
        if (typeof v == "array" && v.len() == 2 && v[0] == "prizetype" && v[1] in TIPOS) _vars[i] = [v[0], TIPOS[v[1]]];
    return previa(_text, _vars);
}
