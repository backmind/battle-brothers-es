// Comprueba la columna «Causa» del obituario (caso 38 de
// mod_battle_brothers_es_hooks.nut) con las dos formas en que llega guardada:
//
// - Hasta Rosetta 0.5.x, verbo inglés + " by " + matador: "Assaulted by X".
// - Desde Rosetta 0.6.0 (818eff5), que traduce getKilledString, el verbo ya en
//   castellano: "Asaltado by X". El «by» del juego sigue en inglés.
//
// Las dos tienen que salir «Asaltado por X». Carga los pares del juego base y
// el fichero de hooks con un ::Hooks que corre las colas al momento y guarda
// los enganches, y llama al del obituario.
//
// Uso (lo lanza test_build_dist.py):
//   ROSETTA_DIR=<raiz_repo> STDLIB_DIR=<stdlib descomprimido>
//   SONDA_PACKS=<base_es.nut> SONDA_HOOKS=<mod_battle_brothers_es_hooks.nut> sq.exe <esta sonda>
// Al final imprime "FALLOS: <n>".

dofile(getenv("ROSETTA_DIR") + "/es_pack/tools/sq_bootstrap.nut", true);
foreach (p in split(getenv("SONDA_PACKS"), ";")) dofile(p, true);
::Rosetta.activate("es");
::probe <- {fallos = 0};

local function comprueba( _titulo, _obtenido, _esperado ) {
    local ok = _obtenido == _esperado;
    if (!ok) ::probe.fallos++;
    print((ok ? "  ok     " : "  FALLO  ") + _titulo + (ok ? "" : "\n           obtenido: \""
          + _obtenido + "\"\n           esperado: \"" + _esperado + "\"") + "\n");
}

// Los enganches del fichero de hooks, por script; las colas corren al momento.
local enganches = {};
local registerBase = ::Hooks.register;
::Hooks.register = function ( _id, _version, _name ) {
    registerBase(_id, _version, _name);
    return {
        function require( ... ) {}
        function queue( ... ) {
            foreach (a in vargv) if (typeof a == "function") return a();
        }
        function hook( _src, _f ) { enganches[_src] <- _f; }
        function hookTree( _src, _f ) {}
        function rawHook( _src, _f ) {}
        function rawHookTree( _src, _f ) {}
    };
};
// Lo poco del juego que el fichero de hooks toca fuera de sus enganches.
::buildTextFromTemplate <- @(_text, _vars) _text;
dofile(getenv("ROSETTA_DIR") + "/es_pack/src/mod_battle_brothers_es/piezas.nut", true);
dofile(getenv("SONDA_HOOKS"), true);

// El q de Modern Hooks admite «q.f = @(__original) ...» sobre una función que ya
// existe; aquí basta con que la clave esté.
local q = {convertFallenToUIData = null};
enganches["scripts/ui/screens/world/world_obituary_screen"](q);
// Como el juego: cada llamada devuelve una tabla nueva que apunta al array de
// caídos de las estadísticas de la partida.
local guardado = [
    {Name = "Hans", KilledBy = "Assaulted by un bandido"}
    {Name = "Otto", KilledBy = "Asaltado by un bandido"}
    {Name = "Karl", KilledBy = "Left to die"}
];
local ui = q.convertFallenToUIData(@() {Fallen = guardado}).call(q);
comprueba("verbo inglés (partidas de Rosetta 0.5.x)", ui.Fallen[0].KilledBy, "Asaltado por un bandido");
comprueba("verbo ya traducido (Rosetta 0.6.0)", ui.Fallen[1].KilledBy, "Asaltado por un bandido");
comprueba("causa entera sin matador", ui.Fallen[2].KilledBy, ::Rosetta.translate("Left to die"));
comprueba("el guardado no se toca", guardado[1].KilledBy, "Asaltado by un bandido");
// Las formas largas de antes de la 5.2.0, guardadas en las partidas.
foreach (c in [
    ["Golpeado hasta la muerte by un thrall bárbaro", "Muerto a golpes por un thrall bárbaro"],
    ["Clubbed to death by un thrall bárbaro", "Muerto a golpes por un thrall bárbaro"],
    ["Muerto a golpes by un thrall bárbaro", "Muerto a golpes por un thrall bárbaro"],
    ["Murió por un hechizo by una bruja", "Hechizado por una bruja"],
    ["Murió desangrado", "Desangrado"],
    ["Hammered to death by un thrall bárbaro", "Muerto a martillazos por un thrall bárbaro"],
    ["Muerto a mazazos by un thrall bárbaro", "Muerto a martillazos por un thrall bárbaro"],
    ["A tamborazos by un thrall bárbaro", "Muerto a tamborazos por un thrall bárbaro"],
    ["A laudazos by un thrall bárbaro", "Muerto a laudazos por un thrall bárbaro"],
    ["Murió por veneno de araña de espalda roja", "Envenenado"],
]) comprueba(c[0], q.convertFallenToUIData(@() {Fallen = [{KilledBy = c[0]}]}).call(q).Fallen[0].KilledBy, c[1]);
print("FALLOS: " + ::probe.fallos + "\n");
