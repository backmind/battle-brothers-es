"""Prepares the batch translation of a mod.

Usage:
    PYTHONUTF8=1 uv run python es_pack/tools/lotes.py [--mod <mod>] <command>

Without --mod it works with Legends. Each mod has its folder es_pack/<mod>/ and
its corpus es_pack/corpus/mod_<mod>_es.nut; the paths below are the Legends ones.

  extraer [--forzar]  (extract) clones the source pinned in
            es_pack/legends/fuente.toml (or opens the zips it pins, in DATA_DIR
            and with their sha256: the mod and its addons, each one separately,
            and joins their pairs), gets the corpus out with Rosetta's extractor
            and filters out what base_es.nut already translates: Rosetta has a
            single table per language with the `en` as key, so an `en` repeated
            across corpora is redundant at best and, at worst, overwrites the
            base one. It refuses if the corpus already has translations.
  extraer --diferencia  the same, over the already translated corpus of the
            previous version (sobre_corpus): it keeps what is translated, puts
            `// antes:` (before) with the old pair in front of each reworked text
            (the old pair stays right behind) and leaves only the new text
            pending. For moving up to a new version of the mod; then, nombres.
  nombres           (names) Legends 20: takes to the corpus the names it builds on
            loading from the constant of each def (skills, effects, perks,
            backgrounds, professions and traits) and that are in no corpus; it
            reads them from the real defs with sq.exe (sq_defs_legends.nut).
  glosario-base     terms of base_es.nut -> es_pack/legends/glosario_base.tsv
  terminos          untranslated Legends terms -> glosario_legends.tsv
  aplicar-glosario  fills in the corpus the pairs that are a translated term
  partir            (split) spreads the pending pairs over es_pack/legends/lotes/
  fusionar N        (merge) returns batch N to the corpus if it passes validation
  dudas             lists the `// DUDA:` (question) lines of the batches

Work order: terminos, translate and review the TSV, aplicar-glosario, partir,
translate the batches (es_pack/legends/BRIEF.md), fusionar.

Batches for volunteers, in traducir/<mod>/ (versioned, without .orig; anyone can
edit them from the GitHub web):
  partir --publicar [--tamano N]  publishes the pending pairs that only need
            filling in (with no hints to convert) and that are not already
            published or in an internal batch; N pairs per batch (60). Each pair
            carries up to three `// parecida:` (similar) lines with the most
            similar pairs already translated.
  comprobar [--sin-fusionar] [rutas]  (check) reviews the batches (all of them if
            no paths are given; the mod comes from the folder) without writing
            anything: each filled-in es passes the fusionar rules and its en is
            still in the corpus, pending or with the same es. With --sin-fusionar
            it also fails if there is a contribution the corpus does not have yet
            (the release runs it).
  fusionar --publicados  takes the filled-in pairs to the corpus, removes them
            from the batch and deletes any batch left empty.

The corpus is the source of truth; everything is written as bytes and in LF.
"""
import ast
import difflib
import functools
import hashlib
import math
import os
import re
import subprocess
import sys
import tempfile
import tomllib
import unicodedata
import zipfile
from collections import Counter
from dataclasses import dataclass
from itertools import groupby
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from build_dist import CORPUS, REPO, classify, get_field, is_rule_pair, load_blocks  # noqa: E402
from checks import ABRE_RE, CIERRA_RE, IMG_RE, TOKEN_RE  # noqa: E402

LEGENDS = REPO / "es_pack" / "legends"
FUENTE_TOML = LEGENDS / "fuente.toml"
FUENTE = LEGENDS / "fuente"
LOTES = LEGENDS / "lotes"
CORPUS_LEGENDS = REPO / "es_pack" / "corpus" / "mod_legends_es.nut"
# The Legends one even when working with another mod: the `en` strings they share
# are prefilled with the same `es` (the Rosetta table is one per language).
CORPUS_LEGENDS_FIJO = CORPUS_LEGENDS
ROSETTA_PY = REPO / "vendor" / "rosetta" / "rosetta.py"
SIN_COMMIT = "<sin fijar>"

FILE_RE = re.compile(r"^\s*// FILE: (.+)$")
CONTEXT_RE = re.compile(r"^\s*// context: (.+)$")
EN_LINEA_RE = re.compile(r'^\s*en = ("(?:[^"\\]|\\.)*")\s*$', re.M)
# The header the extractor writes: id "mod_" up to Rosetta 0.5, "mod_..." since
# 0.6.0.
CABECERA_MOD_RE = re.compile(r'mod = \{id = "mod_(?:\.\.\.)?", version = "[^"]*"\}')
# The version in the header of a corpus, to empty it in the reference.
REF_VERSION_RE = re.compile(r'(\bmod\s*=\s*\{[^}]*\bversion\s*=\s*)"[^"]*"')
# The version in the header of a mod's corpus, which keeps its own.
VERSION_CORPUS_RE = re.compile(r'(\bmod = \{id = "[^"]*", version = ")[^"]*(")')
# Outside the block, like `// base:`: inside, get_field would read its en= as
# that of the pair.
ANTES = "    // antes: "


@dataclass
class Bloque:
    file: str
    inicio: int  # lines inicio..fin inclusive, 0-based, of the text split by \n
    fin: int
    texto: str
    en: str | None
    es: str | None
    contexto: str | None = None  # the extractor's `// context:` line, if there is one
    antes: str | None = None  # the `// antes:` line from extraer --diferencia, if there is one


def bloques(texto):
    """The pairs of the corpus with the `// FILE:` they come from.

    It relies on the format the extractor emits: each pair opens with a line that
    is exactly "    {" and closes with the next "    }".
    """
    lineas = texto.split("\n")
    res, file, inicio, contexto, antes = [], "?", None, None, None
    for i, linea in enumerate(lineas):
        if inicio is None:
            m = FILE_RE.match(linea)
            c = CONTEXT_RE.match(linea)
            if m:
                file, contexto, antes = m.group(1).strip(), None, None
            elif c:
                contexto = c.group(1).strip()
            elif linea.startswith(ANTES):
                antes = linea
            elif linea == "    {":
                inicio = i
        elif linea == "    }":
            t = "\n".join(lineas[inicio:i + 1])
            res.append(Bloque(file, inicio, i, t, get_field(t, "en"), get_field(t, "es"), contexto, antes))
            inicio, contexto, antes = None, None, None
    return res


def duplicados(texto):
    cuenta = Counter(b.en for b in bloques(texto) if b.en is not None)
    return sorted(en for en, n in cuenta.items() if n > 1)


def ens_base():
    return {get_field(b, "en") for b in load_blocks(CORPUS)} - {None}


def es_pantalla(b):
    """Screen identifier of an event or contract ("Success5", "Nest1"): it is not
    shown, and translating it as a global literal would break the event."""
    return bool(PANTALLA_RE.search(b.contexto or "")) and bool(re.fullmatch(r"[A-Za-z][A-Za-z0-9]*", b.en))


PANTALLA_RE = re.compile(r"setScreen\(\)|Screens\.hook\(\)")
# "Unit.RF.BanditThug", "UnitBlock.RF.Bandit": Dynamic Spawns keys (Reforged).
IDENTIFICADOR_RE = re.compile(r"[A-Za-z_]\w*(?:\.[A-Za-z_]\w*)+")


def es_identificador(en):
    """A key with dots and no spaces, which the game never shows."""
    return bool(IDENTIFICADOR_RE.fullmatch(en))


def cribar(texto, base):
    """Replaces with `// en = "..."` each pair whose `en` is already translated
    by base_es.nut or that is an identifier (of a screen or with dots)."""
    lineas = texto.split("\n")
    n = 0
    for b in reversed(bloques(texto)):
        motivo = ("en base_es" if b.en in base else "identificador de pantalla" if es_pantalla(b)
                  else "identificador con puntos" if es_identificador(b.en) else None)
        if motivo:
            literal = EN_LINEA_RE.search(b.texto).group(1)
            lineas[b.inicio:b.fin + 1] = ["    // en = %s" % literal, "    // " + motivo]
            n += 1
    return "\n".join(lineas), n


# Groups for a short pair according to its `// context:`. The lists of names
# follow the 1.0 convention (opaque names as they are, transparent ones
# translated) and do not go in the glossary; the terms are names of things in the
# game.
LISTA_RE = re.compile(r"Names|NameList|Mottos|Titles\b|\.extend\(\)|Array\.rand")
# Table\.merge\(\)\.\w+$: Reforged defines its perk names with
# ::MSU.Table.merge(::Const.Strings.PerkName, {RF_Tempo = "Tempo"}).
TERMINO_RE = re.compile(r"\.m\.Name$|\(\)\.Name$|PerkName\.|EntityType\.addNew|\.m\.Title$|setTitle|LegendArmorLayers|\.Name$"
                        r"|Table\.merge\(\)\.\w+$")
MARCAS_RE = re.compile(r"[%<\[{]")
ESPACIOS_RAROS_RE = re.compile(r"[\t\n\r]")  # they would break the glossary TSV

CATEGORIAS = [("perk", "perk"), ("backgrounds/", "trasfondo"), ("traits/", "rasgo"),
              ("injury", "lesion"), ("skills/", "habilidad"), ("items/", "objeto"),
              ("entity/", "entidad"), ("faction", "faccion"), ("scenarios/", "origen"),
              ("retinue", "seguidor"), ("contracts/", "contrato"), ("runes_", "objeto")]
# Lists of names and phrases of the base game that are not terminology (with no
# `// context:` in base_es.nut, they are recognized by their path).
RUTAS_SIN_TERMINOS = ("character_names.nut", "world_location_names.nut",
                      "\\settlements\\", "\\enemies\\alp.nut")
GLOSARIO_BASE = LEGENDS / "glosario_base.tsv"
GLOSARIO_LEGENDS = LEGENDS / "glosario_legends.tsv"
NOMBRE_MOD = "Legends"


def usar_mod(mod):
    """Points the working paths at es_pack/<mod>/ and its corpus."""
    global LEGENDS, FUENTE_TOML, FUENTE, LOTES, CORPUS_LEGENDS, GLOSARIO_BASE, GLOSARIO_LEGENDS, NOMBRE_MOD
    LEGENDS = REPO / "es_pack" / mod
    FUENTE_TOML = LEGENDS / "fuente.toml"
    FUENTE = LEGENDS / "fuente"
    LOTES = LEGENDS / "lotes"
    CORPUS_LEGENDS = REPO / "es_pack" / "corpus" / ("mod_%s_es.nut" % mod)
    GLOSARIO_BASE = LEGENDS / "glosario_base.tsv"
    GLOSARIO_LEGENDS = LEGENDS / ("glosario_%s.tsv" % mod)
    NOMBRE_MOD = mod.capitalize()
COLUMNAS = ("en", "es", "categoria", "file", "nota")


@dataclass
class Termino:
    en: str
    es: str
    categoria: str
    file: str
    nota: str = ""


def es_termino(b):
    """Candidate for a term: a short literal with a capital first letter and no
    markup."""
    return (bool(b.en) and len(b.en.split()) <= 4 and b.en[0].isupper()
            and not MARCAS_RE.search(b.en) and not ESPACIOS_RAROS_RE.search(b.en)
            and not is_rule_pair(b.texto))


def grupo(b):
    c = b.contexto or ""
    if LISTA_RE.search(c):
        return "lista"
    return "termino" if TERMINO_RE.search(c) else "resto"


CATEGORIAS_CONTEXTO = [("activesDefs", "habilidad"), ("effectsDefs", "efecto"),
                       ("traitDefs", "rasgo"), ("PerkName", "perk"), ("EntityType", "entidad"),
                       ("LegendArmorLayers", "objeto"), ("HuntingLoot", "objeto")]


def categoria(file, contexto=None):
    """By the context if it says so (Legends' *Defs tables live in config/), and
    by the path if not."""
    por_contexto = next((cat for clave, cat in CATEGORIAS_CONTEXTO if clave in (contexto or "")), None)
    f = file.replace("\\", "/").lower()
    return por_contexto or next((cat for clave, cat in CATEGORIAS if clave in f), "general")


def escribir_glosario(path, terminos):
    filas = ["\t".join(COLUMNAS)]
    for t in sorted(terminos, key=lambda t: (t.categoria, t.en)):
        filas.append("\t".join(getattr(t, c) for c in COLUMNAS))
    escribir(path, "\n".join(filas) + "\n")


def leer_glosario(path):
    filas = path.read_text(encoding="utf-8").splitlines()[1:]
    return [Termino(*f.split("\t")) for f in filas if f]


def terminos_en(texto, glosario):
    """Glossary terms present in `texto`, in order of appearance.

    It is case-sensitive (in the Legends tooltips the terms are capitalized) and
    lets a long term hide the short ones it contains.
    """
    if not glosario:
        return []
    patron, por_en = _patron_glosario(tuple(t.en for t in glosario))
    vistos, res = set(), []
    for m in patron.finditer(texto):
        en = m.group(1)
        if en not in vistos:
            vistos.add(en)
            res.append(glosario[por_en[en]])
    return res


@functools.lru_cache(maxsize=8)
def _patron_glosario(ens):
    """An alternation from longest to shortest: at each position the longest term
    matches, and a shorter one no longer sees what it covers."""
    orden = sorted(set(ens), key=len, reverse=True)
    patron = re.compile(r"(?<![\w'])(%s)(?![\w'])" % "|".join(map(re.escape, orden)))
    return patron, {en: i for i, en in enumerate(ens)}


MITAD_DE_FRASE_RE = re.compile(r"(?<=[a-z0-9,] )([A-Z][\w']*(?: [A-Z][\w']*)*)")


MINUSCULA_RE = re.compile(r"\b[a-z][\w']*(?: [a-z][\w']*){0,3}")


def usos_a_mitad_de_frase(textos):
    """(uppercase, lowercase): how many times each sequence of up to 4 words
    appears capitalized in the middle of a sentence, which is how the game writes
    its terms ("gain 10 Fatigue"), and how many in lowercase."""
    mayus, minus = Counter(), Counter()
    for texto in textos:
        for patron, cuenta in ((MITAD_DE_FRASE_RE, mayus), (MINUSCULA_RE, minus)):
            for m in patron.finditer(texto):
                palabras = m.group(0).split()
                for i in range(len(palabras)):
                    for j in range(i + 1, min(len(palabras), i + 4) + 1):
                        cuenta[" ".join(palabras[i:j])] += 1
    return mayus, minus


def termino_util(t, usos):
    """Filters out of the base glossary what would mislead the agent: fragments
    of compound names ("Ancient" -> "ancestral") and common words, which the text
    writes more in lowercase than capitalized in the middle of a sentence ("The",
    and "Armor" -> "Armadura de trol", "troll armor", which is only right for one
    item)."""
    if t.es[:1].islower():
        return False
    if t.categoria != "general" and " " in t.en:
        return True
    mayus, minus = usos
    # 1 in 4 is enough: "Resolve" appears 19 times capitalized and 40 times not;
    # "Armor" 53 and 411, "The" 5 and 27,291.
    return mayus[t.en] >= 2 and 4 * mayus[t.en] >= minus[t.en.lower()]


def glosario_base():
    base = bloques(CORPUS.read_text(encoding="utf-8"))
    usos = usos_a_mitad_de_frase(b.en for b in base if b.en)
    vistos, res = set(), []
    for b in base:
        if (b.es and es_termino(b) and b.en not in vistos and not ESPACIOS_RAROS_RE.search(b.es)
                and not any(r in b.file for r in RUTAS_SIN_TERMINOS)):
            vistos.add(b.en)
            t = Termino(b.en, b.es, categoria(b.file), b.file)
            if termino_util(t, usos):
                res.append(t)
    escribir_glosario(GLOSARIO_BASE, res)
    return res


def terminos():
    base = leer_glosario(GLOSARIO_BASE)
    # The ones already translated (from the previous version of the mod) stay:
    # they are still useful in the header of each batch.
    res = [t for t in leer_glosario(GLOSARIO_LEGENDS) if t.es] if GLOSARIO_LEGENDS.exists() else []
    vistos = {t.en for t in res}
    for b in bloques(CORPUS_LEGENDS.read_text(encoding="utf-8")):
        # The screen titles of the events are prose, not terminology.
        if (not b.es and es_termino(b) and grupo(b) == "termino" and b.en not in vistos
                and "\\events\\" not in b.file):
            vistos.add(b.en)
            contiene = [t.en for t in terminos_en(b.en, base)]
            nota = "contiene: " + "; ".join(contiene) if contiene else ""
            res.append(Termino(b.en, "", categoria(b.file, b.contexto), b.file, nota))
    escribir_glosario(GLOSARIO_LEGENDS, res)
    return res


def _arranque(en):
    return " ".join(en.lower().split()[:3])


def indice_base(pares):
    """(en, es) pairs of the base corpus grouped by their first three words."""
    indice = {}
    for en, es in pares:
        indice.setdefault(_arranque(en), []).append((en, es))
    return indice


def pista_base(en, indice):
    """The base game text that Legends reworked, if there is one: same beginning
    and at least 75% similar.

    shortcut: it only sees reworked texts that keep the first three words; extend
    it if reworked texts with no hint turn up while translating.
    """
    if len(en) <= 20:
        return None
    candidatos = [(difflib.SequenceMatcher(None, en, b).ratio(), b, es)
                  for b, es in indice.get(_arranque(en), [])]
    mejor = max(candidatos, default=None)
    return (mejor[1], mejor[2]) if mejor and mejor[0] >= 0.75 else None


def partir_en_lotes(pendientes, max_entradas=150, max_palabras=6000):
    """Batches cut at `// FILE:` boundaries; a file that exceeds a limit on its
    own is split between pairs."""
    lotes_, actual, palabras = [], [], 0
    for _, grupo_file in groupby(pendientes, key=lambda b: b.file):
        grupo_file = list(grupo_file)
        p = sum(len(b.en.split()) for b in grupo_file)
        if actual and (len(actual) + len(grupo_file) > max_entradas or palabras + p > max_palabras):
            lotes_.append(actual)
            actual, palabras = [], 0
        for b in grupo_file:
            n = len(b.en.split())
            if actual and (len(actual) + 1 > max_entradas or palabras + n > max_palabras):
                lotes_.append(actual)
                actual, palabras = [], 0
            actual.append(b)
            palabras += n
    if actual:
        lotes_.append(actual)
    return lotes_


def literal(s):
    return '"%s"' % s.replace("\\", "\\\\").replace('"', '\\"').replace("\n", "\\n")


def render_lote(n, etiqueta, lote, glosario, indice):
    """The batch as the agent will see it: a header with the glossary terms that
    appear in it and the pairs exactly as they are in the corpus, each one with
    its `// FILE:`, its `// context:` and, if it reworks a base game text, its
    hint."""
    texto_en = "\n".join(b.en for b in lote)
    lineas = ["// LOTE %04d" % n, "// %s %s" % (NOMBRE_MOD, etiqueta),
              "// Instrucciones: es_pack/%s/BRIEF.md" % LEGENDS.name, "// GLOSARIO:"]
    for t in terminos_en(texto_en, glosario):
        lineas.append("// %s = %s" % (t.en, t.es or "(pendiente)"))
    file = None
    for b in lote:
        if b.file != file:
            file = b.file
            lineas.append("    // FILE: %s" % file)
        if b.contexto:
            lineas.append("    // context: %s" % b.contexto)
        pista = pista_base(b.en, indice)
        if pista:
            lineas.append("    // base: en=%s es=%s" % (literal(pista[0]), literal(pista[1])))
        if b.antes:
            lineas.append(b.antes)
        lineas.append(b.texto)
    return "\n".join(lineas) + "\n"


def partir():
    if LOTES.exists() and any(LOTES.iterdir()):
        sys.exit("%s no está vacío: hay trabajo en curso; fusiona o bórralo antes de volver a partir" % LOTES)
    etiqueta = tomllib.loads(FUENTE_TOML.read_text(encoding="utf-8"))["etiqueta"]
    glosario = leer_glosario(GLOSARIO_LEGENDS) + leer_glosario(GLOSARIO_BASE)
    indice = indice_base((get_field(b, "en"), get_field(b, "es")) for b in load_blocks(CORPUS)
                         if get_field(b, "en") and get_field(b, "es"))
    pendientes = [b for b in bloques(CORPUS_LEGENDS.read_text(encoding="utf-8")) if not b.es]
    lotes_ = partir_en_lotes(pendientes)
    LOTES.mkdir(parents=True, exist_ok=True)
    pistas = 0
    for n, lote in enumerate(lotes_, start=1):
        texto = render_lote(n, etiqueta, lote, glosario, indice)
        pistas += texto.count("\n    // base: ")
        escribir(LOTES / ("%04d.nut" % n), texto)
        escribir(LOTES / ("%04d.orig.nut" % n), texto)
    tamanos = [len(l) for l in lotes_]
    palabras = [sum(len(b.en.split()) for b in l) for l in lotes_]
    print("lotes: %d" % len(lotes_))
    print("entradas por lote: media %d, máximo %d" % (sum(tamanos) / len(tamanos), max(tamanos)))
    print("palabras por lote: media %d, máximo %d" % (sum(palabras) / len(palabras), max(palabras)))
    print("pistas del base: %d" % pistas)


# Legends' English pronoun tokens (z_legends_language.nut): "%their%" is "su"
# with no token, so the Spanish may leave them out.
PRONOMBRE_EN_RE = re.compile(
    r"^%(?:they|them|their|theirs|themselves|person|people|swordsman|noble|sibling|sib|child|offspring"
    r"|partner|viscount)(_\w+)?%$", re.I)
# Spanish keys the pack adds to PronounTable (neuter = masculine): o/a, él/ella,
# lo/la, un/una, hombre/mujer, el/la (art), del/de la, al/a la, ese/esa, and for
# Legends 20 pareja (esposa/esposo) and vizconde/vizcondesa. There is no "%El%":
# Legends capitalizes byte by byte and cannot handle the "é".
TOKEN_ES_RE = re.compile(r"^%(?:o|el|lo|Lo|un|Un|hombre|Hombre|art|Art|del|Del|al|Al|ese|Ese"
                         r"|pareja|Pareja|vizconde|Vizconde)(_\w+)?%$")


def token_es_valido(token, en_tokens):
    """A Spanish gender token is valid if the English has a pronoun of the same
    character (same suffix): only then does Legends fill it in."""
    m = TOKEN_ES_RE.match(token)
    sufijos = {p.group(1) for p in map(PRONOMBRE_EN_RE.match, en_tokens) if p}
    return bool(m) and m.group(1) in sufijos
IGNORADO_RE = re.compile(r'^    // en = ("(?:[^"\\]|\\.)*")(.*)$')
COLOR_RE = re.compile(r"\[color=")
# [Resolve|Concept.Bravery], [$ $|Perk+perk_nimble]: Nested Tooltips links.
ENLACE_RE = re.compile(r"\[([^\[\]|]+)\|([A-Za-z]\w*[.+][^\[\]|]*)\]")


@dataclass
class Ignorado:
    """A pair the agent turned into `// en = "..."` (internal string)."""
    en: str
    linea: str


def entradas_lote(texto):
    """Pairs and ignored entries of the batch, in their order."""
    texto = texto.replace("\r\n", "\n")
    entradas = {b.inicio: b for b in bloques(texto)}
    for i, linea in enumerate(texto.split("\n")):
        m = IGNORADO_RE.match(linea)
        if m:
            entradas[i] = Ignorado(get_field("en = " + m.group(1), "en"), linea)
    return [entradas[i] for i in sorted(entradas)]


def forma_flexible(es):
    """Regex that accepts `es` with another gender or number inflection.

    shortcut: it tolerates suffixes (hacha/hachas, rojo/roja), not irregular
    plurals; it only produces warnings.
    """
    partes = []
    for palabra in plegar(es).split():
        raiz = re.sub(r"[aeos]{1,2}$", "", palabra) if len(palabra) > 3 else palabra
        partes.append(re.escape(raiz) + r"\w{0,3}")
    # (?<!\w) and (?!\w), not \b: a term that ends in punctuation ("Sigamos.")
    # has no word boundary after it.
    return re.compile(r"(?<!\w)" + r"\W+".join(partes) + r"(?!\w)")


def plegar(texto):
    return unicodedata.normalize("NFKD", texto).encode("ascii", "ignore").decode().lower()


def problemas_formales(en, es, texto):
    """What would break the pair in the game, as a list of reasons."""
    res = []
    # By presence, not by count, like checks.py: using a name more or fewer times
    # than the English is normal Spanish; removing it altogether or making one up
    # is not.
    te, ts = set(TOKEN_RE.findall(en)), set(TOKEN_RE.findall(es))
    faltan = [t for t in te - ts if not PRONOMBRE_EN_RE.match(t)]
    sobran = [t for t in ts - te if not token_es_valido(t, te)]
    if faltan:
        res.append("faltan tokens %s" % sorted(faltan))
    if sobran:
        res.append("sobran tokens %s" % sorted(sobran))
    if IMG_RE.findall(en) != IMG_RE.findall(es):
        res.append("[img] distinto")
    if len(COLOR_RE.findall(en)) != len(COLOR_RE.findall(es)) or en.count("[/color]") != es.count("[/color]"):
        res.append("[color] distinto")
    # Nested Tooltips links: the key is copied as is, and so is the text if it
    # has a `$` (the game fills it in with the name of what is linked). Its bar
    # is not a variant bar. A capture inside the key has its type in the en and
    # no type in the es.
    sin_tipo = lambda k: re.sub(r"<(\w+):\w+>", r"<\1>", k)
    enlaces = lambda s: sorted((t if "$" in t else "", sin_tipo(k)) for t, k in ENLACE_RE.findall(s))
    if enlaces(en) != enlaces(es):
        res.append("enlaces [texto|clave] distintos")
    en, es = ENLACE_RE.sub("", en), ENLACE_RE.sub("", es)
    variantes = lambda s: (len(ABRE_RE.findall(s)), len(CIERRA_RE.findall(s)), s.count("|"))
    if variantes(en) != variantes(es):
        res.append("variantes: en %s, es %s" % (variantes(en), variantes(es)))
    elif es.count("|") != es.count(" | "):
        res.append("barra de variante sin un espacio a cada lado")
    if classify(texto) != "dist":
        res.append("captura o pista inválida para el runtime (iría a cuarentena)")
    return res


# Inside an edited block only comments and these three keys are allowed, once
# each, with the escapes Squirrel understands. An unescaped quote or a misplaced
# plural/split/use key would bring down the load of the whole corpus.
CAMPO_RE = re.compile(r'^        (en|es|mode) = ("(?:[^"\\]|\\[\\"nt]|\\x[0-9a-fA-F]{2})*")$')


def campos_estrictos(texto):
    """({key: value}, None) or (None, reason) for the lines of a block."""
    campos = {}
    for linea in texto.split("\n")[1:-1]:
        if linea.strip().startswith("//"):
            continue
        m = CAMPO_RE.match(linea)
        if not m:
            return None, "línea no permitida en el bloque: %s" % linea.strip()[:60]
        if m.group(1) in campos:
            return None, "`%s` repetido" % m.group(1)
        campos[m.group(1)] = ast.literal_eval(m.group(2))
    if "en" not in campos or "es" not in campos:
        return None, "falta `en` o `es`"
    if campos.get("mode", "pattern") != "pattern":
        return None, 'el único `mode` permitido es "pattern"'
    return campos, None


def esqueleto(en, marca):
    return re.sub(marca, "\0", en)


# Gaps in a row, with no text between them, count as one: the runtime does not
# allow two adjacent :str (article and name) or a literal <br> in a pattern, so
# "<name><br>is" can only be written as "<x:str>is".
HUECO_RE = re.compile(r"(?:<[^>]*>|%s(?!\w))+")
CAPTURA_RE = re.compile(r"<\w+:\w+>")


def es_conversion(orig, nuevo):
    """Is `nuevo` the same as `orig` with each gap (<expr> hint or %s from
    format(), or a run of them stuck together) turned into a stretch with at
    least one capture? The text between gaps does not change; inside the stretch
    there may be literal text, like that of a color: <o:tag>texto<c:tag>."""
    partes = HUECO_RE.split(orig)
    if len(partes) == 1:
        return False
    m = re.fullmatch("(.+?)".join(map(re.escape, partes)), nuevo, re.S)
    return bool(m) and all(CAPTURA_RE.search(g) for g in m.groups())


def validar(orig, nuevo, base, glosario):
    """(errors, warnings) of the edited batch against its original."""
    errores, avisos = [], []
    if len(orig) != len(nuevo):
        return ["el lote tiene %d entradas y el original %d" % (len(nuevo), len(orig))], []
    for i, (o, n) in enumerate(zip(orig, nuevo), start=1):
        donde = "entrada %d (%s)" % (i, o.en[:50])
        if isinstance(n, Ignorado):
            if n.en != o.en:
                errores.append("%s: `// en =` con otro texto" % donde)
            continue
        campos, motivo = campos_estrictos(n.texto)
        if motivo:
            errores.append("%s: %s" % (donde, motivo))
            continue
        en, es = campos["en"], campos["es"]
        # A hint is turned into a pattern without touching the text around it.
        # The extractor's hints (<expr>) and the %s of format() are gaps that the
        # pattern captures. In play, format() leaves a single `%` where the code
        # writes `%%`: the `en` may already have the `%` that is seen, so that
        # the pattern matches.
        en_visto = o.en.replace("%%", "%")
        # Inside the stretch of a hint there may be literal text (es_conversion).
        conversion = "mode" in campos and (es_conversion(o.en, en) or es_conversion(en_visto, en))
        if en not in (o.en, en_visto) and not conversion:
            errores.append("%s: el `en` ha cambiado" % donde)
            continue
        if en in base:
            errores.append("%s: el `en` ya lo traduce base_es.nut" % donde)
        if not es:
            continue
        limpio = "    {\n%s        en = %s\n        es = %s\n    }" % (
            '        mode = "pattern"\n' if "mode" in campos else "", literal(en), literal(es))
        errores += ["%s: %s" % (donde, p) for p in problemas_formales(en, es, limpio)]
        for t in terminos_en(en, glosario):
            if t.es and not forma_flexible(t.es).search(plegar(es)):
                avisos.append("GLOSARIO %s: %s = %s" % (donde, t.en, t.es))
    return errores, avisos


def fusionar(n):
    """Takes batch n to the corpus if it passes `validar`; if not, it writes
    nothing."""
    nombre = "%04d" % n
    orig = bloques((LOTES / (nombre + ".orig.nut")).read_text(encoding="utf-8"))
    nuevo = entradas_lote((LOTES / (nombre + ".nut")).read_bytes().decode("utf-8"))
    glosario = leer_glosario(GLOSARIO_LEGENDS) + leer_glosario(GLOSARIO_BASE)
    errores, avisos = validar(orig, nuevo, ens_base(), glosario)

    texto = CORPUS_LEGENDS.read_bytes().decode("utf-8")
    lineas = texto.split("\n")
    pendientes = {b.en: b for b in bloques(texto) if not b.es}
    cambios = []
    for o, nv in zip(orig, nuevo) if not errores else []:
        destino = pendientes.get(o.en)
        if destino is None:
            errores.append("%s: no está pendiente en el corpus (¿ya fusionado?)" % o.en[:50])
            continue
        sustituto = nv.linea if isinstance(nv, Ignorado) else nv.texto.replace("\r\n", "\n")
        # The `// antes:` hint has done its job: it leaves the corpus along with
        # the translated pair.
        inicio = destino.inicio - 1 if lineas[destino.inicio - 1].startswith(ANTES) else destino.inicio
        cambios.append((inicio, destino.fin, sustituto.split("\n")))
    for inicio, fin, nuevas in sorted(cambios, reverse=True):
        lineas[inicio:fin + 1] = nuevas
    resultado = "\n".join(lineas)
    if not errores:
        errores += ["`en` repetido tras fusionar: %s" % en for en in duplicados(resultado)]

    for a in avisos:
        print(a)
    if errores:
        print("\n".join(errores))
        print("lote %s rechazado: %d errores; el corpus no se ha tocado" % (nombre, len(errores)))
        return 1
    escribir(CORPUS_LEGENDS, resultado)
    pares = [x for x in nuevo if isinstance(x, Bloque)]
    print("lote %s fusionado: %d traducidos, %d dudas, %d ignorados, %d avisos"
          % (nombre, sum(1 for b in pares if b.es), sum(1 for b in pares if "// DUDA:" in b.texto),
             len(nuevo) - len(pares), len(avisos)))
    return 0


def dudas():
    for f in sorted(LOTES.glob("[0-9][0-9][0-9][0-9].nut")):
        for b in bloques(f.read_bytes().decode("utf-8").replace("\r\n", "\n")):
            for duda in re.findall(r"// DUDA: (.*)", b.texto):
                print("%s | %s | %s" % (f.stem, b.en, duda.strip()))


def aplicar_glosario():
    """Fills in, from the already translated Legends glossary, the pending pairs
    that are exactly a term."""
    fijados = {t.en: t.es for t in leer_glosario(GLOSARIO_LEGENDS) if t.es}
    texto, n = rellenar(CORPUS_LEGENDS.read_bytes().decode("utf-8"), fijados)
    escribir(CORPUS_LEGENDS, texto)
    return n


def rellenar(texto, fijados):
    """Puts the `es` from `fijados` in the pending pairs with that `en`."""
    lineas = texto.split("\n")
    n = 0
    for b in bloques(texto):
        if not b.es and b.en in fijados:
            i = next(i for i in range(b.inicio, b.fin + 1) if lineas[i] == '        es = ""')
            lineas[i] = "        es = %s" % literal(fijados[b.en])
            n += 1
    return "\n".join(lineas), n


def desverbatim(codigo):
    """Turns each Squirrel verbatim string (@"...", with "" for a quote and real
    line breaks) into an equivalent normal string.

    shortcut: the Rosetta 0.5.0 extractor does not tokenize @"..." and discards
    the whole file (perk_strings.nut, runes_*.nut); remove this when upstream
    supports it.
    """
    out, i, n = [], 0, len(codigo)
    while i < n:
        c = codigo[i]
        if codigo.startswith("//", i) or codigo.startswith("#", i):
            fin = codigo.find("\n", i)
            fin = n if fin < 0 else fin
        elif codigo.startswith("/*", i):
            fin = codigo.find("*/", i + 2)
            fin = n if fin < 0 else fin + 2
        elif c in "\"'":
            fin = i + 1
            while fin < n and codigo[fin] != c:
                fin += 2 if codigo[fin] == "\\" else 1
            fin += 1
        elif codigo.startswith('@"', i):
            j, cuerpo = i + 2, []
            while j < n:
                if codigo[j] == '"':
                    if codigo.startswith('""', j):
                        cuerpo.append('"')
                        j += 2
                        continue
                    break
                cuerpo.append(codigo[j])
                j += 1
            texto = "".join(cuerpo).replace("\r\n", "\n")
            texto = (texto.replace("\\", "\\\\").replace('"', '\\"')
                     .replace("\n", "\\n").replace("\t", "\\t"))
            out.append('"%s"' % texto)
            i = j + 1
            continue
        else:
            fin = i + 1
        out.append(codigo[i:fin])
        i = fin
    return "".join(out)


def copia_extraible(origen, destino, rutas):
    """Copies the .nut files of the source with the verbatim strings converted."""
    for ruta in rutas:
        for f in (origen / ruta).rglob("*.nut"):
            dest = destino / f.relative_to(origen)
            dest.parent.mkdir(parents=True, exist_ok=True)
            crudo = f.read_bytes()
            try:
                codigo = crudo.decode("utf-8")
            except UnicodeDecodeError:
                # Stronghold 2.18.1 has a dash in cp1252 (0x97) in a contract; in
                # play that text carries the raw byte.
                print("aviso: %s no es UTF-8; se lee como cp1252" % f.relative_to(origen), file=sys.stderr)
                codigo = crudo.decode("cp1252")
            dest.write_bytes(desverbatim(codigo).encode("utf-8"))


def escribir(path, texto):
    path.write_bytes(texto.replace("\r\n", "\n").encode("utf-8"))


def git(*args):
    subprocess.run(["git", *args], check=True)


def abrir_zips(fuente, carpeta, destino):
    """Checks the sha256 of each zip in fuente.toml and, if `destino` does not
    exist, extracts each one into its subfolder (destino/1, destino/2...). `zip`
    and `sha256` are a single text or two parallel lists: the main mod and its
    addons. Returns the subfolders in the order of fuente.toml. A single zip
    given as text is extracted into `destino` itself, as Stronghold did before
    addons were supported."""
    zips, shas = fuente["zip"], fuente["sha256"]
    solo = isinstance(zips, str)
    if solo:
        zips, shas = [zips], [shas]
    assert len(zips) == len(shas), "fuente.toml: `zip` y `sha256` con distinta longitud"
    for nombre, sha in zip(zips, shas):
        if hashlib.sha256((carpeta / nombre).read_bytes()).hexdigest() != sha:
            sys.exit("%s no tiene el sha256 que fija fuente.toml" % (carpeta / nombre))
    carpetas = [destino] if solo else [destino / str(i) for i in range(1, len(zips) + 1)]
    if not destino.exists():
        for nombre, sub in zip(zips, carpetas):
            with zipfile.ZipFile(carpeta / nombre) as zf:
                zf.extractall(sub)
    # A source left over from the previous version would be extracted as if it
    # were the new one, with no warning at all.
    for nombre, sub in zip(zips, carpetas):
        with zipfile.ZipFile(carpeta / nombre) as zf:
            for n in zf.namelist():
                if not n.endswith("/") and not ((sub / n).is_file() and (sub / n).read_bytes() == zf.read(n)):
                    sys.exit("%s no es la de %s (difiere %s): apártala y repite" % (sub, nombre, n))
    return carpetas


def unir(textos):
    """Joins the extractor outputs of several sources (the mod and its addons).

    Rosetta looks up by the `en` and not by file: an addon that replaces a file
    of the main mod does not remove its texts, which still show without the
    addon. All the pairs of the first source stay; from each following source,
    those that bring a new `en`, with their `// FILE:` and their context.
    """
    primero, *resto = textos
    lineas = primero.split("\n")
    cierre = len(lineas) - 1 - lineas[::-1].index("]")
    vistos = {b.en for b in bloques(primero)}
    nuevas = []
    for texto in resto:
        lo = texto.split("\n")
        quitar = set()
        for b in bloques(texto):
            if b.en in vistos:
                quitar.update(range(b.inicio, b.fin + 1))
                if b.contexto:
                    quitar.add(b.inicio - 1)
        cuerpo = [l for i, l in enumerate(lo[lo.index("local pairs = [") + 1:len(lo) - 1 - lo[::-1].index("]")],
                                         start=lo.index("local pairs = [") + 1) if i not in quitar]
        # A // FILE: left with no pairs is not needed.
        cuerpo = [l for i, l in enumerate(cuerpo)
                  if not (FILE_RE.match(l) and (i + 1 == len(cuerpo) or FILE_RE.match(cuerpo[i + 1])))]
        vistos |= {b.en for b in bloques(texto)}
        nuevas += cuerpo
    return "\n".join(lineas[:cierre] + nuevas + lineas[cierre:])


@dataclass
class Pieza:
    """A pair of the old corpus (block or marked `// en = ...`) with the loose
    comments that precede it, to take it whole to the new extraction."""
    file: str
    previas: list
    lineas: list
    contexto: str | None
    en: str | None
    es: str | None
    marca: bool
    internos: frozenset  # comments inside the block (the extractor's code among them)


def piezas(texto):
    lineas = texto.split("\n")
    i, fin = lineas.index("local pairs = [") + 1, len(lineas) - 1 - lineas[::-1].index("]")
    res, file, contexto, sueltos = [], "?", None, []
    while i < fin:
        linea = lineas[i]
        m, c, marca = FILE_RE.match(linea), CONTEXT_RE.match(linea), IGNORADO_RE.match(linea)
        if m:
            file, contexto = m.group(1).strip(), None
        elif c:
            contexto = c.group(1).strip()
        elif linea.startswith(ANTES):
            pass  # it is recalculated
        elif linea == "    {":
            j = lineas.index("    }", i)
            t = "\n".join(lineas[i:j + 1])
            internos = frozenset(x for x in lineas[i + 1:j] if x.startswith("        //"))
            res.append(Pieza(file, sueltos, lineas[i:j + 1], contexto, get_field(t, "en"), get_field(t, "es"),
                             False, internos))
            sueltos, contexto, i = [], None, j
        elif marca:
            propias = [linea]
            # The reason may go on the next line (`// en base_es`), unless that
            # line is the loose comment of a block that comes after it.
            sig = lineas[i + 1] if i + 1 < fin else ""
            if (sig.startswith("    // ") and not (FILE_RE.match(sig) or CONTEXT_RE.match(sig)
                                                    or IGNORADO_RE.match(sig) or sig.startswith(ANTES))
                    and (i + 2 >= fin or lineas[i + 2] != "    {")):
                propias.append(sig)
                i += 1
            res.append(Pieza(file, sueltos, propias, contexto, get_field("en = " + marca.group(1), "en"), None,
                             True, frozenset()))
            sueltos, contexto = [], None
        elif linea.strip():
            sueltos.append(linea)
        i += 1
    return res


def _norma(en):
    """The text with each gap (hint, capture or %s) reduced to <>."""
    return HUECO_RE.sub("<>", en)


def sobre_corpus(nuevo, viejo, base):
    """The new extraction (already filtered) with what is translated in the old
    corpus.

    Each new pair takes, in this order, the old pair with its same `en`, the one
    that brings the same extractor code (a hint already turned into a pattern) or
    the pattern whose text differs only in the gaps (the code of the hint
    changed, not the text). What is left pending and resembles an old pair of its
    file or context (or, if there is none, of any other: Sellswords 9 moved its
    folders) carries `// antes:` in front with that pair, which stays right
    behind: sometimes it is the same text extended by hand to a pattern that is
    still needed. The old pairs with no match are kept at the end of their file:
    Legends 20 generates at run time names that no longer exist as a literal.
    Left out are those the base corpus now translates, and the pending and marked
    ones that the source no longer has. Returns the text and a Counter with the
    counts.
    """
    viejas = piezas(viejo)
    cuenta = Counter()
    usadas = set()  # indexes of pieces already handed out
    por_en, por_codigo, por_norma = {}, {}, {}
    for k, p in enumerate(viejas):
        if p.en is None:
            continue
        por_en.setdefault(p.en, k)
        if not p.marca:
            for c in p.internos:
                por_codigo.setdefault(c, []).append(k)
            por_norma.setdefault(_norma(p.en), []).append(k)

    nuevos = bloques(nuevo)
    elegida = {}  # start of the new block -> piece index
    for b in nuevos:
        k = por_en.get(b.en)
        if k is not None and k not in usadas:
            elegida[b.inicio] = k
            usadas.add(k)
            cuenta["marcados" if viejas[k].marca else "iguales"] += 1

    def una(candidatas, b):
        libres = [k for k in candidatas if k not in usadas]
        mismas = [k for k in libres if _norma(viejas[k].en) == _norma(b.en)]
        del_file = [k for k in mismas if viejas[k].file == b.file]
        if len(libres) == 1:
            return libres[0]
        return (del_file or mismas or [None])[0]

    for b in nuevos:
        if b.inicio in elegida:
            continue
        codigo = [x for x in b.texto.split("\n")[1:-1] if x.startswith("        //")]
        k = una(por_codigo.get(codigo[0], []), b) if codigo else None
        if k is None and _norma(b.en) != b.en:
            libres = [k for k in por_norma.get(_norma(b.en), []) if k not in usadas]
            k = next((k for k in libres if viejas[k].file == b.file), libres[0] if len(libres) == 1 else None)
        if k is not None:
            elegida[b.inicio] = k
            usadas.add(k)
            cuenta["pistas"] += 1

    # A pending hint with the same text as a pattern of the corpus is already
    # covered by it in play; translating it would repeat the pattern's `en`.
    patrones = {}
    for k, p in enumerate(viejas):
        if not p.marca and p.es and p.en not in base and _norma(p.en) != p.en:
            patrones.setdefault(_norma(p.en), k)
    cubiertas, protegidas = {}, set()
    for b in nuevos:
        k = patrones.get(_norma(b.en)) if _norma(b.en) != b.en else None
        if b.inicio not in elegida and k is not None:
            cubiertas[b.inicio] = "    // en = %s  // cubierto por el patrón %s" % (literal(b.en), literal(viejas[k].en))
            protegidas.add(k)
            cuenta["cubiertos"] += 1

    # Pending ones: do they rework a long old text of their file or context?
    antes = {}
    for b in nuevos:
        if b.inicio in elegida or b.inicio in cubiertas:
            continue
        mejor, r_mejor = None, 0.6
        if len(b.en) > 20:
            for k, p in enumerate(viejas):
                if (k in usadas or k in protegidas or p.marca or not p.es or len(p.en) <= 20
                        or (p.file != b.file and (p.contexto is None or p.contexto != b.contexto))):
                    continue
                sm = difflib.SequenceMatcher(None, b.en, p.en, autojunk=False)
                if sm.real_quick_ratio() < r_mejor or sm.quick_ratio() < r_mejor:
                    continue
                r = sm.ratio()
                if r > r_mejor:
                    mejor, r_mejor = k, r
        if mejor is not None:
            usadas.add(mejor)
            antes[b.inicio] = mejor
            cuenta["cambiados"] += 1

    # And if not, do they rework one from anywhere else? In a second round, so
    # that a text that moved does not take the pair of another one that is still
    # in its file. Memoria preselects by rare words: comparing everything with
    # everything is slow.
    fuera = {p.en: k for k, p in enumerate(viejas)
             if k not in usadas and k not in protegidas and not p.marca and p.es and len(p.en) > 20}
    memoria = Memoria([(en, viejas[k].es) for en, k in fuera.items()], maximo=10)
    for b in nuevos:
        if b.inicio in elegida or b.inicio in cubiertas or b.inicio in antes:
            continue
        parecidas = memoria.parecidas(b.en) if len(b.en) > 20 else []
        k = next((fuera[en] for en, _ in parecidas if fuera[en] not in usadas), None)
        if k is None:
            cuenta["nuevos"] += 1
        else:
            usadas.add(k)
            antes[b.inicio] = k
            cuenta["mudados"] += 1

    def entera(p):
        return p.previas + (["    // context: " + p.contexto] if p.contexto else []) + p.lineas

    def conservadas(file):
        res = []
        for k, p in enumerate(viejas):
            if k in usadas or p.file != file:
                continue
            usadas.add(k)
            if p.marca:
                cuenta["marcados_fuera"] += 1
            elif p.en in base:
                cuenta["fuera_por_base"] += 1
            elif not p.es:
                cuenta["pendientes_fuera"] += 1
            else:
                cuenta["conservados"] += 1
                res += entera(p)
        return res

    lineas = nuevo.split("\n")
    ini, fin = lineas.index("local pairs = [") + 1, len(lineas) - 1 - lineas[::-1].index("]")
    por_inicio = {b.inicio: b for b in nuevos}
    salida, file, i = lineas[:ini], None, ini
    while i < fin:
        linea = lineas[i]
        m = FILE_RE.match(linea)
        if m:
            if file is not None:
                salida += conservadas(file)
            file = m.group(1).strip()
            salida.append(linea)
        elif i in por_inicio:
            b = por_inicio[i]
            if i in elegida:
                p = viejas[elegida[i]]
                salida += p.previas + p.lineas
            elif i in cubiertas:
                salida.append(cubiertas[i])
            elif i in antes:
                p = viejas[antes[i]]
                salida += ["%sen=%s es=%s" % (ANTES, literal(p.en), literal(p.es))] + b.texto.split("\n") + entera(p)
            else:
                salida += b.texto.split("\n")
            i = b.fin
        else:
            salida.append(linea)
        i += 1
    if file is not None:
        salida += conservadas(file)
    # Files the new source no longer has, in the order of the old corpus.
    for f in dict.fromkeys(p.file for k, p in enumerate(viejas) if k not in usadas):
        resto = conservadas(f)
        if resto:
            salida += ["    // FILE: " + f] + resto
    return "\n".join(salida + lineas[fin:]), cuenta


SONDA_DEFS = REPO / "es_pack" / "tools" / "sq_defs_legends.nut"
DE_CONST_STRINGS = "::Const.Strings."


def defs_legends(fuente):
    """(file, constant, name, script) of each Legends 20 def, with the real defs
    loaded in sq.exe: the names Legends builds on loading do not exist as a
    literal and the extractor does not see them."""
    from check_syntax import localiza_interprete

    sq = localiza_interprete()
    if sq is None:
        sys.exit("nombres necesita un intérprete Squirrel (SQ_BIN)")
    r = subprocess.run([str(sq), str(SONDA_DEFS)], capture_output=True,
                       env={**os.environ, "LEGENDS_DIR": str(fuente)})
    salida = (r.stdout + r.stderr).decode("utf-8", "replace").replace("\r\n", "\n")
    # sq.exe exits with 0 even if the script fails: it only counts if it reached
    # the end.
    if "\nFIN\n" not in "\n" + salida:
        sys.exit("la sonda de defs no llegó al final:\n" + salida[-3000:])
    return [tuple(l.split("\t")) for l in salida.split("\n") if l.count("\t") == 3]


def por_que_no_se_ve(fuente, script):
    """None if the name of the def shows in play with that script; if not, the
    reason."""
    propio = next((p for p in (fuente / "mod_legends" / (script + ".nut"), fuente / (script + ".nut"))
                   if p.exists()), None)
    if propio is None:
        # Base game script: the name of the def only counts if a Legends hook
        # calls onCreate.
        enganche = fuente / "mod_legends" / "hooks" / (script.removeprefix("scripts/") + ".nut")
        if enganche.exists() and "onCreate(" in enganche.read_text(encoding="utf-8", errors="replace"):
            return None
        return "el nombre lo pone el script del juego base"
    texto = propio.read_text(encoding="utf-8", errors="replace")
    if "onCreate(" not in texto:
        return "el script no toma el nombre del def"
    if re.search(r"this\.m\.IsHidden\s*=\s*true", texto):
        return "oculto (m.IsHidden)"
    if re.search(r"this\.m\.Name\s*=", texto):
        return "el script pone su propio m.Name"
    return None


def nombres():
    """Takes to the Legends corpus the names of its defs that are in no corpus:
    pending if they show in play, and marked, with the reason, if they do not. If
    only the spelling of a translated pair changes ("Hold the Line" against "Hold
    the line"), it takes its translation. Returns the counts; a second pass adds
    nothing."""
    defs = defs_legends(FUENTE)
    vistos, con_es = set(), {}
    for path in (CORPUS, CORPUS_LEGENDS):
        texto = path.read_text(encoding="utf-8")
        for b in bloques(texto):
            vistos.add(b.en)
            if b.es:
                con_es.setdefault(b.en.casefold(), (b.en, b.es))
        vistos |= {ast.literal_eval(m.group(1)) for m in map(IGNORADO_RE.match, texto.split("\n")) if m}

    por_nombre = {}
    for fichero, const, nombre, script in defs:
        if nombre and not nombre.startswith(DE_CONST_STRINGS) and nombre not in vistos:
            por_nombre.setdefault(nombre, []).append((fichero, const, script))
    secciones, cuenta = {}, Counter()
    for nombre, usos in por_nombre.items():
        motivos = [por_que_no_se_ve(FUENTE, script) for _, _, script in usos]
        if all(motivos):
            secciones.setdefault(usos[0][0], []).append("    // en = %s  // %s" % (literal(nombre), motivos[0]))
            cuenta["marcados"] += 1
            continue
        fichero, const, _ = usos[motivos.index(None)]
        otra = con_es.get(nombre.casefold())
        # The translation of another spelling is valid if the first letter
        # matches: the one for "tailoring" is in lowercase, in the middle of a
        # sentence.
        es = otra[1] if otra and otra[0][:1] == nombre[:1] else ""
        cuenta["con la traducción de otra grafía" if es else "pendientes"] += 1
        secciones.setdefault(fichero, []).extend([
            "    // context: %s.%s.Name" % (fichero.removesuffix(".nut"), const),
            "    {", "        en = %s" % literal(nombre), "        es = %s" % literal(es), "    }"])
    if not secciones:
        return {}

    nuevas = []
    for fichero, lineas in secciones.items():
        nuevas += ["    // FILE: mod_legends\\!!config\\" + fichero,
                   "    // Nombres que Legends monta al cargar desde la constante del def (lotes.py nombres)."]
        nuevas += lineas
    lineas = CORPUS_LEGENDS.read_text(encoding="utf-8").split("\n")
    fin = len(lineas) - 1 - lineas[::-1].index("]")
    texto = "\n".join(lineas[:fin] + nuevas + lineas[fin:])
    dups = duplicados(texto)
    if dups:
        sys.exit("%d `en` repetidos; no se escribe nada:\n%s" % (len(dups), "\n".join(dups[:20])))
    escribir(CORPUS_LEGENDS, texto)
    return dict(cuenta)


def extraer_carpeta(carpeta, fuente):
    """Runs Rosetta's extractor over a folder of the source and returns the
    corpus.

    The version is given explicitly with -v, the tag in fuente.toml. Without it,
    the extractor takes the first mods_registerMod of the preloads, and in
    Legends 20 that is the one of mod_hooks (21.1, in !!redirect.nut): the
    version of another mod, and a float, which when compared with the "..." in
    the header of base_es.nut ran float("...") and stopped the extraction.

    The reference (-r) is base_es.nut, which is there to filter out what the base
    corpus already translates and is not an earlier version of this mod. Since
    Rosetta 0.6.0, if the reference declares a version, the extractor splits the
    output by versions: what is in the source under ">=20.0.9" and the base pairs
    the source does not have under "<20.0.9", in separate groups after the main
    one. Its version regex also takes the "..." of base_es.nut. That is why it is
    given a copy with the version empty, and the output is a single group, as
    before 0.6.0.
    """
    with tempfile.TemporaryDirectory() as tmp, tempfile.TemporaryDirectory() as tmp_ref:
        ref = Path(tmp_ref) / CORPUS.name
        ref.write_bytes(REF_VERSION_RE.sub(r'\1""', CORPUS.read_bytes().decode("utf-8"), count=1).encode("utf-8"))
        copia_extraible(carpeta, Path(tmp), [r for r in fuente["rutas"] if (carpeta / r).exists()])
        salida = subprocess.run(
            [sys.executable, str(ROSETTA_PY), ".", "-les", "--context", "-r", str(ref),
             "-v", fuente["etiqueta"]],
            cwd=tmp, capture_output=True, env={**os.environ, "PYTHONUTF8": "1"})
    sys.stderr.write(salida.stderr.decode("utf-8", "replace"))
    if salida.returncode:
        sys.exit("el extractor terminó con código %d" % salida.returncode)
    return salida.stdout.decode("utf-8").replace("\r\n", "\n")


def extraer(forzar, diferencia=False):
    if diferencia and not CORPUS_LEGENDS.exists():
        sys.exit("--diferencia necesita el corpus traducido en %s" % CORPUS_LEGENDS)
    if CORPUS_LEGENDS.exists() and not forzar and not diferencia:
        hechos = [b for b in bloques(CORPUS_LEGENDS.read_text(encoding="utf-8")) if b.es]
        if hechos:
            sys.exit("%s ya tiene %d pares traducidos; re-extraer los perdería (--forzar para hacerlo igualmente)"
                     % (CORPUS_LEGENDS.name, len(hechos)))

    fuente = tomllib.loads(FUENTE_TOML.read_text(encoding="utf-8"))
    if "zip" in fuente:
        carpetas = abrir_zips(fuente, Path(os.environ.get("DATA_DIR", "")), FUENTE)
    else:
        carpetas = [FUENTE]
        if not FUENTE.exists():
            git("clone", "--depth", "1", "--branch", fuente["etiqueta"], "--filter=blob:none",
                "--sparse", fuente["repo"], str(FUENTE))
            git("-C", str(FUENTE), "sparse-checkout", "set", *fuente["rutas"])
        head = subprocess.run(["git", "-C", str(FUENTE), "rev-parse", "HEAD"],
                              check=True, capture_output=True, text=True).stdout.strip()
        if head != fuente["commit"]:
            sys.exit("la fuente está en %s y fuente.toml fija %s; fija el commit o borra %s"
                     % (head, fuente["commit"], FUENTE))

    # The extraction runs from inside the copy with "." so that the // FILE:
    # lines stay relative (scripts\...), as in base_es.nut, and do not carry the
    # local path.
    textos = [extraer_carpeta(carpeta, fuente) for carpeta in carpetas]
    texto = unir(textos)
    del_principal = {b.en for b in bloques(textos[0])}
    for i, t in enumerate(textos[1:], start=2):
        print("pares del zip %d que no están en el principal: %d"
              % (i, len({b.en for b in bloques(t)} - del_principal)))
    texto, n = CABECERA_MOD_RE.subn(
        'mod = {id = "%s", version = "%s"}' % (fuente["mod_id"], fuente["etiqueta"]), texto)
    assert n == 1, "la cabecera del extractor ha cambiado"

    total = len(bloques(texto))
    texto, cribados = cribar(texto, ens_base())
    # With -r, different code hints converge on the same pattern of the base
    # corpus (even base_es.nut repeats it); the filter drops those. What the
    # merge needs unique is what is left.
    dups = duplicados(texto)
    if dups:
        print("\n".join(dups[:20]))
        sys.exit("%d `en` repetidos tras la criba; la fusión los necesita únicos" % len(dups))
    if CORPUS_LEGENDS != CORPUS_LEGENDS_FIJO and CORPUS_LEGENDS_FIJO.exists():
        de_legends = {b.en: b.es for b in bloques(CORPUS_LEGENDS_FIJO.read_text(encoding="utf-8")) if b.es}
        texto, n = rellenar(texto, de_legends)
        print("prerrellenados con el corpus de Legends: %d" % n)
    if diferencia:
        viejo = CORPUS_LEGENDS.read_bytes().decode("utf-8")
        texto, cuenta = sobre_corpus(texto, viejo, ens_base())
        # The corpus keeps its header (the Rosetta version guard belongs to the
        # pack, not to the extractor), with the version of the new source.
        marca = "local pairs = [\n"
        cabecera = VERSION_CORPUS_RE.sub(r"\g<1>%s\g<2>" % fuente["etiqueta"], viejo[:viejo.index(marca)], count=1)
        texto = cabecera + texto[texto.index(marca):]
        dups = duplicados(texto)
        if dups:
            print("\n".join(dups[:20]))
            sys.exit("%d `en` repetidos al llevar el corpus viejo; no se escribe nada" % len(dups))
        print("sobre el corpus viejo: %s" % ", ".join("%s %d" % kv for kv in sorted(cuenta.items())))
    resto = bloques(texto)
    escribir(CORPUS_LEGENDS, texto)
    print("pares totales: %d" % total)
    print("cribados (en base_es o pantallas): %d" % cribados)
    print("pendientes (es vacío): %d" % sum(1 for b in resto if not b.es))
    print("ya con es: %d" % sum(1 for b in resto if b.es))


# --- Batches for volunteers: traducir/<mod>/NNNN.nut ---
#
# A volunteer edits them from the GitHub web: with no .orig, they are validated
# against the corpus of their mod, and the CI (comprobar) tells the volunteer in
# Spanish what fails.

TRADUCIR = REPO / "traducir"
GUIA = "https://github.com/backmind/battle-brothers-es/blob/main/CONTRIBUTING.md#traducir-un-lote"
PARECIDA = "    // parecida: "
RECORTE = 120  # characters from each side of a similar pair
LARGO = 300  # from here on, similarity is measured by words
PALABRA_RE = re.compile(r"[a-z][a-z']{2,}")


def corpus_de(mod):
    return REPO / "es_pack" / "corpus" / ("mod_%s_es.nut" % mod)


def glosario_de(mod):
    rutas = (REPO / "es_pack" / mod / ("glosario_%s.tsv" % mod), REPO / "es_pack" / mod / "glosario_base.tsv")
    return [t for r in rutas if r.is_file() for t in leer_glosario(r)]


def recorta(s):
    """The similar text cut to fit on one line; the image of an event says
    nothing."""
    s = re.sub(r"^\[img\][^\[]*\[/img\]", "", s)
    return s if len(s) <= RECORTE else s[:RECORTE - 1].rstrip() + "…"


class Memoria:
    """Translation memory: the already translated pairs most similar to an `en`.

    The measure is that of the `// antes:` hint of sobre_corpus (SequenceMatcher,
    threshold 0.6). To avoid comparing everything with everything, the pairs that
    share the most rare words with the text are preselected first.
    """

    def __init__(self, pares, umbral=0.6, maximo=3, comunes=1500):
        self.pares = [p for p in dict.fromkeys(pares) if p[0] and p[1]]
        self.umbral, self.maximo = umbral, maximo
        indice = {}
        for i, (en, _) in enumerate(self.pares):
            for w in set(PALABRA_RE.findall(en.lower())):
                indice.setdefault(w, []).append(i)
        n = len(self.pares) or 1
        # The words found in almost every pair (the, your) do not tell anything
        # apart.
        self.indice = {w: ids for w, ids in indice.items() if len(ids) <= comunes}
        self.peso = {w: math.log(n / len(ids)) + 1 for w, ids in self.indice.items()}

    def parecidas(self, en, candidatos=40):
        puntos = Counter()
        for w in set(PALABRA_RE.findall(en.lower())):
            for i in self.indice.get(w, ()):
                puntos[i] += self.peso[w]
        res = []
        for i, _ in puntos.most_common(candidatos):
            otro, es = self.pares[i]
            if otro == en:
                continue
            # Letter by letter, one long event against another takes seconds; by
            # words, thousandths, and the similarity it measures is the same.
            a, b = (en.split(), otro.split()) if max(len(en), len(otro)) > LARGO else (en, otro)
            sm = difflib.SequenceMatcher(None, a, b, autojunk=False)
            if sm.real_quick_ratio() < self.umbral or sm.quick_ratio() < self.umbral:
                continue
            r = sm.ratio()
            if r >= self.umbral:
                res.append((r, otro, es))
        sal, vistos = [], set()
        for _, otro, es in sorted(res, key=lambda x: -x[0]):
            if es not in vistos:
                vistos.add(es)
                sal.append((otro, es))
        return sal[:self.maximo]


def se_puede_rellenar(b):
    """Is it enough to fill in the `es`? The extractor's hints (<expr>) and the
    %s of format() require turning the pair into a pattern, and that is not a
    volunteer's job."""
    es = re.sub(r"<(\w+):\w+>", r"<\1>", b.en)
    return not problemas_formales(b.en, es, b.texto.replace('        es = ""', "        es = " + literal(es), 1))


def render_publicado(n, etiqueta, lote, glosario, indice, memoria):
    """The batch for a volunteer: the one from render_lote with another header
    and, in front of each pair, its similar pairs already translated."""
    texto = render_lote(n, etiqueta, lote, glosario, indice)
    lineas = texto.split("\n")
    i = lineas.index("// GLOSARIO:")
    cabecera = ["// LOTE %04d" % n, "// %s %s" % (NOMBRE_MOD, etiqueta),
                '// Rellena cada es = "" con la traducción del en que tiene encima; puedes dejar pares vacíos.',
                "// No cambies el en ni los tokens: %name%, [color=...][/color], <...> y {a | b} van como en el inglés.",
                "// Guía: " + GUIA]
    lineas = cabecera + lineas[i:]
    por_inicio = {b.inicio: b for b in bloques("\n".join(lineas))}
    salida = []
    for k, linea in enumerate(lineas):
        if k in por_inicio:
            delante = []
            if salida and salida[-1].startswith(ANTES):
                delante.append(salida.pop())
            for en, es in memoria.parecidas(por_inicio[k].en):
                salida.append("%s%s = %s" % (PARECIDA, literal(recorta(en)), literal(recorta(es))))
            salida += delante
        salida.append(linea)
    return "\n".join(salida)


def ens_de(rutas):
    return {b.en for r in rutas for b in bloques(r.read_bytes().decode("utf-8").replace("\r\n", "\n"))}


def partir_publicar(tamano=60):
    """Spreads over traducir/<mod>/ the pending pairs that a volunteer can fill
    in and that are not already published or in an internal batch in progress."""
    carpeta = TRADUCIR / LEGENDS.name
    etiqueta = tomllib.loads(FUENTE_TOML.read_text(encoding="utf-8"))["etiqueta"]
    glosario = leer_glosario(GLOSARIO_LEGENDS) if GLOSARIO_LEGENDS.is_file() else []
    glosario += leer_glosario(GLOSARIO_BASE) if GLOSARIO_BASE.is_file() else []
    base = [(get_field(b, "en"), get_field(b, "es")) for b in load_blocks(CORPUS)]
    indice = indice_base((en, es) for en, es in base if en and es)
    texto = CORPUS_LEGENDS.read_bytes().decode("utf-8")
    publicados = sorted(carpeta.glob("[0-9][0-9][0-9][0-9].nut")) if carpeta.exists() else []
    internos = sorted(LOTES.glob("*.orig.nut")) if LOTES.exists() else []
    ocupados = ens_de(publicados + internos)
    pendientes, sin_patron = [], 0
    for b in bloques(texto):
        if b.es or b.en in ocupados:
            continue
        if se_puede_rellenar(b):
            pendientes.append(b)
        else:
            sin_patron += 1
    print("pendientes que necesitan patrón (para los lotes internos): %d" % sin_patron)
    if not pendientes:
        print("nada nuevo que publicar en %s" % carpeta)
        return
    memoria = Memoria(base + [(b.en, b.es) for b in bloques(texto)])
    lotes_ = partir_en_lotes(pendientes, max_entradas=tamano, max_palabras=tamano * 40)
    primero = max((int(p.stem) for p in publicados), default=0) + 1
    carpeta.mkdir(parents=True, exist_ok=True)
    for n, lote in enumerate(lotes_, start=primero):
        escribir(carpeta / ("%04d.nut" % n), render_publicado(n, etiqueta, lote, glosario, indice, memoria))
    print("lotes publicados: %d (%04d a %04d), %d pares" % (len(lotes_), primero, primero + len(lotes_) - 1,
                                                            len(pendientes)))


# The reasons of problemas_formales and campos_estrictos, for someone who is not
# technical.
def explica(motivo):
    m = re.match(r"(faltan|sobran) tokens (\[.*\])$", motivo)
    if m:
        tokens = ast.literal_eval(m.group(2))
        if m.group(1) == "faltan":
            return ["falta %s: cópialo igual que en el inglés" % t for t in tokens]
        return ["sobra %s: no está en el inglés; quítalo o escríbelo igual que en el inglés" % t for t in tokens]
    fijos = [
        ("[img]", "las imágenes [img]...[/img] tienen que quedar exactamente como en el inglés"),
        ("[color]", "los colores [color=...] y [/color] tienen que ser los mismos y estar en el mismo número que en el inglés"),
        ("enlaces", "en los enlaces [texto|Clave], la parte de la derecha de la barra se copia igual que en el inglés"),
        ("variantes", "las variantes {a | b} tienen que tener las mismas llaves y barras que en el inglés"),
        ("barra de variante", "pon un espacio a cada lado de cada barra | de las variantes"),
        ("captura o pista", "revisa los huecos <...>: en el es van como <nombre>, sin el «:str» o «:int» del inglés"),
        ("línea no permitida", 'esta línea no vale dentro del par: deja solo en = "..." y es = "...", y escribe las comillas del texto como \\"'),
        ("repetido", "hay una línea en o es repetida: deja solo una de cada"),
        ("falta `en` o `es`", "falta la línea en o la línea es: no las borres"),
        ("el único `mode`", 'la línea mode solo puede ser mode = "pattern", y no se añade ni se quita'),
    ]
    return [next((texto for clave, texto in fijos if motivo.startswith(clave)), motivo)]


def muestra(ruta):
    try:
        return ruta.resolve().relative_to(TRADUCIR.resolve().parent).as_posix()
    except ValueError:
        return ruta.as_posix()


@dataclass
class Referencia:
    """What a mod's batch is validated against: it is loaded once per mod, not
    per batch."""
    corpus: dict | None  # en -> Bloque of the mod's corpus; None if the mod has no corpus
    base: set
    glosario: list


def referencia(mod, base):
    ruta = corpus_de(mod)
    if not ruta.is_file():
        return Referencia(None, base, [])
    return Referencia({b.en: b for b in bloques(ruta.read_bytes().decode("utf-8"))}, base, glosario_de(mod))


def referencias():
    """Referencia of each mod, loaded the first time it is asked for; the base
    corpus, only once."""
    base, cache = [], {}

    def de(mod):
        if mod not in cache:
            if not base:
                base.append(ens_base())
            cache[mod] = referencia(mod, base[0])
        return cache[mod]
    return de


def comprobar_lote(ruta, mod, sin_fusionar=False, ref=None):
    """(errors, warnings) of a published batch, as "file:line: message"."""
    errores, avisos = [], []
    ref = ref or referencia(mod, ens_base())
    if ref.corpus is None:
        return ["%s:1: la carpeta %s no es la de ningún mod con corpus" % (muestra(ruta), mod)], []
    texto = ruta.read_bytes().decode("utf-8").replace("\r\n", "\n")
    lineas = texto.split("\n")
    del_corpus, base, glosario = ref.corpus, ref.base, ref.glosario
    donde = lambda i: "%s:%d: " % (muestra(ruta), i + 1)
    for i, linea in enumerate(lineas):
        if IGNORADO_RE.match(linea):
            errores.append(donde(i) + "este par se ha vuelto comentario: deja el bloque { en ... es ... } como estaba")
    for b in bloques(texto):
        sub = b.texto.split("\n")
        i = b.inicio + next((k for k, x in enumerate(sub) if x.startswith("        es")), 0)
        campos, motivo = campos_estrictos(b.texto)
        if motivo:
            errores += [donde(i) + x for x in explica(motivo)]
            continue
        en, es = campos["en"], campos["es"]
        c = del_corpus.get(en)
        if c is None:
            errores.append(donde(i) + "no cambies la línea en: cópiala tal cual estaba en el lote")
            continue
        if ("mode" in campos) != ("mode" in (campos_estrictos(c.texto)[0] or {})):
            errores.append(donde(i) + 'no añadas ni quites la línea mode = "pattern": déjala como estaba')
            continue
        if not es or c.es == es:
            continue
        if c.es:
            errores.append(donde(i) + "este texto ya está traducido en el corpus como %s: deja el es vacío" % literal(c.es))
            continue
        if sin_fusionar:
            errores.append(donde(i) + "esta traducción aún no está en el corpus: falta `lotes.py fusionar --publicados`")
        if en in base:
            errores.append(donde(i) + "este texto ya lo traduce el juego base: deja el es vacío")
        limpio = "    {\n%s        en = %s\n        es = %s\n    }" % (
            '        mode = "pattern"\n' if "mode" in campos else "", literal(en), literal(es))
        errores += [donde(i) + x for p in problemas_formales(en, es, limpio) for x in explica(p)]
        for t in terminos_en(en, glosario):
            if t.es and not forma_flexible(t.es).search(plegar(es)):
                avisos.append(donde(i) + "aviso: el glosario traduce «%s» como «%s»; úsalo si encaja aquí" % (t.en, t.es))
    return errores, avisos


def lotes_publicados(rutas=None):
    """(path, mod) of each batch; the mod is the name of its folder."""
    rutas = [Path(r) for r in rutas] if rutas else sorted(TRADUCIR.glob("*/[0-9][0-9][0-9][0-9].nut"))
    return [(r, r.resolve().parent.name) for r in rutas]


def comprobar(rutas=None, sin_fusionar=False):
    """Reviews the published batches without writing anything; 0 if all of them
    are valid."""
    n_err = n_av = 0
    todos = lotes_publicados(rutas)
    de = referencias()
    for ruta, mod in todos:
        errores, avisos = comprobar_lote(ruta, mod, sin_fusionar, de(mod))
        for x in errores + avisos:
            print(x)
        n_err, n_av = n_err + len(errores), n_av + len(avisos)
    print("lotes comprobados: %d; errores: %d; avisos: %d" % (len(todos), n_err, n_av))
    return 1 if n_err else 0


def trozos_lote(texto):
    """Header of the batch and, per pair, its `// FILE:`, the lines in front of
    it (context, base, parecida, antes) and the block."""
    lineas = texto.split("\n")
    primero = next((i for i, x in enumerate(lineas) if FILE_RE.match(x)), len(lineas))
    trozos, desde = [], primero
    for b in bloques(texto):
        trozos.append((b.file, [x for x in lineas[desde:b.inicio] if not FILE_RE.match(x)], b))
        desde = b.fin + 1
    return lineas[:primero], trozos


def rehacer_lote(cabecera, trozos):
    salida, file = list(cabecera), None
    for f, delante, b in trozos:
        if f != file:
            salida.append("    // FILE: " + f)
            file = f
        salida += delante + b.texto.split("\n")
    return "\n".join(salida) + "\n"


def fusionar_publicados():
    """Takes to the corpus the filled-in pairs of traducir/ and removes them from
    the batch; the empty ones that the corpus no longer has pending go too. A
    batch that does not pass comprobar is not touched. Deletes any batch left
    with no pairs."""
    fallidos, base = 0, ens_base()
    for ruta, mod in lotes_publicados():
        # The corpus is read again for each batch: the previous one may have
        # changed it.
        errores, _ = comprobar_lote(ruta, mod, ref=referencia(mod, base))
        if errores:
            print("\n".join(errores))
            print("%s: no se fusiona hasta corregirlo" % muestra(ruta))
            fallidos += 1
            continue
        corpus = corpus_de(mod)
        ctexto = corpus.read_bytes().decode("utf-8")
        clineas = ctexto.split("\n")
        pendientes = {b.en: b for b in bloques(ctexto) if not b.es}
        cabecera, trozos = trozos_lote(ruta.read_bytes().decode("utf-8").replace("\r\n", "\n"))
        quedan, cambios = [], []
        for t in trozos:
            b = t[2]
            destino = pendientes.get(b.en)
            if destino is None:
                continue  # already translated in the corpus, with this es or by another route
            if not b.es:
                quedan.append(t)
                continue
            i = destino.inicio + next(k for k, x in enumerate(destino.texto.split("\n")) if x == '        es = ""')
            cambios.append((i, "        es = " + literal(b.es), destino.inicio - 1 if clineas[destino.inicio - 1].startswith(ANTES) else None))
        for i, linea, antes in sorted(cambios, reverse=True):
            clineas[i] = linea
            if antes is not None:
                del clineas[antes]
        if cambios:
            escribir(corpus, "\n".join(clineas))
        if quedan:
            escribir(ruta, rehacer_lote(cabecera, quedan))
        else:
            ruta.unlink()
        print("%s: %d al corpus, %d pendientes en el lote%s" % (muestra(ruta), len(cambios), len(quedan),
                                                               "" if quedan else " (borrado)"))
    return 1 if fallidos else 0


def main(argv=None):
    argv = sys.argv[1:] if argv is None else argv
    if argv[:1] == ["--mod"] and len(argv) > 1:
        usar_mod(argv[1])
        argv = argv[2:]
    if argv[:1] == ["partir"] and "--publicar" in argv:
        tamano = int(argv[argv.index("--tamano") + 1]) if "--tamano" in argv else 60
        partir_publicar(tamano)
    elif argv[:1] == ["comprobar"]:
        sys.exit(comprobar([a for a in argv[1:] if a != "--sin-fusionar"], "--sin-fusionar" in argv))
    elif argv[:2] == ["fusionar", "--publicados"]:
        sys.exit(fusionar_publicados())
    elif argv[:1] == ["extraer"]:
        extraer(forzar="--forzar" in argv, diferencia="--diferencia" in argv)
    elif argv[:1] == ["nombres"]:
        cuenta = nombres()
        print("nombres de los defs: %s" % (", ".join("%s %d" % kv for kv in sorted(cuenta.items()))
                                           or "nada que añadir"))
    elif argv[:1] == ["partir"]:
        partir()
    elif argv[:1] == ["fusionar"] and len(argv) == 2:
        sys.exit(fusionar(int(argv[1])))
    elif argv[:1] == ["dudas"]:
        dudas()
    elif argv[:1] == ["aplicar-glosario"]:
        print("pares rellenados con el glosario: %d" % aplicar_glosario())
    elif argv[:1] in (["glosario-base"], ["terminos"]):
        res = glosario_base() if argv[0] == "glosario-base" else terminos()
        print("términos: %d" % len(res))
        for cat, n in Counter(t.categoria for t in res).most_common():
            print("  %-10s %5d" % (cat, n))
    else:
        sys.exit(__doc__)


if __name__ == "__main__":
    main()
