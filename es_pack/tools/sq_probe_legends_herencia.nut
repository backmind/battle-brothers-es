// Checks that the ::mods_hookBaseClass hooks of legends.nut do not break a class
// that does not declare its own m table.
//
// Legends 20 has classes like that (legend_demon_hound_aura_source_effect,
// legend_rss_radiance_effect: inherit("scripts/skills/skill", {create...})). When
// defining them, the game calls the hooks of the base class with the child's
// table, and the pack climbed the inheritance with while (!("ID" in o.m)), which
// blows up if a level has no m. The Legends script never got to load.
//
// It loads legends.nut with the bare minimum mocked, stores its base class hooks
// and applies them to a child without m whose parent does have it. Without the
// Legends source.
//
// Usage (run by test_build_dist.py):
//   ROSETTA_DIR=<repo root> sq.exe es_pack/tools/sq_probe_legends_herencia.nut
// At the end it prints "FALLOS: <n>".

local raiz = getenv("ROSETTA_DIR");
::probe <- {fallos = 0};

local deBase = {};
::mods_hookBaseClass <- function (_src, _f) { deBase[_src] <- _f; };
::mods_hookNewObject <- @(_src, _f) null;
::mods_hookNewObjectOnce <- @(_src, _f) null;
::mods_hookExactClass <- @(_src, _f) null;
local nada = @(_src, _f) null;
::Hooks <- {getMod = @(_id) {hook = nada, hookTree = nada, rawHook = nada, getVersion = @() 20000009},
            SQClass = {ModVersion = @(_v) split(_v, ".").reduce(@(a, b) a.tointeger() * 1000 + b.tointeger())}};
::Const <- {LegendMod = {PronounTable = {}, Pronouns = [],
                         Language = {arrayToText = @(_a, _s = "and", _h = false) ""}}};
::BattleBrothersEs <- {TitulosFemeninos = {}};
::Legends <- {tooltip = @(_t, ...) _t};
::Rosetta <- {_ = @(_s, _id = null) _s};

dofile(raiz + "/es_pack/src/mod_battle_brothers_es/piezas.nut", true);
dofile(raiz + "/es_pack/src/mod_battle_brothers_es/legends.nut", true);

local function comprueba( _titulo, _ok, _detalle = "" ) {
    if (!_ok) ::probe.fallos++;
    print((_ok ? "  ok     " : "  FALLO  ") + _titulo + (_ok ? "" : "\n           " + _detalle) + "\n");
}

// The class the game inherits: the parent with m and the methods the pack wraps;
// the child, like those of Legends 20, without m. Each hook receives the child.
foreach (src in ["contracts/contract", "retinue/follower"]) {
    local llamadas = [];
    local padre = {
        m = {ID = "padre"}
        function getUIBulletpoints( _o = true, _p = true ) { llamadas.push("getUIBulletpoints"); return []; }
        function getRequirementsForUI() { llamadas.push("getRequirementsForUI"); return []; }
    };
    local hija = {SuperName = "padre", padre = padre};
    if (!(src in deBase)) {
        comprueba(src + ": el pack lo engancha", false, "no hay mods_hookBaseClass para " + src);
        continue;
    }
    local error = null;
    try { deBase[src](hija); } catch (e) { error = e; }
    comprueba(src + ": una hija sin m carga sin error", error == null, "error: " + error);
    // The hook has to have reached the parent, which is where the function lives.
    if (error == null) {
        if (src == "contracts/contract") padre.getUIBulletpoints(true, false);
        if (src == "retinue/follower") padre.getRequirementsForUI();
        comprueba(src + ": el padre sigue respondiendo", llamadas.len() == 1,
                  "llamadas: " + llamadas.len());
    }
}
print("FALLOS: " + ::probe.fallos + "\n");
