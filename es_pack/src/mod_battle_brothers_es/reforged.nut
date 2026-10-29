// Enganche con Reforged. Lo incluye el preload desde su cola, solo si Reforged
// está y después de él. El corpus de Reforged se carga antes, en otra cola
// anterior a Reforged, porque Reforged compone sus descripciones al cargar.
local mod = ::Hooks.getMod("mod_battle_brothers_es");
local _ = @(s) ::Rosetta.translate(s);

// "Reach Advantage" es en el juego base el nombre de una ventaja, que
// base_es.nut traduce «Ventaja del alcance». Reforged no la da a nadie (se la
// quita hasta al verdugo) y usa esas mismas palabras para un concepto de su
// mecánica de envergadura, con su propia descripción emergente. Con Reforged
// cargado, la cadena suelta es el concepto. Rosetta guarda los pares sin
// patrón en strs, por su `en`, y el último que se carga manda.
::Rosetta.maps.es.strs["Reach Advantage"] <- "Superioridad de envergadura";

// Lo que se compone aquí en castellano. Funciones puras, para que la sonda
// (sq_probe_reforged.nut) las pruebe sin el juego.
if (!("BattleBrothersEs" in getroottable())) ::BattleBrothersEs <- {};
::BattleBrothersEs.Reforged <- {
    // Un entero en palabras, como ::Reforged.Text.getNumberAsText pero en
    // castellano: centenas irregulares, «mil», «un millón» y «dos millones».
    // Con _apocope, «uno» final pasa a «un» y «veintiuno» a «veintiún», que es
    // como va delante de un sustantivo masculino («veintiún días»).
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
        // De 1 a 999.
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

    // ::Reforged.Text.getDaysAndHalf en castellano, a partir de los días ya
    // redondeados a la media jornada.
    function diasYMedio( _dias ) {
        if (_dias <= 1.0) return "un día";
        if (_dias == _dias.tointeger()) return _dias.tointeger() + " días";
        if (_dias.tointeger() == 1) return "un día y medio";
        return this.numero(_dias.tointeger(), true) + " días y medio";
    }

    // «Offered by %s%s%s» de RF_getOfferedByText. Las piezas llegan ya con su
    // enlace; null cuando la pieza no va.
    function ofrecidoPor( _personaje, _faccion, _hogar, _enAlgunSitio ) {
        return "Lo ofrece " + (_personaje == null ? "alguien" : _personaje)
            + (_faccion == null ? "" : " de " + _faccion)
            + (_enAlgunSitio ? " en algún lugar" : (_hogar == null ? "" : " en " + _hogar));
    }

    // «Around the <terreno> region of <nombre>»: el terreno solo si su
    // traducción es un nombre («Estepa»); la del desierto es «del Desierto».
    function region( _alrededor, _terreno, _nombre ) {
        local t = _(_terreno);
        local nombre = (_alrededor ? "Alrededor" : "alrededor") + " de la región de " + _(_nombre);
        return t.len() > 0 && t.slice(0, 1) != t.slice(0, 1).tolower() ? nombre + " (" + t + ")" : nombre;
    }

    // « about %s %s of »: a unos <días> al <dirección> de.
    function aDistancia( _dias, _direccion ) {
        return " a unos " + _dias + " al " + _(_direccion) + " de ";
    }

    // «To » + la frase de origen genérica (entrega y escolta de caravana): la
    // frase ya sale en castellano y solo queda el «To » de delante.
    function hasta( _texto ) {
        return _texto.len() >= 3 && _texto.slice(0, 3) == "To " ? "Hasta " + _texto.slice(3) : _texto;
    }
};
local R = ::BattleBrothersEs.Reforged;

// Los números y los días que Reforged escribe en palabras entran como variable
// en textos ya traducidos (los plazos de los contratos de entrega y escolta) o
// como captura de un patrón; aquí salen ya en castellano.
::Reforged.Text.getNumberAsText = function ( _number ) {
    return R.numero(_number);
};
::Reforged.Text.getDaysAndHalf = function ( _seconds ) {
    local dobles = ::Math.round(2.0 * (_seconds.tofloat() / ::World.getTime().SecondsPerDay));
    return R.diasYMedio(dobles / 2.0);
};

// Las dos frases que Reforged añade al tooltip de cada contrato, montadas a
// trozos: Rosetta ve la frase entera, que no tiene par. Se rehacen con la misma
// lógica que las de Reforged 0.9.3 (hooks/contracts/contract.nut) y las piezas
// en castellano. Los contratos que redefinen RF_getOriginText con su propio
// format() (batalla decisiva, asalto a caravana, arrasar, asedio, descubrir
// lugar, restaurar, corso) los traducen patrones del corpus; entrega y
// escolta, que anteponen «To » a esta, van en el enganche de más abajo.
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

// Entrega y escolta de caravana devuelven "To " + la frase genérica de arriba,
// ya en castellano. Un patrón «To <x:str>» no vale: «to» es palabra vacía
// para Rosetta y la regla se probaría contra cualquier frase que empiece así.
foreach (ruta in ["scripts/contracts/contracts/deliver_item_contract", "scripts/contracts/contracts/escort_caravan_contract"])
mod.hook(ruta, function (q) {
    if (q.contains("RF_getOriginText"))
    q.RF_getOriginText = @(__original) function () {
        return R.hasta(__original());
    };
});
