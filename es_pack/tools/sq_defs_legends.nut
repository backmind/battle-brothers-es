// Carga los defs reales de Legends 20 (habilidades, efectos, ventajas,
// trasfondos, oficios y rasgos) y escribe, por cada uno, fichero, constante,
// nombre y script separados por tabuladores. Muchos nombres no están como
// literal en la fuente: Legends los monta al cargar desde la constante
// (::Legends.DefsHelpers.convertToDisplayName, y "Rune Sigil: X" para las
// runas), así que el extractor no los ve. Los lee lotes.py nombres.
//
// Uso: LEGENDS_DIR=<fuente de Legends> sq sq_defs_legends.nut

local fuente = ::getenv("LEGENDS_DIR") + "/mod_legends/!!config/";

// Simulacro mínimo de lo que los defs leen al cargar. Los textos que toman de
// ::Const.Strings (PerkName.X y descripciones) son literales de otros
// ficheros, ya extraídos: salen con el prefijo ::Const.Strings. y lotes.py los
// descarta.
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
    // Las ventajas se guardan en ::Const.Perks, como en el juego base.
    local defs = t[1] == null ? ::Const.Perks.PerkDefObjects : ::Legends[t[1]][t[2]];
    foreach (d in defs)
        print(t[0] + "\t" + d.Const + "\t" + d.Name + "\t" + d.Script + "\n");
}
print("FIN\n");
