// Loads the real defs of Legends 20 (skills, effects, perks, backgrounds,
// professions and traits) and writes, for each one, file, constant, name and
// script separated by tabs. Many names are not in the source as a literal:
// Legends builds them at load time from the constant
// (::Legends.DefsHelpers.convertToDisplayName, and "Rune Sigil: X" for the
// runes), so the extractor does not see them. They are read by lotes.py
// nombres.
//
// Usage: LEGENDS_DIR=<Legends source> sq sq_defs_legends.nut

local fuente = ::getenv("LEGENDS_DIR") + "/mod_legends/!!config/";

// Minimal mock of what the defs read while loading. The texts they take from
// ::Const.Strings (PerkName.X and descriptions) are literals of other files,
// already extracted: they come out with the prefix ::Const.Strings. and
// lotes.py discards them.
::Legends <- {};
::Const <- {
    Strings = {}.setdelegate({_get = @(_t) {}.setdelegate({_get = @(_k) "::Const.Strings." + _t + "." + _k})}),
    Perks = {LookupMap = {}},
    CharacterTraits = []
};
::IO <- {scriptHashByFilename = @(_s) _s, enumerateFiles = @(_d) []};
::logWarning <- @(_s) null;
::logError <- @(_s) null;
::logInfo <- @(_s) null;

dofile(fuente + "!defs_helpers.nut", true);
foreach (t in [["actives_defs.nut", "Actives", "ActiveDefObjects"],
               ["effects_defs.nut", "Effects", "EffectDefObjects"],
               ["perks_defs.nut", null, null],
               ["backgrounds_defs.nut", "Backgrounds", "BackgroundDefObjects"],
               ["professions_defs.nut", "Professions", "ProfessionDefObjects"],
               ["trait_defs.nut", "Traits", "TraitDefObjects"]]) {
    dofile(fuente + t[0], true);
    // Perks are stored in ::Const.Perks, as in the base game.
    local defs = t[1] == null ? ::Const.Perks.PerkDefObjects : ::Legends[t[1]][t[2]];
    foreach (d in defs)
        print(t[0] + "\t" + d.Const + "\t" + d.Name + "\t" + d.Script + "\n");
}
print("FIN\n");
