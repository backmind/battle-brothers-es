"""Translates through the Message Batches API the batches that lotes.py splits.

Usage:
    PYTHONUTF8=1 uv run --with anthropic python es_pack/tools/api_lotes.py --mod stronghold
        [--modelo opus|fable] [--esfuerzo low|medium|high|xhigh|max] <orden>

Without --modelo it uses Opus 5.5 and without --esfuerzo, high. `recoger` needs the same
--modelo as `enviar` to work out the cost correctly.

  coste    counts the input tokens of each request (free) and estimates the cost
  enviar   sends one message per pending batch and saves the id in lotes/batch.txt
  recoger  if the API batch has finished, writes each NNNN.nut with the response
  directo  cancels the API batch and sends each request on its own (twice the
           price, but in minutes and not in hours)
  revisar [N]  second pass against the English over the already merged corpus,
           in N chunks (2 by default); leaves the findings in lotes/revision_N.jsonl

The key comes from ANTHROPIC_API_KEY. What comes back is merged afterwards with `lotes.py
--mod <mod> fusionar N`, which validates each batch.
"""
import re
import sys
from pathlib import Path

import anthropic
from anthropic.types.message_create_params import MessageCreateParamsNonStreaming
from anthropic.types.messages.batch_create_params import Request

sys.path.insert(0, str(Path(__file__).resolve().parent))
import lotes  # noqa: E402

# Price per million tokens (input, output) with the 50% batch discount. Single requests
# cost twice as much.
MODELOS = {"opus": ("claude-opus-5-5", 2.00, 10.00),
           "fable": ("claude-fable-5-1", 5.00, 25.00)}
MODELO, PRECIO_ENTRADA, PRECIO_SALIDA = MODELOS["opus"]
ESFUERZO = "high"
BLOQUE_RE = re.compile(r"```[a-z]*\n(.*?)\n```", re.S)


def sistema():
    """The mod's BRIEF and the sections of CONTRIBUTING it cites: the model cannot open
    files, so it all goes in the prompt."""
    brief = (lotes.LEGENDS / "BRIEF.md").read_text(encoding="utf-8")
    contributing = (lotes.REPO / "CONTRIBUTING.md").read_text(encoding="utf-8")
    inicio = contributing.index("## El formato")
    fin = contributing.index("## Antes de abrir el pull request")
    return (brief + "\n\n# Del CONTRIBUTING del pack\n\n" + contributing[inicio:fin]
            + "\nDevuelve solo el lote completo dentro de un bloque ```squirrel, sin texto antes ni después.")


def pendientes():
    """The batches that are still as `partir` left them."""
    return [f for f in sorted(lotes.LOTES.glob("[0-9][0-9][0-9][0-9].nut"))
            if f.read_bytes() == f.with_suffix(".orig.nut").read_bytes()]


def params(system, lote):
    return MessageCreateParamsNonStreaming(
        model=MODELO, max_tokens=64000,
        output_config={"effort": ESFUERZO},
        system=system,
        messages=[{"role": "user", "content": lote.read_text(encoding="utf-8")}])


def coste(client):
    system = sistema()
    total = 0
    for f in pendientes():
        n = client.messages.count_tokens(model=MODELO, system=system,
                                         messages=[{"role": "user", "content": f.read_text(encoding="utf-8")}]).input_tokens
        total += n
        print("%s: %d tokens de entrada" % (f.name, n))
    # The output is the rewritten batch plus the reasoning: it is estimated at twice the
    # input.
    estimado = total * PRECIO_ENTRADA / 1e6 + 2 * total * PRECIO_SALIDA / 1e6
    print("entrada total: %d tokens; coste estimado: %.2f USD" % (total, estimado))


def enviar(client):
    system = sistema()
    lotes_ = pendientes()
    if not lotes_:
        sys.exit("no hay lotes pendientes")
    batch = client.messages.batches.create(
        requests=[Request(custom_id=f.stem, params=params(system, f)) for f in lotes_])
    (lotes.LOTES / "batch.txt").write_text(batch.id, encoding="utf-8")
    print("lote de la API %s con %d peticiones" % (batch.id, len(lotes_)))


def recoger(client):
    batch_id = (lotes.LOTES / "batch.txt").read_text(encoding="utf-8").strip()
    batch = client.messages.batches.retrieve(batch_id)
    if batch.processing_status != "ended":
        sys.exit("%s sigue en %s: %s" % (batch_id, batch.processing_status, batch.request_counts))
    entrada = salida = 0
    for r in client.messages.batches.results(batch_id):
        if r.result.type != "succeeded":
            print("%s: %s" % (r.custom_id, r.result.type))
            continue
        e, s = escribir_respuesta(r.custom_id, r.result.message)
        entrada, salida = entrada + e, salida + s
    print("tokens: %d de entrada, %d de salida; coste: %.2f USD"
          % (entrada, salida, entrada * PRECIO_ENTRADA / 1e6 + salida * PRECIO_SALIDA / 1e6))


def escribir_respuesta(nombre, msg):
    """Writes the returned batch; returns (input, output) in tokens."""
    texto = "".join(b.text for b in msg.content if b.type == "text")
    m = BLOQUE_RE.search(texto)
    if msg.stop_reason != "end_turn" or not m:
        print("%s: sin lote en la respuesta (stop_reason=%s)" % (nombre, msg.stop_reason))
    else:
        lotes.escribir(lotes.LOTES / (nombre + ".nut"), m.group(1) + "\n")
        print("%s: escrito" % nombre)
    return msg.usage.input_tokens, msg.usage.output_tokens


def directo(client):
    """Without API batches: twice the price, but it answers in minutes. Cancels the pending
    batch, if there is one."""
    batch_txt = lotes.LOTES / "batch.txt"
    if batch_txt.exists():
        client.messages.batches.cancel(batch_txt.read_text(encoding="utf-8").strip())
        batch_txt.unlink()
    system = sistema()
    entrada = salida = 0
    for f in pendientes():
        with client.messages.stream(**params(system, f)) as stream:
            e, s = escribir_respuesta(f.stem, stream.get_final_message())
        entrada, salida = entrada + e, salida + s
    print("tokens: %d de entrada, %d de salida; coste: %.2f USD"
          % (entrada, salida, 2 * (entrada * PRECIO_ENTRADA / 1e6 + salida * PRECIO_SALIDA / 1e6)))


REVISION = """Ahora no traduces: revisas una traducción ya hecha. Recibes un trozo del corpus
de Rosetta con cada par en/es. Compara cada `es` con su `en` y busca errores de
sentido, omisiones, marcas o variables (<x:str>, %s, [color], \\n) que no casen,
términos que se aparten del glosario, incoherencias entre pares del mismo trozo,
erratas y faltas de ortografía o de tildes, y castellano poco natural.

No propongas cambios de gusto: si el `es` es correcto y natural, no lo listes.
Devuelve solo líneas JSON, una por hallazgo, dentro de un bloque ```jsonl:
{"en": "<el en exacto>", "es": "<el es actual>", "propuesta": "<es corregido>", "severidad": "alta|media|baja", "motivo": "<una frase>"}
Alta: cambia el sentido, rompe una marca o es una falta de ortografía. Media:
término fuera del glosario o incoherencia. Baja: naturalidad. Si no hay nada,
devuelve el bloque vacío."""


def trozos_corpus(n=2):
    """Splits the corpus into n chunks along source files, of similar size."""
    texto = lotes.CORPUS_LEGENDS.read_text(encoding="utf-8")
    partes = re.split(r"(?m)^(?=    // FILE: )", texto)
    objetivo, trozos, actual = len(texto) / n, [], ""
    for p in partes:
        if actual and len(actual) + len(p) > objetivo and len(trozos) < n - 1:
            trozos.append(actual)
            actual = ""
        actual += p
    return trozos + [actual]


def revisar(client, n=2):
    """Second pass against the English in n chunks; writes lotes/revision_N.jsonl."""
    glosario = lotes.GLOSARIO_LEGENDS.read_text(encoding="utf-8")
    system = sistema() + "\n\n# Glosario del mod\n\n" + glosario + "\n\n" + REVISION
    entrada = salida = 0
    for i, trozo in enumerate(trozos_corpus(n), 1):
        with client.messages.stream(
                model=MODELO, max_tokens=64000, output_config={"effort": ESFUERZO},
                system=system, messages=[{"role": "user", "content": trozo}]) as stream:
            msg = stream.get_final_message()
        texto = "".join(b.text for b in msg.content if b.type == "text")
        m = BLOQUE_RE.search(texto)
        destino = lotes.LOTES / ("revision_%d.jsonl" % i)
        lotes.escribir(destino, (m.group(1) + "\n") if m else texto)
        print("%s: %s (stop_reason=%s)" % (destino.name, "escrito" if m else "sin bloque", msg.stop_reason))
        entrada, salida = entrada + msg.usage.input_tokens, salida + msg.usage.output_tokens
    print("tokens: %d de entrada, %d de salida; coste: %.2f USD"
          % (entrada, salida, 2 * (entrada * PRECIO_ENTRADA / 1e6 + salida * PRECIO_SALIDA / 1e6)))


def main(argv=None):
    global MODELO, PRECIO_ENTRADA, PRECIO_SALIDA, ESFUERZO
    argv = sys.argv[1:] if argv is None else argv
    while argv[:1] in (["--mod"], ["--modelo"], ["--esfuerzo"]) and len(argv) > 1:
        opcion, valor, argv = argv[0], argv[1], argv[2:]
        if opcion == "--mod":
            lotes.usar_mod(valor)
        elif opcion == "--modelo":
            MODELO, PRECIO_ENTRADA, PRECIO_SALIDA = MODELOS[valor]
        else:
            ESFUERZO = valor
    ordenes = {"coste": coste, "enviar": enviar, "recoger": recoger, "directo": directo,
               "revisar": revisar}
    if argv[:1] == ["revisar"] and len(argv) == 2 and argv[1].isdigit():
        return revisar(anthropic.Anthropic(), int(argv[1]))
    if len(argv) != 1 or argv[0] not in ordenes:
        sys.exit(__doc__)
    ordenes[argv[0]](anthropic.Anthropic())


if __name__ == "__main__":
    main()
