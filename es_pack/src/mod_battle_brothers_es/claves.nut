// Rosetta archiva cada regla bajo la primera palabra de su en, una vez quitadas
// las capturas con lo que llevan pegado. Si la captura va dentro de una
// etiqueta ("[color=%positive%]+<n:int>[/color] Melee Skill"), lo que queda es
// "[color=", que ningún texto real tiene suelto porque translate() quita las
// etiquetas enteras: la regla no se prueba nunca (es la familia de
// Suor/battle-brothers-rosetta#13). Aquí la clave salta esos trozos (y el «=»
// suelto que deja "[color=<c:str>]") y toma la
// siguiente palabra. Lo incluye el preload antes de cada corpus de mod; el del
// juego base ya está cargado y no cambia.
local R = ::Rosetta;
// Rosetta 0.7.0 cambia _iterKeys por _words, que da también las palabras vacías
// y las cifras: se quitan aquí, como hace su _ruleKey.
local palabras = "_iterKeys" in R ? @(_s) R._iterKeys(_s) : function (_s) {
    local ret = R._words(_s).filter(@(_, w) !(w in R.stop) && (w[0] < 0 || w[0] > ' ' && w[0] < '0' || w[0] > '9'));
    ret.push("");
    return ret;
};
R._ruleKey = function ( _pat ) {
    // El espacio del final, como en Rosetta: sin él, la expresión se sale del texto.
    local str = ::std.Re.replace(_pat + " ", R.patternKeyRe, function ( _prefix, _sub, _suffix ) {
        return _sub == "tag" || ::std.Str.endswith(_sub, "_tag") ? (_prefix || "") + " " + (_suffix || "") : "";
    });
    foreach (w in palabras(str))
        if (w.find("[") == null && w.find("]") == null && w.find("=") == null) return w;
};
