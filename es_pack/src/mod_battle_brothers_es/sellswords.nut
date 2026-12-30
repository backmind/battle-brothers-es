// Hook for Sellswords Updated (SSU). The preload includes it from its queue,
// only if SSU is present and after it and after Legends.
//
// SSU changes Legends perk descriptions in its queue, and the resulting text has
// no pair. The perk descriptions go through ::Legends.tooltip, which the pack
// already wraps in legends.nut to translate the raw text. Here it is wrapped
// again: legends.nut receives the Spanish (Rosetta leaves it as it is). It works
// with the two wrappers in either order: if legends.nut ends up outside, its
// search for the pair fails and the text arrives here in English. If it ends up
// inside, the "From the X perk group" line that Legends adds on returning to the
// menu comes after and is kept.
//
// What SSU builds in other places (the arena timer, the damage of Muscularity)
// are corpus patterns.

// Perks in which SSU changes a sentence with MSU.String.replace. The change is
// undone to find the Legends pair and made again in Spanish, with the sentence
// that that corpus uses.
local FRASES = [
    // 5 polearm Spec* perks.
    ["has a reduced penalty", "no longer has a penalty", "ya no tiene penalización", "tiene una penalización reducida"],
    ["have a reduced penalty", "no longer have a penalty", "ya no tienen penalización", "tienen una penalización reducida"],
    // Since 9.0, also the mace's Represalia (Retaliation) and the cap of Ligero
    // (Nimble).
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

// Sellswords 9 keeps its texts in ::SSU.Strings and fills in the gaps {1}, {2}
// with ::SSU.text. The corpus pair is the template, so it is translated before
// it is filled in. The result is already in Spanish and Rosetta leaves it as it
// is.
//
// - The values almost always arrive translated (names of characters, items and skills) or
//   are numbers. Those that the mod gives raw are translated depending on the template:
//   TRADUCIBLES says which gaps. Not all of them are translated because a brother can have
//   a word with a pair as his name.
// - The English article of "You gain {1}{2}" is removed.
// - The templates that name something saved in the campaign (the tower of a company, the
//   bag of a companion) are not touched: the English is saved and, when shown, it matches
//   its corpus pattern.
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

// A value can arrive with its color already on: [color=#1e468f]Dryad
// Horns[/color].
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
    // The description of the sellswords origin contains the chosen perk.
    if ("ssu_sellswords_scenario" in ::SSU.Strings)
        TRADUCIBLES[::SSU.Strings.ssu_sellswords_scenario.Description] <- [0];
    // The higgarian weapons contain the name and the description of the base
    // weapon.
    if ("ssu_higgarian_weapon" in ::SSU.Strings)
        foreach (t in ["Name", "Description"]) TRADUCIBLES[::SSU.Strings.ssu_higgarian_weapon[t]] <- [0];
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

// Texts that SSU adds to one of Legends or of the base game when creating the
// event or the origin. The fragments have a pair and the concatenation does not:
// the pair of the concatenation is registered, and only if all of them are there
// (the whole text in English is better than a mixture).
local mod = ::Hooks.getMod("mod_battle_brothers_es");

// The nomad origin: one sentence changed and another at the end, inside the
// paragraph.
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
    if ("legends_nomad_scenario" in ::SSU.Strings)
        mod.hook("scripts/scenarios/world/legends_nomad_scenario", function (q) {
            q.create = @(__original) function () {
                __original();
                ::BattleBrothersEs.parDelNomada(this.m.Description);
            }
        });
}

// ssu_explore_treasures_contract fills in %prizetype% with a word from the code:
// "un objeto afamado de tipo weapon" ("a famed item of type weapon"). On its own
// it cannot have a pair, because it is also the name of slots and sprites.
local TIPOS = {weapon = "arma", shield = "escudo", armor = "armadura", helmet = "casco"};
local previa = ::buildTextFromTemplate;
::buildTextFromTemplate = function (_text, _vars) {
    foreach (i, v in _vars)
        if (typeof v == "array" && v.len() == 2 && v[0] == "prizetype" && v[1] in TIPOS) _vars[i] = [v[0], TIPOS[v[1]]];
    return previa(_text, _vars);
}
