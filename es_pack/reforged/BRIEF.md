# Traducir un lote de Reforged

Instrucciones para quien traduzca un lote de `es_pack/reforged/lotes/`, sea una persona o un modelo por la API. El lote es un trozo del corpus `es_pack/corpus/mod_reforged_es.nut` con los pares pendientes de unos cuantos ficheros de Reforged, y se devuelve al corpus con `lotes.py --mod reforged fusionar`, que lo rechaza entero si algo está mal.

Reforged es un mod grande de Battle-Modders para Battle Brothers que rehace el combate: árboles de ventajas dinámicos, armas híbridas, el alcance de las armas cuerpo a cuerpo, enemigos nuevos (los draugr de los túmulos) y unas descripciones de ventajas y efectos muy detalladas. No funciona con Legends: si un texto suena a Legends, tradúcelo igualmente según este documento.

## Qué recibes y qué entregas

Recibes el texto de `NNNN.nut` y devuelves ese mismo texto entero, con tus cambios y nada más, dentro de un único bloque de código. No quites ni reordenes comentarios ni bloques.

La cabecera trae el número de lote, la versión de Reforged y, bajo `// GLOSARIO:`, los términos que aparecen en el lote con la traducción fijada. Cada par lleva encima su `// FILE:` (el fichero de Reforged del que sale) y su `// context:` (la ruta de código que lo usa: `m.Name` es un nombre, `m.Description` una descripción, `::UPD.getDescription().Fluff` la frase de ambiente de una ventaja, `.Effects.Description` una línea de su efecto, `Options.Text` un botón de evento). Si el texto se parece a uno del juego base, el par lleva además `// base: en="..." es="..."` con el texto del base y su traducción: úsala para sonar al mismo juego.

Con cada par puedes hacer cuatro cosas, y nada más:

1. **Rellenar `es`.**
2. **Convertir una pista del extractor en patrón.** Si el `en` lleva expresiones de código entre `<...>`, reescríbelo como `mode = "pattern"` con capturas válidas, y en el `es` usa solo el nombre de la captura. Es el único caso en que el `en` cambia, y solo cambian los huecos: el texto literal que los rodea se queda igual. Ver «Patrones».
3. **Marcar una cadena interna.** Si el texto no se muestra nunca (un identificador, una clave, un mensaje de registro o de depuración), sustituye el bloque entero por una línea `    // en = "<el en tal cual>"  // motivo`, con el motivo detrás, en la misma línea.
4. **Dejar una duda.** Si no lo tienes claro (dos sentidos posibles, un término que el glosario da como `(pendiente)`, una pista que no sabes convertir), deja `es = ""` y añade dentro del bloque, antes del `en`, una línea `        // DUDA: ...` que diga qué dudas. Mejor una duda anotada que una traducción adivinada.

## Los enlaces de Reforged: `[texto|Clave]`

Reforged escribe dentro del texto enlaces a descripciones emergentes con la sintaxis `[texto visible|Clave]`: `[Resolve|Concept.Bravery]`, `[turn|Concept.Turn]`, `[$ $|Perk+perk_nimble]`, `[$ $|Skill+stunned_effect]`. El juego los convierte en una palabra subrayada que abre otra descripción. Reglas:

- **Traduce solo el texto visible, a la izquierda de la barra. La clave, a la derecha, se copia letra a letra**: `[Resolve|Concept.Bravery]` es `[Resolución|Concept.Bravery]`, `[morale checks|Concept.Morale]` es `[pruebas de moral|Concept.Morale]`.
- **`[$ $|...]` se copia entero, sin tocar nada**: el juego pone ahí el nombre ya traducido de la ventaja, habilidad u objeto enlazado. Concuerda con él lo que lo rodea («la ventaja [$ $|Perk+perk_nimble]», «el efecto [$ $|Skill+dazed_effect]»).
- El texto visible concuerda con la frase castellana: número, género y mayúsculas como pida el castellano («gana 1 [punto de acción|Concept.ActionPoints]», «durante tu [turno|Concept.Turn]»). Puedes mover el enlace dentro de la frase y meter dentro o dejar fuera las palabras vecinas que haga falta, pero cada enlace del inglés tiene que estar en el castellano con la misma clave, y no puedes inventar enlaces.
- La barra de un enlace no es una barra de variante: no lleva espacios. Las variantes `{a | b}` siguen las reglas de CONTRIBUTING.

La fusión rechaza el lote si una clave cambia, falta o sobra, o si un `[$ $|...]` no está igual.

## Patrones

La guía de capturas y tipos es la de hackflow: [AGENTS_TRANSLATING.md](https://github.com/Suor/battle-brothers-rosetta/blob/master/AGENTS_TRANSLATING.md). En resumen, los tipos son `int` (entero con signo), `val` (número con decimales o `%`), `str` (texto sin corchetes), `word`, `line`, `tag` (una etiqueta `[...]`), `img`, y `int_tag`, `val_tag`, `str_tag` (el valor envuelto en una etiqueta de apertura y su cierre, como `[color=#135213]+15[/color]`).

En Reforged casi todas las pistas son valores con color de MSU: `<::MSU.Text.colorPositive(20%)>`, `<::MSU.Text.colorNegative(...)>`, `<::MSU.Text.colorizeValue(...)>`. En el juego llegan como `[color=...]20%[/color]`, así que se capturan con `val_tag` si lo de dentro es un número o porcentaje, y con `str_tag` si es una palabra («half»). Ejemplo:

```squirrel
    {
        mode = "pattern"
        en = "Gain a stacking <pct:val_tag> chance that an enemy requires two successful rolls to hit you."
        es = "Obtén una probabilidad acumulable de <pct> de que un enemigo necesite dos tiradas con éxito para acertarte."
    }
```

Una expresión de código sin color (`<this.m.Stacks>`, `<actor.getName()>`) se captura con `int`, `val` o `str` según lo que sea. El runtime añade dos límites que la fusión comprueba: no puede haber dos capturas `str` pegadas en el `en`, y toda captura del `es` tiene que existir en el `en`. Una captura `str` no atraviesa corchetes, así que no puede tragarse un enlace `[texto|Clave]`. Si no ves cómo convertir una pista en un patrón válido, deja una duda.

## Las descripciones de ventajas

Cada ventaja se describe con varias piezas que el juego monta en un solo texto: la frase de ambiente (`Fluff`), el requisito (`Requirement`, como «Flail»), las líneas de efecto (`Effects.Description`, que el juego pone con viñeta bajo «Pasiva:» o «Activa:») y una nota final (`Footer`). Traduces cada pieza por separado. No añadas viñetas, cabeceras ni saltos de línea que el inglés no tenga: los pone el juego.

- La frase de ambiente es breve y con tono, a menudo una exclamación: tradúcela con la misma intención, no palabra por palabra.
- Las líneas de efecto son reglas de juego: precisas, en presente y en segunda persona («Ganas», «Tus ataques»), con el vocabulario de la tabla de abajo. No cambies ninguna cifra.
- «until your next turn» es «hasta tu siguiente turno»; «during your turn», «durante tu turno»; «per stack», «por acumulación»; «stacks multiplicatively», «se acumula de forma multiplicativa».

## Criterio

- Traduce con el inglés delante y el contexto a la vista. Un texto de botón no se traduce igual que una descripción.
- Los términos del glosario de la cabecera se usan tal cual, sin sinónimos. Si un término aparece como `(pendiente)`, deja una duda.
- En textos de interfaz (botones, nombres, etiquetas), longitud parecida a la del inglés: el hueco es el mismo.
- Respeta el registro del personaje que habla. La voz del corpus es de español neutro: tuteo y «ustedes», nunca «vosotros». Se conserva la crudeza del original sin rebajarla.
- Los nombres de pila y los topónimos inventados se dejan como están. Lo que tiene significado transparente en inglés se traduce.
- Reforged no tiene tokens de género: un personaje sin género fijado se nombra sin concordancia marcada, o en masculino si el juego lo trata así («he» en el inglés).
- Los avisos de incompatibilidad con otros mods y los ajustes de MSU sí se ven en el juego: se traducen, sin tocar los nombres de mod.

## Vocabulario de mecánica

Lo que fijaron la traducción del juego base y la de Legends, más lo propio de Reforged:

| Inglés | Español |
|---|---|
| Hitpoints | Puntos de vida |
| Action Points (AP) | Puntos de acción (PA) |
| Fatigue | Fatiga |
| Maximum Fatigue | Fatiga máxima |
| Fatigue Recovery | recuperación de Fatiga |
| Resolve | Resolución |
| Initiative | Iniciativa |
| Melee Skill, Ranged Skill | Habilidad cuerpo a cuerpo, Habilidad a distancia |
| Melee Defense, Ranged Defense | Defensa cuerpo a cuerpo, Defensa a distancia |
| Armor, armor penetration | armadura, penetración de armadura |
| Damage | daño |
| chance to hit, hitchance | probabilidad de acertar |
| Morale, morale check | moral, prueba de moral |
| Zone of Control | Zona de Control |
| free attack, attack of opportunity | ataque de oportunidad (así lo dice el base) |
| Reach (alcance cuerpo a cuerpo de un arma) | Envergadura |
| Reach Advantage, Reach Disadvantage | Superioridad de envergadura, Inferioridad de envergadura |
| Range (distancia en casillas) | alcance |
| Poise | Aplomo |
| Rattle, Rattled | Zarandear, Zarandeado |
| turn, round | turno, ronda |
| Wait | Esperar |
| status effect | efecto de estado |
| injury, temporary injury, permanent injury | lesión, lesión temporal, lesión permanente |
| Injury Threshold | umbral de lesiones |
| stack (de un efecto) | acumulación |
| perk | ventaja |
| perk point | punto de ventaja |
| perk tree | árbol de ventajas |
| perk group | grupo de ventajas |
| perk tier | nivel de ventaja |
| talent (estrellas de atributo) | talento |
| skill | habilidad |
| trait | rasgo |
| attribute, base attribute, current attribute | atributo, atributo base, atributo actual |
| mainhand, offhand | mano principal, mano secundaria |
| one-handed, two-handed | a una mano, a dos manos |
| hybrid weapon | arma híbrida |
| polearm | arma de asta |
| bag slots | huecos de bolsa |
| Area of Effect | área de efecto |
| Experience, level | experiencia, nivel |
| Renown, Crowns | renombre, coronas |
| sellsword, mercenary | mercenario |
| company, brother | compañía, hermano |
| contract | contrato |
| Ammunition, Medicine, Tools | munición, medicina, herramientas |

**"perk" es "ventaja"**, nunca "habilidad", "talento", "pericia" ni "beneficio": "habilidad" es "skill" y "talento" son las estrellas de atributo. En Reforged los tres conviven en el mismo tooltip.

## Sutilezas ya verificadas

- **Enclíticos, por sus dos lados.** Lleva tilde si queda esdrújula o sobresdrújula (*ignóralo*, *cuéntamelo*) y no la lleva si queda llana (*dime*, *hazlo*, *dilo*).
- **Formas con dos análisis.** Antes de corregir una forma, mira qué la rige: *jactase* es subjuntivo legítimo, pero tras preposición va el infinitivo («terminó de jactarse»).
- **Anglicismos.** *Apparently* abriendo oración es «por lo visto» o «al parecer». *Assume* es «suponer». *Eventually* es «al final», no «eventualmente». *Effectively* es «en la práctica», no «efectivamente».
- **Ortografía y estilo.** Mandan las normas de «Estilo» en [CONTRIBUTING.md](../../CONTRIBUTING.md): citas con «», “” y ‘’, nunca con comillas rectas aunque el inglés las use; el punto, detrás de la comilla de cierre; cargos en minúscula y sobrenombres con mayúscula en todas sus palabras; «2000» sin punto, «50%» pegado, y los incisos entre comas o paréntesis, nunca con rayas.
- **Lo que no esté en esta guía** se dice como en el juego base: *knockback* es «empujones» y el verbo *knock back*, «hacer retroceder».
