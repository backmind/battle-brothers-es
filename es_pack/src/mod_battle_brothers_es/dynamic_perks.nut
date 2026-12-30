// Hook for Dynamic Perks. The preload includes it from its queue, after
// Dynamic Perks.
//
// The names and descriptions of the perk groups and of their collections reach
// the interface through toUIData() and the tooltips through getName(), without
// going through any text path of Rosetta. They are translated in the getter,
// as Rosetta does with those of skills and items. hookTree is used to reach
// the groups that Reforged and other mods define as subclasses.
local mod = ::Hooks.getMod("mod_battle_brothers_es");
local traduce = @(__original) function () {
    return ::Rosetta.translate(__original());
};
// Names that share their literal with an item of the base game ("Espada
// recta", "Alabarda", "Armadura de trol") and here mean the whole class, as in
// Legends.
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

// The overview screen (the "DP" button) adds two hand-written categories,
// "Special" and "Loose Perks", which are neither groups nor collections.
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
