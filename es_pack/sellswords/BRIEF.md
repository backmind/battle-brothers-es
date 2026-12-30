# Traducir un lote de Sellswords

Instrucciones para quien traduzca un lote de `es_pack/sellswords/lotes/`, sea una persona o un modelo por la API. El lote es un trozo del corpus `es_pack/corpus/mod_sellswords_es.nut` con los pares pendientes de unos cuantos ficheros de Sellswords, y se devuelve al corpus con `lotes.py --mod sellswords fusionar`, que lo rechaza entero si algo está mal.

Sellswords Updated (SSU) es un submod de Legends para Battle Brothers, continuación del Sellswords de Chiru. Rehace el equilibrio y los tooltips de Legends y añade compañías de mercenarios rivales que recorren el mapa, dos orígenes (Dríada y Sellswords), lugares y armas legendarias, objetos con nombre, muchas ventajas nuevas, enemigos nuevos (goblins y orcos de élite, dríadas del bosque, no muertos antiguos), secuencias (pociones de mutación de anatomista) y flechas y virotes especiales. Todo lo que no es suyo viene de Legends o del juego base, ya traducidos: tiene que sonar al mismo juego.

## Qué recibes y qué entregas

Recibes el texto de `NNNN.nut` y devuelves ese mismo texto entero, con tus cambios y nada más, dentro de un único bloque de código. No quites ni reordenes comentarios ni bloques.

La cabecera trae el número de lote, la versión de Sellswords y, bajo `// GLOSARIO:`, los términos que aparecen en el lote con la traducción fijada. Cada par lleva encima su `// FILE:` (el fichero de Sellswords del que sale) y su `// context:` (la ruta de código que lo usa: `m.Name` es un nombre, `Options.Text` un botón de evento, `m.Description` una descripción, `::Const.Strings.XNames` una lista de nombres). Si el texto se parece a uno del juego base, el par lleva además `// base: en="..." es="..."` con el texto del base y su traducción: parte de ella y cambia solo lo que cambió el inglés.

Con cada par puedes hacer cuatro cosas, y nada más:

1. **Rellenar `es`.**
2. **Convertir una pista del extractor en patrón.** Si el `en` lleva expresiones de código entre `<...>` (`<this.m.Name> attacks`), reescríbelo como `mode = "pattern"` con capturas válidas (`<name:str> attacks`, y en el `es` solo `<name>`). Es el único caso en que el `en` cambia.
3. **Marcar una cadena interna.** Si el texto no se muestra nunca (un identificador, una clave, un mensaje de depuración, un nombre de `::Const.World.Spawn.X.Name` escrito como identificador, del tipo `MercenariesHIGH`), sustituye el bloque entero por una línea `    // en = "<el en tal cual>"  // motivo`, con el motivo detrás, en la misma línea.
4. **Dejar una duda.** Si no lo tienes claro (dos sentidos posibles, un término que el glosario da como `(pendiente)`, un posible guiño), deja `es = ""` y añade dentro del bloque, antes del `en`, una línea `        // DUDA: ...` que diga qué dudas. Mejor una duda anotada que una traducción adivinada.

## Criterio

- Traduce con el inglés delante y el contexto a la vista. Un texto de botón no se traduce igual que una descripción.
- Los términos del glosario de la cabecera se usan tal cual, sin sinónimos, también cuando aparecen dentro de una descripción («Grants Pathfinder to allies» lleva «Rastreador»). Si un término aparece como `(pendiente)`, deja una duda.
- En textos de interfaz (botones, nombres, etiquetas), longitud parecida a la del inglés: el hueco es el mismo.
- Respeta el registro del personaje que habla. La voz del corpus es de español neutro: tuteo y «ustedes», nunca «vosotros». Se conserva la crudeza del original sin rebajarla.
- Los nombres de pila, los topónimos inventados y las palabras extranjeras puestas a propósito (Kriegsgeist, Yggdrasil, Yaksha, Hashshashin, Mulathamin, Furinkazan) se dejan como están. Lo que tiene significado transparente en inglés se traduce: epítetos («the Pious», «el Piadoso»), lugares descriptivos, nombres de objetos.
- Las listas de nombres (`::Const.Strings.*Names`) son nombres propios: se dejan tal cual salvo que sean transparentes (un apodo, un título). Las de títulos (`*Titles`) se traducen en masculino y con el artículo en minúscula («the Brave», «el Valiente»); el pack los pasa a femenino cuando hace falta.
- El inglés de SSU trae erratas (Portabal, Trianed, Unpredictible, Etheral, Absorbant, seperate). Traduce lo que quiso decir; el `en` no se toca.
- Las descripciones de ventajas y efectos son mecánica: cifras, porcentajes y nombres de estados exactos. Ni redondees ni resumas. Si el inglés usa `[color=...]` o `%positive%`, cópialos igual.

## Vocabulario de mecánica

Lo que el juego base y Legends ya fijaron y el glosario automático no recoge, porque el juego lo escribe casi siempre en minúscula o dentro de frases:

| Inglés | Español |
|---|---|
| Hitpoints | Puntos de vida |
| Action Points (AP) | Puntos de acción (PA) |
| Fatigue, Maximum Fatigue | Fatiga, Fatiga máxima |
| Fatigue Recovery | recuperación de Fatiga |
| Melee Skill, Ranged Skill | Habilidad cuerpo a cuerpo, Habilidad a distancia |
| Melee Defense, Ranged Defense | Defensa cuerpo a cuerpo, Defensa a distancia |
| Resolve, Initiative | Resolución, Iniciativa |
| Armor penetration | penetración de armadura |
| Morale; Wavering, Breaking, Fleeing | moral; Vacilante, Viniéndose abajo, Huyendo |
| morale check | prueba de moral |
| free attack; attack of opportunity | ataque gratuito; ataque de oportunidad (Legends los distingue) |
| Staggered, Dazed, Stunned, Distracted | Tambaleante, Atontado, Aturdido, Distraído |
| Bleeding | Sangrando (efecto); sangrado |
| Zone of Control | Zona de Control |
| injury, injury threshold | lesión, umbral de lesiones |
| chance to hit | probabilidad de acertar |
| main hand, off hand | mano principal, mano secundaria |
| Shieldwall, Spearwall, Riposte, Fortify | Muro de escudos, Muro de lanzas, Contraataque, Fortificar |
| Footwork, Rotation, Sprint, Recover | Juego de pies, Rotación, Carrera, Recuperarse |
| Pathfinder, Underdog, Backstabber, Student | Rastreador, Desvalido, Oportunista, Estudiante |
| Double Grip, Duelist | Agarre a dos manos, Duelista |
| Mastery (Axe Mastery) | Dominio (Dominio del Hacha) |
| Crowns | coronas |
| Renown | renombre |
| sellsword, mercenary | mercenario |
| company | compañía |
| brother, bro | hermano |
| retinue | séquito |
| contract | contrato |
| origin | origen |
| camp | campamento |
| perk | ventaja |
| perk point, perk tree | punto de ventaja, árbol de ventajas |
| talent (estrellas de atributo) | talento |
| skill | habilidad |
| Favoured Enemy | Enemigo predilecto |
| anatomist | anatomista |
| Sequence (poción de mutación de SSU) | Secuencia |
| strain (variedad de una secuencia) | cepa |
| Heart of the Forest (cargas de las dríadas) | Corazón del bosque |
| charge (de un objeto o habilidad) | carga |
| Dryad | dríada (invariable en aposición: «Arquero dríada») |
| Greenwood | del bosque verde |
| tipped arrows / bolts | flechas / virotes especiales |
| Named (arma o armadura) | de renombre |
| Legendary (lugar, arma) | legendario |
| Encumbrance | Sobrecarga |

**«perk» es «ventaja»**, nunca «habilidad», «talento», «pericia» ni «beneficio»: «habilidad» es «skill» y «talento» son las estrellas de atributo. En los tooltips de SSU conviven los tres.

## Género

Sellswords hereda los tokens de pronombre de Legends: `%they%`, `%their%`, `%person_dude%` y familia. Omite los que en castellano no hacen falta («%their% sword» es «su espada»; la fusión permite quitarlos) y, donde el castellano concuerde con el género del personaje, usa los tokens castellanos que el pack añade a la tabla de Legends (sin género, el juego pone el masculino):

| Token | Hombre | Mujer | Ejemplo |
|---|---|---|---|
| `%o%` | o | a | `cansad%o%` |
| `%el%` | él | ella | `con %el%` |
| `%lo%`, `%Lo%` | lo | la | `%lo% mira` |
| `%un%`, `%Un%` | un | una | `%un% mercenari%o%` |
| `%hombre%`, `%Hombre%` | hombre | mujer | `%un% %hombre%` |
| `%art%`, `%Art%` | el | la | `%art% flagelante` |
| `%del%`, `%Del%` | del | de la | `las manos %del% erudit%o%` |
| `%al%`, `%Al%` | al | a la | `mira %al% erudit%o%` |
| `%ese%`, `%Ese%` | ese | esa | `%ese% %hombre%` |
| `%pareja%`, `%Pareja%` | esposa | esposo | «%their% %partner% died»: `su %pareja% murió` |
| `%vizconde%`, `%Vizconde%` | vizconde | vizcondesa | «A %viscount%»: `%Un% %vizconde%` |

El visir que te contrata puede ser mujer: va con los tokens del empleador («%art_employer% visir», «%del_employer% visir») si el inglés del par lleva alguno suyo.

Solo valen si el inglés del par lleva un token de pronombre del mismo personaje: si el inglés usa `%their_bro%`, el castellano usa `%o_bro%`; si usa `%their%`, `%o%`. No hay `%El%`. La fusión rechaza cualquier otro token que no esté en el inglés. Los tokens con verbo (`%they're%`, `%they are%`) se quitan siempre: el castellano conjuga y omite el sujeto.

Si el personaje no tiene tokens de género en el inglés del par, redacta sin concordancia marcada, o en masculino si la fuente lo fija. Las dríadas de SSU no tienen género fijo: sus cargos van en masculino con «dríada» en aposición («Arquero dríada», «Chamán dríada»).

## Patrones

La guía de capturas y tipos es la de hackflow (AGENTS_TRANSLATING.md de Rosetta). En resumen, los tipos del `en` son `int` (entero con signo), `val` (número con signo, miles, decimales y `%` opcional: se come el `%`, así que `<x:val>%` no casa nunca), `word` (una palabra), `str` (texto libre), `line` (hasta el salto de línea), `tag` (una etiqueta de apertura como `[color=...]`), `img`, y `int_tag`, `val_tag` y `str_tag` (el valor envuelto en su etiqueta de color, `[color=...]10[/color]`). En el `es` va solo `<nombre>`, o `<nombre:t>` si el hueco es un texto que también hay que traducir (un nombre de ventaja, un estado). El runtime añade dos límites que la fusión comprueba: no puede haber dos capturas `str` pegadas en el `en`, y toda captura del `es` tiene que existir en el `en`. Si no ves cómo convertir una pista en un patrón válido, deja una duda.

## Sutilezas ya verificadas

- **Enclíticos, por sus dos lados.** Lleva tilde si queda esdrújula o sobresdrújula (*ignóralo*, *míralo*, *cuéntamelo*) y no la lleva si queda llana (*dime*, *hazlo*, *vete*, *dilo*, *dame*).
- **Formas con dos análisis.** Antes de corregir una forma, mira qué la rige: *jactase* es subjuntivo legítimo («si él se jactase»), pero tras preposición va el infinitivo («terminó de jactarse»).
- **Anglicismos.** *Apparently* abriendo oración es «por lo visto» o «al parecer»; *aparentemente* solo traduce *seemingly*. *Assume* es «suponer». *Eventually* es «al final», no «eventualmente». *Ignorar* en el sentido de no hacer caso se queda, salvo donde se confunda con desconocer.
- **Ortografía y estilo.** Mandan las normas de «Estilo» en [CONTRIBUTING.md](../../CONTRIBUTING.md): citas con «», “” y ‘’, nunca con comillas rectas aunque el inglés las use; el punto, detrás de la comilla de cierre; cargos en minúscula y sobrenombres con mayúscula en todas sus palabras («el Que no Muere»); «2000» sin punto, «50%» pegado, y los incisos entre comas o paréntesis, nunca con rayas.
- **Lo que no esté en esta guía** se dice como en Legends (tabla de `es_pack/legends/BRIEF.md`): *knockback* es «empujones», *Lance* es «Lanzón» suelta y «lanza» en los compuestos, *Reaver* es «Asaltante».

## Cadenas internas y casos especiales

- El extractor mete en el corpus unas cien cadenas que el juego no muestra: flags, ids, rutas de icono, claves de secuencia (`"orc"`, `"wurm"`, `"undead"`), ids de pantalla y trozos sueltos de una concatenación («s», « and »). Márcalas como cadena interna con su motivo.
- Los valores de las listas de ajustes de MSU («Enabled», «Enabled until destroyed», «Disabled» y los nombres de ventaja de «Sellsword Scenario Perk») los compara el código en inglés: márcalos como cadena interna. Sus nombres y descripciones sí se traducen.
- Algunas descripciones usan `format()` con `%%`. En partida ese `%%` sale como `%`, así que el patrón tiene que llevar un solo `%`.
- Desde la 9.0, casi todo el texto vive en `mod_sellswords\strings.nut` y lleva huecos numerados (`{1}`, `{2}`) que rellena `::SSU.text`. El enganche del pack traduce la plantilla antes de rellenarla: el par es un literal, sin `mode` ni capturas, y cada `{n}` se copia igual. Pueden cambiar de orden en la frase, nunca faltar ni inventarse. En los textos de evento, `{1}` no es una llave de variantes.
- Las ventajas de esgrima del origen del viejo maestro espadachín conservan su nombre alemán, Zornhau y Ablauffen, como «Meisterhau» en Reforged.
- Los textos que SSU monta pegando trozos (las descripciones de «Favoured Enemy» con su cola común, el temporizador de la arena) los resuelve el enganche del pack: traduce cada trozo por separado tal como viene.

## Lo que todavía no cubre el corpus

- Los ficheros `.js` de SSU son extensiones del editor de trasfondos (breditor), que el pack no traduce.
- Cinco ventajas Spec* y Muscularity pasan por sustituciones en tiempo de ejecución; el enganche del pack las cubre aparte.
- Algunos nombres que comparte con Legends (nombres propios como «Faith» o «Talon», o «The Guardian») ya los traduce el par de Legends, porque la tabla es una por idioma; no se pueden traducir distinto aquí.
