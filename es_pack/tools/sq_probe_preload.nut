// Checks the pack's preload in the order in which the game loads it, which
// Rosetta's mocks do not reproduce: their ::Hooks takes any mod as registered and
// their queue() does nothing.
//
// In the game, each mod's preload runs in alphabetical order of file name, and
// mod_modern_hooks.nut, which registers "vanilla", goes after
// mod_battle_brothers_es.nut. Since Rosetta 0.6.0, add() leaves pending the pairs
// of an unregistered mod and loads them in its queue (addPending, bucket First).
// So during the pack's preload ::Rosetta.maps.es does not exist yet, and
// everything that reads it has to go in a queue later than Rosetta's: with 5.1.0,
// ordenaReglas() aborted the preload ("the index 'es' does not exist") and the
// language was never activated, everything in English.
//
// Here: a ::Hooks that does not register "vanilla" until the preload ends and
// that stores the queues to run them afterwards by bucket and in registration
// order; then, the real preload and the pack's pairs; at the end, that there is
// no error, that Spanish is active and that a literal, a rule and an id pair
// translate. It works for any Rosetta >= 0.5.0 (with 0.5.x add() loads
// immediately and Rosetta's queue has no addPending).
//
// Usage (run by test_build_dist.py with a minimal data/ in a temporary folder):
//   ROSETTA_DIR=<repo root> STDLIB_DIR=<unzipped stdlib> SONDA_DATOS=<data/>
//   [SONDA_RUNTIME=<root of another Rosetta>] sq.exe <this probe>
// At the end it prints "FALLOS: <n>".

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

// A ::Hooks like the Modern Hooks one in what matters here: real registration
// (hasMod only sees what is registered) and queues stored with their bucket.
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

// Rosetta again, now with this ::Hooks, so that its queue gets stored. The pack's
// files are resolved against the probe's data/.
local includeBase = ::include;
::include = function ( _p ) {
    if (_p.find("mod_battle_brothers_es/") == 0) return dofile(datos + _p + ".nut", true);
    try { dofile(::SQ_STDLIB + _p + ".nut", true); }
    catch (e) { dofile(runtime + _p + ".nut", true); }
};
dofile(runtime + "scripts/!mods_preload/!rosetta.nut", true);

// The pack's preload; "vanilla" does not exist yet.
local error = null;
try { dofile(datos + "scripts/!mods_preload/mod_battle_brothers_es.nut", true); }
catch (e) { error = "preload: " + e; }

// End of the preloads: Modern Hooks registers "vanilla" and runs the queues. Of
// Rosetta's, only the First one, which loads the pending pairs; the others
// register its hooks and need MSU, which is not here. Of the pack's, all of them
// (the MSU, Swifter and Legends ones exit on their own when those mods are not
// there).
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
