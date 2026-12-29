// Los nombres de las piezas famosas (y, abajo, el texto de las ambiciones, que
// también llega pegado de dos trozos). El juego los pega en marcha a partir de
// dos listas («Lethal» + «Crescent», «Axe» + «of the North») y los guarda así en
// la partida, de modo que ningún par los casa enteros. Las dos mitades están en
// el corpus; aquí se juntan en el orden castellano al mostrarlas, y por eso
// valen también para las piezas de partidas empezadas.
//
// Los modificadores del corpus no varían de género a propósito («de gloria»,
// «letal»). Los de una palabra se ponen en plural con los nombres plurales
// («Púas letales»). Los nombres con dueño («Sir Roderick's Blade») los hace casi
// siempre la regla general del corpus.
//
// Son nombres propios, así que van con mayúsculas («Creciente Letal»), como los
// de las piezas únicas («Semblante de Acero»), y con artículo cuando es una
// palabra sola («La Limosna»). Lo que depende de saber que el texto es de una
// pieza lo pone nombrePropio, desde el getName de los objetos.
if (!("BattleBrothersEs" in getroottable())) ::BattleBrothersEs <- {};
(function () {
    // Las listas de config/item_names.nut y lo que les añade Legends.
    local MODIFICADORES = {};
    foreach (m in [
        "The", "Deadly", "Well-crafted", "Masterwork", "Well-balanced", "Honed", "Grim", "Sellswords's", "Famed",
        "Trusty", "Champion's", "Battle-forged", "Northern", "Raider's", "Unsung Hero's", "Glorious", "Ravenous",
        "Bitter", "Infamous", "Marvellous", "Oversized", "Bloody", "Cruel", "Mortal", "Murderous", "Malignant",
        "Savage", "Violent", "Lethal", "Ominous", "Gruesome", "Grisly", "Magnificent", "Exquisite", "Sturdy", "Firm",
        "Unbreakable", "Hardened", "Stalwart", "Insurmountable", "Hulking", "Stout", "Solid", "Unyielding",
        "Shatterproof", "Unshakeable", "Incorruptible", "Callous", "Unbending", "Colossal", "Captain's", "Veteran's",
        "Master-forged", "Iron Guard's", "Mercenary's", "Bleak Wolf's", "Heritage", "Battle-hardened", "Sellsword's",
        "Imperishable", "Rugged", "Unruly", "Distinguished", "Illustrious", "Dignified", "Venerable", "Esteemed",
        "Revered", "Cherished", "Masterstroke", "Monumental", "Stern", "Forefather's", "Conqueror's", "Chieftain's",
        "Warlord's", "Ancestors'", "Fire Bringer's", "Despoiler's", "Blood-drenched", "Reaver's", "Frozen",
        "Chilling", "Tribal", "Barbarian", "Bloodied", "Chosen", "Razor-sharp", "Quick", "Pointy", "Stinging",
        "Barbed", "Spiky", "Sly", "Backstabbing", "Assassin's", "Perfidious", "Sticky", "Vile", "Malicious",
        "Ancient", "Time-honored", "Antique", "Immemorial", "Dead Lord's", "Long lost", "Forgotten", "Old",
        "Cold-forged", "Dire", "Archaic", "Relic", "Buried", "Precursor's", "Forebearer's", "Battle-scarred",
        "Curio", "Remnant", "Keepsake", "Empire's", "Legion's", "Southern", "Nomad's", "Manhunter's", "Gladiator's",
        "Gilded", "Desert", "True", "Vizier's", "of the North", "of Old", "of Rage", "of Slaughter", "of Carnage",
        "of the Gods", "of Defiance", "of Heroes", "of the South", "of the Gilder", "of the Desert", "of the Sands",
        "of the Rising Sun", "of the Morning", "of the Oasis", "of the Stars", "of the Moon", "of Splendor",
        "of Magnificence", "of Cleansing Fire", "of Divine Will", "of Splendour", "of the Serpent", "of the Lion",
        "of the Bear", "of the Eagle"
    ]) MODIFICADORES[m] <- true;

    // Estos cuatro no pueden tener par suelto: son también nombres de pila o rangos.
    local PROPIOS = {["Grim"] = "de mal gesto", ["Violent"] = "de furia", ["Cord"] = "Cuerda", ["Noble"] = "Noble"};

    // El artículo de «The X» sale de la terminación; estas palabras no la siguen.
    local FEMENINAS = {piel = 1, mano = 1, luz = 1, falange = 1, hoz = 1, serpiente = 1, muerte = 1, pielsierpe = 1, fe = 1, cumbre = 1,
        ["hinchazón"] = 1};
    local MASCULINAS = {rompearmaduras = 1, oportunista = 1, cometa = 1, hiendecabezas = 1, machacacabezas = 1,
        guardacabezas = 1, buscatripas = 1, lanzaescarchas = 1, lanzafuria = 1, acortadistancias = 1, rompepuertas = 1,
        salvavidas = 1, lanzarrocas = 1, trituracalaveras = 1, rompetormentas = 1, portaguerras = 1, guardacriptas = 1,
        matamoscas = 1,
        hacha = 1, asta = 1};  // las dos últimas, por la a tónica: «El Hacha»
    local TERMINACIONES = ["a", "as", "ción", "sión", "dad", "tad", "tud"];

    local acaba = @(s, fin) s.len() >= fin.len() && s.slice(s.len() - fin.len()) == fin;

    // El nombre inglés es plural: «Spikes», «Colossal Fists of X», pero no «Harness» ni «Rod of Prophets».
    // Y el castellano también: «Alms» es «Limosna».
    local SINGULARES = {["Gambus"] = 1, ["Triturus"] = 1, ["Madman's Unitatis"] = 1};
    local esPlural = function (_en, _es) {
        local de = _en.find(" of ");
        if (de != null) _en = _en.slice(0, de);
        if (_en == "Pillager Gaze") return true;  // «Ojos del saqueador»
        return acaba(split(_es, " ")[0], "s") && acaba(_en, "s") && !acaba(_en, "ss") && !acaba(_en, "'s") && !(_en in SINGULARES);
    }
    local articulo = function (_es, _plural) {
        local p = split(_es, " ")[0].tolower(), fem = p in FEMENINAS;
        if (!fem && !(p in MASCULINAS)) foreach (t in TERMINACIONES) if (acaba(p, t)) { fem = true; break; }
        return _plural ? (fem ? "Las " : "Los ") : (fem ? "La " : "El ");
    }
    local enPlural = function (_mod) {
        if (_mod.find(" ") != null) return _mod;
        if (acaba(_mod, "z")) return _mod.slice(0, -1) + "ces";
        return _mod + (acaba(_mod, "e") || acaba(_mod, "a") || acaba(_mod, "o") ? "s" : "es");
    }

    // Mayúscula en todo menos las partículas, también las de los apellidos.
    local PARTICULAS = {};
    foreach (p in split("de del la las el los lo y e o u a al en con sin por para que un una von van der den zu ibn bin d'", " ")) PARTICULAS[p] <- 1;
    local mayusculas = function (_es) {
        local ret = "", primera = true;
        foreach (p in split(_es, " ")) {
            local n = p.len() > 1 && p[0] == 0xC3 ? 2 : 1;  // «éxtasis»: la tilde ocupa dos bytes
            if (primera || !(p in PARTICULAS)) {
                if (n == 2 && (p[1] & 0xFF) >= 0xA0) p = p.slice(0, 1) + ((p[1] & 0xFF) - 0x20).tochar() + p.slice(2);
                else if (n == 1) p = p.slice(0, 1).toupper() + p.slice(1);
            }
            ret += (primera ? "" : " ") + p;
            primera = false;
        }
        return ret;
    }
    // Palabras que se escriben igual en los dos idiomas y son castellanas: llevan
    // artículo, al revés que «Zweihander» o «Claymore».
    local IGUALES = {Honor = 1, Protector = 1, Balista = 1, Candor = 1, Halo = 1, Noble = 1, Berserker = 1};
    // _visto es lo que da getName; _en, el nombre guardado; _lista, la suya de
    // nombres. El enganche corre en cada clase de la herencia, así que lo que
    // sale de aquí vuelve a entrar y tiene que quedarse igual.
    ::BattleBrothersEs.nombrePropio <- function (_visto, _en, _lista) {
        if (typeof _visto != "string" || _visto == "") return _visto;
        local es = _visto == _en ? ::Rosetta._(_visto) : _visto;
        local solo = (es != _en || es in IGUALES) && es.find(" ") == null && _lista.find(_en) != null;
        es = mayusculas(es);
        return solo ? articulo(es, esPlural(_en, es)) + es : es;
    }
    ::BattleBrothersEs.enganchaPieza <- function (q) {
        q.getName = @(__original) function () {
            return ::BattleBrothersEs.nombrePropio(__original(), this.m.Name, this.m.NameList);
        }
    }

    // El nombre en castellano, o null si _str no es una pieza. Se mira antes que
    // las reglas porque las generales se lo quedaban a medias («Rana arborícola
    // de Bleak Wolf», «Vieja Crescent»).
    ::BattleBrothersEs.nombrePieza <- function (_str, _strs) {
        if (_str.len() > 60 || _str.len() < 6) return null;
        local par = @(s) s in PROPIOS ? PROPIOS[s] : s in _strs && _strs[s] != "" ? _strs[s] : null;
        for (local i = _str.find(" "); i != null; i = _str.find(" ", i + 1)) {
            local a = _str.slice(0, i), b = _str.slice(i + 1), delante = a in MODIFICADORES;
            if (!delante && !(b in MODIFICADORES)) continue;
            local en = delante ? b : a, mod = delante ? a : b, nombre = par(en);
            if (nombre == null) continue;
            local plural = esPlural(en, nombre);
            if (mod == "The") return mayusculas(articulo(nombre, plural) + nombre);
            local es = par(mod);
            if (es == null) continue;
            // «Inquebrantable» comparte par con un rótulo y viene en mayúscula.
            es = es.slice(0, 1).tolower() + es.slice(1);
            return mayusculas(nombre + " " + (plural ? enPlural(es) : es));
        }
        return null;
    }

    // El dueño lo pone la regla «<bowyer:str>'s <name:str>» del corpus, menos en
    // tres casos: el dueño de lista sin traducir («The Robber Baron», en partidas
    // de antes del pack), el que lleva artículo («de El Barón») y el nombre que
    // es igual en los dos idiomas («Zweihander»), con el que la regla no salta.
    local conDuenio = function (_str, _strs) {
        local i = _str.len() > 80 ? null : _str.find("'s ");
        if (i == null) return null;
        local duenio = _str.slice(0, i), en = _str.slice(i + 3);
        local nombre = en in PROPIOS ? PROPIOS[en] : en in _strs && _strs[en] != "" ? _strs[en] : null;
        if (nombre == null) return null;
        nombre = mayusculas(nombre);
        if (duenio.find("The ") == 0 && duenio in _strs) duenio = _strs[duenio];
        if (duenio.find("El ") == 0) return nombre + " del " + duenio.slice(3);
        return duenio.find("La ") == 0 || nombre == en ? nombre + " de " + duenio : null;
    }

    // La ambición de la barra del mapa es un texto con par y, a veces, un
    // paréntesis que cuenta o califica: «Destroy locations controlled by orcs
    // (0/4)», «End the war between noble houses (Almost Over)». Va cada parte por
    // su lado; entero lo cogía la regla de los contratos «Destroy <x:str>».
    ::BattleBrothersEs.ambicion <- function (_text) {
        local _ = ::Rosetta._, i = typeof _text == "string" ? _text.find(" (") : null;
        if (i == null || !acaba(_text, ")")) return _(_text);
        local en = _text.slice(0, i), es = _(en), estado = _text.slice(i + 2, -1);
        return es == en ? _(_text) : es + " (" + _(estado) + ")";
    }

    // Una cadena @"..." de varias líneas conserva los finales de línea del
    // fichero. El zip de Sellswords los trae de Windows (\r\n) y el corpus los
    // tiene de Unix, así que ninguna de sus descripciones de ventajas casaba: se
    // quita el \r y se vuelve a traducir, venga del mod que venga.
    local traduce = function (_str) {
        // Lo que el pack monta ya en castellano no se toca (ver translate(), en el preload).
        if ("Hechos" in ::BattleBrothersEs && _str in ::BattleBrothersEs.Hechos) return _str;
        if (_str.find("\r") != null) {
            local limpio = "";
            foreach (trozo in split(_str, "\r")) limpio += trozo;
            return ::Rosetta.translate(limpio);
        }
        // La línea de grupos de ventajas de Legends, que define legends.nut.
        local linea = "grupos" in ::BattleBrothersEs ? ::BattleBrothersEs.grupos(_str) : null;
        if (linea != null) return linea;
        local strs = ::Rosetta.maps.es.strs;
        local ret = ::BattleBrothersEs.nombrePieza(_str, strs);
        return ret != null ? ret : conDuenio(_str, strs);
    }

    // Todo eso entra en Rosetta como una regla más, con su propia función
    // («use»), y ordenaReglas la pone la primera. El tipo de captura «bbes» solo
    // casa si hay traducción: si la regla casara siempre y devolviera null,
    // Rosetta anotaría un fallo en el log por cada texto. Se recuerda el último
    // texto porque la regla se prueba una vez por cada palabra suya.
    local texto = null, ultimo = null;
    if ("Rosetta" in getroottable() && "subRes" in ::Rosetta) {
        ::Rosetta.subRes.bbes <- {
            function search( _str, _pos ) {
                if (_pos != 0 || _str.len() == 0) return null;
                if (_str != texto) {
                    local ret = traduce(_str);  // puede volver a entrar aquí con otro texto
                    texto = _str;
                    ultimo = ret;
                }
                return ultimo == null ? null : {begin = 0, end = _str.len()};
            }
        };
        ::BattleBrothersEs.ReglaPropia <- {
            modId = "mod_battle_brothers_es", mode = "pattern", en = "<todo:bbes>",
            parts = [{name = "todo", sub = "bbes"}],
            use = @(_str, _matches) ultimo
        };
    }
})();
