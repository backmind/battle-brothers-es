"""Generates the distributable version of the ES pack from the corpus.

Usage:  PYTHONUTF8=1 uv run python es_pack/tools/build_dist.py

 Reads  es_pack/corpus/base_es.nut  (full corpus)
        es_pack/corpus/<id_del_mod>_es.nut, one per mod in MODS
 Writes:
  es_pack/build/mod_battle_brothers_es/base_es.nut          valid pairs
  es_pack/build/mod_battle_brothers_es/ids_es.nut           pairs by id
  es_pack/build/mod_battle_brothers_es/<id_del_mod>_es.nut  those of each mod
  es_pack/build/mod_battle_brothers_es/titulos_es.nut       feminine titles
  es_pack/build/patterns_wip.nut                         quarantine (Phase 4)
  es_pack/build/scripts/!mods_preload/mod_battle_brothers_es.nut
  es_pack/build/mod_battle_brothers_es_<version>.zip

Classification rules per pair (the real contract of validateRule in vendor/rosetta/rosetta/core.nut):
  drop  with no translation (es = "")
  wip   some placeholder <...> that is not <nombre:tipo> in en or
        <nombre[:flag]> in es; or an unsupported sub type (subRes);
        or a <...:str> followed by another gap in en (the assert in
        matchParts takes two arguments and the game's accepts one); or a
        <...:val>% in en (val already swallows the %, and the rule never matches);
        or a label in es that does not exist in en (the 0.4.0 runtime would
        throw when loading the pack)
  dist  everything else
"""
import ast
import contextlib
import re
import shutil
import sys
import tomllib
import zipfile
from pathlib import Path

REPO = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(REPO / "vendor" / "rosetta"))
import rosetta  # vendored (vendor/rosetta/ORIGEN.md): load_ref is the official parser
import titulos

CORPUS = REPO / "es_pack" / "corpus" / "base_es.nut"
# The mod translations, one per mod, with the pinned source each was extracted from (its tag is the
# version declared to Rosetta). They go in the same zip, and the preload only loads each one if its
# mod is installed. A test checks that the preload knows them all.
MODS = {"mod_legends": REPO / "es_pack" / "legends" / "fuente.toml",
        "mod_stronghold": REPO / "es_pack" / "stronghold" / "fuente.toml",
        "mod_fantasybro": REPO / "es_pack" / "fantasybro" / "fuente.toml",
        "mod_sellswords": REPO / "es_pack" / "sellswords" / "fuente.toml",
        # Reforged and its dependencies that have text of their own, each with its corpus.
        "mod_modular_vanilla": REPO / "es_pack" / "modular_vanilla" / "fuente.toml",
        "mod_stack_based_skills": REPO / "es_pack" / "stack_based_skills" / "fuente.toml",
        "mod_nested_tooltips": REPO / "es_pack" / "nested_tooltips" / "fuente.toml",
        "mod_dynamic_perks": REPO / "es_pack" / "dynamic_perks" / "fuente.toml",
        "mod_upd": REPO / "es_pack" / "upd" / "fuente.toml",
        "mod_reforged": REPO / "es_pack" / "reforged" / "fuente.toml"}
# The mods that are only played with others: their sentences use pairs from these.
CON = {"mod_sellswords": ["mod_legends"],
       "mod_reforged": ["mod_dynamic_perks", "mod_modular_vanilla", "mod_upd",
                        "mod_stack_based_skills", "mod_nested_tooltips"]}


def version_de(mod_id):
    """The version of the mod its corpus is made against: the tag of its source."""
    return tomllib.loads(MODS[mod_id].read_text(encoding="utf-8"))["etiqueta"]


# The id pairs (m.Name homographs, Rosetta >= 0.5.0) live in their own file, both source and
# artifact: upstream's load_ref silently discards blocks without `en`, so inside base_es.nut they
# would be lost. It is copied as is into the zip and the preload includes it. Census and criteria:
# tools/ids_census.py.
IDS = REPO / "es_pack" / "corpus" / "ids_es.nut"
SRC = REPO / "es_pack" / "src"
BUILD = REPO / "es_pack" / "build"

# The version of the game the corpus was extracted from and verified against. It is information for
# the player (it appears in the box on the title screen), not the name of the zip.
GAME_VERSION = "1.5.2.3"
# The version of the pack, its own semver. Since 4.0.0 it continues the numbering of the previous
# translation on Nexus (3.x); the 1.0.x were the first two of the repo. The two zips and the two
# preloads share it, and test_build_dist keeps them from drifting apart.
PACK_VERSION = "6.0.0"
# Share of the sentences the player reads that have a translation, the same for the game and for the
# mods: barrido_frases.py runs them all through the real matcher and gives 0 left to review. It needs
# the game and the sources, so CI does not measure it: it is run before each version, and if anything
# were left out the figure is lowered here.
COBERTURA = "100 %"

# Same sources, same zip byte for byte on any system: fixed date, fixed permissions and fixed source
# system (zipfile writes 0 on Windows and 3 on Unix). CI builds the release zips, and they have to be
# the same ones that come out locally. The game sorts by zip name, never by date.
FECHA_FIJA = (1980, 1, 1, 0, 0, 0)

# The baseline of the quality warnings. Locally they are informative and never block; with --estricto
# (what CI passes) the build fails if any of them goes above this. Each one is explained in its check
# in checks.py. If it goes down, lower it here in the same commit.
#
# DUP_VECINO 19 since 4.0.1: the reconstruction with a place and the one without it say the same on
# purpose. 22 since 24 Oct: "You gain a/an" and "You lose a/an" repeat the es of their neighbor on
# purpose (they drop the English article). 20 since 30 Oct: the full pass gave the same es to two
# repeated pairs that had different ones. 21 since 20 Dec: Warden becomes "Guardián" by Yass's
# decision and coincides with its neighbor Guardian in the list of item names (item_names.nut). 23
# since 22 Dec: the weapon suffixes are lowercase, like the prefixes, and Southern and "of the South"
# are "del sur", and Desert and "of the Desert", "del desierto".
#
# TILDES 3 since 28 Oct: "te animo", "se lastima" and "que lideres" are correctly written verbs that
# the check mistakes for ánimo, lástima and líderes.
#
# DUP_ES 1 since 22 Dec: "the Oldguard" and "the Old Guard" are the same title with two spellings,
# and both are "la Vieja Guardia".
LINEA_BASE = {"DUP_ES": 1, "DUP_VECINO": 23, "TILDES": 3, "TOKENS": 0, "VARIANTES": 6}
# The baseline of each mod, by its corpus id. Legends since 24 Oct (issue #11). RECORTE and TOKENS go
# down on 30 Oct: %positive% and %negative% count as a single token. They go up on 20 Dec with
# Legends 20, classified one by one against the Legends 19 corpus (bb03839). DUP_VECINO is measured
# on base_es.nut and follows the base game's.
# - TOKENS 735: the 235 new ones are all Spanish gender tokens (%o_x%, %art_x%,
#   %hombre_x%...) that the English does not have, among them the ones for the female
#   vizier. 730 since 28 Dec with 20.0.11.
# - RECORTE 1011: of the 363 new ones, 354 are Legends' English pronouns (%they%,
#   %their%, %person%, %partner%...) that Spanish does not need, and 9 are gendered
#   nouns (%noble%, %offspring%, %swordsman%, %viscount%) that go with the Spanish
#   tokens. None of them is a cut text.
#   1036 since 28 Dec with 20.0.11: the 25 new ones are English pronouns (%they_dude%,
#   %their_dude%, %person_dude%...) in events whose Spanish was already written
#   without gender.
# - DUP_ES 4: Skinghoul Armor and Skin Ghoul Armor (20.0.12), Witch Hunters and
#   Witchhunters, Eichenherz and Oakheart (the German place name translated like its
#   English equivalent), Hunt Tier and Hunting Tier say the same.
LINEA_BASE_MODS = {
    # RECORTE goes up 3 and TOKENS 1 on 28 Dec: the screens that Legends completes when opening them
    # carried the pair of the concatenation, which repeated the warnings of its fragments. They go down
    # 14 and 4 on 29 Dec: piezas.nut joins the fragments and those pairs were removed.
    "mod_legends": {"DUP_ES": 4, "DUP_VECINO": 23, "RECORTE": 1025, "TILDES": 13, "TOKENS": 727},
    # Stronghold since 29 Oct. DUP_VECINO is the base one: checks.revisar measures it on base_es.nut
    # and not on the mod's corpus, as in the others.
    "mod_stronghold": {"DUP_VECINO": 23},
    # Fantasy Brothers since 28 Oct. DUP_ES 1: the mod has skill 111 with its name in English and in
    # Korean, and both give the same es.
    "mod_fantasybro": {"DUP_ES": 1, "DUP_VECINO": 23},
    # Sellswords: reviewed when merging the 25 batches: Spanish gender tokens and omitted English
    # pronouns, figures colored by their effect (rule of 29 Oct), the fixed colors that the Legends
    # corpus brings and "Llevo un tiempo" (present tense, not "llevó"). They go up on 27 Dec with
    # 9.1.5, looked at one by one: the same in the new events, the fixed green of an origin,
    # "campana" (the bell that rings, not "campaña", the campaign) and two troop names that say
    # "Mercenarios veteranos".
    "mod_sellswords": {"DUP_ES": 1, "DUP_VECINO": 23, "RECORTE": 69, "TILDES": 3, "TOKENS": 52},
}
# Reforged and its dependencies: the DUP_VECINO ones are those of the base, which the check counts
# next to each corpus.
for _id in ("mod_modular_vanilla", "mod_stack_based_skills", "mod_nested_tooltips",
            "mod_dynamic_perks", "mod_upd", "mod_reforged"):
    LINEA_BASE_MODS[_id] = {"DUP_VECINO": 23}


def entrada_zip(arco):
    info = zipfile.ZipInfo(arco, date_time=FECHA_FIJA)
    info.compress_type = zipfile.ZIP_DEFLATED
    info.external_attr = 0o644 << 16
    info.create_system = 3
    return info

STR_RE = r'"(?:[^"\\]|\\.)*"'
EN_PLACE_RE = re.compile(r"^<\w+:\w+>$")
ES_PLACE_RE = re.compile(r"^<\w+(:\w+)?>$")
# Literal html tags that appear in game texts and are NOT captures. span and div can have attributes
# (Legends: <span style="color:...;">).
HTML_TAG_RE = re.compile(r"^</?(?:br|b|i|u|p|em|strong|hr|(?:span|div)(?:\s[^<>]*)?)\s*/?>$", re.I)

# Sub types supported by subRes in vendor/rosetta/rosetta/core.nut (validateRule throws "Label type
# '%s' is not supported" for any other).
SUBS = {"int", "val", "word", "str", "line", "tag", "img",
        "int_tag", "val_tag", "str_tag"}

# The corpus encodes problematic characters as \x22 ("), \x7b ({) and \x7d (}) inside the value
# strings, so that upstream's load_ref can consume them again. Squirrel's \xNN escape is ambiguous in
# length in UNICODE builds, so the distribution output decodes them back to literal characters (this
# avoids depending on Squirrel interpreting \xNN).
DEC_RE = re.compile(r'(?<!\\)((?:\\\\)*)\\x(22|7b|7d)')
_DEC = {"22": '\\"', "7b": "{", "7d": "}"}


def decode_hex_escapes(text):
    return DEC_RE.sub(lambda m: m.group(1) + _DEC[m.group(2)], text)


def cabecera(mod_id="vanilla", version=GAME_VERSION):
    return (
        'if (!("Rosetta" in getroottable())) return;\n'
        'if (::Hooks.SQClass.ModVersion(::Rosetta.Version) '
        '< ::Hooks.SQClass.ModVersion("0.5.0")) return;\n\n'
        "local rosetta = {\n"
        '    mod = {id = "%s", version = "%s"}\n'
        '    author = "comunidad hispana de Battle Brothers"\n'
        '    lang = "es"\n'
        "}\n"
        "local pairs = [\n" % (mod_id, version)
    )


HEADER = cabecera()
FOOTER = "]\n::Rosetta.add(rosetta, pairs);\n"


def corpus_del_pack():
    """The corpora that go into the zip: the base game one first and one per mod."""
    return [{"id": "vanilla", "version": GAME_VERSION, "ruta": CORPUS}] + [
        {"id": mod_id, "version": version_de(mod_id),
         "ruta": CORPUS.parent / ("%s_es.nut" % mod_id)}
        for mod_id in MODS]


def get_field(block, name):
    m = re.search(rf"\b{name}\s*=\s*({STR_RE})", block)
    return ast.literal_eval(m.group(1)) if m else None


_ACUMULADORES = ("REF_BLOCKS", "REF_PAIRS", "REF_RULES", "CODE_RULES", "KNOWN_WORDS")
_LISTAS = ("DUP_BLOCKS", "DUP_CAPTURE_BLOCKS", "BAD_PATTERN_BLOCKS")


@contextlib.contextmanager
def parser_prestado(lang="es"):
    """Leaves the rosetta.py parser clean for our use and returns it as it was.

    rosetta.py keeps the parser state in module globals. Clearing them on entry is not enough: if
    they are not restored on exit, anyone who imports this module finds the parser with lang="es" and
    the accumulators full, and the upstream test suite fails when run in the same process as ours.
    """
    previos = {n: getattr(rosetta, n).copy() for n in _ACUMULADORES}
    previos.update({n: getattr(rosetta, n)[:] for n in _LISTAS})
    previas_opts = dict(rosetta.OPTS)

    for n in _ACUMULADORES:
        getattr(rosetta, n).clear()
    for n in _LISTAS:
        del getattr(rosetta, n)[:]
    rosetta.OPTS["lang"] = lang
    rosetta.OPTS["quiet"] = True
    try:
        yield
    finally:
        for n in _ACUMULADORES:
            g = getattr(rosetta, n)
            g.clear()
            g.update(previos[n])
        for n in _LISTAS:
            getattr(rosetta, n)[:] = previos[n]
        rosetta.OPTS.clear()
        rosetta.OPTS.update(previas_opts)


DUPS_DEL_ULTIMO_LOAD = []
"""Blocks with a repeated `en` that the last load_blocks discarded.

It lives here and not in rosetta.DUP_BLOCKS because parser_prestado restores the upstream globals on
exit: the data has to be kept while inside the context.
"""


def load_blocks(path):
    with parser_prestado():
        rosetta.load_ref(str(path))
        DUPS_DEL_ULTIMO_LOAD[:] = rosetta.DUP_BLOCKS
        return list(rosetta.REF_BLOCKS.values())


RULE_KEY_RE = re.compile(r'^\s*(?:plural|split|use)\s*=', re.M)


def is_rule_pair(block):
    """True if the runtime will treat the pair as a rule (parsePattern) and not as a literal:
    mode="pattern", or the plural/split/use keys (see Rosetta.add)."""
    return 'mode = "pattern"' in block or bool(RULE_KEY_RE.search(block))


CAPTURA_RE = re.compile(r"<\w+:\w+>")
MODE_PATTERN_RE = re.compile(r'^[ \t]*mode = "pattern"\n', re.M)


def literalizar(block):
    """The block as it is emitted: a mode="pattern" pair with no capture comes out as a literal. It
    only matches its exact string, just like a literal, but the runtime files rules by their first
    word and tries them in load order, so an earlier rule with the same key beats it: "From <f:str>"
    swallowed "From what I've heard, %settlement%..." and the player read "Desde what I've heard...".
    Literals are looked up before any rule. The corpus does not change: the extractor adds the mark
    and it would come back."""
    if (MODE_PATTERN_RE.search(block) and not RULE_KEY_RE.search(block)
            and not CAPTURA_RE.search(get_field(block, "en") or "")):
        return MODE_PATTERN_RE.sub("", block, count=1)
    return block


GOLOSA_RE = re.compile(r"^<\w+:str>[^<]{1,16}<\w+:str>$")


def es_golosa(block):
    """A rule that matches almost any English sentence: two :str open on both sides around a short
    connector, and none with :t to make it give up. "<ailing:str> gains <trait:str>" swallowed any "X
    gains Y" that came after it in the corpus: "Hackett gains Deathwish" came out as "Hackett ahora
    es Deathwish" ("Hackett is now Deathwish"), and the same with Iron Lungs, Training Experience and
    "+3 Fatigue". They are emitted at the end, so that any more specific rule with the same key is
    tried first; the corpus does not change. Going last is not enough for a sentence that matches
    nothing else ("Something gains nothing" came out as "Something ahora es nothing"), so that rule
    was replaced in the corpus by one per trait. The "leaves the" and "joins the" ones (the second
    gap is the company name) were removed in 4.0.1: the pack's hook on event.getUIList translates
    them, and it does know that name."""
    en, es = get_field(block, "en") or "", get_field(block, "es") or ""
    return (is_rule_pair(block) and not RULE_KEY_RE.search(block)
            and bool(GOLOSA_RE.match(en)) and ":t" not in es)


def classify(block):
    en = get_field(block, "en")
    es = get_field(block, "es")
    if en is None or not es:
        return "drop"
    ph_en = re.findall(r"<[^>]*>", en)
    ph_es = re.findall(r"<[^>]*>", es)
    if not ph_en and not ph_es:
        return "dist"
    # Literal pairs (without mode="pattern" or plural/split/use) do not go through parsePattern in
    # the runtime: they are registered in strs and never validate captures. They only go to
    # quarantine if they have a raw extraction expression, which would be dead text there. Loose html
    # tags are literals.
    if not is_rule_pair(block):
        return "wip" if any(not HTML_TAG_RE.match(p) for p in ph_en + ph_es) else "dist"
    en_caps = re.findall(r"<(\w+):(\w+)>", en)
    en_labels = dict(en_caps)
    ok_en = (all(EN_PLACE_RE.match(p) for p in ph_en)
             and all(t in SUBS for t in en_labels.values())
             and len(en_caps) == len(en_labels)
             and not re.search(r"<\w+:str><\w+:\w+>", en)
             and not re.search(r"<\w+:val>%", en))
    ok_es = (all(ES_PLACE_RE.match(p) for p in ph_es)
             and all(m.group(1) in en_labels
                     for m in re.finditer(r"<(\w+)(?::\w+)?>", es)))
    return "dist" if ok_en and ok_es else "wip"


def emit(path, blocks, cabecera_=HEADER):
    path.parent.mkdir(parents=True, exist_ok=True)
    body = "\n".join(
        "    " + decode_hex_escapes(b).strip().replace("\n", "\n    ")
        for b in blocks
    )
    path.write_text(cabecera_ + body + "\n" + FOOTER, encoding="utf-8", newline="\n")


WIP_HEADER = (
    "// CUARENTENA: pares con placeholders invalidos; NO cargar en el "
    "juego. Editar el corpus, no este fichero.\n"
)


def emit_wip(path, blocks):
    """Same as emit() but WITHOUT the ::Rosetta.add header/footer: this file is only for human review
    and must never be loadable."""
    path.parent.mkdir(parents=True, exist_ok=True)
    body = "\n".join(decode_hex_escapes(b).strip() for b in blocks)
    path.write_text(WIP_HEADER + body + "\n", encoding="utf-8", newline="\n")


def main():
    blocks = load_blocks(CORPUS)
    print("dups omitidos (en identico): %d" % len(DUPS_DEL_ULTIMO_LOAD))
    # The two states of "untranslated" are different on purpose (the ruling of 27 Aug,
    # corpus/VACIOS.md): an internal string ruled out on purpose goes as a line // en = "..." (the
    # upstream form: it survives -r and does not count as NEW in -c), and a block with an empty es is
    # pending debt, which is what the drop bucket has measured since then. That way, after a game
    # bump, the new strings fall into drop and are not confused with what was already discarded.
    internos = len(re.findall(r"^\s*// en = ", CORPUS.read_text(encoding="utf-8"), re.M))
    print("internos adjudicados (// en): %d" % internos)
    buckets = {"dist": [], "wip": [], "drop": []}
    for b in blocks:
        buckets[classify(b)].append(b)
    print("total: %d  dist: %d  wip: %d  drop: %d" % (
        len(blocks), len(buckets["dist"]), len(buckets["wip"]),
        len(buckets["drop"])))
    # Two populations (the maintainer's decision, 29 Aug): the pairs extracted from the base game are
    # fixed per version; the ones marked with // @composicion are born outside that extraction
    # (composition at runtime, MSU framework, QA rescues) and are the ones that make the total grow
    # without the game changing. The record is incremental: old families are marked when they are
    # touched.
    composicion = sum(1 for b in buckets["dist"] if "@composicion" in b)
    print("de composicion (marcados @composicion): %d  extraidos: %d" % (
        composicion, len(buckets["dist"]) - composicion))

    pairs_rel = Path("mod_battle_brothers_es/base_es.nut")
    ids_rel = Path("mod_battle_brothers_es/ids_es.nut")
    titulos_rel = Path("mod_battle_brothers_es/titulos_es.nut")
    # Everything under src/scripts and src/mod_battle_brothers_es goes into the build and the zip as
    # is: the preload wrapper, the pack's own hooks and the hooking into each mod.
    scripts_rel = sorted(p.relative_to(SRC)
                         for d in ("scripts", "mod_battle_brothers_es")
                         for p in (SRC / d).rglob("*") if p.is_file())

    emit(BUILD / pairs_rel, [literalizar(b) for b in sorted(buckets["dist"], key=es_golosa)])
    (BUILD / ids_rel).parent.mkdir(parents=True, exist_ok=True)
    shutil.copy(IDS, BUILD / ids_rel)
    print("ids: %d pares por id" %
          IDS.read_text(encoding="utf-8").count('{id = "scripts/'))

    # The mod corpora do not add to the base figures: each one gives its own line. There is a single
    # quarantine, because a broken pattern in any of them aborts the load just the same.
    wip = list(buckets["wip"])
    avisos_mods, vacios_mods = {}, {}
    dist = list(buckets["dist"])
    mods_rel = []
    for c in corpus_del_pack()[1:]:
        mod_buckets = {"dist": [], "wip": [], "drop": []}
        for b in load_blocks(c["ruta"]):
            mod_buckets[classify(b)].append(b)
        print("%s %s: dist: %d  wip: %d  drop: %d" % (
            c["id"], c["version"], len(mod_buckets["dist"]),
            len(mod_buckets["wip"]), len(mod_buckets["drop"])))
        rel = Path("mod_battle_brothers_es") / c["ruta"].name
        emit(BUILD / rel, mod_buckets["dist"], cabecera(c["id"], c["version"]))
        mods_rel.append(rel)
        wip += mod_buckets["wip"]
        dist += mod_buckets["dist"]
        avisos_mods[c["id"]] = avisar_calidad(mod_buckets["dist"], c["id"])
        vacios_mods[c["id"]] = len(mod_buckets["drop"])

    fem = titulos.tabla((get_field(b, "en"), get_field(b, "es")) for b in dist)
    (BUILD / titulos_rel).write_text(titulos.emite(fem), encoding="utf-8", newline="\n")
    print("titulos en femenino: %d" % len(fem))
    emit_wip(BUILD / "patterns_wip.nut", wip)
    for rel in scripts_rel:
        (BUILD / rel).parent.mkdir(parents=True, exist_ok=True)
        shutil.copy(SRC / rel, BUILD / rel)

    # Since 5.0.0 the interface layer (the .js files in src/ui) goes in this same zip; before, it
    # went in its own mod_battle_brothers_es_ui_<versión>.zip. build_ui_addon goes through it and
    # aborts if it has something that does not belong.
    from build_ui_addon import comprueba, ficheros
    ui = ficheros()
    comprueba(ui)
    zip_path = BUILD / ("mod_battle_brothers_es_%s.zip" % PACK_VERSION)
    with zipfile.ZipFile(zip_path, "w", zipfile.ZIP_DEFLATED) as z:
        for rel in list(scripts_rel) + [pairs_rel, ids_rel] + mods_rel + [titulos_rel]:
            z.writestr(entrada_zip(rel.as_posix()), (BUILD / rel).read_bytes())
        for ruta, arco in ui:
            z.writestr(entrada_zip(arco), ruta.read_bytes())
    print("zip:", zip_path)
    sintaxis_ok = avisar_sintaxis()
    avisos = avisar_calidad(blocks)
    if "--estricto" in sys.argv:
        problemas = problemas_estrictos(sintaxis_ok, avisos, len(wip), vacios=len(buckets["drop"]))
        for id_, avisos_mod in sorted(avisos_mods.items()):
            problemas += [id_ + ": " + p for p in problemas_estrictos(
                True, avisos_mod, 0, LINEA_BASE_MODS.get(id_, {}), vacios_mods[id_])]
        for linea in problemas:
            print("ESTRICTO: " + linea)
        if problemas:
            raise SystemExit(1)


def problemas_estrictos(sintaxis_ok, avisos, wip, linea=LINEA_BASE, vacios=0):
    """What makes the build fail in CI: syntax unchecked or broken, patterns in quarantine, pairs
    with an empty es (pending debt according to corpus/VACIOS.md: the sentence comes out in English)
    or a quality warning above its baseline."""
    problemas = []
    if not sintaxis_ok:
        problemas.append("la sintaxis no se ha podido comprobar o falla")
    if wip:
        problemas.append("%d patrones en cuarentena (wip)" % wip)
    if vacios:
        problemas.append("%d pares con el es vacio" % vacios)
    if avisos is None:
        problemas.append("los avisos de calidad no se han podido calcular")
    else:
        for k, n in sorted(avisos.items()):
            if n > linea.get(k, 0):
                problemas.append("%s %d, la linea base es %d" % (k, n, linea.get(k, 0)))
    return problemas


def avisar_sintaxis():
    """Compiles the generated pack if there is a Squirrel interpreter. Locally it is informative: a
    failure is announced loudly but does not break the build, same as the quality warnings. With
    --estricto both of them do."""
    try:
        from check_syntax import artefactos, comprueba
        interprete, fallos = comprueba(artefactos())
        if interprete is None:
            print("sintaxis: sin interprete Squirrel, no se comprueba")
            return False
        if fallos:
            for f, err in fallos:
                print("SINTAXIS FALLA %s: %s" % (Path(f).name, err.splitlines()[0] if err else ""))
            return False
        print("sintaxis: OK (%s)" % interprete.name)
        return True
    except Exception as e:  # noqa: BLE001
        print("sintaxis: no se pudo comprobar (%s)" % e)
        return False


def avisar_calidad(blocks, corpus=""):
    """Quality warnings of the corpus. Locally they are informative and the build goes ahead, even if
    the checks module fails. Each mod gives its own count, and with --estricto the build fails if one
    goes above its baseline (LINEA_BASE_MODS) or if they could not be computed."""
    try:
        from checks import revisar  # deferred import: checks imports this module
        datos = [(get_field(b, "en"), get_field(b, "es")) for b in blocks]
        avisos = revisar([(en, es) for en, es in datos if en and es])
        resumen = ", ".join("%s %d" % (k, len(v)) for k, v in sorted(avisos.items()) if v)
        print("avisos de calidad%s: %s" % (corpus and " " + corpus, resumen or "ninguno"))
        return {k: len(v) for k, v in avisos.items()}
    except Exception as err:
        print("avisos de calidad: no disponibles (%s)" % err)
        return None


if __name__ == "__main__":
    main()
