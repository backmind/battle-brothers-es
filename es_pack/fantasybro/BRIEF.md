# Traducir un lote de Fantasy Brothers

Instrucciones para quien traduzca un lote de `es_pack/fantasybro/lotes/`, sea una persona o un modelo por la API. El lote es un trozo del corpus `es_pack/corpus/mod_fantasybro_es.nut` con los pares pendientes de unos cuantos ficheros de Fantasy Brothers, y se devuelve al corpus con `lotes.py --mod fantasybro fusionar`, que lo rechaza entero si algo está mal.

Fantasy Brothers es un mod de cocowing para Battle Brothers que añade fantasía al juego: un pueblo neutral nuevo en el mapa (Fantasy Town, con mercado de ladrones, arena y puerto), mazmorras legendarias, más de cien enemigos nuevos (dragones, elfos, liches, djinn, limos, ogros, vampiros), razas jugables (elfos, orcos, goblins, enanos, hombres lagarto, no muertos), libros de habilidades que enseñan a cada hermano una habilidad especial única, caballos, armas orientales y objetos cosméticos. Funciona con el juego base y con Legends; el mismo corpus vale para los dos.

El autor es coreano y el inglés del mod es suyo: tiene erratas («Eatern», «Trasmog», «chracter») y giros raros («various races and abhuman coexist»). Traduce el sentido evidente a un castellano correcto; no reproduzcas la errata ni el giro. Si el sentido no está claro, deja una duda.

## Qué recibes y qué entregas

Recibes el texto de `NNNN.nut` y devuelves ese mismo texto entero, con tus cambios y nada más, dentro de un único bloque de código. No quites ni reordenes comentarios ni bloques.

La cabecera trae el número de lote, la versión del mod y, bajo `// GLOSARIO:`, los términos que aparecen en el lote con la traducción fijada. Cada par lleva encima su `// FILE:` (el fichero del mod del que sale) y su `// context:` (la ruta de código que lo usa: `m.Name` es un nombre, `Options.Text` un botón de evento, `m.Description` una descripción, `getTooltip` una línea de tooltip). Si el texto se parece a uno del juego base, el par lleva además `// base: en="..." es="..."` con el texto del base y su traducción: úsala para sonar al mismo juego.

Con cada par puedes hacer cuatro cosas, y nada más:

1. **Rellenar `es`.**
2. **Convertir una pista del extractor en patrón.** Si el `en` lleva expresiones de código entre `<...>` (`<this.m.Name> attacks`), reescríbelo como `mode = "pattern"` con capturas válidas (`<name:str> attacks`, y en el `es` solo `<name>`). Es el único caso en que el `en` cambia.
3. **Marcar una cadena interna.** Si el texto no se muestra nunca, sustituye el bloque entero por una línea `    // en = "<el en tal cual>"  // motivo`, con el motivo detrás, en la misma línea. En este mod lo son los identificadores en minúscula con guiones bajos (`sbq27_psteed_skill`, `actives.xx_a`), los nombres de sprite o de fichero, los mensajes de `logInfo` y los colores sueltos (`black`, `grey`).
4. **Dejar una duda.** Si no lo tienes claro (dos sentidos posibles, un término que el glosario da como `(pendiente)`), deja `es = ""` y añade dentro del bloque, antes del `en`, una línea `        // DUDA: ...` que diga qué dudas. Mejor una duda anotada que una traducción adivinada.

## Criterio

- Traduce con el inglés delante y el contexto a la vista. Un texto de botón no se traduce igual que una descripción.
- Los términos del glosario de la cabecera se usan tal cual, sin sinónimos. Si un término aparece como `(pendiente)`, deja una duda.
- En textos de interfaz (botones, nombres, etiquetas), longitud parecida a la del inglés: el hueco es el mismo.
- Respeta el registro del personaje que habla. La voz del corpus es de español neutro: tuteo y «ustedes», nunca «vosotros». Se conserva la crudeza del original sin rebajarla.
- Los nombres de pila, los topónimos inventados y los nombres propios de criaturas de mitología (Jörmungandr, Raksasa, Ahool, Dullahan, Wendigo, Hwarang) se dejan como están. Lo que tiene significado transparente en inglés se traduce: nombres de enemigos («Frost Wolf», «Lobo de escarcha»), lugares descriptivos («Ruined Town», «Pueblo en ruinas»), nombres de objetos.
- Las armas japonesas y coreanas conservan su nombre (katana, nodachi, kusarigama, shuriken, kasa, kasaya); «samurai» se escribe «samurái».
- Las armas que solo llevan los enemigos empiezan por «X » en el original («X Katana»): la X se conserva delante.

## Convenciones de nombres del mod

| Inglés | Español |
|---|---|
| (Named) detrás de un arma | (de renombre) |
| (Disabled) | (desactivado), concordando con el objeto |
| (Reforged Mod) | (mod Reforged) |
| (Caster), (Target) | (lanzador), (objetivo) |
| Skill Book | libro de habilidades |
| Skill Scroll | pergamino de habilidad |
| Fantasy Town | según el glosario de la cabecera |

## Vocabulario de mecánica

Lo que fijó el juego base y que el glosario automático no recoge, porque el juego lo escribe casi siempre en minúscula:

| Inglés | Español |
|---|---|
| Hitpoints | Puntos de vida |
| Crowns | coronas |
| Damage | daño |
| Experience | experiencia |
| Renown | renombre |
| Morale | moral |
| Armor | armadura |
| Resolve | Resolución |
| Initiative | Iniciativa |
| Action Points | Puntos de acción |
| Fatigue, Maximum Fatigue | Fatiga, Fatiga máxima |
| Melee Skill, Ranged Skill | Habilidad cuerpo a cuerpo, Habilidad a distancia |
| Melee Defense, Ranged Defense | Defensa cuerpo a cuerpo, Defensa a distancia |
| Hit chance | probabilidad de acertar |
| turn, round | turno, ronda |
| tile | casilla |
| sellsword, mercenary | mercenario |
| company | compañía |
| brother | hermano |
| background | trasfondo |
| retinue | séquito |
| contract | contrato |
| origin, scenario | origen |
| Ammunition, Medicine, Tools | munición, medicina, herramientas |
| perk | ventaja |
| talent (estrellas de atributo) | talento |
| skill | habilidad |
| trait | rasgo |
| injury | lesión |
| settlement | asentamiento |
| stash | alijo |
| dungeon | mazmorra |
| spell | hechizo |
| One-Handed, Two-Handed | Una mano, Dos manos (como en «Espada, Dos manos») |

**«perk» es «ventaja»**, nunca «habilidad», «talento» ni «beneficio»: «habilidad» es «skill» y «talento» son las estrellas de atributo. Con Legends los tres conviven en el mismo tooltip.

Los nombres de habilidades y efectos del juego base que el mod cita (Riposte, Spearwall, Darkflight, Rotation, Footwork) se escriben como en el base: Contraataque, Muro de lanzas, Vuelo oscuro, Rotación, Juego de pies. Si el glosario de la cabecera trae el término, manda el glosario.

## Género

Fantasy Brothers no usa los tokens de pronombre de Legends: escribe «he», «his» y «him» directamente. Por eso no puedes usar los tokens castellanos de género (`%o%`, `%art%` y familia); la fusión los rechaza porque el juego no los rellenaría.

- Un hermano o un recluta sin género fijado va en masculino, como en el inglés.
- Si el trasfondo o el enemigo es siempre mujer (Female Villager, Elf Female, Amazon, Blade Mistress, Cultist Priestess, las aventureras), redacta en femenino.

## Patrones y marcas

La guía de capturas y tipos es la de hackflow: [AGENTS_TRANSLATING.md](https://github.com/Suor/battle-brothers-rosetta/blob/master/AGENTS_TRANSLATING.md). El runtime añade dos límites que la fusión comprueba: no puede haber dos capturas `str` pegadas en el `en`, y toda captura del `es` tiene que existir en el `en`. Si no ves cómo convertir una pista en un patrón válido, deja una duda.

Los tokens de evento (`%commander%`, `%employer%`, `%companyname%`, `%hedgeknight1%`, `%randombrother%`, `%nam%`, `%job%`, `%hom%`, `%nmy%`) se conservan tal cual; se pueden mover dentro de la frase, nunca quitar ni inventar. Las llaves de variantes (`{a | b}`) conservan el mismo número de opciones y ` | ` con un espacio a cada lado. `[color=...]...[/color]`, `[img]...[/img]` y `\n` se conservan en número y lugar equivalente.

La tabla `Const.Strings.FT` de `mod_xx_string.nut` trae listas largas en una sola cadena (la lista numerada de habilidades del libro, por ejemplo). Tradúcelas enteras, respetando numeración, paréntesis de requisitos («(Melee Skill, Requirements: Melee Weapon)», «(Habilidad cuerpo a cuerpo, Requisitos: arma cuerpo a cuerpo)») y saltos `\n`.

La guía de habilidades (`scripts\mods\skillbook_*.nut`, un mod aparte con su propia ventana) lleva sus rótulos en la tabla `::SkillbookConfig`: son textos de interfaz, cortos. Las claves que solo usa el código (`toggle`, `show`, nombres de tecla) son cadenas internas.

Los fragmentos de descripción de los reclutas de Fantasy Town (`xxfantasytown.nut`, listas `oneG` y `twoG`) se pegan uno detrás de otro en partida: la segunda frase empieza con un espacio, y tiene que seguir empezando con un espacio en castellano.

## Sutilezas ya verificadas

- **Enclíticos, por sus dos lados.** Lleva tilde si queda esdrújula o sobresdrújula (*ignóralo*, *cuéntamelo*) y no la lleva si queda llana (*dime*, *hazlo*, *dilo*).
- **Anglicismos.** *Apparently* abriendo oración es «por lo visto» o «al parecer». *Assume* es «suponer». *Eventually* es «al final», no «eventualmente».
- **Ortografía y estilo.** Mandan las normas de «Estilo» en [CONTRIBUTING.md](../../CONTRIBUTING.md): citas con «», “” y ‘’, nunca con comillas rectas aunque el inglés las use; el punto, detrás de la comilla de cierre; cargos en minúscula y sobrenombres con mayúscula en todas sus palabras («el Que no Muere»); «2000» sin punto, «50%» pegado, y los incisos entre comas o paréntesis, nunca con rayas.
- **Lo que no esté en esta guía** se dice como en el juego base y en Legends (tabla de `es_pack/legends/BRIEF.md`): *knockback* es «empujones», *Warden* de la Vala es «Guardián».
