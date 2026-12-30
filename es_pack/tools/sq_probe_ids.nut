// Checks whether the `id` pair mechanism solves homographs.
//
// A homograph is a single English literal that the game uses in two places that
// need different translations. The case that brought it up: "Dagger" is the
// name of the weapon type (scripts/items/weapons/dagger.nut) and also an entry
// in the list of legendary names (Const.Strings.DaggerNames). With a single
// literal pair per `en`, one of the two uses comes out wrong.
//
// Rosetta already has the piece that is needed: translate(_str, _id) looks
// first in the id map, and rosetta/hooks.nut has makeGetter(_field), which
// composes the id as "<script path>.<field>". Since 0.5.0 item and skill names
// use it. The pack settled "Dagger" with a single pair, "Daga"; the pairs of
// this probe are only an example.
//
// Usage (see es_pack/tools/sq_bootstrap.nut for the variables):
//   STDLIB_DIR=... ROSETTA_DIR=... sq.exe es_pack/tools/sq_probe_ids.nut

dofile(getenv("ROSETTA_DIR") + "/es_pack/tools/sq_bootstrap.nut", true);

local def = ::Rosetta;
local meta = {mod = {id = "probe_ids", version = "1.0.0"}, lang = "es"};
::probe_fallos <- 0;

function comprueba( _titulo, _entrada, _id, _esperado ) {
    local r = ::Rosetta.translate(_entrada, _id);
    local ok = r == _esperado;
    if (!ok) ::probe_fallos++;
    print((ok ? "  ok   " : "  FALLO") + "  " + _titulo + "\n"
          + "         translate(\"" + _entrada + "\""
          + (_id == null ? "" : ", \"" + _id + "\"") + ")\n"
          + "         obtenido: " + (r == null ? "null" : "\"" + r + "\"") + "\n"
          + (ok ? "" : "         esperado: \"" + _esperado + "\"\n"));
}

// The literal pair keeps the legendary name; the id pair, the weapon.
def.add(meta, [
    {en = "Dagger", es = "Último Beso"}
    {id = "scripts/items/weapons/dagger.Name", es = "Daga"}
]);
def.activate("es");

print("\n=== sin id: gana el literal, que aqui es el nombre legendario ===\n");
comprueba("literal suelto", "Dagger", null, "Último Beso");

print("=== con id: gana el par por id, que es lo que el arma necesita ===\n");
comprueba("mismo literal, con id del arma", "Dagger",
          "scripts/items/weapons/dagger.Name", "Daga");

print("=== un id sin par cae al literal, sin romper nada ===\n");
comprueba("id desconocido", "Dagger",
          "scripts/items/weapons/sword.Name", "Último Beso");

print("=== y el id no estorba a una cadena sin par ninguno ===\n");
comprueba("sin traduccion", "Halberd", "scripts/items/weapons/halberd.Name", "Halberd");

print("fallos: " + ::probe_fallos + "\n");
