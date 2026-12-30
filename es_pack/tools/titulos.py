"""The titles that go after the name, in the feminine for female characters.

The problem: Legends lets any character be a woman, but the title ("the Brave",
"the Penitent") is a literal with no gender tokens, shared by men and women.
The corpus translates it in the masculine ("el Valiente") and the pack turns it
into the feminine in play when the character is a woman: the preload hooks
getName/getTitle (see src/mod_battle_brothers_es/legends.nut) and looks up the
title in the table that comes from here.

The rule (decision of the maintainer): "el" becomes "la", and each word of the
head of the title, up to the first preposition, becomes feminine: -o → -a, -or
→ -ora, -ón → -ona, -án → -ana, -ín → -ina. The rest does not change (words in
-e, in -a or in a consonant are already valid for both genders). The words the
rule spoils (invariable ones or with an irregular feminine) go in EXCEPCIONES,
taken from the sweep of the titles of the two corpora; after an invariable one,
the head is cut. "el Águila" and "el Hacha" do not change.

It can give a false positive: the table is built with all the "the X" → "el X"
pairs, whether they are titles or not. It is harmless, because it is only
looked up with the title of a female character.

Usage, to review the whole table:
    PYTHONUTF8=1 uv run python es_pack/tools/titulos.py
"""
import re

# What cuts the head of the title: after it, nothing agrees with the character
# ("la Cazadora de Brujas", the Witch Hunter; "la Que no Muere", the One Who
# Does Not Die; "la Sin Techo", the Homeless).
CORTES = {"de", "del", "la", "las", "los", "el", "con", "sin", "Sin", "que",
          "Que", "no", "No", "y", "en", "a"}

# Masculine word → its feminine form, when the rule does not give it. If the
# value is the same word, it is invariable: an object, an epicene animal or a
# foreign word, where only the article changes ("la Martillo", the Hammer).
EXCEPCIONES = {
    # Irregular feminines.
    "Barón": "Baronesa",
    "Héroe": "Heroína",
    "Hombre": "Mujer",
    "Monje": "Monja",
    "Padre": "Madre",
    "Príncipe": "Princesa",
    "Rey": "Reina",
    "Infante": "Infanta",
    "Caballo": "Yegua",
    "Diablo": "Diablesa",
    "Grandote": "Grandota",
    "Gigante": "Giganta",
    # "titana" and "unicornia" are not used: the feminine of both is the same
    # noun with "la" ("la Titán", as the corpus said before question 4).
    "Titán": "Titán",
    "Unicornio": "Unicornio",
    # Comparatives, invariable.
    "Mayor": "Mayor",
    "Menor": "Menor",
    # Things, ideas, animals and trades with no feminine of their own (or whose
    # feminine is something else: correa, "strap"; caballa, "mackerel"; barda,
    # "horse armor"): only the article changes, and whatever comes after agrees
    # with the word, not with the character ("la Buitre Dorado", the Golden
    # Vulture; "la Colmillo Negro", the Black Fang).
    "Abismo": "Abismo",
    "Arbusto": "Arbusto",
    "Azor": "Azor",
    "Bardo": "Bardo",
    "Buitre": "Buitre",
    "Colmillo": "Colmillo",
    "Correo": "Correo",
    "Espectro": "Espectro",
    "Eunuco": "Eunuco",
    "Gusano": "Gusano",
    "Heraldo": "Heraldo",
    "Paladín": "Paladín",
    "Prodigio": "Prodigio",
    "Retoño": "Retoño",
    "Sabueso": "Sabueso",
    "Soldado": "Soldado",
    "Toro": "Toro",
    "Verdugo": "Verdugo",
    "Zorrillo": "Zorrillo",
    # Decision of the maintainer: "caballera" is not the word for a woman
    # knight, and "perra" and "zorra" are insults that the masculine does not
    # carry.
    "Caballero": "Caballero",
    "Perro": "Perro",
    "Zorro": "Zorro",
    "Aguijón": "Aguijón",
    "Anzuelo": "Anzuelo",
    "Azote": "Azote",
    "Búho": "Búho",
    "Cascarón": "Cascarón",
    "Clavo": "Clavo",
    "Comodín": "Comodín",
    "Cuervo": "Cuervo",
    "Error": "Error",
    "Escorpión": "Escorpión",
    "Espejismo": "Espejismo",
    "Estudio": "Estudio",
    "Filo": "Filo",
    "Fuego": "Fuego",
    "Futuro": "Futuro",
    "Halcón": "Halcón",
    "Honor": "Honor",
    "Huracán": "Huracán",
    "Látigo": "Látigo",
    "Martillo": "Martillo",
    "Murciélago": "Murciélago",
    "Rayo": "Rayo",
    "Relámpago": "Relámpago",
    "Repuesto": "Repuesto",
    "Sacrificio": "Sacrificio",
    "Secreto": "Secreto",
    "Sello": "Sello",
    "Serrucho": "Serrucho",
    "Torbellino": "Torbellino",
    "Trueno": "Trueno",
    "Zumbido": "Zumbido",
    # "el Largo Alcance" (the Long Reach): the adjective goes with "Alcance",
    # not with the character.
    "Largo": "Largo",
}

# Words of EXCEPCIONES that after another word are adjectives and agree: "el
# Secreto" is the thing ("la Secreto"), "el Hijo Secreto" gives "la Hija
# Secreta".
ADJETIVOS = {"Secreto": "Secreta"}

# Titles that stay whole: the noun is already feminine and takes "el" because
# it starts with a stressed a ("el Águila", "el Hacha"), which is just as valid
# for her.
INVARIABLES = {"el Águila", "el Hacha"}

# "el X" is the title after the name ("the Brave"); "El X" is the one from the
# lists whose English is capitalized ("The Sentinel", HedgeKnightTitles), which
# the hedge knight background also puts after the name.
TITULO_RE = re.compile(r"^[eE]l [A-ZÁÉÍÓÚÑ]")
_FINALES = (("or", "ora"), ("ón", "ona"), ("án", "ana"), ("ín", "ina"), ("o", "a"))
_FRASE_RE = re.compile(r"[.,;:!?«»()]")


def feminizar_palabra(palabra):
    if palabra in EXCEPCIONES:
        return EXCEPCIONES[palabra]
    for masc, fem in _FINALES:
        if palabra.endswith(masc):
            return palabra[: -len(masc)] + fem
    return palabra


def feminizar(titulo):
    """"el Viejo Lobo" → "la Vieja Loba", "El Lobo" → "La Loba". None if it is
    not a title in "el X" or "El X"."""
    if not TITULO_RE.match(titulo):
        return None
    if "el" + titulo[2:] in INVARIABLES:
        return titulo
    palabras = titulo.split(" ")[1:]
    for i, p in enumerate(palabras):
        if p in CORTES:
            break
        if i and p in ADJETIVOS:
            palabras[i] = ADJETIVOS[p]
            continue
        palabras[i] = feminizar_palabra(p)
        if EXCEPCIONES.get(p) == p:
            break  # what follows agrees with the invariable word
    return " ".join(["la" if titulo[0] == "e" else "La"] + palabras)


def tabla(pares):
    """{masculine title: feminine} from the (en, es) pairs "the X" or "The X" →
    "el X" or "El X". Sentences and place names also start with "The": only
    those shaped like a title go in (up to five words, with no sentence
    punctuation)."""
    res = {}
    for en, es in pares:
        if en and es and en.startswith("The ") and (len(es.split(" ")) > 5 or _FRASE_RE.search(es)):
            continue
        if en and es and en.startswith(("the ", "The ")) and "%" not in en:
            fem = feminizar(es)
            if fem is not None and fem != es:
                res[es] = fem
    return dict(sorted(res.items()))


def emite(tabla_fem):
    """The .nut that the preload includes when Legends is present."""
    def lit(s):
        return '"' + s.replace("\\", "\\\\").replace('"', '\\"') + '"'
    # Squirrel requires a comma after each [clave] = valor, the line break is
    # not enough.
    filas = ",\n".join("    [%s] = %s" % (lit(m), lit(f)) for m, f in tabla_fem.items())
    return (
        "// Generado por es_pack/tools/build_dist.py desde los corpus (ver\n"
        "// tools/titulos.py). No editar: se corrige el corpus o la tabla de\n"
        "// excepciones de titulos.py.\n"
        'if (!("BattleBrothersEs" in getroottable())) ::BattleBrothersEs <- {};\n'
        "::BattleBrothersEs.TitulosFemeninos <- {\n%s\n};\n" % filas
    )


if __name__ == "__main__":
    import sys
    from pathlib import Path
    sys.path.insert(0, str(Path(__file__).resolve().parent))
    import build_dist
    pares = []
    for corpus in build_dist.corpus_del_pack():
        pares += [(build_dist.get_field(b, "en"), build_dist.get_field(b, "es"))
                  for b in build_dist.load_blocks(corpus["ruta"])]
    for m, f in tabla(pares).items():
        print("%s\t%s" % (m, f))
