// The texts that the game builds by joining fragments: the names of famed items, the enemy quantities and,
// at the end, the general rule for concatenations.
//
// The names of famed items. The game joins them on the fly from two lists ("Lethal" + "Crescent", "Axe" +
// "of the North") and saves them like that in the campaign, so no pair matches them whole. The two halves
// are in the corpus. Here they are joined in Spanish order when shown, and that is why they also work for
// the items of campaigns already started.
//
// The modifiers in the corpus do not vary by gender on purpose ("de gloria", "letal"). The one-word ones
// are put in the plural with plural names ("Púas letales"). Names with an owner ("Sir Roderick's Blade")
// are almost always done by the general rule of the corpus.
//
// They are proper names, so they are capitalized ("Creciente Letal"), like those of the unique items
// ("Semblante de Acero"), and take an article when they are a single word ("La Limosna"). Whatever depends
// on knowing that the text belongs to an item is added by nombrePropio, from the getName of the items.
if (!("BattleBrothersEs" in getroottable())) ::BattleBrothersEs <- {};
(function () {
    // The lists of config/item_names.nut and what Legends adds to them.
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

    // These four cannot have a pair of their own: they are also first names or ranks.
    local PROPIOS = {["Grim"] = "de mal gesto", ["Violent"] = "de furia", ["Cord"] = "Cuerda", ["Noble"] = "Noble"};

    // The article of "The X" comes from the ending. These words do not follow it.
    local FEMENINAS = {piel = 1, mano = 1, luz = 1, falange = 1, hoz = 1, serpiente = 1, muerte = 1, pielsierpe = 1, fe = 1, cumbre = 1,
        ["hinchazón"] = 1, serpientes = 1, hexe = 1, hexen = 1, matriz = 1, matrices = 1, winselmutter = 1,
        rapidez = 1, gentes = 1, nariz = 1};
    local MASCULINAS = {rompearmaduras = 1, cometa = 1, hiendecabezas = 1, machacacabezas = 1,
        guardacabezas = 1, buscatripas = 1, lanzaescarchas = 1, lanzafuria = 1, acortadistancias = 1, rompepuertas = 1,
        salvavidas = 1, lanzarrocas = 1, trituracalaveras = 1, rompetormentas = 1, portaguerras = 1, guardacriptas = 1,
        matamoscas = 1, guardia = 1, guardias = 1, recluta = 1, reclutas = 1, cazarrecompensas = 1, profeta = 1, cabecilla = 1, cabecillas = 1,
        piratas = 1, caminazarzas = 1, escupespinas = 1, invocafieras = 1,
        hacha = 1, asta = 1};  // the last two, because of the stressed a: "El Hacha"
    local TERMINACIONES = ["a", "as", "ción", "sión", "dad", "tad", "tud", "ciones", "siones", "dades"];

    local acaba = @(s, fin) s.len() >= fin.len() && s.slice(s.len() - fin.len()) == fin;

    // The English name is plural: "Spikes", "Colossal Fists of X", but not "Harness" or "Rod of Prophets".
    // And so is the Spanish one: "Alms" is "Limosna" (singular).
    local SINGULARES = {["Gambus"] = 1, ["Triturus"] = 1, ["Madman's Unitatis"] = 1};
    local esPlural = function (_en, _es) {
        local de = _en.find(" of ");
        if (de != null) _en = _en.slice(0, de);
        if (_en == "Pillager Gaze") return true;  // "Ojos del saqueador" ("eyes of the pillager")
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

    // Capitals on everything except the particles, including those of surnames.
    local PARTICULAS = {};
    foreach (p in split("de del la las el los lo y e o u a al en con sin por para que un una von van der den zu ibn bin d'", " ")) PARTICULAS[p] <- 1;
    local mayusculas = function (_es) {
        local ret = "", primera = true;
        foreach (p in split(_es, " ")) {
            local n = p.len() > 1 && (p[0] & 0xFF) == 0xC3 ? 2 : 1;  // "éxtasis": the accented letter takes two bytes
            if (primera || !(p in PARTICULAS)) {
                if (n == 2 && (p[1] & 0xFF) >= 0xA0) p = p.slice(0, 1) + ((p[1] & 0xFF) - 0x20).tochar() + p.slice(2);
                else if (n == 1) p = p.slice(0, 1).toupper() + p.slice(1);
            }
            ret += (primera ? "" : " ") + p;
            primera = false;
        }
        return ret;
    }
    // Words that are written the same in both languages and are Spanish: they take an article, unlike
    // "Zweihander" or "Claymore".
    local IGUALES = {Honor = 1, Protector = 1, Balista = 1, Candor = 1, Halo = 1, Noble = 1, Berserker = 1};
    // _visto is what getName gives, _en is the saved name and _lista is its list of names. The hook runs
    // in each class of the inheritance, so what comes out of here goes in again and has to stay the same.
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

    // The name in Spanish, or null if _str is not an item. It is checked before the rules because the
    // general ones took it and left it half done ("Rana arborícola de Bleak Wolf", "Vieja Crescent").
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
            // "Inquebrantable" shares its pair with a label and comes capitalized.
            es = es.slice(0, 1).tolower() + es.slice(1);
            return mayusculas(nombre + " " + (plural ? enPlural(es) : es));
        }
        return null;
    }

    // The owner is handled by the "<bowyer:str>'s <name:str>" rule of the corpus, except in four cases:
    // the owner from a list that was not translated ("The Robber Baron", in campaigns from before the
    // pack), the one that has an article ("de El Barón"), the name that is the same in both languages
    // ("Zweihander"), with which the rule does not fire, and "Helmet of the Wolf", which was taken by the
    // rule of the tamed wolf ("X the Wolf").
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

    // What is seen of a group of enemies: a quantity and the name in the plural ("Some Ancient Honor
    // Guards", "Pack of Direwolves"), or a single one with its article ("An Alp"). The name has a pair.
    // The quantity agrees with it, and the name goes in lowercase after it.
    local CANTIDADES = {
        ["A few"] = ["Unos pocos", "Unas pocas"], ["Some"] = ["Algunos", "Algunas"], ["Several"] = ["Unos cuantos", "Unas cuantas"],
        ["Many"] = ["Varios", "Varias"], ["Lots of"] = ["Muchos", "Muchas"], ["A plethora of"] = ["Una plétora de"],
        ["Pack of"] = ["Banda de"], ["Plethora of"] = ["Plétora de"], ["Hordes of"] = ["Hordas de"], ["Throng of"] = ["Tropel de"],
        ["Swarm of"] = ["Enjambre de"], ["Legion of"] = ["Legión de"], ["Myriad of"] = ["Miríada de"],
        ["A"] = ["Un", "Una"], ["An"] = ["Un", "Una"], ["a"] = ["un", "una"], ["an"] = ["un", "una"]
    };
    // Names that do not change in the plural in English: their pair is the singular one.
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
            if (n > 3) {  // a quantity, not an article
                if (nombre in PLURALES) par = PLURALES[nombre];
                else if (par == "") par = ::Rosetta.translate(nombre);
            }
            if (par == "" || par == nombre && !(nombre in _strs) || par.find("El ") == 0) continue;
            local fem = esFemenino(par), p = split(par, " ")[0].tolower(), cuanto = es[fem ? es.len() - 1 : 0];
            // "a Webknecht Eggs": the Spanish name is plural.
            if (n <= 3 && acaba(p, "s") && !acaba(p, "ss") && !(p in MASCULINAS)) cuanto = es[0] + (fem ? "as" : "os");
            return cuanto + " " + minuscula(par);
        }
        return null;
    }

    // The label of a tile with a corpse: the English article is part of the name ("A Wiederganger was
    // slain here.") and the participle agrees. Names with no pair (those of your men) are left for the
    // corpus pattern.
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

    // MSU puts the damage types of a skill before its description, each with its percentage if there is
    // more than one: "[color=...]Inflicts 50% Cutting, 50% Blunt Damage [/color]\n\n" and the description,
    // which usually comes already translated.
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

    // A text that the game builds by joining fragments: "text + notice", "{a | b | c}" put together with
    // three variables, a list with commas, a sixteen-line tooltip, a colored "+10%" in front of a name.
    // The fragments have a pair and the concatenation does not. It is read from left to right and at each
    // point the longest fragment with a pair is taken. Between fragments there can only be punctuation,
    // tags and figures, which are copied. Either all of them come out or nothing is touched: the whole
    // text in English, which the battery catches, is better than a mixture.
    //
    // Where a line starts, or after the colored figure it has in front, a rule is valid too, because the
    // notices with figures are rules, and the same goes for what comes before a final parenthesis ("Win 5
    // battles (3/5)", the ambition in the map bar). If there is a rule written for the whole text, that
    // rule wins.
    local CORTE = regexp(@"\[img\][^\[]*\[/img\]|\[[^\]]*\]|</?[a-z][^>]*>|[{}\n]| ?\| |[.!?:,;] |[.!?][A-Z]| \(|\)");
    // A rule for the whole text wins if it says something and what it captures is a piece of data (a name,
    // a figure) and not more fragments: "<nombre> (Rage)" yes; "House <x:str>" with the motto of the house
    // inside the gap, no; "<nombre> (<tipo>)", no either.
    //
    // This tells whether the pattern has any word outside tags and captures. By hand and not with a
    // regular expression: those of Squirrel read past the end when the text ends in "[", as the rule
    // fragments do, and fail now and then.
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
        else { claves = ::Rosetta._words(_str); claves.push(""); }  // since 0.7.0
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
    // What a greedy rule returns can have English in the capture: two lowercase words are left together
    // that were already together in the original.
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
    local dentro = false;  // already translating a fragment: the greedy rules enter here again with tails of the text
    local suma = function (_str, _strs) {
        // The points where a fragment can end and, for each separator, where the separator ends.
        local n = _str.len(), fines = [], salto = {}, m, i = 0;
        while (i < n && (m = CORTE.search(_str, i)) != null) {
            local a = m.begin, b = m.end, dos = _str[a] == ' ' || b - a == 2 && _str[a] != '|';
            fines.push(a);
            if (dos) fines.push(a + 1);  // the period, or the space of " | ", belongs to the fragment or to the separator
            if (dos && _str[a] != ' ' && _str[a + 1] != ' ') { i = a + 1; continue; }  // "...it.While...", joined without a space
            salto[a] <- b;
            if (dos) salto[a + 1] <- b;
            fines.push(b);
            i = b;
        }
        if (fines.len() == 0) return null;
        fines.push(n);
        // inicio: only tags and figures of the line have been copied so far. A line ends in \n or in <br>,
        // which the Legends hospital writes as </br>.
        local lineas = _str.find("\n") != null || _str.find("br>") != null, inicio = true, ret = "", trozos = 0;
        local finDeLinea = function (_i) {
            local ret = null;
            foreach (s in ["\n", "<br>", "</br>"]) {
                local j = _str.find(s, _i);
                if (j != null && (ret == null || j < ret)) ret = j;
            }
            return ret;
        }
        local parte = function (_t) {  // null if it stays the same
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
                while (es == null && t.len() > 0 && (t[t.len() - 1] == ']' || t[t.len() - 1] == '>') && _str[i] != '[' && _str[i] != '<') {  // `"lema"[/i]`, `...</div>`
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

    // A @"..." string of several lines keeps the line endings of the file. The Sellswords zip has the
    // Windows ones (\r\n) and the corpus the Unix ones, so none of its perk descriptions matched: the \r
    // is removed and the text is translated again, whatever mod it comes from.
    local traduce = function (_str) {
        // What the pack builds already in Spanish is not touched (see translate(), in the preload).
        if ("Hechos" in ::BattleBrothersEs && _str in ::BattleBrothersEs.Hechos) return _str;
        if (_str.find("\r") != null) {
            local limpio = "";
            foreach (trozo in split(_str, "\r")) limpio += trozo;
            return ::Rosetta.translate(limpio);
        }
        // The perk group line of Legends, defined by legends.nut.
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

    // All that goes into Rosetta as one more rule, with its own function ("use"), and ordenaReglas (sort
    // the rules) puts it first. The capture type "bbes" only matches if there is a translation: if the
    // rule always matched and returned null, Rosetta would log a failure for each text. The last text is
    // remembered because the rule is tried once for each of its words.
    local texto = null, ultimo = null;
    // MSU colors the figure depending on whether it goes up or down, and leaves without color the one that
    // does neither: "Modifier: 0", "100% damage". The captures of a figure with a tag also accept those
    // two bare ones, and only those: for any other figure without color there are patterns of its own.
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
        // What looks like an integer in the code sometimes comes out with decimals: "45.47%" of what was
        // repaired, "69.12%" of Fatigue. The integer captures accept them.
        tipos.int = regexp(@"[+\-]?\d+(?:\.\d+)?");
        tipos.int_tag = regexp(@"\[[^\]]+\][+\-]?\d+(?:\.\d+)?\[/[^\]]+\]");
        tipos.int_tag = conColorONo(tipos.int_tag, tipos.int);
        tipos.val_tag = conColorONo(tipos.val_tag, tipos.val);
        ::Rosetta.subRes.bbes <- {
            function search( _str, _pos ) {
                if (_pos != 0 || _str.len() == 0) return null;
                if (_str != texto) {
                    local ret = traduce(_str);  // it can enter here again with another text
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
            // What Rosetta 0.7.0 records in each rule: its longest literal fragment and how much text of
            // its own it has, which is the order in which it tries them.
            lit = null, own = 0x7FFFFFFF
        };
        // And before trying a capture it looks at its first character.
        if ("_mayStart" in ::Rosetta) {
            local puede = ::Rosetta._mayStart;
            ::Rosetta._mayStart = @(_sub, _char) _sub == "bbes"
                || (_sub == "int_tag" || _sub == "val_tag") && (_char == '0' || _char == '1' || _char == '+')
                || puede.call(this, _sub, _char);
        }
    }
    // The name of a perk, with the id pair of its skill if it has one: in the tree, "The Guardian" came
    // out as "la Guardiana" (feminine), which is a character title.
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
    // A tooltip line can have others inside (children), and Rosetta only translates the top ones. Its
    // hooks ask the table for translateTooltip on each call, so changing it here is enough.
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
