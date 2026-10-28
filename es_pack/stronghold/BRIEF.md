# Traducir un lote de Stronghold

Instrucciones para quien traduzca un lote de `es_pack/stronghold/lotes/`, sea una persona o un modelo por la API. El lote es un trozo del corpus `es_pack/corpus/mod_stronghold_es.nut` con los pares pendientes de unos cuantos ficheros de Stronghold, y se devuelve al corpus con `lotes.py --mod stronghold fusionar`, que lo rechaza entero si algo está mal.

Stronghold es un mod de TaroEld para Battle Brothers: la compañía funda su propia base (de campamento a castillo), levanta edificios, contrata guardias y defiende la base de ataques. Funciona con el juego base y con Legends.

## Qué recibes y qué entregas

Recibes el texto de `NNNN.nut` y devuelves ese mismo texto entero, con tus cambios y nada más, dentro de un único bloque de código. No quites ni reordenes comentarios ni bloques.

La cabecera trae el número de lote, la versión de Stronghold y, bajo `// GLOSARIO:`, los términos que aparecen en el lote con la traducción fijada. Cada par lleva encima su `// FILE:` (el fichero de Stronghold del que sale) y su `// context:` (la ruta de código que lo usa: `m.Name` es un nombre, `Options.Text` un botón de evento, `m.Description` una descripción). Si el texto se parece a uno del juego base, el par lleva además `// base: en="..." es="..."` con el texto del base y su traducción: úsala para sonar al mismo juego.

Con cada par puedes hacer cuatro cosas, y nada más:

1. **Rellenar `es`.**
2. **Convertir una pista del extractor en patrón.** Si el `en` lleva expresiones de código entre `<...>` (`<this.m.Name> attacks`), reescríbelo como `mode = "pattern"` con capturas válidas (`<name:str> attacks`, y en el `es` solo `<name>`). Es el único caso en que el `en` cambia.
3. **Marcar una cadena interna.** Si el texto no se muestra nunca (un identificador, una clave, un mensaje de depuración), sustituye el bloque entero por una línea `    // en = "<el en tal cual>"  // motivo`, con el motivo detrás, en la misma línea.
4. **Dejar una duda.** Si no lo tienes claro (dos sentidos posibles, un término que el glosario da como `(pendiente)`), deja `es = ""` y añade dentro del bloque, antes del `en`, una línea `        // DUDA: ...` que diga qué dudas. Mejor una duda anotada que una traducción adivinada.

## Criterio

- Traduce con el inglés delante y el contexto a la vista. Un texto de botón no se traduce igual que una descripción.
- Los términos del glosario de la cabecera se usan tal cual, sin sinónimos. Si un término aparece como `(pendiente)`, deja una duda.
- En textos de interfaz (botones, nombres, etiquetas), longitud parecida a la del inglés: el hueco es el mismo.
- Respeta el registro del personaje que habla. La voz del corpus es de español neutro: tuteo y «ustedes», nunca «vosotros». Se conserva la crudeza del original sin rebajarla.
- Los nombres de pila y los topónimos inventados se dejan como están. Lo que tiene significado transparente en inglés se traduce.
- Stronghold no tiene tokens de género: un personaje sin género fijado se nombra sin concordancia marcada, o en masculino si el juego lo trata así.

## Vocabulario de mecánica

| Inglés | Español |
|---|---|
| Hitpoints | Puntos de vida |
| Crowns | coronas |
| Renown | renombre |
| Morale | moral |
| Resolve | Resolución |
| Initiative | Iniciativa |
| Action Points | Puntos de acción |
| sellsword, mercenary | mercenario |
| company | compañía |
| brother | hermano |
| retinue | séquito |
| contract | contrato |
| camp | campamento |
| Ammunition, Medicine, Tools | munición, medicina, herramientas |
| perk | ventaja |
| skill | habilidad |
| settlement | asentamiento |
| caravan | caravana |
| roster | plantilla |
| stash | alijo |

## Sutilezas ya verificadas

- **Enclíticos, por sus dos lados.** Lleva tilde si queda esdrújula o sobresdrújula (*ignóralo*, *cuéntamelo*) y no la lleva si queda llana (*dime*, *hazlo*, *dilo*).
- **Anglicismos.** *Apparently* abriendo oración es «por lo visto» o «al parecer». *Assume* es «suponer». *Eventually* es «al final», no «eventualmente».
- **Comillas.** Las del texto narrativo van como en el inglés del par; no cambies `\"` por otras.
