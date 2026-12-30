"""Warns when Rosetta moves underneath what the pack replicates.

The problem it solves: the pack does not only *use* Rosetta, in two places it
**duplicates** it. `build_dist.py` decides which pair is distributed and which pair
goes to quarantine by reimplementing the contract of `validateRule`, and it has a
hand-made copy of the set of sub types the runtime accepts. If upstream adds a type
or changes a rule, nothing warns: the build stays green and starts sending good
pairs to quarantine, or the other way round, distributing pairs that the runtime
will reject when loading, and the latter aborts the whole translation in the game
of whoever installs it.

Watching "whether upstream moved" is no use: it moves with every commit and people
learn to ignore the warning. This watches only the specific pieces we depend on.

Usage:
    PYTHONUTF8=1 uv run python es_pack/tools/check_upstream_drift.py
    PYTHONUTF8=1 uv run python es_pack/tools/check_upstream_drift.py --ref master
    PYTHONUTF8=1 uv run python es_pack/tools/check_upstream_drift.py <path to the .nut>

With no arguments it uses the runtime of the working tree. With `--ref` it reads it
from a branch, which is what makes it possible to automate it: `git fetch upstream`
and then `--ref upstream/master` says whether the new version affects us before
adopting it.

Returns 0 if nothing of ours has moved and 1 if something has to be looked at.

## Two kinds of watch, because there are two kinds of coupling

**Mirror.** We have a copy of data that lives in the runtime, so there is no
need to pin anything: the copy is compared with the original and that is enough. It
is the case of the sub types, which are derived from the runtime's `subRes` and
compared with the `SUBS` constant of `build_dist.py`.

**Contract.** We have reimplemented some logic, and a copy cannot be compared
with its original. There the hash of the function body is pinned and a warning is
given when it changes, so that someone goes and reads what changed. It is the case
of `validateRule` and of the two functions that define the pattern syntax
`classify()` takes for granted. `translate` is pinned as well, because the preload
wraps it with its memo.

A hash that changes does not mean something is broken: it may be a comment. It
means "go and read it". Once it has been read and it does not affect us, the pinned
hash is updated with the reason, like `ACEPTADOS` in `check_ui_drift.py`.
"""
import hashlib
import re
import subprocess
import sys
from pathlib import Path

REPO = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(REPO / "es_pack" / "tools"))

# The paths inside Suor's repo, which are the ones that work for --ref. In this
# repo the working copy lives in vendor/rosetta with the same structure. Since
# 0.6.0 the core (subRes and the pinned functions) lives in rosetta/core.nut and
# !rosetta.nut only declares the version and includes the rest; up to 0.5.x
# everything was in !rosetta.nut. Both are read and joined.
RUNTIME_REL = "scripts/!mods_preload/!rosetta.nut"
CORE_REL = "rosetta/core.nut"
VENDOR = REPO / "vendor" / "rosetta"

# Pinned function bodies, with the ref they were taken from and what matters to us
# in each one. When adopting a new version of Rosetta, the ones that have changed
# are read and the hash is updated with the reason.
PINES = {
    "validateRule": (
        "b35e7ac31d8fccb0",
        "es el contrato que classify() reimplementa en build_dist.py: capturas "
        "duplicadas, dos :str seguidos, tipo de sub no soportado y label del es "
        "que no existe en el en. Si cambia, classify() puede clasificar mal."),
    "parsePattern": (
        "4db00fe7a0605795",
        "define qué es una captura en el lado en. classify() da por supuesto "
        "que la forma es <nombre:tipo> y nada más."),
    "parseReplacement": (
        "a037a4f73e9a560f",
        "define qué es una captura en el lado traducido, donde el tipo es "
        "opcional (<nombre> o <nombre:flag>)."),
    "translate": (
        "7e16a34e55acbfbd",
        "el preload mod_battle_brothers_es.nut la envuelve con memoria: da por "
        "supuestos su firma (_str, _id, _skip_rule) y que el resultado solo "
        "depende del texto durante una llamada. Si upstream añade memoria "
        "propia o cambia la firma, el envoltorio sobra o pierde argumentos."),
}
PIN_REF = "46c38ea"
"""Upstream ref the hashes in PINES came from. When adopting 0.5.0 (dde98e9) none
of the three contracts moved: the runtime change was the :val regex (thousands
separator), which touches neither the sub names nor validateRule, so the hashes are
kept and only the reference goes up. In 0.6.0 (46c38ea) only parseReplacement moved
(da708b9): the regex of the translated side no longer captures the flag separately,
it is split on ":" so that it does not return "" instead of null when it is
missing. The form is still <nombre> or <nombre:flag>, so classify() does not
change."""

VERSION_ESPERADA = "0.6.0"
"""The adopted version: the vendored one, against which the pinned hashes have been
read. The pack still requires 0.5.0 in its header and works with both (since 0.6.0
the base_es pairs are loaded in Rosetta's queue, and the preload waits for it). A
runtime newer than this calls for reviewing what it brings."""


def lee_runtime(origen=None, ref=None):
    """The text of the runtime, from the working tree or from a branch:
    !rosetta.nut plus rosetta/core.nut if it exists (0.6.0 onwards)."""
    if ref:
        def git_show(rel):
            r = subprocess.run(["git", "-C", str(REPO), "show", f"{ref}:{rel}"],
                               capture_output=True, text=True, encoding="utf-8")
            return r.stdout if r.returncode == 0 else None
        principal = git_show(RUNTIME_REL)
        if principal is None:
            raise SystemExit("no puedo leer %s en %s" % (RUNTIME_REL, ref))
        nucleo = git_show(CORE_REL)
        return principal + ("\n" + nucleo if nucleo else ""), f"{ref}:{RUNTIME_REL}"
    ruta = Path(origen) if origen else VENDOR / RUNTIME_REL
    if not ruta.is_file():
        raise SystemExit(
            "no encuentro el runtime en %s. Pásame la ruta al !rosetta.nut, o "
            "--ref <rama> si está en una rama de este repositorio." % ruta)
    texto = ruta.read_text(encoding="utf-8", errors="replace")
    # The core goes next to !rosetta.nut, two folders up.
    nucleo = ruta.parent.parent.parent / CORE_REL
    if nucleo.is_file():
        texto += "\n" + nucleo.read_text(encoding="utf-8", errors="replace")
    return texto, str(ruta)


def subs_del_runtime(texto):
    """The sub types the runtime accepts, derived from its subRes table.

    If upstream restructures that block, this fails instead of returning a partial
    set: a mirror that silently falls short is worse than an error, because it
    sends good pairs to quarantine without saying anything.
    """
    bloque = re.search(r"subRes\s*=\s*\(function\s*\(\)\s*\{(.*?)\n    \}\)\(\)",
                       texto, re.S)
    if not bloque:
        raise SystemExit("no localizo el bloque subRes en el runtime: upstream "
                         "lo ha reestructurado y hay que revisar este parser")
    cuerpo = bloque.group(1)
    tabla = re.search(r"local\s+res\s*=\s*\{(.*?)\n\s*\}", cuerpo, re.S)
    if not tabla:
        raise SystemExit("localizo subRes pero no su tabla res: revisar este "
                         "parser contra el runtime nuevo")
    tipos = set(re.findall(r"^\s*(\w+)\s*=", tabla.group(1), re.M))
    # the derived ones: res[key + "_tag"] for each key of a foreach list
    for sufijo in re.findall(r'res\[key\s*\+\s*"(\w+)"\]', cuerpo):
        for lista in re.findall(r"foreach\s*\(\s*key\s+in\s*\[([^\]]*)\]", cuerpo):
            tipos |= {k + sufijo for k in re.findall(r'"(\w+)"', lista)}
    return tipos


def cuerpo_de(texto, nombre):
    """The body of a runtime function, with its spaces normalized."""
    m = re.search(r"\n    function %s\b.*?\n    \}" % re.escape(nombre),
                  texto, re.S)
    if not m:
        return None
    return re.sub(r"\s+", " ", m.group(0)).strip()


def huella(cuerpo):
    return hashlib.sha256(cuerpo.encode("utf-8")).hexdigest()[:16]


def version_declarada(texto):
    m = re.search(r'^\s*Version\s*=\s*"([^"]+)"', texto, re.M)
    return m.group(1) if m else None


def revisa(texto):
    """List of (class, what, detail) with what has moved."""
    avisos = []

    from build_dist import SUBS
    del_runtime = subs_del_runtime(texto)
    if del_runtime != SUBS:
        faltan = del_runtime - SUBS
        sobran = SUBS - del_runtime
        detalle = []
        if faltan:
            detalle.append("el runtime admite y build_dist no conoce: %s "
                           "(se están mandando a cuarentena pares válidos)"
                           % ", ".join(sorted(faltan)))
        if sobran:
            detalle.append("build_dist cree soportados y el runtime no: %s "
                           "(se distribuirían pares que el runtime rechaza al "
                           "cargar, y eso aborta la traducción entera)"
                           % ", ".join(sorted(sobran)))
        avisos.append(("ESPEJO", "SUBS en build_dist.py", "; ".join(detalle)))

    for nombre, (pin, porque) in PINES.items():
        cuerpo = cuerpo_de(texto, nombre)
        if cuerpo is None:
            avisos.append(("AUSENTE", nombre,
                           "ya no existe con ese nombre en el runtime. %s" % porque))
            continue
        actual = huella(cuerpo)
        if actual != pin:
            avisos.append(("CONTRATO", nombre,
                           "cambió (%s -> %s). %s" % (pin, actual, porque)))

    v = version_declarada(texto)
    if v is None:
        avisos.append(("VERSION", "Version", "no la encuentro en el runtime"))
    elif v != VERSION_ESPERADA:
        avisos.append(("VERSION", "Version",
                       "el runtime declara %s y la versión adoptada es %s. "
                       "Si es mayor, toca revisar qué trae y adoptarla; si es "
                       "menor que la 0.5.0 que exige la cabecera, el pack no "
                       "cargaría."
                       % (v, VERSION_ESPERADA)))
    return avisos


def main(argv):
    ref = None
    if "--ref" in argv:
        i = argv.index("--ref")
        if i + 1 >= len(argv):
            raise SystemExit("--ref necesita una rama")
        ref = argv[i + 1]
        argv = argv[:i] + argv[i + 2:]
    origen = argv[0] if argv else None

    texto, de_donde = lee_runtime(origen, ref)
    avisos = revisa(texto)

    print("runtime:  %s" % de_donde)
    print("pines de: %s" % PIN_REF)
    if not avisos:
        print()
        print("Nada de lo que el pack replica se ha movido.")
        return 0

    print()
    for clase, que, detalle in avisos:
        print("%s  %s" % (clase, que))
        print("   %s" % detalle)
        print()
    print("%d aviso(s). Esto no significa que algo esté roto: significa que hay"
          % len(avisos))
    print("que ir a leerlo. Si no nos afecta, se actualiza el pin de este")
    print("fichero con el motivo, en el mismo commit que adopta la versión.")
    return 1


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
