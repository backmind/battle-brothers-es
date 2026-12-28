// Modo de depuración del pack, solo para las pruebas (no va en la release).
// Registra en el log cada texto visible en pantalla que parezca inglés,
// también los que nunca pasan por Rosetta (rótulos del JS, textos que un mod
// compone por su cuenta). Las líneas salen como «[es-depuracion] ...».
// Trae además un botón que da piezas con nombre.
// Se construye con es_pack/tools/build_depuracion.py; se quita de data para
// jugar normal.
local mod = ::Hooks.register("mod_battle_brothers_es_depuracion", "1.1.0", "Battle Brothers en Español (depuración)");
mod.require("mod_msu");
mod.queue(">mod_msu", function () {
    ::Hooks.registerJS("ui/mods/mod_battle_brothers_es_depuracion/depuracion.js");
    ::MSU.UI.registerConnection(::new("scripts/mods/mod_battle_brothers_es_depuracion/conexion"));

    // Un botón para no esperar a que salgan las piezas con nombre: en Ajustes de
    // mods, con una campaña abierta. Lo que da se queda en la partida, así que va
    // en una de pruebas. No hay botón de dinero ni de renombre porque el juego
    // desbloquearía logros; para Stronghold bastan sus ajustes de precio y renombre.
    local msu = ::MSU.Class.Mod("mod_battle_brothers_es_depuracion", "1.1.0", "Battle Brothers en Español (depuración)");
    local pagina = msu.ModSettings.addPage("Pruebas", "Pruebas");
    local enCampania = @() "World" in getroottable() && "Assets" in ::World && ::World.Assets != null && ::World.Assets.getStash() != null;
    local boton = function (_id, _nombre, _texto, _hace) {
        pagina.addButtonSetting(_id, null, _nombre, _texto).addCallback(function (_data = null) {
            if (!enCampania()) return ::logWarning("[es-pruebas] " + _id + ": no hay campaña abierta");
            _hace();
            ::logInfo("[es-pruebas] " + _id + ": hecho");
        });
    };
    // Una de cada clase; las que tienen efecto propio, dos veces.
    local piezas = [
        "weapons/named/legend_named_flamberge", "weapons/named/legend_named_flamberge",
        "weapons/named/legend_named_lute", "weapons/named/legend_named_lute",
        "weapons/named/legend_named_longsword", "weapons/named/legend_named_warhammer",
        "weapons/named/named_axe", "weapons/named/named_dagger", "weapons/named/named_crossbow",
        "shields/named/named_dragon_shield", "shields/named/named_buckler_shield",
        "accessory/gloves/legend_named_glove",
        "legend_armor/chain/legend_armor_hauberk_full_named", "legend_armor/plate/legend_armor_scale_coat_named",
        "legend_armor/cloth/legend_armor_gambeson_named",
        "legend_helmets/helm/legend_helmet_sallet_named", "legend_helmets/helm/legend_helmet_barbute_named",
    ];
    boton("Piezas", "Dar piezas con nombre", "Armas, escudos, armaduras y cascos famosos, al inventario. Las de Legends, solo si está.", function () {
        local bolsa = ::World.Assets.getStash();
        foreach (p in piezas) {
            // Sin Legends, las suyas no existen: se salta la pieza y sigue.
            try { bolsa.add(::new("scripts/items/" + p)); }
            catch (e) { ::logWarning("[es-pruebas] sin " + p + ": " + e); }
        }
    });
});
