if (!("Rosetta" in getroottable())) return;
if (::Hooks.SQClass.ModVersion(::Rosetta.Version) < ::Hooks.SQClass.ModVersion("0.5.0")) return;

local rosetta = {
    mod = {id = "mod_nested_tooltips", version = "0.5.7"}
    author = "..."
    lang = "es"
}
local pairs = [
    // FILE: mod_nested_tooltips\hooks\skills\skill.nut
    // en = "<v:val_tag> of damage ignores armor"
    // en base_es
    // context: skill.q.__MSU_getNestedTooltipSafe.__MSU_getNestedTooltipSafe.::NestedTooltips.Mod.Debug.printWarning().format()
    // en = "Could not fetch nested tooltip for skill <this.getID()>, so returning base skill tooltip. Error: <error>"  // mensaje del registro de depuración
    // FILE: mod_nested_tooltips\hooks\ui\screens\tooltip\tooltip_events.nut
    // en = "entity"
    // en = "ground"
    // en = "stash"
    // FILE: mod_nested_tooltips\ui\nested_tooltips_js_connection.nut
    // context: nested_tooltips_js_connection.::inherit().m.ID
    // en = "NestedTooltipsJSConnection"  // cadena interna
    // context: nested_tooltips_js_connection.::inherit().updateNestedTooltipTextStyle.styleString.format()
    // en = "color: rgba(<::getModSetting(mod_msu, NestedTooltips_Color).getValue()>);"  // estilo CSS
    // context: nested_tooltips_js_connection.::inherit().updateNestedTooltipTextStyle
    // en = "font-weight: bold;"  // estilo CSS
    // context: nested_tooltips_js_connection.::inherit().updateNestedTooltipTextStyle
    // en = "font-style: italic;"  // estilo CSS
    // context: nested_tooltips_js_connection.::inherit().updateNestedTooltipTextStyle
    // en = "text-decoration: underline;"  // estilo CSS
    // FILE: msu\msu_mod\~nested_tooltips\msu_keybinds.nut
    // context: ::MSU.QueueBucket.AfterHooks.push().::MSU.Mod.Keybinds.addJSKeybind()
    // en = "ctrl"  // nombre de tecla del atajo
    // context: ::MSU.QueueBucket.AfterHooks.push().::MSU.Mod.Keybinds.addJSKeybind()
    {
        en = "Lock Tooltip"
        es = "Fijar descripción emergente"
    }
    // context: ::MSU.QueueBucket.AfterHooks.push().::MSU.Mod.Keybinds.addJSKeybind()
    {
        en = "Instantly locks a tooltip, skipping the timer. Use a KEYBOARD key, not the mouse."
        es = "Fija al instante una descripción emergente, sin esperar al temporizador. Usa una tecla del TECLADO, no el ratón."
    }
    // FILE: msu\msu_mod\~nested_tooltips\msu_mod_settings.nut
    // context: nestedTooltipsPage.::MSU.Mod.ModSettings.addPage()
    // en = "Nested Tooltips"  // nombre del mod en su página de ajustes
    // context: nestedTooltipsPage.addBooleanSetting()
    {
        en = "Bold Text"
        es = "Texto en negrita"
    }
    // context: nestedTooltipsPage.addBooleanSetting()
    {
        en = "If enabled, nested tooltip hyperlinks text is shown in bold."
        es = "Si está activado, el texto de los enlaces de las descripciones anidadas se muestra en negrita."
    }
    // context: nestedTooltipsPage.addBooleanSetting()
    {
        en = "Italic Text"
        es = "Texto en cursiva"
    }
    // context: nestedTooltipsPage.addBooleanSetting()
    {
        en = "If enabled, nested tooltip hyperlinks text is italicized."
        es = "Si está activado, el texto de los enlaces de las descripciones anidadas se muestra en cursiva."
    }
    // context: nestedTooltipsPage.addBooleanSetting()
    {
        en = "Underline Text"
        es = "Texto subrayado"
    }
    // context: nestedTooltipsPage.addBooleanSetting()
    {
        en = "If enabled, nested tooltip hyperlinks text is underlined."
        es = "Si está activado, el texto de los enlaces de las descripciones anidadas se muestra subrayado."
    }
    // context: nestedTooltipsPage.addColorPickerSetting()
    {
        en = "Text Color"
        es = "Color del texto"
    }
    // context: nestedTooltipsPage.addColorPickerSetting()
    {
        en = "The color for nested tooltip hyperlinks text."
        es = "El color del texto de los enlaces de las descripciones anidadas."
    }
    // context: nestedTooltipsPage.addRangeSetting()
    {
        en = "Show Time"
        es = "Tiempo para mostrar"
    }
    // context: nestedTooltipsPage.addRangeSetting()
    {
        en = "The time in milliseconds until the tooltip appears after hovering an element."
        es = "El tiempo en milisegundos hasta que aparece la descripción emergente al pasar el cursor por un elemento."
    }
    // context: nestedTooltipsPage.addRangeSetting()
    {
        en = "Hide Time"
        es = "Tiempo para ocultar"
    }
    // context: nestedTooltipsPage.addRangeSetting()
    {
        en = "The time in milliseconds until the tooltip disappears after leaving an element."
        es = "El tiempo en milisegundos hasta que desaparece la descripción emergente al salir de un elemento."
    }
    // context: nestedTooltipsPage.addRangeSetting()
    {
        en = "Hide Time when locked"
        es = "Tiempo para ocultar si está fijada"
    }
    // context: nestedTooltipsPage.addRangeSetting()
    {
        en = "The time in milliseconds until the tooltip disappears after leaving an element when the tooltip is locked."
        es = "El tiempo en milisegundos hasta que desaparece la descripción emergente al salir de un elemento cuando está fijada."
    }
    // context: nestedTooltipsPage.addRangeSetting()
    {
        en = "Lock Time"
        es = "Tiempo para fijar"
    }
    // context: nestedTooltipsPage.addRangeSetting()
    {
        en = "The time in milliseconds until the tooltip locks and allows you to enter it with your mouse to access nested tooltips."
        es = "El tiempo en milisegundos hasta que la descripción emergente se fija y te deja entrar en ella con el ratón para ver las descripciones anidadas."
    }
    // FILE: msu\msu_mod\~nested_tooltips\msu_tooltips.nut
    // context: ::MSU.Mod.Tooltips.setTooltips().CharacterStats.::MSU.Class.CustomTooltip().::TooltipEvents.general_queryUIElementTooltipData()
    // en = "character-stats.<_data.ExtraData>"  // cadena interna
    // context: ::MSU.Mod.Tooltips.setTooltips().Skill.::MSU.Class.CustomTooltip().ret.insert().contentType
    // en = "skill"  // cadena interna
    // context: ::MSU.Mod.Tooltips.setTooltips().Tooltip.::MSU.Class.CustomTooltip().compilestring()
    // en = "return <str>"  // código
    // context: tooltipImageKeywords
    // en = "CharacterStats+ActionPoints"  // cadena interna
    // context: tooltipImageKeywords
    // en = "CharacterStats+Hitpoints"  // cadena interna
    // context: tooltipImageKeywords
    // en = "CharacterStats+Morale"  // cadena interna
    // context: tooltipImageKeywords
    // en = "CharacterStats+Fatigue"  // cadena interna
    // context: tooltipImageKeywords
    // en = "CharacterStats+ArmorHead"  // cadena interna
    // context: tooltipImageKeywords
    // en = "CharacterStats+ArmorBody"  // cadena interna
    // context: tooltipImageKeywords
    // en = "CharacterStats+MeleeSkill"  // cadena interna
    // context: tooltipImageKeywords
    // en = "CharacterStats+RangeSkill"  // cadena interna
    // context: tooltipImageKeywords
    // en = "CharacterStats+MeleeDefense"  // cadena interna
    // context: tooltipImageKeywords
    // en = "CharacterStats+RangeDefense"  // cadena interna
    // context: tooltipImageKeywords
    // en = "CharacterStats+SightDistance"  // cadena interna
    // context: tooltipImageKeywords
    // en = "CharacterStats+RegularDamage"  // cadena interna
    // context: tooltipImageKeywords
    // en = "CharacterStats+CrushingDamage"  // cadena interna
    // context: tooltipImageKeywords
    // en = "CharacterStats+ChanceToHitHead"  // cadena interna
    // context: tooltipImageKeywords
    // en = "CharacterStats+Initiative"  // cadena interna
    // context: tooltipImageKeywords
    // en = "CharacterStats+Bravery"  // cadena interna
    // context: tooltipImageKeywords.::MSU.QueueBucket.AfterHooks.push().tooltipImageKeywords[perk.Icon]
    // en = "Perk+<filename>"  // cadena interna
    // FILE: msu\systems\tooltips\~nested_tooltips\tooltips_mod_addon.nut
    // context: ::MSU.Class.TooltipsModAddon.parseString.parseString.tag
    // en = "tooltip"  // cadena interna
    // context: ::MSU.Class.TooltipsModAddon.parseString.parseString.tag
    // en = "imgtooltip"  // cadena interna
    // context: ::MSU.Class.TooltipsModAddon.parseString.parseString.format()
    // en = "[<tag>=<this.encodeString(modID.fullID)>]<text>[/<tag>]"  // cadena interna
    // en = "Name"
    // en base_es
    // context: ::MSU.Class.TooltipsModAddon.__generateNestedTextFromObj.__generateNestedTextFromObj.__fieldFunctionCache[func].compilestring().format()
    // en = "return @(_s) _s.<func>"  // código
    // FILE: msu\systems\tooltips\~nested_tooltips\tooltips_system.nut
    // context: ::MSU.Class.TooltipsSystem.setTooltipImageKeywords.setTooltipImageKeywords.imagePath
    // en = "coui://gfx/<imagePath>"  // ruta
    // FILE: msu\utils\~nested_tooltips\globals.nut
    // context: ::MSU.__createDummyPlayer.__createDummyPlayer.::MSU.DummyPlayer.m.Name
    // en = "MSU Dummy Player"  // nombre interno de un personaje que no se muestra
    // FILE: scripts\!mods_preload\mod_nested_tooltips.nut
    // context: ::NestedTooltips.Name
    // en = "Nested Tooltips Framework"  // nombre del mod, no se traduce
    // FILE: scripts\skills\backgrounds\msu_dummy_player_background.nut
    // context: msu_dummy_player_background.::inherit().create.m.Name
    // en = "MSU Dummy Player Background"  // nombre interno de un trasfondo que no se muestra
]
::Rosetta.add(rosetta, pairs);
