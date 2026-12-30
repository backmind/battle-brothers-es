// Swifter (mod_swifter): its MSU settings and keybinds and the tooltip of the
// 8x speed button of the map. The preload includes it only if Swifter is
// present, and after it. Only what is seen is changed (Name, Description). The
// ids, which are what the saved configuration uses, are not touched. If a
// version of Swifter changes its ids, that text stays in English and nothing
// else happens.
local m = ::Swifter.Mod;
local ajustes = ::MSU.System.ModSettings.getPanel(::Swifter.ID);
local nombra = function (_pagina, _id, _nombre, _descripcion = null) {
    try {
        local e = ajustes.getPage(_pagina).get(_id);
        e.Name = _nombre;
        if (_descripcion != null) e.Description = _descripcion;
    } catch (e) {}
}

nombra("General", "CombatSpeed", "Velocidad de combate", "Aumenta la velocidad de las animaciones de todos los combates.");
nombra("General", "EventFrequency", "Frecuencia de eventos", "Multiplica por este valor la frecuencia de los eventos.");
nombra("General", "Spin", "Modo Magda", "¡No vomites!");

try { ajustes.getPage("Keybinds").Name = "Atajos de teclado"; } catch (e) {}
nombra("Keybinds", "WorldKeybindsTitle", "Atajos del mapa");
nombra("Keybinds", "TacticalKeybindsTitle", "Atajos de combate");
foreach (id, nombre in {
    superfastTime = "Velocidad 8x en el mapa",
    NormalTimeTactical = "Combate a velocidad 1x",
    FastTimeTactical = "Combate a velocidad 2x",
    VeryFastTimeTactical = "Combate a velocidad 3x",
    SuperFastTimeTactical = "Combate a velocidad 4x"
}) {
    nombra("Keybinds", id, nombre);
    try { m.Keybinds.getKeybind(id).Name = nombre; } catch (e) {}
}

// Swifter composes the tooltip of the 8x button in English. It is replaced by
// the same one with the text in Spanish.
try {
    m.Tooltips.setTooltips({
        TimeSuperfastButton = ::MSU.Class.CustomTooltip(function (_data) {
            return [
                {id = 1, type = "title", text = "Velocidad superrápida (" + ::getModSetting(::Swifter.ID, "superfastTime").getValue() + ")"},
                {id = 2, type = "description", text = "El tiempo pasa muy deprisa (velocidad 8x)."}
            ];
        })
    });
} catch (e) {}
