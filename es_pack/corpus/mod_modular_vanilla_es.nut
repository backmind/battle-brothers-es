if (!("Rosetta" in getroottable())) return;
if (::Hooks.SQClass.ModVersion(::Rosetta.Version) < ::Hooks.SQClass.ModVersion("0.5.0")) return;

local rosetta = {
    mod = {id = "mod_modular_vanilla", version = "0.9.1"}
    author = "..."
    lang = "es"
}
local pairs = [
    // FILE: mod_modular_vanilla\hooks\config\character_backgrounds.nut
    // context: ::MSU.Table.merge().__MV_generateHireableCharacterBackgroundsList.::isKindOf()
    // en = "<::isKindOf(obj, , , building)||::isKindOf(obj, , , situation)>"  // expresión de código
    // FILE: mod_modular_vanilla\hooks\entity\tactical\actor.nut
    // en = "Suffered an injury"
    // en base_es
    // en = "<actor:str_tag> is reborn by the power of the Lorekeeper!"
    // en base_es
    // en = "<actor:str_tag> has nine lives!"
    // en base_es
    // en = "<actor:str_tag>'s armor is hit for [b]<damagearmor:str>[/b] damage"
    // en base_es
    // en = "<actor:str_tag>'s <part:str> is hit for [b]<dmg:int>[/b] damage"
    // en base_es
    // en = "<actor:str_tag>'s <part:str> is hit for [b]<dmg:int>[/b] damage and suffers <injury:str>!"
    // en base_es
    // en = "<actor:str_tag> has rallied"
    // en base_es
    // FILE: mod_modular_vanilla\hooks\items\armor\named\named_armor.nut
    // context: named_armor.q.getBaseItemFields.getBaseItemFields
    // en = "Condition"  // nombre de campo que se copia entre objetos (getBaseItemFields)
    // FILE: mod_modular_vanilla\hooks\items\helmets\named\named_helmet.nut
    // en = "Armor"
    // en base_es
    // en = "Vision"
    // en base_es
    // FILE: mod_modular_vanilla\hooks\items\weapons\named\named_weapon.nut
    // context: named_weapon.q.getBaseItemFields.getBaseItemFields
    // en = "Ammo"  // nombre de campo que se copia entre objetos (getBaseItemFields)
    // FILE: mod_modular_vanilla\hooks\skills\actives\fire_mortar_skill.nut
    // en = "<actor:str_tag> fires a shell high in the air"
    // en base_es
    // FILE: mod_modular_vanilla\hooks\skills\actives\lightning_storm_skill.nut
    // en = "Lightning strikes the battlefield"
    // en base_es
    // FILE: mod_modular_vanilla\hooks\skills\skill.nut
    // en = "<actor:str_tag> uses <weapon:str> and the shot goes astray and hits <target:str_tag> (Chance: <chance:int>, Rolled: <rolled:int>)"
    // en base_es
    // en = "<actor:str_tag> uses <weapon:str> and the shot goes astray and misses <target:str_tag> (Chance: <chance:int>, Rolled: <rolled:int>)"
    // en base_es
    // en = "<actor:str_tag> uses <weapon:str> and the shot goes astray and hits <target:str_tag>"
    // en base_es
    // en = "<actor:str_tag> uses <weapon:str> and hits <target:str_tag> (Chance: <chance:int>, Rolled: <rolled:int>)"
    // en base_es
    // en = "<actor:str_tag> uses <weapon:str> and misses <target:str_tag> (Chance: <chance:int>, Rolled: <rolled:int>)"
    // en base_es
    // en = "<actor:str_tag> uses <weapon:str> and hits <target:str_tag>"
    // en base_es
    // FILE: mod_modular_vanilla\hooks\ui\screens\character\character_screen.nut
    // context: character_screen.q.helper_isActionAllowed.helper_isActionAllowed.error
    {
        en = "Source Item is not changable in battle."
        es = "El objeto de origen no se puede cambiar en combate."
    }
    // context: character_screen.q.helper_isActionAllowed.helper_isActionAllowed.error
    {
        en = "Destination Item is not changable in battle."
        es = "El objeto de destino no se puede cambiar en combate."
    }
    // FILE: mod_modular_vanilla\mod_conflicts.nut
    // context: ::ModularVanilla.MH.conflictWith()
    // en = "tnf_modRNG [Overwrites attackEntity and getHitchance vanilla functions]"  // aviso de conflicto que pinta Modern Hooks sin pasar por Rosetta
    // context: conflicts
    // en = "Better Combat Log is incompatible with Modular Vanilla as it overwrites actor.checkMorale and breaks Modular Vanilla functionality. For a compatible mod that shows morale checks in the combat log use MoraleCheck Log by UnauthorizedShell from https://www.nexusmods.com/battlebrothers/mods/663"  // aviso de Hooks.errorAndQuit, que pinta Modern Hooks sin pasar por Rosetta
    // FILE: scripts\!mods_preload\mod_modular_vanilla.nut
    // context: ::ModularVanilla.Name
    // en = "Modular Vanilla"  // nombre del mod, no se traduce
]
::Rosetta.add(rosetta, pairs);
