// Comprueba el preload del pack en el orden en que lo carga el juego, que los
// mocks de Rosetta no reproducen: su ::Hooks da por registrado cualquier mod y
// su queue() no hace nada.
//
// En el juego, el preload de cada mod corre por orden alfabético de fichero, y
// mod_modern_hooks.nut, que registra "vanilla", va después de
// mod_battle_brothers_es.nut. Desde Rosetta 0.6.0, add() deja pendientes los
// pares de un mod sin registrar y los carga en su cola (addPending, bucket
// First). Así que durante el preload del pack ::Rosetta.maps.es aún no existe,
// y todo lo que lo lea tiene que ir en una cola posterior a la de Rosetta: con
// la 5.1.0, ordenaReglas() abortaba el preload («the index 'es' does not
// exist») y el idioma nunca se activaba, todo en inglés.
//
// Aquí: un ::Hooks que no registra "vanilla" hasta acabar el preload y que
// guarda las colas para correrlas después por bucket y en orden de registro;
// luego, el preload real y los pares del pack; al final, que no haya error,
// que el castellano esté activo y que traduzcan un literal, una regla y un par
// por id. Vale para cualquier Rosetta >= 0.5.0 (con la 0.5.x add() carga al
// momento y la cola de Rosetta no tiene addPending).
//
// Uso (lo lanza test_build_dist.py con un data/ mínimo en un temporal):
//   ROSETTA_DIR=<raiz_repo> STDLIB_DIR=<stdlib descomprimido> SONDA_DATOS=<data/>
//   [SONDA_RUNTIME=<raiz de otro Rosetta>] sq.exe <esta sonda>
// Al final imprime "FALLOS: <n>".

dofile(getenv("ROSETTA_DIR") + "/es_pack/tools/sq_bootstrap.nut", true);
local datos = getenv("SONDA_DATOS");
if (datos.slice(datos.len() - 1) != "/") datos += "/";
local runtime = getenv("SONDA_RUNTIME");
if (runtime == null || runtime == "") runtime = ::SQ_VENDOR;
else if (runtime.slice(runtime.len() - 1) != "/") runtime += "/";
::probe <- {fallos = 0};

local function comprueba( _titulo, _obtenido, _esperado ) {
    local ok = _obtenido == _esperado;
    if (!ok) ::probe.fallos++;
    print((ok ? "  ok     " : "  FALLO  ") + _titulo + (ok ? "" : "\n           obtenido: \""
          + _obtenido + "\"\n           esperado: \"" + _esperado + "\"") + "\n");
}

// Un ::Hooks como el de Modern Hooks en lo que importa aquí: registro real
// (hasMod solo ve lo registrado) y colas guardadas con su bucket.
local Buckets = {First = 0, VeryEarly = 1, Early = 2, Normal = 3, Late = 4,
                 VeryLate = 5, Last = 6, AfterHooks = 7, FirstWorldInit = 8};
local colas = [];
::Hooks <- {
    Mods = {}
    QueueBucket = Buckets
    SQClass = ::Hooks.SQClass
    function register( _id, _version, _name ) {
        local id = _id;
        Mods[_id] <- {getVersion = @() _version};
        return {
            function require( ... ) {}
            function queue( ... ) {
                local args = vargv, bucket = Buckets.Normal;
                if (typeof args.top() == "integer") bucket = args.pop();
                colas.push({mod = id, bucket = bucket, orden = colas.len(), fn = args.top()});
            }
            function hook( _src, _f ) {}
            function hookTree( _src, _f ) {}
            function rawHook( _src, _f ) {}
            function rawHookTree( _src, _f ) {}
        };
    }
    function hasMod( _id ) { return _id in Mods; }
    function getMod( _id ) { return Mods[_id]; }
    function registerJS( _p ) {}
    function registerLateJS( _p ) {}
    function registerCSS( _p ) {}
};

// Rosetta otra vez, ya con este ::Hooks, para que su cola quede guardada. Los
// ficheros del pack se resuelven contra el data/ de la sonda.
local includeBase = ::include;
::include = function ( _p ) {
    if (_p.find("mod_battle_brothers_es/") == 0) return dofile(datos + _p + ".nut", true);
    try { dofile(::SQ_STDLIB + _p + ".nut", true); }
    catch (e) { dofile(runtime + _p + ".nut", true); }
};
dofile(runtime + "scripts/!mods_preload/!rosetta.nut", true);

// Preload del pack; "vanilla" no existe todavía.
local error = null;
try { dofile(datos + "scripts/!mods_preload/mod_battle_brothers_es.nut", true); }
catch (e) { error = "preload: " + e; }

// Fin de los preloads: Modern Hooks registra "vanilla" y corre las colas. De
// las de Rosetta solo la de First, que carga los pares pendientes; las demás
// registran sus enganches y necesitan MSU, que aquí no hay. Las del pack, todas
// (las de MSU, Swifter y Legends salen solas al no estar esos mods).
::Hooks.register("vanilla", "1.5.2.3", "Vanilla");
colas.sort(@(a, b) a.bucket != b.bucket ? a.bucket <=> b.bucket : a.orden <=> b.orden);
if (error == null)
    foreach (c in colas) {
        if (c.mod == "mod_rosetta" && c.bucket != Buckets.First) continue;
        try { c.fn(); }
        catch (e) { error = "cola de " + c.mod + ": " + e; break; }
    }

comprueba("el preload y las colas corren sin error", error == null ? "sin error" : error, "sin error");
if (error == null) {
    comprueba("el castellano está activo", ::Rosetta.active, "es");
    comprueba("literal del juego base", ::Rosetta.translate("Brigand Raiders"), "Asaltantes bandidos");
    comprueba("regla de patrón del juego base", ::Rosetta.translate("A few Brigand Raiders"),
              "Unos pocos asaltantes bandidos");
    comprueba("par por id (ids_es.nut)",
              ::Rosetta.translate("Armor", "scripts/items/armor/barbarians/unhold_armor_light.Name"),
              "Armadura ligera de trol");
}
print("FALLOS: " + ::probe.fallos + "\n");
