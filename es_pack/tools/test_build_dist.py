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
    # translated literal -> dist; empty -> drop; raw placeholder -> wip; valid
    # typed pattern -> dist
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
    # Two DIFFERENT files: if the rosetta globals were not cleared between loads,
    # the second load would drag along the blocks of the first one (being
    # different, with no dedup by REF_BLOCKS[en]) and the count would not be the
    # second file's own (3).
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


# --- F1: the runtime's real contract (validateRule in rosetta/core.nut) ---

def test_classify_valid_typed_pattern_is_dist():
    block = ('{\n mode = "pattern"\n'
             ' en = "Has a range of <range:int> tiles"\n'
             ' es = "Tiene un alcance de <range> casillas"\n}')
    assert classify(block) == "dist"


def test_classify_es_label_renamed_is_wip():
    # Valid shape on both sides, but the es label does not exist in en
    # (validateRule: "Label '%s' is in '%s' but not in 'en'").
    block = ('{\n mode = "pattern"\n'
             ' en = "Has a range of <range:int> tiles"\n'
             ' es = "Tiene un alcance de <alcance> casillas"\n}')
    assert classify(block) == "wip"


def test_classify_es_placeholder_without_en_is_wip():
    # en without placeholders, es with one: the label cannot exist in en (labels
    # is empty) and it used to reach dist, aborting the whole pack.
    block = '{\n en = "Your Task"\n es = "Tu <tarea>"\n}'
    assert classify(block) == "wip"


def test_classify_unsupported_sub_type_is_wip():
    # "integer" is not in SUBS/subRes -> validateRule would throw "Label type
    # 'integer' is not supported".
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
    # matchParts reaches assert(cond, "msg"), and the game's assert takes only one
    # argument: "wrong number of parameters" with any text of the key.
    block = ('{\n mode = "pattern"\n'
             ' en = "<desc:str><c:tag>From the Sword perk group[/color]"\n'
             ' es = "<desc><c>Del grupo de ventajas Espada[/color]"\n}')
    assert classify(block) == "wip"


def test_classify_val_seguido_de_porcentaje_is_wip():
    # The val sub ends in %? and matchParts does not backtrack: the whole "25%"
    # goes into the slot and the literal "%" no longer matches.
    block = ('{\n mode = "pattern"\n'
             ' en = "Deal [color=%positive%]<bonus:val>%[/color] more damage"\n'
             ' es = "Inflige un [color=%positive%]<bonus>%[/color] más de daño"\n}')
    assert classify(block) == "wip"


# --- F4: the quarantine must not be a loadable pack ---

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
    """secciones: [(fichero, [(en, es), ...]), ...] -> path to a minimal corpus."""
    lineas = []
    for fichero, pares in secciones:
        lineas.append("    // FILE: scripts\\config\\%s" % fichero)
        for en, es in pares:
            lineas += ["    {", '        en = "%s"' % en, '        es = "%s"' % es, "    }"]
    ruta = tmp_path / "corpus_es.nut"
    ruta.write_text("\n".join(lineas) + "\n", encoding="utf-8")
    return ruta


def test_dup_vecino_detecta_valor_del_vecino_en_la_misma_tabla(tmp_path):
    """The real signature: Lindwurms was left with "Trols", the value of Unholds."""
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
    """Two entries that differ only in an accent mark are the same translation
    with a typo in one of the two, not two different ones. The comparer folds the
    accents so that they show up without fixing the accent first. Real case: Nomad
    Camp and Nomad Encampment both said "Campamento nomada", one with the accent
    mark and the other without it."""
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
    """Case is used on purpose to tell apart the capitalized variants that the
    game keeps separately, so "el Perro" and "El Perro" are NOT a duplicate."""
    from checks import dup_vecino

    ruta = _corpus_falso(tmp_path, [("character_names.nut", [
        ("the Hound", "el Perro"),
        ("The Hound", "El Perro"),
    ])])
    assert dup_vecino(ruta) == []


def test_dup_vecino_ignora_tablas_distintas(tmp_path):
    """Sharing a translation between different files is normal and gives no
    warning."""
    from checks import dup_vecino
    ruta = _corpus_falso(tmp_path, [
        ("strings.nut", [("Unholds", "Trols")]),
        ("item_names.nut", [("Trolls", "Trols")]),
    ])
    assert dup_vecino(ruta) == []


def test_tildes_avisa_siempre_de_las_formas_que_no_son_palabra():
    """The rarity filter lets the wrong form through when it is repeated a lot:
    "barbaro" appeared 7 times against 71 of "barbaro" with its accent mark and
    there was no warning. These forms are not words in Spanish, so they always
    give a warning."""
    from checks import revisar

    datos = [("A barbarian camp", "Campamento barbaro %d" % i) for i in range(20)]
    avisos = revisar(datos)["TILDES"]
    assert len(avisos) == 20
    assert "bárbaro" in avisos[0]


def test_variantes_avisa_de_rama_perdida():
    """The game picks a random branch inside {a|b|c}. If the Spanish has fewer,
    the choice is thrown off."""
    from checks import revisar

    datos = [("{one|two|three}", "{uno|dos}")]
    avisos = revisar(datos)["VARIANTES"]
    assert len(avisos) == 1 and "pierde 1" in avisos[0]


def test_variantes_no_avisa_si_el_ingles_ya_viene_desparejado():
    """The game itself has texts with unbalanced braces. What matters is that the
    Spanish has the SAME structure as the English, not that it is balanced: 21 of
    23 cases that looked broken were already broken in English."""
    from checks import revisar

    datos = [("{a|b", "{a|b")]
    assert revisar(datos)["VARIANTES"] == []


def test_variantes_cuenta_las_llaves_codificadas():
    """The corpus stores the braces as \\x7b and \\x7d."""
    from checks import revisar

    datos = [("\\x7bone|two\\x7d", "{uno|dos}")]
    assert revisar(datos)["VARIANTES"] == []


def test_tokens_avisa_de_deformado_y_de_indefinido():
    """A malformed %token% is shown raw to the player, and one that the English
    never uses has nothing to be filled with. Nobody was watching this, and a
    sweep of accent marks left %región% in place of %region%."""
    from checks import revisar

    deformado = revisar([("Near %region%", "Cerca de %región%")])["TOKENS"]
    indefinido = revisar([("You see %name%", "Ves a %name% en %townname%")])["TOKENS"]
    assert len(deformado) == 1 and "%región%" in deformado[0]
    assert len(indefinido) == 1 and "%townname%" in indefinido[0]
    # the malformed token does not also count as trimmed text: the good one is not
    # missing, it is right there, misspelled
    assert revisar([("Near %region%", "Cerca de %región%")])["RECORTE"] == []


def test_tokens_calla_si_el_ingles_ya_usa_ese_token():
    """Repeating a token that the English uses in another branch is safe: the
    event defines it. Sometimes it is the Spanish correcting the English, which in
    event_162 writes 'you meet with employer' without the percent signs."""
    from checks import revisar

    datos = [("Meet employer. | %employer% pays you",
              "Reunete con %employer%. | %employer% te paga")]
    assert revisar(datos)["TOKENS"] == []


def test_recorte_separa_la_rama_resumida_de_la_rama_perdida():
    """Losing a token with the branches matching is the signature of a branch
    translated as a summary, and it is fixed by translating, not by touching
    markers. If branches are missing as well, the warning is not issued: VARIANTES
    already covers that."""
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
    """The inside of <captura>, %token% and [color=...] is syntax, not prose.
    Warning that it lacks an accent mark leads to breaking the pair: the name of
    the capture has to match the English one literally. It happened twice with
    <vision>."""
    from checks import revisar

    datos = [("Vision <vision:val_tag>", "Visión <vision>")] * 5
    assert revisar(datos)["TILDES"] == []


def test_tildes_no_avisa_de_homografos_protegidos():
    """"perdida" ("lost") is a participle and is correct without an accent mark;
    there must be no warning even though "perdida" with an accent mark ("loss")
    exists as a noun."""
    from checks import revisar

    datos = [("Lost crypt", "Cripta perdida")]
    assert revisar(datos)["TILDES"] == []


def test_tildes_calla_con_el_subjuntivo_detras_de_una_subordinada():
    """"dondequiera que los encontraran" ("wherever they found them") is
    subjunctive and takes no accent mark; "los encontraran maniana" ("they will
    find them tomorrow") would be future and would take one. Only the subordinate
    clause tells them apart, and without this rule eighteen of twenty warnings
    were perfectly written forms that buried the two real defects."""
    from checks import revisar

    # the canon is built from what appears ten times or more
    ruido = [("x", "Los encontrarán mañana en el bosque profundo")] * 10
    subjuntivo = [("Wherever", "Juraron vencerlos dondequiera que los encontraran")]
    assert revisar(ruido + subjuntivo)["TILDES"] == []

    # with no subordinate clause before it, the warning still comes out
    suelto = [("Later", "Los encontraran en el bosque profundo mañana")]
    assert len(revisar(ruido + suelto)["TILDES"]) == 1


def test_gt_align_empareja_anclas_y_sustituciones_del_mismo_tamano():
    """Inside an equal block, i with i. Inside a replaced block of the same size,
    too. A gap of different sizes is NOT paired: that is what avoids solving by
    elimination, which already proved to be guesswork."""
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
    assert (1, 1) not in pares          # the gap is not resolved
    assert (0, 0) in pares and (2, 3) in pares   # the anchors are
    assert ambiguos == 1


def test_dup_vecino_ignora_entradas_lejanas(tmp_path):
    """Outside the window they are no longer neighbors: it is synonymy, not
    displacement."""
    from checks import dup_vecino
    from checks import VENTANA_VECINO
    relleno = [("relleno %d" % i, "relleno %d" % i) for i in range(VENTANA_VECINO + 5)]
    ruta = _corpus_falso(tmp_path, [("strings.nut",
                                     [("Unholds", "Trols")] + relleno + [("Ogres", "Trols")])])
    assert dup_vecino(ruta) == []


def test_check_syntax_acepta_nut_valido_y_rechaza_roto(tmp_path):
    """If there is a Squirrel interpreter, it must tell a valid .nut from a broken
    one. With no interpreter the check does not apply and the test is skipped."""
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
    """load_blocks borrows the module globals of rosetta.py, so it has to leave
    them as it found them.

    If it does not, the parser is left in lang="es" with the accumulators full and
    the upstream suite fails when it runs in the same process as ours: its tests
    expect the default language and a clean KNOWN_WORDS.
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
    """The count of repeated `en` that the build reports has to survive the
    restoration of the parser: rosetta.DUP_BLOCKS goes back to its previous value
    on leaving the context, so the figure is stored inside it."""
    from build_dist import DUPS_DEL_ULTIMO_LOAD

    f = tmp_path / "dups_es.nut"
    f.write_text(FIXTURE_DUPS, encoding="utf-8")

    bloques = load_blocks(f)
    assert len(bloques) == 2
    assert len(DUPS_DEL_ULTIMO_LOAD) == 1


def test_ui_addon_lleva_solo_ui_y_ningun_directorio(tmp_path):
    """The criterion that was verified in play: the addon zip contains only ui/.
    The fonts go in a loose gfx/ folder because the renderer loads them by disk
    path; inside the zip, the input/output error persists (KNOWN_ISSUES, "Ruido en
    el log"). No directory entries: the content of the zip is exactly the list of
    files."""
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
    """Same sources, same artifact byte for byte: the entries carry a fixed date.
    That makes it possible to state that what was built is what was verified,
    instead of assuming it."""
    from build_ui_addon import construye

    a, b = tmp_path / "a.zip", tmp_path / "b.zip"
    construye(a)
    construye(b)
    assert a.read_bytes() == b.read_bytes()


def test_ui_addon_rechaza_lo_que_no_es_ui(tmp_path):
    """Packaging something that is not ui/ has to break the build, not slip in:
    the failure is only noticed while playing."""
    import pytest

    from build_ui_addon import construye

    suelto = tmp_path / "misc.css"
    suelto.write_text("body {}", encoding="utf-8")
    with pytest.raises(SystemExit):
        construye(tmp_path / "addon.zip", [(suelto, "ui/mods/msu/css/misc.css"),
                                           (suelto, "gfx/fonts/cinzel/x.ttf")])


def test_ui_addon_no_distribuye_los_ficheros_excluidos(tmp_path):
    """The two .js files that are not distributed cannot reappear in src/ui: one
    takes away the player's fourth map speed button and the other is identical to
    the game's. Putting them back is a build failure, not a silent regression."""
    import pytest

    from build_ui_addon import EXCLUIDOS, construye, ficheros

    presentes = {arco for _, arco in ficheros()}
    assert not (presentes & set(EXCLUIDOS)), "un excluido volvio a src/ui"

    # and if it comes back, the build aborts instead of packaging it
    arco = next(iter(EXCLUIDOS))
    suelto = tmp_path / "vuelto.js"
    suelto.write_text("// da igual el contenido", encoding="utf-8")
    with pytest.raises(SystemExit):
        construye(tmp_path / "addon.zip", [(suelto, arco)])


def _juego_falso(tmp_path, ficheros):
    """A fake game .dat: a zip with the ui/ paths it is asked for."""
    import zipfile

    dat = tmp_path / "data_001.dat"
    with zipfile.ZipFile(dat, "w") as z:
        for arco, texto in ficheros.items():
            z.writestr(arco, texto)
    return dat


def _capa(tmp_path, ficheros):
    """A fake src/ui with the .js files it is asked for."""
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
    """Translating changes literals, and that is not drift. If this did not stay
    quiet, the tool would warn about every translated file and nobody would look
    at it again."""
    import zipfile

    from check_ui_drift import revisa

    arco = "ui/screens/x.js"
    dat = _juego_falso(tmp_path, {arco: VANILLA_JS})
    src = _capa(tmp_path, {arco: VANILLA_JS.replace("Day ", "Dia ")})
    assert revisa(zipfile.ZipFile(dat), src) == []


def test_drift_ve_el_codigo_que_le_falta_a_nuestra_copia(tmp_path):
    """The real failure to catch: the game gains a button and our copy, which is
    older, hides it. That is what happened with the clock in the top bar."""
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
    """Identical to the game's: dead weight that freezes that copy at the next
    update. This is the case of character_screen_paperdoll_module.js."""
    import zipfile

    from check_ui_drift import SIN_TRADUCIR, revisa

    arco = "ui/screens/x.js"
    dat = _juego_falso(tmp_path, {arco: VANILLA_JS})
    src = _capa(tmp_path, {arco: VANILLA_JS})
    assert [c for c, _, _, _ in revisa(zipfile.ZipFile(dat), src)] == [SIN_TRADUCIR]


def test_drift_avisa_del_fichero_que_el_juego_ya_no_tiene(tmp_path):
    """If the game renames or removes the module, our copy replaces nothing."""
    import zipfile

    from check_ui_drift import AUSENTE, revisa

    dat = _juego_falso(tmp_path, {"ui/screens/otro.js": VANILLA_JS})
    src = _capa(tmp_path, {"ui/screens/x.js": VANILLA_JS})
    assert [c for c, _, _, _ in revisa(zipfile.ZipFile(dat), src)] == [AUSENTE]


def test_drift_solo_acepta_el_aviso_con_las_cuentas_que_se_juzgaron():
    """A warning that has already been judged does not sound again, or people
    learn to ignore the tool. But if the game changes that file AGAIN, the counts
    change and it has to reappear: that is why they are pinned."""
    from check_ui_drift import ACEPTADOS, CODIGO, SIN_TRADUCIR, esta_aceptado

    arco, (cuentas, motivo) = next(iter(ACEPTADOS.items()))
    assert motivo.strip(), "un aceptado sin motivo escrito no vale"
    assert esta_aceptado(CODIGO, arco, *cuentas)
    assert not esta_aceptado(CODIGO, arco, cuentas[0] + 1, cuentas[1])
    # and accepting a code divergence does not forgive the other classes
    assert not esta_aceptado(SIN_TRADUCIR, arco, 0, 0)


def test_drift_no_hay_deriva_en_la_capa_que_se_distribuye():
    """The repo's layer matches the game, or the warning has been judged. If there
    is no game at hand the test does not apply: there is nothing to compare with."""
    import pytest

    from check_ui_drift import abre_datos, data_dir_del_env, esta_aceptado, revisa

    ruta = data_dir_del_env()
    if not ruta:
        pytest.skip("sin DATA_DIR en .env: no hay juego con el que comparar")
    _, zjuego = abre_datos(ruta)
    nuevos = [a for a in revisa(zjuego) if not esta_aceptado(*a)]
    assert nuevos == [], "deriva sin juzgar: %s" % nuevos


def test_los_dos_zips_y_los_dos_preloads_declaran_la_misma_version():
    """A single pack version for everything that is distributed. If a preload lags
    behind, the game and MSU report a version that is not the one of the zip."""
    import re as _re

    from build_dist import PACK_VERSION, SRC
    from build_ui_addon import UI_VERSION

    assert UI_VERSION == PACK_VERSION
    # semver: X.Y.Z, with an optional prerelease tag (5.0.0-beta.1)
    assert _re.fullmatch(r"\d+\.\d+\.\d+(-[0-9A-Za-z.]+)?", PACK_VERSION), PACK_VERSION
    preloads = sorted((SRC / "scripts" / "!mods_preload").glob("*.nut"))
    assert len(preloads) == 2, preloads
    for p in preloads:
        m = _re.search(r'Version = "([^"]+)"', p.read_text(encoding="utf-8"))
        assert m and m.group(1) == PACK_VERSION, (p.name, m and m.group(1))
    # And the main menu line, which is written in JS
    portada = (SRC / "ui" / "mods" / "mod_battle_brothers_es" / "portada_es.js").read_text(encoding="utf-8")
    m = _re.search(r"var VERSION = '([^']+)'", portada)
    assert m and m.group(1) == PACK_VERSION, ("portada_es.js", m and m.group(1))


def test_la_ficha_de_msu_declara_la_version_del_juego_y_de_cada_mod():
    import re as _re

    import tomllib

    from build_dist import GAME_VERSION, MODS, SRC

    t = (SRC / "scripts" / "!mods_preload" / "mod_battle_brothers_es.nut").read_text(encoding="utf-8")
    assert _re.search(r'GameVersion = "([^"]+)"', t).group(1) == GAME_VERSION
    # One per mod, and none forgotten: 6.0.0 added three and the info page still
    # talked only about Legends and Stronghold.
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
    """The mirror that really matters. build_dist.SUBS is a handmade copy of the
    runtime's subRes, and if upstream adds a type, the build starts sending valid
    pairs to quarantine without saying anything. This derives it from the runtime
    and compares, so the copy cannot fall behind in silence."""
    from build_dist import SUBS
    from check_upstream_drift import lee_runtime, subs_del_runtime

    texto, _ = lee_runtime()
    assert subs_del_runtime(texto) == SUBS


def test_upstream_ve_un_tipo_de_sub_nuevo():
    """Upstream adds a type: we have to find out, because the pairs that use it
    are going to quarantine while being valid."""
    from check_upstream_drift import revisa

    avisos = revisa(_runtime(tipos=("int", "val", "word", "str", "line",
                                    "tag", "img", "date")))
    espejo = [a for a in avisos if a[0] == "ESPEJO"]
    assert len(espejo) == 1
    assert "date" in espejo[0][2]
    assert "cuarentena" in espejo[0][2]


def test_upstream_ve_un_tipo_de_sub_retirado():
    """The dangerous case, and the message has to say why: we would distribute
    pairs that the runtime rejects while loading, and that aborts the whole
    translation in the game of whoever installs it."""
    from check_upstream_drift import revisa

    avisos = revisa(_runtime(tipos=("int", "val", "word", "str", "line", "tag")))
    espejo = [a for a in avisos if a[0] == "ESPEJO"]
    assert len(espejo) == 1
    assert "img" in espejo[0][2]
    assert "aborta" in espejo[0][2]


def test_upstream_ve_que_validateRule_ha_cambiado():
    """Reimplemented logic cannot be compared with its original, so the hash is
    pinned and a warning is given. A change does not mean broken: it means go and
    read it."""
    from check_upstream_drift import revisa

    avisos = revisa(_runtime(extra="if (algo) throw 'regla nueva';"))
    contratos = [a for a in avisos if a[0] == "CONTRATO"]
    assert any(q == "validateRule" for _, q, _ in contratos)


def test_upstream_ve_la_version_declarada_distinta():
    # Any version that is not the expected one, so that the test does not expire
    # every time adopting a release moves the pinned version.
    from check_upstream_drift import revisa

    avisos = revisa(_runtime(version="9.9.9"))
    assert any(c == "VERSION" and "9.9.9" in d for c, _, d in avisos)


def test_upstream_falla_a_gritos_si_no_reconoce_el_bloque_subRes():
    """A mirror that stays half done in silence is worse than an error: it sends
    good pairs to quarantine without warning. If upstream restructures that block,
    this has to break."""
    import pytest

    from check_upstream_drift import subs_del_runtime

    with pytest.raises(SystemExit):
        subs_del_runtime("::Rosetta <- { Version = \"0.4.0\" }")


# --- shift_detect: detection of shift windows ---

def test_shift_tramos_agrupa_indices_seguidos_y_respeta_el_margen():
    """A shift shows up in jumps, not as a block, so a finding with a single index
    is valid. The ones that do not reach the margin are left out."""
    from shift_detect import tramos_positivos

    deltas = {0: 20.0, 1: 18.0, 2: 0.5, 3: 17.0, 4: None, 5: 16.0}
    assert tramos_positivos(deltas, 15.0) == [[0, 1], [3], [5]]
    assert tramos_positivos(deltas, 19.0) == [[0]]


def test_shift_puntua_ignora_los_enlaces_sin_apoyo():
    """The model is trained with the corpus, shifts included. If a pair of words
    comes from a single pair, that pair would vouch for itself. Only the links
    attested in two or more pairs count."""
    from shift_detect import APOYO_MIN, PISO, puntua

    t = {"madness": {"locura": 0.9, "escultor": 0.9}}
    apoyo = {("madness", "locura"): 14, ("madness", "escultor"): 1}

    con_apoyo = puntua(t, apoyo, ["madness"], ["locura"])
    sin_apoyo = puntua(t, apoyo, ["madness"], ["escultor"])
    assert APOYO_MIN == 2
    assert con_apoyo > sin_apoyo
    assert sin_apoyo == PISO, "sin apoyo tiene que caer al piso, no puntuar alto"
    assert puntua(t, apoyo, [], ["locura"]) is None


# Context block: it gives cross support to lobo/wolf and zorro/fox from outside
# the table, which is what allows the table to be judged without vouching for
# itself.
CONTEXTO = [
    ("the wolf hunts alone tonight", "el lobo caza solo esta noche"),
    ("a wolf crosses the frozen river", "un lobo cruza el rio helado"),
    ("the wolf pack circles the camp", "la manada de lobo rodea el campamento"),
    ("the fox slips into the henhouse", "el zorro entra en el gallinero"),
    ("a fox watches from the bushes", "un zorro vigila desde los arbustos"),
    ("the fox escapes with a chicken", "el zorro escapa con una gallina"),
]


def test_shift_detecta_una_tabla_con_los_valores_cruzados():
    """The test that matters: two entries of a table with each other's value. It
    is the signature of the shift, and the detector has to see it relying on the
    lexicon it learned OUTSIDE that table."""
    from shift_detect import modelo, revisa

    tabla = [("Wolf", "Zorro"), ("Fox", "Lobo")]
    grupos = [("contexto.nut", CONTEXTO), ("tabla.nut", tabla)]
    t, apoyo = modelo(grupos)

    hallazgos = [h for h in revisa(grupos, t, apoyo) if h["fichero"] == "tabla.nut"]
    assert hallazgos, "no vio la tabla cruzada"
    propuestas = {(i, prop) for h in hallazgos for i, _, _, prop in h["pares"]}
    assert (0, "Lobo") in propuestas or (1, "Zorro") in propuestas


def test_shift_calla_con_una_tabla_bien_alineada():
    """And it cannot shout when the table is right, or it is useless."""
    from shift_detect import modelo, revisa

    tabla = [("Wolf", "Lobo"), ("Fox", "Zorro")]
    grupos = [("contexto.nut", CONTEXTO), ("tabla.nut", tabla)]
    t, apoyo = modelo(grupos)

    assert [h for h in revisa(grupos, t, apoyo) if h["fichero"] == "tabla.nut"] == []


# --- shift_window: extension of hits up to their real boundaries ---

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

# Shift k=-1 over 1..3: the value of each one is in the previous one. "Qux" and
# "Plonk" are unique in the corpus: blind entries, like Bloodthirster.
TABLA_CORRIDA = [
    ("Bear", "Oso"),      # 0 well aligned
    ("Qux", "Lobo"),      # 1 blind for itself, source of 2
    ("Wolf", "Zorro"),    # 2 shifted: its value is in 1
    ("Fox", "Plonk"),     # 3 shifted: its value is in 2
    ("Deer", "Ciervo"),   # 4 well aligned: the recovery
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
    """The heart of the idea: the growth crosses entries with no signal (number 1,
    'Qux', is blind) and stops only at POSITIVE evidence that the neighbor is well
    aligned (number 4, Deer/Ciervo, attested). Absence of signal is not a
    boundary."""
    from shift_window import APOYA, CIEGO, crece  # noqa: F401

    v = _ventana_sobre(TABLA_CORRIDA, semilla=2, k=-1)
    assert v["nucleo"] == [2, 3]
    assert v["ext_arriba"] == [1], "la ciega se cruza y queda como incierta"
    assert v["fronteras"][+1] == "recupera"
    assert v["fronteras"][-1] in ("recupera", "borde")


def test_reparacion_distingue_fuente_firme_incierta_y_sobrante():
    """The lesson of the first acceptance run: Madness (57) was declared an orphan
    with 'Locura' right there, in the extension. A source in an uncertain zone is
    proposed, marked for confirmation; orphan is only for when the source falls in
    well aligned territory."""
    from shift_window import reparacion

    v = _ventana_sobre(TABLA_CORRIDA, semilla=2, k=-1)
    rep = reparacion(v, TABLA_CORRIDA)
    assert rep["mueve"] == [(3, "Plonk", "Zorro")]
    assert rep["mueve_incierto"] == [(2, "Zorro", "Lobo")]
    assert rep["huerfanas"] == []
    assert rep["sobrantes"] == [(3, "Plonk")]


def test_reparacion_declara_huerfana_cuando_la_fuente_es_de_otro():
    """Manual seed (census style) next to a firm boundary: the source of the
    shifted entry belongs to a well aligned neighbor and can NOT be taken. That
    one is an orphan: its correct text does not exist in the file."""
    from shift_window import reparacion

    tabla = [
        ("Deer", "Ciervo"),   # 0 well aligned
        ("Bear", "Oso"),      # 1 well aligned: its value belongs to nobody else
        ("Wolf", "Zorro"),    # 2 manual seed, k=-1: source in 1, vetoed
        ("Fox", "Un zorro rojo huye"),  # filler so that 3 does not trigger
    ]
    v = _ventana_sobre(tabla, semilla=2, k=-1)
    rep = reparacion(v, tabla)
    assert rep["huerfanas"] == [(2, "Wolf")]
    assert rep["mueve"] == [] and rep["mueve_incierto"] == []
    assert rep["sobrantes"] == [(2, "Zorro")]


def test_ventanas_solapadas_con_k_distinto_quedan_en_conflicto():
    """One insertion does not produce two different displacements over the same
    stretch: if two windows overlap with different k, one is a semantic
    coincidence (the Sellsword's/Mercenary's case) and the census decides."""
    from shift_window import APOYA, CIEGO, marca_conflictos

    a = {"fichero": "f.nut", "k": -1, "estados": {5: APOYA, 6: CIEGO}}
    b = {"fichero": "f.nut", "k": 2, "estados": {6: APOYA}}
    c = {"fichero": "otro.nut", "k": 2, "estados": {6: APOYA}}
    marca_conflictos([a, b, c])
    assert a["conflictos"] == [2]
    assert b["conflictos"] == [-1]
    assert "conflictos" not in c


def test_censo_reconcilia_por_en_y_no_por_indice(tmp_path, monkeypatch):
    """The census record cannot depend on the position of the pair: as soon as
    someone adds an entry to a file, everything after it moves and the verdicts
    would point to the wrong entries, without failing loudly. The first coverage
    round did exactly that, with 23 new pairs."""
    import blind_census as bc

    registro = tmp_path / "CENSO.tsv"
    registro.write_text(
        "fichero\tindice\tveredicto\ten\tes\tnota\n"
        "item_names.nut\t7\tok\tSword\tEspada\t\n",
        encoding="utf-8")
    monkeypatch.setattr(bc, "REGISTRO", registro)

    hecho = bc.lee_registro()
    assert hecho == {("item_names.nut", "Sword"): "ok"}

    # The same entry, now at position 9 because two pairs were added before it. It
    # has to keep counting as judged.
    filas = [("item_names.nut", 9, "Sword", "Espada", "juzgar"),
             ("item_names.nut", 10, "Axe", "Hacha", "juzgar")]
    assert bc.ventanas(filas, "item_names.nut", hecho) == [[10]]


def test_censo_escapa_los_saltos_de_linea_al_ir_y_al_volver():
    """The corpus values carry real line breaks, not the \\n sequence, because
    get_field interprets them when reading. Without escaping them, a single pair
    with a line break splits the TSV row and the tail becomes unreadable."""
    from blind_census import desescapa, escapa

    crudo = "linea uno\nlinea dos\tcon tabulador\\y barra"
    assert "\n" not in escapa(crudo) and "\t" not in escapa(crudo)
    assert desescapa(escapa(crudo)) == crudo


# measure_coverage.py needs the game tree, an unzipped stdlib and a Squirrel
# interpreter for its real measurement (like check_ui_drift.py and gt_align.py, it
# is an exception to "none needs external resources"), so only the parts that do
# not depend on them are tested here: the grouping by family, the parsing of the
# extraction, and the cross-check against the drop/wip buckets of the corpus
# (which is always available in the repo).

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
    # with a Windows separator, which is how rosetta.py -les gives them in this
    # repo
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
    """Reuses the real classifier of build_dist (dist/wip/drop), not a rule of its
    own: if the corpus or build_dist change shape, this finds out by the same
    route as build_dist instead of going blind in silence."""
    import build_dist
    from measure_coverage import corpus_pendiente

    static_en, drop_pattern_en, wip_pattern_en = corpus_pendiente()
    # Anchored to the real classifier, not to a specific string: the case it used
    # before (Aalbek, a place name in drop) stopped being pending when the ruling
    # on empty pairs of 27 Aug settled it with es = en, and any other specific
    # string would expire the same way. The invariant that is stable: the three
    # buckets together are exactly the non-dist blocks with en.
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
    """A Legends pair cannot inflate the figure of the base game; measuring
    Legends needs both, because Legends reuses texts from the game, and claves.nut
    before its own, as in the preload."""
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
    """With the real runtime: a literal from each pack comes out covered and one
    that is in neither comes out as a gap. With no Squirrel interpreter or no
    stdlib, it is skipped."""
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
    """The CI builds the release zips on Linux, and they have to be the same byte
    for byte as the Windows ones. zipfile fills in the system of origin according
    to the platform and the date according to the file; entrada_zip fixes both."""
    from build_dist import FECHA_FIJA, entrada_zip

    info = entrada_zip("mod_battle_brothers_es/base_es.nut")
    assert info.create_system == 3
    assert info.date_time == FECHA_FIJA
    assert info.external_attr == 0o644 << 16


def test_el_modo_estricto_falla_solo_por_lo_que_debe():
    """The CI passes --estricto. It has to fail if a warning count goes up, if
    there is quarantine or untranslated pairs, or if the syntax could not be
    checked, and nothing else."""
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
    """A block with es = "" is a sentence that comes out in English. Until 6.0.0
    twelve from Legends and three from Sellswords stayed that way, with their
    doubt written down, because nothing failed. What is not shown goes as a line
    // en = "..."."""
    from build_dist import corpus_del_pack

    for c in corpus_del_pack():
        vacios = [b[:300] for b in load_blocks(c["ruta"]) if classify(b) == "drop"]
        assert vacios == [], c["id"]


def test_frases_compuestas(tmp_path):
    """The sentences that a mod puts together from fragments, just as they reach
    the screen, with the real Rosetta and the preload's rule order: their note
    said that a pattern covered them and it was not so, or the pattern of another
    one got ahead and left them half translated. The list grows with what
    barrido_frases.py finds."""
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
    """Seen in play on 28 Dec: the Sellswords zip has strings.nut with Windows
    line endings, and its perk descriptions, which are multi-line @"..." strings,
    arrive with \\r\\n. The corpus has them with \\n and they all came out in
    English. The fix is in the rule of piezas.nut."""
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
    """Issue #11: the Legends warnings have their own baseline."""
    from build_dist import LINEA_BASE_MODS, problemas_estrictos

    leg = LINEA_BASE_MODS["mod_legends"]
    assert problemas_estrictos(True, dict(leg), 0, leg) == []
    subido = dict(leg, RECORTE=leg["RECORTE"] + 1)
    assert len(problemas_estrictos(True, subido, 0, leg)) == 1
    # The Legends figures do not fit in the baseline of the base game.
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
    """The build puts one corpus per mod of MODS in the zip; if the preload does
    not include it, or includes it without checking whether the mod is there, the
    translation does not arrive or is loaded in games without that mod."""
    import re as _re

    from build_dist import CORPUS, MODS, SRC, corpus_del_pack

    corpus = corpus_del_pack()
    assert corpus[0]["ruta"] == CORPUS and corpus[0]["id"] == "vanilla"
    assert [c["id"] for c in corpus[1:]] == list(MODS)
    t = (SRC / "scripts" / "!mods_preload" / "mod_battle_brothers_es.nut").read_text(encoding="utf-8")
    for c in corpus[1:]:
        assert c["ruta"].is_file(), c["ruta"]
        # "7.2b" is valid: Rosetta keeps the leading number when comparing it.
        assert _re.fullmatch(r"\d+(\.\d+)*[a-z]?", c["version"]), c["version"]
        # After the mod, or before it if the mod composes its texts while loading
        # (Reforged): the queue that names it with > or < and that includes its
        # corpus.
        bloque = _re.search(r'mod\.queue\([^\n]*"[<>]%s"[^\n]*\n(?:(?!\n\}\);).)*?'
                            r'::include\("mod_battle_brothers_es/%s"\).*?\n\}\);'
                            % (c["id"], c["ruta"].stem), t, _re.S)
        assert bloque, "el preload no encola nada junto a %s" % c["id"]
        assert '::Hooks.hasMod("%s")' % c["id"] in bloque.group(0)
        assert '::include("mod_battle_brothers_es/%s")' % c["ruta"].stem in bloque.group(0)
    # The base corpus is still always loaded, outside any queue.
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
        "el Valiente": "la Valiente",          # -e, only the article changes
        "el Viejo": "la Vieja",                # -o
        "el Sanador": "la Sanadora",           # -or
        "el Soplón": "la Soplona",             # -ón
        "el Charlatán": "la Charlatana",       # -án
        "el Bailarín": "la Bailarina",         # -ín
        "el Lobo Solitario": "la Loba Solitaria",
        "el Cazador de Brujas": "la Cazadora de Brujas",  # stops at the preposition
        "el Hijo Secreto": "la Hija Secreta",
        "el Secreto": "la Secreto",            # noun, invariable
        "El Torbellino": "La Torbellino",
        "el Que no Muere": "la Que no Muere",
        "el Sin Techo": "la Sin Techo",
        "el Príncipe del Desierto": "la Princesa del Desierto",  # irregular
        "el Barón Ladrón": "la Baronesa Ladrona",
        "el Hombre Cabra": "la Mujer Cabra",
        "el Mayor": "la Mayor",                # invariable
        "el Martillo": "la Martillo",
        "el Buitre Dorado": "la Buitre Dorado",  # after an invariable one, it stops
        "el Águila": "el Águila",              # stressed a: it does not change
        "El Lobo Solitario": "La Loba Solitaria",  # "The X" from the lists
        "El Titán": "La Titán",
        "El Águila": "El Águila",
    }
    for masc, fem in casos.items():
        assert feminizar(masc) == fem, masc
    assert feminizar("Dedo Negro") is None
    assert feminizar("el alcalde") is None


def test_la_tabla_de_titulos_sale_de_los_corpus_y_sus_excepciones_se_usan():
    """Each exception has to correspond to a title that exists: if the corpus
    changes and stops using it, it is not needed; and the table does not pick up
    pairs that are not "the X" -> "el X" or "The X" -> "El X". The 27 hedge knight
    titles that Legends takes from LadyTitles go in as masculine and come out as
    feminine (doubt 4 of the list review)."""
    from build_dist import corpus_del_pack
    from titulos import EXCEPCIONES, INVARIABLES, tabla

    pares = [(get_field(b, "en"), get_field(b, "es"))
             for c in corpus_del_pack() for b in load_blocks(c["ruta"])]
    t = tabla(pares)
    assert t["el Valiente"] == "la Valiente"
    assert t["el Penitente"] == "la Penitente"
    assert t["el Blanco"] == "la Blanca"  # "the White", of the Legends seer
    assert t["El Centinela"] == "La Centinela"
    assert t["El Misericordioso"] == "La Misericordiosa"
    assert t["El Unicornio"] == "La Unicornio"
    assert all((m.startswith("el ") and f.startswith("la ")) or (m.startswith("El ") and f.startswith("La "))
               for m, f in t.items())
    assert not any("." in m for m in t)  # sentences that start with "El" are left out
    palabras = {p for m in t for p in m.split(" ")}
    assert set(EXCEPCIONES) - palabras == set()
    assert INVARIABLES <= {es for _, es in pares}
    assert not INVARIABLES & set(t)
    assert tabla([("Brave", "el Valiente"), ("the %x%", "el Valiente")]) == {}


def test_sonda_del_enganche_con_legends(tmp_path):
    """Runs sq_probe_legends.nut: the Spanish tokens come out with the gender of
    each character from the real Legends code, and the titles switch to the
    feminine only for women. It needs the Legends source (lotes.py extraer) and a
    Squirrel interpreter; without them, it is skipped."""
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
    """Runs sq_probe_legends_herencia.nut. Legends 20 has children of skill that
    do not declare m, and the ::mods_hookBaseClass calls of legends.nut read o.m
    while climbing the inheritance: the error prevented those Legends scripts from
    loading (legend_demon_hound_aura_source_effect, legend_rss_radiance_effect).
    It does not need the Legends source; with no Squirrel interpreter, it is
    skipped."""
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
    """stdlib for the probe with the real runtime: STDLIB_DIR, or the stdlib.zip
    of the game's data folder (DATA_DIR) unzipped into a temporary folder."""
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
    """Runs sq_probe_stronghold.nut with the real Rosetta runtime and the pairs
    that would go into the zip: the whole text of the intro event, the name of the
    base and the patterns with a level or a direction come out in Spanish. It
    needs a Squirrel interpreter and stdlib; without them, it is skipped."""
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
    """Runs sq_probe_titulos.nut with the real Rosetta runtime and the pairs that
    would go into the zip: the names that the game composes with the title
    attached (Case 44 of the hooks) come out with the title in Spanish. It needs a
    Squirrel interpreter and stdlib; without them, it is skipped."""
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
    """Runs js_probe_stronghold.js with node: no leaf of Stronghold.Text (the
    mod's ui/mods/const/stronghold_text.js) is still in English after loading
    stronghold_es.js, each translation keeps its markup and the Spanish table has
    no keys that the mod no longer has. The table comes from the zip pinned in
    es_pack/stronghold/fuente.toml. Without node or without the zip in DATA_DIR,
    it is skipped."""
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
    """Runs js_probe_reforged.js with node and the mod's JS. Without node or
    without the Reforged source (lotes.py extraer), it is skipped."""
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
    """Runs sq_probe_sellswords.nut with the real Rosetta runtime and the pairs
    that would go into the zip: the perk descriptions that Sellswords touches up
    (the Spec* ones, Ligero ("Nimble")) come out with the Spanish of their
    fragments, the ::SSU.text templates are filled in Spanish, and the texts it
    composes from fragments (arena, Muscularity, Encumbrance) match their pattern.
    It needs a Squirrel interpreter and stdlib; without them, it is skipped."""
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
    # Spec*: the sentence that SSU changes, in English and in the Spanish of
    # Legends.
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
    # The texts that SSU appends when creating the elk event and the nomad origin.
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
    # With no pair, the text stays entirely in English, with no mixing.
    sin_par = cabeza.en + "\n\n\n• Otra cola sin par.\n"
    casos.append(["texto de ventaja sin par se queda igual", sin_par, sin_par, "ventaja"])
    # Patterns of the composed texts.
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
    """Runs sq_probe_msu_avisos.nut with the real Rosetta runtime, the pairs that
    would go into the zip and the real compat.nut of Legends 20: the notices about
    incompatible mods in the MSU window come out in Spanish, also with the
    replacement sentence after them, even if they are sent before the hook is
    installed. The popup is MSU's real popup.nut, a table and not an instance. It
    needs the Legends 20 source, mod_msu.zip in DATA_DIR, a Squirrel interpreter
    and stdlib."""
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
    """Runs sq_probe_cadena_legends.nut: with the pack's real hooks file and the
    real Legends 20 .nut files that touch its classes, in Modern Hooks
    registration order, no function of the pack ends up under a Legends
    replacement nor wrapped by Legends without a reason written down in the probe.
    It needs the Legends 20 source and a Squirrel interpreter."""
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
    # The directories in the order of mod_legends/load.nut; load.nut at the end,
    # because it registers its main_menu_screen hook after including them.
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
    """Runs js_probe_msu_ajustes.js with node: with the real
    msu_new_campaign_dialog.js of Legends (from its zip in DATA_DIR), the settings
    screen says "Ajustes de mods" ("Mod settings") and "Aceptar" ("OK"), and the
    new campaign page says "Nueva campaña" ("New campaign") and "Empezar campaña"
    ("Start campaign") with the mod list hidden, in both load orders of the JS
    files. It needs node and the Legends zip; without them, it is skipped."""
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
    """Runs js_probe_popups.js with node on popup.js and msu_connection.js from
    MSU and fps_module.js from Modern Hooks (from their zips in DATA_DIR) and
    msu_es.js: the MSU notice window (title, button, count and updates) and the MH
    error one come out in Spanish, whether they are drawn before or after loading
    msu_es.js. It needs node and the two zips; without them, it is skipped."""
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
    """Runs js_probe_anchos.js with node: with the real modules of the port and
    the shop and anchos_es.js, the destinations go on a single line, the sale
    notice allows two-line names and the long tabs drop in font size. It needs
    node; without it, it is skipped."""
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
    """"Up Front", what is paid in advance in the cost breakdown, is "Inicial"
    when hiring in town, where the daily pay comes afterwards, and "Total" where
    it is paid only once. With Legends it is checked by js_probe_legends_ui.js on
    its JS."""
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
    """Runs js_probe_legends_ui.js with node on the real Legends JS files (from
    its zip in DATA_DIR) and legends_es.js: what Legends rewrites on each update
    comes out in Spanish, and what it decides by a text that the pack translates
    keeps working. It needs node and the Legends zip; without them, it is skipped."""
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
    """The buttons of the list settings show the value in English, and msu_es.js
    only translates it if all the values of the setting are in its `ajustes` map.
    Each EnumSetting of the mod has to be there in full."""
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
    """reforged.nut and its probe copy the two paragraphs that Reforged adds to
    the witch event. If Reforged changes them, the concatenation stops coming out
    in Spanish."""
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
    """Runs sq_probe_legends_textos.nut with the real Rosetta runtime, the pairs
    that would go into the zip and the real Legends code: the descriptions of
    perks and runes come out with their pair (the ::Legends.tooltip hook), the
    group line comes out in Spanish and only once, also when returning to the main
    menu, the composed messages of the tents match, and the rules that matched any
    sentence no longer do so. It needs the Legends source, a Squirrel interpreter
    and stdlib; without them, it is skipped."""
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
    # like the preload: claves.nut goes right before the Legends corpus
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
    """Runs sq_probe_reforged.nut with the real Rosetta runtime, the pairs that
    would go into the zip and the real code of Nested Tooltips and UPD:
    parseString translates before encoding, the dynamic names come out translated,
    UPD composes with headers in Spanish and passes its vanilla perks through
    Rosetta, "Reach Advantage" changes with Reforged and the tails match. It needs
    the sources (lotes.py --mod nested_tooltips|upd extraer), a Squirrel
    interpreter and stdlib; without them, it is skipped."""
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
            continue  # it does not coexist with Reforged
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
    """The origins with golden headers go as in the base game: intro, blank line,
    and a single line break before each following header. Legends mixes formats,
    and when they were copied they looked different from one another."""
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
    """The descriptions of the camp tents and two event intros are built by
    concatenating literals, and Rosetta sees the concatenation: either the corpus
    has it whole or the concatenation rule (piezas.nut) resolves it. If Legends
    changes a fragment, it comes out in English and this says so. It needs the
    Legends source, a Squirrel interpreter and stdlib; without them, it is
    skipped."""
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
            continue  # Legends 20 returns a single literal, which the extractor already sees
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


# Minimal emulation of the runtime's rule index (_ruleKey, _iterKeys and
# matchParts of rosetta/core.nut) for the test below.
_PARADAS = set("a the of in at to as is be are do has have having not and or"
               " it it's its this that he she his her him ah eh , .".split())
_ETIQUETAS_RE = re.compile(r"\[img[^\]]*\][^\[]+\[/img\w*\]|\[[^\]]+]|&\w+;|<[^>]+>")
_SUBS_RE = {"int": r"[+\-]?\d+", "val": r"[+\-]?(?:\d{1,3}(?:,\d{3})+|\d+)(?:\.\d+)?%?",
            "word": r"[^ \t\n,.:;!\[\]()]+", "line": r"[^\n]*(?:\n|$)",
            "tag": r"\[[^\]]+\]", "img": r"\[img\][^\]]+\[/img\]"}


# patternKeyRe: the capture takes whatever is attached to it, except < = >.
_CLAVE_RE = re.compile(r"([\w!-;?-~]*)<\w+:(\w+)>([\w!-;?-~]*)")


def _clave_de_regla(en, salta_trozos=False):
    """The runtime's key; with salta_trozos, the one from claves.nut (mod
    corpora)."""
    sin = _CLAVE_RE.sub(lambda m: m.group(1) + " " + m.group(3) if m.group(2).endswith("tag") else "", en)
    for w in _ETIQUETAS_RE.sub(" ", sin).lower().split():
        if w not in _PARADAS and not w[0].isdigit() and not (salta_trozos and ("[" in w or "]" in w)):
            return w
    return ""


def test_ninguna_regla_de_mod_queda_bajo_una_clave_imposible():
    """A rule whose key is a fragment of a tag ("[color=") is never tried. The
    ones from the mods are rescued by claves.nut, and this checks that it manages
    to. In the base game, which is loaded before claves.nut, there cannot be any
    (the last one, the envelope of the tavern rumor, was removed in 4.0.1: the
    tavern hook covers it)."""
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
    """claves.nut rescues the rules with the capture inside a tag. If only the
    Legends queue loads it, the other mods lose them when playing without it: that
    happened with Fantasy Brothers and Stronghold until 6.0.0."""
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
    """A pair with mode="pattern" and no captures only matches its exact string,
    but the runtime files it with the rules, under its first word and in load
    order. If an earlier rule with the same key also matches that string, the
    earlier one wins. That is how two tavern rumors came out half translated:
    "From <f:str>" (the sender of a letter) swallowed "From what I've heard,
    %settlement% is flooded..." and the player read "Desde what I've heard...". A
    literal pair does not have the problem, because the runtime looks at the
    literals before the rules.

    shortcut: the emulation only compares rules with the same key, which is where
    a rule with the same literal start falls; a rule whose key is another word of
    the string would be tried later and hides nothing. And it does not count the
    rules with some <x:t> capture in the es: the runtime abandons them if what was
    captured has no translation, which is what happens with a fragment of a
    sentence ("Some <troops:str>" against "Some witch hunters...").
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
    """The widest English line of the ambition buttons (discover unique locations)
    measures 71.6 rem with the real font; the token counts the same in both
    languages."""
    from checks import BOTON_FUENTE, ancho_rem
    linea = "The wilds are teeming with hidden treasures that others are not bold enough to claim."
    assert 71.0 < ancho_rem(linea, BOTON_FUENTE) < 72.0
    assert ancho_rem("[color=#bcad8c]Hola[/color] %name%", 1.0) == ancho_rem("Hola Hans", 1.0)
    # the line that in play ended up touching the icon no longer fits in the
    # budget
    from checks import BOTON_REM
    pegada = "No estaremos a la altura del Joven Anselm si nos obsesionan los asuntos mundanos."
    assert ancho_rem(pegada, BOTON_FUENTE) > BOTON_REM


def test_ancho_avisa_del_boton_sin_salto_y_de_la_descripcion_larga(tmp_path):
    """The player's case: the oath had lost the \\n of the English and the button,
    which does not wrap lines, was cut off on both sides."""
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
    """What is emitted changes shape, but not bucket: the dist/wip/drop count per
    pair is the same as that of the source corpus."""
    from build_dist import CORPUS, is_rule_pair, literalizar
    bloques = load_blocks(CORPUS)
    assert [classify(literalizar(b)) for b in bloques] == [classify(b) for b in bloques]
    cambiados = [b for b in bloques if literalizar(b) != b]
    assert cambiados and all(classify(b) == "dist" and is_rule_pair(b) for b in cambiados)


def test_registro_ve_el_imperativo_de_vosotros_con_clitico():
    """"Decidles", "Degolladlos" and "Dadle" slipped past it: the word does not
    end in -d. The root is validated with the infinitive or the participle from
    the corpus."""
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
    """The player's case (the contract to search for a location): the English
    nests a block of branches inside a %SPEECH_ON%...%SPEECH_OFF% and the Spanish
    lost those braces, so that one branch opened the [color] and another closed it
    without opening it."""
    from checks import etiquetas_rotas, revisar
    en = "{A.%SPEECH_ON%B.%SPEECH_OFF% | C.%SPEECH_ON%{D | E}%SPEECH_OFF%}"
    roto = "{A.%SPEECH_ON%B.%SPEECH_OFF% | C.%SPEECH_ON%D | E%SPEECH_OFF%}"
    assert etiquetas_rotas(en) == set()
    assert etiquetas_rotas(roto) == {"color"}
    # the negotiation intro opens in its branches and closes in the payment: it
    # balances
    assert etiquetas_rotas("{a%SPEECH_ON%x | %SPEECH_ON%y} {b | c} pago.%SPEECH_OFF%") == set()
    assert etiquetas_rotas("llave { suelta %SPEECH_START%hola%SPEECH_OFF%") == set()
    avisos = revisar([(en, roto), (en, en.replace("B", "Be"))])["ETIQUETAS"]
    assert len(avisos) == 1 and "C.%SPEECH_ON%D" in avisos[0]


def test_etiquetas_ve_el_orden_las_otras_etiquetas_y_las_llaves():
    from checks import etiquetas_rotas, revisar
    # it closes before opening: the balance is right, the order is not
    assert etiquetas_rotas("[/color]a[color=#fff]") == {"color"}
    assert etiquetas_rotas("{[b]a | b}[/b]") == {"b"}
    assert etiquetas_rotas("[i]{a | b}[/i] [u]c[/u]") == set()
    datos = [("[b]A[/b]", "[b]A"),                    # unclosed bold
             ("{A | B}", "{A | B"),                    # unclosed brace
             ("[color=x]A", "[color=x]A"),             # the English already comes like this
             ("[u]A[/u] {B | C}", "[u]A[/u] {B | C}")]
    avisos = revisar(datos)["ETIQUETAS"]
    assert len(avisos) == 2 and "llaves" in avisos[1]


def test_ancho_ve_el_origen_que_en_partida_se_salia(tmp_path):
    """The Deserters of the first 1.0.1 overflowed by one word at the bottom in
    play: with the calibrated budget they take 14 lines and it warns; with the
    trimmed version, it does not."""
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
    """The Case 39 hook splits the text of the end-of-campaign screen and builds
    each raw fragment separately. The closing paragraphs start with "\\n\\n{...}"
    and that is how the corpus has them; if the hook also strips their leading
    edge, the last paragraph of the retirement comes out in English. The hook's
    real function is run with the interpreter, and the test checks that the corpus
    keeps that edge."""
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
    """The intros are titled "The " + name and six events list "X leaves the " or
    "X joins the " + name, already concatenated. The event hook translates them
    only if they end exactly in the name of the company; any other sentence with
    "leaves the" passes intact (before, a greedy rule swallowed it)."""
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
    """"<ailing:str> gains <trait:str>", without :t, matches any "X gains Y" and
    got ahead of "<bro:str> gains Deathwish" and company. It is recognized as
    greedy and the build emits it at the end; the ones with :t do not move."""
    from build_dist import CORPUS, es_golosa
    regla = '{\n        mode = "pattern"\n        en = "%s"\n        es = "%s"\n    }'
    golosa = regla % ("<ailing:str> gains <trait:str>", "<ailing> ahora es <trait>")
    concreta = regla % ("<bro:str> gains Deathwish", "<bro> gana Temerario")
    con_t = regla % ("<actor:str> has <name:str>", "<actor> goza de <name:t>")
    assert es_golosa(golosa) and not es_golosa(concreta) and not es_golosa(con_t)
    assert sorted([golosa, concreta, con_t], key=es_golosa) == [concreta, con_t, golosa]
    # the "gains" one no longer exists: there is a rule for each trait that the
    # events give
    todos = [get_field(b, "en") for b in load_blocks(CORPUS)]
    # nor the "leaves the"/"joins the" ones: the event hook translates them
    assert not any(e.endswith((" leaves the <assets:str>", " joins the <company:str>")) for e in todos if e)
    assert "<ailing:str> gains <trait:str>" not in todos
    assert "<ailing:str> gains Temerario" in todos


def test_ninguna_traduccion_dispara_la_recursion_de_las_reglas_con_t(tmp_path):
    """The greedy rules with :t ("<actor:str> has <name:str>", "had", "'s"...)
    translate the tail to decide whether they apply, and the tail matches them
    again: without the memo, the calls grow exponentially with the separators (a
    long Legends event hung translate() for more than 14 minutes, and an
    86-character sentence with twelve has/had took 15 s). It runs
    sq_probe_cuelgue.nut with the real runtime, the pairs that would go into the
    zip and the preload's translate() memo, with a cap on calls per text: without
    the memo it fails in seconds instead of hanging. With no Squirrel interpreter
    or no stdlib, it is skipped."""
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
    """ANCHO (width) of options: each {a | b} counts by its widest branch, with
    the inner braces first, and not by the sum of all of them."""
    from checks import ancho_rem, BOTON_FUENTE, linea_mas_ancha
    larga = "Una rama bastante más larga"
    assert linea_mas_ancha("{Sí | %s}" % larga) == ancho_rem(larga, BOTON_FUENTE)
    assert linea_mas_ancha("A {b | {c | %s}}" % larga) == ancho_rem("A " + larga, BOTON_FUENTE)


def test_una_regla_golosa_no_tapa_a_otra_mas_concreta(tmp_path):
    """Rosetta tries the rules of each key in load order, and one with an open
    <x:str> ("You gain <item:str>") matched before the specific ones that came
    after it, also those of Legends ("Ganas 5 Crowns and 3 Experience"). The
    preload's ordenaReglas puts them at the end of their key. It runs
    sq_probe_orden.nut with the real runtime, the pairs of the zip and that block.
    With no Squirrel interpreter or no stdlib, it is skipped."""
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
    """In the game, "vanilla" is registered after the pack's preload, and since
    Rosetta 0.6.0 the pairs of an unregistered mod wait for Rosetta's queue. 5.1.0
    read ::Rosetta.maps.es in the preload, which aborted before activating
    Spanish: everything in English. It runs sq_probe_preload.nut with the real
    preload and the pairs of the zip in a minimal data/. With no Squirrel
    interpreter or no stdlib, it is skipped."""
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
    """The cause of death has to fit in its column with the name of the killer
    after it. Each base game verb has two pairs, the standalone one and the
    pattern with " by <killed:str>", and both say the same."""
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
    """Runs js_probe_obituario.js with node on the pack's screen. Without node, it
    is skipped."""
    _sonda_obituario(tmp_path, con_legends=False)


def test_la_causa_del_obituario_cabe_en_la_columna_de_legends(tmp_path):
    """The same on the real Legends screen, from its zip in DATA_DIR. Without node
    or without the zip, it is skipped."""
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
    """The cause of death is saved as verb + " by " + killer. Up to Rosetta 0.5.x
    the verb arrived in English; since 0.6.0 it arrives already translated
    ("Asaltado by un bandido") and Case 38 left it with the "by". It runs
    sq_probe_obituario.nut with the base game pairs and the hooks file. With no
    Squirrel interpreter or no stdlib, it is skipped."""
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
    """Since 5.0.0 there is a single zip: the .js files of src/ui go inside the
    pack's zip, with the same paths the separate addon had, and there is no other
    ui/ than those."""
    import zipfile

    from build_dist import BUILD, PACK_VERSION, main
    from build_ui_addon import ficheros

    main()
    with zipfile.ZipFile(BUILD / ("mod_battle_brothers_es_%s.zip" % PACK_VERSION)) as z:
        ui = sorted(n for n in z.namelist() if n.startswith("ui/"))
    assert ui == sorted(arco for _, arco in ficheros())
    assert "ui/mods/mod_battle_brothers_es/legends_es.js" in ui


def test_el_preload_carga_fantasybro_tras_el_mod():
    """Fantasy Brothers: its corpus and its hook are loaded in a queue that goes
    after mod_fantasybro and Rosetta, only if the mod is there, and the hook after
    the corpus (it reads its pairs while loading)."""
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
    # The skill guide is a separate mod: its hook, only if it is there.
    guia = b.index('::Hooks.hasMod("mod_fantasy_skill_guide")')
    assert b.index('::include("mod_battle_brothers_es/fantasybro_guia")') > guia > corpus
    assert b.index("fantasybro_guia_es.js") > guia


def test_lo_que_registra_el_preload_va_en_el_zip():
    """A registered .js or .css that is not packaged gives no error in the game:
    it just stops having any effect."""
    import re

    from build_dist import SRC
    from build_ui_addon import ficheros

    registrados = set()
    for f in (SRC / "scripts" / "!mods_preload").glob("*.nut"):
        registrados |= set(re.findall(r'register(?:LateJS|JS|CSS)\("(ui/[^"]+)"\)', f.read_text(encoding="utf-8")))
    assert len(registrados) >= 8
    assert not registrados - {arco for _, arco in ficheros()}


def _guia_de_habilidades():
    """The unzipped skillbooklist (es_pack/fantasybro/fuente/<n>), or skips."""
    import pytest

    from build_dist import REPO

    halladas = sorted((REPO / "es_pack" / "fantasybro" / "fuente").glob("*/scripts/mods/skillbook_config.nut"))
    if not halladas:
        pytest.skip("sin la fuente de Fantasy Brothers (lotes.py --mod fantasybro extraer)")
    return halladas[0].parents[2]


def test_sonda_de_los_encabezados_de_la_guia_de_habilidades():
    """Runs js_probe_fantasybro_guia.js with node and the real guide.js. Without
    node or without the mod's source, it is skipped."""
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
    """Runs sq_probe_fantasybro_guia.nut with the real code of the guide: what it
    sends to its window comes out in Spanish."""
    _sonda_fantasybro(tmp_path, "sq_probe_fantasybro_guia.nut", GUIA_DIR=str(_guia_de_habilidades()))


def test_sonda_de_lo_que_compone_fantasybro(tmp_path):
    """Runs sq_probe_fantasybro.nut with the real Rosetta runtime and the pairs
    that would go into the zip: the description of a Fantasy Town recruit (two
    fragments joined together), the town's faction and the tails of the tactical
    names come out in Spanish. It needs a Squirrel interpreter and stdlib; without
    them, it is skipped."""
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


# Const.Strings.ShipNames: the 43 of the base game (scripts/config/strings.nut)
# and the 20 that Legends adds when redefining the list
# (mod_legends/hooks/config/strings.nut).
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
    """The game puts the name in "un barco llamado '%shipname%'" ("a ship
    called"), and the English has no article: the "El" ("The") that used to be
    added to ship names was not needed. Only the one that starts with "The" in
    English has it. No English "'s" is left either, which also matches the
    possessive rule when an already translated tooltip goes through the translator
    again ("El King's Bounty" came out as "Recompensa de El King"). All the names
    in the list have a pair."""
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
    """The packs of the base game and of all the mods just as they go into the
    zip, in the order of the preload, and next to them orden.nut and memo.nut, the
    rule order and the translate() memo that the preload carries inside."""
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
    """Rosetta wraps ::buildTextFromTemplate with ::Rosetta._, and in Legends 20
    each already translated tooltip line goes through there again: if an "es"
    matches another pair or a rule, the player reads the second translation ("El
    King's Bounty" came out as "Recompensa de El King"). It runs
    sq_probe_doble_pasada.nut with the real runtime, the packs as in the zip and
    the order and memo from the preload: no literal or id value of the base game
    or of the mods changes, goes over the cap on calls or throws an error, except
    for the exceptions written down in the probe. With no Squirrel interpreter or
    no stdlib, it is skipped."""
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
    # sq.exe dumps the stack of every exception, also of the ones the probe
    # catches: the probe's own lines are the ones that start with two spaces.
    propias = "\n".join(l for l in salida.splitlines() if l.startswith(("  ", "FALLOS")))
    print(propias[-3000:])
    assert "FALLOS: 0" in salida, propias[-6000:] or salida[-6000:]


def test_un_nombre_de_pila_no_se_traduce_como_pieza_de_arma(tmp_path):
    """Grim, Violent and Cord are character names in Legends and pieces of the
    weapon names. It runs sq_probe_nombres_de_pila.nut with the real runtime and
    the packs as in the zip: the standalone name stays and "Grim Sword" comes out
    as "Espada Recta de Mal Gesto". With no Squirrel interpreter or no stdlib, it
    is skipped; that there is no standalone pair is always checked."""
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
    """piezas.nut builds the name of the famed items with the modifiers of
    config/item_names.nut and the ones the mods add. Each one has a pair (or goes
    in PROPIOS), does not change with gender ("empapado", "soaked", would) and, if
    the sources are there, none is missing."""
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
    """Runs sq_probe_pruebas.nut: all the buttons with a fake game. The one for
    the items does not hand out templates (legend_named_glove closed the game on
    28 Dec) and the battery goes through all the groups without failures."""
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
    """On 28 Dec the battery left in the log the professions of a situation in
    English and a whole group unchecked, and neither of the two things was noticed
    when reading it."""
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
    """Rosetta, after 0.6.0, takes an identical pair as translated: the rule "von
    <name:t>" would give "de Kaltenborn" for the houses that keep their name and
    have it as a pair in the base corpus. Each one needs its literal."""
    from build_dist import CORPUS, REPO

    tabla = (REPO / "es_pack" / "legends" / "casas_nobles.tsv").read_text(encoding="utf-8")
    pares = dict(re.findall(r'\ben = "([^"\n]*)"\n\s*es = "([^"\n]*)"', CORPUS.read_text(encoding="utf-8")))
    iguales = [en for en, es in (l.split("\t")[:2] for l in tabla.splitlines()[1:])
               if en == es and pares.get(en) == en]
    assert iguales
    assert [en for en in iguales if pares.get("von " + en) != "von " + en] == []


def test_ninguna_casa_noble_toma_la_traduccion_de_otro_texto(tmp_path):
    """The noble houses are named with literals that are sometimes also a weapon
    or a town. It runs sq_probe_casas.nut with the real runtime, the packs as in
    the zip and the hooks file: each house of casas_nobles.tsv comes out with its
    Spanish in all the forms in which the game composes it. If the game or Legends
    sources are there, it also checks that none is missing. With no Squirrel
    interpreter or no stdlib, the probe part is skipped."""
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
    """What breaks the highlight rule in the description of an origin."""
    fallos = ["color %s" % c for c in re.findall(r"\[color=([^\]]*)\]", es)
              if c not in ("#dda21f", "#1e861e", "#a22424")]
    # Gold belongs to the headers: only at the start of a line.
    fallos += ["dorado a mitad de línea: " + m[1] for m in re.finditer(r"\[color=#dda21f\](.*?)\[/color\]", es)
               if not re.search(r"(^|\n|\[p\])\s*$", es[:m.start()])]
    # The data go in green or red: here they are removed and none must be left.
    resto = re.sub(r"\[color=#(1e861e|a22424)\].*?\[/color\]", "", es)
    fallos += ["sin marcar: " + m for m in re.findall(r"\d+ ?%|\+\d+", resto)]
    fallos += ["ventaja sin marcar: " + m for m in re.findall(r"\bla ventaja «?[A-ZÁÉÍÓÚÑ]\w*", resto)]
    return fallos


def test_los_origenes_resaltan_solo_los_datos_y_con_tres_colores():
    """Descriptions of the origins (Yass's decision of 22 Dec): headers in gold,
    and in green or red the figure or the perk that helps or harms. Whether the
    color is the right one, or whether a detail without a figure is missing, the
    test does not see."""
    from build_dist import CORPUS
    from lotes import bloques

    assert _fallos_resaltado("[p][color=#dda21f]Uno:[/color] Un [color=#1e861e]5%[/color] más.[/p]") == []
    for malo in ("[color=%positive%]5%[/color]", "Hay [color=#dda21f]brutos[/color]", "un 5% más",
                 "obtiene la ventaja Berserker", "obtiene la ventaja «Esquivar»", "obtienen +10"):
        assert _fallos_resaltado(malo), malo

    vistos, malos = 0, []
    for nombre in ("base_es.nut", "mod_legends_es.nut", "mod_sellswords_es.nut", "mod_reforged_es.nut"):
        for b in bloques((CORPUS.parent / nombre).read_text(encoding="utf-8")):
            # Sellswords keeps the texts of its origins in strings.nut.
            de_origen = "scenarios\\world\\" in b.file or "_scenario.Description" in (b.contexto or "")
            if (not de_origen or not b.es or "[color=" not in b.es
                    or (b.contexto and not b.contexto.endswith(("m.Description", "_scenario.Description")))):
                continue
            vistos += 1
            malos += [(nombre, b.file.split("\\")[-1], f) for f in _fallos_resaltado(b.es)]
    assert vistos > 50, vistos
    assert malos == []


def test_las_marcas_de_color_de_legends_solo_van_donde_el_ingles_las_lleva():
    """%positive%, %perk% and the others are replaced by Legends when building the
    text with ::Legends.tooltip. If the English has none, its text does not go
    through there: the tag reaches the BBCode as is, which paints in black the
    color it does not understand (a player saw it in the descriptions of the
    origins)."""
    from build_dist import CORPUS
    marcas = re.compile(r"\[color=%\w+%\]")
    malos = []
    for corpus in sorted(CORPUS.parent.glob("*.nut")):
        for bloque in load_blocks(corpus):
            en, es = get_field(bloque, "en"), get_field(bloque, "es")
            if en and es and marcas.search(es) and not marcas.search(en):
                malos.append((corpus.name, en[:80]))
    assert malos == []
