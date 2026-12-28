// Comprueba que los enganches ::mods_hookBaseClass de legends.nut no rompen una
// clase que no declara su propia tabla m.
//
// Legends 20 tiene clases así (legend_demon_hound_aura_source_effect,
// legend_rss_radiance_effect: inherit("scripts/skills/skill", {create...})).
// Al definirlas, el juego llama a los enganches de la clase base con la tabla
// de la hija, y el pack subía por la herencia con while (!("ID" in o.m)), que
// revienta si un nivel no tiene m. El script de Legends no llegaba a cargar.
//
// Carga legends.nut con lo mínimo simulado, guarda sus enganches de clase base
// y los aplica a una hija sin m cuyo padre sí la tiene. Sin la fuente de Legends.
//
// Uso (lo lanza test_build_dist.py):
//   ROSETTA_DIR=<raiz_repo> sq.exe es_pack/tools/sq_probe_legends_herencia.nut
// Al final imprime "FALLOS: <n>".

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

// La clase que hereda el juego: el padre con m y los métodos que envuelve el
// pack; la hija, como las de Legends 20, sin m. Cada enganche recibe la hija.
foreach (src in ["skills/skill", "contracts/contract", "retinue/follower"]) {
    local llamadas = [];
    local padre = {
        m = {ID = "padre"}
        function modGetHitFactors( _ret, _tile ) { llamadas.push("modGetHitFactors"); return _ret; }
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
    // El enganche tiene que haber llegado al padre, que es donde vive la función.
    if (error == null) {
        if (src == "skills/skill") padre.modGetHitFactors([], null);
        if (src == "contracts/contract") padre.getUIBulletpoints(true, false);
        if (src == "retinue/follower") padre.getRequirementsForUI();
        comprueba(src + ": el padre sigue respondiendo", llamadas.len() == 1,
                  "llamadas: " + llamadas.len());
    }
}
print("FALLOS: " + ::probe.fallos + "\n");
