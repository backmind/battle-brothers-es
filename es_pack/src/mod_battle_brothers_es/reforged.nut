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

// La ventana del objeto equipado, la que se compara con Mayús, la pide el JS a
// una conexión propia de Reforged que no pasa por los tooltips que engancha
// Rosetta. El preload llama aquí cuando Reforged ya la ha creado.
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

// El evento de la bruja del base gana el espejo mágico: Reforged mete un
// párrafo al final de una pantalla, que traduce la regla de las sumas
// (piezas.nut), y otro dentro de otra, detrás de la imagen. Ese parte en dos el
// par del base, así que se registra el del texto entero, si están los trozos.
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
// «Desnudo» enumera los trasfondos a los que no afecta con el nombre en crudo,
// y el literal de «Barbarian» es el prefijo de pieza famosa («de bárbaros»): se
// pide por el id del trasfondo.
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

// Lo que se ignora de una guarnición: «An unknown Brigand», «Many unknown
// Beasts» o «Many unknown units of House X», con la primera parte en color.
// En castellano el adjetivo va detrás y concuerda, así que se monta aquí. Las
// claves son los nombres de Reforged.Config.Scouting.FactionInfo y las
// cantidades del juego (Const.Strings.EngageEnemyNumbers); con cualquier otra
// se deja el texto de Reforged.
R.Tropas <- {
    ["Brigand"] = ["bandido", false], ["Brigands"] = ["bandidos", false],
    ["Barbarian"] = ["bárbaro", false], ["Barbarians"] = ["bárbaros", false],
    ["Nomad"] = ["nómada", false], ["Nomads"] = ["nómadas", false],
    ["Orc"] = ["orco", false], ["Orcs"] = ["orcos", false],
    ["Goblin"] = ["goblin", false], ["Goblins"] = ["goblins", false],
    ["Beast"] = ["bestia", true], ["Beasts"] = ["bestias", true]
};
// Los que se escriben igual en singular y en plural.
R.TropasIguales <- {
    ["Ancient Dead"] = ["muerto ancestral", "muertos ancestrales"],
    ["Undead"] = ["no muerto", "no muertos"],
    ["Barrowkin"] = ["Barrowkin", "Barrowkin"]
};
R.Cantidades <- {
    ["A few"] = ["Unos pocos", "Unas pocas"], ["Some"] = ["Algunos", "Algunas"], ["Many"] = ["Varios", "Varias"],
    ["Lots of"] = ["Muchos", "Muchas"], ["A plethora of"] = ["Una plétora de", "Una plétora de"]
};
// _nombre: el de la facción tal como lo da Reforged; _singular: null si es una
// casa o una ciudad. _color pinta un trozo. Devuelve null si falta algo.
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
    // La fila del diálogo de combate; Reforged le suma detrás « and 2 other
    // enemy types», que cubre un patrón del corpus.
    if (q.contains("RF_getCombatDialogUnknownRow"))
    q.RF_getCombatDialogUnknownRow = @(__original) function (_isScouted) {
        local ret = __original(_isScouted);
        if (ret != null) ret.Name = ::std.Str.replace(ret.Name, ">Unknown garrison<", ">Guarnición desconocida<");
        return ret;
    };
});
