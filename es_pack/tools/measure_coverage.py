"""Measures how many literals of the game tree are not covered by any pair of the corpus,
by running Rosetta's REAL matcher (::Rosetta.translate) outside the game. It does not
compare strings.

## Why comparing strings is no use

The corpus generalizes on purpose. A single typed pair

    en = "<actor:str> gains <v:val_tag> Experience"

covers dozens of different concrete literals of the game. The extractor (`rosetta.py
-les`) cannot rebuild those values statically: for an expression put together by
concatenation it can only get a TEMPLATE with untyped markers ("<actor> gains <v>
Experience"), which is not a real literal and cannot be compared reliably against the
typed pair of the corpus. Comparing strings against those templates is exactly the method
that was already tried twice (23 Aug 2026) and gave 907 and 1447 gaps, almost all of them
false positives of that generalization: it is not repeated here, and those figures are
not quoted.

## The method that does work

It starts a real Squirrel (outside the game, through `sq_bootstrap.nut`), loads the
runtime (`!rosetta.nut`) and the built pack (`build_dist.py`), and runs
`::Rosetta.translate()` itself on each extracted literal (`sq_probe_coverage.nut` does
the probing; this module prepares its data and aggregates its output):

- The STATIC literals (fixed text, no concatenation) ARE the real string that appears in
  the game: they are passed to `translate()` as is and the result is the real answer of
  the matcher. To tell "not found" from "a pair whose `es` is identical to the `en`"
  (~576 known cases, proper names, already audited and not repeated here), direct
  membership in the runtime's `strs` map, exposed by the probe, is checked as well.
- The PATTERN literals (templates of a concatenation, `mode="pattern"` in the extractor
  output) are not a real string and cannot be tested the same way: the probe uses
  `_iterKeys()`, the real function `translate()` uses to decide which rules to try. If no
  non-empty key of the template has rules in the `rules` map of the loaded pack, it is a
  real gap (no rule could apply, for certain). If some key does have rules, it is counted
  as a CANDIDATO (candidate): there is a real rule that could apply, but the complete
  match (types of the captures) is not proven without the real value that only the running
  game provides.
  See the docstring of `sq_probe_coverage.nut` for the detail of why the empty key of
  `_iterKeys()` is discarded.

## The four cases of the corpus, and where each one comes in here

A literal with no pair at all (case 1 of TAREA-cobertura.md) comes out as HUECO (gap). A
pair with an empty `es` (case 2, "drop") is not in the loaded pack, so a literal that
only has that pair also comes out as HUECO here; to avoid mistaking it for real absence,
this module crosses the gaps against the "drop" and "wip" buckets that
`build_dist.classify()` already computes over the whole corpus, and records the ones that
already have an unshipped pair as translation debt, not coverage debt. Case 3 (a pair
translated to itself) is already measured and exhausted (23 Aug 2026) and is not repeated
here. Case 4 (a correct pair that the game never looks up because a hook is missing) is
INVISIBLE to this method by construction: the literal is covered, and it really is; see
the notice about this limit in the report.

## Scope: only the Squirrel side

`rosetta.py -les` only processes `*.nut`, so the 36 `.js` modules of the interface addon
(case closed in TAREA-js-addon.md) never enter the list of literals: there is no need to
set them aside by hand, the extractor itself does not see them. The labels drawn by the
C++ engine (map region) are almost never `.nut` literals themselves either, but if the
source name DOES live in a Squirrel literal (entity tables, faction names), it may appear
in the list and come out as HUECO because it cannot be intercepted by design: it is
something to review by hand among the big gaps and set aside in the report, not something
this tool can discard by itself with a general rule.

Usage:
    PYTHONUTF8=1 uv run python es_pack/tools/measure_coverage.py [ruta_scripts]
    PYTHONUTF8=1 uv run python es_pack/tools/measure_coverage.py --mod mod_legends [ruta]

With `--mod <id>` (a mod of build_dist.MODS) it measures the pinned source of that mod
(by default the `fuente/` folder next to its `fuente.toml`) with the base game pack and
the mod's pack loaded at the same time, which is what the player sees: the mod reuses
texts of the game that only the base corpus covers. Without `--mod` only the base pack is
loaded, so that a pair of the mod does not inflate the figure of the game.

`ruta_scripts` is the `scripts/` folder of the decompiled game tree. If it is left out,
`SCRIPTS_DIR` is looked up in the environment or in `.env`, and if it is not there
either, the known path of the game tools tree is tried (the same idea as
`RUTAS_CONOCIDAS` in `check_syntax.py`). It also needs:

- `STDLIB_DIR` (environment or `.env`): the folder where `stdlib.zip` was unpacked, to
  start Squirrel outside the game.
- A Squirrel interpreter: located the same way as in `check_syntax.py` (`SQ_BIN`, PATH, or
  the known path).
- The built pack in `es_pack/build/mod_battle_brothers_es/base_es.nut` (run
  `build_dist.py` first if it does not exist).

Like `check_ui_drift.py` and `gt_align.py`, this tool DOES need external resources (the
game tree, the unpacked stdlib and a Squirrel interpreter) and cannot run on just any
machine: that is why there is no end-to-end test in the suite, only tests of the parts
that do not depend on them (grouping by family, crossing against drop/wip). If any of
this is missing, the error message says exactly what is missing and how to provide it.

It writes in `es_pack/build/` (it does not touch the corpus or the pack):

- `cov_extraccion.nut`   the raw output of `rosetta.py -les` over the tree
- `cov_literales.nut`    the same literals, ready for the probe to read
- `cov_huecos.tsv`       static and pattern gaps, with file and family
- `cov_candidatos.tsv`   pattern candidates not fully confirmed
- `cov_resumen.txt`      aggregate figures, by class and by family
"""
import os
import re
import subprocess
import sys
from collections import Counter
from pathlib import Path

REPO = Path(__file__).resolve().parents[2]
TOOLS = Path(__file__).resolve().parent
BUILD = REPO / "es_pack" / "build"
ENV_FILE = REPO / ".env"

sys.path.insert(0, str(TOOLS))
sys.path.insert(0, str(REPO / "vendor" / "rosetta"))
import build_dist  # noqa: E402  real buckets of the corpus, get_field
import check_syntax  # noqa: E402  localiza_interprete
import rosetta  # noqa: E402  nutstr

PACK = BUILD / "mod_battle_brothers_es" / "base_es.nut"
EXTRACCION = BUILD / "cov_extraccion.nut"
DATOS_PROBE = BUILD / "cov_literales.nut"
PROBE_NUT = TOOLS / "sq_probe_coverage.nut"
PRELOAD = build_dist.SRC / "scripts" / "!mods_preload" / "mod_battle_brothers_es.nut"
HUECOS_TSV = BUILD / "cov_huecos.tsv"
CANDIDATOS_TSV = BUILD / "cov_candidatos.tsv"
RESUMEN_TXT = BUILD / "cov_resumen.txt"

from rutas import ARBOLES  # noqa: E402  see rutas.py
RUTA_CONOCIDA_SCRIPTS = ARBOLES / "original_current" / "scripts"

FICHERO_RE = re.compile(r"^    // FILE: (.*)$", re.M)
BLOQUE_RE = re.compile(r"\n    \{.*?\n    \}", re.S)


def _valor_env(nombre):
    v = os.environ.get(nombre)
    if v:
        return v
    if ENV_FILE.is_file():
        for linea in ENV_FILE.read_text(encoding="utf-8", errors="replace").splitlines():
            if linea.startswith(nombre + "="):
                return linea.split("=", 1)[1].strip().strip('"').replace("\\ ", " ")
    return None


def localiza_scripts_dir(arg=None):
    if arg:
        ruta = Path(arg)
    else:
        v = _valor_env("SCRIPTS_DIR")
        ruta = Path(v) if v else RUTA_CONOCIDA_SCRIPTS
    if not ruta.is_dir():
        raise SystemExit(
            "no encuentro el arbol del juego en %s. Pasa la ruta a scripts/, "
            "pon SCRIPTS_DIR en .env, o exportala como variable de entorno." % ruta)
    return ruta


def localiza_stdlib_dir():
    v = _valor_env("STDLIB_DIR")
    if not v or not Path(v).is_dir():
        raise SystemExit(
            "no encuentro stdlib: pon STDLIB_DIR en .env o exportala (la "
            "carpeta donde se descomprimio stdlib.zip)")
    return Path(v)


def extrae(scripts_dir):
    """Runs `rosetta.py -les <scripts_dir>` as a subprocess and saves its raw output. It
    goes through a subprocess and not through an import to measure exactly what the
    documented command produces (TAREA-cobertura.md), without a difference between using
    the library and using the CLI slipping into the figure."""
    env = dict(os.environ, PYTHONUTF8="1")
    r = subprocess.run(
        [sys.executable, str(REPO / "vendor" / "rosetta" / "rosetta.py"), "-les", str(scripts_dir)],
        capture_output=True, text=True, encoding="utf-8", errors="replace", env=env)
    if r.returncode != 0:
        raise SystemExit("rosetta.py -les fallo:\n" + r.stderr[-4000:])
    BUILD.mkdir(parents=True, exist_ok=True)
    EXTRACCION.write_text(r.stdout, encoding="utf-8")
    print("extraidos: %s (ficheros procesados, ver %s)"
          % (r.stderr.strip().splitlines()[-1] if r.stderr.strip() else "?",
             EXTRACCION.name))
    return r.stdout


def familia(ruta_abs, scripts_dir):
    """First-level directory under scripts/, to group gaps by family instead of in a flat
    list of thousands of strings."""
    s = str(ruta_abs).replace("\\", "/")
    base = str(scripts_dir).replace("\\", "/").rstrip("/") + "/"
    rel = s[len(base):] if s.startswith(base) else s
    partes = rel.split("/")
    return partes[0] if partes and partes[0] else "?"


def parse_literales(texto, scripts_dir):
    """(relative_file, family, mode, en) for each extracted literal, in the same order in
    which they appear (the index in this list is the one the Squirrel probe uses to
    report without having to send the text back and forth)."""
    trozos = FICHERO_RE.split(texto)
    out = []
    for i in range(1, len(trozos), 2):
        ruta_abs = trozos[i].strip()
        fam = familia(ruta_abs, scripts_dir)
        s = str(ruta_abs).replace("\\", "/")
        base = str(scripts_dir).replace("\\", "/").rstrip("/") + "/"
        rel = s[len(base):] if s.startswith(base) else s
        for b in BLOQUE_RE.findall(trozos[i + 1]):
            en = build_dist.get_field(b, "en")
            if en is None:
                continue
            modo = "pattern" if 'mode = "pattern"' in b else ""
            out.append((rel, fam, modo, en))
    return out


def objetivo(mod_id=None):
    """The corpora that are measured and the built packs the probe loads, one per corpus.
    Without a mod, only the base game; with a mod, the base one, the mod's and, in the
    packs, those of the mods it needs."""
    ids = ("vanilla", mod_id)
    if mod_id is not None and mod_id not in build_dist.MODS:
        raise SystemExit("mod desconocido: %s (los de build_dist.MODS: %s)"
                         % (mod_id, ", ".join(build_dist.MODS)))
    corpus = [c["ruta"] for c in build_dist.corpus_del_pack() if c["id"] in ids]
    packs = [PACK.parent / c.name for c in corpus]
    if mod_id is not None:
        # like the preload: claves.nut goes before the mod's corpus
        packs.insert(1, PACK.parent / "claves.nut")
        packs += [PACK.parent / (x + "_es.nut") for x in build_dist.CON.get(mod_id, [])]
    return corpus, packs


def copia_de_la_fuente(mod_id, destino=None):
    """The pinned source of the mod as the extraction of its corpus sees it (lotes.py
    extraer): only its paths and with the @"..." strings converted, since Rosetta's
    extractor does not read them and discards whole files because of them."""
    import shutil
    import tomllib

    import lotes

    toml = build_dist.MODS[mod_id]
    destino = destino or BUILD / ("cov_fuente_" + mod_id)
    shutil.rmtree(destino, ignore_errors=True)
    raiz, rutas = toml.parent / "fuente", tomllib.loads(toml.read_text(encoding="utf-8"))["rutas"]
    # Fantasy Brothers is several zips, each one in its folder (lotes.abrir_zips).
    raices = [raiz] if any((raiz / r).exists() for r in rutas) else [x for x in raiz.iterdir() if x.is_dir()]
    for x in raices:
        lotes.copia_extraible(x, destino / x.name if len(raices) > 1 else destino,
                              [r for r in rutas if (x / r).exists()])
    return destino


def corpus_pendiente(corpus=(build_dist.CORPUS,)):
    """The `en` strings of the whole corpus (dist+wip+drop) that do NOT reach the loaded
    pack, split into static and pattern ones, to record gaps as translation debt instead
    of real absence. It uses the real classifier of build_dist.py, not a rule of its own:
    if upstream or the corpus change shape, this finds out by the same route as
    build_dist."""
    bloques = [b for c in corpus for b in build_dist.load_blocks(c)]
    static_en = set()
    pattern_en_drop, pattern_en_wip = [], []
    for b in bloques:
        clase = build_dist.classify(b)
        if clase == "dist":
            continue
        en = build_dist.get_field(b, "en")
        if en is None:
            continue
        if build_dist.is_rule_pair(b):
            (pattern_en_drop if clase == "drop" else pattern_en_wip).append(en)
        elif clase == "drop":
            static_en.add(en)
    return static_en, pattern_en_drop, pattern_en_wip


def escribe_datos_probe(literales, drop_pattern_en, wip_pattern_en):
    DATOS_PROBE.parent.mkdir(parents=True, exist_ok=True)
    with DATOS_PROBE.open("w", encoding="utf-8", newline="\n") as f:
        f.write("::COV_LITERALES <- [\n")
        for _rel, _fam, modo, en in literales:
            f.write('{mode=%s en=%s}\n' % (rosetta.nutstr(modo), rosetta.nutstr(en)))
        f.write("]\n")
        f.write("::COV_DROP_PATTERN_EN <- [\n")
        for en in drop_pattern_en:
            f.write(rosetta.nutstr(en) + "\n")
        f.write("]\n")
        f.write("::COV_WIP_PATTERN_EN <- [\n")
        for en in wip_pattern_en:
            f.write(rosetta.nutstr(en) + "\n")
        f.write("]\n")


def bloques_del_preload():
    """The rule order and the translate() memo of the preload: with them the probe picks
    the same rule as the game and does not get stuck on the greedy ones."""
    t = PRELOAD.read_text(encoding="utf-8")
    orden = re.search(r"::BattleBrothersEs\.ordenaReglas <- function \(\) \{.*?\n\};\n", t, re.S)
    memo = re.search(r"\n// Memoria de translate\(\).*?\n\}\)\(::Rosetta\);\n", t, re.S)
    piezas = (build_dist.SRC / "mod_battle_brothers_es" / "piezas.nut").read_text(encoding="utf-8")
    return orden.group(0) + piezas + "::BattleBrothersEs.ordenaReglas();\n" + memo.group(0)


def corre_sonda(sq_bin, stdlib_dir, packs=(PACK,)):
    env = dict(os.environ)
    env["ROSETTA_DIR"] = str(REPO)
    env["STDLIB_DIR"] = str(stdlib_dir)
    env["COV_PACK"] = ";".join(str(p) for p in packs)
    env["COV_DATOS"] = str(DATOS_PROBE)
    # Without the preload's memo, a long Reforged template never finished.
    orden = DATOS_PROBE.with_name("cov_orden.nut")
    orden.write_text(bloques_del_preload(), encoding="utf-8", newline="\n")
    env["COV_ORDEN"] = str(orden)
    r = subprocess.run([str(sq_bin), str(PROBE_NUT)],
                       capture_output=True, text=True, encoding="utf-8",
                       errors="replace", env=env)
    if r.returncode != 0 or "AN ERROR HAS OCCUR" in r.stdout.upper():
        raise SystemExit("la sonda de Squirrel fallo:\nSTDOUT:\n%s\nSTDERR:\n%s"
                         % (r.stdout[-4000:], r.stderr[-4000:]))
    return r.stdout


# Leftovers that the measurement of 17 Oct 2026 left as a sentence gap and that were
# reviewed one by one: none is text the player reads in English. They are discounted by
# exact string, never by rule, so that a new text from a patch still comes out as a gap
# and lowers the figure.
REVISADOS = {
    # ambition progress written as code: covered by the rule for concatenations
    # (piezas.nut) through the top bar hook (case 18)
    '<this.m.UIText> (<d>/25)',
    '<this.m.UIText> (<this.Math.min(12, this.World.Statistics.getFlags().get(ItemsCrafted))>/12)',
    '<this.m.UIText> (<this.Math.min(2, this.getBrosWithMastery())>/2)',
    '<this.m.UIText> (<this.Math.min(3, this.getBrosWithMastery())>/3)',
    '<this.m.UIText> (<this.Math.min(4, d)>/4)',
    '<this.m.UIText> (<this.Math.min(5, d)>/5)',
    '<this.m.UIText> (<this.Math.min(5, this.getBrosWithMastery())>/5)',
    '<this.m.UIText> (<this.Math.min(8, d)>/8)',
    '<this.m.UIText> (<this.m.Defeated>/4)',
    '<this.m.UIText> (<this.m.LocationsDiscovered>/3)',
    '<this.m.UIText> (<this.m.LocationsDiscovered>/8)',
    # code condition that the extractor takes for text
    '<!this.isKindOf(_actor, , , player)&&!this.isKindOf(_actor, , , human)>',
    '<!this.isKindOf(_target, , , player)&&!this.isKindOf(_target, , , human)>',
    '<!this.isKindOf(target, , , player)||target.getBackground()==null||target.getBackground().getID()!=>background.slave',
    '<start + this.removeFromBeginningOfText(The , this.Const.Strings.EntityName[i])>',
    '<this.isKindOf(_killer, , , player)&&_killer.getSkills().hasSkill(effects.charmed)>',
    '<this.isKindOf(_target, , , wardog)||this.isKindOf(_target, , , warhound)&&_target.getFaction()==this.Const.Faction.PlayerAnimals&&_skill!=null>',
    '<this.isKindOf(target, , , human)&&this.m.SoundOnHit.len()!=0>',
    '<this.isKindOf(target, , , player)||this.isKindOf(target, , , firstborn)||this.isKindOf(target, , , envoy)>',
    # fragment of a sentence that in play arrives whole and is translated by its own pair
    "'s morale is now steady",
    '<desc + heal.MedicineMax>[/color] Medical Supplies.',
    '<desc + repair.ArmorParts>[/color] tools and supplies.',
    '<rumor>The patrons talk about this and that.',
    '<this.m.Name> (x<this.m.Count>)',
    # debugging, internal name or key ruled out on purpose: it only shows in the log
    'Battle Brothers',
    'Desert Raiders',
    'Falling back',
    'Generic Item',
    'Info: Battle ended after <this.m.CurrentRound> Round(s).',
    'Load campaign: <_campaignFileName>',
    'No good tile in range, engaging in the general direction of the enemy!',
    'ORIENTAL CITY #2',
    'ORIENTAL CITY #3',
    'Save campaign: <_campaignLabel>',
    'undefined bridge brush',
    'undefined crossing brush',
    'undefined river brush',
    'undefined road brush',
    'undefined shore brush',
    # Legends (19 Oct 2026): fragment that in play arrives inside a sentence translated
    # by its own pair (composed patterns, concatenations, the perk groups line, the forms
    # of the gender tokens)
    ' The arena master',
    ' feels more comfortable with their weapon',
    ' figures out what end of the weapon to hold',
    ' finally nails the fancy parry they have been been practicing',
    ' finds a stance that can improve his experience in the next battle',
    ' finds a stance that feels more natural',
    ' had their ego bruised and wants an outlet for frustration',
    ' has perfected a new skill in practice',
    ' has practiced a skill so much it has become second nature',
    ' invents an overly showy move',
    ' is ready to learn more in the next battle',
    ' learned a new move',
    ' learned how to get most of the next battle',
    ' learns how to adjust the new armor so it fits better',
    ' left the training dummy as nothing more than a pile of splinters',
    ' remembers that you can move your legs as well as your arms',
    ' sets a new personal best in training',
    '<array[array.len()-2]> or ',
    '<colorizeInGreen( (100%))>',
    '<colorizeInRed( (0%))>',
    "<colorizeInRed(Can't loot any equipment from this entity)>",
    '<this.m.Name> (x<this.m.RageStacks>)',
    '<this.m.Name> (x<this.m.Stacks>)',
    '<this.m.Name> (x<this.m.Threads>)',
    '<this.m.Name>[color=<this.Const.UI.Color.RuneColor>] (Runed)[/color]',
    'The arena master',
    '[color=#0b0084]From the ',
    '[img]gfx/ui/icons/bravery_va11.png[/img] <a.Bravery[0]> to <a.Bravery[1] + bufferBravery>&nbsp;&nbsp;&nbsp;[img]gfx/ui/icons/melee_defense_va11.png[/img] <a.MeleeDefense[0]> to <a.MeleeDefense[1]>',
    '[img]gfx/ui/icons/fatigue_va11.png[/img] <a.Fatigue[0]> to <a.Fatigue[1] + bufferFatigue>&nbsp;&nbsp;&nbsp;[img]gfx/ui/icons/ranged_skill_va11.png[/img] <a.RangedSkill[0]> to <a.RangedSkill[1]>',
    '[img]gfx/ui/icons/health_va11.png[/img] <a.Hitpoints[0]> to <a.Hitpoints[1] + bufferHealth>&nbsp;&nbsp;&nbsp;[img]gfx/ui/icons/melee_skill_va11.png[/img] <a.MeleeSkill[0]> to <a.MeleeSkill[1]>',
    '[img]gfx/ui/icons/initiative_va11.png[/img] <a.Initiative[0]> to <a.Initiative[1] + bufferInitiative>&nbsp;&nbsp;&nbsp;[img]gfx/ui/icons/ranged_defense_va11.png[/img] <a.RangedDefense[0]> to <a.RangedDefense[1]>',
    'a few',
    'are they',
    'color=#0b0084]From the <mid + ap>',
    'he is',
    'he was',
    'he will',
    'is he',
    'is she',
    'perk group[/color]',
    'perk groups[/color]',
    'she is',
    'she was',
    'she will',
    'they are',
    'they were',
    'they will',
    'was he',
    'was she',
    'were they',
    # Legends: code condition or search that the extractor takes for text
    '<!this.isKindOf(_targetEntity, , , player)&&!this.isKindOf(_targetEntity, , , human)>',
    '<_app[>Corpse<p + s]>',
    '<_tooltip.text.find(skills build up)!=null>',
    '<modifier[>Fast Adaption<]>',
    '<modifier[>Height advantage<]>',
    '<modifier[>Height disadvantage<]>',
    '<modifier[>Line of fire blocked<]>',
    '<this.isKindOf(_targetedEntity, , , actor)&&_activeEntity.isPlayerControlled()&&_targetedEntity!=null>',
    '<tooltip.text.find(Is empty and useless)!=null>',
    # Legends: debugging, internal key or proper name of a mod: it only shows in the log
    # or is not shown
    ' skill cost (<item.m.FatigueOnSkillUse>),',
    'Armors (<armorsNum>):',
    'Helmets (<helmetsNum>):',
    'Shields (<shieldsNum>):',
    'Weapons (<weaponsNum>):',
    ' ammo (+<item.m.AmmoMax>),',
    ' but it could not be found in any Category',
    '(x=<_t.X> y=<_t.Y>)',
    '<armorsNum>° [<armor.slice(0, 1).toupper() + armor.slice(1)>] ',
    '<helmetsNum>° [<helmet.slice(0, 1).toupper() + helmet.slice(1)>] ',
    '<shieldsNum>° [<shield.slice(0, 1).toupper() + shield.slice(1)>] ',
    '<weaponsNum>° [<weapon.slice(0, 1).toupper() + weapon.slice(1)>]',
    'AI_ENGAGE_MELEE: Illegal path after clipping.',
    'AI_ENGAGE_MELEE: Illegal potential destination.',
    'AI_ENGAGE_MELEE: Spearwall hasNextTile Bug',
    'Broad Head',
    'Contract Overhaul: Missing Category for settlement contract: ',
    'Dropped net on this tile',
    'ERROR: Legends Requires Modding Standards & Utilities (MSU) to function.<br><a style="color: lightblue; text-decoration: underline;"onclick="openURL(\'https://www.nexusmods.com/battlebrothers/mods/479\')">Get MSU from Nexusmods</a>',
    'Events and Ambitions Delayed Fix',
    'Index <_index> greater than length of m.PresetNames',
    'Legend Tournament',
    'MovementCosts.End Pos: <movementCosts.End.X>,<movementCosts.End.Y>',
    'MovementCosts.Tiles: <movementCosts.Tiles>',
    'Target Destination Tile: <t.Tile.X>,<t.Tile.Y>',
    'armor_upgrades/<split(upgrade[4], .)[2]>, <_armor.getUpgradeVariant(4)>',
    'chain/<split(upgrade[0], .)[2]>, <_armor.getUpgradeVariant(0)>',
    'cloak/<split(upgrade[3], .)[2]>, <_armor.getUpgradeVariant(3)>',
    'helm/<split(upgrade[0], .)[2]>, <_helmet.getUpgradeVariant(0)>',
    'on get',
    'on grant',
    'on has',
    'on remove',
    'perks before: <perks>',
    'plate/<split(upgrade[1], .)[2]>, <_armor.getUpgradeVariant(1)>',
    'tabard/<split(upgrade[2], .)[2]>, <_armor.getUpgradeVariant(2)>',
    'tnf_debugMode | Roster [min-max] attributes values up to veteran level:',
    'top/<split(upgrade[1], .)[2]>, <_helmet.getUpgradeVariant(1)>',
    'vanity/<split(upgrade[2], .)[2]>, <_helmet.getUpgradeVariant(2)>',
}


def es_texto(en):
    """Whether a literal is a sentence the player can read. Left out are the internal
    keys (event screen ids, variable names: without a single space) and the debug traces
    (code with :: or with calls). The rule applies equally to covered literals and to
    gaps, so it inflates nothing. REVISADOS also discounts the leftovers already reviewed
    by hand."""
    if " " not in en.strip() or en in REVISADOS:
        return False
    return not any(m in en for m in ("::", "();", "()>", " : <"))


def main(argv):
    argv = list(argv)
    mod_id = None
    if "--mod" in argv:
        i = argv.index("--mod")
        mod_id = argv[i + 1] if i + 1 < len(argv) else None
        if mod_id is None:
            raise SystemExit("--mod necesita el id de un mod de build_dist.MODS")
        del argv[i:i + 2]
    corpus, packs = objetivo(mod_id)
    for p in packs:
        if not p.is_file():
            raise SystemExit(
                "no encuentro %s. Corre primero:\n"
                "  PYTHONUTF8=1 uv run python es_pack/tools/build_dist.py" % p)

    if mod_id is not None and not argv:
        argv = [str(copia_de_la_fuente(mod_id))]
    scripts_dir = localiza_scripts_dir(argv[0] if argv else None)
    stdlib_dir = localiza_stdlib_dir()
    sq_bin = check_syntax.localiza_interprete()
    if sq_bin is None:
        raise SystemExit(
            "no encuentro interprete Squirrel: pon SQ_BIN=/ruta/a/sq.exe")

    texto = extrae(scripts_dir)
    literales = parse_literales(texto, scripts_dir)
    print("literales extraidos: %d (%d de patron)"
          % (len(literales), sum(1 for *_, m, _ in literales if m == "pattern")))

    static_pendiente, drop_pattern_en, wip_pattern_en = corpus_pendiente(corpus)

    escribe_datos_probe(literales, drop_pattern_en, wip_pattern_en)
    salida = corre_sonda(sq_bin, stdlib_dir, packs)

    resultados = {}
    for linea in salida.splitlines():
        if not linea.strip():
            continue
        partes = linea.split("\t")
        idx, clase = int(partes[0]), partes[1]
        detalle = partes[2] if len(partes) > 2 else ""
        resultados[idx] = (clase, detalle)

    if len(resultados) != len(literales):
        raise SystemExit(
            "la sonda devolvio %d lineas para %d literales: algo se ha "
            "desincronizado, no se puede fiar el resultado"
            % (len(resultados), len(literales)))

    clases = Counter()
    huecos_por_familia = Counter()
    candidatos_por_familia = Counter()
    filas_huecos = []
    filas_candidatos = []
    texto_total = texto_huecos = 0

    for i, (rel, fam, modo, en) in enumerate(literales):
        clase, detalle = resultados[i]
        clases[clase] += 1
        texto = es_texto(en)
        texto_total += texto

        if clase == "HUECO":
            anotado = "drop" if en in static_pendiente else ""
            filas_huecos.append((fam, rel, modo, anotado, en))
            if not anotado:
                huecos_por_familia[fam] += 1
                texto_huecos += texto
        elif clase == "PAT_HUECO":
            filas_huecos.append((fam, rel, modo, detalle, en))
            if not detalle:
                huecos_por_familia[fam] += 1
                texto_huecos += texto
        elif clase == "PAT_CANDIDATO":
            filas_candidatos.append((fam, rel, en))
            candidatos_por_familia[fam] += 1

    HUECOS_TSV.parent.mkdir(parents=True, exist_ok=True)
    with HUECOS_TSV.open("w", encoding="utf-8", newline="") as f:
        f.write("familia\tfichero\tmodo\tanotacion\ten\n")
        for fam, rel, modo, anotado, en in sorted(filas_huecos):
            f.write("%s\t%s\t%s\t%s\t%s\n"
                    % (fam, rel, modo or "literal", anotado, en.replace("\t", " ").replace("\n", "\\n")))

    with CANDIDATOS_TSV.open("w", encoding="utf-8", newline="") as f:
        f.write("familia\tfichero\ten\n")
        for fam, rel, en in sorted(filas_candidatos):
            f.write("%s\t%s\t%s\n" % (fam, rel, en.replace("\t", " ").replace("\n", "\\n")))

    total = len(literales)
    reales = sum(v for k, v in clases.items())
    cubiertos = clases["OK_DIRECTO"] + clases["OK_IDENTICO"] + clases["PAT_OK_DIRECTO"]
    huecos_reales = sum(huecos_por_familia.values())
    huecos_anotados = clases["HUECO"] + clases["PAT_HUECO"] - huecos_reales
    candidatos = clases["PAT_CANDIDATO"]

    with RESUMEN_TXT.open("w", encoding="utf-8") as f:
        def out(s=""):
            print(s)
            f.write(s + "\n")

        out("literales medidos: %d" % total)
        out("por clase:")
        for c, n in clases.most_common():
            out("   %-16s %5d" % (c, n))
        out()
        out("cubiertos (directo o identico): %d" % cubiertos)
        out("candidatos de patron (clave real, sin confirmar del todo): %d" % candidatos)
        out("huecos reales (sin par, sin candidato, sin explicar por drop/wip): %d"
            % huecos_reales)
        out("huecos ya explicados por un par sin embarcar (drop/wip, deuda de "
            "traduccion, no de cobertura): %d" % huecos_anotados)
        out()
        cobertura = 100.0 * (total - huecos_reales) / total if total else 0.0
        out("cobertura del corpus sobre literales extraidos: %.2f%%  "
            "((%d - %d) / %d, contando candidatos de patron como cubiertos)"
            % (cobertura, total, huecos_reales, total))
        cob_texto = 100.0 * (texto_total - texto_huecos) / texto_total if texto_total else 0.0
        out("restos revisados a mano y descontados (REVISADOS): %d" % len(REVISADOS))
        out("cobertura de frases (sin claves internas ni trazas): %.2f%%  "
            "((%d - %d) / %d)" % (cob_texto, texto_total, texto_huecos, texto_total))
        out()
        out("huecos reales por familia:")
        for fam, n in huecos_por_familia.most_common():
            out("   %-20s %5d" % (fam, n))
        out()
        out("candidatos de patron por familia:")
        for fam, n in candidatos_por_familia.most_common():
            out("   %-20s %5d" % (fam, n))

    print()
    print("huecos en", HUECOS_TSV)
    print("candidatos en", CANDIDATOS_TSV)
    print("resumen en", RESUMEN_TXT)
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
