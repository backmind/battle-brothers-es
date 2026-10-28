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
// Squirrel deja sustituir con <- un método de una clase ya instanciada, y el
// cambio llega a las instancias que ya existen (lo hace el propio Nested
// Tooltips con esta misma clase). Si una versión quita o renombra la función,
// no se envuelve y esos textos salen en inglés, sin error.
local clase = ::MSU.Class.TooltipsModAddon;

if ("parseString" in clase) {
    local parseString = clase.parseString;
    clase.parseString <- function (_string, _prefix = "") {
        return parseString.call(this, ::Rosetta.translate(_string), _prefix);
    };
}

if ("__generateNestedTextFromObj" in clase) {
    local genera = clase.__generateNestedTextFromObj;
    clase.__generateNestedTextFromObj <- function (_field, _key, _extraData) {
        return ::Rosetta.translate(genera.call(this, _field, _key, _extraData));
    };
}
