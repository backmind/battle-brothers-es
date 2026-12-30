# Pruebas en el juego de la 6.0.0

Para el propietario. Las sondas ya comprueban los textos contra el código de cada mod; aquí va solo lo que hay que ver en el juego. Las combinaciones salen de lo que declara el código de cada mod (`require`, `conflictWith` y la lista de Legends), mirado el 27/12/2026.

## Qué se puede juntar

| | Legends 20 | Stronghold | Sellswords 9 | Fantasy Brothers 7.2b | Reforged 0.10.0 |
|---|---|---|---|---|---|
| **Sin nada más** | sí | sí | no, exige Legends | sí | sí, con sus dependencias |
| **Con Legends 20** | | sí | sí, desde la 20.0.9 | sí, con su añadido para Legends, que avisa al arrancar | no |
| **Con Stronghold** | sí | | sin conflicto declarado | sin conflicto declarado | sí, Reforged cuenta con él |
| **Con Sellswords 9** | sí | sin conflicto declarado | | no | no |
| **Con Reforged 0.10.0** | no | sí | no | sí, con su añadido para Reforged | |

Reforged 0.10.0 pide Modern Hooks 0.4.10, MSU 1.9.0, Modular Vanilla 0.9.4, Nested Tooltips 0.5.7, Dynamic Perks 0.5.0, Dynamic Spawns 0.6.0, Item Tables 0.1.3, Stack Based Skills 0.5.1, UPD, sus assets 0.1.5 y los cinco DLC grandes. Sellswords pide además Modern Hooks 0.5.4.

Legends va en la 20.0.13, con sus assets 20.0.11 (no hay otros). La 20.0.12 se publicó varias veces el 28/12/2026 y al primer zip le faltaban 435 armaduras y cascos; el de la 20.0.13, de 5.593.851 bytes, está completo.

## Qué zips lleva cada tanda

Están en `D:\git\battle-brothers-es-wt\_qa-6.0.0\mods`, salvo los que ya hay en `data`. Todas llevan el pack 6.0.0-beta.1, Rosetta, Modern Hooks, MSU, stdlib y el zip de depuración.

- **A (partidas 1 y 2 a la vez)**: Legends 20.0.13, los assets 20.0.11, Stronghold y Sellswords 9.1.6.
- **B (partidas 5 y 6)**: sin Legends ni Sellswords; Reforged 0.10.0, sus assets, Modular Vanilla, Nested Tooltips, Dynamic Perks, Dynamic Spawns, Item Tables, Stack Based Skills, UPD y Stronghold.
- **C (partida 4)**: Fantasy Brothers 7.2b y su guía de habilidades, sin nada más. Para la 3 se añaden Legends y el añadido de Legends; para la 7, lo de la tanda B y el añadido de Reforged.

## En todas las partidas

- [ ] Arranca sin ventana de error, y `log.html` no trae errores de `mod_battle_brothers_es`.
- [ ] Con el zip de depuración puesto, buscar `es-depuracion` en el log al terminar: es lo que se ha visto en inglés.
- [ ] Ajustes de mods: los botones de lista salen en castellano, el valor cambia al pulsarlos y se conserva al guardar y volver a entrar.
- [ ] Guardar, salir y cargar la partida.
- [ ] Los botones del zip de depuración (Ajustes de mods, «Battle Brothers en Español (depuración)», con la campaña abierta y en una partida de pruebas): «Preparar la compañía» al empezar y «Batería de textos» al final. La batería recorre objetos, ventajas, habilidades, interfaz, mapa, eventos, contratos y demás y lo escribe en el log (`es-bateria`), que se lee con `es_pack/tools/lee_bateria.py`. No desbloquean logros.

## 1. Legends 20 + Stronghold

Probado el 28/12 con el pack y Sellswords puestos, en tres partidas; el log no trae errores del pack ni inglés en pantalla. La batería sí encontró textos en inglés que no se habían mirado, ya arreglados: volver a pasarla.

- [x] La ventana previa a un combate, al atacar y al ser atacado: título, línea del explorador y botones en castellano, y la lista de enemigos con barra si son muchos. Legends 20.0.11 trae la suya.
- [ ] Leer un pergamino o un libro de habilidades de Legends: ahora pide confirmación, en castellano.
- [x] La ficha de una pieza con nombre de Legends (arma, escudo y armadura): cada línea en castellano, con su rango detrás («[20% a 40]%»). Y el nombre, como nombre propio («Creciente Letal», «La Limosna», «Parapeto del Barón Ladrón»), también en las piezas que ya se tenían. Las dan los botones «Preparar la compañía» y «Dar piezas con nombre», veinte al azar.
- [x] La ficha de una profesión, en la hoja del personaje (sobre su icono), y la ambición de la barra del mapa cuando lleva contador («(0/4)»): el 28/12 salían en inglés o a medias.
- [x] En el mapa, con el ratón encima de un asentamiento de una casa noble: el lema en cursiva y los rasgos en castellano.
- [x] En el mapa, la ficha de una situación de un pueblo («Reclutas más probables: …»), con los oficios en castellano, y la de un pueblo hostil («Relaciones: Amenazante»): el 28/12 salían en inglés.
- [ ] Con el pack del 29/12 por la tarde o posterior, lo que ahora traducen las reglas generales de `piezas.nut` y no se ha visto aún en el juego: la ficha de un grupo de enemigos en el mapa (la cantidad concuerda, «Unos pocos gatos»), la de la probabilidad de acertar en combate, el lema y los rasgos de una casa noble y la ambición con contador.
- [x] Descansar en el campamento y mirar el resumen de la mañana.
- [ ] Si salen, el contrato de los cazadores furtivos con el buhonero y el de los secuestros de las arañas: la última pantalla entera en castellano.
- [x] Con los botones «Preparar la compañía» y «Abaratar Stronghold» ya pulsados: en el mapa, abrir el Séquito y pulsar el botón de Stronghold, sin contrato activo y en una casilla vacía. Con el renombre a cero o negativo (el nómada empieza en -50) no deja fundar.
- [x] Fundar la base, mejorarla un nivel y mirar el resumen, los edificios y las ubicaciones.
- [x] El almacén, que viene construido con la base. Con Legends puede fallar por un cambio de nombre de Legends, también en inglés: si falla, repetirlo sin el pack antes de apuntarlo como nuestro.
- [x] Aceptar la defensa de la base y ver una patrulla o una caravana en el mapa («Guardias del Fuerte de…»).

## 2. Legends 20 + Sellswords 9

- [x] Campaña nueva: las descripciones de los orígenes, sobre todo «Tribu nómada» (lleva dos frases de Sellswords) y los cuatro del grupo Sellswords Updated, al final de la lista.
- [x] «El viejo maestro espadachín» (el origen de La Hoja): el primer evento con su alumno y la elección de ventaja.
- [x] Ficha de personaje, pestaña de ventajas: Adrenalina, Adaptación rápida, Manos ágiles y Ágil en castellano (el 28/12 las 86 de Sellswords salían en inglés). Que lleven cifras de color, y una de Legends que Sellswords cambia (Ligero, con maza).
- [x] (30/12, con la 9.1.6) Un combate con arma de fuego: recarga, Apuntar y los mensajes del registro («Obtienes…», el nombre de la ventaja traducido dentro de la frase).
- [ ] Contratos: rebeliones, infección y búsqueda de tesoros. En este último, el objetivo tiene que decir «de tipo arma», «escudo», «armadura» o «casco», nunca «weapon».
- [ ] El evento del alce destruido, si se llega: el párrafo del final en castellano.
- [ ] Si se usa la Llama sagrada contra esqueletos: la ficha del enemigo dice «Consagrado» y «-1 Punto de acción». Desde la 9.1.6 Sellswords usa el efecto de Legends.

## 3. Legends 20 + Fantasy Brothers 7.2b

Con el principal, el añadido para Legends y la guía de habilidades (skillbooklist). Al arrancar, Legends avisa de que no son del todo compatibles: el aviso tiene que salir en castellano.

Partida del 30/12, con Stronghold y Legends 20.0.13: todo bien.

- [x] Abrir la guía de habilidades: títulos, filtros y descripciones, con las tildes de la misma letra.
- [x] Una criatura de Fantasy Brothers en combate y sus tooltips.
- [x] El Portal, su lista «Viajar a …» y un viaje. El shuriken y el rifle Hextech. Un libro de habilidades al azar.
- [x] El coste con «… tras usar …» y «… tras moverse», y «Tiene un alcance de 7 casillas».
- [ ] Terminar la campaña o retirarse: la puntuación y la última línea de la pantalla final.

## 4. Fantasy Brothers 7.2b sin Legends

Aquí 20 reglas del corpus no funcionaban y ahora sí. La misma parte sin Legends se vio el 29/12 junto con Reforged (sección 7).

- [ ] Tooltips con cifras de color a mitad de frase (daño, bloqueo, duración).
- [ ] La guía de habilidades, igual que con Legends.

## 5. Reforged 0.10.0 y sus dependencias

Tres partidas el 29/12, con Stronghold y la última con Fantasy Brothers. Lo que salió en la segunda, visto en la tercera:

- [x] Al pie de cada ventaja: «Grupo de ventajas Entrenado», y no «Entrenado perk group». El de espadas es «Espada» y el de armas de asta, «Arma de asta».
- [x] Vender una pieza única de nombre largo («Capa Nocturna de Oswall el Extraño»): el nombre en dos líneas y la descripción debajo, sin pisarse. Con un nombre corto, todo donde estaba.
- [x] Ajustes de mods, Reforged: las pestañas «Descripciones» y «Depuración», enteras, y en la segunda «Registro de habilidades» y «Registro de la IA».
- [x] En combate, al previsualizar un movimiento junto a un enemigo: la lista «Será atacado al moverse por:» con «… de probabilidad de acertar con …».
- [x] El coste de una habilidad al pasar el ratón: «Cuesta 3 PA para usar y consume 15 Fatiga».

De la segunda partida:

- [x] Los tres orígenes de Reforged: entradilla, cabeceras y colores como los demás, y «Reforged - Maestro espadachín» sin barra de desplazamiento.
- [x] Al pie de los tooltips de un atributo: «Base» y «Modificador», también cuando vale 0.
- [x] Un arma famosa: «Objeto afamado» bajo el nombre, y la ventana de comparar (Mayús) entera en castellano.
- [x] El tooltip de un pueblo con un contrato de mensajero: «Mensajero armado» dentro del enlace.
- [x] El tooltip de un enemigo: «Vuelve a actuar en 5 turnos», «Efectos», «Ventajas», y sus rasgos de raza («Orco», «Araña»).
- [x] Un cadáver en el campo: «Un wiederganger ha sido asesinado aquí.», y con concordancia en femenino («Una serpiente ha sido asesinada aquí.»).
- [x] Pausar un combate en tiempo real: «En pausa» y «(Pulsa … para reanudar)».
- [x] Las ventajas de la hoja del personaje, sobre todo Oportunista, Berserker, Coloso, Esquivar, Mentalidad fuerte, Frenesí asesino e Implacable, que salían en inglés.
- [ ] Un trasfondo Bárbaro, si aparece: «Trasfondo: Bárbaro».

De la primera:

- [x] Vista de probabilidades de acertar: mover el cursor en combate con la etiqueta encima de los enemigos, probar los tres estilos y pasar el ratón por la etiqueta.
- [ ] Ajustes de esa vista: los botones y la descripción usan las mismas palabras.
- [x] Una localización enemiga sin explorar: la línea de la guarnición, en singular y en plural.
- [x] Mercado: comparar un objeto con el equipado (tecla de comparar).
- [x] Descripciones anidadas: que se fijen y dejen entrar con el ratón.
- [ ] La cabaña de la bruja: el párrafo del espejo, en las dos salidas (irse y matarla).
- [ ] Los túmulos y criptas de los draugr: el texto al llegar, entero en castellano.
- [ ] La ficha de Resolución y las de defensa, en la hoja del personaje: el añadido de Reforged («Ver también», «Cada punto de defensa…») en castellano.
- [x] Pantalla de contratos: origen, distancia y quién lo ofrece.

## 6. Reforged + Stronghold

- [x] Fundar la base, con su almacén (29/12, sin ver contratos).
- [ ] Abrir un contrato de Stronghold: la línea de origen y distancia que añade Reforged.

## 7. Reforged + Fantasy Brothers 7.2b

Con el añadido para Reforged, que es de la 7.1: arranca y se juega con la 0.10.0 (29/12). Lo que salió está arreglado y visto el 30/12 con Legends, salvo el pergamino, que solo falla con Reforged:

- [x] La guía de habilidades (F8): nombres y descripciones en castellano, también en «Habilidades aprendidas», y las tildes con la misma letra que el resto. Buscar «ácido» encuentra la granada.
- [x] El Portal del mapa: su nombre, su descripción y la lista «Viajar a …» con Ciudad Fantasía al final.
- [x] El shuriken («Daga/Arma arrojadiza, Una mano») y el rifle Hextech («Arma arrojadiza/Ballesta/Arco, Dos manos») y su efecto de dominio.
- [ ] Leer un libro de habilidades al azar: «Ganas Pergamino de habilidad: 125. Reparación arcana», sin corchetes ni «Obj+(table …)».
- [x] «Tiene un alcance de 7 casillas» en una habilidad de alcance.
- [x] En combate, elegir una habilidad o un movimiento y pasar el ratón por otra: «… tras usar …», «… tras moverse».

Visto el 29/12:

- [x] El origen de fantasía, Ciudad Fantasía, su mercado y sus reclutas.
- [ ] Ficha de un personaje con un libro de habilidades: la ventaja en el árbol de Reforged y su tooltip.

## 8. Stronghold sin Legends

- [ ] Los puntos de la partida 1, con el almacén, que aquí tiene que funcionar.

## Si solo hay tiempo para tres

La 2, la 5 y la 3, por ese orden: es lo que más texto nuevo lleva y lo que nunca se ha visto en el juego.
