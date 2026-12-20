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
// cola: para entonces ya están cargados todos los corpus. Squirrel deja
// sustituir con <- un método de una clase ya instanciada, como hace
// nested_tooltips.nut.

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
    local clase = ::MSU.Popup.getclass(), traduce = ::BattleBrothersEs.traduceAviso;
    if (clase != null && "addMessage" in clase) {
        local addMessage = clase.addMessage;
        clase.addMessage <- function (_info) {
            if (typeof _info == "table" && "text" in _info) {
                _info = clone _info;
                _info.text = traduce(_info.text);
            }
            else _info = traduce(_info);
            return addMessage.call(this, _info);
        };
    }
}
