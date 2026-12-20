// Comprueba contra el runtime real de Rosetta, los packs construidos y el
// código real de Legends 20 (compat_defs.nut y compat.nut) que los avisos de
// mods incompatibles de la ventana de MSU salen en castellano, también cuando
// Legends pega detrás la frase de recambio ("<br>Use Legends speed options
// instead"). El enganche está en src/mod_battle_brothers_es/msu_avisos.nut.
//
// El popup es el scripts/mods/msu/popup.nut real de MSU, creado como lo crea
// el juego: ::new ejecuta el script y devuelve la tabla que define
// (`this.popup <- {...}`), que no es una instancia y no tiene getclass. La
// 5.2.0 de prueba lo suponía instancia y fallaba al cargar («the index
// 'getclass' does not exist»). Mientras la pantalla no existe, el popup
// guarda cada aviso en un búfer y al conectarse los vuelve a mandar a
// this.addMessage. compat.nut corre en la cola de Legends, así que el
// enganche tiene que valer aunque se instale después del aviso.
//
// Uso (lo lanza test_build_dist.py, que construye los packs en un temporal):
//   ROSETTA_DIR=<raiz_repo> STDLIB_DIR=<stdlib descomprimido> LEGENDS_DIR=<fuente>
//   MSU_POPUP=<popup.nut de mod_msu.zip>
//   SONDA_PACKS=<base_es.nut;ids_es.nut;claves.nut;mod_legends_es.nut> sq.exe <esta sonda>
// Al final imprime "FALLOS: <n>".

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

// El popup real de MSU. ::new hace lo que el juego con un script que define una
// tabla: lo ejecuta y devuelve esa tabla. La pantalla, ::UI.connect, guarda lo
// que le llega por asyncCall("addMessage").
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
// Como MSU: Debug.addPopupMessage manda {modID, modName, text, state} al popup.
::Legends <- {Mod = {Debug = {addPopupMessage = function ( _text, _state = 1 ) {
    ::MSU.Popup.addMessage({modID = "mod_legends", modName = "Legends", text = _text, state = _state});
    ::MSU.Popup.setState(_state);
}}}};

// Mods «instalados»: uno de cada caso de compat.nut que llega al popup.
local instalados = {
    mod_swifter = ["Swifter", "1.2.0"],          // incompatible, con recambio
    mod_autopilot = ["Autopilot", "24.0.0"],     // más nuevo que el probado, con recambio
    mod_op_archers = ["OP Archers", "0.0.3"],    // compatible con reservas, con recambio
    mod_buyback = ["Buyback", "1.0.0"]           // integrado en Legends
};
::Hooks <- {
    hasMod = @(_id) _id in instalados,
    getMod = @(_id) {Name = instalados[_id][0], v = instalados[_id][1], getVersion = function () { return v; }}
};
::IO <- {enumerateFiles = @(_d) null};

// Un aviso de otro mod antes de instalar el enganche y sin par: sale tal cual.
::MSU.Popup.addMessage({modID = "mod_x", modName = "X", text = "Some other mod says hi", state = 1});
dofile(fuente + "compat_defs.nut", true);
dofile(fuente + "compat.nut", true);

if (!("BattleBrothersEs" in getroottable())) ::BattleBrothersEs <- {};
dofile(raiz + "/es_pack/src/mod_battle_brothers_es/msu_avisos.nut", true);
// Uno mandado ya con el enganche puesto, y el de semver del registro de MSU, que
// manda una cadena en vez de una tabla.
::Legends.Mod.Debug.addPopupMessage("Buyback is integrated into Legends, please remove it.", 2);
::MSU.Popup.addMessage("A plain string from the MSU registry");
::MSU.Popup.connect();

print("=== avisos de compatibilidad de Legends ===\n");
comprueba("avisos en el log", "" + avisos_log.len(), "0");
local textos = mostrados.map(@(_i) typeof _i == "table" ? _i.text : _i);
local esperados = [
    "Some other mod says hi",
    // En el orden de compat_defs.nut.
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

// Un popup sin addMessage no rompe la carga: deja un aviso en el log y nada más.
::MSU.Popup = {m = {}};
dofile(raiz + "/es_pack/src/mod_battle_brothers_es/msu_avisos.nut", true);
comprueba("popup sin addMessage: avisos en el log", "" + avisos_log.len(), "1");

print("FALLOS: " + fallos + "\n");
