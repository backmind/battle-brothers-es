// Sonda de los nombres de pila que coinciden con una pieza de arma con nombre.
//
// Grim, Violent y Cord son nombres de personaje en Legends y también piezas de
// item_names.nut («Grim Sword», «Violent Axe», «Sir Donatus's Cord»). Rosetta
// traduce por literal global, así que un par suelto llamaba «de mal gesto» a
// un hermano. Con el runtime real y los packs del zip, comprueba que el nombre
// suelto se queda y que dentro del nombre del arma se traduce. De paso, los
// nombres de pieza famosa que el juego monta en marcha (piezas.nut).
//
// Uso (lo lanza test_build_dist.py):
//   ROSETTA_DIR=<raiz_repo> STDLIB_DIR=<stdlib descomprimido>
//   SONDA_PACKS=<base_es.nut;ids_es.nut;claves.nut;mod_legends_es.nut>
//   SONDA_ORDEN=<ordenaReglas del preload> SONDA_MEMO=<piezas.nut y translate()
//   del preload> sq.exe <esta sonda>
// Al final imprime "FALLOS: <n>".

dofile(getenv("ROSETTA_DIR") + "/es_pack/tools/sq_bootstrap.nut", true);

local packs = split(getenv("SONDA_PACKS"), ";");
foreach (p in packs) dofile(p, true);
dofile(getenv("SONDA_ORDEN"), true);
dofile(getenv("SONDA_MEMO"), true);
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
    ["Grim Sword", "Espada Recta de Mal Gesto"],
    ["Grim Blade", "Hoja de Mal Gesto"],
    ["Grim Axe", "Hacha de Mal Gesto"],
    ["Grim Hammer", "Martillo de Mal Gesto"],
    ["Violent Sword", "Espada Recta de Furia"],
    ["Violent Blade", "Hoja de Furia"],
    ["Violent Axe", "Hacha de Furia"],
    ["Violent Hammer", "Martillo de Furia"],
    ["Violent Bulwark", "Reducto de Furia"],
    ["Sir Donatus's Cord", "Cuerda de Sir Donatus"],
    // El dueño se llama como la pieza.
    ["Grim's Sword", "Espada recta de Grim"],
    ["Cord's Cord", "Cuerda de Cord"],
    // Los demás prefijos siguen por su regla.
    ["Famed Sword", "Espada Recta de Renombre"],
    // Vistos en partida el 28/12, en inglés o a medias.
    ["Lethal Crescent", "Creciente Letal"],
    ["Well-crafted Beak", "Pico de Cuervo de Buena Hechura"],
    ["Bleak Wolf's Treefrog", "Rana Arborícola del Lobo Sombrío"],
    ["El Barón Ladrón's Rampart", "Parapeto del Barón Ladrón"],
    // Artículo, plural, sufijo, y las reglas que se quedaban el nombre a medias.
    ["The Crescent", "El Creciente"],
    ["The Skin", "La Piel"],
    ["The Axe", "El Hacha"],
    ["Lethal Spikes", "Púas Letales"],
    ["The Spikes", "Las Púas"],
    ["Axe of the North", "Hacha del Norte"],
    ["Javelins Frozen", "Jabalinas de Hielo"],
    ["Old Crescent", "Creciente de Antaño"],
    ["The Attestor's Skin", "La Piel del Atestiguador"],
    ["Unbreakable Shield", "Escudo Inquebrantable"],
    ["The Robber Baron's Rampart", "Parapeto del Barón Ladrón"],
    ["Sir Roderick's Ochsenherde", "Ochsenherde de Sir Roderick"],
    // Lo que no es una pieza sigue igual.
    ["Hans the Quick", "Hans the Quick"],
    ["Old Annika", "Vieja Annika"],
    ["Hans's Bag", "Bolsa de Hans"]
]) {
    // Los dos caminos: «_» es el de los nombres de objeto y no pasa por el preload.
    foreach (via, r in {_ = ::Rosetta._(caso[0]), translate = ::Rosetta.translate(caso[0])}) {
        if (r == caso[1]) continue;
        fallos++;
        print("  FALLO por " + via + " \"" + caso[0] + "\": «" + r + "», y tenía que ser «" + caso[1] + "»\n");
    }
}
// Lo que ve el jugador, desde el getName de la pieza: nombre propio, y artículo
// si es una palabra sola de su lista. Dos pasadas, porque el enganche corre en
// cada clase de la herencia.
local lista = ["Alms", "Scales", "Honor", "Faith", "Zweihander", "Triturus", "Steel Countenance", "Treefrog", "Rapture"];
foreach (caso in [
    ["Alms", "La Limosna"], ["Scales", "Las Escamas"], ["Honor", "El Honor"], ["Faith", "La Fe"], ["Rapture", "El Éxtasis"],
    ["Zweihander", "Zweihander"], ["Triturus", "Triturus"], ["Steel Countenance", "Semblante de Acero"],
    ["Monumental Honor", "Honor Monumental"], ["Hans's Treefrog", "Rana Arborícola de Hans"],
    ["Heinrich von Falk's Alms", "Limosna de Heinrich von Falk"], ["Sin par", "Sin Par"], ["", ""]
]) {
    local r = ::BattleBrothersEs.nombrePropio(::Rosetta._(caso[0]), caso[0], lista);
    local otra = ::BattleBrothersEs.nombrePropio(r, caso[0], lista);
    if (r == caso[1] && otra == r) continue;
    fallos++;
    print("  FALLO en la pieza \"" + caso[0] + "\": «" + r + "» y «" + otra + "», y tenía que ser «" + caso[1] + "»\n");
}
// El texto de la ambición en la barra del mapa: con contador o estado, la regla
// de los contratos («Destroy <x>») se lo quedaba a medias (batería del 28/12).
foreach (caso in [
    ["Destroy locations controlled by orcs (0/4)", "Destruir lugares controlados por orcos (0/4)"],
    ["End the war between noble houses (Almost Over)", "Terminar la guerra entre casas nobles (Casi terminada)"],
    ["Defeat the Undead Scourge (Winning Slightly)", "Derrotar la Plaga de no muertos (Ganando ligeramente)"],
    ["(No Ambition)", ::Rosetta._("(No Ambition)")],
    ["Some unknown text (x)", "Some unknown text (x)"]
]) {
    local r = ::BattleBrothersEs.ambicion(caso[0]);
    if (r == caso[1]) continue;
    fallos++;
    print("  FALLO en la ambición \"" + caso[0] + "\": «" + r + "», y tenía que ser «" + caso[1] + "»\n");
}
print("FALLOS: " + fallos + "\n");
