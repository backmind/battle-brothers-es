// Avisos de la ventana de MSU (la que sale en el menú principal). Los mods los
// mandan a ::MSU.Popup.addMessage, directamente o con Debug.addPopupMessage, y
// ni Rosetta ni el pack pasaban ese texto por la traducción. Legends 20 avisa
// así de los mods incompatibles (mod_legends/compat.nut). Lo incluye el preload
// desde su cola de MSU.
//
// Legends arma cada aviso con "<br>" entre el nombre del mod, la frase y, a
// veces, la frase de que la versión es más nueva y una de recambio de
// compat_defs.nut («Use Legends speed options instead»). Se prueba el texto
// entero y, si no tiene par, cada trozo por separado; lo que no tiene par sale
// como está.
//
// Mientras la pantalla del popup no existe, MSU guarda cada aviso en un búfer y
// al conectarse, en el menú principal, vuelve a llamar a addMessage con él.
// Por eso basta con envolver addMessage aunque compat.nut corra antes que esta
// cola: para entonces ya están cargados todos los corpus, y el búfer llama a
// this.addMessage, que ya es el envoltorio.
//
// ::MSU.Popup sale de ::new("scripts/mods/msu/popup"), y popup.nut define una
// tabla (`this.popup <- {...}`): en el juego es una tabla sin getclass. Se
// mira typeof y se sustituye addMessage en la tabla o, si algún día es una
// instancia, en su clase (Squirrel deja sustituir con <- un método de una
// clase ya instanciada, como hace nested_tooltips.nut). Si no hay addMessage,
// se avisa en el log y la carga sigue.

::BattleBrothersEs.traduceAviso <- function (_texto) {
    if (typeof _texto != "string") return _texto;
    local es = ::Rosetta.translate(_texto);
    if (es != _texto || _texto.find("<br>") == null) return es;
    local trozos = [], desde = 0, i = _texto.find("<br>");
    while (i != null) {
        trozos.push(_texto.slice(desde, i));
        desde = i + 4;
        i = _texto.find("<br>", desde);
    }
    trozos.push(_texto.slice(desde));
    return trozos.map(@(_t) _t == "" ? _t : ::Rosetta.translate(_t)).reduce(@(a, b) a + "<br>" + b);
}

if ("MSU" in getroottable() && "Popup" in ::MSU && ::MSU.Popup != null) {
    local popup = ::MSU.Popup, traduce = ::BattleBrothersEs.traduceAviso;
    local dueno = typeof popup == "table" ? popup : typeof popup == "instance" ? popup.getclass() : null;
    if (dueno != null && "addMessage" in dueno && typeof dueno.addMessage == "function") {
        local addMessage = dueno.addMessage;
        dueno.addMessage <- function (_info) {
            if (typeof _info == "table" && "text" in _info) {
                _info = clone _info;
                _info.text = traduce(_info.text);
            }
            else _info = traduce(_info);
            return addMessage.call(this, _info);
        };
    }
    else ::logWarning("mod_battle_brothers_es: ::MSU.Popup (" + typeof popup + ") no tiene addMessage; los avisos de MSU no se traducen");
}
