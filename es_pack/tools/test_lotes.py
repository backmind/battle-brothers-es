import sys
from pathlib import Path

import pytest

sys.path.insert(0, str(Path(__file__).resolve().parent))
import lotes
from lotes import bloques, cribar, duplicados, unir

FIXTURE = '''if (!("Rosetta" in getroottable())) return;

local rosetta = {
    mod = {id = "mod_", version = "..."}
    author = "..."
    lang = "es"
}
local pairs = [
    // FILE: scripts\\items\\a.nut
    // context: a.create.m.Name
    {
        // this.m.Name = "Hand Axe";
        en = "Hand Axe"
        es = ""
    }
    {
        en = "A crude axe"
        es = ""
    }
    // FILE: scripts\\skills\\b.nut
    {
        en = "Already done"
        es = "Ya hecho"
    }
    {
        mode = "pattern"
        en = "Has a range of <range:int> tiles"
        es = ""
    }
]
::Rosetta.add(rosetta, pairs);
'''


def test_bloques_asigna_file_y_lineas():
    b = bloques(FIXTURE)
    assert len(b) == 4
    assert b[0].file == "scripts\\items\\a.nut"
    assert b[2].file == "scripts\\skills\\b.nut"
    assert b[0].en == "Hand Axe" and b[2].es == "Ya hecho"
    assert b[0].contexto == "a.create.m.Name" and b[1].contexto is None
    for x in b:
        assert x.texto.startswith("    {") and x.texto.endswith("    }")


def test_cribar_sustituye_y_cuenta():
    texto, n = cribar(FIXTURE, {"A crude axe"})
    assert n == 1
    assert '    // en = "A crude axe"\n    // en base_es\n' in texto
    assert len(bloques(texto)) == 3


def test_cribar_identificadores_de_pantalla():
    pantallas = FIXTURE.replace('b.nut\n', 'b.nut\n    // context: e.create.m.Screens.hook()\n')
    pantallas = pantallas.replace('en = "Already done"', 'en = "Success5"')
    texto, n = cribar(pantallas, set())
    assert n == 1
    assert '    // en = "Success5"\n    // identificador de pantalla\n' in texto
    assert len(bloques(texto)) == 3


def test_cribar_identificadores_con_puntos():
    # Dynamic Spawns (Reforged) names its units "Unit.RF.BanditThug".
    ids = FIXTURE.replace('en = "Already done"', 'en = "Unit.RF.BanditThug"')
    texto, n = cribar(ids, set())
    assert n == 1
    assert '    // en = "Unit.RF.BanditThug"\n    // identificador con puntos\n' in texto
    for visible in ("e.g. a sword", "Hand Axe.", "v1.2", "See also: Morale."):
        assert not lotes.es_identificador(visible)


def test_cribar_sin_coincidencias_es_identidad():
    assert cribar(FIXTURE, set()) == (FIXTURE, 0)


def test_extraer_se_niega_con_traducciones(tmp_path, monkeypatch):
    corpus = tmp_path / "mod_legends_es.nut"
    corpus.write_bytes(FIXTURE.encode("utf-8"))
    monkeypatch.setattr(lotes, "CORPUS_LEGENDS", corpus)
    with pytest.raises(SystemExit):
        lotes.extraer(forzar=False)
    assert corpus.read_bytes() == FIXTURE.encode("utf-8")


def test_extraer_carpeta_usa_la_etiqueta_y_no_la_version_de_otro_mod(tmp_path):
    # Legends 20 registers mod_hooks with a float version in its first preload;
    # without -v, the extractor took it for the version of the source and
    # stopped when comparing it with the "..." in the header of base_es.nut.
    preload = tmp_path / "scripts" / "!mods_preload"
    preload.mkdir(parents=True)
    (preload / "!!redirect.nut").write_text(
        '::mods_registerMod("mod_hooks", 21.1, "Modding Hooks");\n', encoding="utf-8")
    (tmp_path / "scripts" / "zz_prueba.nut").write_text(
        'this.m.Name = "Zorblax the Unlikely Test Sword";\n', encoding="utf-8")
    texto = lotes.extraer_carpeta(tmp_path, {"rutas": ["scripts"], "etiqueta": "20.0.9"})
    assert "Zorblax the Unlikely Test Sword" in texto
    # A single group: base_es.nut is the filter, not an earlier version of the
    # mod, and with a version in the reference Rosetta 0.6.0 split the output
    # into ">=20.0.9" and "<20.0.9" groups that sobre_corpus does not read.
    assert texto.count("::Rosetta.add(") == 1
    assert '">=' not in texto and '"<' not in texto


CABECERA = '''if (!("Rosetta" in getroottable())) return;

local rosetta = {
    mod = {id = "mod_legends", version = "%s"}
    author = "..."
    lang = "es"
}
local pairs = [
'''
COLA = ''']
::Rosetta.add(rosetta, pairs);
'''
LARGO_VIEJO = "The old knight raises his sword and swears to defend the village until dawn."
LARGO_NUEVO = "The old knight raises her sword and swears to defend the hamlet until dawn."

# Corpus translated over the old version: an equal pair with its loose comment,
# a hint already turned into a pattern, another one whose code will change, an
# internal string marked as such, a text that will change, a pair that
# disappears from the source, another one that the base corpus now translates
# and one from a file that no longer exists.
VIEJO = CABECERA % "19.4.22" + '''    // FILE: scripts\\a.nut
    // Comentario del pack que acompaña al par.
    // context: a.create.m.Name
    {
        en = "Hand Axe"
        es = "Hacha de mano"
    }
    {
        // this.m.Text = "Travel to " + this.m.Dest;
        mode = "pattern"
        en = "Travel to <dest:str>"
        es = "Viaja a <dest>"
    }
    {
        // return "Lasts " + this.Math.max(1, this.m.Turns) + " turns";
        mode = "pattern"
        en = "Lasts <n:int> turns"
        es = "Dura <n> turnos"
    }
    // en = "Nest1"  // identificador de pantalla
    {
        en = "%s"
        es = "%s"
    }
    {
        en = "Horse Kick"
        es = "Coz de caballo"
    }
    {
        en = "Ahora en el base"
        es = "Ya no hace falta"
    }
    // FILE: scripts\\borrado.nut
    {
        en = "Gone with its file"
        es = "Se fue con su fichero"
    }
''' % (LARGO_VIEJO, "El viejo caballero alza su espada y jura defender la aldea hasta el alba.") + COLA

# Raw extraction of the new version, already filtered.
NUEVO = CABECERA % "20.0.9" + '''    // FILE: scripts\\a.nut
    // context: a.create.m.Name
    {
        en = "Hand Axe"
        es = ""
    }
    {
        // this.m.Text = "Travel to " + this.m.Dest;
        en = "Travel to <this.m.Dest>"
        es = ""
    }
    {
        // return "Lasts " + ::Math.max(1, this.m.Turns) + " turns";
        en = "Lasts <::Math.max(1, this.m.Turns)> turns"
        es = ""
    }
    {
        en = "Nest1"
        es = ""
    }
    {
        en = "%s"
        es = ""
    }
    {
        en = "Brand new line"
        es = ""
    }
    // en = "Ahora en el base"
    // en base_es
    // FILE: scripts\\nuevo.nut
    {
        en = "New file text"
        es = ""
    }
''' % LARGO_NUEVO + COLA


def test_sobre_corpus_conserva_lo_traducido_y_marca_lo_cambiado():
    texto, cuenta = lotes.sobre_corpus(NUEVO, VIEJO, {"Ahora en el base"})
    b = {x.en: x for x in bloques(texto)}
    # Equal by `en`, with the loose comment that went with it.
    assert b["Hand Axe"].es == "Hacha de mano"
    assert "    // Comentario del pack que acompaña al par.\n" in texto
    # Hint with the same code: the corpus pattern is valid.
    assert b["Travel to <dest:str>"].es == "Viaja a <dest>"
    # Hint whose code changed (this.Math -> ::Math) but not its text.
    assert b["Lasts <n:int> turns"].es == "Dura <n> turnos"
    assert "Lasts <::Math.max(1, this.m.Turns)> turns" not in b
    # Marked as internal: it stays marked, it does not come back as pending.
    assert '    // en = "Nest1"  // identificador de pantalla\n' in texto and "Nest1" not in b
    # Changed text: pending, with the old version in front of the pair; the old
    # pair stays right behind, in case its text still shows in play.
    assert b[LARGO_NUEVO].es == ""
    assert b[LARGO_NUEVO].antes == "    // antes: en=%s es=%s" % (
        lotes.literal(LARGO_VIEJO), lotes.literal("El viejo caballero alza su espada y jura defender la aldea hasta el alba."))
    orden = [x.en for x in bloques(texto)]
    assert orden[orden.index(LARGO_NUEVO) + 1] == LARGO_VIEJO
    assert b[LARGO_VIEJO].es.startswith("El viejo caballero")
    assert b["Brand new line"].es == "" and b["Brand new line"].antes is None
    # Gone from the source: it is kept in its file (Legends 20 generates at run
    # time names that no longer exist as a literal).
    assert b["Horse Kick"].es == "Coz de caballo" and b["Horse Kick"].file == "scripts\\a.nut"
    assert b["Gone with its file"].file == "scripts\\borrado.nut"
    # What the base corpus now translates leaves the corpus.
    assert "Ya no hace falta" not in texto
    assert b["New file text"].file == "scripts\\nuevo.nut"
    assert duplicados(texto) == []
    assert texto.startswith(CABECERA % "20.0.9") and texto.endswith(COLA)
    assert cuenta == {"iguales": 1, "pistas": 2, "marcados": 1, "cambiados": 1, "nuevos": 2,
                      "conservados": 2, "fuera_por_base": 1}


def test_sobre_corpus_marca_la_pista_que_ya_cubre_un_patron():
    # Two new hints with the same text and other gaps: the first one takes the
    # pattern and the second one is already covered by that pattern in play.
    # Translating it would give the same pattern `en` twice, so it comes out
    # marked.
    nuevo = NUEVO.replace('''    {
        en = "Brand new line"''', '''    {
        // return "Lasts " + this.m.Other + " turns";
        en = "Lasts <this.m.Other> turns"
        es = ""
    }
    {
        en = "Brand new line"''')
    texto, cuenta = lotes.sobre_corpus(nuevo, VIEJO, set())
    b = {x.en: x for x in bloques(texto)}
    assert "Lasts <this.m.Other> turns" not in b
    assert ('    // en = "Lasts <this.m.Other> turns"  // cubierto por el patrón "Lasts <n:int> turns"\n'
            in texto)
    assert cuenta["cubiertos"] == 1 and b["Lasts <n:int> turns"].es == "Dura <n> turnos"
    assert duplicados(texto) == []


def test_sobre_corpus_la_pista_antes_no_se_lleva_el_par_viejo():
    # The old corpus extended by hand the raw fragment " feels ready for a
    # fight" to a pattern with the name, and the new version gives the fragment
    # again. It is the `antes` hint of the fragment, but the pattern is still
    # needed in play (Legends 20, training tent).
    viejo = VIEJO.replace('''    {
        en = "Horse Kick"''', '''    // context: a.m.Descriptors.A
    {
        mode = "pattern"
        en = "<name:str> feels ready for a fight"
        es = "<name> se siente a punto para pelear"
    }
    {
        en = "Horse Kick"''')
    nuevo = NUEVO.replace('''    // en = "Ahora en el base"''', '''    // context: a.m.Descriptors.A
    {
        en = " feels ready for a fight"
        es = ""
    }
    // en = "Ahora en el base"''')
    texto, cuenta = lotes.sobre_corpus(nuevo, viejo, {"Ahora en el base"})
    b = {x.en: x for x in bloques(texto)}
    assert b[" feels ready for a fight"].es == ""
    assert b[" feels ready for a fight"].antes.startswith('    // antes: en="<name:str> feels ready for a fight"')
    assert b["<name:str> feels ready for a fight"].es == "<name> se siente a punto para pelear"
    assert "    // context: a.m.Descriptors.A\n    {\n        mode = \"pattern\"\n        en = \"<name:str>" in texto
    assert duplicados(texto) == []
    assert cuenta["cambiados"] == 2 and cuenta["conservados"] == 2


def test_sobre_corpus_busca_la_pista_fuera_si_el_texto_se_ha_mudado():
    # Sellswords 9 reordered its folders: the reworked text shows up in a new
    # file and with no context, and the hint has to find the old pair all the
    # same.
    mudado = LARGO_NUEVO.replace("the hamlet", "the old mill")
    nuevo = NUEVO.replace('en = "New file text"', 'en = "%s"' % mudado).replace(
        '    {\n        en = "%s"\n        es = ""\n    }\n' % LARGO_NUEVO, "")
    texto, cuenta = lotes.sobre_corpus(nuevo, VIEJO, set())
    b = {x.en: x for x in bloques(texto)}
    assert LARGO_NUEVO not in b
    assert b[mudado].file == "scripts\\nuevo.nut" and b[mudado].es == ""
    assert b[mudado].antes.startswith("    // antes: en=%s" % lotes.literal(LARGO_VIEJO))
    # The old pair moves behind its hint, and does not also stay in its place.
    assert b[LARGO_VIEJO].file == "scripts\\nuevo.nut" and b[LARGO_VIEJO].es
    assert duplicados(texto) == []
    assert cuenta["mudados"] == 1 and cuenta["cambiados"] == 0
    # A text that resembles nothing is still new.
    assert b["Brand new line"].antes is None


def test_sobre_corpus_el_del_fichero_va_antes_que_el_mudado():
    # The new file goes first and its text also resembles the old pair, but the
    # pair belongs to the text that is still in its file.
    delante = '''    // FILE: scripts\\aa_antes.nut
    {
        en = "%s"
        es = ""
    }
''' % LARGO_NUEVO.replace("dawn", "dusk")
    nuevo = NUEVO.replace("    // FILE: scripts\\a.nut\n", delante + "    // FILE: scripts\\a.nut\n")
    texto, cuenta = lotes.sobre_corpus(nuevo, VIEJO, set())
    b = {x.en: x for x in bloques(texto)}
    assert b[LARGO_NUEVO].antes and b[LARGO_NUEVO.replace("dawn", "dusk")].antes is None
    assert cuenta["cambiados"] == 1 and cuenta["mudados"] == 0


def _fuente_con_scripts(raiz):
    """Minimal Legends source: one script for each case of def name."""
    ficheros = {
        "mod_legends/scripts/skills/actives/legend_full_draw_skill.nut":
            "this.m.x = ::Legends.Actives.onCreate(this, ::Legends.Active.LegendFullDraw);\n",
        "mod_legends/scripts/skills/perks/perk_legend_hold_the_line.nut":
            "::Legends.Perks.onCreate(this, ::Legends.Perk.LegendHoldTheLine);\n",
        "mod_legends/scripts/skills/actives/legend_hold_the_line_skill.nut":
            "::Legends.Actives.onCreate(this, ::Legends.Active.LegendHoldTheLine);\n",
        "mod_legends/scripts/skills/effects/legend_named_block_effect.nut":
            "::Legends.Effects.onCreate(this, ::Legends.Effect.LegendNamedBlock);\nthis.m.IsHidden = true;\n",
        "scripts/skills/backgrounds/legend_muladi_background.nut":
            "::Legends.Backgrounds.onCreate(this, ::Legends.Background.LegendMuladi);\nthis.m.Name = \"Muladí\";\n",
        "mod_legends/hooks/skills/traits/teamplayer_trait.nut": "// sin onCreate\n",
        "mod_legends/hooks/skills/backgrounds/crucified_background.nut":
            "::Legends.Backgrounds.onCreate(this, ::Legends.Background.Crucified);\n",
        "mod_legends/scripts/skills/professions/profession_legend_tailoring.nut":
            "::Legends.Professions.onCreate(this, ::Legends.Profession.LegendTailoring);\n",
    }
    for ruta, texto in ficheros.items():
        (raiz / ruta).parent.mkdir(parents=True, exist_ok=True)
        (raiz / ruta).write_bytes(texto.encode("utf-8"))


DEFS = [
    ("actives_defs.nut", "LegendFullDraw", "Full Draw", "scripts/skills/actives/legend_full_draw_skill"),
    ("actives_defs.nut", "Adrenaline", "Adrenaline", "scripts/skills/actives/adrenaline_skill"),
    ("actives_defs.nut", "LegendHoldTheLine", "Hold the Line", "scripts/skills/actives/legend_hold_the_line_skill"),
    ("effects_defs.nut", "LegendNamedBlock", "Named Block", "scripts/skills/effects/legend_named_block_effect"),
    ("perks_defs.nut", "LegendHoldTheLine", "Hold the Line", "scripts/skills/perks/perk_legend_hold_the_line"),
    ("perks_defs.nut", "Captain", "::Const.Strings.PerkName.Captain", "scripts/skills/perks/perk_captain"),
    ("backgrounds_defs.nut", "LegendMuladi", "Muladi", "scripts/skills/backgrounds/legend_muladi_background"),
    ("backgrounds_defs.nut", "Crucified", "Crucified", "scripts/skills/backgrounds/crucified_background"),
    ("professions_defs.nut", "LegendTailoring", "Tailoring", "scripts/skills/professions/profession_legend_tailoring"),
    ("trait_defs.nut", "Teamplayer", "Teamplayer", "scripts/skills/traits/teamplayer_trait"),
    ("trait_defs.nut", "Spartan", "Spartan", "scripts/skills/traits/spartan_trait"),
]


def test_nombres_lleva_al_corpus_los_nombres_de_los_defs_sin_par(tmp_path, monkeypatch):
    fuente = tmp_path / "fuente"
    _fuente_con_scripts(fuente)
    base = tmp_path / "base_es.nut"
    base.write_bytes((CABECERA % "1.5" + '''    {
        en = "Adrenaline"
        es = "Adrenalina"
    }
''' + COLA).encode("utf-8"))
    corpus = tmp_path / "mod_legends_es.nut"
    corpus.write_bytes((CABECERA % "20.0.9" + '''    // FILE: scripts\\a.nut
    {
        en = "Hold the line"
        es = "Mantener la línea"
    }
    {
        en = "tailoring"
        es = "sastrería"
    }
    // en = "Spartan"  // ya marcado
''' + COLA).encode("utf-8"))
    monkeypatch.setattr(lotes, "CORPUS", base)
    monkeypatch.setattr(lotes, "CORPUS_LEGENDS", corpus)
    monkeypatch.setattr(lotes, "FUENTE", fuente)
    monkeypatch.setattr(lotes, "defs_legends", lambda _fuente: DEFS)
    cuenta = lotes.nombres()
    texto = corpus.read_text(encoding="utf-8")
    b = {x.en: x for x in bloques(texto)}
    # It shows in play and has no pair: pending, with its defs file.
    assert b["Full Draw"].es == "" and b["Full Draw"].file == "mod_legends\\!!config\\actives_defs.nut"
    assert b["Full Draw"].contexto == "actives_defs.LegendFullDraw.Name"
    # Only the spelling of a translated pair changes: it takes its translation,
    # once even if two defs generate it.
    assert b["Hold the Line"].es == "Mantener la línea"
    # The spelling changes in the first letter: the translation from the middle
    # of a sentence is not valid.
    assert b["Tailoring"].es == ""
    # Set by a Legends hook with onCreate over a base game script.
    assert b["Crucified"].es == ""
    # It does not show in play: marked with its reason.
    assert '    // en = "Named Block"  // oculto (m.IsHidden)\n' in texto
    assert '    // en = "Muladi"  // el script pone su propio m.Name\n' in texto
    assert '    // en = "Teamplayer"  // el nombre lo pone el script del juego base\n' in texto
    # Already in a corpus (pair, marked or in the base one) or ::Const.Strings
    # text: out.
    for en in ("Adrenaline", "Spartan", "::Const.Strings.PerkName.Captain"):
        assert texto.count(en) <= 1 and en not in b
    assert duplicados(texto) == [] and texto.endswith(COLA)
    assert cuenta == {"pendientes": 3, "con la traducción de otra grafía": 1, "marcados": 3}
    # Again: it adds nothing.
    assert lotes.nombres() == {}
    assert corpus.read_text(encoding="utf-8") == texto


def test_la_sonda_de_defs_lee_los_nombres_reales_de_legends():
    from check_syntax import localiza_interprete

    if localiza_interprete() is None:
        pytest.skip("sin intérprete Squirrel disponible")
    if not (lotes.FUENTE / "mod_legends" / "!!config" / "!defs_helpers.nut").is_file():
        pytest.skip("sin la fuente de Legends 20 (lotes.py extraer)")
    defs = lotes.defs_legends(lotes.FUENTE)
    nombres = {(f, c): n for f, c, n, _ in defs}
    assert len(defs) > 1000
    # convertToDisplayName: minor words in lowercase except the first one.
    assert nombres[("actives_defs.nut", "LegendHoldTheLine")] == "Hold the Line"
    # The runes do not follow the general rule.
    assert nombres[("effects_defs.nut", "LegendRswPoison")] == "Rune Sigil: Poison"
    # The backgrounds and professions are indented with spaces, not with tabs.
    assert nombres[("professions_defs.nut", "LegendAlcoholPreparation")] == "Alcohol Preparation"


def test_fusionar_quita_la_pista_antes(tmp_path, monkeypatch):
    texto, _ = lotes.sobre_corpus(NUEVO, VIEJO, set())
    corpus = tmp_path / "mod_legends_es.nut"
    corpus.write_bytes(texto.encode("utf-8"))
    monkeypatch.setattr(lotes, "CORPUS_LEGENDS", corpus)
    b = [x for x in bloques(texto) if x.en == LARGO_NUEVO][0]
    lote = lotes.render_lote(1, "20.0.9", [b], [], {})
    assert b.antes + "\n" + b.texto in lote
    lotes_dir = tmp_path / "lotes"
    lotes_dir.mkdir()
    monkeypatch.setattr(lotes, "LOTES", lotes_dir)
    monkeypatch.setattr(lotes, "ens_base", lambda: set())
    (lotes_dir / "0001.orig.nut").write_bytes(lote.encode("utf-8"))
    hecho = lote.replace('        es = ""', '        es = "El viejo caballero alza su espada y jura defender la aldea hasta el alba."')
    (lotes_dir / "0001.nut").write_bytes(hecho.encode("utf-8"))
    assert lotes.fusionar(1) == 0
    final = corpus.read_text(encoding="utf-8")
    assert "// antes:" not in final
    assert {x.en: x.es for x in bloques(final)}[LARGO_NUEVO].startswith("El viejo caballero")


def _zip(path, ficheros):
    import hashlib
    import zipfile
    with zipfile.ZipFile(path, "w") as z:
        for nombre, contenido in ficheros.items():
            z.writestr(nombre, contenido)
    return path.name, hashlib.sha256(path.read_bytes()).hexdigest()


def test_abrir_zips_cada_uno_en_su_carpeta(tmp_path):
    a = _zip(tmp_path / "a.zip", {"scripts/x.nut": "principal"})
    b = _zip(tmp_path / "b.zip", {"scripts/x.nut": "addon"})
    carpetas = lotes.abrir_zips({"zip": [a[0], b[0]], "sha256": [a[1], b[1]]}, tmp_path, tmp_path / "f")
    assert [c.name for c in carpetas] == ["1", "2"]
    assert (carpetas[0] / "scripts" / "x.nut").read_text() == "principal"
    assert (carpetas[1] / "scripts" / "x.nut").read_text() == "addon"


def test_abrir_zips_un_solo_zip_y_sha_erroneo(tmp_path):
    nombre, sha = _zip(tmp_path / "a.zip", {"scripts/x.nut": "x"})
    carpetas = lotes.abrir_zips({"zip": nombre, "sha256": sha}, tmp_path, tmp_path / "f1")
    assert (carpetas[0] / "scripts" / "x.nut").exists()
    with pytest.raises(SystemExit):
        lotes.abrir_zips({"zip": [nombre], "sha256": ["0" * 64]}, tmp_path, tmp_path / "f2")
    assert not (tmp_path / "f2").exists()


def test_abrir_zips_rechaza_la_fuente_de_otra_version(tmp_path):
    v1 = _zip(tmp_path / "v1.zip", {"scripts/x.nut": "vieja"})
    v2 = _zip(tmp_path / "v2.zip", {"scripts/x.nut": "nueva"})
    abre = lambda z: lotes.abrir_zips({"zip": z[0], "sha256": z[1]}, tmp_path, tmp_path / "f")
    abre(v1)
    abre(v1)
    with pytest.raises(SystemExit):
        abre(v2)
    assert (tmp_path / "f" / "scripts" / "x.nut").read_text() == "vieja"


ADDON = FIXTURE.replace("scripts\\items\\a.nut", "scripts\\items\\z.nut").replace(
    'en = "A crude axe"', 'en = "Only in addon"')


def test_unir_quita_repetidos_y_conserva_lo_nuevo():
    unido = unir([FIXTURE, ADDON])
    b = bloques(unido)
    assert [x.en for x in b] == ["Hand Axe", "A crude axe", "Already done",
                                 "Has a range of <range:int> tiles", "Only in addon"]
    # The first one wins; the new one keeps its FILE and does not drag along
    # empty contexts or FILE lines.
    assert b[0].file == "scripts\\items\\a.nut" and b[0].contexto == "a.create.m.Name"
    assert b[4].file == "scripts\\items\\z.nut" and b[4].contexto is None
    assert unido.count("// FILE: scripts\\skills\\b.nut") == 1
    assert unido.count("// context:") == 1
    assert unido.endswith("]\n::Rosetta.add(rosetta, pairs);\n")
    assert duplicados(unido) == []
    assert unir([FIXTURE]) == FIXTURE


def test_desverbatim_convierte_y_respeta_lo_demas():
    codigo = ('a <- @"\nHold ""your"" ground!\n\tC:\\x\n";\n'
              'b <- "no @\\"toca\\"";  // ni @"esto"\n'
              "/* ni @\"esto\" */ c <- '@';\n")
    esperado = ('a <- "\\nHold \\"your\\" ground!\\n\\tC:\\\\x\\n";\n'
                'b <- "no @\\"toca\\"";  // ni @"esto"\n'
                "/* ni @\"esto\" */ c <- '@';\n")
    assert lotes.desverbatim(codigo) == esperado
    assert lotes.desverbatim('x <- @"a\r\nb";') == 'x <- "a\\nb";'


def test_duplicados():
    doble = FIXTURE.replace('en = "A crude axe"', 'en = "Hand Axe"')
    assert duplicados(doble) == ["Hand Axe"]
    assert duplicados(FIXTURE) == []


def _b(en, file=r"scripts\x.nut", contexto=None, extra=""):
    texto = '    {\n%s        en = "%s"\n        es = ""\n    }' % (extra, en)
    return lotes.Bloque(file, 0, 3, texto, en, "", contexto)


def test_es_termino():
    assert lotes.es_termino(_b("Hand Axe"))
    assert not lotes.es_termino(_b("Deals %damage% damage"))
    assert not lotes.es_termino(_b("a sword"))
    assert not lotes.es_termino(_b("One Two Three Four Five"))
    assert not lotes.es_termino(_b("Line\nBreak"))
    assert not lotes.es_termino(_b("Hit <x:int>", extra='        mode = "pattern"\n'))


def test_grupo_por_contexto():
    assert lotes.grupo(_b("Ottmar", contexto="::Const.Strings.CharacterNames")) == "lista"
    assert lotes.grupo(_b("Zig", contexto="::Const.Strings.GoblinNames.extend()")) == "lista"
    assert lotes.grupo(_b("Alchemist", contexto="legend_alchemist_background.create.m.Name")) == "termino"
    assert lotes.grupo(_b("Anchor", contexto="::Const.Strings.PerkName.LegendAnchor")) == "termino"
    assert lotes.grupo(_b("Seance", contexto="activesDefs.push().Name")) == "termino"
    assert lotes.grupo(_b("Join us!", contexto="x.create.m.Screens.push().Options.Text")) == "resto"
    assert lotes.grupo(_b("Cat")) == "resto"
    # Reforged: ::MSU.Table.merge(::Const.Strings.PerkName, {RF_Tempo =
    # "Tempo"})
    assert lotes.grupo(_b("Tempo", contexto="::MSU.Table.merge().RF_Tempo")) == "termino"
    assert lotes.grupo(_b("Gain", contexto="::MSU.Table.merge().RF_Tempo.::UPD.getDescription().Fluff")) == "resto"


def test_categoria():
    assert lotes.categoria(r"scripts\skills\perks\perk_x.nut") == "perk"
    assert lotes.categoria(r"mod_legends\!!config\perk_strings.nut") == "perk"
    assert lotes.categoria(r"scripts\skills\actives\x.nut") == "habilidad"
    assert lotes.categoria(r"scripts\items\armor\x.nut") == "objeto"
    assert lotes.categoria(r"scripts\events\x.nut") == "general"
    assert lotes.categoria(r"mod_legends\!!config\actives_defs.nut", "activesDefs.push().Name") == "habilidad"
    assert lotes.categoria(r"mod_legends\!!config\x.nut", "::Const.Strings.LegendArmorLayers") == "objeto"


def test_terminos_conserva_los_ya_traducidos(tmp_path, monkeypatch):
    # When moving up a version, the glossary of the previous one is already
    # translated and applied; its terms are still useful in the header of each
    # batch.
    glosario, base = tmp_path / "glosario_legends.tsv", tmp_path / "glosario_base.tsv"
    lotes.escribir_glosario(glosario, [lotes.Termino("Profession", "Profesión", "general", "a.nut")])
    lotes.escribir_glosario(base, [])
    corpus = tmp_path / "mod_legends_es.nut"
    corpus.write_bytes((CABECERA % "20.0.9" + '''    // FILE: scripts\\skills\\actives\\a_skill.nut
    // context: a_skill.create.m.Name
    {
        en = "Full Draw"
        es = ""
    }
    // context: b_skill.create.m.Name
    {
        en = "Profession"
        es = ""
    }
''' + COLA).encode("utf-8"))
    monkeypatch.setattr(lotes, "GLOSARIO_LEGENDS", glosario)
    monkeypatch.setattr(lotes, "GLOSARIO_BASE", base)
    monkeypatch.setattr(lotes, "CORPUS_LEGENDS", corpus)
    lotes.terminos()
    assert {t.en: t.es for t in lotes.leer_glosario(glosario)} == {"Profession": "Profesión", "Full Draw": ""}


def test_terminos_en_mas_largo_primero_y_con_mayusculas():
    axe = lotes.Termino("Axe", "Hacha", "objeto", "f")
    hand = lotes.Termino("Hand Axe", "Hacha de mano", "objeto", "f")
    assert lotes.terminos_en("Wields a Hand Axe and an Axe.", [axe, hand]) == [hand, axe]
    assert lotes.terminos_en("Wields a Hand Axe.", [axe, hand]) == [hand]
    assert lotes.terminos_en("Axes and an axe", [axe, hand]) == []


def test_termino_util_del_base():
    textos = ["You gain 10 Fatigue and lose Resolve.", "Costs Fatigue to use.",
              "The man smiles. The end.", "Some say so. Some do not.",
              "Kill of The Pious, of The Mad, and the dog, the cat, the end.",
              "the man, the dog, the cat, the end, the hill, the sword, the axe."]
    usos = lotes.usos_a_mitad_de_frase(textos)
    t = lambda en, es, cat="general": lotes.Termino(en, es, cat, "f")
    assert lotes.termino_util(t("Fatigue", "Fatiga"), usos)
    assert not lotes.termino_util(t("The", "El"), usos)
    assert not lotes.termino_util(t("Some", "Algunos"), usos)
    assert not lotes.termino_util(t("Armor", "Armadura de trol", "objeto"), usos)
    assert not lotes.termino_util(t("Ancient", "ancestral", "objeto"), usos)
    assert lotes.termino_util(t("Hand Axe", "Hacha de mano", "objeto"), usos)


def _bloques_de(ficheros):
    """[(file, n, palabras)] -> pending blocks with `palabras` words each."""
    res = []
    for file, n, palabras in ficheros:
        for i in range(n):
            res.append(_b(" ".join(["w"] * (palabras - 1) + [str(i)]), file=file))
    return res


def test_partir_respeta_file_y_limites():
    bs = _bloques_de([("a.nut", 100, 1), ("b.nut", 100, 1), ("c.nut", 400, 1)])
    lotes_ = lotes.partir_en_lotes(bs, max_entradas=150)
    assert [len(l) for l in lotes_] == [100, 100, 150, 150, 100]
    assert all(len({b.file for b in l}) == 1 for l in lotes_)


def test_partir_junta_ficheros_que_caben():
    bs = _bloques_de([("a.nut", 50, 1), ("b.nut", 60, 1), ("c.nut", 60, 1)])
    assert [len(l) for l in lotes.partir_en_lotes(bs, max_entradas=150)] == [110, 60]


def test_partir_corta_por_palabras():
    bs = _bloques_de([("a.nut", 10, 1000)])
    assert [len(l) for l in lotes.partir_en_lotes(bs, max_palabras=6000)] == [6, 4]


def test_pista_base():
    indice = lotes.indice_base([("You find an old sword in the mud.", "Encuentras una vieja espada en el barro.")])
    assert lotes.pista_base("You find an old sword in the snow.", indice) == (
        "You find an old sword in the mud.", "Encuentras una vieja espada en el barro.")
    assert lotes.pista_base("Something else entirely here.", indice) is None
    assert lotes.pista_base("You find it.", indice) is None


def test_render_lote_contiene_bloques_tal_cual():
    bs = [b for b in bloques(FIXTURE) if not b.es]
    glosario = [lotes.Termino("Hand Axe", "Hacha de mano", "objeto", "f"),
                lotes.Termino("Anchor", "", "perk", "f")]
    texto = lotes.render_lote(7, "19.4.22", bs, glosario, {})
    assert [b.texto for b in bloques(texto)] == [b.texto for b in bs]
    assert texto.startswith("// LOTE 0007")
    assert "// Hand Axe = Hacha de mano" in texto
    assert "Anchor" not in texto
    assert "// context: a.create.m.Name" in texto
    assert texto.count("// FILE:") == 2


CORPUS_T = '''if (!("Rosetta" in getroottable())) return;

local rosetta = {
    mod = {id = "mod_legends", version = "19.4.22"}
    author = "..."
    lang = "es"
}
local pairs = [
    // FILE: scripts\\items\\a.nut
    // context: a.create.m.Name
    {
        en = "Hand Axe"
        es = ""
    }
    // context: a.create.m.Description
    {
        en = "%name% swings {a Hand Axe | an axe} at %their% foe."
        es = ""
    }
    {
        // text = this.m.Name + " attacks";
        en = "<this.m.Name> attacks"
        es = ""
    }
    {
        en = "Nest1"
        es = ""
    }
    {
        en = "Done before"
        es = "Hecho antes"
    }
]
::Rosetta.add(rosetta, pairs);
'''


@pytest.fixture
def entorno(tmp_path, monkeypatch):
    corpus = tmp_path / "mod_legends_es.nut"
    corpus.write_bytes(CORPUS_T.encode("utf-8"))
    gb = tmp_path / "gb.tsv"
    lotes.escribir_glosario(gb, [lotes.Termino("Hand Axe", "Hacha de mano", "objeto", "f")])
    gl = tmp_path / "gl.tsv"
    lotes.escribir_glosario(gl, [])
    monkeypatch.setattr(lotes, "CORPUS_LEGENDS", corpus)
    monkeypatch.setattr(lotes, "LOTES", tmp_path / "lotes")
    monkeypatch.setattr(lotes, "GLOSARIO_BASE", gb)
    monkeypatch.setattr(lotes, "GLOSARIO_LEGENDS", gl)
    monkeypatch.setattr(lotes, "ens_base", lambda: {"Already in base"})
    pendientes = [b for b in bloques(CORPUS_T) if not b.es]
    texto = lotes.render_lote(1, "19.4.22", pendientes, [], {})
    (tmp_path / "lotes").mkdir()
    for nombre in ("0001.nut", "0001.orig.nut"):
        (tmp_path / "lotes" / nombre).write_bytes(texto.encode("utf-8"))

    def editar(*cambios, crlf=False):
        t = texto
        for viejo, nuevo in cambios:
            assert t.count(viejo) == 1, viejo
            t = t.replace(viejo, nuevo)
        if crlf:
            t = t.replace("\n", "\r\n")
        (tmp_path / "lotes" / "0001.nut").write_bytes(t.encode("utf-8"))
    return corpus, editar


ES_AXE = ('en = "Hand Axe"\n        es = ""', 'en = "Hand Axe"\n        es = "Hacha de mano"')
EN_SWING = 'en = "%name% swings {a Hand Axe | an axe} at %their% foe."\n        es = ""'


def _swing(es):
    return (EN_SWING, EN_SWING.replace('es = ""', 'es = "%s"' % es))


def test_ida_y_vuelta_sin_cambios(entorno):
    corpus, editar = entorno
    editar()
    assert lotes.fusionar(1) == 0
    assert corpus.read_bytes() == CORPUS_T.encode("utf-8")


def test_fusion_valida(entorno):
    corpus, editar = entorno
    editar(ES_AXE,
           _swing("%name% lanza un tajo a su enemigo con {un hacha de mano | un hacha}."),
           ('        // text = this.m.Name + " attacks";\n        en = "<this.m.Name> attacks"\n        es = ""',
            '        // text = this.m.Name + " attacks";\n        mode = "pattern"\n        en = "<name:str> attacks"\n        es = "<name> ataca"'),
           ('    {\n        en = "Nest1"\n        es = ""\n    }', '    // en = "Nest1"  // interno: id de pantalla'))
    assert lotes.fusionar(1) == 0
    t = corpus.read_text(encoding="utf-8")
    assert 'es = "Hacha de mano"' in t
    assert 'es = "<name> ataca"' in t and 'en = "<name:str> attacks"' in t
    assert '    // en = "Nest1"  // interno: id de pantalla' in t
    assert 'es = "Hecho antes"' in t


def _rechaza(entorno, *cambios):
    corpus, editar = entorno
    editar(*cambios)
    assert lotes.fusionar(1) == 1
    assert corpus.read_bytes() == CORPUS_T.encode("utf-8")


def test_rechaza_entrada_quitada(entorno):
    _rechaza(entorno, ('    {\n        en = "Nest1"\n        es = ""\n    }\n', ""))


def test_rechaza_en_tocado(entorno):
    _rechaza(entorno, ('en = "Hand Axe"\n        es = ""', 'en = "Hand axe"\n        es = "Hacha"'))


def test_rechaza_dos_str_seguidos(entorno):
    _rechaza(entorno, ('        en = "<this.m.Name> attacks"\n        es = ""',
                       '        mode = "pattern"\n        en = "<a:str><b:str> attacks"\n        es = "<a><b> ataca"'))


def test_rechaza_captura_inventada(entorno):
    _rechaza(entorno, ('        en = "<this.m.Name> attacks"\n        es = ""',
                       '        mode = "pattern"\n        en = "<name:str> attacks"\n        es = "<otro> ataca"'))


def test_rechaza_token_perdido(entorno):
    _rechaza(entorno, _swing("Lanza un tajo a su enemigo con {un hacha de mano | un hacha}."))


def test_acepta_quitar_pronombre_ingles(entorno):
    corpus, editar = entorno
    editar(_swing("%name% lanza un tajo a su enemigo con {un hacha de mano | un hacha}."))
    assert lotes.fusionar(1) == 0


def test_rechaza_token_inventado(entorno):
    _rechaza(entorno, _swing("%name% lanza un tajo a %su% enemigo con {un hacha de mano | un hacha}."))


def test_rechaza_variantes_rotas(entorno):
    _rechaza(entorno, _swing("%name% lanza un tajo a su enemigo con {un hacha de mano}."))


def test_rechaza_barra_sin_espacios(entorno):
    _rechaza(entorno, _swing("%name% lanza un tajo a su enemigo con {un hacha de mano|un hacha}."))


def _formales(en, es):
    return lotes.problemas_formales(en, es, "    {\n        en = %s\n        es = %s\n    }"
                                    % (lotes.literal(en), lotes.literal(es)))


def test_enlace_anidado_no_es_variante():
    # Nested Tooltips (Reforged): [visible text|Concept.X]; the bar is not a
    # variant bar.
    en = "Gain [Resolve|Concept.Bravery] and [$ $|Perk+perk_nimble] {a | b}."
    assert _formales(en, "Gana [Resolución|Concept.Bravery] y [$ $|Perk+perk_nimble] {a | b}.") == []
    assert _formales(en, "Gana [Resolución|Concept.Bravery] y [$ $|Perk+perk_nimble] {a|b}.") != []


def test_enlace_anidado_conserva_la_clave_y_el_dolar():
    en = "Gain [Resolve|Concept.Bravery] with [$ $|Perk+perk_nimble]."
    assert _formales(en, "Gana [Resolución|Concept.Bravery] con [$ $|Perk+perk_nimble].") == []
    assert _formales(en, "Gana [Resolución|Concept.Resolve] con [$ $|Perk+perk_nimble].") != []
    assert _formales(en, "Gana Resolución con [$ $|Perk+perk_nimble].") != []
    assert _formales(en, "Gana [Resolución|Concept.Bravery] con [Ágil|Perk+perk_nimble].") != []


def test_rechaza_en_del_base(entorno):
    _rechaza(entorno, ('        en = "<this.m.Name> attacks"\n        es = ""',
                       '        mode = "pattern"\n        en = "Already in base"\n        es = "Ya"'))


def test_rechaza_comillas_sin_escapar(entorno):
    _rechaza(entorno, _swing('%name% ataca con {un hacha de mano | un hacha} y grita "ya".'))


def test_rechaza_basura_tras_es(entorno):
    _rechaza(entorno, (EN_SWING, EN_SWING.replace('es = ""', 'es = "%name% {a | b}" + foo(')))


def test_rechaza_es_en_comentario(entorno):
    _rechaza(entorno, (EN_SWING, EN_SWING.replace(
        '        es = ""', '        // DUDA: es = "%name% ataca {un hacha de mano | un hacha}"\n        es = "Roto"')))


def test_rechaza_es_duplicado(entorno):
    _rechaza(entorno, (EN_SWING, EN_SWING + '\n        es = "Otro"'))


def test_rechaza_clave_no_permitida(entorno):
    _rechaza(entorno, ('        en = "<this.m.Name> attacks"\n        es = ""',
                       '        mode = "pattern"\n        plural = "n"\n        en = "<name:str> attacks"\n        es = "<name> ataca"'))


def test_rechaza_patron_que_cambia_el_texto(entorno):
    _rechaza(entorno, ('        en = "<this.m.Name> attacks"\n        es = ""',
                       '        mode = "pattern"\n        en = "<a:str> <b:str>"\n        es = "<b> <a>"'))


def test_rechaza_segunda_fusion(entorno):
    corpus, editar = entorno
    editar(ES_AXE)
    assert lotes.fusionar(1) == 0
    despues = corpus.read_bytes()
    assert lotes.fusionar(1) == 1
    assert corpus.read_bytes() == despues


def test_acepta_crlf(entorno):
    corpus, editar = entorno
    editar(ES_AXE, crlf=True)
    assert lotes.fusionar(1) == 0
    assert b"\r" not in corpus.read_bytes()


def test_aviso_glosario_no_rechaza(entorno, capsys):
    corpus, editar = entorno
    editar(_swing("%name% lanza un tajo a su enemigo con {unas hachas de mano | un hacha}."))
    assert lotes.fusionar(1) == 0
    assert "GLOSARIO" not in capsys.readouterr().out
    corpus.write_bytes(CORPUS_T.encode("utf-8"))
    editar(_swing("%name% lanza un tajo a su enemigo con {una segur | un hacha}."))
    assert lotes.fusionar(1) == 0
    assert "GLOSARIO" in capsys.readouterr().out


def test_forma_flexible_con_termino_que_acaba_en_puntuacion():
    # "Sigamos." or "Relájate...": after the punctuation there is no word
    # boundary.
    for es, texto in (("Sigamos.", "El perro es nuestro. Sigamos."), ("Trabajo mejor solo.", "Trabajo mejor solo.\\n"),
                      ("Después de la batalla...", "Después de la batalla...")):
        assert lotes.forma_flexible(es).search(lotes.plegar(texto)), es
    # It still requires the edge: "hach" + up to 3 letters, no more.
    assert not lotes.forma_flexible("hacha").search(lotes.plegar("hachazos"))
    assert not lotes.forma_flexible("hacha").search(lotes.plegar("rehacha"))


def test_dudas_lista(entorno, capsys):
    corpus, editar = entorno
    editar(('    {\n        en = "Nest1"', '    {\n        // DUDA: ¿se muestra?\n        en = "Nest1"'))
    lotes.dudas()
    salida = capsys.readouterr().out
    assert "0001" in salida and "Nest1" in salida and "¿se muestra?" in salida


def test_aplicar_glosario(entorno):
    corpus, _ = entorno
    lotes.escribir_glosario(lotes.GLOSARIO_LEGENDS, [lotes.Termino("Hand Axe", "Hacha de mano", "objeto", "f"),
                                                    lotes.Termino("Nest1", "", "general", "f")])
    assert lotes.aplicar_glosario() == 1
    t = corpus.read_text(encoding="utf-8")
    assert 'en = "Hand Axe"\n        es = "Hacha de mano"' in t
    assert 'en = "Nest1"\n        es = ""' in t


def test_checks_acepta_ruta(tmp_path, capsys):
    import checks
    f = tmp_path / "c.nut"
    f.write_bytes(CORPUS_T.encode("utf-8"))
    assert checks.main([str(f)]) == 0
    assert "revisados: 1" in capsys.readouterr().out


def test_glosario_ida_y_vuelta(tmp_path):
    ts = [lotes.Termino("Hand Axe", "Hacha de mano", "objeto", "a.nut", ""),
          lotes.Termino("Anchor", "", "perk", "b.nut", "contiene: Axe")]
    p = tmp_path / "g.tsv"
    lotes.escribir_glosario(p, ts)
    assert b"\r" not in p.read_bytes()
    assert sorted(lotes.leer_glosario(p), key=lambda t: t.en) == sorted(ts, key=lambda t: t.en)


def test_acepta_token_de_genero_castellano(entorno):
    corpus, editar = entorno
    editar(_swing("%name% lanza un tajo, furios%o%, a su enemigo con {un hacha de mano | un hacha}."))
    assert lotes.fusionar(1) == 0


def test_rechaza_token_de_genero_con_otro_sufijo(entorno):
    _rechaza(entorno, _swing("%name% lanza un tajo, furios%o_bro%, a su enemigo con {un hacha de mano | un hacha}."))


def test_rechaza_token_de_genero_sin_pronombre_en_el_ingles(entorno):
    assert lotes.problemas_formales("%name% attacks.", "%name% ataca, furios%o%.", "") != []


def test_pareja_y_vizconde_sustituyen_a_partner_y_viscount():
    def problemas(en, es):
        par = "    {\n        en = %s\n        es = %s\n    }" % (lotes.literal(en), lotes.literal(es))
        return lotes.problemas_formales(en, es, par)

    # Legends 20: "%their% %partner% died" is "su %pareja% murió".
    assert problemas("%their% %partner% died.", "su %pareja% murió.") == []
    assert problemas("A %viscount% of the realm.", "%Un% %vizconde% del reino.") == []
    assert problemas("%their_bro% %partner_bro% left.", "%Pareja_bro% se fue.") == []
    # With the suffix of another character, or with no pronoun in the English,
    # it is rejected.
    assert problemas("%their_bro% %partner_bro% left.", "%pareja% se fue.") == ["sobran tokens ['%pareja%']"]
    assert problemas("%name% left.", "%name% dejó a su %pareja%.") == ["sobran tokens ['%pareja%']"]


def test_acepta_tokens_de_articulo(entorno):
    corpus, editar = entorno
    editar(_swing("%name% lanza un tajo a %art% enemigo, %ese% furios%o%, con {un hacha de mano | un hacha}."))
    assert lotes.fusionar(1) == 0


def test_acepta_repetir_un_token_del_ingles(entorno):
    corpus, editar = entorno
    editar(_swing("%name% lanza un tajo a su enemigo con {un hacha de mano | un hacha}, y %name% sonríe."))
    assert lotes.fusionar(1) == 0


def _mini(cuerpo):
    return 'local pairs = [\n    {\n' + cuerpo + '\n    }\n]\n'


def test_acepta_patron_desde_porcentaje_s():
    orig = lotes.bloques(_mini('        en = "Drive the nomads away from %s."\n        es = ""'))
    nuevo = lotes.entradas_lote(_mini('        mode = "pattern"\n        en = "Drive the nomads away from <town:str>."\n        es = "Expulsa a los nómadas de <town>."'))
    assert lotes.validar(orig, nuevo, set(), [])[0] == []


def test_acepta_pista_convertida_en_capturas_y_texto():
    # Literal text inside a color (Reforged): <o:tag>texto<c:tag>, as the
    # Rosetta guide asks; the text around the hint does not change.
    orig = lotes.bloques(_mini('        en = "<::MSU.Text.colorNegative(This perk cannot be refunded.)>"\n        es = ""'))
    nuevo = lotes.entradas_lote(_mini('        mode = "pattern"\n        en = "<o:tag>This perk cannot be refunded.<c:tag>"\n'
                                      '        es = "<o>Esta ventaja no se puede reembolsar.<c>"'))
    assert lotes.validar(orig, nuevo, set(), [])[0] == []
    orig = lotes.bloques(_mini('        en = "Gain <::MSU.Text.colorizeMultWithText(x)> damage"\n        es = ""'))
    nuevo = lotes.entradas_lote(_mini('        mode = "pattern"\n        en = "Gain <o:tag><v:val> more<c:tag> damage"\n'
                                      '        es = "Ganas <o><v> más<c> de daño"'))
    assert lotes.validar(orig, nuevo, set(), [])[0] == []


def test_acepta_huecos_pegados_en_un_solo_tramo():
    # Two gaps with no text between them (article and name, or %s and an HTML
    # <br>) can become a single stretch: the runtime does not allow two :str in
    # a row or a literal <br> in a pattern.
    casos = [("<name><br>is NOT compatible.", "<x:str>is NOT compatible.", "<x>NO es compatible."),
             ("Will spawn <::getArticle(n)><n> here", "Will spawn an <e:str> here", "Hace aparecer un <e> aquí"),
             ("<name>(<mod.ID>)<br>is NOT", "<name:str>(<id:str>)<br:str>is NOT", "<name>(<id>)<br>NO es")]
    for orig_en, en, es in casos:
        orig = lotes.bloques(_mini('        mode = "pattern"\n        en = "%s"\n        es = ""' % orig_en))
        nuevo = lotes.entradas_lote(_mini('        mode = "pattern"\n        en = "%s"\n        es = "%s"' % (en, es)))
        assert lotes.validar(orig, nuevo, set(), [])[0] == [], en


def test_huecos_pegados_no_abren_otros_cambios():
    orig = lotes.bloques(_mini('        mode = "pattern"\n        en = "<name><br>is NOT compatible."\n        es = ""'))
    for en in ("<x:str>is compatible.", "<x:str>is NOT compatible!", "is NOT compatible."):
        nuevo = lotes.entradas_lote(_mini('        mode = "pattern"\n        en = "%s"\n        es = "x"' % en))
        assert lotes.validar(orig, nuevo, set(), [])[0] != [], en


def test_rechaza_pista_convertida_que_toca_el_texto_de_alrededor():
    orig = lotes.bloques(_mini('        en = "Gain <::MSU.Text.colorizeMultWithText(x)> damage"\n        es = ""'))
    for en in ("Get <o:tag><v:val> more<c:tag> damage", "Gain <o:tag><v:val> more<c:tag> damage!",
               "Gain more damage"):
        nuevo = lotes.entradas_lote(_mini('        mode = "pattern"\n        en = "%s"\n        es = "x"' % en))
        assert lotes.validar(orig, nuevo, set(), [])[0] != [], en


def test_enlace_con_capturas_en_la_clave():
    en = "Ruined [<name:str>|WorldEntity+<id:int>] nearby"
    patron = lambda es: lotes.problemas_formales(en, es, '    {\n        mode = "pattern"\n        en = %s\n        es = %s\n    }'
                                                  % (lotes.literal(en), lotes.literal(es)))
    assert patron("[<name>|WorldEntity+<id>] en ruinas cerca") == []
    assert patron("[<name>|WorldEntity+<otro>] en ruinas cerca") != []


def test_rechaza_patron_desde_porcentaje_s_que_cambia_el_texto():
    orig = lotes.bloques(_mini('        en = "Drive the nomads away from %s."\n        es = ""'))
    nuevo = lotes.entradas_lote(_mini('        mode = "pattern"\n        en = "Drive <who:str> away from <town:str>."\n        es = "Expulsa a <who> de <town>."'))
    assert lotes.validar(orig, nuevo, set(), [])[0] != []


def test_acepta_el_porcentaje_doble_de_format_como_uno():
    # In play, format() leaves "20%" where the code writes "20%%".
    orig = lotes.bloques(_mini('        mode = "pattern"\n        en = "Pay 20%% more to <perk>."\n        es = ""'))
    nuevo = lotes.entradas_lote(_mini('        mode = "pattern"\n        en = "Pay 20% more to <perk:str>."\n        es = "Paga un 20% más a <perk>."'))
    assert lotes.validar(orig, nuevo, set(), [])[0] == []
    orig = lotes.bloques(_mini('        en = "Wages are 20%% higher."\n        es = ""'))
    nuevo = lotes.entradas_lote(_mini('        en = "Wages are 20% higher."\n        es = "La paga es un 20% más alta."'))
    assert lotes.validar(orig, nuevo, set(), [])[0] == []


def test_el_porcentaje_doble_no_abre_otros_cambios():
    orig = lotes.bloques(_mini('        en = "Wages are 20%% higher."\n        es = ""'))
    nuevo = lotes.entradas_lote(_mini('        en = "Wages are 30% higher."\n        es = "La paga es un 30% más alta."'))
    assert lotes.validar(orig, nuevo, set(), [])[0] != []


def test_porcentaje_s_no_confunde_tokens_que_empiezan_por_s():
    orig = lotes.bloques(_mini('        en = "Attack: [color=%skill%]<mhSkill.getName()>[/color]"\n        es = ""'))
    nuevo = lotes.entradas_lote(_mini('        mode = "pattern"\n        en = "Attack: [color=%skill%]<skill:str>[/color]"\n        es = "Ataque: [color=%skill%]<skill>[/color]"'))
    assert lotes.validar(orig, nuevo, set(), [])[0] == []


# --- Batches published for volunteers: traducir/<mod>/NNNN.nut ---

BASE_P = '''local pairs = [
    {
        en = "The axe swings at the foe."
        es = "El hacha golpea al enemigo."
    }
    {
        en = "Already in base"
        es = "Ya en el base"
    }
]
'''

CORPUS_P = '''if (!("Rosetta" in getroottable())) return;

local rosetta = {
    mod = {id = "mod_legends", version = "20.0.9"}
    author = "..."
    lang = "es"
}
local pairs = [
    // FILE: scripts\\items\\a.nut
    // context: a.create.m.Description
    {
        en = "%name% swings the axe at the foe."
        es = ""
    }
    {
        en = "A crude axe"
        es = ""
    }
    {
        // text = this.m.Name + " attacks";
        en = "<this.m.Name> attacks"
        es = ""
    }
    // FILE: scripts\\items\\b.nut
    {
        en = "A crude axe, well worn"
        es = "Un hacha tosca, muy gastada"
    }
    {
        mode = "pattern"
        en = "Range of <range:int> tiles"
        es = ""
    }
]
::Rosetta.add(rosetta, pairs);
'''


@pytest.fixture
def publicados(tmp_path, monkeypatch):
    """A toy repo: legends and stronghold corpora, the base corpus and
    traducir/."""
    legends = tmp_path / "es_pack" / "legends"
    legends.mkdir(parents=True)
    (legends / "fuente.toml").write_bytes(b'etiqueta = "20.0.9"\n')
    base = tmp_path / "base_es.nut"
    base.write_bytes(BASE_P.encode("utf-8"))
    corpus = {m: tmp_path / ("mod_%s_es.nut" % m) for m in ("legends", "stronghold")}
    for c in corpus.values():
        c.write_bytes(CORPUS_P.encode("utf-8"))
    monkeypatch.setattr(lotes, "CORPUS", base)
    monkeypatch.setattr(lotes, "LEGENDS", legends)
    monkeypatch.setattr(lotes, "FUENTE_TOML", legends / "fuente.toml")
    monkeypatch.setattr(lotes, "LOTES", legends / "lotes")
    monkeypatch.setattr(lotes, "CORPUS_LEGENDS", corpus["legends"])
    monkeypatch.setattr(lotes, "GLOSARIO_BASE", legends / "no.tsv")
    monkeypatch.setattr(lotes, "GLOSARIO_LEGENDS", legends / "no.tsv")
    monkeypatch.setattr(lotes, "TRADUCIR", tmp_path / "traducir")
    monkeypatch.setattr(lotes, "corpus_de", lambda mod: corpus[mod])
    monkeypatch.setattr(lotes, "glosario_de", lambda mod: [])
    monkeypatch.setattr(lotes, "ens_base", lambda: {"Already in base"})
    return tmp_path, corpus


def _publica(tmp_path, tamano=60):
    lotes.partir_publicar(tamano)
    return sorted((tmp_path / "traducir" / "legends").glob("*.nut"))


def _rellena(ruta, en, es, crlf=False):
    t = ruta.read_bytes().decode("utf-8")
    viejo = "en = %s\n        es = \"\"" % lotes.literal(en)
    assert t.count(viejo) == 1, en
    t = t.replace(viejo, "en = %s\n        es = %s" % (lotes.literal(en), lotes.literal(es)))
    ruta.write_bytes((t.replace("\n", "\r\n") if crlf else t).encode("utf-8"))


def test_publicar_escribe_lotes_sin_orig_con_cabecera_para_voluntarios(publicados):
    tmp_path, _ = publicados
    rutas = _publica(tmp_path)
    assert [r.name for r in rutas] == ["0001.nut"]
    t = rutas[0].read_text(encoding="utf-8")
    assert lotes.GUIA in t and "// GLOSARIO:" in t
    assert not list((tmp_path / "traducir").rglob("*.orig.nut"))
    ens = [b.en for b in lotes.bloques(t)]
    # The extractor's hint requires turning the pair into a pattern: it is not
    # for a volunteer.
    assert ens == ["%name% swings the axe at the foe.", "A crude axe", "Range of <range:int> tiles"]


def test_publicar_corta_por_tamano_y_no_repite_lo_ya_publicado(publicados):
    tmp_path, _ = publicados
    assert len(_publica(tmp_path, tamano=2)) == 2
    assert len(_publica(tmp_path, tamano=2)) == 2  # nothing new to publish


def test_publicar_salta_lo_que_traducen_los_lotes_internos(publicados):
    tmp_path, _ = publicados
    lotes.LOTES.mkdir()
    interno = lotes.render_lote(1, "20.0.9", [b for b in bloques(CORPUS_P) if b.en == "A crude axe"], [], {})
    (lotes.LOTES / "0001.orig.nut").write_bytes(interno.encode("utf-8"))
    t = _publica(tmp_path)[0].read_text(encoding="utf-8")
    assert "A crude axe" not in [b.en for b in lotes.bloques(t)]


def test_publicar_pone_las_parecidas_de_la_memoria(publicados):
    tmp_path, _ = publicados
    t = _publica(tmp_path)[0].read_text(encoding="utf-8")
    assert '    // parecida: "The axe swings at the foe." = "El hacha golpea al enemigo."' in t
    assert '    // parecida: "A crude axe, well worn" = "Un hacha tosca, muy gastada"' in t
    # The similar pairs go outside the block: they change neither its en nor
    # its es.
    assert [b.es for b in lotes.bloques(t)] == ["", "", ""]


def test_memoria_umbral_maximo_y_recorte():
    largo = "word " * 60
    pares = [("Gain %d bonus to Melee Skill" % i, "Ganas %d de Habilidad cuerpo a cuerpo" % i) for i in range(6)]
    pares += [("Something else entirely", "Otra cosa"), (largo + "end", "fin")]
    m = lotes.Memoria(pares)
    res = m.parecidas("Gain 9 bonus to Melee Skill")
    assert len(res) == 3 and all(en.startswith("Gain") for en, _ in res)
    assert m.parecidas("Nothing like the others at all") == []
    assert len(lotes.recorta(largo)) <= lotes.RECORTE and lotes.recorta(largo).endswith("…")
    assert lotes.recorta("[img]gfx/ui/events/event_52.png[/img]{While pulling") == "{While pulling"


def test_comprobar_acepta_vacios_y_rellenos_validos(publicados, capsys):
    tmp_path, _ = publicados
    ruta = _publica(tmp_path)[0]
    assert lotes.comprobar() == 0
    _rellena(ruta, "A crude axe", "Un hacha tosca")
    _rellena(ruta, "Range of <range:int> tiles", "Alcance de <range> casillas")
    assert lotes.comprobar([ruta]) == 0


def test_comprobar_explica_el_token_perdido_con_fichero_y_linea(publicados, capsys):
    tmp_path, _ = publicados
    ruta = _publica(tmp_path)[0]
    _rellena(ruta, "%name% swings the axe at the foe.", "Golpea al enemigo con el hacha.")
    assert lotes.comprobar([ruta]) == 1
    salida = capsys.readouterr().out
    linea = 1 + ruta.read_text(encoding="utf-8").split("\n").index('        es = "Golpea al enemigo con el hacha."')
    assert "legends/0001.nut:%d: falta %%name%%: cópialo igual que en el inglés" % linea in salida


def test_comprobar_rechaza_el_en_cambiado(publicados, capsys):
    tmp_path, _ = publicados
    ruta = _publica(tmp_path)[0]
    t = ruta.read_text(encoding="utf-8").replace('en = "A crude axe"\n        es = ""', 'en = "A crude ax"\n        es = "Un hacha"')
    ruta.write_bytes(t.encode("utf-8"))
    assert lotes.comprobar([ruta]) == 1
    assert "no cambies la línea en" in capsys.readouterr().out


def test_comprobar_rechaza_lo_traducido_con_otro_es(publicados, capsys):
    tmp_path, corpus = publicados
    ruta = _publica(tmp_path)[0]
    c = corpus["legends"]
    c.write_bytes(c.read_bytes().replace(b'en = "A crude axe"\n        es = ""', b'en = "A crude axe"\n        es = "Hacha basta"'))
    assert lotes.comprobar([ruta]) == 0  # empty in the batch: valid
    _rellena(ruta, "A crude axe", "Un hacha tosca")
    assert lotes.comprobar([ruta]) == 1
    assert "ya está traducido" in capsys.readouterr().out
    t = ruta.read_text(encoding="utf-8").replace('es = "Un hacha tosca"', 'es = "Hacha basta"')
    ruta.write_bytes(t.encode("utf-8"))
    assert lotes.comprobar([ruta]) == 0  # the same es as the corpus: already merged


def test_comprobar_acepta_crlf_del_editor_web(publicados):
    tmp_path, _ = publicados
    ruta = _publica(tmp_path)[0]
    _rellena(ruta, "A crude axe", "Un hacha tosca", crlf=True)
    assert b"\r\n" in ruta.read_bytes()
    assert lotes.comprobar([ruta]) == 0


def test_comprobar_rechaza_un_par_vuelto_comentario_y_un_mode_nuevo(publicados, capsys):
    tmp_path, _ = publicados
    ruta = _publica(tmp_path)[0]
    t = ruta.read_text(encoding="utf-8")
    ruta.write_bytes(t.replace('    {\n        en = "A crude axe"\n        es = ""\n    }', '    // en = "A crude axe"').encode("utf-8"))
    assert lotes.comprobar([ruta]) == 1
    ruta.write_bytes(t.replace('        en = "A crude axe"\n        es = ""',
                               '        mode = "pattern"\n        en = "A crude axe"\n        es = "Un hacha"').encode("utf-8"))
    assert lotes.comprobar([ruta]) == 1
    salida = capsys.readouterr().out
    assert "comentario" in salida and "mode" in salida


def test_comprobar_toma_el_mod_de_la_carpeta(publicados, capsys):
    tmp_path, corpus = publicados
    ruta = _publica(tmp_path)[0]
    otra = tmp_path / "traducir" / "stronghold" / "0001.nut"
    otra.parent.mkdir()
    otra.write_bytes(ruta.read_bytes())
    c = corpus["stronghold"]
    c.write_bytes(c.read_bytes().replace(b'en = "A crude axe"\n        es = ""', b'en = "A crude axe"\n        es = "Hacha basta"'))
    _rellena(otra, "A crude axe", "Un hacha tosca")
    _rellena(ruta, "A crude axe", "Un hacha tosca")
    assert lotes.comprobar([ruta]) == 0
    assert lotes.comprobar() == 1
    assert "stronghold/0001.nut" in capsys.readouterr().out


def test_comprobar_carga_el_base_una_vez_y_cada_corpus_una_vez_por_mod(publicados, monkeypatch):
    tmp_path, _ = publicados
    rutas = _publica(tmp_path, tamano=1)
    assert len(rutas) == 3
    cargas = []
    monkeypatch.setattr(lotes, "ens_base", lambda: cargas.append("base") or {"Already in base"})
    leer = lotes.corpus_de
    monkeypatch.setattr(lotes, "corpus_de", lambda mod: cargas.append(mod) or leer(mod))
    assert lotes.comprobar() == 0
    assert cargas == ["base", "legends"]


def test_comprobar_sin_fusionar_falla_con_aportes_fuera_del_corpus(publicados):
    tmp_path, _ = publicados
    ruta = _publica(tmp_path)[0]
    assert lotes.comprobar(sin_fusionar=True) == 0
    _rellena(ruta, "A crude axe", "Un hacha tosca")
    assert lotes.comprobar(sin_fusionar=True) == 1
    assert lotes.fusionar_publicados() == 0
    assert lotes.comprobar(sin_fusionar=True) == 0


def test_fusionar_publicados_lleva_al_corpus_y_vacia_el_lote(publicados):
    tmp_path, corpus = publicados
    ruta = _publica(tmp_path)[0]
    _rellena(ruta, "A crude axe", "Un hacha tosca", crlf=True)
    assert lotes.fusionar_publicados() == 0
    c = corpus["legends"].read_bytes()
    assert b'en = "A crude axe"\n        es = "Un hacha tosca"' in c and b"\r" not in c
    t = ruta.read_text(encoding="utf-8")
    assert [b.en for b in lotes.bloques(t)] == ["%name% swings the axe at the foe.", "Range of <range:int> tiles"]
    assert "// parecida:" in t and lotes.GUIA in t
    _rellena(ruta, "%name% swings the axe at the foe.", "%name% golpea al enemigo con el hacha.")
    _rellena(ruta, "Range of <range:int> tiles", "Alcance de <range> casillas")
    assert lotes.fusionar_publicados() == 0
    assert not ruta.exists()
    assert len(lotes.bloques(corpus["legends"].read_text(encoding="utf-8"))) == 5


def test_fusionar_publicados_no_toca_nada_si_el_lote_falla(publicados):
    tmp_path, corpus = publicados
    ruta = _publica(tmp_path)[0]
    _rellena(ruta, "A crude axe", "Un hacha tosca")
    _rellena(ruta, "%name% swings the axe at the foe.", "Golpea con el hacha.")
    antes_lote, antes_corpus = ruta.read_bytes(), corpus["legends"].read_bytes()
    assert lotes.fusionar_publicados() == 1
    assert ruta.read_bytes() == antes_lote and corpus["legends"].read_bytes() == antes_corpus
