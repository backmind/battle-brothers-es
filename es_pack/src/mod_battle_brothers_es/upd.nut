// Enganche con Unified Perk Descriptions (UPD). Lo incluye el preload desde su
// cola: después de UPD y de Rosetta, que envuelve ::UPD.getDescription para
// traducir cada trozo antes de componer, y antes de Reforged, que compone sus
// descripciones al cargar.
//
// Las cabeceras ("Requires:", "Passive:"...) las pone UPD al componer leyendo
// este array en cada llamada.
::UPD.Strings.HeaderString = ["Requiere", "Pasiva", "Activa", "Efecto único"];

// UPD compone las descripciones de sus ventajas vanilla en su propia cola,
// antes de que exista el envoltorio de Rosetta, así que salen en inglés.
// Volver a incluir el fichero las compone otra vez, ya por el envoltorio y con
// las cabeceras de arriba, y las vuelve a guardar con setDescription. Reforged
// sustituye después 40 de ellas por las suyas; las otras se quedan estas.
::include("upd/vanilla_perk_descriptions");
