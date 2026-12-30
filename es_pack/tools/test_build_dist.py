import re
import sys
from pathlib import Path

import pytest

sys.path.insert(0, str(Path(__file__).resolve().parent))
from build_dist import classify, get_field, load_blocks

FIXTURE = '''if (!("Rosetta" in getroottable())) return;

local rosetta = {
    mod = {id = "vanilla", version = "0.0.0"}
    author = "test"
    lang = "es"
}
local pairs = [
    {
        en = "Your Task"
        es = "Tu tarea"
    }
    {
        en = "Not yet translated"
        es = ""
    }
    {
        mode = "pattern"
        en = "You gain <this.Const.Strings.getArticle(item.getName())>"
        es = "Ganas <this.Const.Strings.getArticle(item.getName())>"
    }
    {
        mode = "pattern"
        en = "Has a range of <range:int> tiles"
        es = "Tiene un alcance de <range> casillas"
    }
]
::Rosetta.add(rosetta, pairs);
'''


def test_load_blocks_and_classify(tmp_path):
    f = tmp_path / "fixture_es.nut"
    f.write_text(FIXTURE, encoding="utf-8")
    blocks = load_blocks(f)
    assert len(blocks) == 4
    kinds = [classify(b) for b in blocks]
    # literal traducido -> dist; vacio -> drop; placeholder crudo -> wip;
    # patron tipado valido -> dist
    assert kinds == ["dist", "drop", "wip", "dist"]


FIXTURE2 = '''if (!("Rosetta" in getroottable())) return;

local rosetta = {
    mod = {id = "vanilla", version = "0.0.0"}
    author = "test"
    lang = "es"
}
local pairs = [
    {
        en = "Alpha"
        es = "Alfa"
    }
    {
        en = "Beta"
        es = "Beta"
    }
    {
        en = "Gamma"
        es = "Gama"
    }
]
::Rosetta.add(rosetta, pairs);
'''


def test_load_blocks_is_repeatable(tmp_path):
    # Dos ficheros DISTINTOS: si los globals de rosetta no se limpiaran
    # entre cargas, la segunda carga arrastraria los bloques de la
    # primera (en distintos, sin dedup por REF_BLOCKS[en]) y el conteo
    # no seria el propio del segundo fichero (3).
    f1 = tmp_path / "fixture_es.nut"
    f1.write_text(FIXTURE, encoding="utf-8")
    f2 = tmp_path / "fixture2_es.nut"
    f2.write_text(FIXTURE2, encoding="utf-8")
    assert len(load_blocks(f1)) == 4
    assert len(load_blocks(f2)) == 3


def test_get_field_unescapes():
    block = '{\n en = "a\\nb"\n es = "c \\"d\\""\n}'
    assert get_field(block, "en") == "a\nb"
    assert get_field(block, "es") == 'c "d"'


def test_emit_decodes_hex_escapes(tmp_path):
    from build_dist import emit
    block = ('{\n        en = "He said \\x22hi\\x22 \\x7bA|B\\x7d"\n'
             '        es = "Dijo \\x22hola\\x22 \\x7bA|B\\x7d"\n    }')
    out = tmp_path / "o.nut"
    emit(out, [block])
    text = out.read_text(encoding="utf-8")
    assert "\\x22" not in text and "\\x7b" not in text and "\\x7d" not in text
    assert '\\"hi\\"' in text and "{A|B}" in text


def test_decode_preserves_literal_backslash_x22():
    from build_dist import decode_hex_escapes
    assert decode_hex_escapes(r'"a\\x22"') == r'"a\\x22"'
    assert decode_hex_escapes(r'"a\x22"') == r'"a\""'


# --- F1: contrato real del runtime (validateRule en !rosetta.nut) ---

def test_classify_valid_typed_pattern_is_dist():
    block = ('{\n mode = "pattern"\n'
             ' en = "Has a range of <range:int> tiles"\n'
             ' es = "Tiene un alcance de <range> casillas"\n}')
    assert classify(block) == "dist"


def test_classify_es_label_renamed_is_wip():
    # Shape valida en ambos lados, pero la label de es no existe en en
    # (validateRule: "Label '%s' is in '%s' but not in 'en'").
    block = ('{\n mode = "pattern"\n'
             ' en = "Has a range of <range:int> tiles"\n'
             ' es = "Tiene un alcance de <alcance> casillas"\n}')
    assert classify(block) == "wip"


def test_classify_es_placeholder_without_en_is_wip():
    # en sin placeholders, es con uno: la label no puede existir en en
    # (labels vacio) y antes llegaba a dist, abortando el pack entero.
    block = '{\n en = "Your Task"\n es = "Tu <tarea>"\n}'
    assert classify(block) == "wip"


def test_classify_unsupported_sub_type_is_wip():
    # "integer" no esta en SUBS/subRes -> validateRule lanzaria
    # "Label type 'integer' is not supported".
    block = ('{\n mode = "pattern"\n'
             ' en = "Has <x:integer> value"\n'
             ' es = "Tiene <x> valor"\n}')
    assert classify(block) == "wip"


def test_classify_adjacent_str_placeholders_is_wip():
    # validateRule: "Two :str next to each other not allowed".
    block = ('{\n mode = "pattern"\n'
             ' en = "<a:str><b:str>"\n'
             ' es = "<a><b>"\n}')
    assert classify(block) == "wip"


def test_classify_str_seguido_de_otro_hueco_is_wip():
    # matchParts llega a assert(cond, "msg"), y el assert del juego solo admite
    # un argumento: "wrong number of parameters" con cualquier texto de la clave.
    block = ('{\n mode = "pattern"\n'
             ' en = "<desc:str><c:tag>From the Sword perk group[/color]"\n'
             ' es = "<desc><c>Del grupo de ventajas Espada[/color]"\n}')
    assert classify(block) == "wip"


def test_classify_val_seguido_de_porcentaje_is_wip():
    # El sub val termina en %? y matchParts no retrocede: "25%" entero va al
    # hueco y el "%" literal ya no casa.
    block = ('{\n mode = "pattern"\n'
             ' en = "Deal [color=%positive%]<bonus:val>%[/color] more damage"\n'
             ' es = "Inflige un [color=%positive%]<bonus>%[/color] más de daño"\n}')
    assert classify(block) == "wip"


# --- F4: cuarentena no debe ser un pack cargable ---

def test_emit_wip_has_no_rosetta_add(tmp_path):
    from build_dist import emit_wip
    block = '{\n en = "Foo"\n es = "Bar"\n}'
    out = tmp_path / "patterns_wip.nut"
    emit_wip(out, [block])
    text = out.read_text(encoding="utf-8")
    assert "::Rosetta.add" not in text
    assert "CUARENTENA" in text
    assert "Foo" in text and "Bar" in text


def test_classify_rejects_duplicate_captures():
    from build_dist import classify
    block = ('{\n        mode = "pattern"\n'
             '        en = "Level up <goal:int> times (<progress:int>/<goal:int>)"\n'
             '        es = "Sube <goal> veces (<progress>/<goal>)"\n    }')
    assert classify(block) == "wip"


def test_literal_pair_with_html_tag_is_dist():
    from build_dist import classify
    block = ('{\n        en = "First line<br/>Second line"\n'
             '        es = "Primera linea<br/>Segunda linea"\n    }')
    assert classify(block) == "dist"


def test_literal_pair_with_styled_span_is_dist():
    from build_dist import classify
    block = ('{\n        en = "<span style=\\"color:%negative%;\\"><u>No Cooks</u></span>"\n'
             '        es = "<span style=\\"color:%negative%;\\"><u>Sin cocineros</u></span>"\n    }')
    assert classify(block) == "dist"


def test_literal_pair_with_raw_expression_stays_wip():
    from build_dist import classify
    block = ('{\n        en = "You gain <this.getItem().getName()>"\n'
             '        es = "Ganas <this.getItem().getName()>"\n    }')
    assert classify(block) == "wip"


def test_checks_detecta_img_discrepante():
    from checks import revisar
    datos = [("[img]gfx/ui/events/event_10.png[/img]Text here",
              "[img]gfx/ui/events/event_99.png[/img]Texto aqui")]
    assert len(revisar(datos)["IMG"]) == 1


def test_checks_detecta_es_duplicado_entre_ens_ajenos():
    from checks import revisar
    comun = "Una traduccion compartida bastante larga"
    datos = [("Wolves howl at the moon tonight", comun),
             ("Merchants haggle over grain prices", comun)]
    assert len(revisar(datos)["DUP_ES"]) >= 1


def test_checks_no_avisa_de_puntuacion_correcta():
    from checks import revisar
    datos = [("Are you sure?", "¿Estas seguro?"), ("Watch out!", "¡Cuidado!")]
    assert revisar(datos)["PUNTUACION"] == []


def test_checks_avisa_de_cita_con_comillas_rectas():
    from checks import revisar
    datos = [("He said 'no'", "Dijo 'no' y se fue"),
             ('Read "this"', 'Lee "esto".'),
             ("%SPEECH_ON%'Me'", "%SPEECH_ON%'Yo' no voy")]
    assert len(revisar(datos)["COMILLAS"]) == 3


def test_checks_no_avisa_de_apostrofos_ni_de_comillas_espanolas():
    from checks import revisar
    datos = [("He said 'no'", "Dijo «no», y luego “sí”"),
             ("Barad' Dur", "Barad' Dur"),
             ("Off to town", "¿Van pa' %settlement%? No se molesten, 'tá bien"),
             ("<pre>Ruthless<mid>; font-size: 16px;'>Now", "<pre>Despiadado<mid>; font-size: 16px;'>Actual")]
    assert revisar(datos)["COMILLAS"] == []


def test_checks_avisa_de_ortografia_anterior_a_2010():
    from checks import revisar
    datos = [("He laughed", "Se rió de él"),
             ("The ex-hunter", "El ex-cazador"),
             ("The former beggar left", "El ex mendigo se fue"),
             ("'Go.'", "«Vete.»")]
    assert len(revisar(datos)["ORTOGRAFIA"]) == 4


def test_checks_avisa_de_rayas_incisos_millares_y_cargos():
    from checks import revisar
    datos = [("A", "Las criaturas \u2014gelatinosas\u2014 salen"),
             ("B", "Difunde tu - aparente - reputación"),
             ("C", "Reúne 2.000 coronas"),
             ("D", "Encuentras al Visir sentado en su trono con sus sirvientes")]
    assert len(revisar(datos)["ORTOGRAFIA"]) == 4


def test_checks_no_avisa_de_rangos_etiquetas_ni_nombres():
    from checks import revisar
    datos = [("A", "Inflige 15 - 40 de daño"),
             ("B", "Obituario - Mostrar ventajas"),
             ("C", "Reúne 10.000 coronas y 2000 más"),
             ("D", "La Capa del Emperador"),
             ("E", "Encuentras al visir sentado en su trono con sus sirvientes")]
    assert revisar(datos)["ORTOGRAFIA"] == []


def test_checks_no_avisa_de_la_ortografia_vigente():
    from checks import revisar
    datos = [("He laughed by the river", "Se rio junto al río"),
             ("A former prisoner of war", "Un ex prisionero de guerra y un exmendigo"),
             ("'Go...'", "«Vete...» y «ya»."),
             ("Extra pay", "Un extra por eso")]
    avisos = revisar(datos)
    assert avisos["ORTOGRAFIA"] == []
    assert avisos["TILDES"] == []


def test_checks_participio_con_token_de_genero_no_es_vosotros():
    from checks import revisar
    datos = [("Plant the banner", "Plantar el estandarte"),
             ("%commander% stands there", "%commander% está plantad%o_commander% ahí"),
             ("Plant it!", "¡Plantad el estandarte!")]
    assert len(revisar(datos)["REGISTRO"]) == 1


def _corpus_falso(tmp_path, secciones):
    """secciones: [(fichero, [(en, es), ...]), ...] -> ruta a un corpus minimo."""
    lineas = []
    for fichero, pares in secciones:
        lineas.append("    // FILE: scripts\\config\\%s" % fichero)
        for en, es in pares:
            lineas += ["    {", '        en = "%s"' % en, '        es = "%s"' % es, "    }"]
    ruta = tmp_path / "corpus_es.nut"
    ruta.write_text("\n".join(lineas) + "\n", encoding="utf-8")
    return ruta


def test_dup_vecino_detecta_valor_del_vecino_en_la_misma_tabla(tmp_path):
    """La firma real: Lindwurms se quedo con "Trols", el valor de Unholds."""
    from checks import dup_vecino
    ruta = _corpus_falso(tmp_path, [("strings.nut", [
        ("Direwolves", "Lobos huargo"),
        ("Lindwurms", "Trols"),
        ("Unholds", "Trols"),
    ])])
    avisos = dup_vecino(ruta)
    assert len(avisos) == 1
    assert "Lindwurms" in avisos[0] and "Unholds" in avisos[0]


def test_dup_vecino_ve_el_duplicado_que_una_tilde_tapaba(tmp_path):
    """Dos entradas que solo se diferencian en una tilde son la misma traduccion
    con una errata en alguna de las dos, no dos distintas. El comparador pliega
    los acentos para que salgan sin corregir el acento primero. Caso real:
    Nomad Camp y Nomad Encampment decian los dos "Campamento nomada", una con
    tilde y otra sin ella."""
    from checks import dup_vecino

    ruta = _corpus_falso(tmp_path, [("strings.nut", [
        ("Nomad Camp", "Campamento nómada"),
        ("Nomad Encampment", "Campamento nomada"),
    ])])
    avisos = dup_vecino(ruta)
    assert len(avisos) == 1
    assert "solo difieren" in avisos[0]
    assert "Nomad Camp" in avisos[0] and "Nomad Encampment" in avisos[0]


def test_dup_vecino_no_pliega_la_caja(tmp_path):
    """La caja se usa a proposito para distinguir las variantes en mayuscula que
    el juego mantiene aparte, asi que "el Perro" y "El Perro" NO son duplicado."""
    from checks import dup_vecino

    ruta = _corpus_falso(tmp_path, [("character_names.nut", [
        ("the Hound", "el Perro"),
        ("The Hound", "El Perro"),
    ])])
    assert dup_vecino(ruta) == []


def test_dup_vecino_ignora_tablas_distintas(tmp_path):
    """Compartir traduccion entre ficheros distintos es normal y no se avisa."""
    from checks import dup_vecino
    ruta = _corpus_falso(tmp_path, [
        ("strings.nut", [("Unholds", "Trols")]),
        ("item_names.nut", [("Trolls", "Trols")]),
    ])
    assert dup_vecino(ruta) == []


def test_tildes_avisa_siempre_de_las_formas_que_no_son_palabra():
    """El filtro de rareza deja escapar la forma mala cuando se repite mucho:
    "barbaro" salia 7 veces frente a 71 de "barbaro" con tilde y no se avisaba.
    Estas formas no son palabra en espaniol, asi que se avisan siempre."""
    from checks import revisar

    datos = [("A barbarian camp", "Campamento barbaro %d" % i) for i in range(20)]
    avisos = revisar(datos)["TILDES"]
    assert len(avisos) == 20
    assert "bárbaro" in avisos[0]


def test_variantes_avisa_de_rama_perdida():
    """El juego elige una rama al azar dentro de {a|b|c}. Si el espaniol tiene
    menos, la eleccion se descoloca."""
    from checks import revisar

    datos = [("{one|two|three}", "{uno|dos}")]
    avisos = revisar(datos)["VARIANTES"]
    assert len(avisos) == 1 and "pierde 1" in avisos[0]


def test_variantes_no_avisa_si_el_ingles_ya_viene_desparejado():
    """El propio juego trae textos con llaves desparejadas. Lo que importa es que
    el espaniol tenga la MISMA estructura que el ingles, no que este equilibrado:
    21 de 23 casos que parecian rotos lo estaban ya en ingles."""
    from checks import revisar

    datos = [("{a|b", "{a|b")]
    assert revisar(datos)["VARIANTES"] == []


def test_variantes_cuenta_las_llaves_codificadas():
    """El corpus guarda las llaves como \\x7b y \\x7d."""
    from checks import revisar

    datos = [("\\x7bone|two\\x7d", "{uno|dos}")]
    assert revisar(datos)["VARIANTES"] == []


def test_tokens_avisa_de_deformado_y_de_indefinido():
    """Un %token% deformado se le muestra crudo al jugador, y uno que el ingles
    no usa nunca no tiene con que rellenarse. Nadie lo vigilaba y un barrido de
    tildes dejo %región% por %region%."""
    from checks import revisar

    deformado = revisar([("Near %region%", "Cerca de %región%")])["TOKENS"]
    indefinido = revisar([("You see %name%", "Ves a %name% en %townname%")])["TOKENS"]
    assert len(deformado) == 1 and "%región%" in deformado[0]
    assert len(indefinido) == 1 and "%townname%" in indefinido[0]
    # el token deformado no cuenta ademas como texto recortado: el bueno no
    # falta, esta ahi mismo mal escrito
    assert revisar([("Near %region%", "Cerca de %región%")])["RECORTE"] == []


def test_tokens_calla_si_el_ingles_ya_usa_ese_token():
    """Repetir un token que el ingles usa en otra rama es seguro: el evento lo
    define. A veces es el espaniol corrigiendo al ingles, que en event_162
    escribe 'you meet with employer' sin los signos de porcentaje."""
    from checks import revisar

    datos = [("Meet employer. | %employer% pays you",
              "Reunete con %employer%. | %employer% te paga")]
    assert revisar(datos)["TOKENS"] == []


def test_recorte_separa_la_rama_resumida_de_la_rama_perdida():
    """Perder un token con las ramas cuadradas es la firma de una rama traducida
    en resumen, y se repara traduciendo, no tocando marcadores. Si ademas faltan
    ramas, el aviso no se emite: eso ya lo cuenta VARIANTES."""
    from checks import revisar

    resumida = revisar([("He speaks.%SPEECH_ON%Hello.%SPEECH_OFF%Then leaves.",
                         "Habla y luego se marcha.")])
    assert len(resumida["RECORTE"]) == 1 and "%SPEECH_ON%" in resumida["RECORTE"][0]
    assert resumida["TOKENS"] == []

    sin_rama = revisar([("Uno | dos con %name%", "Uno")])
    assert sin_rama["RECORTE"] == [] and sin_rama["TOKENS"] == []
    assert len(sin_rama["VARIANTES"]) == 1


def test_tokens_calla_cuando_coinciden():
    from checks import revisar

    assert revisar([("Near %region%, %name% waits", "%name% espera cerca de %region%")])["TOKENS"] == []


def test_tildes_no_mira_dentro_de_los_marcadores():
    """El interior de <captura>, %token% y [color=...] es sintaxis, no prosa.
    Avisar de que le falta una tilde lleva a romper el par: el nombre de la
    captura tiene que coincidir literalmente con el del ingles. Paso dos veces
    con <vision>."""
    from checks import revisar

    datos = [("Vision <vision:val_tag>", "Visión <vision>")] * 5
    assert revisar(datos)["TILDES"] == []


def test_tildes_no_avisa_de_homografos_protegidos():
    """"perdida" es participio y es correcta sin tilde; no debe avisarse aunque
    exista "perdida" con tilde como sustantivo."""
    from checks import revisar

    datos = [("Lost crypt", "Cripta perdida")]
    assert revisar(datos)["TILDES"] == []


def test_tildes_calla_con_el_subjuntivo_detras_de_una_subordinada():
    """"dondequiera que los encontraran" es subjuntivo y va sin tilde;
    "los encontraran maniana" seria futuro y la llevaria. Solo la subordinada
    los distingue, y sin esta regla dieciocho de veinte avisos eran formas
    perfectamente escritas que enterraban los dos defectos de verdad."""
    from checks import revisar

    # el canon se construye con lo que aparece diez veces o mas
    ruido = [("x", "Los encontrarán mañana en el bosque profundo")] * 10
    subjuntivo = [("Wherever", "Juraron vencerlos dondequiera que los encontraran")]
    assert revisar(ruido + subjuntivo)["TILDES"] == []

    # sin subordinada delante, el aviso sigue saliendo
    suelto = [("Later", "Los encontraran en el bosque profundo mañana")]
    assert len(revisar(ruido + suelto)["TILDES"]) == 1


def test_gt_align_empareja_anclas_y_sustituciones_del_mismo_tamano():
    """Dentro de un bloque igual, i con i. Dentro de un bloque sustituido del
    mismo tamano, tambien. Un hueco de tamanos distintos NO se empareja: eso es
    lo que evita resolver por descarte, que ya demostro ser conjetura."""
    from gt_align import alinea

    a = ["Ancla1", "Cambia", "Ancla2"]
    b = ["Ancla1", "Cambiado", "Ancla2"]
    pares, ambiguos = alinea(a, b)
    assert pares == [(0, 0), (1, 1), (2, 2)]
    assert ambiguos == 0


def test_gt_align_no_empareja_huecos_de_tamano_distinto():
    from gt_align import alinea

    a = ["Ancla1", "Uno", "Ancla2"]
    b = ["Ancla1", "Uno-a", "Uno-b", "Ancla2"]
    pares, ambiguos = alinea(a, b)
    assert (1, 1) not in pares          # el hueco no se resuelve
    assert (0, 0) in pares and (2, 3) in pares   # las anclas si
    assert ambiguos == 1


def test_dup_vecino_ignora_entradas_lejanas(tmp_path):
    """Fuera de la ventana ya no son vecinas: es sinonimia, no desplazamiento."""
    from checks import dup_vecino
    from checks import VENTANA_VECINO
    relleno = [("relleno %d" % i, "relleno %d" % i) for i in range(VENTANA_VECINO + 5)]
    ruta = _corpus_falso(tmp_path, [("strings.nut",
                                     [("Unholds", "Trols")] + relleno + [("Ogres", "Trols")])])
    assert dup_vecino(ruta) == []


def test_check_syntax_acepta_nut_valido_y_rechaza_roto(tmp_path):
    """Si hay interprete Squirrel, debe distinguir un .nut valido de uno roto.
    Sin interprete la comprobacion no aplica y el test se salta."""
    import pytest

    from check_syntax import comprueba, localiza_interprete
    if localiza_interprete() is None:
        pytest.skip("sin interprete Squirrel disponible")

    bueno = tmp_path / "bueno.nut"
    bueno.write_text('local pares = [{en = "Hello", es = "Hola"}];\n', encoding="utf-8")
    roto = tmp_path / "roto.nut"
    roto.write_text('local pares = [{en = "Hello", es = "Hola"};\n', encoding="utf-8")

    _, fallos_bueno = comprueba([bueno])
    assert fallos_bueno == []
    _, fallos_roto = comprueba([roto])
    assert len(fallos_roto) == 1


def test_load_blocks_devuelve_el_parser_como_estaba(tmp_path):
    """load_blocks toma prestados los globales de modulo de rosetta.py, asi que
    tiene que dejarlos como los encontro.

    Si no lo hace, el parser se queda en lang="es" con los acumuladores llenos y
    la suite de upstream falla al correr en el mismo proceso que la nuestra: sus
    tests esperan el idioma por defecto y un KNOWN_WORDS limpio.
    """
    import rosetta

    f = tmp_path / "fixture_es.nut"
    f.write_text(FIXTURE, encoding="utf-8")

    antes = {
        "lang": rosetta.OPTS["lang"],
        "quiet": rosetta.OPTS["quiet"],
        "known_words": set(rosetta.KNOWN_WORDS),
        "ref_blocks": dict(rosetta.REF_BLOCKS),
        "ref_pairs": dict(rosetta.REF_PAIRS),
        "dup_blocks": list(rosetta.DUP_BLOCKS),
    }

    assert len(load_blocks(f)) == 4

    assert rosetta.OPTS["lang"] == antes["lang"]
    assert rosetta.OPTS["quiet"] == antes["quiet"]
    assert set(rosetta.KNOWN_WORDS) == antes["known_words"]
    assert dict(rosetta.REF_BLOCKS) == antes["ref_blocks"]
    assert dict(rosetta.REF_PAIRS) == antes["ref_pairs"]
    assert list(rosetta.DUP_BLOCKS) == antes["dup_blocks"]


FIXTURE_DUPS = '''if (!("Rosetta" in getroottable())) return;

local rosetta = {
    mod = {id = "vanilla", version = "0.0.0"}
    author = "test"
    lang = "es"
}
local pairs = [
    {
        en = "Repetido"
        es = "Primero"
    }
    {
        en = "Repetido"
        es = "Segundo"
    }
    {
        en = "Unico"
        es = "Solo"
    }
]
::Rosetta.add(rosetta, pairs);
'''


def test_load_blocks_conserva_el_recuento_de_dups(tmp_path):
    """El recuento de `en` repetidos que informa el build tiene que sobrevivir a
    la restauracion del parser: rosetta.DUP_BLOCKS vuelve a su valor previo al
    salir del contexto, asi que el dato se guarda dentro."""
    from build_dist import DUPS_DEL_ULTIMO_LOAD

    f = tmp_path / "dups_es.nut"
    f.write_text(FIXTURE_DUPS, encoding="utf-8")

    bloques = load_blocks(f)
    assert len(bloques) == 2
    assert len(DUPS_DEL_ULTIMO_LOAD) == 1


def test_ui_addon_lleva_solo_ui_y_ningun_directorio(tmp_path):
    """El criterio que se verifico en partida: el zip del addon contiene solo
    ui/. Las fuentes van en carpeta suelta gfx/ porque el renderizador las carga
    por ruta de disco; metidas en el zip, el error de entrada/salida persiste
    (KNOWN_ISSUES, «Ruido en el log»). Sin entradas de directorio: el contenido del zip es
    exactamente la lista de ficheros."""
    import zipfile

    from build_ui_addon import construye

    destino = tmp_path / "addon.zip"
    arcos = construye(destino)
    assert arcos, "el addon no puede salir vacio"
    with zipfile.ZipFile(destino) as z:
        infos = z.infolist()
    assert [i.filename for i in infos] == arcos
    assert all(i.filename.startswith("ui/") for i in infos)
    assert all(i.filename.endswith((".js", ".css")) for i in infos)
    assert not any(i.is_dir() for i in infos)


def test_ui_addon_es_determinista(tmp_path):
    """Mismos fuentes, mismo artefacto byte a byte: las entradas llevan fecha
    fija. Asi se puede afirmar que lo construido es lo que se verifico, en vez
    de suponerlo."""
    from build_ui_addon import construye

    a, b = tmp_path / "a.zip", tmp_path / "b.zip"
    construye(a)
    construye(b)
    assert a.read_bytes() == b.read_bytes()


def test_ui_addon_rechaza_lo_que_no_es_ui(tmp_path):
    """Empaquetar algo que no sea ui/ tiene que romper el build, no colarse: el
    fallo solo se nota jugando."""
    import pytest

    from build_ui_addon import construye

    suelto = tmp_path / "misc.css"
    suelto.write_text("body {}", encoding="utf-8")
    with pytest.raises(SystemExit):
        construye(tmp_path / "addon.zip", [(suelto, "ui/mods/msu/css/misc.css"),
                                           (suelto, "gfx/fonts/cinzel/x.ttf")])


def test_ui_addon_no_distribuye_los_ficheros_excluidos(tmp_path):
    """Los dos .js que no se distribuyen no pueden reaparecer en src/ui: uno le
    quita al jugador el cuarto boton de velocidad del mapa y el otro es identico
    al del juego. Volver a meterlos es un fallo de construccion, no una
    regresion silenciosa."""
    import pytest

    from build_ui_addon import EXCLUIDOS, construye, ficheros

    presentes = {arco for _, arco in ficheros()}
    assert not (presentes & set(EXCLUIDOS)), "un excluido volvio a src/ui"

    # y si vuelve, el build aborta en vez de empaquetarlo
    arco = next(iter(EXCLUIDOS))
    suelto = tmp_path / "vuelto.js"
    suelto.write_text("// da igual el contenido", encoding="utf-8")
    with pytest.raises(SystemExit):
        construye(tmp_path / "addon.zip", [(suelto, arco)])


def _juego_falso(tmp_path, ficheros):
    """Un .dat de juego de mentira: un zip con las rutas ui/ que se le pidan."""
    import zipfile

    dat = tmp_path / "data_001.dat"
    with zipfile.ZipFile(dat, "w") as z:
        for arco, texto in ficheros.items():
            z.writestr(arco, texto)
    return dat


def _capa(tmp_path, ficheros):
    """Un src/ui de mentira con los .js que se le pidan."""
    raiz = tmp_path / "src" / "ui"
    for arco, texto in ficheros.items():
        p = raiz.parent / arco
        p.parent.mkdir(parents=True, exist_ok=True)
        p.write_text(texto, encoding="utf-8")
    return raiz


VANILLA_JS = """\
Modulo.prototype.crea = function ()
{
    this.mBoton = layout.createImageButton(Asset.PLAY, function ()
    {
        self.pulsa();
    });
    this.mTexto = $('<div>Day </div>');
};
"""


def test_drift_calla_si_solo_cambia_el_texto(tmp_path):
    """Traducir cambia literales, y eso no es deriva. Si esto no callara, la
    herramienta avisaria de los 36 ficheros y nadie la volveria a mirar."""
    import zipfile

    from check_ui_drift import revisa

    arco = "ui/screens/x.js"
    dat = _juego_falso(tmp_path, {arco: VANILLA_JS})
    src = _capa(tmp_path, {arco: VANILLA_JS.replace("Day ", "Dia ")})
    assert revisa(zipfile.ZipFile(dat), src) == []


def test_drift_ve_el_codigo_que_le_falta_a_nuestra_copia(tmp_path):
    """El fallo real que hay que cazar: el juego gana un boton y nuestra copia,
    mas vieja, lo tapa. Es lo que paso con el reloj de la barra superior."""
    import zipfile

    from check_ui_drift import CODIGO, revisa

    arco = "ui/screens/x.js"
    nuevo = VANILLA_JS.replace(
        "    this.mTexto",
        "    this.mBotonRapido = layout.createImageButton(Asset.FAST);\n"
        "    this.mTexto")
    dat = _juego_falso(tmp_path, {arco: nuevo})
    src = _capa(tmp_path, {arco: VANILLA_JS})

    avisos = revisa(zipfile.ZipFile(dat), src)
    assert [(c, a) for c, a, _, _ in avisos] == [(CODIGO, arco)]
    quita = avisos[0][2]
    assert quita == 1, "la linea que el juego tiene y nosotros no"


def test_drift_avisa_del_fichero_que_ya_no_traduce_nada(tmp_path):
    """Identico al del juego: peso muerto que congela esa copia en la siguiente
    actualizacion. Es el caso de character_screen_paperdoll_module.js."""
    import zipfile

    from check_ui_drift import SIN_TRADUCIR, revisa

    arco = "ui/screens/x.js"
    dat = _juego_falso(tmp_path, {arco: VANILLA_JS})
    src = _capa(tmp_path, {arco: VANILLA_JS})
    assert [c for c, _, _, _ in revisa(zipfile.ZipFile(dat), src)] == [SIN_TRADUCIR]


def test_drift_avisa_del_fichero_que_el_juego_ya_no_tiene(tmp_path):
    """Si el juego renombra o quita el modulo, nuestra copia no sustituye nada."""
    import zipfile

    from check_ui_drift import AUSENTE, revisa

    dat = _juego_falso(tmp_path, {"ui/screens/otro.js": VANILLA_JS})
    src = _capa(tmp_path, {"ui/screens/x.js": VANILLA_JS})
    assert [c for c, _, _, _ in revisa(zipfile.ZipFile(dat), src)] == [AUSENTE]


def test_drift_solo_acepta_el_aviso_con_las_cuentas_que_se_juzgaron():
    """Un aviso ya juzgado no vuelve a sonar, o se aprende a ignorar la
    herramienta. Pero si el juego mueve OTRA VEZ ese fichero, las cuentas
    cambian y tiene que reaparecer: por eso van fijadas."""
    from check_ui_drift import ACEPTADOS, CODIGO, SIN_TRADUCIR, esta_aceptado

    arco, (cuentas, motivo) = next(iter(ACEPTADOS.items()))
    assert motivo.strip(), "un aceptado sin motivo escrito no vale"
    assert esta_aceptado(CODIGO, arco, *cuentas)
    assert not esta_aceptado(CODIGO, arco, cuentas[0] + 1, cuentas[1])
    # y aceptar una divergencia de codigo no perdona las otras clases
    assert not esta_aceptado(SIN_TRADUCIR, arco, 0, 0)


def test_drift_no_hay_deriva_en_la_capa_que_se_distribuye():
    """La capa del repo cuadra con el juego, o el aviso esta juzgado. Si no hay
    juego a mano el test no aplica: no se puede comparar con nada."""
    import pytest

    from check_ui_drift import abre_datos, data_dir_del_env, esta_aceptado, revisa

    ruta = data_dir_del_env()
    if not ruta:
        pytest.skip("sin DATA_DIR en .env: no hay juego con el que comparar")
    _, zjuego = abre_datos(ruta)
    nuevos = [a for a in revisa(zjuego) if not esta_aceptado(*a)]
    assert nuevos == [], "deriva sin juzgar: %s" % nuevos


def test_los_dos_zips_y_los_dos_preloads_declaran_la_misma_version():
    """Una sola version del pack para todo lo que se distribuye. Si un preload
    se queda atras, el juego y MSU reportan una version que no es la del zip."""
    import re as _re

    from build_dist import PACK_VERSION, SRC
    from build_ui_addon import UI_VERSION

    assert UI_VERSION == PACK_VERSION
    # semver: X.Y.Z, con etiqueta de prerelease opcional (5.0.0-beta.1)
    assert _re.fullmatch(r"\d+\.\d+\.\d+(-[0-9A-Za-z.]+)?", PACK_VERSION), PACK_VERSION
    preloads = sorted((SRC / "scripts" / "!mods_preload").glob("*.nut"))
    assert len(preloads) == 2, preloads
    for p in preloads:
        m = _re.search(r'Version = "([^"]+)"', p.read_text(encoding="utf-8"))
        assert m and m.group(1) == PACK_VERSION, (p.name, m and m.group(1))
    # Y la línea del menú principal, que la escribe en JS
    portada = (SRC / "ui" / "mods" / "mod_battle_brothers_es" / "portada_es.js").read_text(encoding="utf-8")
    m = _re.search(r"var VERSION = '([^']+)'", portada)
    assert m and m.group(1) == PACK_VERSION, ("portada_es.js", m and m.group(1))


def test_la_ficha_de_msu_declara_la_version_del_juego_y_de_cada_mod():
    import re as _re

    import tomllib

    from build_dist import GAME_VERSION, MODS, SRC

    t = (SRC / "scripts" / "!mods_preload" / "mod_battle_brothers_es.nut").read_text(encoding="utf-8")
    assert _re.search(r'GameVersion = "([^"]+)"', t).group(1) == GAME_VERSION
    # Uno por mod, y ninguno olvidado: la 6.0.0 añadió tres y la ficha seguía
    # hablando solo de Legends y Stronghold.
    for mod_id in ("legends", "stronghold", "sellswords", "fantasybro", "reforged"):
        etiqueta = tomllib.loads(MODS["mod_" + mod_id].read_text(encoding="utf-8"))["etiqueta"]
        clave = mod_id.capitalize() + "Version"
        assert _re.search(clave + r' = "([^"]+)"', t).group(1) == etiqueta, mod_id
        assert "dorado(def.%s)" % clave in t, mod_id


RUNTIME_FALSO = r'''::Rosetta <- {
    ID = "mod_rosetta"
    Version = "%(version)s"

    patternRe = regexp(@"([^<]+)|<(\w+):(\w+)>")
    subRes = (function () {
        local open = @"\[[^\]]+\]", close = @"\[/[^\]]+\]";
        local res = {
%(tipos)s        }
        foreach (key in [%(contag)s])
            res[key + "_tag"] <- open + res[key] + close;

        return Table.mapValues(res, @(k, v) regexp(v));
    })()
    function validateRule(_lang, _rule) {
        local labels = {};
        %(extra)s
    }
    function parsePattern(_pat) {
        return Re.all(_pat, patternRe);
    }
    function parseReplacement(_str) {
        return Re.all(_str, replacePartRe);
    }
}
'''


def _runtime(tipos=("int", "val", "word", "str", "line", "tag", "img"),
             contag=('"int"', '"val"', '"str"'), version="0.4.0", extra=""):
    cuerpo = "".join("            %s = @\"x\"\n" % t for t in tipos)
    return RUNTIME_FALSO % {"tipos": cuerpo, "contag": " ".join(contag),
                            "version": version, "extra": extra}


def test_upstream_los_tipos_de_sub_del_runtime_real_son_los_que_build_dist_cree():
    """El espejo que de verdad importa. build_dist.SUBS es una copia a mano del
    subRes del runtime, y si upstream anade un tipo, el build empieza a mandar a
    cuarentena pares validos sin decir nada. Esto lo deriva del runtime y
    compara, asi que la copia no puede quedarse atras en silencio."""
    from build_dist import SUBS
    from check_upstream_drift import lee_runtime, subs_del_runtime

    texto, _ = lee_runtime()
    assert subs_del_runtime(texto) == SUBS


def test_upstream_ve_un_tipo_de_sub_nuevo():
    """Upstream anade un tipo: hay que enterarse, porque los pares que lo usen
    estan yendo a cuarentena siendo validos."""
    from check_upstream_drift import revisa

    avisos = revisa(_runtime(tipos=("int", "val", "word", "str", "line",
                                    "tag", "img", "date")))
    espejo = [a for a in avisos if a[0] == "ESPEJO"]
    assert len(espejo) == 1
    assert "date" in espejo[0][2]
    assert "cuarentena" in espejo[0][2]


def test_upstream_ve_un_tipo_de_sub_retirado():
    """El caso peligroso, y el mensaje tiene que decir por que: distribuiriamos
    pares que el runtime rechaza al cargar, y eso aborta la traduccion entera en
    la partida de quien lo instale."""
    from check_upstream_drift import revisa

    avisos = revisa(_runtime(tipos=("int", "val", "word", "str", "line", "tag")))
    espejo = [a for a in avisos if a[0] == "ESPEJO"]
    assert len(espejo) == 1
    assert "img" in espejo[0][2]
    assert "aborta" in espejo[0][2]


def test_upstream_ve_que_validateRule_ha_cambiado():
    """No se puede comparar una logica reimplementada con su original, asi que
    se fija el hash y se avisa. Un cambio no significa roto: significa ir a
    leerlo."""
    from check_upstream_drift import revisa

    avisos = revisa(_runtime(extra="if (algo) throw 'regla nueva';"))
    contratos = [a for a in avisos if a[0] == "CONTRATO"]
    assert any(q == "validateRule" for _, q, _ in contratos)


def test_upstream_ve_la_version_declarada_distinta():
    # Una version cualquiera que no sea la esperada, para que el test no
    # caduque cada vez que la adopcion de una release mueva el pin.
    from check_upstream_drift import revisa

    avisos = revisa(_runtime(version="9.9.9"))
    assert any(c == "VERSION" and "9.9.9" in d for c, _, d in avisos)


def test_upstream_falla_a_gritos_si_no_reconoce_el_bloque_subRes():
    """Un espejo que se queda a medias en silencio es peor que un error: manda
    pares buenos a cuarentena sin avisar. Si upstream reestructura ese bloque,
    esto tiene que romper."""
    import pytest

    from check_upstream_drift import subs_del_runtime

    with pytest.raises(SystemExit):
        subs_del_runtime("::Rosetta <- { Version = \"0.4.0\" }")


# --- shift_detect: deteccion de ventanas de corrimiento ---

def test_shift_tramos_agrupa_indices_seguidos_y_respeta_el_margen():
    """Un corrimiento aparece a saltos, no en bloque, asi que un hallazgo de un
    solo indice vale. Los que no llegan al margen no entran."""
    from shift_detect import tramos_positivos

    deltas = {0: 20.0, 1: 18.0, 2: 0.5, 3: 17.0, 4: None, 5: 16.0}
    assert tramos_positivos(deltas, 15.0) == [[0, 1], [3], [5]]
    assert tramos_positivos(deltas, 19.0) == [[0]]


def test_shift_puntua_ignora_los_enlaces_sin_apoyo():
    """El modelo se entrena con el corpus, corrimientos incluidos. Si una pareja
    de palabras sale de un solo par, ese par se avalaria a si mismo. Solo cuentan
    los enlaces atestiguados en dos pares o mas."""
    from shift_detect import APOYO_MIN, PISO, puntua

    t = {"madness": {"locura": 0.9, "escultor": 0.9}}
    apoyo = {("madness", "locura"): 14, ("madness", "escultor"): 1}

    con_apoyo = puntua(t, apoyo, ["madness"], ["locura"])
    sin_apoyo = puntua(t, apoyo, ["madness"], ["escultor"])
    assert APOYO_MIN == 2
    assert con_apoyo > sin_apoyo
    assert sin_apoyo == PISO, "sin apoyo tiene que caer al piso, no puntuar alto"
    assert puntua(t, apoyo, [], ["locura"]) is None


# Bloque de contexto: da apoyo cruzado a lobo/wolf y zorro/fox desde fuera de la
# tabla, que es lo que permite juzgarla sin que se avale a si misma.
CONTEXTO = [
    ("the wolf hunts alone tonight", "el lobo caza solo esta noche"),
    ("a wolf crosses the frozen river", "un lobo cruza el rio helado"),
    ("the wolf pack circles the camp", "la manada de lobo rodea el campamento"),
    ("the fox slips into the henhouse", "el zorro entra en el gallinero"),
    ("a fox watches from the bushes", "un zorro vigila desde los arbustos"),
    ("the fox escapes with a chicken", "el zorro escapa con una gallina"),
]


def test_shift_detecta_una_tabla_con_los_valores_cruzados():
    """La prueba que importa: dos entradas de una tabla con el valor de la otra.
    Es la firma del corrimiento, y el detector tiene que verla apoyandose en el
    lexico que aprendio FUERA de esa tabla."""
    from shift_detect import modelo, revisa

    tabla = [("Wolf", "Zorro"), ("Fox", "Lobo")]
    grupos = [("contexto.nut", CONTEXTO), ("tabla.nut", tabla)]
    t, apoyo = modelo(grupos)

    hallazgos = [h for h in revisa(grupos, t, apoyo) if h["fichero"] == "tabla.nut"]
    assert hallazgos, "no vio la tabla cruzada"
    propuestas = {(i, prop) for h in hallazgos for i, _, _, prop in h["pares"]}
    assert (0, "Lobo") in propuestas or (1, "Zorro") in propuestas


def test_shift_calla_con_una_tabla_bien_alineada():
    """Y no puede gritar cuando la tabla esta bien, o no sirve de nada."""
    from shift_detect import modelo, revisa

    tabla = [("Wolf", "Lobo"), ("Fox", "Zorro")]
    grupos = [("contexto.nut", CONTEXTO), ("tabla.nut", tabla)]
    t, apoyo = modelo(grupos)

    assert [h for h in revisa(grupos, t, apoyo) if h["fichero"] == "tabla.nut"] == []


# --- shift_window: ampliacion de hits hasta sus fronteras reales ---

CONTEXTO_VENTANA = [
    ("the wolf hunts alone", "el lobo caza solo"),
    ("a grey wolf howls", "un lobo gris aulla"),
    ("the fox is cunning", "el zorro es astuto"),
    ("a red fox flees", "un zorro rojo huye"),
    ("the bear sleeps in winter", "el oso duerme en invierno"),
    ("a brown bear roars", "un oso pardo ruge"),
    ("the deer runs through the forest", "el ciervo corre por el bosque"),
    ("a young deer grazes", "un ciervo joven pasta"),
]

# Corrimiento k=-1 sobre 1..3: el valor de cada una esta en la anterior.
# "Qux" y "Plonk" son unicos en el corpus: entradas ciegas, como Bloodthirster.
TABLA_CORRIDA = [
    ("Bear", "Oso"),      # 0 bien alineada
    ("Qux", "Lobo"),      # 1 ciega para si misma, fuente de la 2
    ("Wolf", "Zorro"),    # 2 corrida: su valor esta en 1
    ("Fox", "Plonk"),     # 3 corrida: su valor esta en 2
    ("Deer", "Ciervo"),   # 4 bien alineada: la recuperacion
]


def _ventana_sobre(tabla, semilla, k):
    from align_score import VACIAS_EN, VACIAS_ES, palabras
    from shift_detect import modelo, puntua
    from shift_window import crece

    grupos = [("contexto.nut", CONTEXTO_VENTANA), ("tabla.nut", tabla)]
    t, apoyo = modelo(grupos)
    pal = [(palabras(en, VACIAS_EN), palabras(es, VACIAS_ES))
           for en, es in tabla]
    base = [puntua(t, apoyo, pe, ps) for pe, ps in pal]
    return crece(t, apoyo, pal, base, semilla, k)


def test_ventana_atraviesa_ciegos_y_para_en_la_recuperacion():
    """El corazon de la idea: el crecimiento cruza entradas sin senial (la 1,
    'Qux', es ciega) y solo se detiene ante evidencia POSITIVA de que el vecino
    esta bien alineado (la 4, Deer/Ciervo, atestiguada). Ausencia de senial no
    es frontera."""
    from shift_window import APOYA, CIEGO, crece  # noqa: F401

    v = _ventana_sobre(TABLA_CORRIDA, semilla=2, k=-1)
    assert v["nucleo"] == [2, 3]
    assert v["ext_arriba"] == [1], "la ciega se cruza y queda como incierta"
    assert v["fronteras"][+1] == "recupera"
    assert v["fronteras"][-1] in ("recupera", "borde")


def test_reparacion_distingue_fuente_firme_incierta_y_sobrante():
    """La leccion de la primera aceptacion: a Madness (57) se le declaraba
    huerfana con 'Locura' ahi mismo, en la extension. Una fuente en zona
    incierta se propone, marcada para ratificar; huerfana es solo cuando la
    fuente cae en territorio bien alineado."""
    from shift_window import reparacion

    v = _ventana_sobre(TABLA_CORRIDA, semilla=2, k=-1)
    rep = reparacion(v, TABLA_CORRIDA)
    assert rep["mueve"] == [(3, "Plonk", "Zorro")]
    assert rep["mueve_incierto"] == [(2, "Zorro", "Lobo")]
    assert rep["huerfanas"] == []
    assert rep["sobrantes"] == [(3, "Plonk")]


def test_reparacion_declara_huerfana_cuando_la_fuente_es_de_otro():
    """Semilla manual (estilo censo) pegada a una frontera firme: la fuente de
    la entrada corrida pertenece a un vecino bien alineado y NO se puede tomar.
    Eso si es huerfana: su texto correcto no existe en el fichero."""
    from shift_window import reparacion

    tabla = [
        ("Deer", "Ciervo"),   # 0 bien alineada
        ("Bear", "Oso"),      # 1 bien alineada: su valor no es de nadie mas
        ("Wolf", "Zorro"),    # 2 semilla manual, k=-1: fuente en 1, vetada
        ("Fox", "Un zorro rojo huye"),  # relleno para que 3 no dispare
    ]
    v = _ventana_sobre(tabla, semilla=2, k=-1)
    rep = reparacion(v, tabla)
    assert rep["huerfanas"] == [(2, "Wolf")]
    assert rep["mueve"] == [] and rep["mueve_incierto"] == []
    assert rep["sobrantes"] == [(2, "Zorro")]


def test_ventanas_solapadas_con_k_distinto_quedan_en_conflicto():
    """Una insercion no produce dos desplazamientos distintos sobre el mismo
    tramo: si dos ventanas se solapan con k distinto, una es coincidencia
    semantica (el caso Sellsword's/Mercenary's) y decide el censo."""
    from shift_window import APOYA, CIEGO, marca_conflictos

    a = {"fichero": "f.nut", "k": -1, "estados": {5: APOYA, 6: CIEGO}}
    b = {"fichero": "f.nut", "k": 2, "estados": {6: APOYA}}
    c = {"fichero": "otro.nut", "k": 2, "estados": {6: APOYA}}
    marca_conflictos([a, b, c])
    assert a["conflictos"] == [2]
    assert b["conflictos"] == [-1]
    assert "conflictos" not in c


def test_censo_reconcilia_por_en_y_no_por_indice(tmp_path, monkeypatch):
    """El registro del censo no puede depender de la posicion del par: en cuanto
    alguien anada una entrada a un fichero, todo lo que va detras se desplaza y
    los veredictos apuntarian a entradas equivocadas, sin fallar a gritos.
    TAREA-cobertura mide precisamente eso y su precedente anadio 23 pares."""
    import blind_census as bc

    registro = tmp_path / "CENSO.tsv"
    registro.write_text(
        "fichero\tindice\tveredicto\ten\tes\tnota\n"
        "item_names.nut\t7\tok\tSword\tEspada\t\n",
        encoding="utf-8")
    monkeypatch.setattr(bc, "REGISTRO", registro)

    hecho = bc.lee_registro()
    assert hecho == {("item_names.nut", "Sword"): "ok"}

    # La misma entrada, ahora en la posicion 9 porque se anadieron dos pares
    # antes. Tiene que seguir contando como juzgada.
    filas = [("item_names.nut", 9, "Sword", "Espada", "juzgar"),
             ("item_names.nut", 10, "Axe", "Hacha", "juzgar")]
    assert bc.ventanas(filas, "item_names.nut", hecho) == [[10]]


def test_censo_escapa_los_saltos_de_linea_al_ir_y_al_volver():
    """Los valores del corpus llevan saltos de linea de verdad, no la secuencia
    \n, porque get_field los interpreta al leer. Sin escaparlos, un solo par con
    salto parte la fila del TSV y la cola se vuelve ilegible."""
    from blind_census import desescapa, escapa

    crudo = "linea uno\nlinea dos\tcon tabulador\\y barra"
    assert "\n" not in escapa(crudo) and "\t" not in escapa(crudo)
    assert desescapa(escapa(crudo)) == crudo


# measure_coverage.py necesita el arbol del juego, stdlib descomprimido y un
# interprete Squirrel para su medida real (como check_ui_drift.py y
# gt_align.py, es una excepcion a "ninguna necesita recursos externos"), asi
# que aqui solo se prueban las partes que no dependen de ellos: la
# agrupacion por familia, el parseo de la extraccion, y el cruce contra los
# cubos drop/wip del corpus (que si esta siempre disponible en el repo).

EXTRACCION_FIXTURE = '''    // FILE: /juego/scripts/items/weapons/dagger.nut
    {
        en = "Dagger"
        es = ""
    }
    {
        mode = "pattern"
        en = "<actor> gains <v> Experience"
        es = ""
    }
    // FILE: /juego/scripts/ui/screens/menu/main_menu_screen.nut
    {
        en = "Continue"
        es = ""
    }
'''


def test_medida_familia_es_el_primer_directorio_bajo_scripts():
    from measure_coverage import familia

    scripts_dir = Path("/juego/scripts")
    assert familia("/juego/scripts/items/weapons/dagger.nut", scripts_dir) == "items"
    assert familia("/juego/scripts/ui/screens/x.nut", scripts_dir) == "ui"
    # con separador de Windows, que es como los da rosetta.py -les en este repo
    assert familia(r"D:\juego\scripts\config\strings.nut",
                   Path(r"D:\juego\scripts")) == "config"


def test_medida_parsea_fichero_familia_modo_y_en_en_orden():
    from measure_coverage import parse_literales

    literales = parse_literales(EXTRACCION_FIXTURE, Path("/juego/scripts"))
    assert [(rel, fam, modo, en) for rel, fam, modo, en, in literales] == [
        ("items/weapons/dagger.nut", "items", "", "Dagger"),
        ("items/weapons/dagger.nut", "items", "pattern", "<actor> gains <v> Experience"),
        ("ui/screens/menu/main_menu_screen.nut", "ui", "", "Continue"),
    ]


def test_medida_corpus_pendiente_separa_estatico_de_patron_por_cubo():
    """Reusa el clasificador real de build_dist (dist/wip/drop), no una regla
    propia: si el corpus o build_dist cambian de forma, esto se entera por el
    mismo camino que build_dist en vez de quedarse ciego en silencio."""
    import build_dist
    from measure_coverage import corpus_pendiente

    static_en, drop_pattern_en, wip_pattern_en = corpus_pendiente()
    # Anclado al clasificador real, no a una cadena concreta: el caso que
    # usaba antes (Aalbek, toponimo en drop) dejo de ser pendiente cuando la
    # adjudicacion de vacios del 27/08 lo resolvio con es = en, y cualquier
    # otra cadena concreta caducaria igual. La invariante que si es estable:
    # los tres cubos juntos son exactamente los bloques no-dist con en.
    bloques = build_dist.load_blocks(build_dist.CORPUS)
    no_dist = [b for b in bloques
               if build_dist.classify(b) != "dist"
               and build_dist.get_field(b, "en") is not None]
    assert len(static_en) + len(drop_pattern_en) + len(wip_pattern_en) \
        == len(no_dist)
    assert all(isinstance(en, str) for en in static_en)
    assert all(isinstance(en, str) for en in drop_pattern_en)
    assert all(isinstance(en, str) for en in wip_pattern_en)


def test_medida_sin_mod_carga_solo_el_base_y_con_mod_el_base_y_el_suyo():
    """Un par de Legends no puede inflar la cifra del juego base; al medir
    Legends hacen falta los dos, porque Legends reutiliza textos del juego, y\n    claves.nut delante del suyo, como en el preload."""
    import pytest

    import build_dist
    from measure_coverage import PACK, objetivo

    assert objetivo() == ([build_dist.CORPUS], [PACK])
    legends = build_dist.CORPUS.parent / "mod_legends_es.nut"
    assert objetivo("mod_legends") == ([build_dist.CORPUS, legends],
                                       [PACK, PACK.parent / "claves.nut", PACK.parent / "mod_legends_es.nut"])
    with pytest.raises(SystemExit):
        objetivo("mod_que_no_existe")


def test_la_sonda_de_cobertura_carga_todos_los_packs_que_se_le_pasan(tmp_path, monkeypatch):
    """Con el runtime real: un literal de cada pack sale cubierto y uno que no
    está en ninguno sale hueco. Sin intérprete Squirrel o sin stdlib, se salta."""
    import pytest

    import measure_coverage
    from build_dist import cabecera, emit
    from check_syntax import localiza_interprete

    sq = localiza_interprete()
    if sq is None:
        pytest.skip("sin interprete Squirrel disponible")
    stdlib = _stdlib_descomprimido(tmp_path / "stdlib")
    if stdlib is None:
        pytest.skip("sin stdlib (STDLIB_DIR o DATA_DIR en .env)")
    base, mod = tmp_path / "base_es.nut", tmp_path / "mod_x_es.nut"
    emit(base, ['{\n    en = "Dagger"\n    es = "Daga"\n}'])
    emit(mod, ['{\n    en = "Legend sword"\n    es = "Espada de leyenda"\n}'], cabecera("mod_x", "1.2.3"))
    monkeypatch.setattr(measure_coverage, "DATOS_PROBE", tmp_path / "cov_literales.nut")
    literales = [("a.nut", "a", "", en) for en in ("Dagger", "Legend sword", "Nowhere")]
    measure_coverage.escribe_datos_probe(literales, [], [])
    salida = measure_coverage.corre_sonda(sq, stdlib, [base, mod])
    assert [l.split("\t")[1] for l in salida.splitlines() if l.strip()] == ["OK_DIRECTO", "OK_DIRECTO", "HUECO"]


def test_las_entradas_de_zip_no_dependen_del_sistema():
    """La CI construye en Linux los zips de la release, y tienen que ser los
    mismos byte a byte que los de Windows. zipfile rellena el sistema de origen
    segun la plataforma y la fecha segun el fichero; entrada_zip fija las dos."""
    from build_dist import FECHA_FIJA, entrada_zip

    info = entrada_zip("mod_battle_brothers_es/base_es.nut")
    assert info.create_system == 3
    assert info.date_time == FECHA_FIJA
    assert info.external_attr == 0o644 << 16


def test_el_modo_estricto_falla_solo_por_lo_que_debe():
    """La CI pasa --estricto. Tiene que fallar si sube un aviso, si hay
    cuarentena o pares sin traducir, o si no se pudo comprobar la sintaxis, y
    nada mas."""
    from build_dist import LINEA_BASE, problemas_estrictos

    assert problemas_estrictos(True, dict(LINEA_BASE), 0) == []
    assert problemas_estrictos(True, {k: 0 for k in LINEA_BASE}, 0) == []
    subido = dict(LINEA_BASE, TILDES=LINEA_BASE["TILDES"] + 1)
    assert len(problemas_estrictos(True, subido, 0)) == 1
    assert len(problemas_estrictos(True, dict(LINEA_BASE, CONTROL=1), 0)) == 1
    assert len(problemas_estrictos(False, dict(LINEA_BASE), 0)) == 1
    assert len(problemas_estrictos(True, dict(LINEA_BASE), 3)) == 1
    assert len(problemas_estrictos(True, dict(LINEA_BASE), 0, vacios=2)) == 1
    assert len(problemas_estrictos(True, None, 0)) == 1


def test_ningun_corpus_tiene_pares_vacios():
    """Un bloque con es = "" es una frase que sale en ingles. Hasta la 6.0.0
    doce de Legends y tres de Sellswords se quedaron asi, con su duda anotada,
    porque nada fallaba. Lo que no se muestra va como linea // en = "..."."""
    from build_dist import corpus_del_pack

    for c in corpus_del_pack():
        vacios = [b[:300] for b in load_blocks(c["ruta"]) if classify(b) == "drop"]
        assert vacios == [], c["id"]


def test_frases_compuestas(tmp_path):
    """Las frases que un mod arma por trozos, tal como llegan a la pantalla, con
    el Rosetta real y el orden de reglas del preload: su nota decia que un patron
    las cubria y no era asi, o el patron de otra se adelantaba y las dejaba a
    medias. La lista crece con lo que encuentre barrido_frases.py."""
    import pytest
    from barrido_frases import traduce
    from build_dist import IDS, REPO, cabecera, corpus_del_pack, emit
    from check_syntax import localiza_interprete

    if localiza_interprete() is None:
        pytest.skip("sin interprete Squirrel disponible")
    stdlib = _stdlib_descomprimido(tmp_path / "stdlib")
    if stdlib is None:
        pytest.skip("sin stdlib (STDLIB_DIR o DATA_DIR en .env)")
    packs = {}
    for c in corpus_del_pack():
        p = tmp_path / c["ruta"].name
        emit(p, [b for b in load_blocks(c["ruta"]) if classify(b) == "dist"], cabecera(c["id"], c["version"]))
        packs[c["id"]] = p
    lista = (REPO / "es_pack" / "tools" / "frases_compuestas.tsv").read_text(encoding="utf-8")
    filas = [x.split("\t") for x in lista.splitlines() if x and not x.startswith("#")]
    for mod in sorted({f[0] for f in filas}):
        mias = [f for f in filas if f[0] == mod]
        carga = [packs["vanilla"], IDS] + ([] if mod == "vanilla" else [
            REPO / "es_pack" / "src" / "mod_battle_brothers_es" / "claves.nut", packs[mod]])
        dadas = traduce([f[1].replace("\\n", "\n") for f in mias], carga, tmp_path, stdlib)
        for (_, en, es), (_, dada) in zip(mias, dadas):
            assert dada == es, (mod, en)


def test_los_finales_de_linea_de_windows_no_dejan_textos_en_ingles(tmp_path):
    """Visto en partida el 28/12: el zip de Sellswords trae strings.nut con
    finales de línea de Windows y sus descripciones de ventajas, que son cadenas
    @"..." de varias líneas, llegan con \\r\\n. El corpus las tiene con \\n y
    salían todas en inglés. El arreglo está en la regla de piezas.nut."""
    import pytest
    from barrido_frases import traduce
    from build_dist import REPO, cabecera, corpus_del_pack, emit
    from check_syntax import localiza_interprete

    if localiza_interprete() is None:
        pytest.skip("sin interprete Squirrel disponible")
    stdlib = _stdlib_descomprimido(tmp_path / "stdlib")
    if stdlib is None:
        pytest.skip("sin stdlib (STDLIB_DIR o DATA_DIR en .env)")
    packs, pares = [], []
    for c in corpus_del_pack():
        if c["id"] not in ("vanilla", "mod_legends", "mod_sellswords"):
            continue
        dist = [b for b in load_blocks(c["ruta"]) if classify(b) == "dist"]
        packs.append(tmp_path / c["ruta"].name)
        emit(packs[-1], dist, cabecera(c["id"], c["version"]))
        if c["id"] == "mod_sellswords":
            pares = [(get_field(b, "en"), get_field(b, "es")) for b in dist
                     if 'mode = "pattern"' not in b and "[u]Passive:[/u]" in b and get_field(b, "en").startswith("\n")]
    packs.insert(1, REPO / "es_pack" / "src" / "mod_battle_brothers_es" / "claves.nut")
    assert len(pares) > 40, len(pares)
    dadas = traduce([en.replace("\n", "\r\n") for en, _ in pares], packs, tmp_path, stdlib, dos_caminos=True)
    assert [d[1] for d in dadas] == [es.replace("\n", "\\n") for _, es in pares]


def test_el_modo_estricto_mide_cada_mod_contra_su_linea_base():
    """Issue #11: los avisos de Legends tienen su propia linea base."""
    from build_dist import LINEA_BASE_MODS, problemas_estrictos

    leg = LINEA_BASE_MODS["mod_legends"]
    assert problemas_estrictos(True, dict(leg), 0, leg) == []
    subido = dict(leg, RECORTE=leg["RECORTE"] + 1)
    assert len(problemas_estrictos(True, subido, 0, leg)) == 1
    # Las cifras de Legends no caben en la linea base del juego base.
    assert problemas_estrictos(True, dict(leg), 0) != []


def test_la_vigilancia_de_msu_ve_piezas_que_faltan_y_textos_sin_par(tmp_path):
    from check_msu_drift import Fuente, PIEZAS, piezas_que_faltan, textos_sin_par

    for fichero, texto, _ in PIEZAS:
        f = tmp_path / fichero
        f.parent.mkdir(parents=True, exist_ok=True)
        with f.open("a", encoding="utf-8") as h:
            h.write(texto + "\n")
    teclas = tmp_path / "msu" / "vanilla_mod" / "vanilla_keybinds.nut"
    teclas.parent.mkdir(parents=True, exist_ok=True)
    teclas.write_text('add("x", "Open the Map Screen", "ShowPopup")\n// "Comentado del todo"\n', encoding="utf-8")

    assert piezas_que_faltan(Fuente(tmp_path)) == []
    sin_par = textos_sin_par(Fuente(tmp_path), 'en = "Otro texto"\n')
    assert [s for s, _ in sin_par] == ["Open the Map Screen"]

    boton = tmp_path / "ui/mods/msu/ui_hooks/main_menu_module.js"
    boton.write_text(boton.read_text(encoding="utf-8").replace('"Mod Options"', '"Mod Settings"'), encoding="utf-8")
    assert [t for _, t, _ in piezas_que_faltan(Fuente(tmp_path))] == ['createTextButton("Mod Options"']


def test_cada_mod_tiene_su_corpus_y_el_preload_lo_carga_solo_si_esta():
    """El build mete en el zip un corpus por mod de MODS; si el preload no lo
    incluye, o lo incluye sin mirar si el mod está, la traducción no llega o
    se carga en partidas sin ese mod."""
    import re as _re

    from build_dist import CORPUS, MODS, SRC, corpus_del_pack

    corpus = corpus_del_pack()
    assert corpus[0]["ruta"] == CORPUS and corpus[0]["id"] == "vanilla"
    assert [c["id"] for c in corpus[1:]] == list(MODS)
    t = (SRC / "scripts" / "!mods_preload" / "mod_battle_brothers_es.nut").read_text(encoding="utf-8")
    for c in corpus[1:]:
        assert c["ruta"].is_file(), c["ruta"]
        # «7.2b» vale: Rosetta se queda con el número de delante al compararla.
        assert _re.fullmatch(r"\d+(\.\d+)*[a-z]?", c["version"]), c["version"]
        # Tras el mod, o antes si el mod compone sus textos mientras carga
        # (Reforged): la cola que lo nombra con > o < y que incluye su corpus.
        bloque = _re.search(r'mod\.queue\([^\n]*"[<>]%s"[^\n]*\n(?:(?!\n\}\);).)*?'
                            r'::include\("mod_battle_brothers_es/%s"\).*?\n\}\);'
                            % (c["id"], c["ruta"].stem), t, _re.S)
        assert bloque, "el preload no encola nada junto a %s" % c["id"]
        assert '::Hooks.hasMod("%s")' % c["id"] in bloque.group(0)
        assert '::include("mod_battle_brothers_es/%s")' % c["ruta"].stem in bloque.group(0)
    # El corpus base se sigue cargando siempre, fuera de cualquier cola.
    assert '\n::include("mod_battle_brothers_es/base_es");' in t


def test_la_cabecera_de_un_mod_declara_su_id_y_su_version(tmp_path):
    from build_dist import cabecera, emit

    out = tmp_path / "mod_x_es.nut"
    emit(out, ['{\n    en = "A"\n    es = "B"\n}'], cabecera("mod_x", "1.2.3"))
    texto = out.read_text(encoding="utf-8")
    assert 'mod = {id = "mod_x", version = "1.2.3"}' in texto
    assert texto.endswith("::Rosetta.add(rosetta, pairs);\n")


def test_feminizar_titulos():
    from titulos import feminizar

    casos = {
        "el Valiente": "la Valiente",          # -e, solo cambia el artículo
        "el Viejo": "la Vieja",                # -o
        "el Sanador": "la Sanadora",           # -or
        "el Soplón": "la Soplona",             # -ón
        "el Charlatán": "la Charlatana",       # -án
        "el Bailarín": "la Bailarina",         # -ín
        "el Lobo Solitario": "la Loba Solitaria",
        "el Cazador de Brujas": "la Cazadora de Brujas",  # corta en la preposición
        "el Hijo Secreto": "la Hija Secreta",
        "el Secreto": "la Secreto",            # sustantivo, invariable
        "El Torbellino": "La Torbellino",
        "el Que no Muere": "la Que no Muere",
        "el Sin Techo": "la Sin Techo",
        "el Príncipe del Desierto": "la Princesa del Desierto",  # irregular
        "el Barón Ladrón": "la Baronesa Ladrona",
        "el Hombre Cabra": "la Mujer Cabra",
        "el Mayor": "la Mayor",                # invariable
        "el Martillo": "la Martillo",
        "el Buitre Dorado": "la Buitre Dorado",  # tras una invariable, se corta
        "el Águila": "el Águila",              # a tónica: no cambia
        "El Lobo Solitario": "La Loba Solitaria",  # «The X» de las listas
        "El Titán": "La Titán",
        "El Águila": "El Águila",
    }
    for masc, fem in casos.items():
        assert feminizar(masc) == fem, masc
    assert feminizar("Dedo Negro") is None
    assert feminizar("el alcalde") is None


def test_la_tabla_de_titulos_sale_de_los_corpus_y_sus_excepciones_se_usan():
    """Cada excepción tiene que corresponder a un título que existe: si el
    corpus cambia y deja de usarla, sobra; y la tabla no recoge pares que no
    sean «the X» → «el X» o «The X» → «El X». Los 27 títulos de caballero
    errante que Legends toma de LadyTitles entran en masculino y salen en
    femenino (duda 4 de la revisión de listas)."""
    from build_dist import corpus_del_pack
    from titulos import EXCEPCIONES, INVARIABLES, tabla

    pares = [(get_field(b, "en"), get_field(b, "es"))
             for c in corpus_del_pack() for b in load_blocks(c["ruta"])]
    t = tabla(pares)
    assert t["el Valiente"] == "la Valiente"
    assert t["el Penitente"] == "la Penitente"
    assert t["el Blanco"] == "la Blanca"  # «the White», de la vidente de Legends
    assert t["El Centinela"] == "La Centinela"
    assert t["El Misericordioso"] == "La Misericordiosa"
    assert t["El Unicornio"] == "La Unicornio"
    assert all((m.startswith("el ") and f.startswith("la ")) or (m.startswith("El ") and f.startswith("La "))
               for m, f in t.items())
    assert not any("." in m for m in t)  # las frases que empiezan por «El» no entran
    palabras = {p for m in t for p in m.split(" ")}
    assert set(EXCEPCIONES) - palabras == set()
    assert INVARIABLES <= {es for _, es in pares}
    assert not INVARIABLES & set(t)
    assert tabla([("Brave", "el Valiente"), ("the %x%", "el Valiente")]) == {}


def test_sonda_del_enganche_con_legends(tmp_path):
    """Corre sq_probe_legends.nut: los tokens castellanos salen con el género
    de cada personaje del código real de Legends, y los títulos solo pasan a
    femenino para las mujeres. Necesita la fuente de Legends (lotes.py extraer)
    y un intérprete Squirrel; sin ellos, se salta."""
    import os
    import subprocess

    import pytest

    from build_dist import REPO
    from check_syntax import localiza_interprete
    from titulos import emite, tabla

    sq = localiza_interprete()
    legends = REPO / "es_pack" / "legends" / "fuente"
    if sq is None:
        pytest.skip("sin interprete Squirrel disponible")
    if not (legends / "mod_legends" / "config" / "z_legends_language.nut").is_file():
        pytest.skip("sin la fuente de Legends (lotes.py extraer)")
    nut = tmp_path / "titulos_es.nut"
    nut.write_bytes(emite(tabla([("the Brave", "el Valiente"),
                                 ("the Old Wolf", "el Viejo Lobo"),
                                 ("the White", "el Blanco")])).encode("utf-8"))
    env = dict(os.environ, ROSETTA_DIR=str(REPO), LEGENDS_DIR=str(legends), TITULOS_NUT=str(nut))
    r = subprocess.run([str(sq), str(REPO / "es_pack" / "tools" / "sq_probe_legends.nut")],
                       capture_output=True, env=env)
    salida = (r.stdout + r.stderr).decode("utf-8", errors="replace")
    assert "FALLOS: 0" in salida, salida


def test_los_enganches_de_clase_base_aceptan_clases_sin_m():
    """Corre sq_probe_legends_herencia.nut. Legends 20 tiene hijas de skill que
    no declaran m, y los ::mods_hookBaseClass de legends.nut leían o.m al subir
    por la herencia: el error impedía cargar esos scripts de Legends
    (legend_demon_hound_aura_source_effect, legend_rss_radiance_effect). No
    necesita la fuente de Legends; sin intérprete Squirrel, se salta."""
    import os
    import subprocess

    import pytest

    from build_dist import REPO
    from check_syntax import localiza_interprete

    sq = localiza_interprete()
    if sq is None:
        pytest.skip("sin interprete Squirrel disponible")
    env = dict(os.environ, ROSETTA_DIR=str(REPO))
    r = subprocess.run([str(sq), str(REPO / "es_pack" / "tools" / "sq_probe_legends_herencia.nut")],
                       capture_output=True, env=env, timeout=300)
    salida = (r.stdout + r.stderr).decode("utf-8", errors="replace")
    assert "FALLOS: 0" in salida, salida


def _stdlib_descomprimido(destino):
    """stdlib para la sonda con el runtime real: STDLIB_DIR, o el stdlib.zip de la
    carpeta data del juego (DATA_DIR) descomprimido en un temporal."""
    import zipfile

    from measure_coverage import _valor_env

    v = _valor_env("STDLIB_DIR")
    if v and Path(v).is_dir():
        return Path(v)
    data = _valor_env("DATA_DIR")
    z = Path(data) / "stdlib.zip" if data else None
    if z is None or not z.is_file():
        return None
    with zipfile.ZipFile(z) as f:
        f.extractall(destino)
    return destino


def test_sonda_de_las_frases_que_compone_stronghold(tmp_path):
    """Corre sq_probe_stronghold.nut con el runtime real de Rosetta y los pares
    que irían al zip: el texto entero del evento de entrada, el nombre de la base
    y los patrones con nivel o dirección salen en castellano. Necesita un
    intérprete Squirrel y stdlib; sin ellos, se salta."""
    import os
    import subprocess

    import pytest

    from build_dist import IDS, REPO, SRC, cabecera, corpus_del_pack, emit
    from check_syntax import localiza_interprete

    sq = localiza_interprete()
    if sq is None:
        pytest.skip("sin interprete Squirrel disponible")
    stdlib = _stdlib_descomprimido(tmp_path / "stdlib")
    if stdlib is None:
        pytest.skip("sin stdlib (STDLIB_DIR o DATA_DIR en .env)")
    packs = []
    for c in corpus_del_pack():
        if c["id"] not in ("vanilla", "mod_legends", "mod_stronghold"):
            continue
        p = tmp_path / c["ruta"].name
        emit(p, [b for b in load_blocks(c["ruta"]) if classify(b) == "dist"], cabecera(c["id"], c["version"]))
        packs.append(p)
    packs.insert(1, IDS)
    packs.insert(2, REPO / "es_pack" / "src" / "mod_battle_brothers_es" / "claves.nut")
    preload = (SRC / "scripts" / "!mods_preload" / "mod_battle_brothers_es.nut").read_text(encoding="utf-8")
    bloque = re.search(r"::BattleBrothersEs\.ordenaReglas <- function \(\) \{.*?\n\};\n", preload, re.S)
    assert bloque, "el preload perdió ordenaReglas"
    orden = tmp_path / "orden.nut"
    orden.write_bytes(bloque.group(0).encode("utf-8"))
    env = dict(os.environ, ROSETTA_DIR=str(REPO), STDLIB_DIR=str(stdlib),
               SONDA_PACKS=";".join(str(p) for p in packs), SONDA_ORDEN=str(orden))
    r = subprocess.run([str(sq), str(REPO / "es_pack" / "tools" / "sq_probe_stronghold.nut")],
                       capture_output=True, env=env)
    salida = (r.stdout + r.stderr).decode("utf-8", errors="replace")
    assert "FALLOS: 0" in salida, salida[-6000:]


def test_sonda_de_los_nombres_con_titulo(tmp_path):
    """Corre sq_probe_titulos.nut con el runtime real de Rosetta y los pares que
    irían al zip: los nombres que el juego compone con el título pegado (caso
    44 de los hooks) salen con el título en castellano. Necesita un intérprete
    Squirrel y stdlib; sin ellos, se salta."""
    import os
    import subprocess

    import pytest

    from build_dist import IDS, REPO, cabecera, corpus_del_pack, emit
    from check_syntax import localiza_interprete

    sq = localiza_interprete()
    if sq is None:
        pytest.skip("sin interprete Squirrel disponible")
    stdlib = _stdlib_descomprimido(tmp_path / "stdlib")
    if stdlib is None:
        pytest.skip("sin stdlib (STDLIB_DIR o DATA_DIR en .env)")
    packs = []
    for c in corpus_del_pack():
        if c["id"] != "vanilla":
            continue
        p = tmp_path / c["ruta"].name
        emit(p, [b for b in load_blocks(c["ruta"]) if classify(b) == "dist"], cabecera(c["id"], c["version"]))
        packs.append(p)
    packs.append(IDS)
    env = dict(os.environ, ROSETTA_DIR=str(REPO), STDLIB_DIR=str(stdlib),
               SONDA_PACKS=";".join(str(p) for p in packs))
    r = subprocess.run([str(sq), str(REPO / "es_pack" / "tools" / "sq_probe_titulos.nut")],
                       capture_output=True, env=env)
    salida = (r.stdout + r.stderr).decode("utf-8", errors="replace")
    assert "FALLOS: 0" in salida, salida[-6000:]


def test_la_capa_js_de_stronghold_cubre_su_tabla_de_textos(tmp_path):
    """Corre js_probe_stronghold.js con node: ninguna hoja de Stronghold.Text
    (ui/mods/const/stronghold_text.js del mod) sigue en inglés tras cargar
    stronghold_es.js, cada traducción conserva sus marcas y la tabla castellana
    no tiene claves que el mod ya no tenga. La tabla sale del zip fijado en
    es_pack/stronghold/fuente.toml. Sin node o sin el zip en DATA_DIR, se salta."""
    import shutil
    import subprocess
    import tomllib
    import zipfile

    import pytest

    from build_dist import REPO, SRC
    from measure_coverage import _valor_env

    node = shutil.which("node")
    if node is None:
        pytest.skip("sin node")
    fuente = tomllib.loads((REPO / "es_pack" / "stronghold" / "fuente.toml").read_text(encoding="utf-8"))
    data = _valor_env("DATA_DIR")
    z = Path(data) / fuente["zip"] if data else None
    if z is None or not z.is_file():
        pytest.skip("sin el zip de Stronghold en DATA_DIR")
    texto = tmp_path / "stronghold_text.js"
    with zipfile.ZipFile(z) as f:
        texto.write_bytes(f.read("ui/mods/const/stronghold_text.js"))
    r = subprocess.run([node, str(REPO / "es_pack" / "tools" / "js_probe_stronghold.js"), str(texto),
                        str(SRC / "ui" / "mods" / "mod_battle_brothers_es" / "stronghold_es.js")],
                       capture_output=True)
    salida = (r.stdout + r.stderr).decode("utf-8", errors="replace")
    assert "FALLOS: 0" in salida, salida


def test_la_pausa_de_reforged_sale_en_castellano():
    """Corre js_probe_reforged.js con node y el JS del mod. Sin node o sin la
    fuente de Reforged (lotes.py extraer), se salta."""
    import shutil
    import subprocess

    import pytest

    from build_dist import REPO, SRC

    node = shutil.which("node")
    js = REPO / "es_pack" / "reforged" / "fuente" / "ui" / "mods" / "mod_reforged" / "js_hooks" / "screens" / "tactical" / "tactical_screen.js"
    if node is None or not js.is_file():
        pytest.skip("sin node o sin la fuente de Reforged (lotes.py extraer)")
    r = subprocess.run([node, str(REPO / "es_pack" / "tools" / "js_probe_reforged.js"), str(js),
                        str(SRC / "ui" / "mods" / "mod_battle_brothers_es" / "reforged_es.js")], capture_output=True)
    salida = (r.stdout + r.stderr).decode("utf-8", errors="replace")
    assert "FALLOS: 0" in salida, salida


def test_sonda_de_los_textos_que_monta_sellswords(tmp_path):
    """Corre sq_probe_sellswords.nut con el runtime real de Rosetta y los pares
    que irían al zip: las descripciones de ventajas que Sellswords retoca (las
    Spec*, Ligero) salen con el castellano de sus trozos, las plantillas de
    ::SSU.text se rellenan en castellano, y los textos que compone a trozos (arena, Muscularity, Sobrecarga)
    casan con su patrón. Necesita un intérprete Squirrel y stdlib; sin ellos,
    se salta."""
    import json
    import os
    import subprocess

    import pytest

    from build_dist import IDS, REPO, SRC, cabecera, corpus_del_pack, emit
    from check_syntax import localiza_interprete
    from lotes import bloques

    sq = localiza_interprete()
    if sq is None:
        pytest.skip("sin interprete Squirrel disponible")
    stdlib = _stdlib_descomprimido(tmp_path / "stdlib")
    if stdlib is None:
        pytest.skip("sin stdlib (STDLIB_DIR o DATA_DIR en .env)")
    packs = []
    for c in corpus_del_pack():
        p = tmp_path / c["ruta"].name
        emit(p, [b for b in load_blocks(c["ruta"]) if classify(b) == "dist"], cabecera(c["id"], c["version"]))
        packs.append(p)
    packs.insert(1, IDS)
    packs.insert(2, REPO / "es_pack" / "src" / "mod_battle_brothers_es" / "claves.nut")
    preload = (SRC / "scripts" / "!mods_preload" / "mod_battle_brothers_es.nut").read_text(encoding="utf-8")
    bloque = re.search(r"::BattleBrothersEs\.ordenaReglas <- function \(\) \{.*?\n\};\n", preload, re.S)
    assert bloque, "el preload perdió ordenaReglas"
    orden = tmp_path / "orden.nut"
    orden.write_bytes(bloque.group(0).encode("utf-8"))

    corpus = REPO / "es_pack" / "corpus"
    leg = {b.contexto: b for b in bloques((corpus / "mod_legends_es.nut").read_text(encoding="utf-8")) if b.es}
    sq_str = lambda s: json.dumps(s, ensure_ascii=False)
    casos = []
    # Spec*: la frase que SSU cambia, en inglés y en el castellano de Legends.
    for spec in ("SpecAxe", "SpecHammer", "SpecMace", "SpecPolearm", "SpecSpear"):
        b = leg["::Const.Strings.PerkDescription." + spec]
        en = b.en.replace("no longer has a penalty", "has a reduced penalty").replace(
            "no longer have a penalty", "have a reduced penalty")
        es = b.es.replace("ya no tiene penalización", "tiene una penalización reducida").replace(
            "ya no tienen penalización", "tienen una penalización reducida")
        assert en != b.en and es != b.es, spec
        if spec == "SpecMace":
            en = en.replace("now has [color=%positive%]75%[/color] to apply",
                            "now has [color=%positive%]35%[/color] chance to apply")
            es = es.replace("[color=%skill%]Represalia[/color] ahora tiene un [color=%positive%]75%",
                            "[color=%skill%]Represalia[/color] ahora tiene un [color=%positive%]35%")
        casos.append([spec + " con la frase de SSU", en, es, "ventaja"])
    ligero = leg["::Const.Strings.PerkDescription.Nimble"]
    casos.append(["Ligero con el tope de SSU",
                  ligero.en.replace("head armor above 15.", "head armor above 15, and is gone at 20."),
                  ligero.es.replace("por encima de 15.", "por encima de 15, y desaparece al llegar a 20."), "ventaja"])
    assert casos[-1][1] != ligero.en and casos[-1][2] != ligero.es
    cabeza = leg["::Const.Strings.PerkDescription.SpecAxe"]
    # Los textos que SSU suma al crear el evento del alce y el origen nómada.
    ssu = {b.contexto: b for b in bloques((corpus / "mod_sellswords_es.nut").read_text(encoding="utf-8"))}
    cadena = lambda k: ssu["::SSU.Strings." + k]
    pista = cadena("tundra_elk_destroyed_event.Hint")
    viejo, nueva, sucios = (cadena("legends_nomad_scenario." + k)
                            for k in ("InterloperOld", "InterloperNew", "DirtyFighters"))
    alce = leg["tundra_elk_destroyed_event.o.create.::Legends.Screens.hook()._screen.Text"]
    nomada = next(b for b in bloques((corpus / "mod_legends_es.nut").read_text(encoding="utf-8"))
                  if b.contexto == "legends_nomad_scenario.create.m.Description" and viejo.en in b.en)
    assert viejo.es in nomada.es, "InterloperOld no es un trozo del origen nómada castellano"
    monta = lambda x, v, n, s: x.replace(v, n)[:-len("[/p]")] + "\n" + s + "[/p]"
    casos += [["alce de la tundra con la pista de SSU", alce.en + pista.en, alce.es + pista.es, "patron"],
              ["origen nómada con las frases de SSU", monta(nomada.en, viejo.en, nueva.en, sucios.en),
               monta(nomada.es, viejo.es, nueva.es, sucios.es), "nomada"]]
    # Sin par, el texto sigue entero en inglés, sin mezclar.
    sin_par = cabeza.en + "\n\n\n• Otra cola sin par.\n"
    casos.append(["texto de ventaja sin par se queda igual", sin_par, sin_par, "ventaja"])
    # Patrones de los textos compuestos.
    pos, neg = "[color=%positive%]", "[color=%negative%]"
    casos += [[t, en, es, "patron"] for t, en, es in [
        ("arena, días y horas", "New fight in 2 days and 5 hours", "Nuevo combate en 2 días y 5 horas"),
        ("arena, un día", "New fight in 1 day and 23 hours", "Nuevo combate en 1 día y 23 horas"),
        ("arena, horas", "New fight in 7 hours", "Nuevo combate en 7 horas"),
        ("Muscularity, daga",
         "Bonus damage based on current Hitpoints and equipped Weapon:\n• At most %s12[/color] (3 AP or less)" % pos,
         "Daño adicional según los Puntos de vida actuales y el arma equipada:\n• Como máximo %s12[/color] (3 PA o menos)" % pos),
        ("Muscularity, resto de armas",
         "Bonus damage based on current Hitpoints and equipped Weapon:\n• At most %s20[/color] (5 AP or less)\n"
         "• At least %s34[/color] (6 AP or more)" % (pos, pos),
         "Daño adicional según los Puntos de vida actuales y el arma equipada:\n• Como máximo %s20[/color] (5 PA o menos)\n"
         "• Como mínimo %s34[/color] (6 PA o más)" % (pos, pos)),
        ("Sobrecarga", "Encumbrance%s (-12.5[/color]  %s3[/color]%s)[/color]" % (neg, pos, neg),
         "Sobrecarga%s (-12.5[/color]  %s3[/color]%s)[/color]" % (neg, pos, neg)),
    ]]
    texto = "::ssuStrings <- {tundra_elk_destroyed_event = {Hint = %s}, legends_nomad_scenario = " % sq_str(pista.en)
    texto += "{InterloperOld = %s, InterloperNew = %s, DirtyFighters = %s}, " % tuple(map(sq_str, (viejo.en, nueva.en, sucios.en)))
    acero = [cadena("ssu_higgarian_weapon." + k).en for k in ("Name", "Description")]
    texto += "ssu_higgarian_weapon = {Name = %s, Description = %s}};\n" % tuple(map(sq_str, acero))
    texto += "::casos <- [\n%s\n];\n" % ",\n".join("[%s]" % ", ".join(map(sq_str, c)) for c in casos)
    f_casos = tmp_path / "casos.nut"
    f_casos.write_bytes(texto.encode("utf-8"))
    env = dict(os.environ, ROSETTA_DIR=str(REPO), STDLIB_DIR=str(stdlib), SONDA_PACKS=";".join(str(p) for p in packs),
               SONDA_ORDEN=str(orden), SONDA_CASOS=str(f_casos))
    r = subprocess.run([str(sq), str(REPO / "es_pack" / "tools" / "sq_probe_sellswords.nut")],
                       capture_output=True, env=env)
    salida = (r.stdout + r.stderr).decode("utf-8", errors="replace")
    assert "FALLOS: 0" in salida, salida[-6000:]


def test_sonda_de_los_avisos_de_compatibilidad_de_legends(tmp_path):
    """Corre sq_probe_msu_avisos.nut con el runtime real de Rosetta, los pares
    que irían al zip y el compat.nut real de Legends 20: los avisos de mods
    incompatibles de la ventana de MSU salen en castellano, también con la
    frase de recambio detrás, aunque se manden antes de instalar el enganche.
    El popup es el popup.nut real de MSU, una tabla y no una instancia.
    Necesita la fuente de Legends 20, mod_msu.zip en DATA_DIR, un intérprete
    Squirrel y stdlib."""
    import os
    import subprocess
    import zipfile

    import pytest

    from build_dist import IDS, REPO, cabecera, corpus_del_pack, emit
    from check_syntax import localiza_interprete
    from measure_coverage import _valor_env

    sq = localiza_interprete()
    legends = REPO / "es_pack" / "legends" / "fuente"
    if sq is None:
        pytest.skip("sin interprete Squirrel disponible")
    if not (legends / "mod_legends" / "compat.nut").is_file():
        pytest.skip("sin la fuente de Legends 20 (lotes.py extraer)")
    msu = Path(_valor_env("DATA_DIR") or ".") / "mod_msu.zip"
    if not msu.is_file():
        pytest.skip("sin mod_msu.zip en DATA_DIR")
    popup = tmp_path / "popup.nut"
    with zipfile.ZipFile(msu) as z:
        popup.write_bytes(z.read("scripts/mods/msu/popup.nut"))
    stdlib = _stdlib_descomprimido(tmp_path / "stdlib")
    if stdlib is None:
        pytest.skip("sin stdlib (STDLIB_DIR o DATA_DIR en .env)")
    packs = []
    for c in corpus_del_pack():
        p = tmp_path / c["ruta"].name
        emit(p, [b for b in load_blocks(c["ruta"]) if classify(b) == "dist"], cabecera(c["id"], c["version"]))
        packs.append(p)
    packs.insert(1, IDS)
    packs.insert(2, REPO / "es_pack" / "src" / "mod_battle_brothers_es" / "claves.nut")
    env = dict(os.environ, ROSETTA_DIR=str(REPO), STDLIB_DIR=str(stdlib), LEGENDS_DIR=str(legends),
               MSU_POPUP=str(popup), SONDA_PACKS=";".join(str(p) for p in packs))
    r = subprocess.run([str(sq), str(REPO / "es_pack" / "tools" / "sq_probe_msu_avisos.nut")],
                       capture_output=True, env=env)
    salida = (r.stdout + r.stderr).decode("utf-8", errors="replace")
    assert "FALLOS: 0" in salida, salida[-6000:]


def test_sonda_de_la_cadena_de_enganches_con_legends():
    """Corre sq_probe_cadena_legends.nut: con el fichero de hooks real del pack
    y los .nut reales de Legends 20 que tocan sus clases, en el orden de
    registro de Modern Hooks, ninguna función del pack queda debajo de una
    sustitución de Legends ni envuelta por Legends sin un motivo anotado en la
    sonda. Necesita la fuente de Legends 20 y un intérprete Squirrel."""
    import os
    import re
    import subprocess

    import pytest

    from build_dist import REPO
    from check_syntax import localiza_interprete

    sq = localiza_interprete()
    legends = REPO / "es_pack" / "legends" / "fuente" / "mod_legends"
    if sq is None:
        pytest.skip("sin interprete Squirrel disponible")
    if not (legends / "load.nut").is_file():
        pytest.skip("sin la fuente de Legends 20 (lotes.py extraer)")
    hooks = REPO / "es_pack" / "src" / "scripts" / "!mods_preload" / "mod_battle_brothers_es_hooks.nut"
    clases = set(re.findall(r'"scripts/([\w/]+)"', hooks.read_text(encoding="utf-8")))
    # Los directorios en el orden de mod_legends/load.nut; load.nut al final,
    # que registra su enganche de main_menu_screen después de incluirlos.
    ficheros, vistos = [], set()
    for d in ["!!config", "!config/outfit", "!config", "config", "helper", "system", "register", "hooks"]:
        for f in sorted((legends / d).rglob("*.nut"), key=lambda p: p.as_posix().lower()):
            if f in vistos:
                continue
            vistos.add(f)
            texto = f.read_text(encoding="utf-8", errors="replace")
            if any(f'"{c}"' in texto for c in clases):
                ficheros.append(f)
    ficheros.append(legends / "load.nut")
    assert len(ficheros) > 30, ficheros
    env = dict(os.environ, HOOKS_NUT=str(hooks), LEGENDS_HOOKS=";".join(str(f) for f in ficheros))
    r = subprocess.run([str(sq), str(REPO / "es_pack" / "tools" / "sq_probe_cadena_legends.nut")],
                       capture_output=True, env=env)
    salida = (r.stdout + r.stderr).decode("utf-8", errors="replace")
    assert "FALLOS: 0" in salida, salida[-6000:]
    assert "AVISO" not in salida, salida[-6000:]


def test_sonda_de_la_pantalla_de_ajustes_con_legends(tmp_path):
    """Corre js_probe_msu_ajustes.js con node: con el msu_new_campaign_dialog.js
    real de Legends (de su zip en DATA_DIR), la pantalla de ajustes dice
    «Ajustes de mods» y «Aceptar», y la página de campaña nueva «Nueva campaña»
    y «Empezar campaña» con la lista de mods oculta, en los dos órdenes de carga
    de los JS. Necesita node y el zip de Legends; sin ellos, se salta."""
    import shutil
    import subprocess
    import zipfile

    import pytest

    from build_dist import REPO, SRC, version_de
    from measure_coverage import _valor_env

    node = shutil.which("node")
    if node is None:
        pytest.skip("sin node")
    zip_legends = Path(_valor_env("DATA_DIR") or ".") / ("mod_legends-%s.zip" % version_de("mod_legends"))
    if not zip_legends.is_file():
        pytest.skip("sin %s en DATA_DIR" % zip_legends.name)
    dialogo = tmp_path / "msu_new_campaign_dialog.js"
    with zipfile.ZipFile(zip_legends) as z:
        dialogo.write_bytes(z.read("ui/mods/msu_new_campaign_dialog.js"))
    r = subprocess.run([node, str(REPO / "es_pack" / "tools" / "js_probe_msu_ajustes.js"),
                        str(SRC / "ui" / "mods" / "mod_battle_brothers_es" / "msu_es.js"), str(dialogo)],
                       capture_output=True)
    salida = (r.stdout + r.stderr).decode("utf-8", errors="replace")
    assert "FALLOS: 0" in salida, salida[-6000:]


def test_sonda_de_las_ventanas_de_avisos_de_msu_y_modern_hooks(tmp_path):
    """Corre js_probe_popups.js con node sobre popup.js y msu_connection.js de
    MSU y fps_module.js de Modern Hooks (de sus zips en DATA_DIR) y msu_es.js:
    la ventana de avisos de MSU (título, botón, recuento y actualizaciones) y la
    de errores de MH salen en castellano, estén dibujadas antes o después de
    cargar msu_es.js. Necesita node y los dos zips; sin ellos, se salta."""
    import shutil
    import subprocess
    import zipfile

    import pytest

    from build_dist import REPO, SRC
    from measure_coverage import _valor_env

    node = shutil.which("node")
    if node is None:
        pytest.skip("sin node")
    data = Path(_valor_env("DATA_DIR") or ".")
    piezas = {
        "popup.js": (data / "mod_msu.zip", "ui/mods/msu/popup.js"),
        "msu_connection.js": (data / "mod_msu.zip", "ui/mods/msu/msu_connection.js"),
        "fps_module.js": (data / "mod_modern_hooks.zip", "ui/screens/root/modules/fps_module.js"),
    }
    rutas = []
    for nombre, (zip_, dentro) in piezas.items():
        if not zip_.is_file():
            pytest.skip("sin %s en DATA_DIR" % zip_.name)
        destino = tmp_path / nombre
        with zipfile.ZipFile(zip_) as z:
            destino.write_bytes(z.read(dentro))
        rutas.append(str(destino))
    r = subprocess.run([node, str(REPO / "es_pack" / "tools" / "js_probe_popups.js"), *rutas,
                        str(SRC / "ui" / "mods" / "mod_battle_brothers_es" / "msu_es.js")],
                       capture_output=True)
    salida = (r.stdout + r.stderr).decode("utf-8", errors="replace")
    assert "FALLOS: 0" in salida, salida[-6000:]


def test_sonda_de_los_anchos_del_juego_base():
    """Corre js_probe_anchos.js con node: con los módulos reales del puerto y de
    la tienda y anchos_es.js, los destinos van en una sola línea, el aviso de
    venta admite nombres de dos y las pestañas largas bajan de letra. Necesita
    node; sin él, se salta."""
    import shutil
    import subprocess

    import pytest

    from build_dist import REPO, SRC

    node = shutil.which("node")
    if node is None:
        pytest.skip("sin node")
    r = subprocess.run([node, str(REPO / "es_pack" / "tools" / "js_probe_anchos.js"),
                        *(str(SRC / "ui/screens/world/modules/world_town_screen" / f"world_town_screen_{m}_dialog_module.js") for m in ("travel", "shop")),
                        str(SRC / "ui/mods/mod_battle_brothers_es/anchos_es.js")], capture_output=True)
    salida = (r.stdout + r.stderr).decode("utf-8", errors="replace")
    assert "FALLOS: 0" in salida, salida[-6000:]


def test_el_rotulo_del_coste_es_el_de_cada_pantalla():
    """«Up Front», lo que se paga por delante en el desglose de costes, es
    «Inicial» al contratar en la ciudad, donde después viene el pago diario, y
    «Total» donde se paga una sola vez. Con Legends lo comprueba
    js_probe_legends_ui.js sobre sus JS."""
    import re

    from build_dist import SRC

    rotulos = {f.name: re.findall(r'"costs-label [^"]*">([^<]*)<', f.read_text(encoding="utf-8"))
               for f in (SRC / "ui/screens/world").rglob("*.js")}
    assert {n: r for n, r in rotulos.items() if r} == {
        "world_town_screen_hire_dialog_module.js": ["Inicial", "Diario"],
        "world_town_screen_travel_dialog_module.js": ["Total"],
        "world_town_screen_taxidermist_dialog_module.js": ["Total"],
        "world_campfire_screen_hire_dialog_module.js": ["Total"],
    }


def test_sonda_de_los_textos_que_escribe_el_js_de_legends(tmp_path):
    """Corre js_probe_legends_ui.js con node sobre los JS reales de Legends (de su
    zip en DATA_DIR) y legends_es.js: lo que Legends reescribe en cada
    actualización sale en castellano, y lo que decide por un texto que el pack
    traduce sigue funcionando. Necesita node y el zip de Legends; sin ellos, se
    salta."""
    import shutil
    import subprocess
    import zipfile

    import pytest

    from build_dist import REPO, SRC, version_de
    from measure_coverage import _valor_env

    node = shutil.which("node")
    if node is None:
        pytest.skip("sin node")
    zip_legends = Path(_valor_env("DATA_DIR") or ".") / ("mod_legends-%s.zip" % version_de("mod_legends"))
    if not zip_legends.is_file():
        pytest.skip("sin %s en DATA_DIR" % zip_legends.name)
    with zipfile.ZipFile(zip_legends) as z:
        z.extractall(tmp_path, [n for n in z.namelist() if n.startswith("ui/") and n.endswith(".js")])
    r = subprocess.run([node, str(REPO / "es_pack" / "tools" / "js_probe_legends_ui.js"), str(tmp_path / "ui"),
                        str(SRC / "ui" / "mods" / "mod_battle_brothers_es" / "legends_es.js")],
                       capture_output=True)
    salida = (r.stdout + r.stderr).decode("utf-8", errors="replace")
    assert "FALLOS: 0" in salida, salida[-6000:]


@pytest.mark.parametrize("ruta", ["legends/fuente/mod_legends/register/modsettings.nut",
                                  "reforged/fuente/mod_reforged/msu_systems/mod_settings.nut"])
def test_los_valores_de_las_listas_de_ajustes_tienen_traduccion(ruta):
    """Los botones de los ajustes de lista enseñan el valor en inglés, y
    msu_es.js solo lo traduce si todos los valores del ajuste están en su
    mapa `ajustes`. Cada EnumSetting del mod tiene que estar entero."""
    import ast

    from build_dist import REPO, SRC

    fuente = REPO / "es_pack" / ruta
    if not fuente.is_file():
        pytest.skip("sin la fuente del mod (lotes.py extraer)")
    js = (SRC / "ui" / "mods" / "mod_battle_brothers_es" / "msu_es.js").read_text(encoding="utf-8")
    bloque = re.search(r"var ajustes = \{(.*?)\};", js, re.S).group(1)
    traducidos = {ast.literal_eval(m) for m in re.findall(r"^\s*('(?:[^'\\]|\\.)*'):", bloque, re.M)}
    vistos, faltan = 0, []
    for linea in fuente.read_text(encoding="utf-8").split("\n"):
        if linea.lstrip().startswith("//"):
            continue
        for valores in re.findall(r"EnumSetting\(\"\w+\", \"[^\"]*\", \[([^\]]*)\]", linea):
            vistos += 1
            faltan += [v for v in re.findall(r"\"([^\"]*)\"", valores) if v not in traducidos]
    assert vistos
    assert not faltan, sorted(set(faltan))


def test_el_espejo_del_evento_de_la_bruja_se_escribe_como_en_reforged():
    """reforged.nut y su sonda copian los dos párrafos que Reforged suma al evento
    de la bruja. Si Reforged los cambia, la suma deja de salir en castellano."""
    from build_dist import REPO, SRC

    ruta = "reforged/fuente/mod_reforged/hooks/events/events/dlc2/location/witchhut_destroyed_event.nut"
    fuente = REPO / "es_pack" / ruta
    if not fuente.is_file():
        pytest.skip("sin la fuente de Reforged (lotes.py extraer)")
    codigo = (SRC / "mod_battle_brothers_es" / "reforged.nut").read_text(encoding="utf-8")
    trozos = re.findall(r'^R\.EspejoAntes <- ("(?:[^"\\]|\\.)*");', codigo, re.M)
    sonda = (REPO / "es_pack" / "tools" / "sq_probe_reforged.nut").read_text(encoding="utf-8")
    trozos += re.findall(r'^    local final = ("(?:[^"\\]|\\.)*");', sonda, re.M)
    assert len(trozos) == 2
    for t in trozos:
        assert t in fuente.read_text(encoding="utf-8"), t


def test_sonda_de_los_textos_que_monta_legends(tmp_path):
    """Corre sq_probe_legends_textos.nut con el runtime real de Rosetta, los pares
    que irían al zip y el código real de Legends: las descripciones de ventajas y
    de runas salen con su par (el enganche de ::Legends.tooltip), la línea de
    grupos sale en castellano y una sola vez, también al volver al menú
    principal, los mensajes compuestos de las tiendas casan, y las reglas que
    casaban con cualquier frase ya no lo hacen. Necesita la fuente de Legends,
    un intérprete Squirrel y stdlib; sin ellos, se salta."""
    import os
    import re
    import subprocess

    import pytest

    from build_dist import IDS, REPO, cabecera, corpus_del_pack, emit
    from check_syntax import localiza_interprete

    sq = localiza_interprete()
    legends = REPO / "es_pack" / "legends" / "fuente"
    if sq is None:
        pytest.skip("sin interprete Squirrel disponible")
    if not (legends / "mod_legends" / "afterHooks" / "perk_tooltips.nut").is_file():
        pytest.skip("sin la fuente de Legends (lotes.py extraer)")
    stdlib = _stdlib_descomprimido(tmp_path / "stdlib")
    if stdlib is None:
        pytest.skip("sin stdlib (STDLIB_DIR o DATA_DIR en .env)")
    packs = []
    for c in corpus_del_pack():
        p = tmp_path / c["ruta"].name
        emit(p, [b for b in load_blocks(c["ruta"]) if classify(b) == "dist"], cabecera(c["id"], c["version"]))
        packs.append(p)
    packs.insert(1, IDS)
    # como el preload: claves.nut va justo antes del corpus de Legends
    packs.insert(2, REPO / "es_pack" / "src" / "mod_battle_brothers_es" / "claves.nut")
    env = dict(os.environ, ROSETTA_DIR=str(REPO), STDLIB_DIR=str(stdlib), LEGENDS_DIR=str(legends),
               SONDA_PACKS=";".join(str(p) for p in packs))
    r = subprocess.run([str(sq), str(REPO / "es_pack" / "tools" / "sq_probe_legends_textos.nut")],
                       capture_output=True, env=env)
    salida = (r.stdout + r.stderr).decode("utf-8", errors="replace")
    assert "FALLOS: 0" in salida, salida[-6000:]
    for que in ("ventajas", "runas"):
        bien, total = map(int, re.search(que + r" en castellano: (\d+) / (\d+)", salida).groups())
        assert bien == total > 30, salida[-6000:]


def test_sonda_de_los_enganches_de_reforged(tmp_path):
    """Corre sq_probe_reforged.nut con el runtime real de Rosetta, los pares que
    irían al zip y el código real de Nested Tooltips y UPD: parseString traduce
    antes de codificar, los nombres dinámicos salen traducidos, UPD compone con
    cabeceras en castellano y pasa sus ventajas vanilla por Rosetta, "Reach
    Advantage" cambia con Reforged y las coletillas casan. Necesita las fuentes
    (lotes.py --mod nested_tooltips|upd extraer), un intérprete Squirrel y
    stdlib; sin ellos, se salta."""
    import os
    import subprocess

    import pytest

    from build_dist import IDS, REPO, cabecera, corpus_del_pack, emit
    from check_syntax import localiza_interprete

    sq = localiza_interprete()
    nt = REPO / "es_pack" / "nested_tooltips" / "fuente"
    upd = REPO / "es_pack" / "upd" / "fuente"
    if sq is None:
        pytest.skip("sin interprete Squirrel disponible")
    if not (nt / "msu").is_dir() or not (upd / "upd" / "config.nut").is_file():
        pytest.skip("sin las fuentes de Nested Tooltips y UPD (lotes.py extraer)")
    stdlib = _stdlib_descomprimido(tmp_path / "stdlib")
    if stdlib is None:
        pytest.skip("sin stdlib (STDLIB_DIR o DATA_DIR en .env)")
    claves = REPO / "es_pack" / "src" / "mod_battle_brothers_es" / "claves.nut"
    packs = []
    for c in corpus_del_pack():
        if c["id"] == "mod_legends":
            continue  # no convive con Reforged
        p = tmp_path / c["ruta"].name
        emit(p, [b for b in load_blocks(c["ruta"]) if classify(b) == "dist"], cabecera(c["id"], c["version"]))
        packs += [p] if c["id"] == "vanilla" else [claves, p]
    packs.insert(1, IDS)
    preload = (REPO / "es_pack" / "src" / "scripts" / "!mods_preload" / "mod_battle_brothers_es.nut").read_text(encoding="utf-8")
    orden = tmp_path / "orden.nut"
    orden.write_bytes(re.search(r"::BattleBrothersEs\.ordenaReglas <- function \(\) \{.*?\n\};\n", preload, re.S)
                      .group(0).encode("utf-8"))
    env = dict(os.environ, ROSETTA_DIR=str(REPO), STDLIB_DIR=str(stdlib), NT_DIR=str(nt), UPD_DIR=str(upd),
               SONDA_PACKS=";".join(str(p) for p in packs), SONDA_ORDEN=str(orden))
    r = subprocess.run([str(sq), str(REPO / "es_pack" / "tools" / "sq_probe_reforged.nut")],
                       capture_output=True, env=env)
    salida = (r.stdout + r.stderr).decode("utf-8", errors="replace")
    assert "FALLOS: 0" in salida, salida[-6000:]


def test_los_origenes_llevan_todos_el_mismo_formato():
    """Los orígenes con cabeceras doradas van como en el juego base: entradilla,
    línea en blanco, y un salto simple antes de cada cabecera siguiente. Legends
    mezcla formatos, y al copiarlos se veían distintos unos de otros."""
    import re

    from build_dist import REPO

    vistos, mal = 0, []
    for nombre in ("base_es.nut", "mod_legends_es.nut", "mod_sellswords_es.nut", "mod_reforged_es.nut"):
        texto = (REPO / "es_pack" / "corpus" / nombre).read_text(encoding="utf-8")
        for n, linea in enumerate(texto.split("\n"), 1):
            m = re.match(r'\s*es = "\[p=c\]\[img\][^"]*?\[/img\]\[/p\](?:\[p\])?(.*)"$', linea)
            saltos = m and re.findall(r"((?:\\n)+) *\[color=#dda21f\]", m[1])
            if not saltos:
                continue
            vistos += 1
            if (saltos != ["\\n\\n"] + ["\\n"] * (len(saltos) - 1) or m[1].startswith(" ")
                    or "\\n " in m[1] or "  " in m[1] or m[1].endswith("\\n\\n")):
                mal.append("%s:%d" % (nombre, n))
    assert vistos > 50 and mal == []


def test_las_sumas_estaticas_de_legends_salen_en_castellano(tmp_path):
    """Las descripciones de las tiendas del campamento y dos intros de eventos se
    montan sumando literales, y Rosetta ve la suma: o la tiene el corpus entera o
    la resuelve la regla de las sumas (piezas.nut). Si Legends cambia un trozo,
    sale en inglés y esto lo dice. Necesita la fuente de Legends, un intérprete
    Squirrel y stdlib; sin ellos, se salta."""
    import ast
    import re

    import pytest

    import barrido_frases
    from build_dist import REPO
    from check_syntax import localiza_interprete

    fuente = REPO / "es_pack" / "legends" / "fuente" / "scripts"
    if not fuente.is_dir():
        pytest.skip("sin la fuente de Legends (lotes.py extraer)")
    sq, stdlib = localiza_interprete(), _stdlib_descomprimido(tmp_path / "stdlib")
    if sq is None or stdlib is None:
        pytest.skip("sin interprete Squirrel o sin stdlib (STDLIB_DIR o DATA_DIR en .env)")
    lit = r'"((?:[^"\\]|\\.)*)"'

    def cadena(s):
        return ast.literal_eval('"' + s.replace("\\'", "'") + '"')

    sumas = {}
    for t in ["commander", "crafting", "enchanter", "fletcher", "gatherer", "healer", "rest", "scout", "training", "workshop"]:
        texto = (fuente / "entity/world/camp/buildings" / (t + "_building.nut")).read_text(encoding="utf-8")
        cuerpo = re.search(r"function getDescription\(\)\s*\{(.*?)return desc;", texto, re.S)
        if cuerpo is None:
            continue  # Legends 20 devuelve un solo literal, que el extractor ya ve
        sumas[t] = "".join(cadena(m.group(1)) for m in re.finditer(r"desc\s*(?:\+=|=\s*desc\s*\+)\s*" + lit,
                                                                   cuerpo.group(1)))
    for rel, img, nombre, n in [("legend_escaped_slaves_intro_event.nut", "event_161", "introText", 5),
                                ("escaped_slaves/legend_slave_recovers_event.nut", "event_05", "EventText", 6)]:
        texto = (fuente / "events/events/legends/scenario" / rel).read_text(encoding="utf-8")
        v = {m.group(1): cadena(m.group(2)) for m in re.finditer(r"local (\w+) = " + lit + ";", texto)}
        sumas[rel] = "[img]gfx/ui/events/%s.png[/img]" % img + "".join(v[nombre + str(i)] for i in range(1, n + 1))
    packs = [REPO / "es_pack" / "corpus" / (n + ".nut") for n in ("base_es", "ids_es", "mod_legends_es")]
    salen = barrido_frases.traduce(list(sumas.values()), packs, tmp_path, stdlib, sq=sq)
    assert [k for k, (clase, _) in zip(sumas, salen) if clase != "OK"] == []


# Emulación mínima del índice de reglas del runtime (_ruleKey, _iterKeys y
# matchParts de !rosetta.nut) para el test de abajo.
_PARADAS = set("a the of in at to as is be are do has have having not and or"
               " it it's its this that he she his her him ah eh , .".split())
_ETIQUETAS_RE = re.compile(r"\[img[^\]]*\][^\[]+\[/img\w*\]|\[[^\]]+]|&\w+;|<[^>]+>")
_SUBS_RE = {"int": r"[+\-]?\d+", "val": r"[+\-]?(?:\d{1,3}(?:,\d{3})+|\d+)(?:\.\d+)?%?",
            "word": r"[^ \t\n,.:;!\[\]()]+", "line": r"[^\n]*(?:\n|$)",
            "tag": r"\[[^\]]+\]", "img": r"\[img\][^\]]+\[/img\]"}


# patternKeyRe: la captura se lleva lo que tiene pegado, salvo < = >.
_CLAVE_RE = re.compile(r"([\w!-;?-~]*)<\w+:(\w+)>([\w!-;?-~]*)")


def _clave_de_regla(en, salta_trozos=False):
    """La clave del runtime; con salta_trozos, la de claves.nut (corpus de mods)."""
    sin = _CLAVE_RE.sub(lambda m: m.group(1) + " " + m.group(3) if m.group(2).endswith("tag") else "", en)
    for w in _ETIQUETAS_RE.sub(" ", sin).lower().split():
        if w not in _PARADAS and not w[0].isdigit() and not (salta_trozos and ("[" in w or "]" in w)):
            return w
    return ""


def test_ninguna_regla_de_mod_queda_bajo_una_clave_imposible():
    """Una regla cuya clave es un trozo de etiqueta ("[color=") no se prueba
    nunca. Las de los mods las rescata claves.nut, y esto comprueba que lo
    consigue. En el juego base, que se carga antes de claves.nut, no puede
    haber ninguna (la última, el sobre del rumor de taberna, se retiró en la
    4.0.1: la cubre el gancho de la taberna)."""
    from build_dist import corpus_del_pack, is_rule_pair

    imposibles = {"base": [], "mods": []}
    for c in corpus_del_pack():
        for b in load_blocks(c["ruta"]):
            if classify(b) != "dist" or not is_rule_pair(b):
                continue
            en = get_field(b, "en")
            k = _clave_de_regla(en, salta_trozos=c["id"] != "vanilla")
            if "[" in k or "]" in k:
                imposibles["base" if c["id"] == "vanilla" else "mods"].append(en)
    assert imposibles == {"base": [], "mods": []}


def test_cada_corpus_de_mod_se_carga_con_claves_delante():
    """claves.nut rescata las reglas con la captura dentro de una etiqueta. Si
    solo lo carga la cola de Legends, los otros mods las pierden cuando se
    juega sin él: pasó con Fantasy Brothers y Stronghold hasta la 6.0.0."""
    from build_dist import MODS, SRC

    preload = (SRC / "scripts" / "!mods_preload" / "mod_battle_brothers_es.nut").read_text(encoding="utf-8")
    colas = preload.split("mod.queue(")[1:]
    vistos = set()
    for cola in colas:
        m = re.search(r'::include\("mod_battle_brothers_es/(mod_\w+)_es"\)', cola)
        if not m:
            continue
        vistos.add(m.group(1))
        claves = cola.find('::include("mod_battle_brothers_es/claves")')
        assert 0 <= claves < m.start(), m.group(1)
    assert len(vistos) == len(MODS)


def test_la_emulacion_de_la_clave_ve_el_trozo_de_etiqueta():
    assert _clave_de_regla("[color=%positive%]+<n:int>[/color] Melee Skill") == "[color="
    assert _clave_de_regla("[color=%positive%]+<n:int>[/color] Melee Skill", salta_trozos=True) == "melee"
    assert _clave_de_regla("You spend [color=<c:str>]<n:int>[/color] Tools") == "you"


def _regex_de_regla(en):
    partes, pos, capturas = [], 0, list(re.finditer(r"<(\w+):(\w+)>", en))
    for i, m in enumerate(capturas):
        partes.append(re.escape(en[pos:m.start()]))
        sub = m.group(2)
        if sub == "str":
            partes.append(".*" if i == len(capturas) - 1 and m.end() == len(en) else ".*?")
        elif sub.endswith("_tag"):
            partes.append(r"\[[^\]]+\]" + _SUBS_RE.get(sub[:-4], ".*?") + r"\[/[^\]]+\]")
        else:
            partes.append(_SUBS_RE[sub])
        pos = m.end()
    partes.append(re.escape(en[pos:]))
    return re.compile("".join(partes), re.S)


def test_ningun_par_sin_capturas_queda_tapado_por_una_regla_anterior():
    """Un par con mode="pattern" y sin capturas solo casa su cadena exacta,
    pero el runtime lo archiva con las reglas, bajo su primera palabra y en
    orden de carga. Si una regla anterior con la misma clave casa también esa
    cadena, gana ella. Así salían dos rumores de taberna a medias: "From
    <f:str>" (el remitente de una carta) se comía "From what I've heard,
    %settlement% is flooded..." y el jugador leía "Desde what I've heard...".
    Un par literal no tiene el problema, porque el runtime mira los literales
    antes que las reglas.

    shortcut: la emulación solo compara reglas de la misma clave, que es
    donde cae una regla con el mismo arranque literal; una regla cuya clave
    sea otra palabra de la cadena se probaría después y no tapa nada. Y no
    cuenta las reglas con alguna captura <x:t> en el es: el runtime las
    abandona si lo capturado no tiene traducción, que es lo que pasa con un
    trozo de frase ("Some <troops:str>" frente a "Some witch hunters...").
    """
    from build_dist import CORPUS, is_rule_pair

    reglas = [(get_field(b, "en"), get_field(b, "es"), b) for b in load_blocks(CORPUS)
              if classify(b) == "dist" and is_rule_pair(b)]
    vistas = {}
    tapados = []
    for en, es, bloque in reglas:
        clave = _clave_de_regla(en)
        if not re.search(r"<\w+:\w+>", en) and not re.search(r"^\s*(?:plural|split|use)\s*=", bloque, re.M):
            for anterior in vistas.get(clave, []):
                if _regex_de_regla(anterior).fullmatch(en):
                    tapados.append("%r tapa %r" % (anterior[:40], en[:60]))
                    break
        if not re.search(r"<\w+:t>", es):
            vistas.setdefault(clave, []).append(en)
    assert tapados == []


def test_la_emulacion_del_indice_ve_el_rumor_tapado():
    assert _clave_de_regla("From <f:str>") == _clave_de_regla("From what I hear they found a witch") == "from"
    assert _regex_de_regla("From <f:str>").fullmatch("From what I hear, %settlement% burns.")
    assert not _regex_de_regla("Afraid of <m:str>").fullmatch("Not afraid of anything")
    assert _regex_de_regla("Got <n:int> crowns").fullmatch("Got 12 crowns")
    assert not _regex_de_regla("Got <n:int> crowns").fullmatch("Got many crowns")


def test_ancho_mide_con_la_fuente_del_juego():
    """La línea inglesa más ancha de los botones de ambición (discover unique
    locations) mide 71.6 rem con la fuente real; el token cuenta igual en los
    dos idiomas."""
    from checks import BOTON_FUENTE, ancho_rem
    linea = "The wilds are teeming with hidden treasures that others are not bold enough to claim."
    assert 71.0 < ancho_rem(linea, BOTON_FUENTE) < 72.0
    assert ancho_rem("[color=#bcad8c]Hola[/color] %name%", 1.0) == ancho_rem("Hola Hans", 1.0)
    # la línea que en partida quedaba pegada al icono ya no cabe en el presupuesto
    from checks import BOTON_REM
    pegada = "No estaremos a la altura del Joven Anselm si nos obsesionan los asuntos mundanos."
    assert ancho_rem(pegada, BOTON_FUENTE) > BOTON_REM


def test_ancho_avisa_del_boton_sin_salto_y_de_la_descripcion_larga(tmp_path):
    """El caso del jugador: el juramento había perdido el \\n del inglés y el
    botón, que no parte línea, se cortaba por los dos lados."""
    from checks import ancho_recuadros
    en_boton = "Evil-doers skulk and hide away from the walls of the just.\\nLet us take an Oath of Fortification and bring those walls to them!"
    largo = ("Los malhechores se ocultan y se esconden lejos de las murallas de los justos. "
             "¡Tomemos un Juramento de Fortificación y llevemos esas murallas hasta ellos!")
    corto = ("Los malhechores acechan y se esconden lejos de las murallas de los justos.\\n"
             "¡Tomemos un Juramento de Fortificación y llevemos esas murallas hasta ellos!")
    en_origen = "[p=c][img]gfx/ui/events/event_1.png[/img][/p][p]Short.[/p]"
    origen_largo = "[p=c][img]gfx/ui/events/event_1.png[/img][/p][p]" + "Uno.\\n" * 14 + "[/p]"
    ruta = _corpus_falso(tmp_path, [
        ("oath_of_fortification_ambition.nut", [(en_boton, largo)]),
        ("oath_of_honor_ambition.nut", [(en_boton.replace("Fortification", "Honor"), corto),
                                        ("<ret:str>\\n- Beer", "<ret>\\n- " + "Cerveza " * 20)]),
        ("lone_wolf_scenario.nut", [(en_origen, origen_largo)]),
        ("militia_scenario.nut", [(en_origen, "[p=c][img]gfx/ui/events/event_1.png[/img][/p][p]Corto.[/p]")]),
    ])
    avisos = ancho_recuadros(ruta)
    assert len(avisos) == 2
    assert "oath_of_fortification" in avisos[0] and "lone_wolf" in avisos[1]


def test_ancho_no_avisa_de_nada_en_el_corpus():
    from checks import ancho_recuadros
    assert ancho_recuadros() == []


def test_literalizar_solo_quita_el_modo_a_los_pares_sin_capturas():
    from build_dist import is_rule_pair, literalizar
    sin = '{\n        mode = "pattern"\n        en = "From what I hear, %settlement% burns."\n        es = "Dicen que %settlement% arde."\n    }'
    con = '{\n        mode = "pattern"\n        en = "From <f:str>"\n        es = "De <f>"\n    }'
    plural = '{\n        mode = "pattern"\n        plural = "n"\n        en = "Got <n:int> crowns"\n        n1 = "a"\n        n2 = "b"\n    }'
    literal = '{\n        en = "Your Task"\n        es = "Tu tarea"\n    }'
    assert not is_rule_pair(literalizar(sin))
    assert get_field(literalizar(sin), "en") == get_field(sin, "en")
    assert get_field(literalizar(sin), "es") == get_field(sin, "es")
    assert literalizar(con) == con and literalizar(plural) == plural and literalizar(literal) == literal


def test_literalizar_no_cambia_el_cubo_de_ningun_par_del_corpus():
    """Lo emitido cambia de forma, pero no de cubo: el recuento dist/wip/drop
    por par es el mismo que el del corpus fuente."""
    from build_dist import CORPUS, is_rule_pair, literalizar
    bloques = load_blocks(CORPUS)
    assert [classify(literalizar(b)) for b in bloques] == [classify(b) for b in bloques]
    cambiados = [b for b in bloques if literalizar(b) != b]
    assert cambiados and all(classify(b) == "dist" and is_rule_pair(b) for b in cambiados)


def test_registro_ve_el_imperativo_de_vosotros_con_clitico():
    """«Decidles», «Degolladlos» y «Dadle» se le escapaban: la palabra no acaba
    en -d. La raíz se valida con el infinitivo o el participio del corpus."""
    from checks import revisar
    diccionario = [("x", "Hay que decir algo."), ("x", "Lo han degollado."), ("x", "Ya está dado."),
                   ("x", "No te vayas a preocupar.")]
    vos = [("x", "¡Decidles a todos!"), ("x", "Degolladlos. Que sea rápido."), ("x", "Dadle agua."),
           ("x", "¡Barrédlos desde el flanco!")]
    limpios = [("x", "¡Díganles a todos!"), ("x", "Las ciudadelas caen."), ("x", "Está preocupad%o%."),
               ("x", "Rocks in the cradles"), ("x", "Denle agua.")]
    avisos = revisar(diccionario + [("x", "Hay que barrer.")] + vos + limpios)["REGISTRO"]
    assert len(avisos) == 4
    assert all(any(v[1][:10] in a for a in avisos) for v in vos)


def test_etiquetas_ve_el_color_suelto_de_las_llaves_perdidas():
    """El caso del jugador (contrato de buscar un lugar): el inglés anida un
    bloque de ramas dentro de un %SPEECH_ON%...%SPEECH_OFF% y el español
    perdió esas llaves, de modo que una rama abría el [color] y otra lo
    cerraba sin abrirlo."""
    from checks import etiquetas_rotas, revisar
    en = "{A.%SPEECH_ON%B.%SPEECH_OFF% | C.%SPEECH_ON%{D | E}%SPEECH_OFF%}"
    roto = "{A.%SPEECH_ON%B.%SPEECH_OFF% | C.%SPEECH_ON%D | E%SPEECH_OFF%}"
    assert etiquetas_rotas(en) == set()
    assert etiquetas_rotas(roto) == {"color"}
    # el intro de la negociación abre en sus ramas y cierra en el pago: cuadra
    assert etiquetas_rotas("{a%SPEECH_ON%x | %SPEECH_ON%y} {b | c} pago.%SPEECH_OFF%") == set()
    assert etiquetas_rotas("llave { suelta %SPEECH_START%hola%SPEECH_OFF%") == set()
    avisos = revisar([(en, roto), (en, en.replace("B", "Be"))])["ETIQUETAS"]
    assert len(avisos) == 1 and "C.%SPEECH_ON%D" in avisos[0]


def test_etiquetas_ve_el_orden_las_otras_etiquetas_y_las_llaves():
    from checks import etiquetas_rotas, revisar
    # cierra antes de abrir: el saldo cuadra, el orden no
    assert etiquetas_rotas("[/color]a[color=#fff]") == {"color"}
    assert etiquetas_rotas("{[b]a | b}[/b]") == {"b"}
    assert etiquetas_rotas("[i]{a | b}[/i] [u]c[/u]") == set()
    datos = [("[b]A[/b]", "[b]A"),                    # negrita sin cerrar
             ("{A | B}", "{A | B"),                    # llave sin cerrar
             ("[color=x]A", "[color=x]A"),             # el inglés ya viene así
             ("[u]A[/u] {B | C}", "[u]A[/u] {B | C}")]
    avisos = revisar(datos)["ETIQUETAS"]
    assert len(avisos) == 2 and "llaves" in avisos[1]


def test_ancho_ve_el_origen_que_en_partida_se_salia(tmp_path):
    """Los Desertores de la primera 1.0.1 se salían una palabra por abajo en
    partida: con el presupuesto calibrado ocupan 14 renglones y avisa; con la
    versión recortada, no."""
    from checks import ORIGEN_FUENTE, ORIGEN_REM, ORIGEN_RENGLONES, renglones
    img = "[p=c][img]gfx/ui/events/event_88.png[/img][/p][p]"
    c, f = "[color=#bcad8c]", "[/color]"
    antes = (img + "Por demasiado tiempo te han arrastrado de una sangrienta batalla a otra, a merced de señores que se sientan en altas torres. Anoche, te escapaste del campamento junto con otros tres. Todavía están vestidos como soldados, pero son desertores, y la soga será su fin si se quedan aquí por demasiado tiempo.\n\n"
             + c + "Desertores:" + f + " Comienzas con tres desertores y una armadura decente, pero menos fondos y una casa noble que quiere darte caza.\n"
             + c + "Primeros en huir:" + f + " Tus hombres siempre son los primeros en actuar en la primera ronda del combate.[/p]")
    despues = (img + "Demasiado tiempo te han arrastrado de una batalla sangrienta a otra al capricho de señores encerrados en altas torres. Anoche huiste del campamento con otros tres. Aún visten como soldados, pero son desertores, y la soga será su fin si se quedan aquí mucho tiempo.\n\n"
               + c + "Desertores:" + f + " Comienzas con tres desertores y una armadura decente, pero menos fondos y una casa noble que quiere darte caza.\n"
               + c + "Primeros en huir:" + f + " Tus hombres siempre actúan primero en la primera ronda del combate.[/p]")
    assert renglones(antes, ORIGEN_REM, ORIGEN_FUENTE) > ORIGEN_RENGLONES
    assert renglones(despues, ORIGEN_REM, ORIGEN_FUENTE) <= ORIGEN_RENGLONES


def test_el_final_de_partida_solo_recorta_la_cola_de_cada_trozo():
    """El hook del caso 39 parte el texto del final de partida y construye cada
    trozo crudo aparte. Los párrafos de cierre empiezan por "\\n\\n{...}" y así
    los tiene el corpus; si el hook les quita también el borde inicial, el
    último párrafo del retiro sale en inglés. Se ejecuta la función real del
    hook con el intérprete, y se comprueba que el corpus guarda ese borde."""
    import subprocess
    import pytest
    from build_dist import CORPUS, SRC
    from check_syntax import localiza_interprete

    hooks = (SRC / "scripts" / "!mods_preload" / "mod_battle_brothers_es_hooks.nut").read_text(encoding="utf-8")
    recorta = re.search(r"local recorta = function \(_s\) \{.*?\n    \};", hooks, re.S).group(0)
    cierres = [get_field(b, "en") for b in load_blocks(CORPUS)
               if (get_field(b, "en") or "").startswith("\n\n{You haven't gotten word from the others")]
    assert cierres, "el corpus perdió el borde inicial del párrafo de cierre del retiro"

    sq = localiza_interprete()
    if sq is None:
        pytest.skip("sin intérprete Squirrel disponible")
    prueba = Path(__file__).resolve().parents[2] / "es_pack" / "build" / "prueba_recorta.nut"
    prueba.parent.mkdir(parents=True, exist_ok=True)
    prueba.write_text(recorta + '\nforeach (s in ["\\n\\n{A}\\n\\n", "{A}\\n\\n", "\\n\\n", "{A}"]) {\n'
                      '    local p = recorta(s);\n    print(p[0].len() + "," + p[1].len() + ";");\n}\n',
                      encoding="utf-8")
    salida = subprocess.run([str(sq), str(prueba)], capture_output=True, text=True).stdout
    assert salida == "5,2;3,2;0,2;3,0;"


def test_el_gancho_de_eventos_solo_toca_el_nombre_de_la_compania():
    """Las intros titulan "The " + nombre y seis eventos listan "X leaves the " o
    "X joins the " + nombre, ya concatenado. El gancho de event los traduce solo
    si acaban exactamente en el nombre de la compañía; cualquier otra frase con
    "leaves the" pasa intacta (antes una regla golosa se la comía)."""
    import subprocess
    import pytest
    from build_dist import SRC
    from check_syntax import localiza_interprete

    hooks = (SRC / "scripts" / "!mods_preload" / "mod_battle_brothers_es_hooks.nut").read_text(encoding="utf-8")
    gancho = re.search(r'\n    local VERBOS = .*?\n    mod\.hook\("scripts/events/event".*?\n    \}\)\n', hooks, re.S).group(0)
    sq = localiza_interprete()
    if sq is None:
        pytest.skip("sin intérprete Squirrel disponible")
    prueba = Path(__file__).resolve().parents[2] / "es_pack" / "build" / "prueba_gancho_eventos.nut"
    prueba.parent.mkdir(parents=True, exist_ok=True)
    prueba.write_text(
        '::World <- {Assets = {getName = @() "Los Focalistas"}};\n'
        '::std <- {Str = {endswith = @(s, c) s.len() >= c.len() && s.slice(s.len() - c.len()) == c}};\n'
        'local q = {getUITitle = null, getUIList = null};\n'
        'local mod = {hook = function (_p, _f) { _f(q); }};\n'
        + gancho +
        'local lista = [{title = "", items = [{text = "Hans leaves the Los Focalistas"}, {text = "Otto joins the Los Focalistas"},\n'
        '    {text = "The arrow leaves the bow"}, {text = " leaves the Los Focalistas"}, {text = 5}]}];\n'
        'foreach (i in q.getUIList(@() lista).call({})[0].items) print(i.text + "|");\n'
        'foreach (t in ["The Los Focalistas", "The Arrival"])\n'
        '    print(q.getUITitle(@() "orig").call({m = {Title = t}}) + "|");\n',
        encoding="utf-8")
    r = subprocess.run([str(sq), str(prueba)], capture_output=True, text=True)
    assert r.stdout == ("Hans deja a Los Focalistas|Otto se une a Los Focalistas|The arrow leaves the bow|"
                        " leaves the Los Focalistas|5|Los Focalistas|orig|"), r.stdout + r.stderr


def test_las_reglas_golosas_se_emiten_detras_de_las_concretas():
    """"<ailing:str> gains <trait:str>", sin :t, casa con cualquier "X gains Y"
    y se adelantaba a "<bro:str> gains Deathwish" y compañía. Se reconoce como
    golosa y el build la emite al final; las que llevan :t no se mueven."""
    from build_dist import CORPUS, es_golosa
    regla = '{\n        mode = "pattern"\n        en = "%s"\n        es = "%s"\n    }'
    golosa = regla % ("<ailing:str> gains <trait:str>", "<ailing> ahora es <trait>")
    concreta = regla % ("<bro:str> gains Deathwish", "<bro> gana Temerario")
    con_t = regla % ("<actor:str> has <name:str>", "<actor> goza de <name:t>")
    assert es_golosa(golosa) and not es_golosa(concreta) and not es_golosa(con_t)
    assert sorted([golosa, concreta, con_t], key=es_golosa) == [concreta, con_t, golosa]
    # la de "gains" ya no existe: hay una regla por cada rasgo que dan los eventos
    todos = [get_field(b, "en") for b in load_blocks(CORPUS)]
    # ni las de "leaves the"/"joins the": las traduce el gancho de los eventos
    assert not any(e.endswith((" leaves the <assets:str>", " joins the <company:str>")) for e in todos if e)
    assert "<ailing:str> gains <trait:str>" not in todos
    assert "<ailing:str> gains Temerario" in todos


def test_ninguna_traduccion_dispara_la_recursion_de_las_reglas_con_t(tmp_path):
    """Las reglas golosas con :t ("<actor:str> has <name:str>", "had", "'s"...)
    traducen la cola para decidir si valen, y la cola vuelve a casar con ellas:
    sin memoria, las llamadas crecen de forma exponencial con los separadores
    (un evento largo de Legends colgaba translate() más de 14 minutos, y una
    frase de 86 caracteres con doce has/had tardaba 15 s). Corre
    sq_probe_cuelgue.nut con el runtime real, los pares que irían al zip y
    la memoria de translate() del preload, con un tope de llamadas por texto: sin
    la memoria falla en segundos en vez de colgarse. Sin intérprete Squirrel o
    sin stdlib, se salta."""
    import os
    import subprocess

    import pytest

    from build_dist import CORPUS, IDS, REPO, SRC, emit, es_golosa, literalizar
    from check_syntax import localiza_interprete

    sq = localiza_interprete()
    if sq is None:
        pytest.skip("sin interprete Squirrel disponible")
    stdlib = _stdlib_descomprimido(tmp_path / "stdlib")
    if stdlib is None:
        pytest.skip("sin stdlib (STDLIB_DIR o DATA_DIR en .env)")
    base = tmp_path / "base_es.nut"
    dist = sorted((b for b in load_blocks(CORPUS) if classify(b) == "dist"), key=es_golosa)
    emit(base, [literalizar(b) for b in dist])
    preload = (SRC / "scripts" / "!mods_preload" / "mod_battle_brothers_es.nut").read_text(encoding="utf-8")
    bloque = re.search(r"\n// Memoria de translate\(\).*?\n\}\)\(::Rosetta\);\n", preload, re.S)
    assert bloque, "el preload perdió la memoria de translate()"
    memo = tmp_path / "memo.nut"
    memo.write_bytes(bloque.group(0).encode("utf-8"))
    env = dict(os.environ, ROSETTA_DIR=str(REPO), STDLIB_DIR=str(stdlib),
               SONDA_PACKS=";".join(str(p) for p in (base, IDS)), SONDA_MEMO=str(memo),
               SONDA_TOPE="1000")
    r = subprocess.run([str(sq), str(REPO / "es_pack" / "tools" / "sq_probe_cuelgue.nut")],
                       capture_output=True, env=env, timeout=300)
    salida = (r.stdout + r.stderr).decode("utf-8", errors="replace")
    assert "FALLOS: 0" in salida, salida[-6000:]


def test_la_opcion_se_mide_por_su_rama_mas_ancha():
    """ANCHO de opciones: cada {a | b} cuenta por su rama más ancha, con las
    llaves de dentro primero, y no por la suma de todas."""
    from checks import ancho_rem, BOTON_FUENTE, linea_mas_ancha
    larga = "Una rama bastante más larga"
    assert linea_mas_ancha("{Sí | %s}" % larga) == ancho_rem(larga, BOTON_FUENTE)
    assert linea_mas_ancha("A {b | {c | %s}}" % larga) == ancho_rem("A " + larga, BOTON_FUENTE)


def test_una_regla_golosa_no_tapa_a_otra_mas_concreta(tmp_path):
    """Rosetta prueba las reglas de cada clave en orden de carga, y una con
    <x:str> abierto ("You gain <item:str>") casaba antes que las concretas que
    venían detrás, también las de Legends («Ganas 5 Crowns and 3 Experience»).
    ordenaReglas del preload las pone al final de su clave. Corre
    sq_probe_orden.nut con el runtime real, los pares del zip y ese bloque.
    Sin intérprete Squirrel o sin stdlib, se salta."""
    import os
    import subprocess

    import pytest

    from build_dist import CORPUS, IDS, REPO, SRC, emit, es_golosa, literalizar
    from check_syntax import localiza_interprete

    sq = localiza_interprete()
    if sq is None:
        pytest.skip("sin interprete Squirrel disponible")
    stdlib = _stdlib_descomprimido(tmp_path / "stdlib")
    if stdlib is None:
        pytest.skip("sin stdlib (STDLIB_DIR o DATA_DIR en .env)")
    base = tmp_path / "base_es.nut"
    dist = sorted((b for b in load_blocks(CORPUS) if classify(b) == "dist"), key=es_golosa)
    emit(base, [literalizar(b) for b in dist])
    preload = (SRC / "scripts" / "!mods_preload" / "mod_battle_brothers_es.nut").read_text(encoding="utf-8")
    bloque = re.search(r"::BattleBrothersEs\.ordenaReglas <- function \(\) \{.*?\n\};\n", preload, re.S)
    assert bloque, "el preload perdió ordenaReglas"
    orden = tmp_path / "orden.nut"
    orden.write_bytes(bloque.group(0).encode("utf-8"))
    packs = [base, IDS]
    casos = [
        ("You lose [color=#135213]5[/color] Medical Supplies", "Pierdes [color=#135213]5[/color] Suministros médicos"),
        ("You lose [color=#135213]5[/color] Provisions", "Pierdes [color=#135213]5[/color] Provisiones"),
        ("Destroy Bob near Bob", "Destruye Bob cerca de Bob"),
    ]
    try:
        from build_dist import cabecera, corpus_del_pack
    except ImportError:
        corpus_del_pack = None
    if corpus_del_pack is not None:
        for c in corpus_del_pack():
            if c["ruta"] == CORPUS:
                continue
            p = tmp_path / c["ruta"].name
            emit(p, [b for b in load_blocks(c["ruta"]) if classify(b) == "dist"], cabecera(c["id"], c["version"]))
            packs.append(p)
        packs.insert(2, REPO / "es_pack" / "src" / "mod_battle_brothers_es" / "claves.nut")
        casos.append(("You gain [color=#1e861e]5[/color] Crowns and [color=#1e861e]3[/color] Experience",
                      "Obtienes [color=#1e861e]5[/color] coronas y [color=#1e861e]3[/color] de experiencia"))
    env = dict(os.environ, ROSETTA_DIR=str(REPO), STDLIB_DIR=str(stdlib),
               SONDA_PACKS=";".join(str(p) for p in packs), SONDA_ORDEN=str(orden),
               SONDA_CASOS=";".join(en + "|" + es for en, es in casos))
    r = subprocess.run([str(sq), str(REPO / "es_pack" / "tools" / "sq_probe_orden.nut")],
                       capture_output=True, env=env, timeout=300)
    salida = (r.stdout + r.stderr).decode("utf-8", errors="replace")
    assert "FALLOS: 0" in salida, salida[-6000:]


def test_el_preload_traduce_con_el_orden_de_carga_del_juego(tmp_path):
    """En el juego, "vanilla" se registra después del preload del pack, y desde
    Rosetta 0.6.0 los pares de un mod sin registrar esperan a la cola de
    Rosetta. La 5.1.0 leía ::Rosetta.maps.es en el preload, que abortaba antes
    de activar el castellano: todo en inglés. Corre sq_probe_preload.nut con el
    preload real y los pares del zip en un data/ mínimo. Sin intérprete
    Squirrel o sin stdlib, se salta."""
    import os
    import shutil
    import subprocess

    import pytest

    from build_dist import CORPUS, IDS, REPO, SRC, emit, es_golosa, literalizar
    from check_syntax import localiza_interprete

    sq = localiza_interprete()
    if sq is None:
        pytest.skip("sin interprete Squirrel disponible")
    stdlib = _stdlib_descomprimido(tmp_path / "stdlib")
    if stdlib is None:
        pytest.skip("sin stdlib (STDLIB_DIR o DATA_DIR en .env)")
    datos = tmp_path / "data"
    preload = datos / "scripts" / "!mods_preload" / "mod_battle_brothers_es.nut"
    preload.parent.mkdir(parents=True)
    shutil.copy(SRC / "scripts" / "!mods_preload" / "mod_battle_brothers_es.nut", preload)
    pack = datos / "mod_battle_brothers_es"
    pack.mkdir()
    dist = sorted((b for b in load_blocks(CORPUS) if classify(b) == "dist"), key=es_golosa)
    emit(pack / "base_es.nut", [literalizar(b) for b in dist])
    shutil.copy(IDS, pack / "ids_es.nut")
    shutil.copy(SRC / "mod_battle_brothers_es" / "piezas.nut", pack / "piezas.nut")
    env = dict(os.environ, ROSETTA_DIR=str(REPO), STDLIB_DIR=str(stdlib), SONDA_DATOS=str(datos))
    r = subprocess.run([str(sq), str(REPO / "es_pack" / "tools" / "sq_probe_preload.nut")],
                       capture_output=True, env=env, timeout=300)
    salida = (r.stdout + r.stderr).decode("utf-8", errors="replace")
    assert "FALLOS: 0" in salida, salida[-6000:]


def test_los_verbos_del_obituario_son_cortos_y_dicen_lo_mismo_con_matador():
    """La causa de muerte tiene que caber en su columna con el nombre del
    matador detrás. Cada verbo del base tiene dos pares, el suelto y el patrón
    con « by <killed:str>», y los dos dicen lo mismo."""
    from build_dist import CORPUS

    texto = CORPUS.read_text(encoding="utf-8")
    pares = dict(re.findall(r'^\s*en = "(.*)"\r?\n\s*es = "(.*)"', texto, re.M))
    cola = " by <killed:str>"
    verbos = {en[:-len(cola)]: es for en, es in pares.items() if en.endswith(cola)}
    assert len(verbos) > 30
    sueltos = {en: es for en, es in verbos.items() if en in pares}
    assert len(sueltos) > 30
    assert [(en, pares[en], es) for en, es in sueltos.items() if es != pares[en] + " por <killed>"] == []
    assert [es for es in verbos.values() if len(es) > len("Muerto a martillazos por <killed>")] == []


def test_la_causa_del_obituario_cabe_en_su_columna(tmp_path):
    """Corre js_probe_obituario.js con node sobre la pantalla del pack. Sin
    node, se salta."""
    _sonda_obituario(tmp_path, con_legends=False)


def test_la_causa_del_obituario_cabe_en_la_columna_de_legends(tmp_path):
    """Lo mismo sobre la pantalla real de Legends, de su zip en DATA_DIR. Sin
    node o sin el zip, se salta."""
    _sonda_obituario(tmp_path, con_legends=True)


def _sonda_obituario(tmp_path, con_legends):
    import shutil
    import subprocess
    import zipfile

    import pytest

    from build_dist import REPO, SRC, version_de
    from measure_coverage import _valor_env

    node = shutil.which("node")
    if node is None:
        pytest.skip("sin node")
    pantalla = SRC / "ui/screens/world/world_obituary_screen.js"
    if con_legends:
        zip_legends = Path(_valor_env("DATA_DIR") or ".") / ("mod_legends-%s.zip" % version_de("mod_legends"))
        if not zip_legends.is_file():
            pytest.skip("sin %s en DATA_DIR" % zip_legends.name)
        pantalla = tmp_path / "world_obituary_screen.js"
        with zipfile.ZipFile(zip_legends) as z:
            pantalla.write_bytes(z.read("ui/screens/world/world_obituary_screen.js"))
    r = subprocess.run([node, str(REPO / "es_pack/tools/js_probe_obituario.js"), str(pantalla),
                        str(SRC / "ui/mods/mod_battle_brothers_es/anchos_es.js"), "34.9" if con_legends else "32"],
                       capture_output=True)
    salida = (r.stdout + r.stderr).decode("utf-8", errors="replace")
    assert "FALLOS: 0" in salida, salida[-6000:]


def test_el_obituario_traduce_la_causa_con_el_verbo_en_ingles_o_ya_traducido(tmp_path):
    """La causa de muerte se guarda como verbo + " by " + matador. Hasta Rosetta
    0.5.x el verbo llegaba en inglés; desde la 0.6.0 llega ya traducido
    ("Asaltado by un bandido") y el caso 38 la dejaba con el «by». Corre
    sq_probe_obituario.nut con los pares del base y el fichero de hooks. Sin
    intérprete Squirrel o sin stdlib, se salta."""
    import os
    import subprocess

    import pytest

    from build_dist import CORPUS, REPO, SRC, emit, es_golosa, literalizar
    from check_syntax import localiza_interprete

    sq = localiza_interprete()
    if sq is None:
        pytest.skip("sin interprete Squirrel disponible")
    stdlib = _stdlib_descomprimido(tmp_path / "stdlib")
    if stdlib is None:
        pytest.skip("sin stdlib (STDLIB_DIR o DATA_DIR en .env)")
    base = tmp_path / "base_es.nut"
    dist = sorted((b for b in load_blocks(CORPUS) if classify(b) == "dist"), key=es_golosa)
    emit(base, [literalizar(b) for b in dist])
    hooks = SRC / "scripts" / "!mods_preload" / "mod_battle_brothers_es_hooks.nut"
    env = dict(os.environ, ROSETTA_DIR=str(REPO), STDLIB_DIR=str(stdlib),
               SONDA_PACKS=str(base), SONDA_HOOKS=str(hooks))
    r = subprocess.run([str(sq), str(REPO / "es_pack" / "tools" / "sq_probe_obituario.nut")],
                       capture_output=True, env=env, timeout=300)
    salida = (r.stdout + r.stderr).decode("utf-8", errors="replace")
    assert "FALLOS: 0" in salida, salida[-6000:]


def test_el_zip_del_pack_lleva_la_capa_de_interfaz():
    """Desde la 5.0.0 hay un solo zip: los .js de src/ui van dentro del zip
    del pack, con las mismas rutas que llevaba el addon suelto, y no hay más
    ui/ que esas."""
    import zipfile

    from build_dist import BUILD, PACK_VERSION, main
    from build_ui_addon import ficheros

    main()
    with zipfile.ZipFile(BUILD / ("mod_battle_brothers_es_%s.zip" % PACK_VERSION)) as z:
        ui = sorted(n for n in z.namelist() if n.startswith("ui/"))
    assert ui == sorted(arco for _, arco in ficheros())
    assert "ui/mods/mod_battle_brothers_es/legends_es.js" in ui


def test_el_preload_carga_fantasybro_tras_el_mod():
    """Fantasy Brothers: su corpus y su enganche se cargan en una cola que va
    tras mod_fantasybro y Rosetta, solo si el mod está, y el enganche después
    del corpus (lee sus pares al cargarse)."""
    from build_dist import MODS, SRC

    assert "mod_fantasybro" in MODS
    t = (SRC / "scripts" / "!mods_preload" / "mod_battle_brothers_es.nut").read_text(encoding="utf-8")
    bloque = re.search(r'mod\.queue\(">mod_fantasybro", ">mod_fantasy_skill_guide", ">mod_rosetta", '
                       r'function \(\) \{.*?\n\}\);', t, re.S)
    assert bloque, "el preload no encola Fantasy Brothers tras el mod, su guía y Rosetta"
    b = bloque.group(0)
    assert '::Hooks.hasMod("mod_fantasybro")' in b
    corpus = b.index('::include("mod_battle_brothers_es/mod_fantasybro_es")')
    assert b.index('::include("mod_battle_brothers_es/fantasybro")') > corpus
    assert (SRC / "mod_battle_brothers_es" / "fantasybro.nut").is_file()
    # La guía de habilidades es un mod aparte: su enganche, solo si está.
    guia = b.index('::Hooks.hasMod("mod_fantasy_skill_guide")')
    assert b.index('::include("mod_battle_brothers_es/fantasybro_guia")') > guia > corpus
    assert b.index("fantasybro_guia_es.js") > guia


def test_lo_que_registra_el_preload_va_en_el_zip():
    """Un .js o .css registrado que no se empaqueta no da error en el juego: solo
    deja de hacer efecto."""
    import re

    from build_dist import SRC
    from build_ui_addon import ficheros

    registrados = set()
    for f in (SRC / "scripts" / "!mods_preload").glob("*.nut"):
        registrados |= set(re.findall(r'register(?:LateJS|JS|CSS)\("(ui/[^"]+)"\)', f.read_text(encoding="utf-8")))
    assert len(registrados) >= 8
    assert not registrados - {arco for _, arco in ficheros()}


def _guia_de_habilidades():
    """El skillbooklist descomprimido (es_pack/fantasybro/fuente/<n>), o salta."""
    import pytest

    from build_dist import REPO

    halladas = sorted((REPO / "es_pack" / "fantasybro" / "fuente").glob("*/scripts/mods/skillbook_config.nut"))
    if not halladas:
        pytest.skip("sin la fuente de Fantasy Brothers (lotes.py --mod fantasybro extraer)")
    return halladas[0].parents[2]


def test_sonda_de_los_encabezados_de_la_guia_de_habilidades():
    """Corre js_probe_fantasybro_guia.js con node y el guide.js real. Sin node o
    sin la fuente del mod, se salta."""
    import shutil
    import subprocess

    import pytest

    from build_dist import REPO, SRC

    guia = _guia_de_habilidades()
    node = shutil.which("node")
    if node is None:
        pytest.skip("sin node")
    r = subprocess.run([node, str(REPO / "es_pack" / "tools" / "js_probe_fantasybro_guia.js"),
                        str(guia / "ui" / "mods" / "skillbook_guide" / "guide.js"),
                        str(SRC / "ui" / "mods" / "mod_battle_brothers_es" / "fantasybro_guia_es.js")],
                       capture_output=True)
    salida = (r.stdout + r.stderr).decode("utf-8", errors="replace")
    assert "FALLOS: 0" in salida, salida[-6000:]


def test_sonda_de_la_guia_de_habilidades(tmp_path):
    """Corre sq_probe_fantasybro_guia.nut con el código real de la guía: lo que
    manda a su ventana sale en castellano."""
    _sonda_fantasybro(tmp_path, "sq_probe_fantasybro_guia.nut", GUIA_DIR=str(_guia_de_habilidades()))


def test_sonda_de_lo_que_compone_fantasybro(tmp_path):
    """Corre sq_probe_fantasybro.nut con el runtime real de Rosetta y los pares
    que irían al zip: la descripción de un recluta de Fantasy Town (dos
    fragmentos pegados), la facción del pueblo y las coletillas de nombres
    tácticos salen en castellano. Necesita un intérprete Squirrel y stdlib; sin
    ellos, se salta."""
    _sonda_fantasybro(tmp_path, "sq_probe_fantasybro.nut")


def _sonda_fantasybro(tmp_path, sonda, **entorno):
    import os
    import subprocess

    import pytest

    from build_dist import IDS, REPO, SRC, cabecera, corpus_del_pack, emit
    from check_syntax import localiza_interprete

    sq = localiza_interprete()
    if sq is None:
        pytest.skip("sin interprete Squirrel disponible")
    stdlib = _stdlib_descomprimido(tmp_path / "stdlib")
    if stdlib is None:
        pytest.skip("sin stdlib (STDLIB_DIR o DATA_DIR en .env)")
    packs = []
    for c in corpus_del_pack():
        if c["id"] not in ("vanilla", "mod_fantasybro"):
            continue
        p = tmp_path / c["ruta"].name
        emit(p, [b for b in load_blocks(c["ruta"]) if classify(b) == "dist"], cabecera(c["id"], c["version"]))
        packs.append(p)
    packs.insert(1, IDS)
    packs.insert(2, REPO / "es_pack" / "src" / "mod_battle_brothers_es" / "claves.nut")
    preload = (SRC / "scripts" / "!mods_preload" / "mod_battle_brothers_es.nut").read_text(encoding="utf-8")
    bloque = re.search(r"::BattleBrothersEs\.ordenaReglas <- function \(\) \{.*?\n\};\n", preload, re.S)
    assert bloque, "el preload perdió ordenaReglas"
    orden = tmp_path / "orden.nut"
    orden.write_bytes(bloque.group(0).encode("utf-8"))
    env = dict(os.environ, ROSETTA_DIR=str(REPO), STDLIB_DIR=str(stdlib),
               SONDA_PACKS=";".join(str(p) for p in packs), SONDA_ORDEN=str(orden), **entorno)
    r = subprocess.run([str(sq), str(REPO / "es_pack" / "tools" / sonda)],
                       capture_output=True, env=env)
    salida = (r.stdout + r.stderr).decode("utf-8", errors="replace")
    assert "FALLOS: 0" in salida, salida[-6000:]


# Const.Strings.ShipNames: los 43 del juego base (scripts/config/strings.nut) y
# los 20 que Legends añade al redefinir la lista (mod_legends/hooks/config/strings.nut).
BARCOS_BASE = (
    "Summer Daze", "Merry Mist", "Howl of the Sea", "Coral Secret", "Sandy Bay",
    "Lady of the Sea", "Solitaire", "Brunhild", "Mathilda", "Comet", "Tetrarch",
    "Lofjord", "Autumn Wind", "Poundmaker", "Brakel", "Seven Stars", "Dark Omen",
    "Concord", "Albatros", "Golden Horse", "Sea Nymph", "Twisted Fate",
    "King's Bounty", "Bald Monk", "Golden Sun", "Vanity", "Brazen", "Tiger's Claw",
    "Sycamore", "Noble Runner", "Bleak Moon", "Clansman", "Whale's Voyage",
    "Quickmatch", "Blackfly", "Ejnar Erikson", "Lindwurm", "Supreme", "Griffon",
    "Axford", "Bertha", "Seagull", "Belzebub",
)
BARCOS_LEGENDS = (
    "Wanderlust", "Kelvin", "The Aldenham", "Dauntless", "The Upright",
    "Admiral Adam", "Seaskipper", "Indomitable", "Loyal Express", "Madam Alberta",
    "Tancred", "Mimic", "Prosperity", "Waukin", "Final Saga", "Gilded Oars",
    "Cheerful Sturgeon", "Mistpiercer", "Pequod", "Oceanroad",
)


def test_los_nombres_de_barco_no_llevan_articulo_ni_posesivo_ingles():
    """El juego mete el nombre en «un barco llamado '%shipname%'», y el inglés
    no lleva artículo: el «El» de navío que se añadía sobraba. Solo lo lleva
    el que en inglés empieza por «The». Tampoco queda un «'s» inglés, que
    además casa con la regla del posesivo cuando un tooltip ya traducido
    vuelve a pasar por el traductor («El King's Bounty» salía «Recompensa de
    El King»). Todos los nombres de la lista tienen par."""
    from build_dist import CORPUS

    pares = {}
    for ruta in (CORPUS, CORPUS.parent / "mod_legends_es.nut"):
        for b in load_blocks(ruta):
            if classify(b) == "dist":
                pares.setdefault(get_field(b, "en"), get_field(b, "es"))
    assert len(BARCOS_BASE) == 43 and len(BARCOS_LEGENDS) == 20
    sin_par = [en for en in BARCOS_BASE + BARCOS_LEGENDS if en not in pares]
    assert sin_par == []
    malos = [(en, pares[en]) for en in BARCOS_BASE + BARCOS_LEGENDS
             if (pares[en].startswith("El ") and not en.startswith("The "))
             or "'s" in pares[en]]
    assert malos == []


def _packs_como_en_el_zip(tmp_path):
    """Los packs del base y de Legends como van al zip, en el orden del preload,
    y al lado orden.nut y memo.nut, el orden de reglas y la memoria de
    translate() que el preload lleva dentro."""
    from build_dist import (CORPUS, IDS, REPO, SRC, cabecera, corpus_del_pack, emit,
                            es_golosa, literalizar)

    base = tmp_path / "base_es.nut"
    dist = sorted((b for b in load_blocks(CORPUS) if classify(b) == "dist"), key=es_golosa)
    emit(base, [literalizar(b) for b in dist])
    packs = [base, IDS, SRC / "mod_battle_brothers_es" / "claves.nut"]
    for c in corpus_del_pack()[1:]:
        p = tmp_path / c["ruta"].name
        emit(p, [b for b in load_blocks(c["ruta"]) if classify(b) == "dist"], cabecera(c["id"], c["version"]))
        packs.append(p)
    preload = (SRC / "scripts" / "!mods_preload" / "mod_battle_brothers_es.nut").read_text(encoding="utf-8")
    orden = re.search(r"::BattleBrothersEs\.ordenaReglas <- function \(\) \{.*?\n\};\n", preload, re.S)
    memo = re.search(r"\n// Memoria de translate\(\).*?\n\}\)\(::Rosetta\);\n", preload, re.S)
    assert orden and memo, "el preload perdió ordenaReglas o la memoria de translate()"
    (tmp_path / "orden.nut").write_bytes(
        ('if (!("BattleBrothersEs" in getroottable())) ::BattleBrothersEs <- {};\n'
         + orden.group(0)).encode("utf-8"))
    piezas = (SRC / "mod_battle_brothers_es" / "piezas.nut").read_text(encoding="utf-8")
    (tmp_path / "memo.nut").write_bytes((piezas + memo.group(0)).encode("utf-8"))
    return packs


def test_un_texto_ya_traducido_no_cambia_al_volver_a_traducirse(tmp_path):
    """Rosetta envuelve ::buildTextFromTemplate con ::Rosetta._, y en Legends 20
    cada línea de tooltip ya traducida vuelve a pasar por ahí: si un «es» casa
    con otro par o con una regla, el jugador lee la segunda traducción («El
    King's Bounty» salía «Recompensa de El King»). Corre
    sq_probe_doble_pasada.nut con el runtime real, los packs como en el zip y
    el orden y la memoria del preload: ningún valor literal ni por id del base
    o de Legends cambia, pasa del tope de llamadas o lanza un error, salvo las
    excepciones anotadas en la sonda. Sin intérprete Squirrel o sin stdlib, se
    salta."""
    import os
    import subprocess

    import pytest

    from build_dist import REPO
    from check_syntax import localiza_interprete

    sq = localiza_interprete()
    if sq is None:
        pytest.skip("sin interprete Squirrel disponible")
    stdlib = _stdlib_descomprimido(tmp_path / "stdlib")
    if stdlib is None:
        pytest.skip("sin stdlib (STDLIB_DIR o DATA_DIR en .env)")
    packs = _packs_como_en_el_zip(tmp_path)
    env = dict(os.environ, ROSETTA_DIR=str(REPO), STDLIB_DIR=str(stdlib),
               SONDA_PACKS=";".join(str(p) for p in packs),
               SONDA_ORDEN=str(tmp_path / "orden.nut"), SONDA_MEMO=str(tmp_path / "memo.nut"),
               SONDA_TOPE="3000")
    r = subprocess.run([str(sq), str(REPO / "es_pack" / "tools" / "sq_probe_doble_pasada.nut")],
                       capture_output=True, env=env, timeout=600)
    salida = (r.stdout + r.stderr).decode("utf-8", errors="replace")
    # sq.exe vuelca la pila de cada excepción, también de las que la sonda
    # captura: las líneas de la sonda son las que empiezan por dos espacios.
    propias = "\n".join(l for l in salida.splitlines() if l.startswith(("  ", "FALLOS")))
    print(propias[-3000:])
    assert "FALLOS: 0" in salida, propias[-6000:] or salida[-6000:]


def test_un_nombre_de_pila_no_se_traduce_como_pieza_de_arma(tmp_path):
    """Grim, Violent y Cord son nombres de personaje en Legends y piezas de los
    nombres de arma. Corre sq_probe_nombres_de_pila.nut con el runtime real y
    los packs como en el zip: el nombre suelto se queda y «Grim Sword» sale
    «Espada recta de mal gesto». Sin intérprete Squirrel o sin stdlib, se
    salta; que no hay par suelto se comprueba siempre."""
    import os
    import subprocess

    import pytest

    from build_dist import REPO, corpus_del_pack
    from check_syntax import localiza_interprete

    sueltos = {get_field(b, "en") for c in corpus_del_pack() for b in load_blocks(c["ruta"])}
    assert not {"Grim", "Violent", "Cord"} & sueltos

    sq = localiza_interprete()
    if sq is None:
        pytest.skip("sin interprete Squirrel disponible")
    stdlib = _stdlib_descomprimido(tmp_path / "stdlib")
    if stdlib is None:
        pytest.skip("sin stdlib (STDLIB_DIR o DATA_DIR en .env)")
    packs = _packs_como_en_el_zip(tmp_path)
    env = dict(os.environ, ROSETTA_DIR=str(REPO), STDLIB_DIR=str(stdlib),
               SONDA_PACKS=";".join(str(p) for p in packs), SONDA_ORDEN=str(tmp_path / "orden.nut"),
               SONDA_MEMO=str(tmp_path / "memo.nut"))
    r = subprocess.run([str(sq), str(REPO / "es_pack" / "tools" / "sq_probe_nombres_de_pila.nut")],
                       capture_output=True, env=env, timeout=120)
    salida = (r.stdout + r.stderr).decode("utf-8", errors="replace")
    assert "FALLOS: 0" in salida, salida[-3000:]


def test_los_modificadores_de_las_piezas_famosas_estan_todos_y_traducidos():
    """piezas.nut monta el nombre de las piezas famosas con los modificadores de
    config/item_names.nut y los que añaden los mods. Cada uno tiene par (o va en
    PROPIOS), no cambia de género («empapado») y, si están las fuentes, no falta
    ninguno."""
    from build_dist import REPO, SRC, corpus_del_pack
    from rutas import ARBOLES

    texto = (SRC / "mod_battle_brothers_es" / "piezas.nut").read_text(encoding="utf-8")
    lista = re.search(r"foreach \(m in \[(.*?)\]\)", texto, re.S).group(1)
    mios = set(re.findall(r'"([^"]+)"', lista))
    assert len(mios) > 150
    pares = {get_field(b, "en"): get_field(b, "es") for c in corpus_del_pack() for b in load_blocks(c["ruta"])
             if classify(b) == "dist" and 'mode = "pattern"' not in b}
    assert mios - set(pares) == {"Grim", "Violent"}
    assert [m for m in mios & set(pares) if " " not in pares[m] and pares[m][-1] in "oa"] == ["Murderous"]  # homicida

    faltan = set()
    fuentes = [ARBOLES / "original_current/scripts/config/item_names.nut",
               *(REPO / "es_pack").glob("*/fuente/**/item_names.nut")]
    for f in fuentes:
        if not f.is_file():
            continue
        t = re.sub(r"(?m)^\s*//.*$", "", f.read_text(encoding="utf-8", errors="replace"))
        for m in re.finditer(r"Strings\.\w+(?:Prefix|Suffix)(?:\.extend\(\[|\s*(?:<-|=)\s*\[)(.*?)\]", t, re.S):
            faltan |= {s.replace("\\'", "'") for s in re.findall(r'"((?:[^"\\]|\\.)*)"', m.group(1))} - mios
    assert faltan == set()


def test_los_botones_de_prueba_del_zip_de_depuracion(tmp_path):
    """Corre sq_probe_pruebas.nut: todos los botones con un juego de mentira. El
    de las piezas no entrega plantillas (legend_named_glove cerró el juego el
    28/12) y la batería recorre todos los grupos sin fallos."""
    import os
    import subprocess

    import pytest

    from build_dist import REPO
    from check_syntax import localiza_interprete

    sq = localiza_interprete()
    if sq is None:
        pytest.skip("sin interprete Squirrel disponible")
    stdlib = _stdlib_descomprimido(tmp_path / "stdlib")
    if stdlib is None:
        pytest.skip("sin stdlib (STDLIB_DIR o DATA_DIR en .env)")
    r = subprocess.run([str(sq), str(REPO / "es_pack/tools/sq_probe_pruebas.nut")], capture_output=True, timeout=60,
                       env=dict(os.environ, ROSETTA_DIR=str(REPO), STDLIB_DIR=str(stdlib)))
    salida = (r.stdout + r.stderr).decode("utf-8", errors="replace")
    assert "FALLOS: 0" in salida, salida[-3000:]


def test_el_lector_de_la_bateria_avisa_de_lo_que_se_escapaba(tmp_path):
    """El 28/12 la batería dejó en el log los oficios de una situación en inglés y
    un grupo entero sin mirar, y ninguna de las dos cosas se vio al leerlo."""
    import lee_bateria as lb

    corpus = tmp_path / "x_es.nut"
    corpus.write_text('en = "Witchhunter"\nes = "Cazador de brujas"\nen = "Hans"\nes = "Hans"\n', encoding="utf-8")
    log = "".join('<div class="info"><div class="text">%s</div></div>' % l for l in [
        "[es-bateria] situación: empieza",
        "[es-bateria] situación | x.nut | Reclutas más probables: Witchhunter | Hans vuelve",
        "[es-bateria] situación | y.nut | Al norte de el pueblo\\n&lt;b>%cifra%&lt;/b> | [color=#1]mal",
        "[es-bateria] situación: 2 con texto, 0 vacíos, 0 con fallo",
        "[es-bateria] habilidad: 0 con texto, 1547 vacíos, 1 con fallo",
        "[es-bateria-fallo] habilidad | skill.nut | the index 'skill' does not exist",
        "[es-bateria] evento: 0 con texto, 900 sin nada pendiente, 0 con fallo",
        "[es-depuracion] Buy the thing"])
    textos, resumenes, fallos, vistos = lb.lee(log)
    assert len(textos) == 4 and len(fallos) == 1 and vistos == ["Buy the thing"]
    assert lb.ciegos(textos, resumenes) == ["habilidad"]
    assert [(t, w) for _, t, w in lb.ingles(textos, lb.vocabulario([corpus]))] == [
        ("Reclutas más probables: Witchhunter", ["witchhunter"])]
    assert sorted(que for que, *_ in lb.raros(textos)) == ["contracción", "etiqueta [color] descuadrada", "variable sin rellenar"]


def test_las_casas_que_no_cambian_llevan_su_von_escrito():
    """Rosetta, después de la 0.6.0, da por traducido un par idéntico: la regla
    «von <name:t>» sacaría «de Kaltenborn» para las casas que conservan su
    nombre y lo tienen como par en el base. Cada una necesita su literal."""
    from build_dist import CORPUS, REPO

    tabla = (REPO / "es_pack" / "legends" / "casas_nobles.tsv").read_text(encoding="utf-8")
    pares = dict(re.findall(r'\ben = "([^"\n]*)"\n\s*es = "([^"\n]*)"', CORPUS.read_text(encoding="utf-8")))
    iguales = [en for en, es in (l.split("\t")[:2] for l in tabla.splitlines()[1:])
               if en == es and pares.get(en) == en]
    assert iguales
    assert [en for en in iguales if pares.get("von " + en) != "von " + en] == []


def test_ninguna_casa_noble_toma_la_traduccion_de_otro_texto(tmp_path):
    """Las casas nobles se nombran con literales que a veces son también un arma
    o un pueblo. Corre sq_probe_casas.nut con el runtime real, los packs como en
    el zip y el fichero de hooks: cada casa de casas_nobles.tsv sale con su
    castellano en todas las formas en que el juego la compone. Si están las
    fuentes del juego o de Legends, comprueba además que no falta ninguna. Sin
    intérprete Squirrel o sin stdlib, se salta la parte de la sonda."""
    import os
    import subprocess

    import pytest

    from build_dist import REPO
    from check_syntax import localiza_interprete
    from rutas import ARBOLES

    tabla = (REPO / "es_pack" / "legends" / "casas_nobles.tsv").read_text(encoding="utf-8")
    casas = [l.split("\t")[:2] for l in tabla.splitlines()[1:]]
    nombres = [c[0] for c in casas]
    assert len(set(nombres)) == len(nombres) and all(len(c) == 2 and all(c) for c in casas)
    for fuente in (REPO / "es_pack/legends/fuente/mod_legends/hooks/config/strings.nut",
                   ARBOLES / "original_current/scripts/config/strings.nut"):
        if fuente.is_file():
            m = re.search(r"NobleHouseNames\s*(?:<-|=)\s*\[(.*?)\]",
                          fuente.read_text(encoding="utf-8", errors="replace"), re.S)
            assert m, fuente
            assert set(re.findall(r'"([^"]+)"', m.group(1))) - set(nombres) == set()

    sq = localiza_interprete()
    if sq is None:
        pytest.skip("sin interprete Squirrel disponible")
    stdlib = _stdlib_descomprimido(tmp_path / "stdlib")
    if stdlib is None:
        pytest.skip("sin stdlib (STDLIB_DIR o DATA_DIR en .env)")
    packs = _packs_como_en_el_zip(tmp_path)
    (tmp_path / "casas.nut").write_bytes(
        ("return [\n" + "".join('["%s", "%s"],\n' % tuple(c) for c in casas) + "];\n").encode("utf-8"))
    env = dict(os.environ, ROSETTA_DIR=str(REPO), STDLIB_DIR=str(stdlib),
               SONDA_PACKS=";".join(str(p) for p in packs), SONDA_ORDEN=str(tmp_path / "orden.nut"),
               SONDA_CASAS=str(tmp_path / "casas.nut"))
    r = subprocess.run([str(sq), str(REPO / "es_pack" / "tools" / "sq_probe_casas.nut")],
                       capture_output=True, env=env, timeout=120)
    salida = (r.stdout + r.stderr).decode("utf-8", errors="replace")
    assert "CASAS: %d\n" % len(casas) in salida.replace("\r", "") and "FALLOS: 0" in salida, salida[-3000:]


def _fallos_resaltado(es):
    """Lo que incumple la regla de resaltado en la descripción de un origen."""
    fallos = ["color %s" % c for c in re.findall(r"\[color=([^\]]*)\]", es)
              if c not in ("#dda21f", "#1e861e", "#a22424")]
    # El dorado es de las cabeceras: solo al empezar una línea.
    fallos += ["dorado a mitad de línea: " + m[1] for m in re.finditer(r"\[color=#dda21f\](.*?)\[/color\]", es)
               if not re.search(r"(^|\n|\[p\])\s*$", es[:m.start()])]
    # Los datos van en verde o rojo: aquí se quitan y no debe quedar ninguno.
    resto = re.sub(r"\[color=#(1e861e|a22424)\].*?\[/color\]", "", es)
    fallos += ["sin marcar: " + m for m in re.findall(r"\d+ ?%|\+\d+", resto)]
    fallos += ["ventaja sin marcar: " + m for m in re.findall(r"\bla ventaja «?[A-ZÁÉÍÓÚÑ]\w*", resto)]
    return fallos


def test_los_origenes_resaltan_solo_los_datos_y_con_tres_colores():
    """Descripciones de los orígenes (decisión de Yass del 22/12): cabeceras en
    dorado, y en verde o rojo la cifra o la ventaja que favorece o perjudica.
    Si el color es el que toca, o si falta un dato sin cifra, no lo ve el test."""
    from build_dist import CORPUS
    from lotes import bloques

    assert _fallos_resaltado("[p][color=#dda21f]Uno:[/color] Un [color=#1e861e]5%[/color] más.[/p]") == []
    for malo in ("[color=%positive%]5%[/color]", "Hay [color=#dda21f]brutos[/color]", "un 5% más",
                 "obtiene la ventaja Berserker", "obtiene la ventaja «Esquivar»", "obtienen +10"):
        assert _fallos_resaltado(malo), malo

    vistos, malos = 0, []
    for nombre in ("base_es.nut", "mod_legends_es.nut", "mod_sellswords_es.nut", "mod_reforged_es.nut"):
        for b in bloques((CORPUS.parent / nombre).read_text(encoding="utf-8")):
            # Sellswords guarda los textos de sus orígenes en strings.nut.
            de_origen = "scenarios\\world\\" in b.file or "_scenario.Description" in (b.contexto or "")
            if (not de_origen or not b.es or "[color=" not in b.es
                    or (b.contexto and not b.contexto.endswith(("m.Description", "_scenario.Description")))):
                continue
            vistos += 1
            malos += [(nombre, b.file.split("\\")[-1], f) for f in _fallos_resaltado(b.es)]
    assert vistos > 50, vistos
    assert malos == []


def test_las_marcas_de_color_de_legends_solo_van_donde_el_ingles_las_lleva():
    """%positive%, %perk% y las demás las sustituye Legends al montar el texto con
    ::Legends.tooltip. Si el inglés no lleva ninguna, su texto no pasa por ahí:
    la marca llega tal cual al BBCode, que pinta en negro el color que no
    entiende (lo vio un jugador en las descripciones de los orígenes)."""
    from build_dist import CORPUS
    marcas = re.compile(r"\[color=%\w+%\]")
    malos = []
    for corpus in sorted(CORPUS.parent.glob("*.nut")):
        for bloque in load_blocks(corpus):
            en, es = get_field(bloque, "en"), get_field(bloque, "es")
            if en and es and marcas.search(es) and not marcas.search(en):
                malos.append((corpus.name, en[:80]))
    assert malos == []
