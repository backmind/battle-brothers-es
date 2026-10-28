if (!("Rosetta" in getroottable())) return;
if (::Hooks.SQClass.ModVersion(::Rosetta.Version) < ::Hooks.SQClass.ModVersion("0.5.0")) return;

local rosetta = {
    mod = {id = "mod_nested_tooltips", version = "0.5.3"}
    author = "..."
    lang = "es"
}
local pairs = [
    // FILE: mod_nested_tooltips\hooks\skills\skill.nut
    // en = "<v:val_tag> of damage ignores armor"
    // en base_es
    // context: skill.q.__MSU_getNestedTooltipSafe.::NestedTooltips.Mod.Debug.printWarning().format()
    {
        // ::NestedTooltips.Mod.Debug.printWarning(format("Could not fetch nested tooltip for skill %s, so returning base skill tooltip. Error: %s", this.getID(), error));
        mode = "pattern"
        en = "Could not fetch nested tooltip for skill <this.getID()>, so returning base skill tooltip. Error: <error>"
        es = ""
    }
    // FILE: mod_nested_tooltips\hooks\ui\screens\tooltip\tooltip_events.nut
    // en = "entity"
    // en = "ground"
    // en = "stash"
    // FILE: mod_nested_tooltips\ui\nested_tooltips_js_connection.nut
    // context: nested_tooltips_js_connection.::inherit().m.ID
    {
        en = "NestedTooltipsJSConnection"
        es = ""
    }
    // context: nested_tooltips_js_connection.::inherit().updateNestedTooltipTextStyle.styleString.format()
    {
        // local styleString = format("color: rgba(%s);", ::getModSetting("mod_msu", "NestedTooltips_Color").getValue());
        mode = "pattern"
        en = "color: rgba(<::getModSetting(mod_msu, NestedTooltips_Color).getValue()>);"
        es = ""
    }
    // context: nested_tooltips_js_connection.::inherit().updateNestedTooltipTextStyle
    {
        en = "font-weight: bold;"
        es = ""
    }
    // context: nested_tooltips_js_connection.::inherit().updateNestedTooltipTextStyle
    {
        en = "font-style: italic;"
        es = ""
    }
    // context: nested_tooltips_js_connection.::inherit().updateNestedTooltipTextStyle
    {
        en = "text-decoration: underline;"
        es = ""
    }
    // FILE: msu\msu_mod\~nested_tooltips\msu_keybinds.nut
    // context: ::MSU.QueueBucket.AfterHooks.push().::MSU.Mod.Keybinds.addJSKeybind()
    {
        en = "ctrl"
        es = ""
    }
    // context: ::MSU.QueueBucket.AfterHooks.push().::MSU.Mod.Keybinds.addJSKeybind()
    {
        en = "Lock Tooltip"
        es = ""
    }
    // context: ::MSU.QueueBucket.AfterHooks.push().::MSU.Mod.Keybinds.addJSKeybind()
    {
        en = "Instantly locks a tooltip, skipping the timer. Use a KEYBOARD key, not the mouse."
        es = ""
    }
    // FILE: msu\msu_mod\~nested_tooltips\msu_mod_settings.nut
    // context: nestedTooltipsPage.::MSU.Mod.ModSettings.addPage()
    {
        en = "Nested Tooltips"
        es = ""
    }
    // context: nestedTooltipsPage.addBooleanSetting()
    {
        en = "Bold Text"
        es = ""
    }
    // context: nestedTooltipsPage.addBooleanSetting()
    {
        en = "If enabled, nested tooltip hyperlinks text is shown in bold."
        es = ""
    }
    // context: nestedTooltipsPage.addBooleanSetting()
    {
        en = "Italic Text"
        es = ""
    }
    // context: nestedTooltipsPage.addBooleanSetting()
    {
        en = "If enabled, nested tooltip hyperlinks text is italicized."
        es = ""
    }
    // context: nestedTooltipsPage.addBooleanSetting()
    {
        en = "Underline Text"
        es = ""
    }
    // context: nestedTooltipsPage.addBooleanSetting()
    {
        en = "If enabled, nested tooltip hyperlinks text is underlined."
        es = ""
    }
    // context: nestedTooltipsPage.addColorPickerSetting()
    {
        en = "0,35,65,1.0"
        es = ""
    }
    // context: nestedTooltipsPage.addColorPickerSetting()
    {
        en = "Text Color"
        es = ""
    }
    // context: nestedTooltipsPage.addColorPickerSetting()
    {
        en = "The color for nested tooltip hyperlinks text."
        es = ""
    }
    // context: nestedTooltipsPage.addRangeSetting()
    {
        en = "Show Time"
        es = ""
    }
    // context: nestedTooltipsPage.addRangeSetting()
    {
        en = "The time in milliseconds until the tooltip appears after hovering an element."
        es = ""
    }
    // context: nestedTooltipsPage.addRangeSetting()
    {
        en = "Hide Time"
        es = ""
    }
    // context: nestedTooltipsPage.addRangeSetting()
    {
        en = "The time in milliseconds until the tooltip disappears after leaving an element."
        es = ""
    }
    // context: nestedTooltipsPage.addRangeSetting()
    {
        en = "Lock Time"
        es = ""
    }
    // context: nestedTooltipsPage.addRangeSetting()
    {
        en = "The time in milliseconds until the tooltip locks and allows you to enter it with your mouse to access nested tooltips."
        es = ""
    }
    // FILE: msu\msu_mod\~nested_tooltips\msu_tooltips.nut
    // context: ::MSU.Mod.Tooltips.setTooltips().CharacterStats.::MSU.Class.CustomTooltip().::TooltipEvents.general_queryUIElementTooltipData()
    {
        // CharacterStats = ::MSU.Class.CustomTooltip(@(_data) ::TooltipEvents.general_queryUIElementTooltipData(null, "character-stats." + _data.ExtraData, null)),
        mode = "pattern"
        en = "character-stats.<_data.ExtraData>"
        es = ""
    }
    // context: ::MSU.Mod.Tooltips.setTooltips().Skill.::MSU.Class.CustomTooltip().ret.insert().contentType
    {
        en = "skill"
        es = ""
    }
    // context: ::MSU.Mod.Tooltips.setTooltips().Tooltip.::MSU.Class.CustomTooltip().compilestring()
    {
        // return compilestring("return " + str)();
        mode = "pattern"
        en = "return <str>"
        es = ""
    }
    // context: tooltipImageKeywords
    {
        en = "CharacterStats+ActionPoints"
        es = ""
    }
    // context: tooltipImageKeywords
    {
        en = "CharacterStats+Hitpoints"
        es = ""
    }
    // context: tooltipImageKeywords
    {
        en = "CharacterStats+Morale"
        es = ""
    }
    // context: tooltipImageKeywords
    {
        en = "CharacterStats+Fatigue"
        es = ""
    }
    // context: tooltipImageKeywords
    {
        en = "CharacterStats+ArmorHead"
        es = ""
    }
    // context: tooltipImageKeywords
    {
        en = "CharacterStats+ArmorBody"
        es = ""
    }
    // context: tooltipImageKeywords
    {
        en = "CharacterStats+MeleeSkill"
        es = ""
    }
    // context: tooltipImageKeywords
    {
        en = "CharacterStats+RangeSkill"
        es = ""
    }
    // context: tooltipImageKeywords
    {
        en = "CharacterStats+MeleeDefense"
        es = ""
    }
    // context: tooltipImageKeywords
    {
        en = "CharacterStats+RangeDefense"
        es = ""
    }
    // context: tooltipImageKeywords
    {
        en = "CharacterStats+SightDistance"
        es = ""
    }
    // context: tooltipImageKeywords
    {
        en = "CharacterStats+RegularDamage"
        es = ""
    }
    // context: tooltipImageKeywords
    {
        en = "CharacterStats+CrushingDamage"
        es = ""
    }
    // context: tooltipImageKeywords
    {
        en = "CharacterStats+ChanceToHitHead"
        es = ""
    }
    // context: tooltipImageKeywords
    {
        en = "CharacterStats+Initiative"
        es = ""
    }
    // context: tooltipImageKeywords
    {
        en = "CharacterStats+Bravery"
        es = ""
    }
    // context: tooltipImageKeywords.::MSU.QueueBucket.AfterHooks.push().tooltipImageKeywords[perk.Icon]
    {
        // tooltipImageKeywords[perk.Icon] <- "Perk+" + filename;
        mode = "pattern"
        en = "Perk+<filename>"
        es = ""
    }
    // FILE: msu\systems\tooltips\~nested_tooltips\tooltips_mod_addon.nut
    // context: ::MSU.Class.TooltipsModAddon.parseString.tag
    {
        en = "tooltip"
        es = ""
    }
    // context: ::MSU.Class.TooltipsModAddon.parseString.tag
    {
        en = "imgtooltip"
        es = ""
    }
    // context: ::MSU.Class.TooltipsModAddon.parseString.format()
    {
        // ret += format("[%s=%s]%s[/%s]", tag, this.encodeString(format("%s.%s", modID, _prefix + tooltipID)), text, tag);
        mode = "pattern"
        en = "[<tag>=<this.encodeString(modID._prefix + tooltipID)>]<text>[/<tag>]"
        es = ""
    }
    // en = "Name"
    // en base_es
    // context: ::MSU.Class.TooltipsModAddon.__generateNestedTextFromObj.ret.compilestring().format()
    {
        // ret = compilestring(format("return @(_s) _s.%s", funcs.pop()))()(ret);
        mode = "pattern"
        en = "return @(_s) _s.<funcs.pop()>"
        es = ""
    }
    // FILE: msu\systems\tooltips\~nested_tooltips\tooltips_system.nut
    // context: ::MSU.Class.TooltipsSystem.setTooltipImageKeywords.imagePath
    {
        // imagePath = "coui://gfx/" + imagePath;
        mode = "pattern"
        en = "coui://gfx/<imagePath>"
        es = ""
    }
    // FILE: msu\utils\~nested_tooltips\globals.nut
    // context: ::MSU.__createDummyPlayer.::MSU.DummyPlayer.m.Name
    {
        en = "MSU Dummy Player"
        es = ""
    }
    // FILE: scripts\!mods_preload\mod_nested_tooltips.nut
    // context: ::NestedTooltips.Name
    {
        en = "Nested Tooltips Framework"
        es = ""
    }
    // FILE: scripts\skills\backgrounds\msu_dummy_player_background.nut
    // context: msu_dummy_player_background.::inherit().create.m.Name
    {
        en = "MSU Dummy Player Background"
        es = ""
    }
]
::Rosetta.add(rosetta, pairs);
