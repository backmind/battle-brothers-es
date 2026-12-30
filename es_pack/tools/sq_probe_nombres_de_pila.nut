// Probe of the first names that coincide with a piece of a named weapon.
//
// Grim, Violent and Cord are character names in Legends and also pieces of
// item_names.nut ("Grim Sword", "Violent Axe", "Sir Donatus's Cord"). Rosetta
// translates by global literal, so a standalone pair called a brother "de mal
// gesto" ("grim-faced"). With the real runtime and the packs of the zip, it
// checks that the standalone name stays and that inside the weapon name it is
// translated. It also covers the famed item names that the game builds on the
// fly (piezas.nut).
//
// Usage (run by test_build_dist.py):
//   ROSETTA_DIR=<repo root> STDLIB_DIR=<unzipped stdlib>
//   SONDA_PACKS=<base_es.nut;ids_es.nut;claves.nut;the pack of each mod>
//   SONDA_ORDEN=<ordenaReglas from the preload> SONDA_MEMO=<piezas.nut and translate()
//   from the preload> sq.exe <this probe>
// At the end it prints "FALLOS: <n>".

dofile(getenv("ROSETTA_DIR") + "/es_pack/tools/sq_bootstrap.nut", true);

local packs = split(getenv("SONDA_PACKS"), ";");
foreach (p in packs) dofile(p, true);
dofile(getenv("SONDA_ORDEN"), true);
dofile(getenv("SONDA_MEMO"), true);
::BattleBrothersEs.ordenaReglas();
::Rosetta.activate("es");

local fallos = 0;
foreach (caso in [
    // Standalone: the first name.
    ["Grim", "Grim"],
    ["Violent", "Violent"],
    ["Cord", "Cord"],
    ["Amira", "Amira"],
    ["Dahab", "Dahab"],
    // Inside the weapon name.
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
    // The owner has the same name as the piece.
    ["Grim's Sword", "Espada recta de Grim"],
    ["Cord's Cord", "Cuerda de Cord"],
    // The other prefixes still go by their rule.
    ["Famed Sword", "Espada Recta de Renombre"],
    // Seen in play on 28 Dec, in English or half translated.
    ["Lethal Crescent", "Creciente Letal"],
    ["Well-crafted Beak", "Pico de Cuervo de Buena Hechura"],
    ["Bleak Wolf's Treefrog", "Rana Arborícola del Lobo Sombrío"],
    ["El Barón Ladrón's Rampart", "Parapeto del Barón Ladrón"],
    // Article, plural, suffix, and the rules that took the name and left it
    // half translated.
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
    // What is not a piece stays the same.
    ["Hans the Quick", "Hans the Quick"],
    ["Old Annika", "Vieja Annika"],
    ["Hans's Bag", "Bolsa de Hans"]
]) {
    // The two routes: "_" is the one for item names and does not go through the
    // preload.
    foreach (via, r in {_ = ::Rosetta._(caso[0]), translate = ::Rosetta.translate(caso[0])}) {
        if (r == caso[1]) continue;
        fallos++;
        print("  FALLO por " + via + " \"" + caso[0] + "\": «" + r + "», y tenía que ser «" + caso[1] + "»\n");
    }
}
// What the player sees, from the item's getName: a proper name, and with an
// article if it is a single word from its list. Two passes, because the hook
// runs in each class of the inheritance.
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
// The text of the ambition in the map bar: with a counter or a status, the
// contracts rule ("Destroy <x>") took it and left it half translated (battery
// of 28 Dec).
foreach (caso in [
    ["Destroy locations controlled by orcs (0/4)", "Destruir lugares controlados por orcos (0/4)"],
    ["End the war between noble houses (Almost Over)", "Terminar la guerra entre casas nobles (Casi terminada)"],
    ["Defeat the Undead Scourge (Winning Slightly)", "Derrotar la Plaga de no muertos (Ganando ligeramente)"],
    ["(No Ambition)", ::Rosetta._("(No Ambition)")],
    ["Some unknown text (x)", "Some unknown text (x)"]
]) {
    local r = ::Rosetta._(caso[0]);
    if (r == caso[1]) continue;
    fallos++;
    print("  FALLO en la ambición \"" + caso[0] + "\": «" + r + "», y tenía que ser «" + caso[1] + "»\n");
}
print("FALLOS: " + fallos + "\n");
