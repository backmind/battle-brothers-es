if (!("Rosetta" in getroottable())) return;
if (::Hooks.SQClass.ModVersion(::Rosetta.Version) < ::Hooks.SQClass.ModVersion("0.5.0")) return;

local rosetta = {
    mod = {id = "mod_stack_based_skills", version = "0.5.3"}
    author = "..."
    lang = "es"
}
local pairs = [
    // FILE: mod_stack_based_skills\mod_settings.nut
    // en = "Logging"
    // en base_es
    // context: setting.page.addBooleanSetting()
    {
        en = "Enable Logging"
        es = "Activar el registro"
    }
    // context: setting.page.addBooleanSetting()
    {
        en = "Print to log when adding/removing a skill."
        es = "Escribe en el registro cuando se añade o se quita una habilidad."
    }
    // context: page.addStringSetting()
    {
        en = "Skill ID"
        es = "ID de habilidad"
    }
    // context: page.addStringSetting()
    {
        en = "Logging will trigger only for this skill id"
        es = "El registro solo se activará para este ID de habilidad"
    }
    // FILE: scripts\!mods_preload\mod_stack_based_skills.nut
    // context: ::StackBasedSkills.Name
    // en = "Stack Based Skills"  // nombre del mod, no se traduce
]
::Rosetta.add(rosetta, pairs);
