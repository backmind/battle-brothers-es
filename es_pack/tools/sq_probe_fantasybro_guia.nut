// Checks with the real code of the Fantasy Brothers skill guide (skillbooklist)
// and the Rosetta runtime that fantasybro_guia.nut delivers it in Spanish: the
// labels of the window, and the name, description and lines of each skill. The
// headings stay in English, because its JS recognizes them that way, and travel
// with their translation in EncabezadosEs.
//
// Usage (run by test_build_dist.py): the variables of sq_probe_fantasybro.nut
// and
//   GUIA_DIR=<unzipped skillbooklist>
// At the end it prints "FALLOS: <n>".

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
// As in the game: the fields belong to the base class, and the child inherits
// them.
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
