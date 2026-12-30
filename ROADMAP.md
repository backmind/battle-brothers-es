# Hoja de ruta

Hacia dónde va el pack. El detalle de cada tarea está en las [issues](https://github.com/backmind/battle-brothers-es/issues), agrupadas por [milestone](https://github.com/backmind/battle-brothers-es/milestones); este documento solo marca la dirección.

## Hecho: el juego base y cinco mods

La traducción del juego base y sus expansiones está completa desde la 1.0.0. La numeración salta de la 1.0.1 a la 4.0.0 para continuar la de la traducción anterior en Nexus, que llegó a la 3.0.5.

[Legends](https://github.com/Battle-Brothers-Legends/Legends-public), el mod más grande de Battle Brothers, está traducido desde la 5.0.0, y desde la 5.2.0 en su versión 20.

La 6.0.0 suma otros cuatro: [Reforged](https://www.nexusmods.com/battlebrothers/mods/765) con los mods que necesita, [Stronghold](https://www.nexusmods.com/battlebrothers/mods/324), [Sellswords](https://github.com/EmoUsedHM01/Sellswords-Updated) y [Fantasy Brothers](https://www.nexusmods.com/battlebrothers/mods/473). Todos van en el mismo zip y cada uno se carga solo si está instalado. Las versiones verificadas y las cifras están en el [README](README.md#qué-se-traduce).

## Ahora: mantenerlos

Las versiones 6.x mantienen el base y los mods traducidos: erratas y textos que se cuelan en inglés o no caben en pantalla. Traducir lo que traiga cada parche del juego o cada versión de los mods queda en manos de la comunidad, como cuenta [la guía para colaborar](CONTRIBUTING.md#tomar-el-relevo). Lo pendiente está en las [issues](https://github.com/backmind/battle-brothers-es/issues).

Las versiones de prueba, cuando las haya, se publican como *pre-release* en la página de [releases](https://github.com/backmind/battle-brothers-es/releases), así que el aviso de actualizaciones de MSU no se las ofrece a quien tiene la versión estable; para probar una, hay que bajarla de esa página a mano.

## Rosetta

El pack se apoya en [Rosetta](https://github.com/Suor/battle-brothers-rosetta), y algunas limitaciones del framework se resuelven hoy con arreglos propios del pack. Les hemos propuesto cambios a sus autores. Cuando una versión publicada de Rosetta incluya uno, el pack retira su arreglo y sube la versión mínima de Rosetta que exige. Nunca se retira contra la rama principal de Rosetta, solo contra una release.

| Propuesta en Rosetta | Qué cambiaría en el pack |
|---|---|
| [#18](https://github.com/Suor/battle-brothers-rosetta/pull/18): el extractor no lee las cadenas `@"..."` (resuelta; falta que salga en una release) | Sobraría el paso propio que las convierte antes de extraer el texto de los mods. |
| [#11](https://github.com/Suor/battle-brothers-rosetta/pull/11) y [#10](https://github.com/Suor/battle-brothers-rosetta/issues/10): `:t` que conserva el hueco sin traducir (resuelta con `:t?`; falta que salga en una release) | Algunas reglas podrían dejar de fallar cuando un hueco no tiene traducción. |
| [#15](https://github.com/Suor/battle-brothers-rosetta/issues/15): probar el texto sin espacios en los bordes | Sobrarían los arreglos de bordes, como el enganche de `::Legends.tooltip`. |
| [#16](https://github.com/Suor/battle-brothers-rosetta/issues/16): las reglas con la misma clave se prueban por orden de carga (su rama principal ya prueba antes las más concretas; falta que salga en una release) | Sobraría reordenar las reglas genéricas detrás de las concretas al cargar el pack. |
| [#13](https://github.com/Suor/battle-brothers-rosetta/issues/13): una regla sin palabra fija se archiva bajo una clave imposible | Algunas reglas podrían escribirse sin rodeos. |
| [#14](https://github.com/Suor/battle-brothers-rosetta/issues/14): las líneas que van dentro de otra en un tooltip no se traducen (resuelta en su rama principal; falta que salga en una release) | Sobraría el arreglo propio que las traduce. |
| [#6](https://github.com/Suor/battle-brothers-rosetta/issues/6): los nombres de las piezas famosas, que el juego junta en marcha | Sobrarían las reglas propias que los componen en castellano desde la 6.0.0. |
| [#9](https://github.com/Suor/battle-brothers-rosetta/issues/9): contracciones del español («a el» → «al») | Algunas reglas podrían componer texto sin preocuparse de la contracción. |
| [#17](https://github.com/Suor/battle-brothers-rosetta/issues/17), [#12](https://github.com/Suor/battle-brothers-rosetta/issues/12) y [#2](https://github.com/Suor/battle-brothers-rosetta/issues/2) | Otros fallos y límites del extractor y del runtime; cada uno resolvería textos que hoy se tratan a mano. |

## Después: otros mods

Cada mod se traduce en su propio corpus, junto al del juego base, y se carga solo si el mod está instalado. Para elegir el siguiente cuentan cuánta gente lo juega, cuánto texto tiene y que sus autores estén de acuerdo. Si quieres proponer uno, abre una issue.
