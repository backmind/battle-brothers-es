// Debug mode of the pack, for testing only (it does not go in the release). It
// writes to the log every text visible on screen that looks like English,
// including those that never go through Rosetta (JS labels, texts that a mod
// composes on its own). The lines come out as "[es-depuracion] ...". It also
// brings a page of buttons to set up the campaign and go through texts
// (pruebas.nut). It is built with es_pack/tools/build_depuracion.py. Remove it
// from data for normal play.
local mod = ::Hooks.register("mod_battle_brothers_es_depuracion", "1.4.5", "Battle Brothers en Español (depuración)");
mod.require("mod_msu");
mod.queue(">mod_msu", function () {
    ::Hooks.registerJS("ui/mods/mod_battle_brothers_es_depuracion/depuracion.js");
    ::MSU.UI.registerConnection(::new("scripts/mods/mod_battle_brothers_es_depuracion/conexion"));
    ::include("mod_battle_brothers_es_depuracion/interfaz");
    ::include("mod_battle_brothers_es_depuracion/pruebas");
});
