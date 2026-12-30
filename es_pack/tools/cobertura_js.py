"""Sweep D: the interface layer in JavaScript.

The three classes of cobertura.py look at the Squirrel side. But part of the
game's labels (buttons, column titles, fixed messages) is written by hand in
the .js files of the interface, which Rosetta 0.6.0 CANNOT touch: the pack's ui
addon translates the game's by replacing the whole file. The ones of the mods
are changed without replacing anything, by the files in src/ui/mods/, and this
sweep does not look at them.

This sweep takes from each .js of the game the literals that look like
user-facing text, checks whether the pack replaces that file and, if it does,
whether the literal is still in English. Whatever comes out is a label the
player sees in English.

Usage: PYTHONUTF8=1 uv run python es_pack/tools/cobertura_js.py [-v]
"""
import re
import sys
import zipfile
from pathlib import Path

REPO = Path(__file__).resolve().parents[2]
from rutas import DATA  # noqa: E402  see rutas.py
ADDON = REPO / "es_pack" / "src" / "ui"

# text between template tags: <div ...>Texto</div>
ENTRE = re.compile(r">([A-Z][A-Za-z0-9 ,.:!?'()/-]{2,60})<")
# loose literals that look like a sentence
SUELTO = re.compile(r"['\"]([A-Z][a-z]+(?: [A-Za-z0-9,.:!?'()-]+){1,12})['\"]")
# what is not user-facing text even if it looks like it
RUIDO = re.compile(r"^(Div|Span|Class|Id|Src|Href|Px|Rgb|True|False|Null|Undefined|Function|Object|Array|"
                   r"String|Number|Boolean|Error|Warning|Debug|Info)\b|"
                   r"^[A-Z][a-z]+([A-Z][a-z]+)+$|\.(png|jpg|css|js|html)$|^ui/|^gfx/")


def literales(txt):
    """returns (text, form) where form says how it appeared: between tags or
    between quotes. It has to be kept: the same text can be a label in one
    place and a data key in another (if ('Stash' in _data)), and comparing them
    without telling them apart gives false positives."""
    out = {}
    for rx, forma in ((ENTRE, "tag"), (SUELTO, "cita")):
        for m in rx.finditer(txt):
            s = m.group(1).strip()
            if len(s) < 3 or RUIDO.search(s):
                continue
            if not re.search(r"[a-z]", s):
                continue
            out.setdefault(s, forma)
    return list(out.items())


def main():
    verbose = "-v" in sys.argv
    z = zipfile.ZipFile(DATA / "data_001.dat")
    js = [n for n in z.namelist() if n.endswith(".js") and n.startswith("ui/")]
    nuestros = {str(p.relative_to(ADDON).as_posix()): p for p in ADDON.rglob("*.js")}

    tot_lit = tot_sin = ficheros = 0
    sin_cubrir = {}
    for n in sorted(js):
        rel = n[3:]  # removes "ui/"
        txt = z.read(n).decode("utf-8", "replace")
        lits = literales(txt)
        if not lits:
            continue
        tot_lit += len(lits)
        if rel in nuestros:
            mio = nuestros[rel].read_text(encoding="utf-8", errors="replace")
            quedan = []
            for s, forma in lits:
                sigue = ((">" + s + "<") in mio if forma == "tag"
                         else ("'" + s + "'") in mio or ('"' + s + '"') in mio)
                if sigue:
                    quedan.append(s)
        else:
            quedan = [s for s, _ in lits]
        ficheros += 1
        if quedan:
            tot_sin += len(quedan)
            sin_cubrir[rel] = (rel in nuestros, quedan)

    print(f"ficheros .js del juego con texto: {ficheros}")
    print(f"literales de usuario detectados:  {tot_lit}")
    print(f"   sustituidos por el addon:      {tot_lit - tot_sin}")
    print(f"   EN INGLES todavia:             {tot_sin}\n")
    for rel in sorted(sin_cubrir, key=lambda k: -len(sin_cubrir[k][1])):
        tenemos, quedan = sin_cubrir[rel]
        marca = "(fichero ya sustituido)" if tenemos else ""
        print(f"  {rel}  {len(quedan)} {marca}")
        if verbose or len(quedan) <= 6:
            for s in quedan[:12]:
                print(f"       {s}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
