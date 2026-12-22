// Sonda de los nombres de pila que coinciden con una pieza de arma con nombre.
//
// Grim, Violent y Cord son nombres de personaje en Legends y también piezas de
// item_names.nut («Grim Sword», «Violent Axe», «Sir Donatus's Cord»). Rosetta
// traduce por literal global, así que un par suelto llamaba «de mal gesto» a
// un hermano. Con el runtime real y los packs del zip, comprueba que el nombre
// suelto se queda y que dentro del nombre del arma se traduce.
//
// Uso (lo lanza test_build_dist.py):
//   ROSETTA_DIR=<raiz_repo> STDLIB_DIR=<stdlib descomprimido>
//   SONDA_PACKS=<base_es.nut;ids_es.nut;claves.nut;mod_legends_es.nut>
//   SONDA_ORDEN=<ordenaReglas del preload> sq.exe <esta sonda>
// Al final imprime "FALLOS: <n>".

dofile(getenv("ROSETTA_DIR") + "/es_pack/tools/sq_bootstrap.nut", true);

local packs = split(getenv("SONDA_PACKS"), ";");
foreach (p in packs) dofile(p, true);
dofile(getenv("SONDA_ORDEN"), true);
::BattleBrothersEs.ordenaReglas();
::Rosetta.activate("es");

local fallos = 0;
foreach (caso in [
    // Sueltos: el nombre de pila.
    ["Grim", "Grim"],
    ["Violent", "Violent"],
    ["Cord", "Cord"],
    ["Amira", "Amira"],
    ["Dahab", "Dahab"],
    // Dentro del nombre del arma.
    ["Grim Sword", "Espada recta de mal gesto"],
    ["Grim Blade", "Hoja de mal gesto"],
    ["Grim Axe", "Hacha de mal gesto"],
    ["Grim Hammer", "Martillo de mal gesto"],
    ["Violent Sword", "Espada recta de furia"],
    ["Violent Blade", "Hoja de furia"],
    ["Violent Axe", "Hacha de furia"],
    ["Violent Hammer", "Martillo de furia"],
    ["Violent Bulwark", "Reducto de furia"],
    ["Sir Donatus's Cord", "Cuerda de Sir Donatus"],
    // El dueño se llama como la pieza.
    ["Grim's Sword", "Espada recta de Grim"],
    ["Cord's Cord", "Cuerda de Cord"],
    // Los demás prefijos siguen por su regla.
    ["Famed Sword", "Espada recta de renombre"]
]) {
    local r = ::Rosetta._(caso[0]);
    if (r == caso[1]) continue;
    fallos++;
    print("  FALLO \"" + caso[0] + "\": «" + r + "», y tenía que ser «" + caso[1] + "»\n");
}
print("FALLOS: " + fallos + "\n");
