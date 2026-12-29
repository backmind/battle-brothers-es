// Enganche con Unified Perk Descriptions (UPD). Lo incluye el preload desde su
// cola: después de UPD y de Rosetta, que envuelve ::UPD.getDescription para
// traducir cada trozo antes de componer, y antes de Reforged, que compone sus
// descripciones al cargar.
//
// Las cabeceras ("Requires:", "Passive:"...) las pone UPD al componer leyendo
// este array en cada llamada.
::UPD.Strings.HeaderString = ["Requiere", "Pasiva", "Activa", "Efecto único"];

// UPD compone las descripciones de sus ventajas vanilla en su propia cola,
// antes de que exista el envoltorio de Rosetta, así que salen en inglés. Volver
// a incluir su fichero no vale: el juego solo ejecuta cada fichero una vez (se
// vio en partida el 29/12, con siete ventajas en inglés). Se traducen ya
// compuestas, línea a línea, y se guardan donde las dejó UPD. Reforged sustituye
// después 40 de ellas por las suyas; las otras se quedan estas.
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
            // Tras «Requires:» va el requisito, en su propia etiqueta de color.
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
