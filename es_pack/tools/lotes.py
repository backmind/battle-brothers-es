"""Prepara la traducción por lotes de un mod grande (Legends, Stronghold).

Uso:
    PYTHONUTF8=1 uv run python es_pack/tools/lotes.py [--mod legends|stronghold] <orden>

Sin --mod trabaja con Legends. Cada mod tiene su carpeta es_pack/<mod>/ y su
corpus es_pack/corpus/mod_<mod>_es.nut; las rutas de abajo son las de Legends.

  extraer [--forzar]  clona la fuente fijada en es_pack/legends/fuente.toml
            (o abre los zips que fija, en DATA_DIR y con su sha256: el
            mod y sus addons, cada uno por separado, y une sus pares),
            saca el corpus con el extractor de Rosetta y criba lo que ya
            traduce base_es.nut: Rosetta tiene una sola tabla por idioma con el
            `en` como clave, así que un `en` repetido entre corpus sobra en el
            mejor caso y, en el peor, pisa al del base. Se niega si el corpus
            ya tiene traducciones.
  extraer --diferencia  igual, sobre el corpus ya traducido de la versión
            anterior (sobre_corpus): conserva lo traducido, pone `// antes:`
            con el par viejo delante de cada texto retocado (el par viejo
            sigue detrás) y deja pendiente solo lo nuevo. Para subir de
            versión del mod; después, nombres.
  nombres           Legends 20: lleva al corpus los nombres que monta al cargar
            desde la constante de cada def (habilidades, efectos, ventajas,
            trasfondos, oficios y rasgos) y que no están en ningún corpus;
            los lee de los defs reales con sq.exe (sq_defs_legends.nut).
  glosario-base     términos de base_es.nut -> es_pack/legends/glosario_base.tsv
  terminos          términos de Legends sin traducir -> glosario_legends.tsv
  aplicar-glosario  rellena en el corpus los pares que son un término traducido
  partir            reparte los pares pendientes en es_pack/legends/lotes/
  fusionar N        devuelve el lote N al corpus si pasa la validación
  dudas             lista los `// DUDA:` de los lotes

Orden de trabajo: terminos, traducir y revisar el TSV, aplicar-glosario,
partir, traducir lotes (es_pack/legends/BRIEF.md), fusionar.

Lotes para voluntarios, en traducir/<mod>/ (versionados, sin .orig; los edita
cualquiera desde la web de GitHub):
  partir --publicar [--tamano N]  publica los pendientes que basta con
            rellenar (sin pistas que convertir), que no estén ya publicados
            ni en un lote interno; N pares por lote (60). Cada par lleva hasta
            tres `// parecida:` con los pares ya traducidos más parecidos.
  comprobar [--sin-fusionar] [rutas]  revisa los lotes (todos sin rutas; el
            mod sale de la carpeta) sin escribir nada: cada es relleno pasa las
            reglas de fusionar y su en sigue en el corpus, pendiente o con el
            mismo es. Con --sin-fusionar falla también si queda un aporte que
            el corpus aún no tiene (la release lo pasa).
  fusionar --publicados  lleva al corpus los pares rellenos, los quita del
            lote y borra el lote que se queda vacío.

El corpus es la fuente de verdad; todo se escribe por bytes y en LF.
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
# El de Legends aunque se trabaje con otro mod: sus `en` compartidos se
# prerrellenan con el mismo `es` (la tabla de Rosetta es una por idioma).
CORPUS_LEGENDS_FIJO = CORPUS_LEGENDS
ROSETTA_PY = REPO / "vendor" / "rosetta" / "rosetta.py"
SIN_COMMIT = "<sin fijar>"

FILE_RE = re.compile(r"^\s*// FILE: (.+)$")
CONTEXT_RE = re.compile(r"^\s*// context: (.+)$")
EN_LINEA_RE = re.compile(r'^\s*en = ("(?:[^"\\]|\\.)*")\s*$', re.M)
# La cabecera que escribe el extractor: id "mod_" hasta Rosetta 0.5, "mod_..."
# desde la 0.6.0.
CABECERA_MOD_RE = re.compile(r'mod = \{id = "mod_(?:\.\.\.)?", version = "[^"]*"\}')
# La versión de la cabecera de un corpus, para vaciarla en la referencia.
REF_VERSION_RE = re.compile(r'(\bmod\s*=\s*\{[^}]*\bversion\s*=\s*)"[^"]*"')
# La versión en la cabecera del corpus de un mod, que conserva la suya.
VERSION_CORPUS_RE = re.compile(r'(\bmod = \{id = "[^"]*", version = ")[^"]*(")')
# Fuera del bloque, como `// base:`: dentro, get_field leería su en= como el del par.
ANTES = "    // antes: "


@dataclass
class Bloque:
    file: str
    inicio: int  # líneas inicio..fin inclusive, 0-based, del texto partido por \n
    fin: int
    texto: str
    en: str | None
    es: str | None
    contexto: str | None = None  # la línea `// context:` del extractor, si la hay
    antes: str | None = None  # la línea `// antes:` de extraer --diferencia, si la hay


def bloques(texto):
    """Los pares del corpus con el `// FILE:` del que salen.

    Cuenta con el formato que emite el extractor: cada par abre con una línea
    que es exactamente "    {" y cierra con la siguiente "    }".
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
    """Identificador de pantalla de evento o contrato ("Success5", "Nest1"):
    no se muestra, y traducirlo como literal global rompería el evento."""
    return bool(PANTALLA_RE.search(b.contexto or "")) and bool(re.fullmatch(r"[A-Za-z][A-Za-z0-9]*", b.en))


PANTALLA_RE = re.compile(r"setScreen\(\)|Screens\.hook\(\)")
# "Unit.RF.BanditThug", "UnitBlock.RF.Bandit": claves de Dynamic Spawns (Reforged).
IDENTIFICADOR_RE = re.compile(r"[A-Za-z_]\w*(?:\.[A-Za-z_]\w*)+")


def es_identificador(en):
    """Clave con puntos y sin espacios, que el juego no muestra nunca."""
    return bool(IDENTIFICADOR_RE.fullmatch(en))


def cribar(texto, base):
    """Cambia por `// en = "..."` cada par cuyo `en` ya traduce base_es.nut
    o que es un identificador (de pantalla o con puntos)."""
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


# Grupos de un par corto según su `// context:`. Las listas de nombres siguen
# la convención de la 1.0 (nombres opacos tal cual, transparentes traducidos)
# y no entran en el glosario; los términos son nombres de cosas del juego.
LISTA_RE = re.compile(r"Names|NameList|Mottos|Titles\b|\.extend\(\)|Array\.rand")
# Table\.merge\(\)\.\w+$: Reforged define sus nombres de ventaja con
# ::MSU.Table.merge(::Const.Strings.PerkName, {RF_Tempo = "Tempo"}).
TERMINO_RE = re.compile(r"\.m\.Name$|\(\)\.Name$|PerkName\.|EntityType\.addNew|\.m\.Title$|setTitle|LegendArmorLayers|\.Name$"
                        r"|Table\.merge\(\)\.\w+$")
MARCAS_RE = re.compile(r"[%<\[{]")
ESPACIOS_RAROS_RE = re.compile(r"[\t\n\r]")  # romperían el TSV del glosario

CATEGORIAS = [("perk", "perk"), ("backgrounds/", "trasfondo"), ("traits/", "rasgo"),
              ("injury", "lesion"), ("skills/", "habilidad"), ("items/", "objeto"),
              ("entity/", "entidad"), ("faction", "faccion"), ("scenarios/", "origen"),
              ("retinue", "seguidor"), ("contracts/", "contrato"), ("runes_", "objeto")]
# Listas de nombres y frases del base que no son terminología (sin `// context:`
# en base_es.nut, se reconocen por la ruta).
RUTAS_SIN_TERMINOS = ("character_names.nut", "world_location_names.nut",
                      "\\settlements\\", "\\enemies\\alp.nut")
GLOSARIO_BASE = LEGENDS / "glosario_base.tsv"
GLOSARIO_LEGENDS = LEGENDS / "glosario_legends.tsv"
NOMBRE_MOD = "Legends"


def usar_mod(mod):
    """Apunta las rutas de trabajo a es_pack/<mod>/ y a su corpus."""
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
    """Candidato a término: literal corto con mayúscula inicial y sin marcas."""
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
    """Por el contexto si lo dice (las tablas *Defs de Legends viven en
    config/), y si no por la ruta."""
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
    """Términos del glosario presentes en `texto`, en orden de aparición.

    Distingue mayúsculas (en los tooltips de Legends los términos van
    capitalizados) y deja que un término largo tape a los cortos que contiene.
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
    """Una alternancia del más largo al más corto: en cada posición casa el
    término más largo, y lo que tapa ya no lo ve uno más corto."""
    orden = sorted(set(ens), key=len, reverse=True)
    patron = re.compile(r"(?<![\w'])(%s)(?![\w'])" % "|".join(map(re.escape, orden)))
    return patron, {en: i for i, en in enumerate(ens)}


MITAD_DE_FRASE_RE = re.compile(r"(?<=[a-z0-9,] )([A-Z][\w']*(?: [A-Z][\w']*)*)")


MINUSCULA_RE = re.compile(r"\b[a-z][\w']*(?: [a-z][\w']*){0,3}")


def usos_a_mitad_de_frase(textos):
    """(mayúsculas, minúsculas): cuántas veces sale cada secuencia de hasta 4
    palabras capitalizada a mitad de frase, que es como el juego escribe sus
    términos ("gain 10 Fatigue"), y cuántas en minúscula."""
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
    """Filtra del glosario base lo que despistaría al agente: fragmentos de
    nombres compuestos ("Ancient" -> "ancestral") y palabras corrientes, que
    el texto escribe más en minúscula que con mayúscula a mitad de frase
    ("The", y "Armor" -> "Armadura de trol", que solo vale para un objeto)."""
    if t.es[:1].islower():
        return False
    if t.categoria != "general" and " " in t.en:
        return True
    mayus, minus = usos
    # 1 de cada 4 basta: "Resolve" va 19 veces con mayúscula y 40 sin ella;
    # "Armor" 53 y 411, "The" 5 y 27.291.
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
    # Los ya traducidos (de la versión anterior del mod) se quedan: siguen
    # sirviendo en la cabecera de cada lote.
    res = [t for t in leer_glosario(GLOSARIO_LEGENDS) if t.es] if GLOSARIO_LEGENDS.exists() else []
    vistos = {t.en for t in res}
    for b in bloques(CORPUS_LEGENDS.read_text(encoding="utf-8")):
        # Los títulos de pantalla de los eventos son prosa, no terminología.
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
    """Pares (en, es) del base agrupados por sus tres primeras palabras."""
    indice = {}
    for en, es in pares:
        indice.setdefault(_arranque(en), []).append((en, es))
    return indice


def pista_base(en, indice):
    """El texto del base que Legends retocó, si lo hay: mismo arranque y al
    menos un 75 % de parecido.

    shortcut: solo ve retoques que conservan las tres primeras palabras;
    ampliar si al traducir aparecen textos retocados sin pista.
    """
    if len(en) <= 20:
        return None
    candidatos = [(difflib.SequenceMatcher(None, en, b).ratio(), b, es)
                  for b, es in indice.get(_arranque(en), [])]
    mejor = max(candidatos, default=None)
    return (mejor[1], mejor[2]) if mejor and mejor[0] >= 0.75 else None


def partir_en_lotes(pendientes, max_entradas=150, max_palabras=6000):
    """Lotes por frontera de `// FILE:`; un fichero que solo ya pasa un límite
    se parte entre pares."""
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
    """El lote como lo verá el agente: cabecera con los términos del glosario
    que aparecen en él y los pares tal cual están en el corpus, cada uno con
    su `// FILE:`, su `// context:` y, si retoca un texto del base, su pista."""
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


# Tokens de pronombre inglés de Legends (z_legends_language.nut): "%their%"
# es "su" sin token, así que el español puede omitirlos.
PRONOMBRE_EN_RE = re.compile(
    r"^%(?:they|them|their|theirs|themselves|person|people|swordsman|noble|sibling|sib|child|offspring"
    r"|partner|viscount)(_\w+)?%$", re.I)
# Claves castellanas que el pack añade a PronounTable (neutro = masculino):
# o/a, él/ella, lo/la, un/una, hombre/mujer, el/la (art), del/de la, al/a la,
# ese/esa, y para Legends 20 pareja (esposa/esposo) y vizconde/vizcondesa.
# Sin "%El%": Legends pone la mayúscula byte a byte y no sabe con la "é".
TOKEN_ES_RE = re.compile(r"^%(?:o|el|lo|Lo|un|Un|hombre|Hombre|art|Art|del|Del|al|Al|ese|Ese"
                         r"|pareja|Pareja|vizconde|Vizconde)(_\w+)?%$")


def token_es_valido(token, en_tokens):
    """Un token castellano de género vale si el inglés trae un pronombre
    del mismo personaje (mismo sufijo): solo entonces Legends lo rellena."""
    m = TOKEN_ES_RE.match(token)
    sufijos = {p.group(1) for p in map(PRONOMBRE_EN_RE.match, en_tokens) if p}
    return bool(m) and m.group(1) in sufijos
IGNORADO_RE = re.compile(r'^    // en = ("(?:[^"\\]|\\.)*")(.*)$')
COLOR_RE = re.compile(r"\[color=")
# [Resolve|Concept.Bravery], [$ $|Perk+perk_nimble]: enlaces de Nested Tooltips.
ENLACE_RE = re.compile(r"\[([^\[\]|]+)\|([A-Za-z]\w*[.+][^\[\]|]*)\]")


@dataclass
class Ignorado:
    """Un par que el agente pasó a `// en = "..."` (cadena interna)."""
    en: str
    linea: str


def entradas_lote(texto):
    """Pares e ignorados del lote, en su orden."""
    texto = texto.replace("\r\n", "\n")
    entradas = {b.inicio: b for b in bloques(texto)}
    for i, linea in enumerate(texto.split("\n")):
        m = IGNORADO_RE.match(linea)
        if m:
            entradas[i] = Ignorado(get_field("en = " + m.group(1), "en"), linea)
    return [entradas[i] for i in sorted(entradas)]


def forma_flexible(es):
    """Regex que acepta `es` con otra flexión de género o número.

    shortcut: tolera sufijos (hacha/hachas, rojo/roja), no plurales
    irregulares; solo produce avisos.
    """
    partes = []
    for palabra in plegar(es).split():
        raiz = re.sub(r"[aeos]{1,2}$", "", palabra) if len(palabra) > 3 else palabra
        partes.append(re.escape(raiz) + r"\w{0,3}")
    # (?<!\w) y (?!\w), no \b: un término que acaba en puntuación («Sigamos.»)
    # no tiene límite de palabra detrás.
    return re.compile(r"(?<!\w)" + r"\W+".join(partes) + r"(?!\w)")


def plegar(texto):
    return unicodedata.normalize("NFKD", texto).encode("ascii", "ignore").decode().lower()


def problemas_formales(en, es, texto):
    """Lo que rompería el par en el juego, como lista de motivos."""
    res = []
    # Por presencia, no por número, como checks.py: repetir o ahorrar un
    # nombre es castellano; quitarlo del todo o inventarlo, no.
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
    # Enlaces de Nested Tooltips: la clave se copia tal cual, y el texto también
    # si lleva `$` (lo rellena el juego con el nombre de lo enlazado). Su barra
    # no es de variante.
    # Una captura dentro de la clave va con tipo en el en y sin él en el es.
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


# Dentro de un bloque editado solo caben comentarios y estas tres claves, una
# vez cada una, con los escapes que entiende Squirrel. Una comilla sin escapar
# o una clave plural/split/use mal puesta tumbaría la carga de todo el corpus.
CAMPO_RE = re.compile(r'^        (en|es|mode) = ("(?:[^"\\]|\\[\\"nt]|\\x[0-9a-fA-F]{2})*")$')


def campos_estrictos(texto):
    """({clave: valor}, None) o (None, motivo) para las líneas de un bloque."""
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


# Huecos seguidos, sin texto entre ellos, cuentan como uno: el runtime no admite
# dos :str pegados (artículo y nombre) ni un <br> literal en un patrón, así que
# "<name><br>is" solo se puede escribir como "<x:str>is".
HUECO_RE = re.compile(r"(?:<[^>]*>|%s(?!\w))+")
CAPTURA_RE = re.compile(r"<\w+:\w+>")


def es_conversion(orig, nuevo):
    """¿`nuevo` es `orig` con cada hueco (pista <expr> o %s de format(), o una
    racha de ellos pegados) pasado a un tramo con al menos una captura? El texto
    entre huecos no cambia; dentro del tramo cabe texto literal, como el de un
    color: <o:tag>texto<c:tag>."""
    partes = HUECO_RE.split(orig)
    if len(partes) == 1:
        return False
    m = re.fullmatch("(.+?)".join(map(re.escape, partes)), nuevo, re.S)
    return bool(m) and all(CAPTURA_RE.search(g) for g in m.groups())


def validar(orig, nuevo, base, glosario):
    """(errores, avisos) del lote editado frente a su original."""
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
        # Una pista se convierte en patrón sin tocar el texto que la rodea.
        # Las pistas del extractor (<expr>) y el %s de format() son huecos que el patrón captura.
        # format() deja en partida un solo `%` donde el código escribe `%%`: el
        # `en` puede llevar ya el `%` que se ve, para que el patrón case.
        en_visto = o.en.replace("%%", "%")
        # Dentro del tramo de una pista cabe texto literal (es_conversion).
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
    """Lleva el lote n al corpus si pasa `validar`; si no, no escribe nada."""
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
        # La pista `// antes:` ya ha servido: sale del corpus con el par traducido.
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
    """Rellena con el glosario de Legends ya traducido los pares pendientes
    que son exactamente un término."""
    fijados = {t.en: t.es for t in leer_glosario(GLOSARIO_LEGENDS) if t.es}
    texto, n = rellenar(CORPUS_LEGENDS.read_bytes().decode("utf-8"), fijados)
    escribir(CORPUS_LEGENDS, texto)
    return n


def rellenar(texto, fijados):
    """Pone el `es` de `fijados` en los pares pendientes con ese `en`."""
    lineas = texto.split("\n")
    n = 0
    for b in bloques(texto):
        if not b.es and b.en in fijados:
            i = next(i for i in range(b.inicio, b.fin + 1) if lineas[i] == '        es = ""')
            lineas[i] = "        es = %s" % literal(fijados[b.en])
            n += 1
    return "\n".join(lineas), n


def desverbatim(codigo):
    """Pasa cada cadena verbatim de Squirrel (@"...", con "" por comilla y
    saltos de línea reales) a una cadena normal equivalente.

    shortcut: el extractor de Rosetta 0.5.0 no tokeniza @"..." y descarta el
    fichero entero (perk_strings.nut, runes_*.nut); quitar esto cuando
    upstream lo soporte.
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
    """Copia los .nut de la fuente con las cadenas verbatim convertidas."""
    for ruta in rutas:
        for f in (origen / ruta).rglob("*.nut"):
            dest = destino / f.relative_to(origen)
            dest.parent.mkdir(parents=True, exist_ok=True)
            crudo = f.read_bytes()
            try:
                codigo = crudo.decode("utf-8")
            except UnicodeDecodeError:
                # Stronghold 2.18.1 tiene una raya en cp1252 (0x97) en un
                # contrato; en partida ese texto lleva el byte crudo.
                print("aviso: %s no es UTF-8; se lee como cp1252" % f.relative_to(origen), file=sys.stderr)
                codigo = crudo.decode("cp1252")
            dest.write_bytes(desverbatim(codigo).encode("utf-8"))


def escribir(path, texto):
    path.write_bytes(texto.replace("\r\n", "\n").encode("utf-8"))


def git(*args):
    subprocess.run(["git", *args], check=True)


def abrir_zips(fuente, carpeta, destino):
    """Comprueba el sha256 de cada zip de fuente.toml y, si `destino` no
    existe, extrae cada uno en su subcarpeta (destino/1, destino/2...).
    `zip` y `sha256` son un texto o dos listas paralelas: el mod principal
    y sus addons. Devuelve las subcarpetas en el orden de fuente.toml.
    Un solo zip dado como texto se extrae en `destino` mismo, como hacía
    Stronghold antes de admitir addons."""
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
    # Una fuente que quedó de la versión anterior se extraería como si fuera la
    # nueva, sin ningún aviso.
    for nombre, sub in zip(zips, carpetas):
        with zipfile.ZipFile(carpeta / nombre) as zf:
            for n in zf.namelist():
                if not n.endswith("/") and not ((sub / n).is_file() and (sub / n).read_bytes() == zf.read(n)):
                    sys.exit("%s no es la de %s (difiere %s): apártala y repite" % (sub, nombre, n))
    return carpetas


def unir(textos):
    """Une las salidas del extractor de varias fuentes (el mod y sus addons).

    Rosetta busca por el `en` y no por fichero: un addon que sustituye un
    fichero del principal no quita sus textos, que siguen saliendo sin el
    addon. Se quedan todos los pares del primero; de cada fuente siguiente,
    los que traen un `en` nuevo, con su `// FILE:` y su contexto.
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
        # Un // FILE: que se ha quedado sin pares sobra.
        cuerpo = [l for i, l in enumerate(cuerpo)
                  if not (FILE_RE.match(l) and (i + 1 == len(cuerpo) or FILE_RE.match(cuerpo[i + 1])))]
        vistos |= {b.en for b in bloques(texto)}
        nuevas += cuerpo
    return "\n".join(lineas[:cierre] + nuevas + lineas[cierre:])


@dataclass
class Pieza:
    """Un par del corpus viejo (bloque o marcado `// en = ...`) con los
    comentarios sueltos que lo preceden, para llevarlo entero a la extracción nueva."""
    file: str
    previas: list
    lineas: list
    contexto: str | None
    en: str | None
    es: str | None
    marca: bool
    internos: frozenset  # comentarios dentro del bloque (el código del extractor entre ellos)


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
            pass  # se recalcula
        elif linea == "    {":
            j = lineas.index("    }", i)
            t = "\n".join(lineas[i:j + 1])
            internos = frozenset(x for x in lineas[i + 1:j] if x.startswith("        //"))
            res.append(Pieza(file, sueltos, lineas[i:j + 1], contexto, get_field(t, "en"), get_field(t, "es"),
                             False, internos))
            sueltos, contexto, i = [], None, j
        elif marca:
            propias = [linea]
            # El motivo puede ir en la línea siguiente (`// en base_es`), salvo
            # que esa línea sea el comentario suelto de un bloque que viene detrás.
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
    """El texto con cada hueco (pista, captura o %s) reducido a <>."""
    return HUECO_RE.sub("<>", en)


def sobre_corpus(nuevo, viejo, base):
    """La extracción nueva (ya cribada) con lo traducido del corpus viejo.

    Cada par nuevo toma, por este orden, el par viejo con su mismo `en`, el
    que trae el mismo código del extractor (una pista ya convertida en patrón)
    o el patrón cuyo texto solo difiere en los huecos (cambió el código de la
    pista, no el texto). Lo que queda pendiente y se parece a un par viejo de
    su fichero o contexto (o, si no lo hay, de cualquier otro: Sellswords 9
    mudó sus carpetas) lleva delante `// antes:` con ese par, que sigue
    justo detrás: a veces es el mismo texto ampliado a mano a un patrón que aún
    hace falta. Los pares viejos sin pareja se conservan al final de su fichero:
    Legends 20 genera en ejecución nombres que ya no están como literal.
    Fuera quedan los que ahora traduce el base, los pendientes y los marcados
    que la fuente ya no tiene. Devuelve el texto y un Counter con las cuentas.
    """
    viejas = piezas(viejo)
    cuenta = Counter()
    usadas = set()  # índices de piezas ya repartidas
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
    elegida = {}  # inicio del bloque nuevo -> índice de pieza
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

    # Una pista pendiente con el mismo texto que un patrón del corpus ya la
    # cubre en partida; traducirla repetiría el `en` del patrón.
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

    # Pendientes: ¿retocan un texto viejo largo de su fichero o contexto?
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

    # Y si no, ¿retocan uno de cualquier otro sitio? En una segunda vuelta, para
    # que un texto mudado no se lleve el par de otro que sigue en su fichero.
    # Memoria preselecciona por palabras raras: compararlo todo con todo tarda.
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
    # Ficheros que la fuente nueva ya no tiene, en el orden del corpus viejo.
    for f in dict.fromkeys(p.file for k, p in enumerate(viejas) if k not in usadas):
        resto = conservadas(f)
        if resto:
            salida += ["    // FILE: " + f] + resto
    return "\n".join(salida + lineas[fin:]), cuenta


SONDA_DEFS = REPO / "es_pack" / "tools" / "sq_defs_legends.nut"
DE_CONST_STRINGS = "::Const.Strings."


def defs_legends(fuente):
    """(fichero, constante, nombre, script) de cada def de Legends 20, con los
    defs reales cargados en sq.exe: los nombres que Legends monta al cargar no
    están como literal y el extractor no los ve."""
    from check_syntax import localiza_interprete

    sq = localiza_interprete()
    if sq is None:
        sys.exit("nombres necesita un intérprete Squirrel (SQ_BIN)")
    r = subprocess.run([str(sq), str(SONDA_DEFS)], capture_output=True,
                       env={**os.environ, "LEGENDS_DIR": str(fuente)})
    salida = (r.stdout + r.stderr).decode("utf-8", "replace").replace("\r\n", "\n")
    # sq.exe sale con 0 aunque el script falle: vale solo si llegó al final.
    if "\nFIN\n" not in "\n" + salida:
        sys.exit("la sonda de defs no llegó al final:\n" + salida[-3000:])
    return [tuple(l.split("\t")) for l in salida.split("\n") if l.count("\t") == 3]


def por_que_no_se_ve(fuente, script):
    """None si el nombre del def sale en partida con ese script; si no, el motivo."""
    propio = next((p for p in (fuente / "mod_legends" / (script + ".nut"), fuente / (script + ".nut"))
                   if p.exists()), None)
    if propio is None:
        # Script del juego base: el nombre del def solo cuenta si un enganche
        # de Legends llama a onCreate.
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
    """Lleva al corpus de Legends los nombres de sus defs que no están en
    ningún corpus: pendientes los que salen en partida y marcados, con su
    motivo, los que no. Si solo cambia la grafía de un par traducido («Hold
    the Line» frente a «Hold the line»), toma su traducción. Devuelve las
    cuentas; una segunda pasada no añade nada."""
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
        # La traducción de otra grafía vale si la inicial coincide: la de
        # "tailoring" va en minúscula, en medio de una frase.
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
    """Pasa el extractor de Rosetta por una carpeta de la fuente y devuelve el corpus.

    La versión va explícita con -v, la etiqueta de fuente.toml. Sin ella, el
    extractor toma el primer mods_registerMod de los preloads, y en Legends 20
    es el de mod_hooks (21.1, en !!redirect.nut): una versión de otro mod, y
    flotante, que al compararla con la «...» de la cabecera de base_es.nut
    hacía float("...") y paraba la extracción.

    La referencia (-r) es base_es.nut, que sirve para cribar lo que el base ya
    traduce y no es una versión anterior de este mod. Desde Rosetta 0.6.0, si la
    referencia declara versión, el extractor reparte la salida por versiones:
    lo de la fuente bajo ">=20.0.9" y los pares del base que la fuente no tiene
    bajo "<20.0.9", en grupos aparte detrás del principal. Su regex de versión
    toma también la «...» de base_es.nut. Por eso se le pasa una copia con la
    versión vacía, y la salida es un único grupo, como antes de 0.6.0.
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

    # Se extrae desde dentro de la copia con "." para que los // FILE: queden
    # relativos (scripts\...), como en base_es.nut, y no con la ruta local.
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
    # Con -r, pistas de código distintas confluyen en el mismo patrón del base
    # (hasta base_es.nut lo repite); esos caen en la criba. Lo que la fusión
    # necesita único es lo que queda.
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
        # El corpus conserva su cabecera (la guarda de versión de Rosetta es
        # del pack, no del extractor), con la versión de la fuente nueva.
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


# --- Lotes para voluntarios: traducir/<mod>/NNNN.nut ---
#
# Un voluntario los edita desde la web de GitHub: sin .orig, se validan contra
# el corpus de su mod, y la CI (comprobar) le dice en castellano qué falla.

TRADUCIR = REPO / "traducir"
GUIA = "https://github.com/backmind/battle-brothers-es/blob/main/CONTRIBUTING.md#traducir-un-lote"
PARECIDA = "    // parecida: "
RECORTE = 120  # caracteres de cada lado de una parecida
LARGO = 300  # desde aquí, la semejanza se mide por palabras
PALABRA_RE = re.compile(r"[a-z][a-z']{2,}")


def corpus_de(mod):
    return REPO / "es_pack" / "corpus" / ("mod_%s_es.nut" % mod)


def glosario_de(mod):
    rutas = (REPO / "es_pack" / mod / ("glosario_%s.tsv" % mod), REPO / "es_pack" / mod / "glosario_base.tsv")
    return [t for r in rutas if r.is_file() for t in leer_glosario(r)]


def recorta(s):
    """La parecida que cabe en una línea; la imagen de un evento no dice nada."""
    s = re.sub(r"^\[img\][^\[]*\[/img\]", "", s)
    return s if len(s) <= RECORTE else s[:RECORTE - 1].rstrip() + "…"


class Memoria:
    """Memoria de traducción: los pares ya traducidos más parecidos a un `en`.

    La medida es la de la pista `// antes:` de sobre_corpus (SequenceMatcher,
    umbral 0,6). Para no compararlo todo con todo, primero se preseleccionan
    los pares que comparten más palabras raras con el texto.
    """

    def __init__(self, pares, umbral=0.6, maximo=3, comunes=1500):
        self.pares = [p for p in dict.fromkeys(pares) if p[0] and p[1]]
        self.umbral, self.maximo = umbral, maximo
        indice = {}
        for i, (en, _) in enumerate(self.pares):
            for w in set(PALABRA_RE.findall(en.lower())):
                indice.setdefault(w, []).append(i)
        n = len(self.pares) or 1
        # Las palabras de casi todos los pares (the, your) no distinguen nada.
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
            # Letra a letra, un evento largo contra otro tarda segundos; por
            # palabras, milésimas, y el parecido que mide es el mismo.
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
    """¿Basta con rellenar el `es`? Las pistas del extractor (<expr>) y los %s de
    format() piden convertir el par en patrón, y eso no es tarea de un voluntario."""
    es = re.sub(r"<(\w+):\w+>", r"<\1>", b.en)
    return not problemas_formales(b.en, es, b.texto.replace('        es = ""', "        es = " + literal(es), 1))


def render_publicado(n, etiqueta, lote, glosario, indice, memoria):
    """El lote para un voluntario: el de render_lote con otra cabecera y, delante
    de cada par, sus parecidas ya traducidas."""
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
    """Reparte en traducir/<mod>/ los pendientes que un voluntario puede
    rellenar y que no están ya publicados ni en un lote interno en curso."""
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


# Los motivos de problemas_formales y campos_estrictos, para alguien no técnico.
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
    """Contra qué se valida un lote de un mod: se carga una vez por mod, no por lote."""
    corpus: dict | None  # en -> Bloque del corpus del mod; None si el mod no tiene corpus
    base: set
    glosario: list


def referencia(mod, base):
    ruta = corpus_de(mod)
    if not ruta.is_file():
        return Referencia(None, base, [])
    return Referencia({b.en: b for b in bloques(ruta.read_bytes().decode("utf-8"))}, base, glosario_de(mod))


def referencias():
    """Referencia de cada mod, cargada la primera vez que se pide; el base, una sola vez."""
    base, cache = [], {}

    def de(mod):
        if mod not in cache:
            if not base:
                base.append(ens_base())
            cache[mod] = referencia(mod, base[0])
        return cache[mod]
    return de


def comprobar_lote(ruta, mod, sin_fusionar=False, ref=None):
    """(errores, avisos) de un lote publicado, como «fichero:línea: mensaje»."""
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
    """(ruta, mod) de cada lote; el mod es el nombre de su carpeta."""
    rutas = [Path(r) for r in rutas] if rutas else sorted(TRADUCIR.glob("*/[0-9][0-9][0-9][0-9].nut"))
    return [(r, r.resolve().parent.name) for r in rutas]


def comprobar(rutas=None, sin_fusionar=False):
    """Revisa los lotes publicados sin escribir nada; 0 si todos valen."""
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
    """Cabecera del lote y, por par, su `// FILE:`, sus líneas de delante
    (context, base, parecida, antes) y el bloque."""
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
    """Lleva al corpus los pares rellenos de traducir/ y los quita del lote;
    también salen los vacíos que el corpus ya no tiene pendientes. Un lote que
    no pasa comprobar no se toca. Borra el lote que se queda sin pares."""
    fallidos, base = 0, ens_base()
    for ruta, mod in lotes_publicados():
        # El corpus se relee en cada lote: el anterior puede haberlo cambiado.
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
                continue  # ya traducido en el corpus, con este es o por otra vía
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
