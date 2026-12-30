// Checks, against the real Rosetta runtime, that names composed at run time
// are not translated with the pairs of their pieces.
//
// Reason: scripts/items/weapons/named/named_weapon.nut builds the name of the
// legendary items by concatenating two lists from config/item_names.nut,
// PrefixList[i] + " " + NameList[j]. The resulting string ("Glorious Sword")
// does not exist as a literal in any game file, so with Rosetta alone
// translating "Glorious" and "Sword" separately is useless. This file proves
// it instead of arguing it. In the pack, piezas.nut builds those names from
// the pairs of the pieces, and sq_probe_nombres_de_pila.nut checks it; this
// probe does not load it.
//
// Usage (see es_pack/tools/sq_bootstrap.nut for the variables):
//   STDLIB_DIR=... ROSETTA_DIR=... sq.exe es_pack/tools/sq_probe.nut

dofile(getenv("ROSETTA_DIR") + "/es_pack/tools/sq_bootstrap.nut", true);

local def = ::Rosetta;
local meta = {mod = {id = "probe", version = "1.0.0"}, lang = "es"};
local fallos = 0;

function comprueba( _titulo, _entrada, _esperado ) {
    local r = ::Rosetta.translate(_entrada);
    local ok = r == _esperado;
    if (!ok) ::probe_fallos++;
    print((ok ? "  ok   " : "  FALLO") + "  " + _titulo + "\n"
          + "         translate(\"" + _entrada + "\")\n"
          + "         obtenido: " + (r == null ? "null" : "\"" + r + "\"") + "\n"
          + (ok ? "" : "         esperado: " + (_esperado == null ? "null" : "\"" + _esperado + "\"") + "\n"));
}
::probe_fallos <- 0;

// The pieces, with example translations (not always the ones in the corpus).
def.add(meta, [
    {en = "Glorious", es = "glorioso"}
    {en = "Sword", es = "Espada recta"}
    {en = "Sir Donatus", es = "Ser Aegon"}
]);
def.activate("es");

print("\n=== las piezas por separado si se traducen ===\n");
comprueba("prefijo suelto", "Glorious", "glorioso");
comprueba("nombre suelto", "Sword", "Espada recta");

print("=== lo que el juego compone en ejecucion NO se traduce ===\n");
comprueba("prefijo + nombre", "Glorious Sword", "Glorious Sword");
comprueba("caballero + nombre", "Sir Donatus's Sword", "Sir Donatus's Sword");

print("=== una regla de patron con captura traducida si compone ===\n");
// It works mechanically, but the adjective does not agree with the noun:
// "espada" is feminine and "glorioso" comes out. That is why variants have to
// be declared, or it has to be solved with a `use` rule.
def.add(meta, [
    {mode = "pattern", en = "<prefix:word> Sword", es = "Espada recta <prefix:t>"}
]);
def.activate("es");
comprueba("patron con <prefix:t>", "Glorious Sword", "Espada recta glorioso");

print("fallos: " + ::probe_fallos + "\n");
