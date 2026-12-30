"""Rellena las cifras del README de portada desde el corpus real.

Mantiene dos bloques de README.md, cada uno entre sus marcadores:

- INSIGNIAS: la fila de badges del pack y del juego base. Las que dependen del
  repo (build del juego verificada, cobertura) salen de las constantes de
  build_dist.py; las dinámicas (última versión del juego, versión del pack,
  descargas) las resuelve shields.io al mostrarse.
- OBJETIVOS: la tabla "Qué se traduce", una fila por juego o mod traducido, con
  la última versión publicada de cada uno. Los mods salen de su fuente.toml:
  el que lleva `nombre` tiene fila.
- METRICAS: el cuadro de cifras del corpus, contado con el mismo clasificador
  que usa el build.

Así el README nunca miente por desactualización: las cifras salen del corpus
del commit, sin mano humana.

Uso:
    PYTHONUTF8=1 uv run python es_pack/tools/update_readme_metrics.py
    PYTHONUTF8=1 uv run python es_pack/tools/update_readme_metrics.py --check

Sin argumentos reescribe el bloque si ha cambiado. Con --check no escribe:
devuelve 1 si el bloque está desactualizado, que es lo que ejecuta la CI
para impedir que un cambio de corpus llegue sin su cuadro al día.
"""
import re
import sys
import tomllib
from pathlib import Path
from urllib.parse import quote

REPO = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(REPO / "es_pack" / "tools"))

import build_dist

README = REPO / "README.md"
INICIO = "<!-- METRICAS:INICIO"
FIN = "<!-- METRICAS:FIN -->"
INICIO_INS = "<!-- INSIGNIAS:INICIO"
FIN_INS = "<!-- INSIGNIAS:FIN -->"
INICIO_OBJ = "<!-- OBJETIVOS:INICIO"
FIN_OBJ = "<!-- OBJETIVOS:FIN -->"
REPO_GH = "backmind/battle-brothers-es"

GOG_BUILDS = ("https://content-system.gog.com/products/1590012242/os/windows/"
              "builds?generation=2")


def objetivos():
    """Lo que traduce el pack: el juego base y los mods con `nombre` en su
    fuente.toml, del que tiene más frases al que menos. Las de los mods que
    solo existen para otro (las dependencias de Reforged) se suman a las suyas."""
    ret = [{
        "nombre": "Battle Brothers y sus expansiones",
        "verificada": build_dist.GAME_VERSION,
        "frases": pares(build_dist.CORPUS),
        "ultima": ("Última versión del juego en GOG",
                   "https://img.shields.io/badge/dynamic/json?url=%s&query=%s&label=%s&color=1565c0"
                   % (quote(GOG_BUILDS, safe=""), quote("$.items[0].version_name", safe=""),
                      quote("última del juego", safe="")),
                   "https://www.gog.com/game/battle_brothers"),
    }]
    fuentes = {m: tomllib.loads(t.read_text(encoding="utf-8")) for m, t in build_dist.MODS.items()}
    mods = []
    for m, f in fuentes.items():
        if "nombre" not in f:
            continue
        suyos = [m] + [x for x in build_dist.CON.get(m, []) if "nombre" not in fuentes[x]]
        # Los que solo están en Nexus no dan insignia de versión: va un enlace fijo.
        rel = f.get("releases")
        mods.append({
            "nombre": "[%s](%s)" % (f["nombre"], f["pagina"]),
            "verificada": f["etiqueta"],
            "frases": sum(pares(build_dist.CORPUS.parent / (x + "_es.nut")) for x in suyos),
            "ultima": (("Última versión de " + f["nombre"],
                        "https://img.shields.io/github/v/release/%s?label=&color=1565c0" % rel,
                        "https://github.com/%s/releases/latest" % rel) if rel else
                       (f["nombre"] + " en Nexus", "https://img.shields.io/badge/Nexus-1565c0", f["pagina"])),
        })
    return ret + sorted(mods, key=lambda o: -o["frases"])


def pares(corpus):
    return sum(1 for b in build_dist.load_blocks(corpus) if build_dist.classify(b) == "dist")


def n(v):
    """Número con separador de miles en estilo español."""
    return format(v, ",d").replace(",", ".")


def medidas():
    bloques = build_dist.load_blocks(build_dist.CORPUS)
    cubos = {"dist": [], "wip": [], "drop": []}
    for b in bloques:
        cubos[build_dist.classify(b)].append(b)
    patrones = sum(1 for b in cubos["dist"] if build_dist.is_rule_pair(b))
    composicion = sum(1 for b in cubos["dist"] if "@composicion" in b)
    corpus = build_dist.CORPUS.read_text(encoding="utf-8")
    internos = len(re.findall(r"^\s*// en = ", corpus, re.M))
    ids = build_dist.IDS.read_text(encoding="utf-8").count('{id = "scripts/')
    # ui/mods/ son scripts propios, no módulos del juego traducidos.
    ui = REPO / "es_pack" / "src" / "ui"
    js = sum(1 for p in ui.rglob("*.js") if p.relative_to(ui).parts[0] != "mods")
    return [
        ("Pares distribuidos", n(len(cubos["dist"]))),
        ("De ellos, patrones con variables", n(patrones)),
        ("De ellos, nacidos fuera de la extracción (composición, MSU, QA)", n(composicion)),
        ("Pares por id (homógrafos)", n(ids)),
        ("En cuarentena de patrones", n(len(cubos["wip"]))),
        ("Sin traducir", n(len(cubos["drop"]))),
        ("Claves internas adjudicadas", n(internos)),
        ("Módulos de interfaz traducidos", n(js)),
    ]


def bloque():
    filas = "\n".join("| %s | %s |" % (k, v) for k, v in medidas())
    return (
        "%s (autogenerado por es_pack/tools/update_readme_metrics.py; "
        "no editar a mano) -->\n"
        "| | |\n|---|---|\n%s\n%s" % (INICIO, filas, FIN)
    )


def estatica(etiqueta, valor, color):
    """URL de un badge estático de shields.io, con su escapado propio."""
    def esc(s):
        return quote(s.replace("-", "--").replace("_", "__"), safe="")
    return "https://img.shields.io/badge/%s-%s-%s" % (esc(etiqueta), esc(valor), color)


def insignias():
    """Lo que el jugador quiere saber de un vistazo, del pack y del juego base."""
    return [
        ("Versión del pack",
         "https://img.shields.io/github/v/release/%s?label=%s&color=8b0000"
         % (REPO_GH, quote("versión", safe="")),
         "https://github.com/%s/releases/latest" % REPO_GH),
        ("Verificada en Battle Brothers " + build_dist.GAME_VERSION,
         estatica("verificada en", "Battle Brothers " + build_dist.GAME_VERSION, "2e7d32"), "#qué-se-traduce"),
        objetivos()[0]["ultima"],
        ("Frases traducidas: " + build_dist.COBERTURA,
         estatica("frases traducidas", build_dist.COBERTURA, "2e7d32"), "#qué-se-traduce"),
        ("Descargas",
         "https://img.shields.io/github/downloads/%s/total?label=descargas&color=555" % REPO_GH,
         "https://github.com/%s/releases" % REPO_GH),
    ]


def bloque_objetivos():
    # La del juego lleva su rótulo en la fila de badges; en la tabla sobra.
    rotulo = quote("última del juego", safe="")
    filas = "\n".join("| %s | %s | [![%s](%s)](%s) | %s | %s |"
                      % (o["nombre"], o["verificada"], o["ultima"][0], o["ultima"][1].replace(rotulo, ""),
                         o["ultima"][2], n(o["frases"]), build_dist.COBERTURA)
                      for o in objetivos())
    return ("%s (autogenerado por es_pack/tools/update_readme_metrics.py; "
            "no editar a mano) -->\n"
            "| Qué | Verificada en | Última publicada | Frases | Traducidas |\n|---|---|---|---|---|\n%s\n%s"
            % (INICIO_OBJ, filas, FIN_OBJ))


def bloque_insignias():
    lineas = "\n".join("[![%s](%s)](%s)" % i for i in insignias())
    return ("%s (autogenerado por es_pack/tools/update_readme_metrics.py; "
            "no editar a mano) -->\n%s\n%s" % (INICIO_INS, lineas, FIN_INS))


def sustituye(texto, inicio, fin, contenido):
    i = texto.find(inicio)
    f = texto.find(fin)
    if i < 0 or f < 0:
        raise SystemExit("README.md no tiene los marcadores %s" % inicio[5:])
    return texto[:i] + contenido + texto[f + len(fin):]


def main(argv):
    texto = README.read_text(encoding="utf-8")
    nuevo = sustituye(texto, INICIO, FIN, bloque())
    nuevo = sustituye(nuevo, INICIO_INS, FIN_INS, bloque_insignias())
    nuevo = sustituye(nuevo, INICIO_OBJ, FIN_OBJ, bloque_objetivos())
    if nuevo == texto:
        print("el cuadro ya está al día")
        return 0
    if "--check" in argv:
        print("el cuadro de métricas del README está DESACTUALIZADO; "
              "pasa update_readme_metrics.py y commitea el resultado")
        return 1
    README.write_text(nuevo, encoding="utf-8", newline="")
    print("cuadro actualizado")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
