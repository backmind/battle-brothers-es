// Hook for Nested Tooltips (MSUTeam), the framework of the "[texto visible|Clave]" ("[visible
// text|Key]") links of Reforged and other mods. The preload includes it from its queue: after Nested
// Tooltips, which defines these functions, and before Reforged, which already uses them while it loads.
//
// parseString turns each link into tags encoded in digits ("[116111...=...]Resolve[/116111...]") before
// the text reaches any text path of Rosetta, so the `en` of the corpus, which has the link in the
// clear, would no longer match. Here the incoming string is translated, with the links still in the
// clear, and parseString encodes the translation.
//
// The "[$ $|Skill+x]" ones are filled in by __generateNestedTextFromObj, which reads the raw field
// (m.Name) after that translation. That is why what it returns is translated too. Perks already arrive
// translated (Rosetta hooks findById).
//
// And the links built with the raw name of a skill or of a contract ("Can be affected by " +
// "[Crowded|Skill+x]") arrive with it in English: the pattern of the sentence captures the whole link
// and does not look at it. That is why the visible text of each link is checked and changed if it has
// its own pair. The id pair of the skill takes precedence over the literal, as in Rosetta: "Hex" and
// "Rally" only have the former.
//
// Squirrel allows replacing with <- a method of a class that is already instantiated, and the change
// reaches the instances that already exist (Nested Tooltips itself does it with this same class). If a
// version removes or renames the function, it is not wrapped and those texts come out in English, with
// no error.
local clase = ::MSU.Class.TooltipsModAddon;

if (!("BattleBrothersEs" in getroottable())) ::BattleBrothersEs <- {};
// Id pairs of the skills, by class name. Rebuilt if more come in.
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
        // "$ $" is filled in by Nested Tooltips with the name: it is translated further down.
        if (es == "" || nombre == "$ $" || nombre.find("Img/") == 0) continue;
        ret += _str.slice(i, a + 1) + es;
        i = c;
    }
    return ret + _str.slice(i);
};

// A link with color inside the visible text ("[[color=#e61c1c]Skill Scroll:[/color]\n125. X|Obj+y]") is
// not recognized by parseString, which does not accept brackets there, and it comes out raw with the
// key in view. It happens to Reforged with the Fantasy Brothers scrolls when it lists the loot of an
// event, in English too. That whole text is translated, which is how it matches its pair, and its color
// and line breaks are removed.
::BattleBrothersEs.sinColorEnEnlaces <- function (_str) {
    for (local a = _str.find("[["); a != null; a = _str.find("[[", a + 1)) {
        local c = _str.find("|", a), color = _str.find("[/color]", a);
        if (c == null || color == null || color > c) continue;
        local dentro = _str.slice(a + 1, c), abiertos = 0;
        foreach (x in dentro) abiertos += x == '[' ? 1 : x == ']' ? -1 : 0;
        if (abiertos != 0) continue;  // the bar belongs to a later link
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
