// Los textos que el juego arma pegando trozos: los nombres de las piezas famosas,
// las cantidades de enemigos y, al final, la regla general de las sumas.
//
// Los nombres de las piezas famosas. El juego los pega en marcha a partir de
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
        ["hinchazón"] = 1, serpientes = 1, hexe = 1, hexen = 1, matriz = 1, matrices = 1, winselmutter = 1,
        rapidez = 1, gentes = 1, nariz = 1};
    local MASCULINAS = {rompearmaduras = 1, cometa = 1, hiendecabezas = 1, machacacabezas = 1,
        guardacabezas = 1, buscatripas = 1, lanzaescarchas = 1, lanzafuria = 1, acortadistancias = 1, rompepuertas = 1,
        salvavidas = 1, lanzarrocas = 1, trituracalaveras = 1, rompetormentas = 1, portaguerras = 1, guardacriptas = 1,
        matamoscas = 1, guardia = 1, guardias = 1, recluta = 1, reclutas = 1, cazarrecompensas = 1, profeta = 1, cabecilla = 1, cabecillas = 1,
        piratas = 1, caminazarzas = 1, escupespinas = 1, invocafieras = 1,
        hacha = 1, asta = 1};  // las dos últimas, por la a tónica: «El Hacha»
    local TERMINACIONES = ["a", "as", "ción", "sión", "dad", "tad", "tud", "ciones", "siones", "dades"];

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
    local esFemenino = function (_es) {
        local p = split(_es, " ")[0].tolower();
        if (p in FEMENINAS) return true;
        if (!(p in MASCULINAS || acaba(p, "ista") || acaba(p, "istas"))) foreach (t in TERMINACIONES) if (acaba(p, t)) return true;
        return false;
    }
    local articulo = function (_es, _plural) {
        local fem = esFemenino(_es);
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
            local n = p.len() > 1 && (p[0] & 0xFF) == 0xC3 ? 2 : 1;  // «éxtasis»: la tilde ocupa dos bytes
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
    // cuatro casos: el dueño de lista sin traducir («The Robber Baron», en partidas
    // de antes del pack), el que lleva artículo («de El Barón»), el nombre que
    // es igual en los dos idiomas («Zweihander»), con el que la regla no salta, y
    // «Helmet of the Wolf», que se lo quedaba la del lobo amaestrado («X the Wolf»).
    local conDuenio = function (_str, _strs) {
        local i = _str.len() > 80 ? null : _str.find("'s ");
        if (i == null) return null;
        local duenio = _str.slice(0, i), en = _str.slice(i + 3);
        local nombre = en in PROPIOS ? PROPIOS[en] : en in _strs && _strs[en] != "" ? _strs[en] : null;
        if (nombre == null) return null;
        nombre = mayusculas(nombre);
        if (duenio.find("The ") == 0 && duenio in _strs) duenio = _strs[duenio];
        if (duenio.find("El ") == 0) return nombre + " del " + duenio.slice(3);
        return duenio.find("La ") == 0 || nombre == en || en.find(" the ") != null ? nombre + " de " + duenio : null;
    }

    // Lo que se ve de un grupo de enemigos: una cantidad y el nombre en plural
    // («Some Ancient Honor Guards», «Pack of Direwolves»), o uno solo con su
    // artículo («An Alp»). El nombre tiene par; la cantidad concuerda con él, y
    // detrás de ella va en minúscula.
    local CANTIDADES = {
        ["A few"] = ["Unos pocos", "Unas pocas"], ["Some"] = ["Algunos", "Algunas"], ["Several"] = ["Unos cuantos", "Unas cuantas"],
        ["Many"] = ["Varios", "Varias"], ["Lots of"] = ["Muchos", "Muchas"], ["A plethora of"] = ["Una plétora de"],
        ["Pack of"] = ["Banda de"], ["Plethora of"] = ["Plétora de"], ["Hordes of"] = ["Hordas de"], ["Throng of"] = ["Tropel de"],
        ["Swarm of"] = ["Enjambre de"], ["Legion of"] = ["Legión de"], ["Myriad of"] = ["Miríada de"],
        ["A"] = ["Un", "Una"], ["An"] = ["Un", "Una"], ["a"] = ["un", "una"], ["an"] = ["un", "una"]
    };
    // Nombres que en inglés no cambian en plural: su par es el del singular.
    local PLURALES = {
        ["Orc Young"] = "orcos jóvenes", ["Militia"] = "milicianos", ["Irrlicht"] = "fuegos fatuos",
        ["Barbarian Chosen"] = "elegidos bárbaros", ["Indebted"] = "endeudados", ["Lorekeeper's Apparition"] = "apariciones del Cronista",
        ["Webknecht Eggs"] = "huevos de webknecht", ["Bandit Rabble"] = "miembros de la chusma bandida",
        ["Woodsfolk"] = "gentes del bosque", ["Free Company Infantry"] = "infantes de compañía libre",
        ["Armored Sighthound"] = "lebreles con armadura", ["Barbarian Runechosen"] = "elegidos rúnicos bárbaros",
        ["Nomad Blessed"] = "bendecidos nómadas", ["Ancient Praetorianus"] = "pretorianos ancestrales",
        ["Woodland Protector"] = "protectores del bosque"
    };
    local minuscula = function (_s) {
        if (_s.len() > 1 && (_s[0] & 0xFF) == 0xC3 && (_s[1] & 0xFF) < 0xA0) return _s.slice(0, 1) + ((_s[1] & 0xFF) + 0x20).tochar() + _s.slice(2);
        return _s.slice(0, 1).tolower() + _s.slice(1);
    }
    local cantidad = function (_str, _strs) {
        if (_str.len() > 60) return null;
        foreach (en, es in CANTIDADES) {
            local n = en.len() + 1;
            if (_str.len() <= n || _str.slice(0, n) != en + " ") continue;
            local nombre = _str.slice(n);
            local par = nombre in _strs ? _strs[nombre] : "";
            if (n > 3) {  // una cantidad, no un artículo
                if (nombre in PLURALES) par = PLURALES[nombre];
                else if (par == "") par = ::Rosetta.translate(nombre);
            }
            if (par == "" || par == nombre && !(nombre in _strs) || par.find("El ") == 0) continue;
            local fem = esFemenino(par), p = split(par, " ")[0].tolower(), cuanto = es[fem ? es.len() - 1 : 0];
            // «a Webknecht Eggs»: el nombre castellano es plural.
            if (n <= 3 && acaba(p, "s") && !acaba(p, "ss") && !(p in MASCULINAS)) cuanto = es[0] + (fem ? "as" : "os");
            return cuanto + " " + minuscula(par);
        }
        return null;
    }

    // El rótulo de una casilla con un cadáver: el artículo inglés va dentro del
    // nombre («A Wiederganger was slain here.») y el participio concuerda. Los
    // nombres sin par (los de tus hombres) quedan para el patrón del corpus.
    local cadaver = function (_str, _strs) {
        local cola = " was slain here.";
        if (!acaba(_str, cola)) return null;
        local nombre = _str.slice(0, _str.len() - cola.len()), es = cantidad(nombre, _strs);
        local fem = es != null && es.find("Una ") == 0;
        if (es == null) {
            es = nombre in _strs ? _strs[nombre] : "";
            if (es == "") return null;
            fem = esFemenino(es);
        }
        return es + " ha sido asesinad" + (fem ? "a" : "o") + " aquí.";
    }

    // MSU antepone a la descripción de una habilidad sus tipos de daño, cada uno
    // con su porcentaje si hay más de uno: «[color=...]Inflicts 50% Cutting, 50%
    // Blunt Damage [/color]\n\n» y la descripción, que ya suele venir traducida.
    local DANIOS = {Cutting = "cortante", Piercing = "perforante", Blunt = "contundente", Burning = "de fuego", Unknown = "de tipo desconocido"};
    local danio = function (_str, _strs) {
        local a = _str.find("]Inflicts "), b = _str.find(" Damage [/color]\n\n");
        if (a == null || b == null || b < a || _str.find("[color=") != 0 || _str.find("]") != a) return null;
        local tipos = [], desc = _str.slice(b + 18);
        foreach (t in split(_str.slice(a + 10, b), ",")) {
            t = strip(t);
            local i = t.find("% "), tipo = i == null ? t : t.slice(i + 2);
            if (!(tipo in DANIOS)) return null;
            tipos.push(DANIOS[tipo] + (i == null ? "" : " (" + t.slice(0, i) + "%)"));
        }
        local ret = _str.slice(0, a + 1) + "Inflige daño ";
        foreach (i, t in tipos) ret += (i == 0 ? "" : i == tipos.len() - 1 ? " y " : ", ") + t;
        return ret + "[/color]\n\n" + (desc in _strs && _strs[desc] != "" ? _strs[desc] : desc);
    }

    // Un texto que el juego arma pegando trozos: «texto + aviso», «{a | b | c}»
    // montado con tres variables, una lista con comas, una ficha de dieciséis
    // líneas, «+10%» en color delante de un nombre. Los trozos tienen par y la
    // suma no. Se lee de izquierda a derecha y en cada punto se toma el trozo más
    // largo con par; entre trozo y trozo solo puede haber signos, etiquetas y
    // cifras, que se copian. O salen todos o no se toca: mejor el inglés entero,
    // que la batería lo caza, que una mezcla.
    //
    // Donde empieza una línea, o detrás de la cifra en color que lleva delante,
    // vale también una regla, porque los avisos con cifras lo son, y lo mismo lo que va delante de un paréntesis final («Win 5
    // battles (3/5)», la ambición de la barra del mapa). Si hay una regla escrita
    // para el texto entero, manda ella.
    local CORTE = regexp(@"\[img\][^\[]*\[/img\]|\[[^\]]*\]|</?[a-z][^>]*>|[{}\n]| ?\| |[.!?:,;] |[.!?][A-Z]| \(|\)");
    // Una regla para el texto entero manda si dice algo y lo que captura es un dato
    // (un nombre, una cifra) y no más trozos: «<nombre> (Rage)» sí; «House <x:str>»
    // con el lema de la casa dentro del hueco, no; «<nombre> (<tipo>)», tampoco.
    // Si el patrón tiene alguna palabra fuera de etiquetas y capturas. A mano y no
    // con una expresión regular: las de Squirrel leen más allá del final cuando el
    // texto acaba en «[», como los trozos de regla, y fallan de vez en cuando.
    local dice = function (_en) {
        local nivel = 0, letras = 0;
        foreach (c in _en) {
            if (c == '[' || c == '<') nivel++;
            else if (c == ']' || c == '>') nivel--;
            local letra = nivel == 0 && (c >= 'a' && c <= 'z' || c >= 'A' && c <= 'Z');
            letras = letra ? letras + 1 : 0;
            if (letras == 2) return true;
        }
        return false;
    }
    local tieneRegla = function (_str) {
        local reglas = ::Rosetta.maps.es.rules, claves;
        if ("_iterKeys" in ::Rosetta) claves = ::Rosetta._iterKeys(_str);
        else { claves = ::Rosetta._words(_str); claves.push(""); }  // desde la 0.7.0
        foreach (clave in claves) {
            if (!(clave in reglas)) continue;
            foreach (r in reglas[clave]) {
                if (r == ::BattleBrothersEs.ReglaPropia) continue;
                local m = ::Rosetta.matchParts(_str, r.parts);
                if (!m || !dice(r.en)) continue;
                local dato = true;
                if (r.en.find("\n") == null)
                    foreach (c in m) if (CORTE.search(::Rosetta._stripTags(c), 0) != null) dato = false;
                if (dato) return true;
            }
        }
        return false;
    }
    // Lo que devuelve una regla golosa puede llevar inglés en la captura: quedan
    // seguidas dos palabras en minúscula que ya iban seguidas en el original.
    local aMedias = function (_en, _es) {
        local previa = null;
        foreach (p in split(_es, " ")) {
            local comun = p.len() > 1;
            foreach (c in p) if (c < 'a' || c > 'z') { comun = false; break; }
            if (comun && previa != null && _en.find(previa + " " + p) != null) return true;
            previa = comun ? p : null;
        }
        return false;
    }
    local dentro = false;  // traduciendo ya un trozo: las reglas golosas vuelven a entrar aquí con colas del texto
    local suma = function (_str, _strs) {
        // Los puntos donde puede acabar un trozo y, por cada separador, dónde acaba él.
        local n = _str.len(), fines = [], salto = {}, m, i = 0;
        while (i < n && (m = CORTE.search(_str, i)) != null) {
            local a = m.begin, b = m.end, dos = _str[a] == ' ' || b - a == 2 && _str[a] != '|';
            fines.push(a);
            if (dos) fines.push(a + 1);  // el punto, o el espacio de « | », es del trozo o del separador
            if (dos && _str[a] != ' ' && _str[a + 1] != ' ') { i = a + 1; continue; }  // «...it.While...», pegados sin espacio
            salto[a] <- b;
            if (dos) salto[a + 1] <- b;
            fines.push(b);
            i = b;
        }
        if (fines.len() == 0) return null;
        fines.push(n);
        // inicio: de la línea solo se han copiado etiquetas y cifras. Una línea
        // acaba en \n o en <br>, que el hospital de Legends escribe </br>.
        local lineas = _str.find("\n") != null || _str.find("br>") != null, inicio = true, ret = "", trozos = 0;
        local finDeLinea = function (_i) {
            local ret = null;
            foreach (s in ["\n", "<br>", "</br>"]) {
                local j = _str.find(s, _i);
                if (j != null && (ret == null || j < ret)) ret = j;
            }
            return ret;
        }
        local parte = function (_t) {  // null si se queda igual
            local es, fallo = null;
            dentro = true;
            try { es = ::Rosetta.translate(_t); } catch (e) { fallo = e; }
            dentro = false;
            if (fallo != null) throw fallo;
            return (es != _t || _t in _strs) && !aMedias(_t, es) ? es : null;
        }
        i = 0;
        while (i < n) {
            local fin = null;
            if (i > 0 && _str[i - 1] == '\n' || i > 3 && _str.slice(i - 3, i) == "br>") inicio = true;
            for (local k = fines.len() - 1; k >= 0 && fines[k] > i; k--) {
                local t = _str.slice(i, fines[k]);
                local es = t in _strs ? _strs[t] : "";
                if (es == "" && t in IGUALES) es = t;
                if (es == "") continue;
                ret += es;
                fin = fines[k];
                trozos++;
                inicio = false;
                break;
            }
            if (fin == null && inicio && !dentro && (lineas || i > 0) && _str[i] != '\n') {
                local j = finDeLinea(i), t = _str.slice(i, j == null ? n : j), es = t == "" ? null : parte(t);
                if (es == null && j != null && _str[j] == '\n') { es = parte(t + "\n"); if (es != null) t += "\n"; }
                while (es == null && t.len() > 0 && (t[t.len() - 1] == ']' || t[t.len() - 1] == '>') && _str[i] != '[' && _str[i] != '<') {  // «"lema"[/i]», «...</div>»
                    local c = null, abre = t[t.len() - 1] == ']' ? "[/" : "</";
                    for (local k = t.find(abre); k != null; k = t.find(abre, k + 1)) c = k;
                    if (c == null || c == 0) break;
                    t = t.slice(0, c);
                    es = parte(t);
                }
                if (es != null) { ret += es; fin = i + t.len(); trozos++; inicio = false; }
            }
            if (fin == null && i in salto) { ret += _str.slice(i, salto[i]); fin = salto[i]; }
            if (fin == null && _str[i] == ' ') { ret += " "; fin = i + 1; }
            if (fin == null) {
                local k = 0;
                while (fines[k] <= i) k++;
                local t = _str.slice(i, fines[k]);
                if (!::Rosetta._isInteresting(t)) { ret += t; fin = fines[k]; }
            }
            if (fin == null && i == 0 && !dentro && _str[n - 1] == ')') {
                local j = _str.find(" ("), es = j == null ? null : parte(_str.slice(0, j));
                if (es != null) { ret += es; fin = j; trozos++; }
            }
            if (fin == null) return null;
            i = fin;
        }
        return trozos > 0 && !tieneRegla(_str) ? ret : null;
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
        if (ret == null) ret = conDuenio(_str, strs);
        if (ret == null) ret = cantidad(_str, strs);
        if (ret == null) ret = cadaver(_str, strs);
        if (ret == null) ret = danio(_str, strs);
        return ret != null ? ret : suma(_str, strs);
    }

    // Todo eso entra en Rosetta como una regla más, con su propia función
    // («use»), y ordenaReglas la pone la primera. El tipo de captura «bbes» solo
    // casa si hay traducción: si la regla casara siempre y devolviera null,
    // Rosetta anotaría un fallo en el log por cada texto. Se recuerda el último
    // texto porque la regla se prueba una vez por cada palabra suya.
    local texto = null, ultimo = null;
    // MSU colorea la cifra según suba o baje, y la que no hace ni lo uno ni lo
    // otro la deja sin color: «Modifier: 0», «100% damage». Las capturas de cifra
    // con etiqueta aceptan también esas dos peladas, y solo esas: para cualquier
    // otra cifra sin color hay patrones propios.
    local NEUTRAS = {["0"] = 1, ["+0"] = 1, ["0%"] = 1, ["+0%"] = 1, ["100%"] = 1};
    local conColorONo = @(_etiqueta, _cifra) {
        function search( _str, _pos ) {
            local m = _etiqueta.search(_str, _pos);
            if (m != null && m.begin == _pos) return m;
            local c = _pos < _str.len() ? _str[_pos] : 0;
            local n = c == '0' || c == '1' || c == '+' ? _cifra.search(_str, _pos) : null;
            return n != null && n.begin == _pos && _str.slice(n.begin, n.end) in NEUTRAS ? n : m;
        }
    };
    if ("Rosetta" in getroottable() && "subRes" in ::Rosetta) {
        local tipos = ::Rosetta.subRes;
        // Lo que parece entero en el código sale a veces con decimales: «45.47%»
        // de lo reparado, «69.12%» de la Fatiga. Las capturas de entero los aceptan.
        tipos.int = regexp(@"[+\-]?\d+(?:\.\d+)?");
        tipos.int_tag = regexp(@"\[[^\]]+\][+\-]?\d+(?:\.\d+)?\[/[^\]]+\]");
        tipos.int_tag = conColorONo(tipos.int_tag, tipos.int);
        tipos.val_tag = conColorONo(tipos.val_tag, tipos.val);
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
            use = @(_str, _matches) ultimo,
            // Lo que Rosetta 0.7.0 apunta en cada regla: su trozo literal más largo
            // y cuánto texto propio tiene, que es el orden en que las prueba.
            lit = null, own = 0x7FFFFFFF
        };
        // Y antes de probar una captura mira su primer carácter.
        if ("_mayStart" in ::Rosetta) {
            local puede = ::Rosetta._mayStart;
            ::Rosetta._mayStart = @(_sub, _char) _sub == "bbes"
                || (_sub == "int_tag" || _sub == "val_tag") && (_char == '0' || _char == '1' || _char == '+')
                || puede.call(this, _sub, _char);
        }
    }
    // El nombre de una ventaja, con el par por id de su habilidad si lo tiene: en
    // el árbol «The Guardian» salía «la Guardiana», que es un título de personaje.
    ::BattleBrothersEs.nombreVentaja <- function (_ventaja, _en) {
        return ::Rosetta.translate(_en, "Script" in _ventaja ? _ventaja.Script + ".Name" : null);
    }
    if ("Rosetta" in getroottable() && "translatePerk" in ::Rosetta) {
        local ventaja = ::Rosetta.translatePerk;
        ::Rosetta.translatePerk = function (_perk) {
            local en = _perk == null || _perk in this.perksCache ? null : _perk.Name;
            local ret = ventaja.call(this, _perk);
            if (en != null) ret.Name = ::BattleBrothersEs.nombreVentaja(ret, en);
            return ret;
        };
    }
    // Una línea de tooltip puede llevar otras dentro (children), y Rosetta solo
    // traduce las de arriba. Sus enganches piden translateTooltip a la tabla en
    // cada llamada, así que basta con cambiarla aquí.
    if ("Rosetta" in getroottable() && "translateTooltip" in ::Rosetta) {
        local deArriba = ::Rosetta.translateTooltip;
        ::Rosetta.translateTooltip = function (_tooltip) {
            local ret = deArriba.call(this, _tooltip);
            if (ret == null) return ret;
            foreach (i, linea in ret) {
                if (typeof linea != "table" || !("children" in linea) || typeof linea.children != "array") continue;
                ret[i] = clone linea;
                ret[i].children = this.translateTooltip(linea.children);
            }
            return ret;
        };
    }
})();
