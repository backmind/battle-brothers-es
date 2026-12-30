// Comprueba contra el runtime real de Rosetta y los packs construidos que los
// textos que Sellswords Updated monta en ejecución salen en castellano: las
// descripciones de ventajas que retoca (el enganche de ::Legends.tooltip en
// src/mod_battle_brothers_es/sellswords.nut) y los patrones de los textos que
// compone a trozos (arena, Muscularity, Sobrecarga).
//
// Los casos los calcula test_build_dist.py a partir de los corpus: cada uno es
// [título, texto inglés, castellano esperado, "ventaja" o "patron"].
//
// Uso (lo lanza test_build_dist.py, que construye los packs en un temporal):
//   ROSETTA_DIR=<raiz_repo> STDLIB_DIR=<stdlib descomprimido>
//   SONDA_PACKS=<packs separados por ;> SONDA_ORDEN=<ordenaReglas> SONDA_CASOS=<casos.nut>
//   sq.exe <esta sonda>
// Al final imprime "FALLOS: <n>".

local raiz = getenv("ROSETTA_DIR");
dofile(raiz + "/es_pack/tools/sq_bootstrap.nut", true);
::BattleBrothersEs <- {TitulosFemeninos = {}, Hechos = {}};
foreach (p in split(getenv("SONDA_PACKS"), ";")) dofile(p, true);
dofile(getenv("SONDA_ORDEN"), true);
dofile(raiz + "/es_pack/src/mod_battle_brothers_es/piezas.nut", true);
::BattleBrothersEs.ordenaReglas();
::Rosetta.activate("es");
local Str = ::std.Str;
::probe <- {fallos = 0};

local function esc( _s ) {
    return Str.replace(Str.replace(_s, "\n", "\\n"), "\t", "\\t");
}
local function comprueba( _titulo, _obtenido, _esperado ) {
    local ok = _obtenido == _esperado;
    if (!ok) ::probe.fallos++;
    print((ok ? "  ok     " : "  FALLO  ") + _titulo + (ok ? "" : "\n           obtenido: \""
          + esc("" + _obtenido) + "\"\n           esperado: \"" + esc("" + _esperado) + "\"") + "\n");
}

// ::Legends.tooltip falso: devuelve el texto que le llega, para ver qué le
// pasa el enganche de Sellswords.
::Legends <- {tooltip = function ( _text, ... ) { return _text; }};
local original = ::Legends.tooltip;
// ::SSU.text como en mod_sellswords/strings.nut de la 9.1.5.
dofile(getenv("SONDA_CASOS"), true);
::SSU <- {
    Strings = ::ssuStrings,
    text = function ( _text, ... ) {
        foreach (i, value in vargv) {
            local key = "{" + (i + 1) + "}", filler = "" + value, at = _text.find(key);
            while (at != null) {
                _text = _text.slice(0, at) + filler + _text.slice(at + key.len());
                at = _text.find(key, at + filler.len());
            }
        }
        return _text;
    }
};
// Modern Hooks falso: guarda cada enganche para aplicarlo a mano.
local enganches = {};
::Hooks.getMod <- @(_id) {hook = function ( _src, _f ) { enganches[_src] <- _f; }};
::buildTextFromTemplate <- @(_text, _vars) _vars[0][1] + "/" + _vars[1][1];
dofile(raiz + "/es_pack/src/mod_battle_brothers_es/sellswords.nut", true);
local NOMADA = "scripts/scenarios/world/legends_nomad_scenario";
local function evento( _src, _m ) {
    local q = {create = null};
    enganches[_src](q);
    q.create(function () {}).call({m = _m});
}
comprueba("sellswords.nut envuelve ::Legends.tooltip", ::Legends.tooltip != original, true);

print("=== plantillas de ::SSU.text ===\n");
local strs = ::Rosetta.maps.es.strs;
comprueba("dos huecos", ::SSU.text("{1} heals for {2} points", "Hans", 12), "Hans sana 12 puntos de vida");
comprueba("hueco en un color", ::SSU.text("[color=%positive%]+{1}[/color] Initiative", 5),
          "[color=%positive%]+5[/color] de Iniciativa");
comprueba("el valor en crudo se traduce",
          ::SSU.text("{1}'s {2} is hit for [b]{3}[/b] damage", "Hans", "Head", 7),
          "Hans ha recibido [b]7[/b] de daño en su " + ::Rosetta._("Head"));
comprueba("y también con su color puesto",
          ::SSU.text("{1} repaired for {2} points", "[color=#1e468f]Encumbrance[/color]", 5).find("[color=#1e468f]Sobrecarga[/color]") != null, true);
comprueba("un hermano con nombre de palabra traducible no", ::SSU.text("{1} has died", "Wolf"), "Wolf ha muerto");
comprueba("sin el artículo inglés", ::SSU.text("You gain {1}{2}", "an ", "Hacha").find("an ") == null, true);
comprueba("lo que se guarda sigue en inglés", ::SSU.text("{1}'s Bag", "Hans"), "Hans's Bag");
comprueba("y se traduce al mostrarlo", ::Rosetta._("Hans's Bag"), "Bolsa de Hans");
local acero = ::SSU.Strings.ssu_higgarian_weapon;
comprueba("arma higgariana, con el nombre del arma base", ::SSU.text(acero.Name, "Fencing Sword"), "Espada de esgrima de acero higgariano");
comprueba("y con su descripción",
          ::SSU.text(acero.Description, "A long and sturdy spear built for battle.").find("Una lanza larga y resistente construida para la batalla. Esta pieza"), 0);
comprueba("una plantilla sin par queda igual", ::SSU.text("Zzz {1} zzz", "Head"), "Zzz Head zzz");
comprueba("un texto sin huecos", ::SSU.text("Head"), ::Rosetta._("Head"));

comprueba("tipo de premio del contrato", ::buildTextFromTemplate("", [["prizetype", "helmet"], ["prizename", "helmet"]]), "casco/helmet");

print("=== porcentajes que cambia Resistir (perk.hold_out) ===\n");
foreach (caso in ["-26%[/color] Damage", "-26%[/color] Initiative", "-26%[/color] Block", "-37%[/color] Melee Skill",
                  "-37%[/color] Ranged Skill", "-37%[/color] Melee Defense", "-37%[/color] Ranged Defense",
                  "-37%[/color] Initiative", "-37%[/color] Block"]) {
    local en = "[color=%negative%]" + caso, es = ::Rosetta._(en);
    comprueba(caso + " -> " + es, es != en && es.find("-" + caso.slice(1, 3) + "%") != null, true);
}

print("=== el nombre de una ventaja en el árbol, por id ===\n");
local arbol = @(_n, _script) ::Rosetta.translatePerk({ID = "perk.x", Script = _script, Name = _n, Tooltip = ""}).Name;
comprueba("no es el título de personaje", arbol("The Guardian", "scripts/skills/perks/perk_ssu_guardian"), "El guardián");
comprueba("ni el prefijo de objeto", arbol("Stalwart", "scripts/skills/perks/perk_stalwart"), "Imperturbable");
comprueba("sin par por id, el literal", arbol("Take Aim", "scripts/skills/perks/perk_ssu_take_aim"), "Apuntar");
comprueba("el título sigue igual", ::Rosetta._("The Guardian"), "la Guardiana");

print("=== textos compuestos ===\n");

foreach (c in ::casos) {
    if (c[3] == "nomada") evento(NOMADA, {Description = c[1]});
    local obtenido = c[3] == "ventaja" ? ::Legends.tooltip(c[1]) : ::Rosetta.translate(c[1]);
    comprueba(c[0], obtenido, c[2]);
}
print("FALLOS: " + ::probe.fallos + "\n");
