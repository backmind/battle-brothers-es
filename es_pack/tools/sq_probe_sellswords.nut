// Comprueba contra el runtime real de Rosetta y los packs construidos que los
// textos que Sellswords Updated monta en ejecución salen en castellano: las
// descripciones de ventajas que retoca (el enganche de ::Legends.tooltip en
// src/mod_battle_brothers_es/sellswords.nut) y los patrones de los textos que
// compone a trozos (arena, Muscularity, Sobrecarga).
//
// Los casos los calcula test_build_dist.py a partir de los corpus: cada uno es
// [título, texto inglés, castellano esperado, "ventaja" o "patron"].
//
// Uso (lo lanza test_build_dist.py, que construye los packs en un temporal):
//   ROSETTA_DIR=<raiz_repo> STDLIB_DIR=<stdlib descomprimido>
//   SONDA_PACKS=<packs separados por ;> SONDA_ORDEN=<ordenaReglas> SONDA_CASOS=<casos.nut>
//   sq.exe <esta sonda>
// Al final imprime "FALLOS: <n>".

local raiz = getenv("ROSETTA_DIR");
dofile(raiz + "/es_pack/tools/sq_bootstrap.nut", true);
::BattleBrothersEs <- {TitulosFemeninos = {}, Hechos = {}};
foreach (p in split(getenv("SONDA_PACKS"), ";")) dofile(p, true);
dofile(getenv("SONDA_ORDEN"), true);
::BattleBrothersEs.ordenaReglas();
::Rosetta.activate("es");
local Str = ::std.Str;
::probe <- {fallos = 0};

local function esc( _s ) {
    return Str.replace(Str.replace(_s, "\n", "\\n"), "\t", "\\t");
}
local function comprueba( _titulo, _obtenido, _esperado ) {
    local ok = _obtenido == _esperado;
    if (!ok) ::probe.fallos++;
    print((ok ? "  ok     " : "  FALLO  ") + _titulo + (ok ? "" : "\n           obtenido: \""
          + esc(_obtenido) + "\"\n           esperado: \"" + esc(_esperado) + "\"") + "\n");
}

// ::Legends.tooltip falso: devuelve el texto que le llega, para ver qué le
// pasa el enganche de Sellswords.
::Legends <- {tooltip = function ( _text, ... ) { return _text; }};
local original = ::Legends.tooltip;
dofile(raiz + "/es_pack/src/mod_battle_brothers_es/sellswords.nut", true);
comprueba("sellswords.nut envuelve ::Legends.tooltip", ::Legends.tooltip != original, true);

dofile(getenv("SONDA_CASOS"), true);
foreach (c in ::casos) {
    local obtenido = c[3] == "ventaja" ? ::Legends.tooltip(c[1]) : ::Rosetta.translate(c[1]);
    comprueba(c[0], obtenido, c[2]);
}
print("FALLOS: " + ::probe.fallos + "\n");
