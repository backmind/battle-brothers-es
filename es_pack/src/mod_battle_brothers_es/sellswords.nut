// Enganche con Sellswords Updated (SSU). Lo incluye el preload desde su cola,
// solo si SSU está y después de él y de Legends.
//
// SSU retoca en su cola descripciones de ventajas de Legends, y el texto
// resultante no tiene par: ni el de Legends ni el de SSU casan con la suma.
// Las descripciones de ventajas pasan por ::Legends.tooltip, que el pack ya
// envuelve en legends.nut para traducir el texto crudo. Aquí se envuelve otra
// vez: el texto se parte en lo que sí tiene par, y legends.nut recibe el
// castellano (Rosetta lo deja como está). Sirve en cualquier orden de los dos
// envoltorios: si legends.nut queda por fuera, su búsqueda del par falla y el
// texto llega aquí en inglés; si queda por dentro, la línea «From the X perk
// group» que añade Legends al volver al menú viene detrás y se conserva.
//
// Lo que SSU monta en otros sitios (el temporizador de la arena, el daño de
// Muscularity, la Sobrecarga, «X's tail») son patrones del corpus.

// 21 «Favoured Enemy»: SSU suma a la descripción de Legends "\n\n" y un bloque
// @"..." con la línea del reembolso. El extractor guarda ese bloque con el
// "\n\n" delante (dos variantes: una lleva una línea en blanco más).
// Las descripciones de Legends acaban en salto de línea, así que no basta con
// buscar la cola: el corte se prueba con los dos saltos posibles y vale el que
// deja par a la cabeza y a la cola.
local REEMBOLSO = "• When this character reaches a bonus of [color=%positive%]15%[/color], the perk point spent is refunded.\n";
local SALTOS = [4, 3];

// 5 Spec* de armas de asta: SSU cambia una frase con MSU.String.replace. Se
// deshace el cambio para dar con el par de Legends y se rehace en castellano,
// con la frase que usa ese corpus.
local SPEC = [
    ["has a reduced penalty", "no longer has a penalty", "ya no tiene penalización", "tiene una penalización reducida"],
    ["have a reduced penalty", "no longer have a penalty", "ya no tienen penalización", "tienen una penalización reducida"],
];

local sustituye = function (_s, _de, _a) {
    local i = _s.find(_de);
    while (i != null) {
        _s = _s.slice(0, i) + _a + _s.slice(i + _de.len());
        i = _s.find(_de, i + _a.len());
    }
    return _s;
}

::BattleBrothersEs.traduceVentajaSellswords <- function (_text) {
    if (typeof _text != "string") return _text;
    local r = _text.find(REEMBOLSO);
    if (r != null) {
        local resto = _text.slice(r + REEMBOLSO.len());
        foreach (n in SALTOS) {
            if (r < n || _text.slice(r - n, r) != "\n\n\n\n".slice(0, n)) continue;
            local cabeza = _text.slice(0, r - n), cola = _text.slice(r - n, r + REEMBOLSO.len());
            local es = ::Rosetta._(cabeza), esCola = ::Rosetta._(cola);
            if (es != cabeza && esCola != cola) return es + esCola + resto;
        }
        // Si falta uno de los dos pares, mejor inglés entero que mezclado.
        return _text;
    }
    local original = _text;
    foreach (s in SPEC) original = sustituye(original, s[0], s[1]);
    if (original == _text) return _text;
    local es = ::Rosetta._(original);
    if (es == original) return _text;
    foreach (s in SPEC) es = sustituye(es, s[2], s[3]);
    return es;
}

if ("Legends" in getroottable() && "tooltip" in ::Legends) {
    local tooltip = ::Legends.tooltip, traduce = ::BattleBrothersEs.traduceVentajaSellswords;
    ::Legends.tooltip = function (_text, ...) {
        local args = [this, traduce(_text)];
        args.extend(vargv);
        return tooltip.acall(args);
    }
}
