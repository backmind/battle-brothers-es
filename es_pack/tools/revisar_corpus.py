"""Review of the published corpora against the English through the batch API.

Usage:
    PYTHONUTF8=1 uv run --with anthropic python es_pack/tools/revisar_corpus.py
        [--solo base|legends] [--esfuerzo low|medium|high|xhigh|max] <command>

  trozos   (fragments) splits each corpus by `// FILE:` and counts the tokens of
           each fragment (count_tokens is free); leaves the split in
           revision/trozos.json
  coste    estimates the cost of sending it from that split
  enviar   (send) sends an API batch with one message per fragment; saves the id
           in revision/batch.txt
  estado   says what state the API batch is in
  recoger  (collect) if it has finished, writes revision/hallazgos_<corpus>.jsonl
           with each finding completed with the whole pair and its line in the corpus
  verificar enviar [--contar] | verificar recoger
           second pass over the high-severity findings and the medium ones about
           meaning, omission and markup: verdict, minimal correction and the English
           phrase that supports it; leaves revision/verificacion_<corpus>.jsonl

Each pair of the fragment is numbered with `// #N` (N is its position in the
corpus), and the model returns the number, the exact excerpt of the `es` and its
replacement. The `// en = ...` lines (internal strings or already translated in
the base corpus) are not sent. The key comes from ANTHROPIC_API_KEY.
"""
import json
import re
import sys
from pathlib import Path

import anthropic
from anthropic.types.message_create_params import MessageCreateParamsNonStreaming
from anthropic.types.messages.batch_create_params import Request

REPO = Path(__file__).resolve().parents[2]
PACK = REPO / "es_pack"
CORPUS = {"base": PACK / "corpus" / "base_es.nut",
          "legends": PACK / "corpus" / "mod_legends_es.nut"}
SALIDA = PACK / "revision"
TROZOS = SALIDA / "trozos.json"
BATCH = SALIDA / "batch.txt"

MODELO = "claude-fable-5-1"
ESFUERZO = "high"
MAX_TOKENS = 64000
TOPE_TROZO = 120000
# Price per million tokens in batches (half the standard price): input, output, 1
# h cache write (2x the input) and cache read (conservative: 0.1x).
P_ENTRADA, P_SALIDA, P_CACHE_ESCRITURA, P_CACHE_LECTURA = 5.00, 25.00, 10.00, 0.50

BLOQUE_RE = re.compile(r"```[a-z]*\n(.*?)(?:\n```|\Z)", re.S)
CAMPO_RE = re.compile(r'^        (en|es) = "(.*)"\s*$')


# ---------------------------------------------------------------- corpus

def leer_lineas(corpus):
    return CORPUS[corpus].read_bytes().decode("utf-8").split("\n")


def pares(lineas):
    """Each pair: a dict with id, inicio and fin (line indexes of the block), the
    line of the en and of the es, their raw texts and whether it is a pattern."""
    out, i = [], 0
    while i < len(lineas):
        if lineas[i] == "    {":
            j = i
            par = {"id": len(out) + 1, "inicio": i, "patron": False}
            while lineas[j] != "    }":
                m = CAMPO_RE.match(lineas[j])
                if m:
                    par[m.group(1)] = m.group(2)
                    par["linea_" + m.group(1)] = j
                if lineas[j].strip().startswith("mode = "):
                    par["patron"] = '"pattern"' in lineas[j]
                j += 1
            par["fin"] = j
            out.append(par)
            i = j
        i += 1
    return out


def secciones(corpus):
    """Text to send, split by `// FILE:`: list of (text, first id, last id)."""
    lineas = leer_lineas(corpus)
    inicio_par = {p["inicio"]: p["id"] for p in pares(lineas)}
    secs, actual, ids = [], [], []
    dentro = False
    for n, linea in enumerate(lineas):
        if linea.startswith("    // FILE: "):
            if ids:
                secs.append(("\n".join(actual) + "\n", ids[0], ids[-1]))
            actual, ids, dentro = [linea], [], True
            continue
        if not dentro or linea in ("]", "::Rosetta.add(rosetta, pairs);"):
            continue
        if linea.startswith("    // en = ") or linea == "    // en base_es":
            continue
        if n in inicio_par:
            actual.append("    // #%d" % inicio_par[n])
            ids.append(inicio_par[n])
        actual.append(linea)
    if ids:
        secs.append(("\n".join(actual) + "\n", ids[0], ids[-1]))
    return secs


# ---------------------------------------------------------------- prompt

def seccion_md(texto, desde, hasta=None):
    a = texto.index(desde)
    b = texto.index(hasta, a) if hasta else len(texto)
    return texto[a:b]


def glosario(ruta):
    filas = []
    for linea in ruta.read_text(encoding="utf-8").splitlines()[1:]:
        c = linea.split("\t")
        if len(c) >= 2 and c[0] and c[1]:
            filas.append("%s\t%s" % (c[0], c[1]))
    return "\n".join(filas)


INSTRUCCIONES = """Eres revisor editorial del pack de traducción al castellano de Battle Brothers
(juego base con sus expansiones, y el mod Legends). No traduces: revisas una
traducción ya publicada y muy trabajada. Recibes un trozo del corpus de Rosetta.
Cada par va precedido de `// #N`, su número, y lleva `en` (la clave inglesa, que
no se puede cambiar) y `es` (la traducción). Encima pueden ir `// FILE:` (fichero
de origen), `// context:` o una línea de código que dice dónde se usa el texto, y
`// base:` con el texto del juego base del que parte un par de Legends.

Compara cada `es` con su `en`, con el contexto delante, y busca errores reales:
- sentido cambiado o invertido, sujeto u objeto confundido, negación perdida;
- omisión de una frase, una variante o un dato del inglés, o añadido que el inglés no tiene;
- marcas que no casan: tokens `%x%`, `[img]`, `[color]`, `\\n`, llaves y barras de
  variante ` | ` (mismo número, espacio a cada lado), capturas `<x>` de los patrones;
- faltas de ortografía, tildes que faltan o sobran (mira los enclíticos por sus dos
  lados), concordancia rota, erratas;
- términos que se apartan del glosario o del vocabulario fijado, e incoherencias
  dentro del mismo trozo (un mismo nombre traducido de dos formas);
- castellano claramente forzado o calcado que un lector notaría.

No listes cambios de gusto: si el `es` es correcto y natural, aunque tú lo dirías
de otra forma, no es un hallazgo. No levantes nada de la lista de sutilezas ya
verificadas ni los guiños deliberados. Respeta el registro (tuteo, «ustedes»,
nunca «vosotros») y la crudeza del original. En un patrón, el `es` solo puede usar
las capturas del `en`, con su nombre y sin tipo.

Formato de salida. Devuelve solo un bloque ```jsonl con una línea JSON por
hallazgo, sin texto antes ni después, en el orden del trozo:
{"id": N, "en": "<fragmento del en afectado>", "es": "<fragmento exacto del es actual>", "propuesta": "<sustituto de ese fragmento>", "severidad": "alta|media|baja", "tipo": "sentido|omision|marca|ortografia|glosario|coherencia|naturalidad", "motivo": "<una frase en castellano>"}
- `es` es un trozo literal del `es` del par N tal como está escrito en el
  fichero (con sus secuencias de escape tal cual), lo más corto posible pero que
  aparezca una sola vez en ese `es`; `propuesta` lo sustituye entero. Escapa el
  JSON correctamente (una barra invertida del fichero va como \\\\ en el JSON).
- Si la corrección afecta a todo el texto, `es` puede ser el `es` entero.
- Alta: cambia o invierte el sentido, omite contenido, rompe una marca, o es una
  falta de ortografía o de tildes. Media: término fuera del glosario, incoherencia
  o calco que confunde. Baja: naturalidad.
Si no hay nada, devuelve el bloque vacío."""


def sistema():
    contributing = (REPO / "CONTRIBUTING.md").read_text(encoding="utf-8")
    brief = (PACK / "legends" / "BRIEF.md").read_text(encoding="utf-8")
    partes = [
        INSTRUCCIONES,
        "# Del CONTRIBUTING del pack\n\n"
        + seccion_md(contributing, "## El formato", "## Antes de abrir el pull request"),
        "# Del BRIEF de Legends (criterio, vocabulario, sutilezas, género)\n\n"
        + seccion_md(brief, "## Criterio", "## Patrones"),
        "# Más sutilezas ya verificadas por el propietario (no levantarlas)\n\n"
        "- *aparentemente* es correcto cuando traduce *seemingly*; solo es calco cuando "
        "traduce *Apparently* abriendo oración.\n"
        "- *ignorar* como «no hacer caso» se queda, salvo donde se confunda con desconocer.\n"
        "- La voz es americana (88 imperativos de «ustedes», 0 de «vosotros»); las marcas "
        "peninsulares se neutralizan sin rebajar la crudeza.\n"
        "- Una traducción más soez o más suave que el inglés sí es hallazgo: el registro "
        "se mide contra el original (\"fark\" es eufemismo cómico, no «joder»).",
        "# Guiños deliberados (no son errores)\n\n"
        "El corpus base hereda de la traducción de la comunidad nombres cambiados por "
        "guiños, que se conservan a propósito: casi todos los asentamientos (Gunnborg "
        "«Winterfell», Blankenfeste «Pyke», Schwarzmark «Flotsam», Oberwallheim «Jelkala»...) "
        "y algunos personajes (Sir Burkhard «Ser Dunk», Sorrel «Jaskier», Thrak Talun "
        "«Naz' Gul»). No los levantes, ni los nombres de lugar que no coinciden con el "
        "inglés por esa razón. Los nombres de pila y topónimos inventados se dejan como están.",
        "# Glosario del juego base (en, es)\n\n" + glosario(PACK / "legends" / "glosario_base.tsv"),
        "# Glosario de Legends (en, es)\n\n" + glosario(PACK / "legends" / "glosario_legends.tsv"),
    ]
    return [{"type": "text", "text": "\n\n".join(partes),
             "cache_control": {"type": "ephemeral", "ttl": "1h"}}]


# ---------------------------------------------------------------- split

def contar(client, texto):
    return client.messages.count_tokens(
        model=MODELO, messages=[{"role": "user", "content": texto}]).input_tokens


def trozos(client, solo):
    """Groups sections until just under the cap; checks each fragment with
    count_tokens and, if it goes over, splits it in half."""
    reparto = json.loads(TROZOS.read_text(encoding="utf-8")) if TROZOS.exists() else {}
    for corpus in solo:
        secs = secciones(corpus)
        muestra = "".join(s[0] for s in secs[:60])
        ratio = len(muestra) / contar(client, muestra)
        objetivo = int(0.9 * TOPE_TROZO * ratio)
        grupos, actual = [], []
        for s in secs:
            if actual and sum(len(x[0]) for x in actual) + len(s[0]) > objetivo:
                grupos.append(actual)
                actual = []
            actual.append(s)
        grupos.append(actual)
        hechos, cola = [], grupos
        while cola:
            g = cola.pop(0)
            n = contar(client, "".join(x[0] for x in g))
            if n > TOPE_TROZO and len(g) > 1:
                cola[:0] = [g[:len(g) // 2], g[len(g) // 2:]]
                continue
            hechos.append({"desde": g[0][1], "hasta": g[-1][2], "secciones": len(g), "tokens": n})
        reparto[corpus] = hechos
        print("%s: %d trozos, %d tokens (%.2f caracteres por token)"
              % (corpus, len(hechos), sum(h["tokens"] for h in hechos), ratio))
    s = sistema()
    reparto["sistema"] = client.messages.count_tokens(
        model=MODELO, system=s, messages=[{"role": "user", "content": "."}]).input_tokens
    print("prompt de sistema: %d tokens" % reparto["sistema"])
    SALIDA.mkdir(exist_ok=True)
    escribir(TROZOS, json.dumps(reparto, ensure_ascii=False, indent=1) + "\n")


def texto_trozo(corpus, t):
    return "".join(s[0] for s in secciones(corpus) if t["desde"] <= s[1] and s[2] <= t["hasta"])


def coste(solo):
    reparto = json.loads(TROZOS.read_text(encoding="utf-8"))
    sis = reparto["sistema"]
    n = sum(len(reparto[c]) for c in solo)
    entrada = sum(t["tokens"] for c in solo for t in reparto[c])
    for salida_media in (30000, 45000, MAX_TOKENS):
        sin_cache = (entrada + n * sis) * P_ENTRADA / 1e6 + n * salida_media * P_SALIDA / 1e6
        con_cache = (entrada * P_ENTRADA + sis * P_CACHE_ESCRITURA
                     + (n - 1) * sis * P_CACHE_LECTURA) / 1e6 + n * salida_media * P_SALIDA / 1e6
        print("%d peticiones, %d tokens de trozos + %d de sistema; con %d de salida media: "
              "%.2f USD sin caché, %.2f con caché" % (n, entrada, sis, salida_media, sin_cache, con_cache))


# ---------------------------------------------------------------- batch

def enviar(client, solo):
    reparto = json.loads(TROZOS.read_text(encoding="utf-8"))
    s = sistema()
    reqs = []
    for c in solo:
        for k, t in enumerate(reparto[c], 1):
            reqs.append(Request(custom_id="%s_%02d" % (c, k), params=MessageCreateParamsNonStreaming(
                model=MODELO, max_tokens=MAX_TOKENS, output_config={"effort": ESFUERZO},
                system=s, messages=[{"role": "user", "content": texto_trozo(c, t)}])))
    batch = client.messages.batches.create(requests=reqs)
    escribir(BATCH, batch.id + "\n")
    print("lote de la API %s con %d peticiones" % (batch.id, len(reqs)))


def estado(client):
    ruta = SALIDA / "batch_verificacion.txt" if "--verificacion" in sys.argv else BATCH
    b = client.messages.batches.retrieve(ruta.read_text(encoding="utf-8").strip())
    print(b.id, b.processing_status, b.request_counts, b.created_at)


def hallazgos_de(texto):
    m = BLOQUE_RE.search(texto)
    cuerpo = m.group(1) if m else texto
    out = []
    for linea in cuerpo.splitlines():
        linea = linea.strip()
        if linea.startswith("{"):
            try:
                out.append(json.loads(linea))
            except json.JSONDecodeError:
                pass
    return out


def recoger(client):
    batch_id = BATCH.read_text(encoding="utf-8").strip()
    b = client.messages.batches.retrieve(batch_id)
    if b.processing_status != "ended":
        sys.exit("%s sigue en %s: %s" % (batch_id, b.processing_status, b.request_counts))
    por_corpus, uso = {}, [0, 0, 0, 0]
    for r in client.messages.batches.results(batch_id):
        corpus = r.custom_id.rsplit("_", 1)[0]
        if r.result.type != "succeeded":
            print("%s: %s" % (r.custom_id, r.result.type))
            continue
        msg = r.result.message
        u = msg.usage
        uso = [uso[0] + u.input_tokens, uso[1] + u.output_tokens,
               uso[2] + (u.cache_creation_input_tokens or 0), uso[3] + (u.cache_read_input_tokens or 0)]
        texto = "".join(bl.text for bl in msg.content if bl.type == "text")
        hs = hallazgos_de(texto)
        for h in hs:
            h["trozo"] = r.custom_id
        por_corpus.setdefault(corpus, []).extend(hs)
        print("%s: %d hallazgos (stop_reason=%s)" % (r.custom_id, len(hs), msg.stop_reason))
    for corpus, hs in por_corpus.items():
        idx = {p["id"]: p for p in pares(leer_lineas(corpus))}
        lineas = []
        for h in sorted(hs, key=lambda h: (h.get("id") or 0)):
            p = idx.get(h.get("id"))
            if p:
                h.update({"linea": p["linea_es"] + 1, "en_par": p["en"], "es_par": p["es"],
                          "patron": p["patron"], "fragmento_unico": p["es"].count(h.get("es") or "\0") == 1})
            lineas.append(json.dumps(h, ensure_ascii=False))
        escribir(SALIDA / ("hallazgos_%s.jsonl" % corpus), "\n".join(lineas) + "\n")
    print("tokens: %d de entrada, %d de salida, %d de escritura y %d de lectura de caché; coste: %.2f USD"
          % (*uso, (uso[0] * P_ENTRADA + uso[1] * P_SALIDA + uso[2] * P_CACHE_ESCRITURA
                    + uso[3] * P_CACHE_LECTURA) / 1e6))


VERIFICACION = """Ahora no buscas errores nuevos: verificas hallazgos de una primera
pasada, que exageran a menudo. Debajo va cada par afectado entero (`en` y `es`,
tal como están en el fichero) y, debajo de cada par, los hallazgos con su clave `k`.
Para cada hallazgo, con el inglés delante:
- `confirmado` si el error es real y la corrección es segura;
- `dudoso` si hay un error pero la corrección es discutible o cambia más de lo que hace falta;
- `descartado` si el `es` actual es correcto, si es gusto, si contradice las sutilezas
  verificadas o los guiños, o si el inglés no lo sostiene.
Reduce la corrección a lo mínimo: `es_min` es el trozo literal más corto del `es`
del par que aparece una sola vez en él, y `propuesta_min` lo sustituye corrigiendo
solo el error, sin reescribir lo que estaba bien. `en_frase` es la frase o trozo
literal del `en` que sostiene la decisión (vacío si es una falta de ortografía pura).
Devuelve solo un bloque ```jsonl con una línea por hallazgo:
{"k": "<clave>", "veredicto": "confirmado|dudoso|descartado", "severidad": "alta|media|baja", "en_frase": "...", "es_min": "...", "propuesta_min": "...", "motivo": "<una frase en castellano>"}"""

VERIF_CHARS = 70000


def a_verificar(corpus):
    hs = [json.loads(l) for l in (SALIDA / ("hallazgos_%s.jsonl" % corpus)).read_text(encoding="utf-8").splitlines() if l]
    return [h for h in hs if "en_par" in h and (h["severidad"] == "alta" or (
        h["severidad"] == "media" and h.get("tipo") in ("sentido", "omision", "marca")))]


def peticiones_verificacion(corpus):
    """Groups the findings by pair and the pairs into requests of about
    VERIF_CHARS."""
    por_par = {}
    for n, h in enumerate(a_verificar(corpus)):
        h["k"] = "%s:%d:%d" % (corpus, h["id"], n)
        por_par.setdefault(h["id"], []).append(h)
    grupos, actual, tam = [], [], 0
    for pid in sorted(por_par):
        hs = por_par[pid]
        bloque = "## Par #%d\nen = \"%s\"\nes = \"%s\"\n" % (pid, hs[0]["en_par"], hs[0]["es_par"])
        for h in hs:
            bloque += json.dumps({c: h.get(c) for c in ("k", "es", "propuesta", "severidad", "tipo", "motivo")},
                                 ensure_ascii=False) + "\n"
        if actual and tam + len(bloque) > VERIF_CHARS:
            grupos.append(actual)
            actual, tam = [], 0
        actual.append(bloque)
        tam += len(bloque)
    if actual:
        grupos.append(actual)
    return [VERIFICACION + "\n\n" + "\n".join(g) for g in grupos]


def verificar(client, solo, accion):
    ruta = SALIDA / "batch_verificacion.txt"
    if accion == "enviar":
        s = sistema()
        reqs = [Request(custom_id="v%s_%02d" % (c, k), params=MessageCreateParamsNonStreaming(
                    model=MODELO, max_tokens=MAX_TOKENS, output_config={"effort": ESFUERZO},
                    system=s, messages=[{"role": "user", "content": texto}]))
                for c in solo for k, texto in enumerate(peticiones_verificacion(c), 1)]
        if "--contar" in sys.argv:
            n = sum(contar(client, r["params"]["messages"][0]["content"]) for r in reqs)
            print("%d peticiones, %d tokens de entrada sin el sistema" % (len(reqs), n))
            return
        batch = client.messages.batches.create(requests=reqs)
        escribir(ruta, batch.id + "\n")
        print("lote de verificación %s con %d peticiones" % (batch.id, len(reqs)))
        return
    batch_id = ruta.read_text(encoding="utf-8").strip()
    b = client.messages.batches.retrieve(batch_id)
    if b.processing_status != "ended":
        sys.exit("%s sigue en %s: %s" % (batch_id, b.processing_status, b.request_counts))
    por_corpus, uso = {}, [0, 0, 0, 0]
    for r in client.messages.batches.results(batch_id):
        if r.result.type != "succeeded":
            print("%s: %s" % (r.custom_id, r.result.type))
            continue
        msg = r.result.message
        u = msg.usage
        uso = [uso[0] + u.input_tokens, uso[1] + u.output_tokens,
               uso[2] + (u.cache_creation_input_tokens or 0), uso[3] + (u.cache_read_input_tokens or 0)]
        hs = hallazgos_de("".join(bl.text for bl in msg.content if bl.type == "text"))
        por_corpus.setdefault(r.custom_id[1:].rsplit("_", 1)[0], []).extend(hs)
        print("%s: %d veredictos (stop_reason=%s)" % (r.custom_id, len(hs), msg.stop_reason))
    for corpus, vs in por_corpus.items():
        orig = {"%s:%d:%d" % (corpus, h["id"], n): h for n, h in enumerate(a_verificar(corpus))}
        lineas = []
        for v in vs:
            h = orig.get(v.get("k"))
            if h:
                v.update({"id": h["id"], "linea": h["linea"], "patron": h["patron"], "tipo": h.get("tipo"),
                          "es_orig": h["es"], "propuesta_orig": h["propuesta"], "severidad_orig": h["severidad"],
                          "min_unico": h["es_par"].count(v.get("es_min") or "\0") == 1})
            lineas.append(json.dumps(v, ensure_ascii=False))
        escribir(SALIDA / ("verificacion_%s.jsonl" % corpus), "\n".join(lineas) + "\n")
    print("tokens: %d de entrada, %d de salida, %d de escritura y %d de lectura de caché; coste: %.2f USD"
          % (*uso, (uso[0] * P_ENTRADA + uso[1] * P_SALIDA + uso[2] * P_CACHE_ESCRITURA
                    + uso[3] * P_CACHE_LECTURA) / 1e6))


def escribir(ruta, texto):
    ruta.write_bytes(texto.encode("utf-8"))


def main(argv=None):
    global ESFUERZO
    argv = sys.argv[1:] if argv is None else argv
    solo = ["base", "legends"]
    while argv[:1] in (["--solo"], ["--esfuerzo"]) and len(argv) > 1:
        if argv[0] == "--solo":
            solo = [argv[1]]
        else:
            ESFUERZO = argv[1]
        argv = argv[2:]
    argv = [a for a in argv if a not in ("--verificacion", "--contar")]
    if argv[:1] == ["verificar"] and len(argv) >= 2 and argv[1] in ("enviar", "recoger"):
        return verificar(anthropic.Anthropic(), solo, argv[1])
    if len(argv) != 1:
        sys.exit(__doc__)
    orden = argv[0]
    if orden == "coste":
        return coste(solo)
    client = anthropic.Anthropic()
    ordenes = {"trozos": lambda: trozos(client, solo), "enviar": lambda: enviar(client, solo),
               "estado": lambda: estado(client), "recoger": lambda: recoger(client)}
    if orden not in ordenes:
        sys.exit(__doc__)
    ordenes[orden]()


if __name__ == "__main__":
    main()
