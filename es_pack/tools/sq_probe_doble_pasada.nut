// Sonda de la doble pasada: un texto ya en castellano no cambia si vuelve a
// pasar por el traductor.
//
// Le pasa a menudo. Rosetta envuelve ::buildTextFromTemplate con ::Rosetta._
// (hooks.nut), y en Legends 20 cada línea de tooltip, ya traducida, pasa por
// patchTooltip -> ::Legends.tooltip -> ::buildTextFromTemplate. Si un «es»
// casa con el «en» de otro par o con una regla, el jugador lee la segunda
// traducción: «El King's Bounty» salía «Recompensa de El King», porque el «'s»
// casaba con la regla del posesivo.
//
// Con el runtime real, los packs tal como van al zip y en el orden del
// preload (base, ids, orden de reglas, activar, memoria de translate(),
// claves, Legends, orden de reglas), pasa cada valor «es» literal y cada
// valor por id otra vez por ::Rosetta._, que es el translate original de
// Rosetta. Cuenta como fallo que el valor cambie, que pase de SONDA_TOPE
// llamadas a translate() o que lance un error.
//
// Uso (lo lanza test_build_dist.py):
//   ROSETTA_DIR=<raiz_repo> STDLIB_DIR=<stdlib descomprimido>
//   SONDA_PACKS=<base_es.nut;ids_es.nut;claves.nut;mod_legends_es.nut>
//   SONDA_ORDEN=<ordenaReglas del preload> SONDA_MEMO=<memoria del preload>
//   SONDA_TOPE=<llamadas> sq.exe <esta sonda>
// Al final imprime "FALLOS: <n>".

dofile(getenv("ROSETTA_DIR") + "/es_pack/tools/sq_bootstrap.nut", true);

// Excepciones: valores que cambian al volver a pasar y no estorban, cada uno
// con su motivo.
local EXCEPCIONES = {
    // «no» es Const.Strings.AmountC[0] («No», el %numberC% del contrato de la
    // arena) y como en es la clave de Amount[0] («no» -> «ningún», su
    // %number%). Ninguna línea de tooltip ni de texto del juego o de Legends es
    // exactamente «No», y dentro de una frase no casa: el literal pide el texto
    // entero.
    ["no"] = "ningún"
};

local packs = split(getenv("SONDA_PACKS"), ";");
dofile(packs[0], true);
dofile(packs[1], true);
dofile(getenv("SONDA_ORDEN"), true);
::BattleBrothersEs.ordenaReglas();
::Rosetta.activate("es");
dofile(getenv("SONDA_MEMO"), true);
for (local i = 2; i < packs.len(); i++) dofile(packs[i], true);
::BattleBrothersEs.ordenaReglas();

local tope = getenv("SONDA_TOPE").tointeger();
local translate = ::Rosetta.translate;
::sondaLlamadas <- 0;
::Rosetta.translate <- function (_str, _id = null, _skip_rule = null) {
    if (++::sondaLlamadas > tope) throw "TOPE";
    return translate.call(this, _str, _id, _skip_rule);
};

local fallos = 0, peor = 0, peorTxt = "", vistas = {};
local function corto( _s ) {
    return _s.len() <= 100 ? _s : _s.slice(0, 100) + "...";
}
local function repasa( _origen, _es ) {
    if (typeof _es != "string" || _es == "" || _es in vistas) return 0;
    vistas[_es] <- true;
    ::sondaLlamadas = 0;
    local r = null, err = null;
    try { r = ::Rosetta._(_es); } catch (e) { err = e; }
    if (::sondaLlamadas > peor) { peor = ::sondaLlamadas; peorTxt = _es; }
    if (err == "TOPE") {
        fallos++;
        print("  FALLO  " + _origen + ": más de " + tope + " llamadas: «" + corto(_es) + "»\n");
    } else if (err != null) {
        fallos++;
        print("  FALLO  " + _origen + ": error " + err + ": «" + corto(_es) + "»\n");
    } else if (r != _es && !(_es in EXCEPCIONES && EXCEPCIONES[_es] == r)) {
        fallos++;
        print("  FALLO  " + _origen + ": «" + corto(_es) + "» -> «" + corto(r) + "»\n");
    }
    return 1;
}

local inicio = clock(), n = 0, m = 0;
foreach (en, es in ::Rosetta.maps.es.strs) n += repasa("literal", es);
foreach (id, es in ::Rosetta.maps.es.ids) m += repasa("id " + id, es);
foreach (es, r in EXCEPCIONES)
    if (!(es in vistas)) {
        fallos++;
        print("  FALLO  la excepción «" + es + "» ya no es el valor de ningún par: quítala\n");
    }
print("  valores repasados: " + n + " literales y " + m + " por id, en "
      + format("%.1f", clock() - inicio) + " s; peor caso " + peor
      + " llamadas («" + corto(peorTxt) + "»)\n");
print("FALLOS: " + fallos + "\n");
