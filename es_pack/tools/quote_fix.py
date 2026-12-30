"""OBSOLETE since 18 August 2026, kept as a historical reference.

Upstream fixed the two bugs that made this post-step necessary: 80a3bda (our PR
#3, merged) and 32ad815 (Suor's own implementation after closing #4). Checked:
with the previous rosetta.py, load_ref aborts on the corpus with raw braces and
quotes; with the current one it loads the 15489 pairs just as with the encoded
corpus. Do not use it in new regenerations.

Re-encodes problematic characters in a rosetta format file so that it can still
be consumed as a reference (-r) by rosetta.py 0.4.0:

- \\" inside values -> \\x22 (the en tokenizer truncates at the first quote,
  escaped or not)
- { and } inside en/es/nN values -> \\x7b / \\x7d (stray braces throw load_ref's
  block counter out of step)

Only value assignment lines are touched; the // _code comments are left intact so
that their matching keys do not change between cycles. Idempotent.
"""
import re
import sys
from pathlib import Path

ESCAPED_QUOTE_RE = re.compile(r'(?<!\\)((?:\\\\)*)\\"')
VALUE_LINE_RE = re.compile(r'^(\s*(?:en|es|n\d+)\s*=\s*)("(?:[^"\\]|\\.)*")(,?\s*)$', re.M)


def _encode_braces(m):
    val = ESCAPED_QUOTE_RE.sub(r'\1\\x22', m.group(2))
    return m.group(1) + val.replace("{", "\\x7b").replace("}", "\\x7d") + m.group(3)


def fix(text):
    return VALUE_LINE_RE.sub(_encode_braces, text)


def main():
    path = Path(sys.argv[1])
    text = path.read_text(encoding="utf-8")
    quotes = sum(len(ESCAPED_QUOTE_RE.findall(m.group(2))) for m in VALUE_LINE_RE.finditer(text))
    fixed = fix(text)
    braces = fixed.count("\\x7b") + fixed.count("\\x7d") - (text.count("\\x7b") + text.count("\\x7d"))
    path.write_text(fixed, encoding="utf-8")
    print("comillas re-codificadas:", quotes)
    print("llaves re-codificadas:", braces)


if __name__ == "__main__":
    main()
