"""Quality checks of the corpus. This script only warns; build_dist.py --estricto
fails if a count goes above its baseline.

Usage:
    PYTHONUTF8=1 uv run python es_pack/tools/checks.py

Each check corresponds to a family of defects that really did appear in this
project and was detected by hand. The idea is that a regression of one of these
does not go unnoticed again:

  IMG        the [img] of the English and that of the Spanish do not match, which
             in practice proved that text blocks were swapped between events.
  DUP_ES     the same translation in unrelated English entries, the signature of
             the spurious filler left by the bootstrap alignment.
  DUP_VECINO two different and nearby English entries of the SAME table with an
             identical translation, the signature of a shift in name tables: an
             entry gets the value of its neighbor. DUP_ES does not see it because
             it only looks at translations of more than 15 characters, and table
             names are almost always shorter. That is how Lindwurms called
             "Trols" and Goblin tracks called "Orcos" turned up. It is a warning
             to look at, not a proven defect: the ones left are legitimate
             convergences, two English forms that give a single one in Spanish
             ("An " and "A " both give "Un ", 'Desert' and 'of the Desert' both
             give "del desierto"), or pairs where the English repeats itself with
             a typo. The count does not go down to zero, and it must not: taking
             it to zero would mean inventing differences Spanish does not have.
  VARIANTES  the {a|b|c} block of the Spanish does not have the same structure as
             the English one. The game picks a branch at random, so losing one
             leaves branches unreachable or puts the choice out of place. It
             compares ENGLISH against SPANISH, not the internal balance of the
             Spanish: the game itself has texts with unpaired braces (21 of the
             23 cases that looked broken were already so in English).
             The remaining warnings are 6 and none is debt: 4 ADD a branch,
             gone over one by one and legitimate (the translators put in variety
             of their own, and even a nod to The Witcher in the Dragonslayer's
             son); and 2 have the same branches with the braces distributed in
             another way, which in practice changes nothing because a brace with
             no separator inside returns its content as is. There were 22, and
             not all harmless: after 1.0.0 a player saw a loose [color] in the
             contract to find a location, which had lost its inner braces, and
             two other similar cases were in this pile. Since then ETIQUETAS
             looks at what the brace count does not see.
             There was a third pile, 37 texts that LOST a branch, the ones
             ramas_perdidas.py lists. It is closed: the 54 branches were
             recovered and the count of that pile is 0. If one shows up again, it
             is a regression, not pending work.
  TOKENS     the Spanish deforms a %token% or uses one that the English of the
             same text never mentions. The game replaces them on the fly, so a
             deformed one is shown raw to the player, and one the event does not
             define has nothing to be filled with. Nobody was watching this, and
             an accent mark sweep of mine left %región% instead of %region% 20
             times. An extra token that the English DOES use in another branch is
             safe, and sometimes it is the Spanish correcting the English: in
             event_162 the original writes "you meet with employer", without the
             percent signs, and the Spanish correctly writes %employer%.
  RECORTE    tokens are missing and yet the branches match, which is the signature
             of a branch translated as a summary: the Spanish skips a sentence or
             a whole scene and takes its %SPEECH_ON% with it. It was split from
             TOKENS because it is not repaired by touching a marker, but by
             translating what is missing. When branches are missing too, the
             warning is not issued: VARIANTES already counts that and it would be
             the same debt counted twice.
  PUNTUACION closing mark without its opening one (? without ¿, ! without ¡).
  TILDES     word without an accent mark that the rest of the corpus writes with
             one, with a list of protected homographs to avoid false positives.
             The general rule is one of rarity (it only warns if the form without
             the accent is marginal compared with the accented one), and that is
             why it let through the ones that repeat: "barbaro" appeared 7 times
             against 71 of "bárbaro". The forms whose version without the accent
             is NOT a word in Spanish are kept apart, in SIEMPRE_CON_TILDE, and
             are reported without going through that filter.
  REGISTRO   forms outside the agreed policy ("usted" in the interface, voseo,
             slang from Spain). A character's "usted" towards the captain is an
             editorial decision and is NOT reported.
             This used to say that the narrative "vosotros" (the plural "you" of
             Spain) was also an editorial decision, and it was false: there were
             40 "vosotros" forms and in 15 of the 25 files they lived alongside
             their equivalent in "ustedes", to the point that the same commander
             shouted "¡CARGAD!" and ordered "carguen" in the same event. A device
             does not contradict itself within one line of dialogue; it was the
             bias of whoever translated that round.
             And it went on to say that they were all converted and so there was
             no need to watch it, and that was false too: TWELVE were still alive
             until 1 Sep 2026 ("¡Asaltad el fuerte!", "¿Sois cazadores de
             bestias?", "Guardad todo"), and nobody saw them because this check
             only looked at voseo and slang. Assuming that a normalization was
             complete, without a detector to back it up, is exactly how twelve get
             lost. Now it is watched in three ways: conjugated forms, the clitic
             "os", and the imperative in -ad/-ed/-id validated against the
             infinitive in the corpus itself, which is what avoids flagging
             "ciudad" or "juventud". Tested in both directions: it catches the
             fourteen test forms and gives no false positives.
             After 1.0.0 twelve more appeared that none of the ways saw, with the
             clitic attached ("Decidles", "Degolladlos", "Dadle"): now the
             imperative is also searched for with a clitic, validated by the
             participle too ("degollado"), and never in front of a %token%, which
             is a participle with a gender mark.
  CONTROL    control or invisible character inside a translation. It came out of
             the QA of 31 Aug: a string had two vertical tabs (U+000B) where the
             English had no break at all, and they could not be seen when reading
             and nobody caught them. Worse still, Python's splitlines() treats
             them as a line end, so they split the line in two and the sweeps
             written with that function stopped seeing the whole pair without any
             warning. The non-breaking space, the zero-width ones and the byte
             order mark are also watched, for the same reason: they cannot be
             seen. The count has to be 0.
  ANCHO      translation that does not fit in a fixed-size box. It came from a
             player after 1.0.0: the oath buttons were cut off on both sides,
             because the Spanish had lost the English line break and event buttons
             do not wrap (white-space: nowrap), and some origin descriptions ran
             off the bottom of their column, which has no scrollbar. It is
             measured with the real width of the game's font (ANCHO_CAR), with a
             margin calibrated in play for how much the game widens the letters
             and for the icon of the buttons (see BOTON_REM and ORIGEN_REM). It
             looks at two classes that can be recognized unambiguously in the
             corpus: the ambition and oath buttons (*_ambition.nut files, the only
             text with a single line break) and the origin descriptions
             (*_scenario.nut, the ones that start with [p=c][img]). The normal
             event and contract options have the same budget per line, but the
             corpus does not tell them apart from other texts without the game
             code at hand: if BB_HERRAMIENTAS points to the decompiled tree
             (comparer/original_current), they are taken from there (the Text of
             each option) and measured too, with the widest branch of each brace.
             Without the tree, that part is skipped. The count has to be 0.
  ETIQUETAS  some branch of the Spanish leaves a tag without its partner, or closes
             it before opening it, where no branch of the English does: [color]
             (also the one the game writes for %SPEECH_ON% and %SPEECH_OFF%),
             [b], [i] and [u]; or its braces do not match where the English ones
             do. On screen it shows as a loose tag. It came from a player after
             1.0.0: the introduction of the contract to find a location ended in
             [color]. The Spanish had lost the braces of a nested block of
             branches and VARIANTES took it as harmless, because it counted braces
             and not what each branch opens and closes. All the branches are
             evaluated, with nesting, and the order within each one. The count has
             to be 0.
  COMILLAS   quotation in straight quotes, single or double. The pack's rule
             (CONTRIBUTING, "Estilo") is «» and, inside a quotation, “” and then
             ‘’. It looks for the complete pair, a quote that opens after a space
             or an opening mark and another like it that closes before a space or
             punctuation, so the apostrophe of a name (Barad' Dur) or of an
             elision (pa') does not count. The count has to be 0.
  ORTOGRAFIA what the academic spelling rules of 2010 write differently:
             monosyllables with an accent mark ("rió", "crió", "guión",
             "truhán"); a prefix with a hyphen ("ex-asesino") or separated from a
             single-word base ("ex mendigo" followed by punctuation or by a
             grammatical word; "ex prisionero de guerra" is correct and does not
             go off); and the period before the closing quote, which goes after it
             («…».). And the rest of the CONTRIBUTING rules: dashes, a hyphen used
             for an aside between lowercase words ("tu - aparente - reputación"),
             a four-figure thousand with a period ("2.000") and an office with a
             capital in running text ("el Visir", "the Vizier"). The count has to
             be 0.

Output: count per check and a few examples. Exit code always 0.
"""
import re
import sys
import unicodedata
from collections import Counter, defaultdict
from pathlib import Path

REPO = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(REPO / "es_pack" / "tools"))
from build_dist import CORPUS, get_field, load_blocks  # noqa: E402

EJEMPLOS = 4

IMG_RE = re.compile(r"\[img\]([^\[]+)\[/img\]")
CITA_RECTA_RE = re.compile(r"""(?:^|(?<=[\s(¡¿{|]))(['"])[^\s'"][^'"\n]{0,400}?(?<=\S)\1(?=$|[\s.,;:!?)}|…])""")
# ORTOGRAFIA: see the header. \b already understands accented vowels in str.
MONOSILABO_TILDE_RE = re.compile(
    r"\b(?:rió|crió|frió|lió|guió|fió|pió|guión|truhán|huí|fié|lié|rié|crié|guié)\b", re.I)
PREFIJO_GUION_RE = re.compile(
    r"\b(?:ex|anti|pre|post|mini|super|vice|semi|sub|ultra|archi|hiper|mega|pseudo|seudo)-"
    r"[a-záéíóúüñ]", re.I)
EX_SUELTO_RE = re.compile(
    r"\bex [a-záéíóúüñ]+(?=$|[\s]*[,.;:!?»)]|\s+(?:y|e|o|u|que|se|le|les|lo|la|como|en|a|al|"
    r"con|por|no|ni|sin|es|era|fue)\b)", re.I)
PUNTO_COMILLA_RE = re.compile(r"(?<![.…])\.[»”’]")
# No dashes in the corpus (the pack's style rule): asides use commas or
# parentheses, and a hyphen between spaces with lowercase on both sides is an
# aside. Ranges (15 - 40) and labels ("Obituario - Mostrar ventajas", "Obituary -
# Show perks") have a figure or a capital and do not go off.
RAYA_RE = re.compile("[\u2014\u2013]")
GUION_INCISO_RE = re.compile(r"[a-záéíóúüñ,!?] - [a-záéíóúüñ¡¿(]")
# Four figures without a separator ("2000"); those of five or more keep the
# period.
MILLAR_RE = re.compile(r"(?<![\d.,])[1-9]\.\d{3}(?![\d.,]\d)")
# Office with a capital after a word, in a text that is not a name (item names,
# like "La Capa del Emperador", "The Emperor's Cape", are short).
CARGO_MAYUSCULA_RE = re.compile(r"(?<=[a-záéíóúüñ] )(?:Visir|Visires|Emperador|Emperatriz|Burgomaestre)\b")
# The game replaces the %token% ones on the fly and they have to match the
# English ones literally. If the Spanish loses one, that part of the text is left
# unfilled; if it deforms it, the player sees the raw marker.
TOKEN_RE = re.compile(r"%[A-Za-z_][A-Za-z0-9_]*%")
COLOR_VALOR_RE = re.compile(r"^%(?:positive|negative)%$")
# A deformed token no longer fits the pattern above, so without this it would
# only show as "the good one is missing" and nobody would know there is a broken
# one next to it. It requires an ASCII letter at the start so that it is not
# confused with a percentage in the text.
TOKEN_ROTO_RE = re.compile(r"%[A-Za-z_][A-Za-z0-9_ÁÉÍÓÚÜÑáéíóúüñ]*%")
# Blocks of variants {a|b|c}: the game picks a branch at random. If the Spanish
# has fewer branches than the English, the choice can land on the wrong one. The
# corpus encodes the braces as \x7b and \x7d, so both forms are counted.
ABRE_RE = re.compile(r"\{|\\x7b")
CIERRA_RE = re.compile(r"\}|\\x7d")
WORD_RE = re.compile(r"[A-Za-zÁÉÍÓÚÜÑáéíóúüñ]{4,}")
VOSEO_RE = re.compile(r"\b(?:tenés|podés|querés|sabés|vení|mirá|dejá|regresás)\b", re.I)
JERGA_RE = re.compile(r"\b(?:molón|molona|chaval|guay|flipar|mola)\b", re.I)
# "vale" ("okay") only counts as slang if it is an interjection: at the start or
# between pauses
VALE_INTERJ_RE = re.compile(r'(?:^|[.!?¡¿"\n]\s*)¿?[Vv]ale[.,!?]')
# Stray control characters inside the text. The corpus should only have the tab
# (\t), which does appear in some literal of the game; any other is corruption.
# That is how the pair of vertical tabs of 31 Aug was found, which the English
# did not have and which splitlines() split in two, hiding the defect from the
# sweeps that used that function.
CONTROL_RE = re.compile("[\\x00-\\x08\\x0b-\\x1f\\x7f\\u0085\\u00a0\\u200b\\u2028\\u2029\\ufeff]")

# Nobody was checking "vosotros": it was taken as removed in the register
# normalization and twelve stayed alive until 1 Sep 2026 ("¡Asaltad el fuerte!",
# "¿Sois cazadores de bestias?"). The detector comes from the analysis of 3.0.5
# and has three ways: conjugated forms, the clitic "os", and the imperative in
# -ad/-ed/-id validated against the infinitive in the corpus itself, which is
# what avoids false positives. Without that validation, "ciudad" or "juventud"
# would give a warning.
VOS_FORMAS_RE = re.compile(
    r"\b(vosotros|vosotras|vuestr[oa]s?|habéis|tenéis|podéis|queréis|debéis|sabéis|"
    r"veréis|seréis|haréis|iréis|estáis|sois|vais|decís|venís|hacéis|dais|"
    r"[a-záéíóúñ]{3,}(?:áis|éis))\b", re.I)
# "seis" and its compounds end in -éis without being verbs.
SEIS_RE = re.compile(r"\b(?:seis|dieciséis|dieciseis|veintiséis|veintiseis)\b", re.I)
OS_CLITICO_RE = re.compile(
    r"(?:^|[\s¡¿\"])os\s+(?:he|ha|han|voy|doy|dar|dig|digo|lo|la|los|las|"
    r"le|les|pag|dej|llev|ofrez|espera|juro|prometo|advierto|aseguro|"
    r"ruego|pido|suplico|maldig|mat|vais|dais)", re.I)
# Without `%` after it: "plantad%o_x%" is a participle with a gender token
# (Legends).
IMPERATIVO_VOS_RE = re.compile(r"\b([a-záéíóúñ]{5,}(?:ad|ed|id))\b(?!%)", re.I)
# The same imperative with a clitic attached ("Decidles", "Degolladlos",
# "Barrédlos"): the previous one does not see it because the word does not end in
# -d. The root is validated the same way, against the infinitive of the corpus.
IMPERATIVO_CLITICO_RE = re.compile(
    r"\b([a-záéíóúñ]+?(?:ad|ed|id|ád|éd|íd))(?:me|te|le|les|lo|la|los|las|nos|se)"
    r"(?:lo|la|los|las)?\b(?!%)", re.I)
# Nouns in -ad/-ud/-id that are not imperatives of anything. The validation
# against the infinitive already filters out almost everything; this covers the
# ones that happen to coincide with a verb of the corpus.
NO_ES_VERBO = set("""ciudad verdad edad mitad libertad voluntad amistad piedad crueldad
maldad bondad lealtad dificultad cantidad calidad oscuridad humanidad realidad
enfermedad necesidad propiedad sociedad autoridad seguridad habilidad capacidad
mortalidad eternidad divinidad santidad brutalidad hostilidad casualidad curiosidad
felicidad gravedad humedad novedad obscuridad salud juventud virtud actitud gratitud
multitud quietud red sed pared merced usted huesped cesped vid ardid id lid sud sur
soledad tempestad majestad heredad deidad unidad utilidad vanidad ansiedad atrocidad
barbaridad castidad claridad comunidad densidad dignidad diversidad entidad facilidad
fertilidad fidelidad generosidad identidad inmortalidad inmensidad intensidad intimidad
localidad moralidad mortandad oportunidad personalidad posibilidad prioridad profundidad
prosperidad pubertad responsabilidad rivalidad sanidad sensibilidad simplicidad
sinceridad solemnidad suciedad superioridad tenacidad totalidad tranquilidad vecindad
velocidad vitalidad abad cavidad impunidad beldad hospitalidad ferocidad agilidad
enemistad orfandad continuidad debilidad david madrid""".split())


# Forms whose version without the accent mark is NOT a word in Spanish. They are
# ALWAYS reported, without going through the rarity filter below. That filter let
# them through when the bad form repeats: "barbaro" appeared 7 times against 71
# of "bárbaro", so it did not get to be marginal and was not reported. They all
# turned up when reviewing world_location_names by hand. The list grows when
# another one appears.
SIEMPRE_CON_TILDE = {
    "cabana": "cabaña", "cabanas": "cabañas",
    "vegetacion": "vegetación",
    "monticulo": "montículo", "monticulos": "montículos",
    "barbaro": "bárbaro", "barbaros": "bárbaros",
    "barbara": "bárbara", "barbaras": "bárbaras",
    "reunion": "reunión",
    "nomada": "nómada", "nomadas": "nómadas",
    "conclave": "cónclave",
    # second round, from the sweep of the whole corpus
    #
    # "regiones" and "visiones" do NOT have an accent mark: the plural of región
    # and visión loses it because the stressed syllable changes. They do not go
    # in this list.
    "region": "región",
    "algun": "algún",
    "golem": "gólem", "golems": "gólems",
    "estupido": "estúpido", "estupidos": "estúpidos",
    "estupida": "estúpida", "estupidas": "estúpidas",
    "rios": "ríos",
    "crias": "crías",
    "jabali": "jabalí", "jabalies": "jabalíes",
    "rapida": "rápida", "rapidas": "rápidas",
    "rapido": "rápido", "rapidos": "rápidos",
    "alquitran": "alquitrán",
    "sequia": "sequía",
    "union": "unión",
    "arrastrandose": "arrastrándose",
    "escandalo": "escándalo",
    "lideres": "líderes",
    "leido": "leído", "leida": "leída",
    "totem": "tótem",
    "imbecil": "imbécil",
    "vision": "visión",
    "dragon": "dragón",
    "caido": "caído", "caida": "caída",
    "paramo": "páramo",
    "subterraneo": "subterráneo", "subterraneos": "subterráneos",
    "subterranea": "subterránea", "subterraneas": "subterráneas",
    # third round, from the sweep of EXTRA accent marks. Looking for superfluous
    # accents turned up seven "Tumulos" in the table of place names against a
    # single correctly written "Túmulos". The rarity rule did not reach that far:
    # it checks whether the plain form is marginal compared with the accented
    # one, and here the marginal one was the good one.
    "tumulo": "túmulo", "tumulos": "túmulos",
}

# Homographs: the form without the accent mark also exists and is correct.
PROTEGIDAS = {"asesino", "disparo", "perdida", "perdidas", "ultimo", "publico",
              "practico", "critico", "domino", "acabo", "celebro", "continuo",
              "deposito", "estimulo", "habito", "limite", "termino", "titulo",
              # first person of the present, which in a character's mouth is as
              # common as the third person of the preterite: "gano arriesgando",
              # "no compro esa tonteria", "el grupo con el que viajo"
              "gano", "hablo", "trabajo", "pago", "espero", "camino",
              "compro", "dejo", "viajo", "quemo",
              # adjectives that coincide with an accented verb form
              "sabia", "sabias", "continua", "continuas",
              # "canon" is a word, and it also holds up a joke: the thief asks
              # that his execution "no sea canon" ("not be canon") and is cut off
              # while he explains it: "Eso es «cañón» escrito con una-" ("That is
              # 'cannon' spelled with one-")
              "canon",
              # preterites of reír and criar, without an accent mark since 2010;
              # they are not "río" ("river")
              "rio", "crio"}

# The subordinate clause gives the subjunctive away. "dondequiera que los
# encontraran" is correct without the accent; "los encontraran maniana" would be
# future and would need it. Without this, eighteen of the twenty TILDES warnings
# were subjunctives and imperfects written perfectly well, and the two real
# defects were buried. The price: a badly written future right after "que" is no
# longer reported.
SUBORDINANTE_RE = re.compile(
    r"\b(?:que|si|cuando|aunque|ojal[áa]|quien|donde|dondequiera|mientras|"
    r"hasta|antes|despu[ée]s|para)\b[^.;:!?]{0,40}$", re.I)
SUBJUNTIVO_RE = re.compile(
    r"(?:ara|aras|aran|era|eras|eran|iera|ieras|ieran|ase|ases|asen|"
    r"iese|ieses|iesen|e|es|en)$", re.I)


def sin_tildes(palabra):
    return "".join(c for c in unicodedata.normalize("NFD", palabra.lower())
                   if unicodedata.category(c) != "Mn")


MARCADOR_RE = re.compile(r"<[^<>]*>|%[^%\s]*%|\[[^\[\]]*\]")


def sin_marcadores(texto):
    """Removes the game markers before looking at words.

    The inside of `<captura>`, `%token%` and `[color=...]` is not prose: it is
    syntax that has to match the English literally. If the accent check looks at
    it, it ends up asking for an accent on the name of a capture, and doing as it
    says breaks the pair and sends it to quarantine. It has already happened
    twice with the same capture, `<vision>`.
    """
    return MARCADOR_RE.sub(" ", texto)


def plegar_acentos(texto):
    """Removes accent marks, diaereses and the tilde of the ñ, keeping the case.

    It is used to COMPARE translations. Two entries of the same table that only
    differ in an accent mark are not two different translations: they are the
    same one with a typo in one of the two. Comparing this way they show up
    without having to fix the accent first, which is how "Campamento nómada"
    turned up repeated in Nomad Camp and Nomad Encampment.

    The case IS kept on purpose: we use it to tell apart the capitalized variants
    that the game keeps separate ("the Hound" versus "The Hound").
    """
    return "".join(c for c in unicodedata.normalize("NFD", texto)
                   if unicodedata.category(c) != "Mn")


def pares(corpus=CORPUS):
    for bloque in load_blocks(corpus):
        en, es = get_field(bloque, "en"), get_field(bloque, "es")
        if en and es:
            yield en, es


FILE_RE = re.compile(r"^\s*// FILE: (.+)$")
EN_RE = re.compile(r'^en = "(.*)"$')
ES_RE = re.compile(r'^es = "(.*)"$')
# Two entries of the same table farther apart than this are no longer neighbors:
# that they share a translation stops being suspicious and becomes normal
# synonymy.
VENTANA_VECINO = 40


def entradas_en_orden(corpus=CORPUS):
    """(file, position, en, es) in the order in which they live in the corpus.

    The order and the file are needed, and load_blocks does not keep them: the
    `// FILE:` comments live between blocks, not inside them.
    """
    lineas = Path(corpus).read_text(encoding="utf-8").split("\n")
    fichero, pos = "?", 0
    for i, linea in enumerate(lineas):
        m = FILE_RE.match(linea)
        if m:
            fichero, pos = m.group(1).strip().replace("\\", "/").split("/")[-1], 0
            continue
        m_en = EN_RE.match(linea.strip())
        if not m_en or i + 1 >= len(lineas):
            continue
        m_es = ES_RE.match(lineas[i + 1].strip())
        if m_es:
            yield fichero, pos, m_en.group(1), m_es.group(1)
            pos += 1


def dup_vecino(corpus=CORPUS):
    """Two DIFFERENT and nearby English entries of the same table with an
    identical translation.

    It is the signature of a shift in name tables: an entry gets the value of its
    neighbor and both end up saying the same. DUP_ES does not see it because it
    only looks at translations of more than 15 characters, and table names are
    almost always shorter ("Trols", "Orcos", "Piqueros").
    """
    por_fichero = defaultdict(lambda: defaultdict(list))
    for fichero, pos, en, es in entradas_en_orden(corpus):
        if es:
            # grouped by the form without accents: if two entries only differ in
            # an accent mark, the duplicate is there all the same
            por_fichero[fichero][plegar_acentos(es)].append((pos, en, es))

    avisos = []
    for fichero, por_es in sorted(por_fichero.items()):
        for _, apariciones in sorted(por_es.items()):
            if len(apariciones) < 2:
                continue
            apariciones.sort()
            for (p1, en1, es1), (p2, en2, es2) in zip(apariciones, apariciones[1:]):
                if en1 == en2 or p2 - p1 > VENTANA_VECINO:
                    continue
                if es1 == es2:
                    avisos.append('%s: %r y %r comparten "%s"'
                                  % (fichero, en1, en2, es1))
                else:
                    avisos.append('%s: %r dice "%s" y %r dice "%s"; solo difieren '
                                  "en acentos" % (fichero, en1, es1, en2, es2))
    return avisos


# Advance of each character in thousandths of an em, taken from the font the game
# uses to paint buttons and descriptions
# (gfx/fonts/free_universal/FreeUniversal-Regular-edited.ttf, ui/fonts.css). What
# is not here measures the same as an "n".
ANCHO_CAR = {}
for _w, _cs in {
    229: "ilí", 254: "’", 261: "IÍ", 275: ",.:;", 286: "j", 300: " ", 319: "-",
    329: "f", 345: "|", 350: "t", 359: "()", 362: "r", 368: "!'¡", 396: "/[\\]",
    436: "“”", 451: '"', 468: "z", 487: "{}", 498: "k", 500: "_–", 503: "s",
    517: "?¿", 521: "c", 529: "L", 534: "vy", 547: "x", 552: "aàá", 557: "eé",
    559: "0123456789", 568: "J", 569: "F", 572: "huúü", 573: "nñ", 590: "bg",
    591: "d", 592: "oó", 599: "pq", 606: "EÉ", 612: "T", 615: "Z", 622: "P",
    629: "R", 653: "V", 656: "*", 661: "S", 664: "K", 665: "Y", 673: "B",
    680: "C", 703: "X", 709: "H", 720: "D", 723: "NÑ", 736: "UÚ", 745: "#",
    750: "AÁ", 761: "G", 766: "&", 773: "OÓ", 784: "Q", 813: "w", 896: "m",
    897: "M", 928: "%", 972: "W", 1000: "+<=>@—",
}.items():
    for _c in _cs:
        ANCHO_CAR[_c] = _w / 1000
# Event buttons: 1.8 rem in a label of about 77 rem. The longest English one of
# the class uses 71.6 (discover unique locations, line 1), but the text is
# centered and the ambition icon is on the left (22 px wide, starting at 1 rem):
# in play, a line of 71.1 ended up right against it. 67.5 leaves a little more
# than 1.5 rem of air on each side of the icon.
BOTON_REM, BOTON_FUENTE = 67.5, 1.8
# Origin description: the column measures 41 rem at 1.6 rem, but the game paints
# the letters somewhat wider than their advances (the rounding of the hinting to
# pixels), and the first measurement, at 41 rem and 13 lines, left four origins
# running off the bottom in play. Calibrated against that test: at 39 rem the
# ones that ran off, or ended up flush, were exactly the four with 14 lines
# (manhunters, oathtakers, deserters, beast hunters), and those with 13 or fewer
# fit.
ORIGEN_REM, ORIGEN_FUENTE, ORIGEN_RENGLONES = 39.0, 1.6, 13
_MARCADO_RE = re.compile(r"\[img\][^\[]*\[/img\]|\[/?[a-z]+(?:=[^\]]*)?\]")


def ancho_rem(texto, fuente):
    """Width in rem at which the game paints the text on one line. A %token%
    counts as a short name, the same in both languages."""
    texto = TOKEN_RE.sub("Hans", _MARCADO_RE.sub("", texto))
    return sum(ANCHO_CAR.get(c, 0.573) for c in texto) * fuente


def renglones(texto, ancho, fuente):
    """Lines the text takes up with word wrapping in a column."""
    n = 0
    for parrafo in _MARCADO_RE.sub("", texto).split("\n"):
        n += 1
        linea = ""
        for palabra in parrafo.split(" "):
            prueba = linea + " " + palabra if linea else palabra
            if linea and ancho_rem(prueba, fuente) > ancho:
                n += 1
                linea = palabra
            else:
                linea = prueba
    return n


def _crudo(s):
    return (s.replace("\\n", "\n").replace("\\x22", '"').replace('\\"', '"')
             .replace("\\x7b", "{").replace("\\x7d", "}"))


def ancho_recuadros(corpus=CORPUS):
    """Translations that do not fit in their fixed box (see ANCHO above)."""
    avisos = []
    for fichero, _pos, en, es in entradas_en_orden(corpus):
        en, es = _crudo(en), _crudo(es)
        if (fichero.endswith("_ambition.nut") and en.count("\n") == 1
                and "[img]" not in en and "<" not in en):
            lineas = es.split("\n")
            peor = max(ancho_rem(l, BOTON_FUENTE) for l in lineas)
            if peor > BOTON_REM or len(lineas) > 2:
                avisos.append("%s: botón de %d líneas, la más ancha %.1f rem (máximo %s, 2 líneas): %s"
                              % (fichero, len(lineas), peor, BOTON_REM, es[:50]))
        elif fichero.endswith("_scenario.nut") and en.startswith("[p=c][img]"):
            n = renglones(es, ORIGEN_REM, ORIGEN_FUENTE)
            if n > ORIGEN_RENGLONES:
                avisos.append("%s: la descripción ocupa %d renglones (máximo %d)"
                              % (fichero, n, ORIGEN_RENGLONES))
    return avisos


# An event or contract option is a table that starts with its Text.
_OPCION_RE = re.compile(r'\{\s*Text = "((?:[^"\\]|\\.)*)"')
_LLAVE_RE = re.compile(r"\{([^{}]*)\}")


def textos_de_opciones(arbol):
    """The Text of the options in events/ and contracts/ of the decompiled tree."""
    textos = set()
    for sub in ("events", "contracts"):
        for f in (arbol / sub).rglob("*.nut"):
            textos.update(_crudo(m.group(1)) for m in
                          _OPCION_RE.finditer(f.read_text(encoding="utf-8", errors="replace")))
    return textos


def linea_mas_ancha(texto):
    """Width on a button of the widest line, keeping the widest branch of each {a
    | b} (the inner braces first)."""
    while _LLAVE_RE.search(texto):
        texto = _LLAVE_RE.sub(lambda m: max(m.group(1).split("|"),
                                            key=lambda r: ancho_rem(r.strip(), BOTON_FUENTE)).strip(), texto)
    return max(ancho_rem(l, BOTON_FUENTE) for l in texto.split("\n"))


def ancho_opciones(arbol, corpus=CORPUS):
    """Event options whose Spanish does not fit on the button and whose English
    does."""
    textos = textos_de_opciones(arbol)
    avisos = []
    for fichero, _pos, en, es in entradas_en_orden(corpus):
        en, es = _crudo(en), _crudo(es)
        if en not in textos or "<" in en:
            continue
        a_en, a_es = linea_mas_ancha(en), linea_mas_ancha(es)
        if a_es > BOTON_REM >= a_en:
            avisos.append("%s: opción de %.1f rem (máximo %s): %s" % (fichero, a_es, BOTON_REM, es[:60]))
    return avisos


# What opens and closes each tag on screen. The game changes %SPEECH_ON% (or
# %SPEECH_START%) to a [color=...] and %SPEECH_OFF% to its [/color].
_ETIQUETAS = ("color", "b", "i", "u")
_MARCAS_RE = re.compile(r"(%SPEECH_(?:ON|START)%|\[color=[^\]]*\]|\[[biu]\])"
                        r"|(%SPEECH_OFF%|\[/(?:color|[biu])\])")
_VACIO = ((0, 0),) * len(_ETIQUETAS)


def _seguir(a, b):
    # (balance, minimum of the partial balances) of going through a and then b
    return tuple((sa + sb, min(ma, sa + mb)) for (sa, ma), (sb, mb) in zip(a, b))


def _marca(m):
    s = m.group(0)
    if s.startswith("%SPEECH"):
        cual = "color"
    else:
        cual = s.strip("[/]").split("=")[0]
    d = 1 if m.group(1) else -1
    return tuple((d, min(0, d)) if e == cual else (0, 0) for e in _ETIQUETAS)


def _estados(texto):
    """The possible states of the tags when the game picks one branch of each {a
    | b}, with nesting. A brace without its partner counts as text."""
    def trozo(i, fin):
        # possible states of texto[i:fin], which has no " | " at this level
        res, j = {_VACIO}, i
        while j < fin:
            if texto[j] == "{":
                k, prof = j + 1, 1
                while k < fin and prof:
                    prof += {"{": 1, "}": -1}.get(texto[k], 0)
                    k += 1
                if prof == 0:
                    res = {_seguir(s, r) for s in res for r in bloque(j + 1, k - 1)}
                    j = k
                    continue
            m = _MARCAS_RE.match(texto, j)
            if m and m.end() <= fin:
                res = {_seguir(s, _marca(m)) for s in res}
                j = m.end()
                continue
            j += 1
        return res

    def bloque(i, fin):
        # branches of texto[i:fin] separated by first-level " | "
        out, ini, prof, j = set(), i, 0, i
        while j < fin:
            prof += {"{": 1, "}": -1}.get(texto[j], 0)
            if prof == 0 and texto.startswith(" | ", j):
                out |= trozo(ini, j)
                ini = j = j + 3
                continue
            j += 1
        return out | trozo(ini, fin)

    return trozo(0, len(texto))


def etiquetas_rotas(texto):
    """The tags that some branch leaves open, closed too many times or closed
    before being opened."""
    return {e for estado in _estados(texto)
            for e, (saldo, minimo) in zip(_ETIQUETAS, estado) if saldo or minimo < 0}


def _llaves_casan(texto):
    prof = 0
    for c in texto:
        prof += {"{": 1, "}": -1}.get(c, 0)
        if prof < 0:
            return False
    return prof == 0


def revisar(datos, corpus=CORPUS):
    avisos = defaultdict(list)

    # ETIQUETAS
    for en, es in datos:
        if not re.search(r"[{\[%]", es):
            continue
        if _llaves_casan(en) and not _llaves_casan(es):
            avisos["ETIQUETAS"].append("llaves sin pareja donde el en casa: %s" % es[:60])
            continue
        nuevas = etiquetas_rotas(es) - etiquetas_rotas(en)
        if nuevas:
            avisos["ETIQUETAS"].append("el es puede dejar %s sin pareja donde el en no: %s"
                                       % ("/".join(sorted(nuevas)), es[:60]))

    # DUP_VECINO and ANCHO, which need the file of each pair
    try:
        avisos["DUP_VECINO"] = dup_vecino(corpus)
        avisos["ANCHO"] = ancho_recuadros(corpus)
        from rutas import ARBOLES
        if (ARBOLES / "original_current" / "scripts" / "events").is_dir():
            avisos["ANCHO"] += ancho_opciones(ARBOLES / "original_current" / "scripts", corpus)
    except OSError:
        pass  # with no corpus on disk the other checks still work

    # IMG
    for en, es in datos:
        img_en, img_es = IMG_RE.findall(en), IMG_RE.findall(es)
        if img_en and img_es and img_en[0] != img_es[0]:
            avisos["IMG"].append("%s -> es usa %s" % (img_en[0], img_es[0]))

    # VARIANTES
    for en, es in datos:
        if not (ABRE_RE.search(en) or "|" in en):
            continue
        est_en = (len(ABRE_RE.findall(en)), len(CIERRA_RE.findall(en)), en.count("|"))
        est_es = (len(ABRE_RE.findall(es)), len(CIERRA_RE.findall(es)), es.count("|"))
        if est_en == est_es:
            continue
        perdidas = est_en[2] - est_es[2]
        detalle = ("pierde %d rama(s)" % perdidas if perdidas > 0 else
                   "anade %d rama(s)" % -perdidas if perdidas < 0 else
                   "mismas ramas, llaves distintas")
        avisos["VARIANTES"].append(
            "%s; en %s es %s: %s" % (detalle, est_en, est_es, es[:50]))

    # TOKENS and RECORTE
    for en, es in datos:
        deformados = [t for t in TOKEN_ROTO_RE.findall(es) if not TOKEN_RE.fullmatch(t)]
        if deformados:
            avisos["TOKENS"].append("deformado %s en: %s"
                                    % (sorted(set(deformados)), es[:60]))
        # The value color follows the effect and not the English (the
        # maintainer's rule of 29 Oct: green for what benefits whoever has it),
        # so %positive% and %negative% count as the same token.
        te = Counter(COLOR_VALOR_RE.sub("%valor%", t) for t in TOKEN_RE.findall(en))
        ts = Counter(COLOR_VALOR_RE.sub("%valor%", t) for t in TOKEN_RE.findall(es))
        faltan, sobran = te - ts, ts - te
        # If branches are missing too, the missing tokens went with the branch:
        # it is the same defect VARIANTES already counts, not a new one. And if
        # there are deformed tokens, the good one is "missing" because it is
        # right there, misspelled.
        mismas_ramas = en.count("|") == es.count("|")
        if faltan and mismas_ramas and not deformados:
            avisos["RECORTE"].append("faltan %s en: %s"
                                     % (sorted(faltan), es[:60]))
        # An extra token only matters if the event does not define it, and the
        # only available proof that it does is that the English uses it somewhere
        # in that same text.
        indefinidos = sorted(t for t in sobran if t not in te)
        if indefinidos:
            avisos["TOKENS"].append("el ingles no usa nunca %s, pero el espanol si: %s"
                                    % (indefinidos, es[:60]))

    # DUP_ES
    por_es = defaultdict(set)
    for en, es in datos:
        if len(es) > 15:
            por_es[es].add(en)
    for es, ens in por_es.items():
        if len(ens) < 2:
            continue
        listado = sorted(ens)
        base = set(re.findall(r"\w+", listado[0].lower()))
        for otro in listado[1:]:
            palabras = set(re.findall(r"\w+", otro.lower()))
            union = base | palabras
            if union and len(base & palabras) / len(union) < 0.3:
                avisos["DUP_ES"].append("%r comparte es con %r" % (listado[0][:40], otro[:40]))
                break

    # COMILLAS: markers out, so that a %SPEECH_ON% or [/img] stuck to the quote
    # counts as an edge and the inside of <...> is not looked at.
    for en, es in datos:
        m = CITA_RECTA_RE.search(sin_marcadores(es))
        if m:
            avisos["COMILLAS"].append("%s en: %s" % (m.group(0)[:30], es[:50]))

    # ORTOGRAFIA
    for en, es in datos:
        limpio = sin_marcadores(es)
        reglas = [MONOSILABO_TILDE_RE, PREFIJO_GUION_RE, EX_SUELTO_RE, PUNTO_COMILLA_RE,
                  RAYA_RE, GUION_INCISO_RE, MILLAR_RE]
        if len(limpio.split()) > 6:
            reglas.append(CARGO_MAYUSCULA_RE)
        for rx in reglas:
            m = rx.search(limpio)
            if m:
                i = m.start()
                avisos["ORTOGRAFIA"].append("%r en: ...%s..."
                                            % (m.group(0), limpio[max(0, i - 30):i + 20]))
                break

    # PUNTUACION
    for en, es in datos:
        if es.count("?") > es.count("¿") or es.count("!") > es.count("¡"):
            avisos["PUNTUACION"].append(es[:70])

    # TILDES: the form without the accent mark is only suspicious if it is a RARE
    # case compared with the accented one. If it appears many times, it is a
    # different, legitimate word (contrato/contrató, trabajo/trabajó,
    # celebro/celebró...) and is not reported.
    acentuadas, planas = Counter(), Counter()
    for _, es in datos:
        for w in WORD_RE.findall(sin_marcadores(es)):
            if any(c in "áéíóúüñÁÉÍÓÚÜÑ" for c in w):
                acentuadas[w.lower()] += 1
            else:
                planas[w.lower()] += 1
    canon = {}
    for w, n in acentuadas.items():
        if n >= 10:
            canon.setdefault(sin_tildes(w), (w, n))
    for en, es in datos:
        limpio = sin_marcadores(es)
        for m in WORD_RE.finditer(limpio):
            w = m.group(0)
            bajo = w.lower()
            if any(c in "áéíóúüñÁÉÍÓÚÜÑ" for c in w) or bajo in PROTEGIDAS:
                continue
            if bajo in SIEMPRE_CON_TILDE:
                avisos["TILDES"].append(
                    "'%s' debe ser '%s' en: %s"
                    % (w, SIEMPRE_CON_TILDE[bajo], es[:45]))
                break
            if (SUBJUNTIVO_RE.search(bajo)
                    and SUBORDINANTE_RE.search(limpio[:m.start()])):
                continue
            hit = canon.get(sin_tildes(w))
            if not hit or hit[0] == bajo:
                continue
            correcta, n_acc = hit
            n_plana = planas[bajo]
            if n_plana <= max(2, n_acc * 0.02):
                avisos["TILDES"].append(
                    "'%s' (%d) deberia ser '%s' (%d) en: %s"
                    % (w, n_plana, correcta, n_acc, es[:45]))
                break

    # REGISTRO (only what is outside the agreed policy)
    #
    # The vocabulary of the corpus itself acts as a dictionary to validate the
    # imperatives: "asaltad" only counts if "asaltar" exists in the corpus. With
    # a clitic attached the participle also works ("degollad" through
    # "degollado"), because short infinitives ("dar") do not go over 3 letters
    # and others ("degollar") never appear in the corpus.
    infinitivos, palabras = set(), set()
    for _en, es in datos:
        for w in WORD_RE.findall(es):
            w = sin_tildes(w)
            palabras.add(w.lower())
            if len(w) > 3 and w.endswith(("ar", "er", "ir")):
                infinitivos.add(w)

    for en, es in datos:
        if VOSEO_RE.search(es):
            avisos["REGISTRO"].append("voseo: %s" % es[:60])
        elif JERGA_RE.search(es) or VALE_INTERJ_RE.search(es):
            avisos["REGISTRO"].append("jerga: %s" % es[:60])
        else:
            limpio = SEIS_RE.sub("6", es)
            if VOS_FORMAS_RE.search(limpio):
                avisos["REGISTRO"].append("vosotros: %s" % es[:60])
                continue
            if OS_CLITICO_RE.search(limpio):
                avisos["REGISTRO"].append("clítico os: %s" % es[:60])
                continue
            for m in [*IMPERATIVO_VOS_RE.finditer(limpio), *IMPERATIVO_CLITICO_RE.finditer(limpio)]:
                w = sin_tildes(m.group(1)).lower()
                if w in NO_ES_VERBO:
                    continue
                participio = m.re is IMPERATIVO_CLITICO_RE and w[:-1] + "do" in palabras
                if w[:-1] + "r" in infinitivos or w[:-2] + "ir" in infinitivos or participio:
                    avisos["REGISTRO"].append("imperativo de vosotros (%s): %s"
                                              % (m.group(1), es[:50]))
                    break

    # CONTROL
    for en, es in datos:
        for m in CONTROL_RE.finditer(es):
            i = m.start()
            avisos["CONTROL"].append("U+%04X en: ...%s..."
                                     % (ord(m.group(0)), es[max(0, i - 30):i + 30]))

    return avisos


def main(argv=None):
    argv = sys.argv[1:] if argv is None else argv
    corpus = Path(argv[0]) if argv else CORPUS  # e.g. the corpus of a mod
    datos = list(pares(corpus))
    avisos = revisar(datos, corpus)
    print("pares con traduccion revisados: %d" % len(datos))
    total = 0
    for nombre in ("IMG", "VARIANTES", "TOKENS", "RECORTE", "DUP_ES", "DUP_VECINO",
                   "PUNTUACION", "TILDES", "REGISTRO", "CONTROL", "ANCHO", "ETIQUETAS",
                   "COMILLAS", "ORTOGRAFIA"):
        items = avisos.get(nombre, [])
        total += len(items)
        print("\n%-11s %d" % (nombre, len(items)))
        for item in items[:EJEMPLOS]:
            print("    %s" % item[:120])
    print("\ntotal de avisos: %d (informativos: no bloquean el build)" % total)
    return 0


if __name__ == "__main__":
    sys.exit(main())
