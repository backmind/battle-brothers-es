# Cómo contribuir a la traducción

## Traduce una frase en cinco minutos

¿Te ha salido algo en inglés y sabes cómo decirlo en castellano? Abre una incidencia [«Traduce una frase»](https://github.com/backmind/battle-brothers-es/issues/new?template=traduce-una-frase.yml), pega el texto en inglés y tu traducción, y ya está. Solo necesitas una cuenta de GitHub, que es gratis. Alguien la pasa a la traducción y sale en la próxima versión del pack.

No hace falta esperar a que el pack se ponga al día con cada versión del juego o de los mods. Con una versión nueva el pack sigue funcionando y solo sale en inglés lo nuevo o lo que ha cambiado, así que cada frase que traduces deja de salir en inglés para todo el mundo. La excepción son los cambios de fondo en el código de un mod, que a veces piden una versión nueva del pack; si después de actualizar algo falla, [cuéntalo](https://github.com/backmind/battle-brothers-es/issues/new?template=fallo.yml).

## Traducir un lote

Cuando alguien prepara la puesta al día de un mod, sus frases nuevas se pueden repartir en lotes de unas 60 en la carpeta `traducir/`, que solo existe mientras haya alguno pendiente. Un lote se traduce entero desde la web de GitHub, sin instalar nada:

1. **Elige un lote libre.** Cada tanda de lotes tiene una incidencia con la etiqueta `lote` que dice cuáles quedan; comenta en ella cuál te quedas, para que nadie traduzca lo mismo que tú.
2. **Ábrelo en GitHub y pulsa el lápiz** («Edit this file»). GitHub te prepara una copia en tu cuenta; no tienes que hacer nada más para eso.
3. **Rellena las líneas `es = ""`.** Encima de cada frase tienes pistas:
   - `// FILE:` y `// context:` dicen de qué parte del juego sale;
   - `// parecida:` son frases ya traducidas que se le parecen: síguelas, y así una misma cosa se dice igual en todo el juego;
   - `// antes:` y `// base:` son la versión anterior de esa frase o la del juego base, cuando existen.

   Arriba del todo, el glosario del lote: los términos del juego que salen en él, con la traducción que ya usa el pack.
4. **Lo que no sepas, déjalo vacío.** Un lote a medias también sirve, y otra persona termina el resto.
5. **Guarda y propón el cambio**: «Commit changes» y después «Create pull request». Unas comprobaciones automáticas revisan el lote en un par de minutos. Si algo no cuadra, te dicen la línea y cómo arreglarlo, y lo corriges en el mismo pull request.

Lo que hay que respetar está en [Reglas que no se pueden romper](#reglas-que-no-se-pueden-romper): el `en` no se toca, los tokens como `%name%` se copian tal cual y las variantes `{a | b}` se quedan con sus barras. Las comprobaciones vigilan todo eso, así que un despiste no llega al juego.

## Corregir una traducción que ya existe

Para una errata o una frase que se puede decir mejor, lo más rápido es la plantilla de [errata](https://github.com/backmind/battle-brothers-es/issues/new?template=errata.yml). Cada traducción vive en un archivo de texto de `es_pack/corpus/`: la del juego base y sus expansiones, en `base_es.nut`, y la de cada mod, en el suyo (ver [Traducir un mod](#traducir-un-mod)). Esos archivos pesan varios megas, demasiado para editarlos en la web de GitHub, así que para corregirlos tú mismo hay que clonar el repositorio con git.

## Tomar el relevo

Desde la 6.0.0 nadie se dedica a poner al día la traducción con cada versión del juego o de los mods. backmind sigue pendiente del repositorio: revisa las incidencias y los pull requests que llegan y los añade.

Si quieres encargarte de la puesta al día, de un solo mod o de todo, dilo en las [Discussions](https://github.com/backmind/battle-brothers-es/discussions). Cómo se sube de versión un mod ya traducido está en [Traducir un mod](#traducir-un-mod), y el manual del mantenedor, con los builds y las herramientas, en [es_pack/README.md](es_pack/README.md).

## Qué aporta más valor

La lista va de más a menos útil, y lo primero no requiere saber nada del proyecto.

1. **Jugar y reportar con captura lo que se vea mal.** Es lo más útil que puede hacer alguien aquí, porque el defecto más frecuente solo se ve jugando (el porqué está en [Reportar algo que se ve mal en el juego](#reportar-algo-que-se-ve-mal-en-el-juego)).
2. **Convertir patrones tras un parche.** Los textos con partes variables (el log de combate, la mecánica numérica de las habilidades) necesitan la sintaxis `<nombre:tipo>` de los [patrones](#los-textos-con-variables), y hasta que la tienen salen en inglés enteros. La [cuarentena](#los-textos-con-variables) quedó vacía al publicar la 1.0.0, pero un parche puede volver a llenarla. Convertirlos rinde mucho, porque un solo patrón cubre decenas de frases del juego. El procedimiento está en [es_pack/corpus/PATTERNS_TODO.md](es_pack/corpus/PATTERNS_TODO.md).
3. **Revisar sospechosos que las auditorías ya han listado.** `align_score.py` deja en `es_pack/build/align_report.tsv` los pares ordenados de peor a mejor, y `nouns_cross.py` saca tablas de nombres cruzadas. El trabajo es confirmar o descartar, mirando el inglés y el español, sin traducir nada.
4. **Traducir lo nuevo de cada versión.** Las frases que traen las versiones nuevas de los mods se reparten en [lotes](#traducir-un-lote) cuando alguien prepara su puesta al día, y las sueltas que veas jugando caben en [una incidencia](#traduce-una-frase-en-cinco-minutos). La cola de sin traducir del juego base quedó a cero al publicar la 1.0.0, y funciona como detector: cuando el juego se actualice, las cadenas nuevas caerán ahí. El recuento vivo está en el cuadro de cifras del [README](README.md).
5. **Traducir un mod.** Es el trabajo más grande, y empieza por pedir permiso a sus autores; está explicado en [Traducir un mod](#traducir-un-mod).

Y en esto el esfuerzo **no** rinde:

- Los rótulos que el motor dibuja sobre el mapa, que por diseño no se pueden interceptar.
- Traducir JavaScript de forma nativa. Es el [js-plan de Rosetta](https://github.com/Suor/battle-brothers-rosetta/blob/master/docs/js-plan.md), tiene nueve preguntas de diseño sin decidir y la decisión es de quien mantiene Rosetta. No hay que confundirlo con la capa JS que el pack ya distribuye, que es otro mecanismo y ya está hecha.
- "Corregir" las excepciones de estilo deliberadas, listadas en [Estilo](#estilo). Si una traducción parece libre de más, mira antes si es intencionada.

## Alcance

Este repositorio contiene el pack de traducción. Lo que entra: el texto del juego base y sus expansiones y el de los mods traducidos, cada uno en su corpus; la capa de interfaz en JavaScript, que viaja en el mismo zip; y las herramientas que construyen y comprueban todo ello.

Lo que no entra: el framework Rosetta, que es de hackflow, y lo que el motor dibuja sin pasar por script. De Rosetta solo hay aquí una copia mínima en `vendor/rosetta/` para que funcionen las herramientas. Esa copia no se edita, y los cambios al framework van como pull request a [Suor/battle-brothers-rosetta](https://github.com/Suor/battle-brothers-rosetta).

## Traducir un mod

Las traducciones de mods viven en este mismo repositorio y salen en el mismo zip que la del juego base, así que el jugador instala un solo pack. Cada mod tiene su propio corpus al lado del base, con el ID del mod en el nombre: `es_pack/corpus/<id_del_mod>_es.nut` (por ejemplo, `mod_legends_es.nut`). Dentro de `mod_battle_brothers_es_<versión>.zip` viaja junto a `base_es.nut`, y el preload del pack solo lo carga si ese mod está instalado (`::Hooks.hasMod`), de modo que a quien no lo usa no le cuesta nada. Todo el pack lleva una sola versión, y cada traducción tiene su fila en la tabla «Qué se traduce» del README, con la versión del mod contra la que se verificó y su cobertura.

Antes de empezar:

1. **El permiso de los autores del mod.** Su texto es suyo, y sin su permiso para distribuirlo traducido no entra. Anótalo en la incidencia.
2. **Una incidencia o una discusión** que diga qué mod y qué versión, para no duplicar trabajo.

Los cinco mods del pack se tradujeron con la misma herramienta, `es_pack/tools/lotes.py --mod <mod>`. Cada uno tiene su carpeta, `es_pack/<mod>/`, con su fuente fijada en `fuente.toml` (el repositorio y la versión, o los zips con su sha256). `lotes.py extraer` saca el corpus con el contexto de código de cada par y quita lo que ya traduce `base_es.nut`; las cadenas verbatim de Squirrel (`@"..."`) las convierte antes, porque el extractor de Rosetta no las lee. Para subir de versión un mod ya traducido, `lotes.py extraer --diferencia` conserva lo hecho y deja pendiente solo lo nuevo y lo que ha cambiado. El trabajo se reparte en lotes (`lotes.py partir`) que se devuelven al corpus con `lotes.py fusionar`; la fusión rechaza el lote entero si algún par rompería el juego. Las instrucciones para traducir un lote están en el `BRIEF.md` de cada mod, como [el de Legends](es_pack/legends/BRIEF.md). Los lotes para voluntarios salen con `lotes.py partir --publicar`, que los deja en `traducir/<mod>/` con las frases parecidas ya traducidas debajo de cada par; la CI los valida con `lotes.py comprobar`, y `lotes.py fusionar --publicados` lleva al corpus lo que se haya aportado.

Para que un mod nuevo entre en el zip, se añade a `MODS` en `build_dist.py` y a la cola del preload (`mod_battle_brothers_es.nut`), con su `::Hooks.hasMod`; un test comprueba que los dos coinciden. Si el mod necesita algo más que sus pares, como Legends con sus tokens de género y sus títulos en femenino, el enganche va en `es_pack/src/mod_battle_brothers_es/`. La fila de la tabla «Qué se traduce» sale sola de su `fuente.toml`, con las claves `nombre`, `pagina` y, si el mod publica releases en GitHub, `releases`. Antes de darlo por terminado, `barrido_frases.py <id_del_mod>` busca las frases que el jugador leería en inglés, enteras o a medias.

## El formato

Cada corpus es una lista de pares. Cada uno tiene el texto inglés que el juego usa y su traducción:

```squirrel
    {
        en = "Your Task"
        es = "Tu tarea"
    }
```

Los pares van agrupados por el archivo del juego del que salen, marcado con un comentario `// FILE:`. Eso sirve para saber en qué contexto aparece un texto, que es la información más útil cuando dudas de una traducción.

Un par con `es = ""` está sin traducir. El build (el script que genera el pack, ver [Antes de abrir el pull request](#antes-de-abrir-el-pull-request)) lo deja fuera del pack, así que el juego lo muestra en inglés.

Hay además líneas sueltas con la forma `// en = "..."`, sin bloque. Marcan cadenas que el juego usa por dentro y jamás muestra (claves de plantilla, identificadores de pantalla, rutas), adjudicadas una a una con el código del juego delante. Déjalas como están y ahórrate el tiempo de traducirlas; el registro de esa criba, con el porqué de cada clase, está en [es_pack/corpus/VACIOS.md](es_pack/corpus/VACIOS.md).

## Reglas que no se pueden romper

**No se toca el lado `en`.** Es la clave con la que Rosetta encuentra el texto en el juego. Si lo cambias, ese par deja de aplicarse y el texto vuelve al inglés.

**Los tokens se copian tal cual.** Cosas como `%name%`, `%randombrother%`, `%SPEECH_ON%`, `[img]gfx/ui/events/event_92.png[/img]` o `[color=#000000]` son marcadores que el juego sustituye o interpreta. Tienen que aparecer en el `es` igual que en el `en`, con la misma grafía. Puedes moverlos de sitio dentro de la frase si el castellano lo pide.

**Las llaves y las barras de variante también.** Los textos con `{una cosa | otra cosa}` dejan que el juego elija entre alternativas. El `es` tiene que tener el mismo número de llaves y de barras que el `en`, y **cada barra va con un espacio a cada lado**, como en el inglés: el juego solo parte las variantes por ` | `, y sin el espacio enseña las alternativas enteras con las barras a la vista.

**Las secuencias `\x7b`, `\x7d` y `\x22`** son llaves y comillas codificadas. Déjalas como están; el build las convierte al empaquetar. La excepción es una `\x22` del `es` que abre o cierra una cita: esa va con «», como cuenta «Estilo».

## Los textos con variables

Algunos textos llevan partes que el juego rellena en marcha. Se marcan con `mode = "pattern"` y capturas con nombre y tipo:

```squirrel
    {
        mode = "pattern"
        en = "Has a range of <range:int> tiles"
        es = "Tiene un alcance de <range> casillas"
    }
```

En el `en` la captura lleva nombre y tipo (`<range:int>`); en el `es` solo el nombre (`<range>`). Los tipos disponibles y sus reglas están en la [guía de traducción de Rosetta](https://github.com/Suor/battle-brothers-rosetta/blob/master/AGENTS_TRANSLATING.md). El runtime (la parte de Rosetta que corre dentro del juego) impone dos restricciones más: no puede haber dos capturas de tipo `str` pegadas, y toda captura que uses en el `es` tiene que existir en el `en`.

Si un par tiene una captura que no cumple esas reglas, el build lo manda a cuarentena en vez de al pack, y no llega al juego. Es a propósito, porque un par mal formado abortaría la carga completa de la traducción en la partida de quien lo instale.

## Estilo

El texto va en **español neutro**. En la práctica:

- Tuteo para el singular y "ustedes" para el plural. Nada de "vosotros" ni de voseo.
- Sin léxico marcado regionalmente.
- Un término, una traducción. Si dudas de cómo se llama algo, busca en el archivo cómo está traducido en otros sitios y sigue ese criterio.

La norma es la ortografía académica vigente: la *Ortografía de la lengua española* de 2010 y lo que la RAE haya actualizado después. En las comillas, en concreto:

- Las citas, los nombres que se mencionan y las palabras dichas con ironía van entre comillas angulares: Dijo «hoy no», la habilidad «Muro de escudos», su «Dorado».
- Dentro de una cita en «», las inglesas “”; y en un tercer nivel, las simples ‘’: «Me dijo: “Grita ‘¡fuego!’ y corre”».
- Nunca comillas rectas (`'...'` o `\x22...\x22`) para citar en el `es`, aunque el inglés las use. El apóstrofo que forma parte de un nombre o de una palabra (Barad' Dur, pa') no es una comilla y se queda.
- El punto va detrás de la comilla de cierre: «Hoy no».

Y fuera de las comillas:

- Los monosílabos ortográficos no llevan tilde: rio, crio, guion, truhan.
- El prefijo va unido a una base de una sola palabra y separado de una de varias, nunca con guion: exmendigo, antiguerra, minihombres; ex cazador furtivo, ex prisionero de guerra.
- Los cargos y títulos van en minúscula: el visir, el emperador, el conde, el rey, también en vocativo («mi emperador»). Conservan la mayúscula las antonomasias que funcionan como nombre propio (el Falso Rey, el Dorado, el Rey Bárbaro, el Rey Gris), los sobrenombres (Hans el Magistrado), los nombres de unidad (Señor de la guerra orco), de objeto (La Capa del Emperador) y de lugar (Puerto del Conde).
- Los números de cuatro cifras van sin separador: 2000 coronas. Los de cinco o más llevan de momento el punto (10.000), porque no está comprobado cómo se ve en partida el espacio duro que pide la norma.
- El porcentaje va pegado a la cifra (50%), aunque la norma pide espacio, porque el juego genera muchas cifras pegadas y en una misma pantalla saldrían los dos estilos.
- Sin rayas. Los incisos van entre comas o entre paréntesis, según lo que pida cada uno, y nunca entre guiones. El guion entre espacios queda para los rangos (15 - 40) y las etiquetas de menú (Obituario - Mostrar ventajas).

`checks.py` avisa de las citas con comillas rectas (COMILLAS) y de lo demás de esta lista (ORTOGRAFIA), salvo el porcentaje.

Hay dos excepciones deliberadas que no hay que "corregir": el habla propia de algunos personajes, y unos usos de "usted" que caracterizan a alguien concreto frente al capitán.

Los guiños y homenajes que dejó el equipo original se conservan. Si te topas con una traducción que parece libre de más, mira antes si es intencionada.

## Antes de abrir el pull request

Con Python 3.12 o superior y [uv](https://docs.astral.sh/uv/) instalados:

```bash
PYTHONUTF8=1 uv run python es_pack/tools/build_dist.py
```

Eso reconstruye el pack y dice cuántos pares entran, cuántos van a cuarentena y cuántos quedan sin traducir. Cada cifra de esa línea está definida en [es_pack/tools/README.md](es_pack/tools/README.md). Al final lanza unos chequeos de calidad que avisan de imágenes de evento que no cuadran entre idiomas, traducciones repetidas en entradas vecinas, signos de interrogación o exclamación sin su pareja de apertura, tildes que faltan y registro fuera de política. En local son avisos informativos. La CI (la integración continua de GitHub, que comprueba cada pull request) pasa el mismo build con `--estricto`, que falla si alguno sube sobre su línea base, si queda algún patrón en cuarentena o si la sintaxis Squirrel (el lenguaje de scripts del juego) no pasa; si tu cambio no sube ninguno, va bien.

El cuadro de métricas del README no hace falta que lo toques: lo regenera quien mantiene el proyecto al fusionar. Si quieres dejarlo hecho, es esta orden:

```bash
PYTHONUTF8=1 uv run python es_pack/tools/update_readme_metrics.py
```

Los tests se pasan con:

```bash
PYTHONUTF8=1 uv run pytest -q
```

## Reportar algo que se ve mal en el juego

Abrir una incidencia (un issue de GitHub) con la captura ya es una ayuda enorme. Hay [cuatro plantillas](https://github.com/backmind/battle-brothers-es/issues/new/choose): texto en inglés en pantalla, traduce una frase, errata o traducción mejorable, y fallo del juego. Para dudas que no son un fallo están las [Discussions](https://github.com/backmind/battle-brothers-es/discussions).

Las capturas se piden porque el defecto más frecuente es una traducción correcta puesta en el sitio de otra: cuando el juego añade o quita una entrada de una lista, todo lo que va detrás se corre una posición y cada texto acaba mostrando el del vecino. Leyendo el archivo pasa inadvertido, porque cada línea por separado parece bien, y en partida se ve en cuanto aparece el texto.

Si puedes, di también en qué situación apareció (qué contrato, qué evento, qué pantalla). Con eso se localiza el `// FILE:` y se arregla ese texto junto con toda la lista corrida.

Lo que ayuda de verdad en una incidencia, por orden: la captura, la pantalla o el evento donde salió, y el texto tal como se lee. Suma la versión del juego y la del pack si las tienes a mano. No hace falta que propongas la corrección ni que busques el archivo.

Antes de abrir una, mira si ya es un caso conocido, para no gastar tu tiempo. Si el texto sale en inglés o se ve raro, puede que tenga la causa escrita en [es_pack/corpus/KNOWN_ISSUES.md](es_pack/corpus/KNOWN_ISSUES.md), con su causa y qué hacer.

## Para quien quiera tocar las herramientas

El inventario completo está en [es_pack/tools/README.md](es_pack/tools/README.md): qué hace cada una, cuándo se usa y con qué comando. Las tres que se usan a diario son `build_dist.py` para generar el pack, `checks.py` para los avisos de calidad (ya va dentro del build) y `check_ui_drift.py`, que hay que pasar después de cada actualización del juego.

Los comentarios del código van en inglés y los documentos, en español.

No se editan los archivos de `vendor/rosetta/`. Son una copia del framework de hackflow, y cómo se actualiza está en su [ORIGEN.md](vendor/rosetta/ORIGEN.md); los cambios al framework van como pull request a [Suor/battle-brothers-rosetta](https://github.com/Suor/battle-brothers-rosetta).

## Convivencia

Este proyecto sigue el [código de conducta](CODE_OF_CONDUCT.md) del Contributor Covenant. Al participar, te comprometes a respetarlo.
