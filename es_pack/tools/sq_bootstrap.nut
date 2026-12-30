// Minimal startup to run Rosetta code outside the game.
//
// The repo's test.nut expects a load.nut that only exists in the stdlib
// development tree; the zip installed in the game does not include it. This
// file does its job: it sets up the few game globals that stdlib and Rosetta
// touch while loading, defines ::include with two roots (the stdlib one and the
// repo one) and loads ::std.
//
// Usage, with the Squirrel interpreter from the game's tools tree:
//
//   STDLIB_DIR=<unzipped stdlib> ROSETTA_DIR=<repo root> \
//     sq.exe es_pack/tools/sq_probe.nut
//
// where <unzipped stdlib> is the folder where stdlib.zip (the one in the game's
// data folder) was unzipped, which contains scripts/config/!stdlib.nut and
// stdlib/*.nut.

::SQ_STDLIB <- getenv("STDLIB_DIR");
::SQ_ROSETTA <- getenv("ROSETTA_DIR");
if (::SQ_STDLIB == null || ::SQ_STDLIB == "") throw "falta STDLIB_DIR";
if (::SQ_ROSETTA == null || ::SQ_ROSETTA == "") throw "falta ROSETTA_DIR";
if (::SQ_STDLIB.slice(::SQ_STDLIB.len() - 1) != "/") ::SQ_STDLIB += "/";
if (::SQ_ROSETTA.slice(::SQ_ROSETTA.len() - 1) != "/") ::SQ_ROSETTA += "/";
// The framework is vendored, with its relative structure
// (vendor/rosetta/ORIGEN.md).
::SQ_VENDOR <- ::SQ_ROSETTA + "vendor/rosetta/";

// Game globals that stdlib and Rosetta use while loading.
::Math <- {
    function max( _a, _b ) { return _a > _b ? _a : _b; }
    function min( _a, _b ) { return _a < _b ? _a : _b; }
    function round( _v ) { return floor(_v + 0.5); }
    function rand( _a, _b ) { return _a; }
};
::logInfo <- function ( _s ) {};
::logWarning <- function ( _s ) {};
::logError <- function ( _s ) {};
// matchParts() in rosetta/core.nut calls assert() with a message (two
// arguments), and the native assert() of this sq.exe (3.0.7) and of the game
// takes only one: "wrong number of parameters" as soon as a :str capture is
// followed by another one. It is not replaced: the probe has to fail where the
// game fails (build_dist sends those rules to quarantine).
::Const <- {
    UI = {
        Color = {PositiveValue = "#00ff00", NegativeValue = "#ff0000", DamageValue = "#ff0000"}
        function getColorized( _v, _c ) { return _v; }
    }
};

// The game resolves ::include against its data root. Here there are two roots.
// And as in the game, each file runs only once.
local incluidos = {};
::include <- function ( _p ) {
    if (_p in incluidos) return;
    incluidos[_p] <- true;
    try { dofile(::SQ_STDLIB + _p + ".nut", true); }
    catch (e) { dofile(::SQ_VENDOR + _p + ".nut", true); }
};

dofile(::SQ_STDLIB + "scripts/config/!stdlib.nut", true);
dofile(::SQ_VENDOR + "mocks.nut", true);
dofile(::SQ_VENDOR + "scripts/!mods_preload/!rosetta.nut", true);

// Since 0.6.0, Rosetta leaves pending the pairs of a mod that Modern Hooks has
// not registered yet and loads them from its queue (addPending), which the
// mocks do not run. The probes load the packs as if that had already happened:
// the queue closed and every mod whose pairs arrive, registered (with version
// 0.0.0, so that Rosetta does not warn that the installed one is newer than the
// pairs). What the game really does in that order is checked by
// sq_probe_preload.nut.
if ("pending" in ::Rosetta) {
    ::Rosetta.pending = null;
    ::Hooks.hasMod = function ( _id ) {
        if (!(_id in ::Hooks.Mods)) ::Hooks.register(_id, "0.0.0", _id);
        return true;
    };
}
