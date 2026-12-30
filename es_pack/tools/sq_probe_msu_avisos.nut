// Checks against the real Rosetta runtime, the built packs and the real Legends 20 code
// (compat_defs.nut and compat.nut) that the notices about incompatible mods in the MSU
// window come out in Spanish, also when Legends appends the replacement sentence ("<br>Use
// Legends speed options instead"). The hook is in
// src/mod_battle_brothers_es/msu_avisos.nut.
//
// The popup is MSU's real scripts/mods/msu/popup.nut, created the way the game creates it:
// ::new runs the script and returns the table it defines (`this.popup <- {...}`), which is
// not an instance and has no getclass. The test build of 5.2.0 assumed it was an instance
// and failed while loading ("the index 'getclass' does not exist"). While the screen does
// not exist, the popup keeps each notice in a buffer, and on connecting it sends them
// again to this.addMessage. compat.nut runs in the Legends queue, so the hook has to work
// even if it is installed after the notice.
//
// Usage (run by test_build_dist.py, which builds the packs in a temporary folder):
//   ROSETTA_DIR=<repo root> STDLIB_DIR=<unzipped stdlib> LEGENDS_DIR=<source>
//   MSU_POPUP=<popup.nut from mod_msu.zip>
//   SONDA_PACKS=<base_es.nut;ids_es.nut;claves.nut;mod_legends_es.nut> sq.exe <this probe>
// At the end it prints "FALLOS: <n>".

local raiz = getenv("ROSETTA_DIR"), fuente = getenv("LEGENDS_DIR") + "/mod_legends/";
dofile(raiz + "/es_pack/tools/sq_bootstrap.nut", true);
foreach (p in split(getenv("SONDA_PACKS"), ";")) dofile(p, true);
::Rosetta.activate("es");
local fallos = 0;
local function comprueba( _titulo, _obtenido, _esperado ) {
    local ok = _obtenido == _esperado;
    if (!ok) fallos++;
    print((ok ? "  ok     " : "  FALLO  ") + _titulo + (ok ? "" : "\n           obtenido: \""
          + _obtenido + "\"\n           esperado: \"" + _esperado + "\"") + "\n");
}

// MSU's real popup. ::new does what the game does with a script that defines a table: it
// runs it and returns that table. The screen, ::UI.connect, stores what reaches it through
// asyncCall("addMessage").
local mostrados = [], avisos_log = [];
::logWarning <- function ( _s ) { avisos_log.push(_s); };
::new <- function ( _script ) {
    local nombre = split(_script, "/").top(), entorno = {};
    loadfile(getenv("MSU_POPUP"), true).call(entorno);
    return entorno[nombre];
};
::UI <- {connect = @(_pantalla, _dueno) {
    asyncCall = function ( _funcion, _dato ) { if (_funcion == "addMessage") mostrados.push(_dato); }
}};
local function semver( _v ) {
    return split(_v, ".").map(@(_p) _p.tointeger());
}
::MSU <- {
    Popup = ::new("scripts/mods/msu/popup"),
    SemVer = {
        getTable = semver,
        compare = function ( _a, _b ) {
            foreach (i, x in _a) if (x != _b[i]) return x <=> _b[i];
            return 0;
        }
    }
};
// Like MSU: Debug.addPopupMessage sends {modID, modName, text, state} to the popup.
::Legends <- {Mod = {Debug = {addPopupMessage = function ( _text, _state = 1 ) {
    ::MSU.Popup.addMessage({modID = "mod_legends", modName = "Legends", text = _text, state = _state});
    ::MSU.Popup.setState(_state);
}}}};

// "Installed" mods: one for each case of compat.nut that reaches the popup.
local instalados = {
    mod_swifter = ["Swifter", "1.2.0"],          // incompatible, with replacement
    mod_autopilot = ["Autopilot", "24.0.0"],     // newer than the tested one, with replacement
    mod_op_archers = ["OP Archers", "0.0.3"],    // compatible with reservations, with replacement
    mod_buyback = ["Buyback", "1.0.0"]           // integrated into Legends
};
::Hooks <- {
    hasMod = @(_id) _id in instalados,
    getMod = @(_id) {Name = instalados[_id][0], v = instalados[_id][1], getVersion = function () { return v; }}
};
::IO <- {enumerateFiles = @(_d) null};

// A notice from another mod before installing the hook and with no pair: it comes out as
// is.
::MSU.Popup.addMessage({modID = "mod_x", modName = "X", text = "Some other mod says hi", state = 1});
dofile(fuente + "compat_defs.nut", true);
dofile(fuente + "compat.nut", true);

if (!("BattleBrothersEs" in getroottable())) ::BattleBrothersEs <- {};
dofile(raiz + "/es_pack/src/mod_battle_brothers_es/msu_avisos.nut", true);
// One sent with the hook already in place, and the semver one from the MSU registry, which
// sends a string instead of a table.
::Legends.Mod.Debug.addPopupMessage("Buyback is integrated into Legends, please remove it.", 2);
::MSU.Popup.addMessage("A plain string from the MSU registry");
::MSU.Popup.connect();

print("=== avisos de compatibilidad de Legends ===\n");
comprueba("avisos en el log", "" + avisos_log.len(), "0");
local textos = mostrados.map(@(_i) typeof _i == "table" ? _i.text : _i);
local esperados = [
    "Some other mod says hi",
    // In the order of compat_defs.nut.
    "Autopilot(mod_autopilot)<br>NO es compatible y hará que el juego falle.<br>Sin embargo, tu versión es más reciente que la que confirmamos que no funciona; puede que funcione, pero no hay garantía.<br>Usa en su lugar el mod Autopilot New de Hackflow",
    "Swifter(mod_swifter)<br>NO es compatible y hará que el juego falle.<br>Usa en su lugar las opciones de velocidad de Legends",
    "OP Archers(mod_op_archers)<br>es compatible, pero puede causar problemas extraños; úsalo bajo tu propio riesgo.<br>Debería funcionar, pero no es compatible con las habilidades propias de Legends ni con ningún submod",
    "mod_buyback está integrado en Legends; quítalo, por favor.",
    "Buyback está integrado en Legends; quítalo, por favor.",
    "A plain string from the MSU registry"
];
comprueba("avisos mostrados", "" + textos.len(), "" + esperados.len());
foreach (i, e in esperados)
    if (i < textos.len()) comprueba("aviso " + i, textos[i], e);

// A popup without addMessage does not break the load: it leaves a warning in the log and
// nothing else.
::MSU.Popup = {m = {}};
dofile(raiz + "/es_pack/src/mod_battle_brothers_es/msu_avisos.nut", true);
comprueba("popup sin addMessage: avisos en el log", "" + avisos_log.len(), "1");

print("FALLOS: " + fallos + "\n");
