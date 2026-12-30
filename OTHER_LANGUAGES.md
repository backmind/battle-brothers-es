# Translating Battle Brothers into another language

This repository is the Spanish translation of Battle Brothers and of five of its big mods. It runs on [Rosetta](https://github.com/Suor/battle-brothers-rosetta), the same framework you would use for German, Polish or French, and much of what we had to solve has nothing to do with Spanish. This page tells you what you can reuse, where it is, and what is already in Rosetta, so that you don't copy something you no longer need.

Our documents are in Spanish because our readers are Spanish players. The code comments are in English, and they explain why each fix exists.

Start with Rosetta's own guide, [TRANSLATING.md](https://github.com/Suor/battle-brothers-rosetta/blob/master/TRANSLATING.md). Come back here when a text has a translation and still shows up in English.

## What Rosetta does, and what we add

Rosetta replaces texts while the game runs. You give it pairs (an English string and its translation), and it takes care of names and descriptions, tooltips, events and contracts, the combat log, popups, loading tips and MSU's settings. It has patterns for texts with numbers and names in them, plural forms, and pairs by id for a word that needs two translations.

It cannot see a text that goes to the screen by a path nobody has hooked, and it cannot match a text that the game glues together from several strings. Our pack adds three things on top:

- **Hooks** for those paths, in [`es_pack/src/scripts/!mods_preload/`](es_pack/src/scripts/!mods_preload/) for the base game and [`es_pack/src/mod_battle_brothers_es/`](es_pack/src/mod_battle_brothers_es/) for each mod. The ones for the base game have a case number and a comment with the reason.
- **General rules** for glued texts, in [`piezas.nut`](es_pack/src/mod_battle_brothers_es/piezas.nut).
- **The texts written in JavaScript**, in [`es_pack/src/ui/`](es_pack/src/ui/). Rosetta's next version has its own way to translate those, so look at that first.

## Fixes you can reuse

"Hooks" is [`mod_battle_brothers_es_hooks.nut`](es_pack/src/scripts/!mods_preload/mod_battle_brothers_es_hooks.nut); search it for the case number. The last column is what we found on 30 December 2026 in Rosetta 0.6.0, in its master branch (`e778775`, which calls itself 0.7.0 and is not released) and in its open pull requests. "In master" means that 0.6.0 doesn't have it. All this changes almost every day, so check again before you copy anything.

| Problem | Where | Other languages | In Rosetta? |
|---|---|---|---|
| Names on the world map show "Ã±" where "ñ" should be. The engine draws those labels byte by byte as cp1252 | Hooks, case 34 (`aLatin1`) | Yes, if your letters are in Latin-1 (German, French, Portuguese). As it is, not for Polish or Cyrillic | No |
| Names of map regions stay in English | Hooks, case 42, which needs case 34 | Yes. The labels on the map change only in new campaigns | No |
| Famed items ("Lethal Crescent") are built from two word lists, so no pair matches | [`piezas.nut`](es_pack/src/mod_battle_brothers_es/piezas.nut), `nombrePieza` | The idea, yes. Word order, gender and articles are Spanish | No, open as issue #6 |
| Hit factors in the attack tooltip ("Surrounded", "Distance of 2") | Hooks, case 32 | Yes | No |
| The end-of-campaign text never matches. The game adds two line breaks to it, and the retirement one is several texts in a row | Hooks, case 39 | Yes | No. PR #37 would match the ones with only the line breaks |
| Tooltips of burning, poisoned or smoky tiles | Hooks, case 35 | Yes | No |
| Tavern rumors, which reach Rosetta glued to the innkeeper's line | Hooks, case 20 | Yes | No |
| Every party of a noble house is the "1st", because the game compares English names with translated ones | Hooks, case 37 | Yes | PR #29 |
| Champions with a title glued to the name | Hooks, case 44 | Yes, with your own word order | No |
| Small labels: main menu notice, scenario menu, morale, renown, time of day, relations screen, warnings of the character screen, who a party belongs to, injuries in the temple | Hooks, cases 6, 3b, 14, 26, 23, 25, 31, 33 and 36 | Yes | No |
| Causes of death in the obituary ("Impaled by X") | Hooks, case 38 | Yes. The joining word and the list of old forms are Spanish | Announced in PR #33, but its branch held a different change that day |
| Tavern screen, harbor, town subtitle, current ambition, quit button in combat | Hooks, cases 19, 12, 11, 18 and 43 | Yes | PRs #26, #31, #30, #23 and #28 |
| Ambition tooltips | Hooks, cases 30 and 40 | Yes | PR #21, and #37 for their line breaks |
| Retinue, titles of town screens, the dialogs before a battle and when retreating, "PAUSED", the active contract panel | Hooks, cases 10, 22, 15, 29, 24 and 2 | Yes | In master. For "PAUSED" with Legends, see PRs #33 and #34 |
| Values put into events and contracts (`%boss%`) stay in English | Hooks, case 28 | Yes | In master. It can also translate the name the player gave the company, which we leave alone |
| Two known texts glued together don't match | [`piezas.nut`](es_pack/src/mod_battle_brothers_es/piezas.nut), the concatenation rule | Yes, but it reads our table (`maps.es`) | PR #37 does it in another way |
| A general pattern wins over a specific one, because the first one loaded is tried first | [`mod_battle_brothers_es.nut`](es_pack/src/scripts/!mods_preload/mod_battle_brothers_es.nut), `ordenaReglas` | Yes, change `maps.es` | In master |
| The game freezes on a long text when several patterns use `:t` | The same file, the `translate()` memo | Yes | In master |
| A pattern that starts inside a color tag (`[color=%positive%]+<n:int>[/color] Melee Skill`) is never tried | [`claves.nut`](es_pack/src/mod_battle_brothers_es/claves.nut) | Yes | No, open as issue #13 |
| MSU's warnings about incompatible mods | [`msu_avisos.nut`](es_pack/src/mod_battle_brothers_es/msu_avisos.nut) | Yes | No |
| Translated text does not fit its box | [`anchos_es.js`](es_pack/src/ui/mods/mod_battle_brothers_es/anchos_es.js) | The method, yes. The sizes are for our texts | No |
| Texts written in the JavaScript of MSU, Legends, Reforged and Stronghold | The `*_es.js` files in [`es_pack/src/ui/mods/`](es_pack/src/ui/mods/mod_battle_brothers_es/) | They show which texts and where | In master, with `{js = true}` pairs |

If you copy a hook and Rosetta later ships its own, remove yours. With two hooks the same text is translated twice, and the second time a general pattern can spoil what was already right.

## Tools

They need Python 3.12 and [uv](https://docs.astral.sh/uv/), and run from the root of the repository. Their messages are in Spanish.

Some of them run Squirrel, the game's script language. Set `SQ_BIN` to an interpreter ([ci.yml](.github/workflows/ci.yml) shows how to build one), `STDLIB_DIR` to an unzipped `stdlib.zip`, `DATA_DIR` to the folder with the zips of the mods, and `BB_HERRAMIENTAS` to a folder that has the decompiled scripts of the game in `comparer/original_current/scripts`.

**Extract the texts of a mod.** Rosetta's extractor does it for any language. For German, from a copy of its repository:

```bash
uv run python rosetta.py -lde path/to/the/mod > rosetta_de.nut
```

**Extract, split into batches and merge back.** [`lotes.py`](es_pack/tools/lotes.py) does this for mods with thousands of texts and several translators. It drops what the base game already translates, shows similar sentences that are already translated next to each new one, and rejects a batch with broken tokens or tags. Each mod has an `es_pack/<mod>/fuente.toml` that says where its files come from; copy [Stronghold's](es_pack/stronghold/fuente.toml).

```bash
PYTHONUTF8=1 uv run python es_pack/tools/lotes.py --mod <mod> extraer
PYTHONUTF8=1 uv run python es_pack/tools/lotes.py --mod <mod> partir --publicar
PYTHONUTF8=1 uv run python es_pack/tools/lotes.py comprobar
PYTHONUTF8=1 uv run python es_pack/tools/lotes.py --mod <mod> fusionar --publicados
```

For another language you would change the `es` key, the `-les` it passes to the extractor, the `_es.nut` file names and the text at the top of each batch.

**Find what a player would still read in English.** [`barrido_frases.py`](es_pack/tools/barrido_frases.py) takes every string of the game or of a mod, fills the variables with plausible values, translates it with the real Rosetta and lists what stays in English. It cannot tell you about a path nobody has hooked; for that, see the debug mode below. Build the pack first.

```bash
PYTHONUTF8=1 uv run python es_pack/tools/build_dist.py
PYTHONUTF8=1 uv run python es_pack/tools/barrido_frases.py vanilla
```

Here you would change the paths of our corpus and the `activate("es")` in its probe. The texts we have already reviewed are listed in [`frases_revisadas.tsv`](es_pack/revision/frases_revisadas.tsv); start yours empty.

**Try something against the real Rosetta, without the game.** The `sq_probe*.nut` files load Rosetta outside the game and translate what you ask. [`sq_probe.nut`](es_pack/tools/sq_probe.nut) is short and a good one to copy.

```bash
STDLIB_DIR=<stdlib> ROSETTA_DIR=<this repository> <squirrel> es_pack/tools/sq_probe.nut
```

Only the pairs each probe loads and the language it activates are Spanish.

**Know when Rosetta, MSU or the game change.** [`vigilancia.yml`](.github/workflows/vigilancia.yml) runs every Monday and opens an issue if a new version touches something the pack depends on. It also runs our tests with Rosetta's master. By hand, with a copy of Rosetta:

```bash
PYTHONUTF8=1 uv run python es_pack/tools/check_upstream_drift.py '<rosetta>/scripts/!mods_preload/!rosetta.nut'
```

Nothing in it is about Spanish. It watches the functions that this pack copies or wraps, so change that list to yours.

**Debug mode.** This builds a second zip. With it in the game's `data` folder, next to the pack, every text of the interface that looks English goes to the log once, also the ones that never reach Rosetta. It does not see what the engine draws itself, such as the labels on the map. It adds a page of buttons to the mod settings to prepare a campaign and go through many texts at once. Use it in a save you don't mind losing.

```bash
PYTHONUTF8=1 uv run python es_pack/tools/build_depuracion.py
```

It finds English by a list of common words in [`depuracion.js`](es_pack/depuracion/ui/mods/mod_battle_brothers_es_depuracion/depuracion.js), without those that also exist in Spanish. For German you would take out "was", "an" and "will" as well.

## Spanish names in the code

Functions, variables and files keep their Spanish names. These are the ones you will see most.

| Spanish | English | Spanish | English |
|---|---|---|---|
| `avisos` | warnings, notices | `nombre` | name |
| `barrido` | sweep | `ordenaReglas` | sort the rules |
| `claves` | keys | `partir` | split |
| `cola` | tail, queue | `piezas` | pieces, items |
| `comprueba`, `comprobar` | check | `porFueraDeLegends` | outside Legends' hook |
| `depuracion` | debugging | `pruebas` | tests |
| `engancha` | hook | `revisadas` | reviewed |
| `envuelve` | wrap | `rotulo` | label |
| `extraer` | extract | `sonda` | probe |
| `fuente` | source, font | `suma` | concatenation |
| `fusionar` | merge | `titulos` | titles |
| `golosa` | greedy (rule) | `traduce` | translate |
| `hueco` | gap | `trozo` | fragment |
| `lotes` | batches | `ventaja` | perk |

## What you may copy

- **The code** is [MIT](LICENSE): the hooks, the tools and the workflows. Take what you need.
- **The Spanish text** in `es_pack/corpus/` is not. It belongs to its authors and can't be reused without their permission.
- **The screens** in `es_pack/src/ui/`, outside `mods/`, are Overhype Studios' files with our texts in them.
- **Rosetta** has its own BSD license.

To publish the translation of a mod, talk to its authors first. The answers we got were about our Spanish version and don't cover yours.

## Questions

Open an [issue](https://github.com/backmind/battle-brothers-es/issues), in English if you like. backmind reviews what comes to the repository, with no deadlines. A fix that helps every language belongs in [Rosetta](https://github.com/Suor/battle-brothers-rosetta).
