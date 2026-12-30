// Notices of the MSU window (the one that appears in the main menu). Mods send
// them to ::MSU.Popup.addMessage, directly or with Debug.addPopupMessage, and
// neither Rosetta nor the pack passed that text through the translation.
// Legends 20 uses it to warn about incompatible mods (mod_legends/compat.nut).
// The preload includes this file from its MSU queue.
//
// Legends builds each notice with "<br>" between the name of the mod, the
// sentence and, sometimes, the sentence saying that the version is newer and
// one from compat_defs.nut about the replacement ("Use Legends speed options
// instead"). The whole text is tried first and, if it has no pair, each
// fragment separately. Whatever has no pair comes out as it is.
//
// While the popup screen does not exist, MSU keeps each notice in a buffer and,
// on connecting, in the main menu, calls addMessage again with it. That is why
// wrapping addMessage is enough even though compat.nut runs before this queue:
// by then every corpus is loaded, and the buffer calls this.addMessage, which
// is already the wrapper.
//
// ::MSU.Popup comes from ::new("scripts/mods/msu/popup"), and popup.nut defines
// a table (`this.popup <- {...}`): in the game it is a table without getclass.
// The code looks at typeof and replaces addMessage in the table or, if some day
// it is an instance, in its class (Squirrel allows replacing with <- a method
// of a class that is already instantiated, as nested_tooltips.nut does). If
// there is no addMessage, a warning goes to the log and loading continues.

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
