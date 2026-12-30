# Historia del proyecto

De dónde viene el texto de [Battle Brothers en Español](../README.md) y qué se hizo con él para llevarlo a Rosetta.

## De dónde viene el texto

La traducción nació en 2023 en [su página de NexusMods](https://www.nexusmods.com/battlebrothers/mods/640), un trabajo comunitario de años que reunió más de medio millón de palabras traducidas. La empezó AMarauder y la escribió con MagnusLioncaster y Hjensikk. ElGranFoca ayudó a adaptarla a los parches del juego y, cuando el 1.5.1.8 la dejó sin funcionar, hizo una traducción nueva, publicada como 3.0.4 y 3.0.5. En febrero de 2026 hda (backmind) propuso llevarla a Rosetta, y esa versión parte del texto de Magnus y AMarauder, con sus guiños: en concreto, del árbol de enero de 2026, anterior a la traducción nueva. Por qué no se adoptó en bloque la 3.0.5 está medido y razonado en [FUENTE-305.md](../es_pack/corpus/FUENTE-305.md).

Aquella traducción sustituía los archivos del juego, así que cada parche oficial la rompía y obligaba a rehacerla. Sobre Rosetta sobrevive a los parches. Desde la 4.0.0 es un solo proyecto de sus cinco autores y se publica en la misma página de Nexus, donde puedes dejar tu endorse. Cómo presentaban la traducción sus autores hasta la 3.0.5, con sus changelogs, está en [la página original](PAGINA_ORIGINAL.md).

## Lo que ha hecho este proyecto

Migrar medio millón de palabras entre dos sistemas de traducción incompatibles obliga a alinear cada frase inglesa con su castellano, y el alineamiento automático se equivoca de formas silenciosas. La más traicionera es el corrimiento: cuando una versión del juego añade o quita una entrada de una lista, todo lo que va detrás se desplaza una posición y cada texto acaba luciendo la traducción del vecino. Cada línea del archivo parece correcta por separado, y solo en partida se ve que los Lindwurms se llaman "Trols".

Contra eso se construyeron instrumentos a medida. Una auditoría anclada compara el corpus (el archivo con todos los pares inglés-español del pack) con el árbol de la traducción original como verdad de terreno y busca la firma exacta del corrimiento; unos detectores de ventanas, que examinan los pares vecinos de cada hallazgo, lo amplían hasta sus fronteras reales; y un medidor de cobertura ejecuta el emparejador real de Rosetta sobre los textos extraídos del juego, con el resultado de que, al publicar la 1.0.0, el pack cubría el 100 % de las frases que el jugador puede leer. Con esos instrumentos se realinearon más de 1.700 pares.

El texto pasó además dos revisiones completas de otra naturaleza. Un barrido semántico recorrió el corpus entero en una docena larga de sesiones y dejó cientos de correcciones puntuales. Y un censo a ciegas juzgó una a una 1.114 entradas de las tablas de nombres, sin mirar la referencia para no heredar sus vicios, con sus veredictos registrados en [CENSO_CIEGO.tsv](../es_pack/corpus/CENSO_CIEGO.tsv); ese registro protege también los guiños y homenajes que sembró el equipo original, que siguen todos ahí.

La revisión editorial unifica el registro en español neutro. El "vosotros" pasa a tuteo y a "ustedes", así que "¿podéis ayudarme?" queda en "¿pueden ayudarme?" y "vuestro capitán" en "su capitán". El léxico marcado como peninsular se sustituye por equivalentes neutros, de modo que "chaval" queda en "muchacho" y "vale" en "de acuerdo". Un glosario fijo mantiene una sola traducción por término, para que la misma criatura o la misma arma se llame igual en todas partes. Se conserva el habla propia de los personajes que la tienen, y unos usos de "usted" que caracterizan a alguien concreto frente al capitán.

Battle Brothers se juega en todo el ámbito hispanohablante y un texto sin marcas regionales le llega a más gente. Con el vocabulario fijado también se lee mejor, porque aprendes cómo se llaman las cosas y dejas de tropezar con tres nombres para lo mismo.

Hubo también trabajo de ingeniería que acabó beneficiando a más gente que a este pack. Los textos con variables se convirtieron al formato de patrones de Rosetta, y la cuarentena (los pares que el script de empaquetado aparta porque su patrón aún no es válido) bajó de 957 a cero. Se escribieron hooks propios, código que intercepta una función del juego para traducir lo que muestra, en pantallas cuyo texto ni siquiera pasaba por el framework; varios de ellos se ofrecieron aguas arriba, al repositorio de Rosetta, y forman ya parte de Rosetta 0.5.0. Múltiples pasadas de QA (control de calidad jugando una partida), con el registro del juego revisado en cada una, destaparon defectos que ningún análisis del archivo habría visto. Al publicar la 1.0.0, cada cadena del juego tenía dueño: estaba traducida, tenía su patrón, estaba adjudicada como clave interna que el juego nunca muestra, o estaba bloqueada aguas arriba con su incidencia abierta.

Esta es la razón por la que este proyecto, llevado adelante por una sola persona, ha tardado diez meses en publicarse.

## Legends

[Legends](https://github.com/Battle-Brothers-Legends/Legends-public) es el mod más grande de Battle Brothers: amplía casi todo el juego, con trasfondos, ventajas, campamento, séquito, eventos y contratos propios. Su traducción entró en la 5.0.0, y es casi tan grande como la del juego base: unas 15.800 frases y más de 380.000 palabras del original, frente a las 558.000 del base. Entre los dos, el pack traduce cerca de un millón de palabras.

Se hizo de otra manera que el base: no partió de una traducción anterior. El texto inglés se extrajo de una versión fijada del código de Legends, se apartó lo que ya traducía el juego base y lo demás se repartió en 119 lotes. Antes de traducir se fijó un glosario de unos 1.400 términos, para que cada ventaja, trasfondo y objeto se llamara siempre igual y como en el base. Cada lote se tradujo y se revisó contra el inglés, y la fusión comprobó de forma automática que ningún patrón perdiera sus variables. El castellano da además género a los personajes y a sus títulos («la Valiente»), cosa que el inglés no necesita.

Legends compone muchos textos sobre la marcha y sustituye pantallas enteras del juego, así que buena parte del trabajo fue de ingeniería: enganches para que esos textos pasen por la traducción, una capa propia para su interfaz y un modo de depuración que escribe en el log cualquier texto inglés que aparezca en pantalla. Las pruebas en partida se completaron con una auditoría del código fuente de Legends, pantalla por pantalla, en busca de lo que una partida normal tarda en enseñar.

## El mapa

En la 5.1.0 el mapa del mundo, por fin, está en castellano. Los nombres de región los elige el código del juego al generar el mundo, y ahí es donde se traducen. Con las regiones traducidas, los pueblos en alemán chirriaban, y se revisaron todos los nombres de lugar con una sola regla: traducir lo que el jugador inglés entiende y conservar lo que tampoco entiende. El inglés entiende a medias los pueblos alemanes y nórdicos por parentesco de lengua, así que pasaron a toponimia castellana de sabor antiguo y común a los dos lados del océano, la que sobrevive en apellidos como Robledo, Herrera o Villafranca. Los guiños de la traducción original se conservaron, cada uno en la tierra que casa con su cultura, y se sumaron algunos nuevos.

## Cuatro mods de una vez

La 6.0.0 trajo Reforged, Stronghold, Sellswords y Fantasy Brothers: unas 8900 frases y 168.000 palabras del original. Se tradujeron en paralelo desde finales de octubre de 2026, cada uno en su rama y con su glosario, y al juntarlos hubo que ponerlos de acuerdo. Los cuatro hablan de las mismas armas, los mismos estados y las mismas ventajas que el juego base y Legends, y cada término tenía que decirse igual en los seis.

Antes de publicarlas se habló con los autores. LordMidas, por Battle-Modders, y TaroEld dieron su visto bueno a las de Reforged y Stronghold, y EmoUsedHM01 dio el suyo a la de Sellswords después de ver cómo se engancha. Con Fantasy Brothers no hizo falta preguntar, porque cocowing permite en su página de Nexus que otros trabajen sobre el mod.

El problema nuevo fueron las frases que nadie ha escrito enteras. El juego y los mods montan muchos textos pegando trozos, como el nombre de un hacha famosa, «unos pocos» y el enemigo que toque, o una ventaja con sus cifras y colores. Al principio cada combinación llevaba su propia entrada, y llegaron a ser unas 1700. En las pruebas aparecían siempre más, así que se cambiaron por unas pocas reglas generales, que parten el texto por donde el juego lo pegó, traducen cada trozo y lo vuelven a armar en castellano, con su orden y su concordancia. Gracias a eso los nombres de las piezas famosas, que llevaban en inglés desde la 1.0.0, salen por fin en castellano.

La otra novedad fue la forma de comprobarlo. Un barrido saca del código del juego y de cada mod todas las frases que el jugador puede leer, unas 33.800, las rellena con nombres y cifras y las pasa por el mismo Rosetta que usa el juego. Lo que sale en inglés se traduce o se explica por escrito. En partida se jugaron las combinaciones que los mods permiten, con unos botones de depuración que fuerzan los textos difíciles de encontrar y apuntan en el log cualquier frase en inglés.
