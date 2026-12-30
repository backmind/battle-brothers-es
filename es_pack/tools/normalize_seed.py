"""Converts the base_es.nut of the legacy compiler into minimal blocks that
load_ref (rosetta.py 0.4.0) parses safely.

It also re-encodes inner double quotes as \\x22 and stray braces as \\x7b /
\\x7d: the reference tokenizer of 0.4.0 ("[^"]+") was not aware of escapes and
truncated at the first quote, even if it was escaped; and stray { } braces
inside a value threw load_ref's block counter out of step (there was no
dedicated token branch for "es = ...", it fell to the catch-all "other", which
excluded { }). Upstream has fixed both since, and the vendored version reads
whole strings. \\x22/\\x7b/\\x7d are valid in Python (ast.literal_eval) and in
Squirrel's lexer, and avoided both problems at the root.
"""
import ast
import re
import sys
from pathlib import Path

PAIR_RE = re.compile(
    r'\{\s*(?P<mode>mode = "pattern"\s*)?'
    r'en = (?P<en>"(?:[^"\\]|\\.)*")\s*'
    r'es = (?P<es>"(?:[^"\\]|\\.)*")\s*\}',
    re.S,
)


def sq(s):
    out = (s.replace("\\", "\\\\")
            .replace('"', "\\x22")
            .replace("{", "\\x7b")
            .replace("}", "\\x7d")
            .replace("\n", "\\n")
            .replace("\r", "\\r")
            .replace("\t", "\\t"))
    return '"' + out + '"'


def main():
    src = Path(sys.argv[1]).read_text(encoding="utf-8")
    out = ['if (!("Rosetta" in getroottable())) return;\n',
           'local rosetta = {\n    mod = {id = "vanilla", version = "1.5.1.8"}\n'
           '    author = "seed"\n    lang = "es"\n}\nlocal pairs = [\n']
    n = 0
    for m in PAIR_RE.finditer(src):
        mode = '        mode = "pattern"\n' if m.group("mode") else ""
        en = sq(ast.literal_eval(m.group("en")))
        es = sq(ast.literal_eval(m.group("es")))
        out.append("    {\n%s        en = %s\n        es = %s\n    }\n" % (mode, en, es))
        n += 1
    out.append("]\n::Rosetta.add(rosetta, pairs);\n")
    Path(sys.argv[2]).write_text("".join(out), encoding="utf-8")
    print("pares:", n)


if __name__ == "__main__":
    main()
