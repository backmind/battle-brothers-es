if (!("Rosetta" in getroottable())) return;
if (::Hooks.SQClass.ModVersion(::Rosetta.Version) < ::Hooks.SQClass.ModVersion("0.5.0")) return;

local rosetta = {
    mod = {id = "mod_dynamic_perks", version = "0.5.1"}
    author = "..."
    lang = "es"
}
local pairs = [
    // FILE: dynamic_perks\config.nut
    // context: ::DynamicPerks.PerkGroupCategories.remove.::DynamicPerks.Mod.Debug.printError()
    // en = "no collection with ID '<_id>'"  // mensaje del registro de depuración
    // FILE: dynamic_perks\hooks\config\tip_of_the_day.nut
    // context: ::Const.TipOfTheDay.extend()
    {
        en = "Dynamic Perks: You can press 'Shift' while hovering over a perk in your perk tree to highlight all other perks of the same group."
        es = "Dynamic Perks: puedes pulsar «Mayús» mientras pasas el cursor sobre una ventaja de tu árbol de ventajas para resaltar todas las demás ventajas del mismo grupo."
    }
    // context: ::Const.TipOfTheDay.extend()
    {
        en = "Dynamic Perks: You can access a complete perk overview with search function by clicking on the [DP] button when viewing a brother's perk tree."
        es = "Dynamic Perks: puedes ver un resumen completo de las ventajas, con buscador, pulsando el botón [DP] cuando miras el árbol de ventajas de un hermano."
    }
    // FILE: dynamic_perks\hooks\ui\screens\tooltip\tooltip_events.nut
    // context: tooltip_events.q.general_queryUIPerkTooltipData.::MSU.isIn()
    // en = "PerkGroupIDs"  // cadena interna
    // context: tooltip_events.q.general_queryUIPerkTooltipData.ret.push().text.::DynamicPerks.Mod.Tooltips.parseString().format()
    {
        // text = ::DynamicPerks.Mod.Tooltips.parseString(format("[%s|PerkGroup+%s] perk group", pg.getName(), perkGroupID))
        mode = "pattern"
        en = "[<name:str>|PerkGroup+<id:str>] perk group"
        // Sin :t: el nombre llega ya traducido (dynamic_perks.nut envuelve getName).
        es = "Grupo de ventajas [<name>|PerkGroup+<id>]"
    }
    // en = "Available, but this character has no perk point to spend"
    // en base_es
    // en = "Locked until <remaining:int> more perk points are spent"
    // en base_es
    // en = "Locked until <remaining:int> more perk point is spent"
    // en base_es
    // FILE: dynamic_perks\keybinds.nut
    // context: ::DynamicPerks.QueueBucket.AfterHooks.push().::DynamicPerks.Mod.Keybinds.addJSKeybind()
    // en = "shift"  // nombre de tecla del atajo
    // context: ::DynamicPerks.QueueBucket.AfterHooks.push().::DynamicPerks.Mod.Keybinds.addJSKeybind()
    {
        en = "Highlight perk groups"
        es = "Resaltar grupos de ventajas"
    }
    // context: ::DynamicPerks.QueueBucket.AfterHooks.push().::DynamicPerks.Mod.Keybinds.addJSKeybind()
    {
        en = "Highlights all the perks that belong to a perk group."
        es = "Resalta todas las ventajas que pertenecen a un grupo de ventajas."
    }
    // FILE: dynamic_perks\mod_settings.nut
    // en = "General"
    // en base_es
    // context: generalPage.addBooleanSetting()
    {
        en = "Perk Group Highlighting"
        es = "Resaltado de grupos de ventajas"
    }
    // context: generalPage.addBooleanSetting()
    {
        en = "Highlight perks belonging to the same perk group when hovering over a perk in a character's perk tree."
        es = "Resalta las ventajas del mismo grupo al pasar el cursor sobre una ventaja del árbol de ventajas de un personaje."
    }
    // FILE: scripts\!mods_preload\dynamic_perks.nut
    // context: ::DynamicPerks.Name
    // en = "Dynamic Perks Framework (DPF)"  // nombre del mod, no se traduce
    // context: ::DynamicPerks.HooksMod.queue().::DynamicPerks.Mod.Keybinds.addSQKeybind()
    // en = "escape"  // nombre de tecla del atajo
    // context: ::DynamicPerks.HooksMod.queue().::DynamicPerks.Mod.Keybinds.addSQKeybind()
    {
        en = "Close Overview Screen"
        es = "Cerrar la pantalla de resumen"
    }
    // context: ::DynamicPerks.HooksMod.queue().tooltipImageKeywords[perkGroup.getIcon()]
    // en = "PerkGroup+<perkGroup.getID()>"  // cadena interna
    // FILE: scripts\mods\mod_dynamic_perks\classes\perk_group.nut
    // context: perk_group.m.Name
    // en = "Not initialized Perk Group"  // nombre por defecto de un grupo sin iniciar
    // context: perk_group.getTooltip.ret.push().text
    {
        // text = "Tier " + (i + 1) + ":",
        mode = "pattern"
        en = "Tier <n:int>:"
        es = "Nivel <n>:"
    }
    // context: perk_group.addPerk.::DynamicPerks.Mod.Debug.printWarning()
    // en = "Perk <_id> already exists in perk group <this.getID()> at tier <row + 1>"  // mensaje del registro de depuración
    // FILE: scripts\mods\mod_dynamic_perks\classes\perk_group_collection.nut
    // context: perk_group_collection.m.Name
    // en = "Uninitialized perk group collection"  // nombre por defecto de una colección sin iniciar
    // context: perk_group_collection.setGroups.::DynamicPerks.Mod.Debug.printError()
    // en = "<groupID> is not a valid perk_group ID"  // mensaje del registro de depuración
    // context: perk_group_collection.setOrderOfAssignment.::MSU.requireOneFromTypes()
    // en = "integer"  // cadena interna
    // context: perk_group_collection.setOrderOfAssignment.::MSU.requireOneFromTypes()
    // en = "float"  // cadena interna
    // FILE: scripts\mods\mod_dynamic_perks\classes\perk_tree.nut
    // context: perk_tree.addFromDynamicMap.::DynamicPerks.Mod.Debug.printError()
    // en = "No perk group with id '<id>'"  // mensaje del registro de depuración
    // context: perk_tree.setTemplate.::DynamicPerks.Mod.Debug.printError()
    // en = "<perkID> is not a valid perk ID."  // mensaje del registro de depuración
    // context: perk_tree.addPerk.::DynamicPerks.Mod.Debug.printError()
    // en = "No perk with ID: <_perkID>"  // mensaje del registro de depuración
    // FILE: scripts\ui\screens\dpf_perk_overview_screen.nut
    // context: dpf_perk_overview_screen.::inherit().getUIData.specialGroupCollection.ID
    // en = "special"  // cadena interna
    // context: dpf_perk_overview_screen.::inherit().getUIData.specialGroupCollection.Name
    {
        en = "Special"
        es = "Especial"
    }
    // context: dpf_perk_overview_screen.::inherit().getUIData.loosePerksCollection.Name
    {
        en = "Loose Perks"
        es = "Ventajas sueltas"
    }
    // context: dpf_perk_overview_screen.::inherit().getUIData.loosePerksCollection.PerkGroups.loose_perks_group.perkGroup.ID
    // en = "looseperksgroup"  // cadena interna
]
::Rosetta.add(rosetta, pairs);
