// Hook for Reforged. The preload includes it from its queue, only if Reforged
// is present and after it. The Reforged corpus is loaded earlier, in another
// queue before Reforged, because Reforged composes its descriptions while
// loading.
local mod = ::Hooks.getMod("mod_battle_brothers_es");
local _ = @(s) ::Rosetta.translate(s);

// "Reach Advantage" is in the base game the name of a perk, which base_es.nut
// translates as "Ventaja del alcance". Reforged does not give it to anyone (it
// takes it even from the executioner) and uses those same words for a concept
// of its reach mechanics, with its own tooltip. With Reforged loaded, the
// string on its own is the concept. Rosetta keeps the pairs without a pattern
// in strs, by their `en`, and the last one loaded wins.
::Rosetta.maps.es.strs["Reach Advantage"] <- "Superioridad de envergadura";

// What is composed here in Spanish. Pure functions, so that the probe
// (sq_probe_reforged.nut) can test them without the game.
if (!("BattleBrothersEs" in getroottable())) ::BattleBrothersEs <- {};
::BattleBrothersEs.Reforged <- {
    // An integer in words, like ::Reforged.Text.getNumberAsText but in Spanish:
    // irregular hundreds, "mil", "un millón" and "dos millones". With _apocope,
    // a final "uno" becomes "un" and "veintiuno" becomes "veintiún", which is
    // the form used before a masculine noun ("veintiún días").
    function numero( _n, _apocope = false ) {
        if (_n == 0) return "cero";
        if (_n < 0) return "menos " + this.numero(-_n, _apocope);
        local unidades = ["", "uno", "dos", "tres", "cuatro", "cinco", "seis", "siete", "ocho", "nueve",
            "diez", "once", "doce", "trece", "catorce", "quince", "dieciséis", "diecisiete", "dieciocho",
            "diecinueve", "veinte", "veintiuno", "veintidós", "veintitrés", "veinticuatro", "veinticinco",
            "veintiséis", "veintisiete", "veintiocho", "veintinueve"];
        local decenas = ["", "", "", "treinta", "cuarenta", "cincuenta", "sesenta", "setenta", "ochenta", "noventa"];
        local centenas = ["", "ciento", "doscientos", "trescientos", "cuatrocientos", "quinientos",
            "seiscientos", "setecientos", "ochocientos", "novecientos"];
        local apocopa = function ( _s ) {
            if (_s.len() >= 9 && _s.slice(-9) == "veintiuno") return _s.slice(0, -9) + "veintiún";
            if (_s == "uno" || (_s.len() >= 4 && _s.slice(-4) == " uno")) return _s.slice(0, -3) + "un";
            return _s;
        };
        // From 1 to 999.
        local parte = function ( _p ) {
            if (_p == 100) return "cien";
            local partes = [];
            if (_p >= 100) partes.push(centenas[_p / 100]);
            local r = _p % 100;
            if (r >= 30) partes.push(decenas[r / 10] + (r % 10 > 0 ? " y " + unidades[r % 10] : ""));
            else if (r > 0) partes.push(unidades[r]);
            local s = "";
            foreach (i, x in partes) s += (i > 0 ? " " : "") + x;
            return s;
        };
        local ret = [];
        local millones = _n / 1000000, miles = (_n / 1000) % 1000, resto = _n % 1000;
        if (millones > 0) ret.push(millones == 1 ? "un millón" : apocopa(parte(millones)) + " millones");
        if (miles > 0) ret.push(miles == 1 ? "mil" : apocopa(parte(miles)) + " mil");
        if (resto > 0) ret.push(_apocope ? apocopa(parte(resto)) : parte(resto));
        local s = "";
        foreach (i, x in ret) s += (i > 0 ? " " : "") + x;
        return s;
    }

    // ::Reforged.Text.getDaysAndHalf in Spanish, from the days already rounded
    // to the half day.
    function diasYMedio( _dias ) {
        if (_dias <= 1.0) return "un día";
        if (_dias == _dias.tointeger()) return _dias.tointeger() + " días";
        if (_dias.tointeger() == 1) return "un día y medio";
        return this.numero(_dias.tointeger(), true) + " días y medio";
    }

    // "Offered by %s%s%s" of RF_getOfferedByText. The pieces arrive already
    // with their link, and null when the piece is left out.
    function ofrecidoPor( _personaje, _faccion, _hogar, _enAlgunSitio ) {
        return "Lo ofrece " + (_personaje == null ? "alguien" : _personaje)
            + (_faccion == null ? "" : " de " + _faccion)
            + (_enAlgunSitio ? " en algún lugar" : (_hogar == null ? "" : " en " + _hogar));
    }

    // "Around the <terreno> region of <nombre>" ("<terrain>", "<name>"): the
    // terrain only if its translation is a noun ("Estepa"). That of the desert
    // is "del Desierto" ("of the Desert").
    function region( _alrededor, _terreno, _nombre ) {
        local t = _(_terreno);
        local nombre = (_alrededor ? "Alrededor" : "alrededor") + " de la región de " + _(_nombre);
        return t.len() > 0 && t.slice(0, 1) != t.slice(0, 1).tolower() ? nombre + " (" + t + ")" : nombre;
    }

    // " about %s %s of ": a unos <días> al <dirección> de ("some <days> to the
    // <direction> of").
    function aDistancia( _dias, _direccion ) {
        return " a unos " + _dias + " al " + _(_direccion) + " de ";
    }

    // "To " + the generic origin sentence (delivery and caravan escort): the
    // sentence already comes out in Spanish and only the "To " in front is
    // left.
    function hasta( _texto ) {
        return _texto.len() >= 3 && _texto.slice(0, 3) == "To " ? "Hasta " + _texto.slice(3) : _texto;
    }
};
local R = ::BattleBrothersEs.Reforged;

// The tooltip of the equipped item, the one compared with Shift, is requested
// by the JS from a connection of Reforged's own that does not go through the
// tooltips Rosetta hooks. The preload calls this once Reforged has created it.
R.traduceComparacion <- function ( _conexion ) {
    local original = null;
    for (local o = _conexion; o != null && original == null; o = o.getdelegate())
        if ("queryItemComparisonTooltip" in o) original = o.queryItemComparisonTooltip;
    if (original == null) return;
    _conexion.queryItemComparisonTooltip <- function ( _data ) {
        local ret = original.call(this, _data);
        if (ret != null && "Tooltip" in ret) ret.Tooltip = ::Rosetta.translateTooltip(ret.Tooltip);
        return ret;
    };
};

// The numbers and the days that Reforged writes in words go as a variable into
// texts already translated (the deadlines of the delivery and escort contracts)
// or as the capture of a pattern. Here they come out already in Spanish.
::Reforged.Text.getNumberAsText = function ( _number ) {
    return R.numero(_number);
};
::Reforged.Text.getDaysAndHalf = function ( _seconds ) {
    local dobles = ::Math.round(2.0 * (_seconds.tofloat() / ::World.getTime().SecondsPerDay));
    return R.diasYMedio(dobles / 2.0);
};

// The two sentences that Reforged adds to the tooltip of each contract, built
// in fragments: Rosetta sees the whole sentence, which has no pair. They are
// rebuilt with the same logic as those of Reforged 0.9.3
// (hooks/contracts/contract.nut) and the pieces in Spanish. The contracts that
// redefine RF_getOriginText with their own format() (decisive battle, caravan
// raid, razing, siege, discovering a location, restoring, privateering) are
// translated by corpus patterns. Delivery and escort, which put "To " before
// this one, go in the hook further down.
mod.hook("scripts/contracts/contract", function (q) {
    if (q.contains("RF_getOfferedByText"))
    q.RF_getOfferedByText = @(__original) function () {
        local faction = ::World.FactionManager.getFaction(this.getFaction());
        local personaje = ::MSU.isNull(this.getCharacter()) ? null
            : format("[%s|Tooltip+%s]", this.getCharacter().getName(),
                     ::Reforged.Mod.Tooltips.parseTooltip([{id = 1, type = "title", text = this.getCharacter().getName()}]));
        local hogar = null, enAlgunSitio = ::MSU.isNull(this.getHome());
        if (!enAlgunSitio && !::MSU.isEqual(::World.State.getCurrentTown(), this.getHome()))
            hogar = ::Reforged.NestedTooltips.getNestedWorldEntityName(this.getHome());
        local deFaccion = ::MSU.isNull(this.getHome()) || faction.getName() != this.getHome().getName()
            ? ::Reforged.NestedTooltips.getNestedFactionName(faction) : null;
        return ::Reforged.Mod.Tooltips.parseString(R.ofrecidoPor(personaje, deFaccion, hogar, enAlgunSitio));
    };

    if (q.contains("RF_getOriginText"))
    q.RF_getOriginText = @(__original) function () {
        local ret = "";
        local origin = ::MSU.isNull(this.getOrigin()) ? this.getHome() : this.getOrigin();
        if (!::MSU.isNull(origin)) {
            local originRegion = typeof origin == "integer" ? ::World.State.getRegion(origin) : null;
            foreach (i, d in this.RF_getDestinations()) {
                if (i != 0) ret += " y luego ";
                if (::MSU.isEqual(origin, d)) {
                    ret += i == 0 ? "Alrededor de " : "alrededor de ";
                } else if (!::MSU.isNull(d)) {
                    local destRegion = typeof d == "integer" ? ::World.State.getRegion(d) : null;
                    if (destRegion != null)
                        ret += R.region(i == 0, ::Const.Strings.TerrainShort[destRegion.Type], destRegion.Name);
                    ret += (destRegion != null ? "" : ::Reforged.NestedTooltips.getNestedWorldEntityName(d))
                        + R.aDistancia(::Reforged.Text.getDaysAndHalf(this.RF_getDaysRequiredToTravel(this.RF_getTile(origin), this.RF_getTile(d)) * ::World.getTime().SecondsPerDay),
                                       ::Const.Strings.Direction8[this.RF_getTile(origin).getDirection8To(this.RF_getTile(d))]);
                }
                if (i != 0) {
                    ret += "allí";
                } else {
                    if (originRegion != null)
                        ret += R.region(i == 0, ::Const.Strings.TerrainShort[originRegion.Type], originRegion.Name);
                    else
                        ret += ::MSU.isEqual(::World.State.getCurrentTown(), origin) ? "aquí" : ::Reforged.NestedTooltips.getNestedWorldEntityName(origin);
                    if (!::MSU.isNull(this.getHome()) && !::MSU.isEqual(origin, this.getHome())) {
                        ret += R.aDistancia(::Reforged.Text.getDaysAndHalf(this.RF_getDaysRequiredToTravel(this.RF_getTile(origin), this.getHome().getTile()) * ::World.getTime().SecondsPerDay),
                                            ::Const.Strings.Direction8[this.getHome().getTile().getDirection8To(this.RF_getTile(origin))]);
                        ret += ::MSU.isEqual(::World.State.getCurrentTown(), this.getHome()) ? "aquí" : ::Reforged.NestedTooltips.getNestedWorldEntityName(this.getHome());
                    }
                }
                origin = d;
            }
        }
        return ::Reforged.Mod.Tooltips.parseString(ret);
    };
});

// Delivery and caravan escort return "To " + the generic sentence above,
// already in Spanish. A pattern "To <x:str>" does not work: "to" is a stop word
// for Rosetta and the rule would be tried against any sentence that starts like
// that.
foreach (ruta in ["scripts/contracts/contracts/deliver_item_contract", "scripts/contracts/contracts/escort_caravan_contract"])
mod.hook(ruta, function (q) {
    if (q.contains("RF_getOriginText"))
    q.RF_getOriginText = @(__original) function () {
        return R.hasta(__original());
    };
});

// The base game event of the witch gets the magic mirror: Reforged puts one
// paragraph at the end of a screen, which the rule for concatenations
// translates (piezas.nut), and another inside a different screen, after the
// image. That one splits the base game pair in two, so the pair of the whole
// text is registered, if the fragments are there.
R.EspejoAntes <- "115.png[/img]{Before leaving, you notice an old mirror standing in the corner beneath a cloth. The witch looks at it for a long moment before telling you to take it. She does not explain why.\n\n";
R.parDelEspejo <- function (_text) {
    local strs = ::Rosetta.maps.es.strs, cabeza = "115.png[/img]{";
    local i = _text.find(R.EspejoAntes);
    if (i != null && R.EspejoAntes in strs) {
        local limpio = _text.slice(0, i) + cabeza + _text.slice(i + R.EspejoAntes.len());
        local j = limpio in strs ? strs[limpio].find(cabeza) : null;
        if (j != null) strs[_text] <- strs[limpio].slice(0, j) + strs[R.EspejoAntes] + strs[limpio].slice(j + cabeza.len());
    }
};
// "Desnudo" (Naked) lists the backgrounds it does not affect with their raw
// name, and the literal of "Barbarian" is the famed item prefix ("de bárbaros",
// "of barbarians"): it is looked up by the id of the background.
mod.hook("scripts/skills/special/rf_naked", function (q) {
    q.getTooltip = @(__original) function () {
        local ret = __original();
        foreach (linea in ret) {
            if (!("children" in linea)) continue;
            foreach (i, fondo in this.m.ExcludedBackgrounds)
                if (i < linea.children.len())
                    linea.children[i].text = ::Rosetta.translate(linea.children[i].text, "scripts/skills/backgrounds/" + fondo + ".Name");
        }
        return ret;
    };
});

mod.hook("scripts/events/events/dlc2/location/witchhut_destroyed_event", function (q) {
    q.create = @(__original) function () {
        __original();
        foreach (screen in this.m.Screens) if (typeof screen.Text == "string") R.parDelEspejo(screen.Text);
    };
});

// What is not known of a garrison: "An unknown Brigand", "Many unknown Beasts"
// or "Many unknown units of House X", with the first part in color. In Spanish
// the adjective goes after the noun and agrees with it, so it is built here.
// The keys are the names in Reforged.Config.Scouting.FactionInfo and the
// quantities of the game (Const.Strings.EngageEnemyNumbers). With any other,
// the Reforged text is left.
R.Tropas <- {
    ["Brigand"] = ["bandido", false], ["Brigands"] = ["bandidos", false],
    ["Barbarian"] = ["bárbaro", false], ["Barbarians"] = ["bárbaros", false],
    ["Nomad"] = ["nómada", false], ["Nomads"] = ["nómadas", false],
    ["Orc"] = ["orco", false], ["Orcs"] = ["orcos", false],
    ["Goblin"] = ["goblin", false], ["Goblins"] = ["goblins", false],
    ["Beast"] = ["bestia", true], ["Beasts"] = ["bestias", true]
};
// Those that are written the same in the singular and in the plural.
R.TropasIguales <- {
    ["Ancient Dead"] = ["muerto ancestral", "muertos ancestrales"],
    ["Undead"] = ["no muerto", "no muertos"],
    ["Barrowkin"] = ["Barrowkin", "Barrowkin"]
};
R.Cantidades <- {
    ["A few"] = ["Unos pocos", "Unas pocas"], ["Some"] = ["Algunos", "Algunas"], ["Many"] = ["Varios", "Varias"],
    ["Lots of"] = ["Muchos", "Muchas"], ["A plethora of"] = ["Una plétora de", "Una plétora de"]
};
// _nombre: that of the faction as Reforged gives it. _singular: null if it is a
// house or a city. _color colors a fragment. Returns null if something is
// missing.
R.guarnicionDesconocida <- function (_nombre, _singular, _num, _color) {
    local uno = _num == null;
    if (!uno && !(_num in R.Cantidades)) return null;
    if (_singular == null)
        return _color(uno ? "Un enemigo desconocido" : R.Cantidades[_num][0] + " enemigos desconocidos") + " de " + ::Rosetta.translate(_nombre);
    local clave = uno ? _singular : _nombre, tropa, fem = false;
    if (clave in R.TropasIguales) tropa = R.TropasIguales[clave][uno ? 0 : 1];
    else if (clave in R.Tropas) { tropa = R.Tropas[clave][0]; fem = R.Tropas[clave][1]; }
    else return null;
    local cuantos = uno ? (fem ? "Una" : "Un") : R.Cantidades[_num][fem ? 1 : 0];
    return _color(cuantos) + " " + tropa + " " + _color("desconocid" + (fem ? "a" : "o") + (uno ? "" : "s"));
};
mod.hook("scripts/entity/world/location", function (q) {
    if (q.contains("RF_getUnknownGarrisonText"))
    q.RF_getUnknownGarrisonText = @(__original) function (_faction, _unrevealedUnitCount, _useHTML = false) {
        local color = _useHTML ? @(_s) format("<span style=\"color:%s\">%s</span>", ::Const.UI.Color.NegativeValue, _s)
                               : @(_s) ::MSU.Text.colorNegative(_s);
        local ret = R.guarnicionDesconocida(_faction.RF_getScoutingName(), _faction.RF_getScoutingNameSingular(),
            _unrevealedUnitCount <= 1 ? null : ::Reforged.Text.getEngageEnemyNumber(_unrevealedUnitCount), color);
        return ret != null ? ret : __original(_faction, _unrevealedUnitCount, _useHTML);
    };
    // The row of the combat dialog. Reforged adds " and 2 other enemy types"
    // after it, which a corpus pattern covers.
    if (q.contains("RF_getCombatDialogUnknownRow"))
    q.RF_getCombatDialogUnknownRow = @(__original) function (_isScouted) {
        local ret = __original(_isScouted);
        if (ret != null) ret.Name = ::std.Str.replace(ret.Name, ">Unknown garrison<", ">Guarnición desconocida<");
        return ret;
    };
});
