"""Busca frases que el jugador leería en inglés, enteras o a medias.

    uv run python es_pack/tools/barrido_frases.py [vanilla|<mod>...] [--apunta]

Sin argumentos mira el juego base y todos los mods. La medida de cobertura
(measure_coverage.py) solo dice si un patrón tiene alguna regla candidata; aquí
cada literal del código se rellena con valores plausibles (un número, un nombre,
los dos con color) y se pasa por el Rosetta real con el orden de reglas del
preload, así que una nota del corpus que dé por cubierta una frase que no lo
está sale a la luz. Mira cuatro cosas:

- frase: ninguna de las formas probadas se traduce;
- media: se traduce, pero queda inglés dentro en todas las formas probadas;
- cifra: con la cifra en color se traduce y con la cifra pelada, que es como la
  pone el código, no («Has a range of 7 tiles»);
- suma: una línea del código que alarga un texto ya montado (x.text += ...),
  que ningún extractor ve entera.

Añade además los textos que empiezan por «Palabra/Palabra», que el extractor
toma por rutas de fichero («Cleaver/Throwing mastery effect: ...»).

Lo ya revisado está en revision/frases_revisadas.tsv con su motivo. Si aparece
algo que no esté ahí, el programa lo lista y acaba con error: se traduce, o se
apunta con --apunta y se escribe el motivo a mano. No corre en la CI, que no
tiene ni las fuentes ni el juego; es parte del cierre de cada versión.
"""
import itertools
import os
import re
import subprocess
import sys
import tempfile
import tomllib
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))

import build_dist  # noqa: E402
import lotes  # noqa: E402
import measure_coverage as m  # noqa: E402
import rosetta  # noqa: E402
from check_syntax import localiza_interprete  # noqa: E402

SONDA = Path(__file__).with_name("sq_probe_frases.nut")
PRELOAD = build_dist.SRC / "scripts" / "!mods_preload" / "mod_battle_brothers_es.nut"
REVISADAS = build_dist.REPO / "es_pack" / "revision" / "frases_revisadas.tsv"
# Los mods que solo se juegan con otros: sus frases usan pares de estos.
CON = {"mod_sellswords": ["mod_legends"],
       "mod_reforged": ["mod_dynamic_perks", "mod_modular_vanilla", "mod_upd",
                        "mod_stack_based_skills", "mod_nested_tooltips"]}
VALORES = {"n": "7", "s": "Hans", "t": "[color=#1e468f]Hans[/color]", "v": "[color=#1e861e]7[/color]"}
INGLES = set("and the of with for to is are was were by from your you this will not turn turns chance "
             "their they that have been on at an in into when after each until all more less any gains "
             "gain attack attacks damage hit".split())
SUMA = re.compile(r"\b([\w.\[\]]+\.(?:text|Text|Description|Name|Title)) *(?:\+=|= *\1 *\+)")


# «Cleaver/Flail, Two-Handed» es un tipo de arma: lo compone el caso 41 de los hooks.
BARRA = re.compile(r'"((?=[A-Z][\w\' -]*/[A-Z])(?![^"]*(?:-Handed|\.\w{2,3})")(?:[^"\\\n]|\\.)* (?:[^"\\\n]|\\.)*)"')
NO_SE_VE = re.compile(r"^\s*//|\blog(?:Info|Error|Warning|Debug)\b|\bthrow\b")


def bloques_del_preload():
    """El orden de reglas y la memoria de translate() del preload: con ellos la
    sonda elige la misma regla que el juego y no se atasca con las golosas."""
    t = PRELOAD.read_text(encoding="utf-8")
    orden = re.search(r"::BattleBrothersEs\.ordenaReglas <- function \(\) \{.*?\n\};\n", t, re.S)
    memo = re.search(r"\n// Memoria de translate\(\).*?\n\}\)\(::Rosetta\);\n", t, re.S)
    piezas = (build_dist.SRC / "mod_battle_brothers_es" / "piezas.nut").read_text(encoding="utf-8")
    return orden.group(0) + piezas + "::BattleBrothersEs.ordenaReglas();\n" + memo.group(0)


def traduce(frases, packs, carpeta, stdlib, tandas=1, sq=None, dos_caminos=False):
    """[(clase, traducción)] de cada frase, en su orden. dos_caminos comprueba
    además que ::Rosetta._ da lo mismo que ::Rosetta.translate."""
    carpeta = Path(carpeta)
    orden = carpeta / "orden.nut"
    orden.write_text(bloques_del_preload(), encoding="utf-8", newline="\n")
    sq = sq or localiza_interprete()

    def corre(q):
        mias = range(q, len(frases), tandas)
        datos = carpeta / ("frases%d.nut" % q)
        with datos.open("w", encoding="utf-8", newline="\n") as f:
            f.write("::FRASES <- [\n" + "".join(rosetta.nutstr(frases[i]).replace("\r", "\\r") + "\n" for i in mias) + "];\n")
        env = dict(os.environ, ROSETTA_DIR=str(build_dist.REPO), STDLIB_DIR=str(stdlib),
                   SONDA_PACKS=";".join(map(str, packs)), SONDA_ORDEN=str(orden), SONDA_FRASES=str(datos),
                   **({"SONDA_DOS_CAMINOS": "1"} if dos_caminos else {}))
        r = subprocess.run([str(sq), str(SONDA)], capture_output=True, text=True,
                           encoding="utf-8", errors="replace", env=env)
        filas = [x.split("\t") for x in r.stdout.splitlines() if x.split("\t")[0].isdigit()]
        if len(filas) != len(mias):
            raise SystemExit("la sonda se cortó: %d de %d frases\n%s" % (len(filas), len(mias), r.stderr[-2000:]))
        return [(mias[int(x[0])], x[1], x[2]) for x in filas]

    ret = [None] * len(frases)
    with ThreadPoolExecutor(max(1, (os.cpu_count() or 2) - 1)) as ex:
        for filas in ex.map(corre, range(tandas)):
            for i, clase, es in filas:
                ret[i] = (clase, es)
    return ret


def trozos(en):
    """Parte "<expr> texto <expr>" en [("T", texto) | ("H", expr)], con anidados."""
    r, i, texto = [], 0, ""
    while i < len(en):
        if en[i] == "<" and i + 1 < len(en) and (en[i + 1].isalnum() or en[i + 1] in ":_(@!"):
            prof, j = 1, i + 1
            while j < len(en) and prof:
                prof += (en[j] == "<") - (en[j] == ">" and en[j - 1] not in "=-")
                j += 1
            if not prof:
                r += [("T", texto), ("H", en[i + 1:j - 1])]
                texto, i = "", j
                continue
        texto += en[i]
        i += 1
    r.append(("T", texto))
    return r


def formas(modo, en, exhaustivo):
    """Las frases que el juego podría mostrar con ese literal."""
    ts = trozos(en) if modo == "pattern" else [("T", en)]
    for i in range(1, len(ts)):  # "[color=" + color + "]": el hueco es el color
        if ts[i][0] == "H" and ts[i - 1][1].endswith("[color="):
            ts[i] = ("C", ts[i][1])
    fijo = "".join(x for t, x in ts if t == "T")
    if not re.search(r"[A-Za-z]{2,}", re.sub(r"\[[^\]]*\]", "", fijo)):
        return []
    huecos = [x for t, x in ts if t == "H"]
    guion = tuple("t" if "olorized" in x or "WithColor" in x else "v" if "olor" in x
                  else "s" if "ame" in x else "n" for x in huecos)
    if len(huecos) <= exhaustivo:
        combos = list(itertools.product("nstv", repeat=len(huecos)))
    else:
        combos = [guion] + [tuple(q * len(huecos)) for q in "nstv"]
        combos += [tuple(z if y == "n" else y for y in guion) for z in "sv"]
    colores = [lambda e: "%positive%" if "ositive" in e else "%damage%" if "amage" in e else "%negative%",
               lambda e: "#135213" if "ositive" in e else "#8f1e1e"]
    ret = []
    for c in combos:
        for color in colores if any(t == "C" for t, _ in ts) else colores[:1]:
            it = iter(c)
            s = "".join(x if t == "T" else color(x) if t == "C" else VALORES[next(it)] for t, x in ts)
            s = re.sub(r"%d(?![A-Za-z_])", "7", s)
            con = [VALORES[k] for k in "stn"] if re.search(r"%s(?![A-Za-z_])", s) else [""]
            ret += [re.sub(r"%s(?![A-Za-z_])", w, s) for w in con]
    return list(dict.fromkeys(ret))


def cifra_pelada(modo, en):
    """(frase con las cifras peladas, la misma en color) si todos los huecos
    parecen cifras que el código pone sin color; si no, None."""
    ts = trozos(en) if modo == "pattern" else []
    huecos = [x for t, x in ts if t == "H"]
    if (not huecos or any("olor" in x or "ame" in x for x in huecos) or "[color=<" in en
            or re.search(r"[A-Za-z]<|>[A-Za-z]", en)):  # pegado a una letra no es una cifra
        return None
    return tuple("".join(x if t == "T" else VALORES[v] for t, x in ts) for v in "nv")


def palabras(s):
    s = re.sub(r"\|[^\]\s]*\]", "]", s)  # el destino de un enlace de Reforged
    s = re.sub(r"\[/?(?:color|img|i|b|u|p|size|font)[^\]]*\]|%\w+%|[\w/]+\.(?:png|nut)", " ", s)
    return re.findall(r"[a-záéíóúüñ']+", s.lower())


def queda_ingles(en, es):
    dentro = set(palabras(en)) & INGLES
    return [p for p in palabras(es) if p in dentro]


def fuente_de(mod_id, tmp):
    """(raíz que lee el extractor, raíz con el código tal cual, rutas)."""
    if mod_id is None:
        raiz = Path(os.environ["BB_HERRAMIENTAS"]) / "comparer" / "original_current" / "scripts"
        return raiz, raiz, ["."]
    toml = build_dist.MODS[mod_id]
    raiz, destino = toml.parent / "fuente", tmp / "fuente"
    rutas = tomllib.loads(toml.read_text(encoding="utf-8"))["rutas"]
    raices = [raiz] if any((raiz / r).exists() for r in rutas) else [x for x in raiz.iterdir() if x.is_dir()]
    for x in raices:
        lotes.copia_extraible(x, destino / x.name if len(raices) > 1 else destino,
                              [r for r in rutas if (x / r).exists()])
    return destino, raiz, ["."]


def barre(mod_id, tmp, stdlib):
    """[(clase, fichero, literal)] de lo que se queda en inglés."""
    raiz, cruda, _ = fuente_de(mod_id, tmp)
    m.EXTRACCION = tmp / "extraccion.nut"
    literales = m.parse_literales(m.extrae(raiz), raiz)
    for f in sorted(cruda.rglob("*.nut")):
        for linea in f.read_text(encoding="utf-8", errors="replace").splitlines():
            if not NO_SE_VE.search(linea):
                literales += [(f.relative_to(cruda).as_posix(), "", "literal", re.sub(r"\\(['\"])", r"\1", x).replace("\\n", "\n"))
                              for x in BARRA.findall(linea)]
    _, packs = m.objetivo(mod_id)
    packs += [m.PACK.parent / (x + "_es.nut") for x in CON.get(mod_id, [])]
    frases, dueno = [], []
    for k, (_, _, modo, en) in enumerate(literales):
        if m.es_texto(re.sub(r"<[^<>]*>", "x", en) if modo == "pattern" else en):
            for f in formas(modo, en, 1 if mod_id == "mod_legends" else 2):
                frases.append(f)
                dueno.append(k)
    limpias, medias = set(), {}
    dadas = traduce(frases, packs, tmp, stdlib, 1 + len(frases) // 600)
    for k, en, (clase, es) in zip(dueno, frases, dadas):
        if clase == "OK":
            if queda_ingles(en, es.replace("\\n", "\n")):
                medias.setdefault(k, es)
            else:
                limpias.add(k)
    ret = set()
    clase_de = {f: c for f, (c, _) in zip(frases, dadas)}
    for k in limpias:
        par = cifra_pelada(*literales[k][2:4])
        if par and clase_de.get(par[0], "OK") != "OK" and clase_de.get(par[1]) == "OK":
            ret.add(("cifra", literales[k][0], literales[k][3].replace("\n", "\\n").replace("\t", " ")))
    for k in set(dueno) - limpias:
        ret.add(("media" if k in medias else "frase", literales[k][0], literales[k][3].replace("\n", "\\n").replace("\t", " ")))
    for f in sorted(cruda.rglob("*.nut")):
        for linea in f.read_text(encoding="utf-8", errors="replace").splitlines():
            if SUMA.search(linea) and not linea.lstrip().startswith("//"):
                ret.add(("suma", f.relative_to(cruda).as_posix(), " ".join(linea.split())))
    return len(set(dueno)), sorted(ret)


def lee_revisadas():
    if not REVISADAS.is_file():
        return {}
    filas = [x.split("\t") for x in REVISADAS.read_text(encoding="utf-8").splitlines()
             if x and not x.startswith("#")]
    return {tuple(x[:4]): x[4] for x in filas}


def main(args):
    apunta = "--apunta" in args
    mods = [a for a in args if not a.startswith("--")] or ["vanilla", *build_dist.MODS]
    stdlib = m.localiza_stdlib_dir()
    revisadas, nuevas = lee_revisadas(), []
    for mod in mods:
        with tempfile.TemporaryDirectory(prefix="barrido_") as tmp:
            n, halladas = barre(None if mod == "vanilla" else mod, Path(tmp), stdlib)
        claves = {(mod, *h) for h in halladas}
        frescas = sorted(claves - set(revisadas))
        sobran = [k for k in revisadas if k[0] == mod and k not in claves]
        print("%s: %d literales, %d por revisar, %d ya revisadas, %d apuntadas que ya no salen"
              % (mod, n, len(frescas), len(claves) - len(frescas), len(sobran)), flush=True)
        if apunta:
            for k in sobran:
                del revisadas[k]
        nuevas += frescas
    if apunta:
        for k in nuevas:
            revisadas[k] = "SIN REVISAR"
        cabecera = [x for x in (REVISADAS.read_text(encoding="utf-8").splitlines() if REVISADAS.is_file() else [])
                    if x.startswith("#")]
        REVISADAS.write_text("\n".join(cabecera + ["\t".join((*k, v)) for k, v in sorted(revisadas.items())]) + "\n",
                             encoding="utf-8", newline="\n")
        return 0
    for k in nuevas:
        print("NUEVA: " + " | ".join(k)[:400])
    sin_motivo = [k for k, v in revisadas.items() if k[0] in mods and v in ("", "SIN REVISAR")]
    for k in sin_motivo:
        print("SIN MOTIVO: " + " | ".join(k)[:400])
    return 1 if nuevas or sin_motivo else 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv[1:]))
