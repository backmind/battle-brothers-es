// Enganche con Reforged. Lo incluye el preload desde su cola, solo si Reforged
// está y después de él. El corpus de Reforged se carga antes, en otra cola
// anterior a Reforged, porque Reforged compone sus descripciones al cargar.

// "Reach Advantage" es en el juego base el nombre de una ventaja, que
// base_es.nut traduce «Ventaja del alcance». Reforged no la da a nadie (se la
// quita hasta al verdugo) y usa esas mismas palabras para un concepto de su
// mecánica de envergadura, con su propia descripción emergente. Con Reforged
// cargado, la cadena suelta es el concepto. Rosetta guarda los pares sin
// patrón en strs, por su `en`, y el último que se carga manda.
::Rosetta.maps.es.strs["Reach Advantage"] <- "Superioridad de envergadura";
