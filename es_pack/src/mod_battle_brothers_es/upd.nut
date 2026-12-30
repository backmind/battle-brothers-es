// Hook for Unified Perk Descriptions (UPD). The preload includes it from its
// queue: after UPD and after Rosetta, which wraps ::UPD.getDescription to
// translate each fragment before composing, and before Reforged, which composes
// its descriptions while loading.
//
// The headings ("Requires:", "Passive:"...) are added by UPD when composing,
// reading this array on each call.
::UPD.Strings.HeaderString = ["Requiere", "Pasiva", "Activa", "Efecto único"];

// UPD composes the descriptions of its vanilla perks in its own queue, before
// the Rosetta wrapper exists, so they come out in English. Including its file
// again does not work: the game runs each file only once (seen in play on 29
// Dec, with seven perks in English). They are translated once composed, line by
// line, and stored where UPD left them. Reforged later replaces 40 of them with
// its own. The others keep these.
if (!("BattleBrothersEs" in getroottable())) ::BattleBrothersEs <- {};
::BattleBrothersEs.descripcionUPD <- function (_texto) {
    local cabeceras = {["Requires"] = "Requiere", ["Passive"] = "Pasiva", ["Active"] = "Activa", ["One-Time Effect"] = "Efecto único"};
    local ret = "", vineta = "• ", desde = 0;
    while (desde <= _texto.len()) {
        local hasta = _texto.find("\n", desde), linea = _texto.slice(desde, hasta == null ? _texto.len() : hasta);
        local a = linea.find("[u]"), b = linea.find(":[/u][/color]");
        if (linea.find(vineta) == 0) {
            linea = vineta + ::Rosetta.translate(linea.slice(vineta.len()));
        } else if (a != null && b != null && linea.slice(a + 3, b) in cabeceras) {
            // After "Requires:" comes the requirement, in its own color tag.
            local resto = linea.slice(b + 13), c = resto.find("] "), d = resto.find("[/color]");
            if (c != null && d != null) resto = resto.slice(0, c + 2) + ::Rosetta.translate(resto.slice(c + 2, d)) + resto.slice(d);
            linea = linea.slice(0, a + 3) + cabeceras[linea.slice(a + 3, b)] + ":[/u][/color]" + resto;
        } else if (linea != "") {
            linea = ::Rosetta.translate(linea);
        }
        ret += linea;
        if (hasta == null) break;
        ret += "\n";
        desde = hasta + 1;
    }
    return ret;
};
(function () {
    local esDeUPD = @(_texto) typeof _texto == "string" && _texto.find("[u]") != null;
    local textos = ::Const.Strings.PerkDescription;
    foreach (clave, texto in clone textos)
        if (esDeUPD(texto)) textos[clave] = ::BattleBrothersEs.descripcionUPD(texto);
    foreach (ventaja in ::Const.Perks.LookupMap)
        if (ventaja != null && "Tooltip" in ventaja && esDeUPD(ventaja.Tooltip)) ventaja.Tooltip = ::BattleBrothersEs.descripcionUPD(ventaja.Tooltip);
})();
