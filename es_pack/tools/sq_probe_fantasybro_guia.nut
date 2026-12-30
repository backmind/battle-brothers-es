// Comprueba con el código real de la guía de habilidades de Fantasy Brothers
// (skillbooklist) y el runtime de Rosetta que fantasybro_guia.nut la entrega en
// castellano: los rótulos de la ventana, el nombre, la descripción y las líneas
// de cada habilidad. Los encabezados siguen en inglés, porque su JS los
// reconoce así, y viajan con su traducción en EncabezadosEs.
//
// Uso (lo lanza test_build_dist.py): las variables de sq_probe_fantasybro.nut y
//   GUIA_DIR=<skillbooklist descomprimido>
// Al final imprime "FALLOS: <n>".

local raiz = getenv("ROSETTA_DIR"), guia = getenv("GUIA_DIR");
dofile(raiz + "/es_pack/tools/sq_bootstrap.nut", true);
foreach (p in split(getenv("SONDA_PACKS"), ";")) dofile(p, true);
::BattleBrothersEs <- {Hechos = {}};
dofile(getenv("SONDA_ORDEN"), true);
::BattleBrothersEs.ordenaReglas();
::Rosetta.activate("es");
::probe <- {fallos = 0};
local function igual( _titulo, _obtenido, _esperado ) {
    local ok = _obtenido == _esperado;
    if (!ok) ::probe.fallos++;
    print((ok ? "  ok     " : "  FALLO  ") + _titulo + (ok ? "" : ": «" + _obtenido + "», se esperaba «" + _esperado + "»") + "\n");
}

foreach (f in ["config", "runtime"]) dofile(guia + "/scripts/mods/skillbook_" + f + ".nut", true);
local enIngles = clone ::SkillbookConfig;
dofile(raiz + "/es_pack/src/mod_battle_brothers_es/fantasybro_guia.nut", true);

print("=== rótulos de la ventana ===\n");
local ui = ::SkillbookConfig.getUITable();
foreach (k, v in ui) {
    if (typeof v != "string") continue;
    igual(k + " -> " + v, v != enIngles[k], true);
    foreach (hueco in ["{count}", "{ok}", "{fail}", "{owned}"])
        igual(k + " conserva " + hueco, v.find(hueco) != null, enIngles[k].find(hueco) != null);
}
foreach (k in ["DescHeading", "CostHeading", "EffectsHeading"]) {
    igual(k + " sigue en inglés para el JS", ::SkillbookConfig[k], enIngles[k]);
    igual(k + " viaja traducido", ui.EncabezadosEs[enIngles[k]] != enIngles[k], true);
}

print("=== una habilidad ===\n");
local NOMBRE = "116. Battle Domination Aura";
local DESCRIPCION = "While active, consumes 3 Fatigue at the start of a new round to grant a buff to all allies within 2 tiles for this round, increasing all their stats by +3.";
local LINEA = "[color=#8f1e1e]-50%[/color] Chance to Hit.";
::Const <- {UI = {Color = {NegativeValue = "#8f1e1e"}}};
// Como en el juego: los campos son de la clase base, y la hija los hereda.
local padre = {ID = "actives.sb_prueba", Name = NOMBRE, Description = DESCRIPCION, ActionPointCost = 4, FatigueCost = 15};
local datos = ::SkillbookRuntime.collect(["scripts/skills/actives/sb_prueba"], @(_path) {
    m = {}.setdelegate(padre)
    function getTooltip() {
        return [
            {id = 1, type = "title", text = NOMBRE},
            {id = 3, type = "text", text = "[b]Action Points[/b] 4"},
            {id = 3, type = "text", text = "Fatigue cost 15"},
            {id = 3, type = "text", text = "Cooldown left: 2"},
            {id = 3, type = "text", text = "Cooldown : 8 turn (The summoned creature lasts for 8 turns) \nCooldown left: [color=#8f1e1e]0[/color] turn"},
            {id = 6, type = "text", text = "+3 All Stats. (lasts this round)"},
            {id = 7, type = "text", text = LINEA},
        ];
    }
});
igual("sin fallos al recogerla", datos.failures.len(), 0);
local fila = datos.rows[0], lineas = fila.lines;
igual("nombre", fila.name, ::Rosetta._(NOMBRE));
igual("nombre traducido", fila.name != NOMBRE, true);
igual("el número sigue delante", fila.name.slice(0, 5), "116. ");
igual("encabezado", lineas[0], "Description");
igual("descripción", lineas[1], ::Rosetta._(DESCRIPCION));
igual("descripción traducida", lineas[1] != DESCRIPCION, true);
igual("coste", lineas[3].find(::SkillbookConfig.LabelAP + " 4") != null, true);
igual("coste traducido", ::SkillbookConfig.LabelFatigue, "Fatiga");
igual("solo tres líneas de efecto", lineas.len(), 8);
igual("el enfriamiento, sin lo que queda", lineas[5], "Enfriamiento: 8 turnos (la criatura invocada dura 8 turnos)");
igual("el enfriamiento, traducido", lineas[5].find("Cooldown") == null, true);
igual("efecto", lineas[6], ::Rosetta._("+3 All Stats. (lasts this round)"));
igual("efecto traducido", lineas[6] != "+3 All Stats. (lasts this round)", true);
igual("el efecto con color, sin etiquetas", lineas[7], ::SkillbookRuntime.stripBBCode(::Rosetta._(LINEA)));
print("FALLOS: " + ::probe.fallos + "\n");
