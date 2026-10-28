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
    {
        // ::DynamicPerks.Mod.Debug.printError("no collection with ID \'" + _id + "\'");
        mode = "pattern"
        en = "no collection with ID '<_id>'"
        es = ""
    }
    // FILE: dynamic_perks\hooks\config\tip_of_the_day.nut
    // context: ::Const.TipOfTheDay.extend()
    {
        en = "Dynamic Perks: You can press 'Shift' while hovering over a perk in your perk tree to highlight all other perks of the same group."
        es = ""
    }
    // context: ::Const.TipOfTheDay.extend()
    {
        en = "Dynamic Perks: You can access a complete perk overview with search function by clicking on the [DP] button when viewing a brother's perk tree."
        es = ""
    }
    // FILE: dynamic_perks\hooks\ui\screens\tooltip\tooltip_events.nut
    // context: tooltip_events.q.general_queryUIPerkTooltipData.::MSU.isIn()
    {
        en = "PerkGroupIDs"
        es = ""
    }
    // context: tooltip_events.q.general_queryUIPerkTooltipData.ret.push().text.::DynamicPerks.Mod.Tooltips.parseString().format()
    {
        // text = ::DynamicPerks.Mod.Tooltips.parseString(format("[%s|PerkGroup+%s] perk group", pg.getName(), perkGroupID))
        mode = "pattern"
        en = "[<pg.getName()>|PerkGroup+<perkGroupID>] perk group"
        es = ""
    }
    // en = "Available, but this character has no perk point to spend"
    // en base_es
    // en = "Locked until <remaining:int> more perk points are spent"
    // en base_es
    // en = "Locked until <remaining:int> more perk point is spent"
    // en base_es
    // FILE: dynamic_perks\keybinds.nut
    // context: ::DynamicPerks.QueueBucket.AfterHooks.push().::DynamicPerks.Mod.Keybinds.addJSKeybind()
    {
        en = "shift"
        es = ""
    }
    // context: ::DynamicPerks.QueueBucket.AfterHooks.push().::DynamicPerks.Mod.Keybinds.addJSKeybind()
    {
        en = "Highlight perk groups"
        es = ""
    }
    // context: ::DynamicPerks.QueueBucket.AfterHooks.push().::DynamicPerks.Mod.Keybinds.addJSKeybind()
    {
        en = "Highlights all the perks that belong to a perk group."
        es = ""
    }
    // FILE: dynamic_perks\mod_settings.nut
    // en = "General"
    // en base_es
    // context: generalPage.addBooleanSetting()
    {
        en = "Perk Group Highlighting"
        es = ""
    }
    // context: generalPage.addBooleanSetting()
    {
        en = "Highlight perks belonging to the same perk group when hovering over a perk in a character's perk tree."
        es = ""
    }
    // FILE: scripts\!mods_preload\dynamic_perks.nut
    // context: ::DynamicPerks.Name
    {
        en = "Dynamic Perks Framework (DPF)"
        es = ""
    }
    // context: ::DynamicPerks.HooksMod.queue().::DynamicPerks.Mod.Keybinds.addSQKeybind()
    {
        en = "escape"
        es = ""
    }
    // context: ::DynamicPerks.HooksMod.queue().::DynamicPerks.Mod.Keybinds.addSQKeybind()
    {
        en = "Close Overview Screen"
        es = ""
    }
    // context: ::DynamicPerks.HooksMod.queue().tooltipImageKeywords[perkGroup.getIcon()]
    {
        // tooltipImageKeywords[perkGroup.getIcon()] <- "PerkGroup+" + perkGroup.getID();
        mode = "pattern"
        en = "PerkGroup+<perkGroup.getID()>"
        es = ""
    }
    // FILE: scripts\mods\mod_dynamic_perks\classes\perk_group.nut
    // context: perk_group.m.Name
    {
        en = "Not initialized Perk Group"
        es = ""
    }
    // context: perk_group.getTooltip.ret.push().text
    {
        // text = "Tier " + (i + 1) + ":",
        mode = "pattern"
        en = "Tier <i + 1>:"
        es = ""
    }
    // context: perk_group.addPerk.::DynamicPerks.Mod.Debug.printWarning()
    {
        // ::DynamicPerks.Mod.Debug.printWarning("Perk " + _id + " already exists in perk group " + this.getID() + " at tier " + (row + 1));
        mode = "pattern"
        en = "Perk <_id> already exists in perk group <this.getID()> at tier <row + 1>"
        es = ""
    }
    // FILE: scripts\mods\mod_dynamic_perks\classes\perk_group_collection.nut
    // context: perk_group_collection.m.Name
    {
        en = "Uninitialized perk group collection"
        es = ""
    }
    // context: perk_group_collection.setGroups.::DynamicPerks.Mod.Debug.printError()
    {
        // ::DynamicPerks.Mod.Debug.printError(groupID + " is not a valid perk_group ID");
        mode = "pattern"
        en = "<groupID> is not a valid perk_group ID"
        es = ""
    }
    // context: perk_group_collection.setOrderOfAssignment.::MSU.requireOneFromTypes()
    {
        en = "integer"
        es = ""
    }
    // context: perk_group_collection.setOrderOfAssignment.::MSU.requireOneFromTypes()
    {
        en = "float"
        es = ""
    }
    // FILE: scripts\mods\mod_dynamic_perks\classes\perk_tree.nut
    // context: perk_tree.addFromDynamicMap.::DynamicPerks.Mod.Debug.printError()
    {
        // ::DynamicPerks.Mod.Debug.printError("No perk group with id \'" + id + "\'");
        mode = "pattern"
        en = "No perk group with id '<id>'"
        es = ""
    }
    // context: perk_tree.setTemplate.::DynamicPerks.Mod.Debug.printError()
    {
        // ::DynamicPerks.Mod.Debug.printError(perkID + " is not a valid perk ID.");
        mode = "pattern"
        en = "<perkID> is not a valid perk ID."
        es = ""
    }
    // context: perk_tree.addPerk.::DynamicPerks.Mod.Debug.printError()
    {
        // ::DynamicPerks.Mod.Debug.printError("No perk with ID: " + _perkID);
        mode = "pattern"
        en = "No perk with ID: <_perkID>"
        es = ""
    }
    // FILE: scripts\ui\screens\dpf_perk_overview_screen.nut
    // context: dpf_perk_overview_screen.::inherit().getUIData.specialGroupCollection.ID
    {
        en = "special"
        es = ""
    }
    // context: dpf_perk_overview_screen.::inherit().getUIData.specialGroupCollection.Name
    {
        en = "Special"
        es = ""
    }
    // context: dpf_perk_overview_screen.::inherit().getUIData.loosePerksCollection.Name
    {
        en = "Loose Perks"
        es = ""
    }
    // context: dpf_perk_overview_screen.::inherit().getUIData.loosePerksCollection.PerkGroups.loose_perks_group.perkGroup.ID
    {
        en = "looseperksgroup"
        es = ""
    }
]
::Rosetta.add(rosetta, pairs);
