// Enganche con Dynamic Perks. Lo incluye el preload desde su cola, después de
// Dynamic Perks.
//
// Los nombres y descripciones de los grupos de ventajas y de sus colecciones
// llegan a la interfaz por toUIData() y a los tooltips por getName(), sin
// pasar por ningún conducto de Rosetta. Se traducen en el getter, como hace
// Rosetta con los de habilidades y objetos; hookTree para llegar a los grupos
// que definen Reforged y otros mods como subclases.
local mod = ::Hooks.getMod("mod_battle_brothers_es");
local traduce = @(__original) function () {
    return ::Rosetta.translate(__original());
};
// Nombres que comparten literal con un objeto del juego base («Espada recta»,
// «Alabarda», «Armadura de trol») y aquí son la clase entera, como en Legends.
local CLASES = {Sword = "Espada", Polearm = "Arma de asta", Armor = "Armadura"};
local traduceNombre = @(__original) function () {
    local nombre = __original();
    return nombre in CLASES ? CLASES[nombre] : ::Rosetta.translate(nombre);
};

mod.hookTree("scripts/mods/mod_dynamic_perks/classes/perk_group", function (q) {
    q.getName = traduceNombre;
    q.getDescription = traduce;
});

mod.hookTree("scripts/mods/mod_dynamic_perks/classes/perk_group_collection", function (q) {
    q.getName = traduceNombre;
});

// La pantalla de resumen (botón «DP») añade dos categorías escritas a mano,
// «Special» y «Loose Perks», que no son grupos ni colecciones.
mod.hook("scripts/ui/screens/dpf_perk_overview_screen", function (q) {
    q.getUIData = @(__original) function () {
        local ret = __original();
        foreach (categoria in ret) {
            if ("Name" in categoria) categoria.Name = ::Rosetta.translate(categoria.Name);
            if (!("PerkGroups" in categoria)) continue;
            foreach (entrada in categoria.PerkGroups) {
                local g = entrada.perkGroup;
                if ("Name" in g) g.Name = ::Rosetta.translate(g.Name);
                if ("Description" in g) g.Description = ::Rosetta.translate(g.Description);
            }
        }
        return ret;
    };
});
