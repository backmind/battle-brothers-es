// The load.nut that test.nut expects and that the installable stdlib.zip does
// not include: it only exists in the stdlib development tree. This one
// replaces it, and with it the COMPLETE upstream battery runs on this machine
// (validated when adopting 0.5.0: "Tests OK"), something the sq_bootstrap.nut
// next to it does not give, because that one sets up Rosetta directly for the
// probes and test.nut wants to load it itself.
//
// It sets up the globals that stdlib and the runtime touch while loading and
// loads ::std. Same startup as sq_bootstrap.nut, without the Rosetta part
// (test.nut loads mocks.nut and !rosetta.nut on its own, relative to the
// repo).
//
// Usage, from the root of the repo:
//   1. unzip the stdlib.zip from the game's data folder into any
//      directory (it leaves scripts/config/!stdlib.nut and stdlib/)
//   2. copy this file there as load.nut
//   3. STDLIB_DIR=<that directory>/ sq.exe test.nut
// with the sq.exe from the game's tools tree (the known path is in
// check_syntax.py).
local ROOT = getenv("STDLIB_DIR");

::Math <- {
    function max( _a, _b ) { return _a > _b ? _a : _b; }
    function min( _a, _b ) { return _a < _b ? _a : _b; }
    function round( _v ) { return floor(_v + 0.5); }
    function rand( _a, _b ) { return _a; }
};
::logInfo <- function ( _s ) {};
::logWarning <- function ( _s ) {};
::logError <- function ( _s ) {};
::Const <- {
    UI = {
        Color = {PositiveValue = "#00ff00", NegativeValue = "#ff0000", DamageValue = "#ff0000"}
        function getColorized( _v, _c ) { return _v; }
    }
};

// The sq.exe of the game's tools is Squirrel 3.0.7, whose native assert()
// takes only one argument; matchParts() in rosetta/core.nut uses the form with
// two (message), 3.2 syntax. sq_bootstrap.nut does not have this shim on
// purpose, so that the probes fail where the game fails.
::assert <- function ( _cond, _msg = null ) {
    if (!_cond) throw _msg == null ? "assertion failed" : _msg;
};

// Two roots, as in sq_bootstrap.nut: the stdlib one and the repo one (cwd),
// because !rosetta.nut includes rosetta/hooks and rosetta/pack_ru with
// relative paths.
::include <- function ( _p ) {
    try { dofile(ROOT + _p + ".nut", true); }
    catch (e) { dofile(_p + ".nut", true); }
};
dofile(ROOT + "scripts/config/!stdlib.nut", true);
