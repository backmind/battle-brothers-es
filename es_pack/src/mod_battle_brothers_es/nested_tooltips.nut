// Enganche con Nested Tooltips (MSUTeam), el marco de los enlaces
// "[texto visible|Clave]" de Reforged y otros mods. Lo incluye el preload desde
// su cola: después de Nested Tooltips, que define estas funciones, y antes de
// Reforged, que las usa ya mientras carga.
//
// parseString convierte cada enlace en etiquetas codificadas en dígitos
// ("[116111...=...]Resolve[/116111...]") antes de que el texto llegue a
// ningún conducto de Rosetta, así que el `en` del corpus, que lleva el enlace
// en claro, ya no casaría. Aquí se traduce la cadena que entra, todavía con
// los enlaces en claro, y parseString codifica la traducción.
//
// Los "[$ $|Skill+x]" los rellena __generateNestedTextFromObj leyendo el campo
// crudo (m.Name), después de esa traducción; por eso se traduce también lo que
// devuelve. Las ventajas ya llegan traducidas (Rosetta engancha findById).
//
// Y los enlaces que se montan con el nombre crudo de una habilidad o de un
// contrato («Can be affected by » + «[Crowded|Skill+x]») llegan con él en
// inglés: el patrón de la frase captura el enlace entero y no lo mira. Por eso
// se repasa el texto visible de cada enlace y se cambia si tiene par propio. El
// par por id de la habilidad manda sobre el literal, como en Rosetta: «Hex» y
// «Rally» solo tienen el primero.
//
// Squirrel deja sustituir con <- un método de una clase ya instanciada, y el
// cambio llega a las instancias que ya existen (lo hace el propio Nested
// Tooltips con esta misma clase). Si una versión quita o renombra la función,
// no se envuelve y esos textos salen en inglés, sin error.
local clase = ::MSU.Class.TooltipsModAddon;

if (!("BattleBrothersEs" in getroottable())) ::BattleBrothersEs <- {};
// Pares por id de las habilidades, por nombre de clase. Se rehace si entran más.
local porClase = {}, vistos = -1;
local nombresPorClase = function () {
    local ids = ::Rosetta.maps.es.ids;
    if (ids.len() == vistos) return porClase;
    vistos = ids.len();
    foreach (id, es in ids) {
        if (id.find("scripts/skills/") != 0 || id.len() < 6 || id.slice(-5) != ".Name") continue;
        local ruta = split(id.slice(0, -5), "/");
        porClase[ruta[ruta.len() - 1]] <- es;
    }
    return porClase;
};
::BattleBrothersEs.nombresDeEnlaces <- function (_str) {
    local strs = ::Rosetta.maps.es.strs, clases = nombresPorClase(), ret = "", i = 0;
    for (local a = _str.find("["); a != null; a = _str.find("[", a + 1)) {
        local b = _str.find("]", a), c = _str.find("|", a);
        if (b == null) break;
        if (c == null || c > b) continue;
        local nombre = _str.slice(a + 1, c), clave = split(_str.slice(c + 1, b), "+,");
        local es = clave.len() > 1 && clave[0] == "Skill" && clave[1] in clases ? clases[clave[1]]
            : nombre in strs ? strs[nombre] : "";
        // «$ $» lo rellena Nested Tooltips con el nombre: se traduce más abajo.
        if (es == "" || nombre == "$ $" || nombre.find("Img/") == 0) continue;
        ret += _str.slice(i, a + 1) + es;
        i = c;
    }
    return ret + _str.slice(i);
};

// Un enlace con color dentro del texto visible («[[color=#e61c1c]Skill Scroll:[/color]\n125. X|Obj+y]»)
// no lo reconoce parseString, que no admite corchetes ahí, y sale en crudo con
// la clave a la vista. Le pasa a Reforged con los pergaminos de Fantasy
// Brothers al contar el botín de un evento, también en inglés. Se traduce ese
// texto entero, que es como casa con su par, y se le quitan color y saltos.
::BattleBrothersEs.sinColorEnEnlaces <- function (_str) {
    for (local a = _str.find("[["); a != null; a = _str.find("[[", a + 1)) {
        local c = _str.find("|", a), color = _str.find("[/color]", a);
        if (c == null || color == null || color > c) continue;
        local dentro = _str.slice(a + 1, c), abiertos = 0;
        foreach (x in dentro) abiertos += x == '[' ? 1 : x == ']' ? -1 : 0;
        if (abiertos != 0) continue;  // la barra es de otro enlace posterior
        local es = ::Rosetta.translate(dentro), limpio = "", i = 0;
        for (local t = es.find("["); t != null; t = es.find("[", i)) {
            local u = es.find("]", t);
            if (u == null) break;
            limpio += es.slice(i, t);
            i = u + 1;
        }
        limpio = ::std.Str.replace(limpio + es.slice(i), "\n", " ");
        _str = _str.slice(0, a + 1) + limpio + _str.slice(c);
    }
    return _str;
};

if ("parseString" in clase) {
    local parseString = clase.parseString;
    clase.parseString <- function (_string, _prefix = "") {
        local es = ::Rosetta.translate(::BattleBrothersEs.sinColorEnEnlaces(_string));
        return parseString.call(this, ::BattleBrothersEs.nombresDeEnlaces(es), _prefix);
    };
}

if ("__generateNestedTextFromObj" in clase) {
    local genera = clase.__generateNestedTextFromObj;
    clase.__generateNestedTextFromObj <- function (_field, _key, _extraData) {
        local ret = genera.call(this, _field, _key, _extraData);
        if (_key == "Skill" && (_field == " " || _field == "Name")) {
            local clave = split("" + _extraData, ","), clases = nombresPorClase();
            if (clave.len() > 0 && clave[0] in clases) return clases[clave[0]];
        }
        return ::Rosetta.translate(ret);
    };
}
