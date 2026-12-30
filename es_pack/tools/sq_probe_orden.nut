// Probe of the rule order (24 Oct): with the real Rosetta runtime, the packs
// and ::BattleBrothersEs.ordenaReglas (the preload block that the test copies
// separately), a rule with an open <x:str> no longer hides a more specific one
// with the same key, nor the ones that are loaded later (Legends).
//
// Usage (run by test_build_dist.py):
//   ROSETTA_DIR=<repo root> STDLIB_DIR=<unzipped stdlib>
//   SONDA_PACKS=<base_es.nut;...> SONDA_ORDEN=<that block, in a .nut>
//   SONDA_CASOS=<en|es;en|es...> sq.exe <this probe>
// At the end it prints "FALLOS: <n>".

dofile(getenv("ROSETTA_DIR") + "/es_pack/tools/sq_bootstrap.nut", true);
foreach (p in split(getenv("SONDA_PACKS"), ";")) dofile(p, true);
::Rosetta.activate("es");
::BattleBrothersEs <- {};
dofile(getenv("SONDA_ORDEN"), true);
::BattleBrothersEs.ordenaReglas();

local fallos = 0;
foreach (caso in split(getenv("SONDA_CASOS"), ";")) {
    local i = caso.find("|"), en = caso.slice(0, i), es = caso.slice(i + 1);
    local r = ::Rosetta.translate(en);
    if (r != es) {
        fallos++;
        print("FALLO  " + en + "\n  obtenido: " + r + "\n  esperado: " + es + "\n");
    } else print("ok     " + en + "\n");
}
print("FALLOS: " + fallos + "\n");
