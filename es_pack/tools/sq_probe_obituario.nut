// Checks the "Causa" ("Cause") column of the obituary (Case 38 of
// mod_battle_brothers_es_hooks.nut) with the two forms in which it arrives saved:
//
// - Up to Rosetta 0.5.x, English verb + " by " + killer: "Assaulted by X".
// - Since Rosetta 0.6.0 (818eff5), which translates getKilledString, the verb already
//   in Spanish: "Asaltado by X". The game's "by" stays in English.
//
// Both have to come out as "Asaltado por X". It loads the base game pairs and the hooks file
// with a ::Hooks that runs the queues immediately and stores the hooks, and calls the obituary
// one.
//
// Usage (run by test_build_dist.py):
//   ROSETTA_DIR=<repo root> STDLIB_DIR=<unzipped stdlib>
//   SONDA_PACKS=<base_es.nut> SONDA_HOOKS=<mod_battle_brothers_es_hooks.nut> sq.exe <this probe>
// At the end it prints "FALLOS: <n>".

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

// The hooks of the hooks file, by script; the queues run immediately.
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
// The little of the game that the hooks file touches outside its hooks.
::buildTextFromTemplate <- @(_text, _vars) _text;
dofile(getenv("ROSETTA_DIR") + "/es_pack/src/mod_battle_brothers_es/piezas.nut", true);
dofile(getenv("SONDA_HOOKS"), true);

// The q of Modern Hooks allows "q.f = @(__original) ..." on a function that already exists; here
// it is enough for the key to be there.
local q = {convertFallenToUIData = null};
enganches["scripts/ui/screens/world/world_obituary_screen"](q);
// Like the game: each call returns a new table that points to the array of the fallen in the
// campaign statistics.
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
// The long forms from before 5.2.0, stored in the saved games.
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
