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
        es = ""
    }
    // context: setting.page.addBooleanSetting()
    {
        en = "Print to log when adding/removing a skill."
        es = ""
    }
    // context: page.addStringSetting()
    {
        en = "Skill ID"
        es = ""
    }
    // context: page.addStringSetting()
    {
        en = "Logging will trigger only for this skill id"
        es = ""
    }
    // FILE: scripts\!mods_preload\mod_stack_based_skills.nut
    // context: ::StackBasedSkills.Name
    {
        en = "Stack Based Skills"
        es = ""
    }
]
::Rosetta.add(rosetta, pairs);
