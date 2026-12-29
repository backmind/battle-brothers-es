// Enganche con Legends. Lo incluye el preload (mod_battle_brothers_es.nut)
// desde su cola, solo si Legends está y después de él: para entonces Legends
// ya ha definido ::Const.LegendMod (config/z_legends_language.nut), y los
// tokens no se rellenan hasta que el juego compone un texto en partida.
local mod = ::Hooks.getMod("mod_battle_brothers_es");
local L = ::Const.LegendMod;

// Envuelve _o[_nombre] con lo que devuelve _fabrica(original). Si una versión
// de Legends quita o renombra la función, no se envuelve: ese texto sale en
// inglés, pero la clase carga sin error.
local envuelveSq = function (_o, _nombre, _fabrica) {
    if (_nombre in _o && typeof _o[_nombre] == "function") _o[_nombre] = _fabrica(_o[_nombre]);
}

// Un ::mods_hookBaseClass recibe la tabla de cada clase hija; se sube por la
// herencia hasta el nivel cuya m tiene ID, que es donde viven los métodos que
// se envuelven. Hay clases que no declaran m: Legends 20 tiene hijas de skill
// que solo definen create (legend_demon_hound_aura_source_effect,
// legend_rss_radiance_effect). Leer o.m en ellas lanzaba un error y el juego no
// cargaba ese script de Legends. Devuelve null si no encuentra el nivel.
local nivelConId = function (_o) {
    while (!("m" in _o) || !("ID" in _o.m)) {
        if (!("SuperName" in _o) || !(_o.SuperName in _o)) return null;
        _o = _o[_o.SuperName];
    }
    return _o;
}

// Tokens castellanos de género (es_pack/legends/BRIEF.md). Por cada clave de
// Pronouns, extendVarsWithPronouns rellena %clave% y %clave_<personaje>% con
// la columna de PronounTable que toca al género (neutro, hombre, mujer; aquí el
// neutro es el masculino), y pone la mayúscula si la clave empieza por ella.
// No hay "El": Legends la pone byte a byte y rompería la "é".
foreach (clave, formas in {
    o = ["o", "o", "a"]
    el = ["él", "él", "ella"]
    lo = ["lo", "lo", "la"]
    un = ["un", "un", "una"]
    hombre = ["hombre", "hombre", "mujer"]
    art = ["el", "el", "la"]
    del = ["del", "del", "de la"]
    al = ["al", "al", "a la"]
    ese = ["ese", "ese", "esa"]
    // Legends 20: %partner% es la pareja del personaje (el hombre tiene esposa)
    // y %viscount%, el título. En Legends 19 sobran, pero no estorban.
    pareja = ["pareja", "esposa", "esposo"]
    vizconde = ["vizconde", "vizconde", "vizcondesa"]
}) L.PronounTable[clave] <- formas;
L.Pronouns.extend(["o", "el", "lo", "Lo", "un", "Un", "hombre", "Hombre",
                   "art", "Art", "del", "Del", "al", "Al", "ese", "Ese",
                   "pareja", "Pareja", "vizconde", "Vizconde"]);

// Títulos tras el nombre («el Valiente»): el corpus los traduce en masculino y
// aquí pasan a femenino si el personaje es mujer, con la tabla que build_dist
// genera en titulos_es.nut (la regla está en es_pack/tools/titulos.py). Estos
// getters envuelven los de Rosetta (rosetta/hooks.nut), que se registran antes,
// así que reciben el título ya en castellano.
local fem = ::BattleBrothersEs.TitulosFemeninos;
mod.hookTree("scripts/entity/tactical/actor", function (q) {
    q.getTitle = @(__original) function () {
        local ret = __original();
        return this.getGender() == 1 && ret in fem ? fem[ret] : ret;
    }
    // Rosetta compone el nombre como nombre + " " + título; si el título
    // traducido no está al final, el nombre viene de otro sitio y se deja.
    q.getName = @(__original) function () {
        local ret = __original();
        if (this.getGender() != 1 || this.m.Title == "") return ret;
        local masc = ::Rosetta._(this.m.Title);
        if (!(masc in fem)) return ret;
        local n = ret.len() - masc.len();
        return n >= 0 && ret.slice(n) == masc ? ret.slice(0, n) + fem[masc] : ret;
    }
})

// Descripciones de ventajas y de runas. Son cadenas @"..." que empiezan y
// acaban en salto de línea (las runas acaban en salto y tabulador), y
// ::Legends.tooltip las recorta con strip antes de pasarlas por la plantilla:
// el wrapper de Rosetta recibía el texto sin bordes y la clave del corpus, que
// los lleva, no casaba. Aquí se traduce el texto crudo, antes del strip. Legends
// define la función en su cola (!!config/_tooltip_templates.nut) y la llama
// desde los afterHooks, que carga al conectar el menú principal: este enganche
// va en medio.
// Al volver al menú principal, perk_tooltips.nut vuelve a pasar cada
// descripción, que ya lleva su línea «From the X perk group». Esa línea se
// aparta y se devuelve tal cual, para que no la vea el wrapper: Legends la
// busca en inglés para rehacerla, y la traduce la regla del corpus cuando el
// tooltip se muestra.
local tooltip = ::Legends.tooltip, GRUPO = "[color=#0b0084]From the ";
// El color de los nombres de ventaja (%perk%, #008060) se leía mal sobre el
// pergamino del tooltip (prueba del 25/10): va uno más oscuro, que tampoco se
// confunde con el verde de las cifras favorables. Legends fija su paleta en
// una tabla local al cargar, así que se antepone aquí a sus variables.
local PERK = "#00594a";
// Va con translate, no con _: translate es la del preload, que deja tal cual
// los textos de Hechos y recuerda lo ya traducido. Legends 20 pasa además por
// aquí cada línea de tooltip ya traducida (patchTooltip, en
// hooks/ui/screens/tooltip/tooltip_events.nut); esa segunda pasada la hace
// también el envoltorio de Rosetta a ::buildTextFromTemplate, que
// ::Legends.tooltip llama, así que saltarla aquí no la evita.
// Un nombre suelto en color («[color=%perk%]Dodge[/color]», la lista de ventajas
// de los libros) no tiene par con sus etiquetas: se traduce lo de dentro.
local coloreado = function (_t) {
    if (!::std.Str.startswith(_t, "[color=") || !::std.Str.endswith(_t, "[/color]")) return _t;
    local i = _t.find("]") + 1, n = _t.len() - 8;
    if (i >= n || _t.slice(i, n).find("[") != null) return _t;
    return _t.slice(0, i) + ::Rosetta.translate(_t.slice(i, n)) + "[/color]";
}
local porLineas = function (_t) {
    local ret = [], i = 0;
    while (true) {
        local j = _t.find("\n", i);
        if (j == null) { ret.push(_t.slice(i)); return ret; }
        ret.push(_t.slice(i, j));
        i = j + 1;
    }
}
// En las fichas de asentamientos y grupos, Legends pega bajo el nombre de la
// casa noble su lema en cursiva y sus rasgos en color, separados por comas
// (config/z_mod_factions.nut). La regla «House <name:str>» casa con la suma
// entera y dejaba el resto en inglés: se traduce aquí, al montarlo.
if ("GetFactionNobleFlavorText" in ::Const) {
    local lema = ::Const.GetFactionNobleFlavorText;
    ::Const.GetFactionNobleFlavorText = function (_faction) {
        local ret = lema.call(this, _faction), Str = ::std.Str;
        if (typeof ret != "string" || ret == "") return ret;
        return Str.join("\n", porLineas(ret).map(function (l) {
            if (Str.startswith(l, "[i]") && Str.endswith(l, "[/i]"))
                return "[i]" + ::Rosetta.translate(l.slice(3, l.len() - 4)) + "[/i]";
            return Str.join(", ", Str.split(", ", l).map(function (r) {
                local t = coloreado(r);
                return t == r ? ::Rosetta.translate(r) : t;
            }));
        }));
    };
}
// Con el ajuste ShowPotentialOnItems (activo por defecto), Legends pega el rango
// posible detrás de las líneas de toda pieza con nombre: «\n[20% to 40]%» o
// « [100 to 140]» (helper/inventory/items_named.nut). La línea entera no tiene
// par, así que el rango se aparta, se traduce la línea sola y se vuelve a pegar.
local RANGO_ARMADURA = regexp(@" \[\d+ to \d+\]$");
local separaRango = function (_t) {
    local i = _t.find("\n[color=%positive%][");
    if (i == null) i = _t.find(" [color=%positiveLighter%][");
    if (i == null) {
        local r = RANGO_ARMADURA.search(_t);
        if (r != null) i = r.begin;
    }
    return i;
}
local profesion = null;  // la descripción de una profesión, más abajo
::Legends.tooltip = function (_text, ...) {
    local args = [this, _text];
    args.extend(vargv);
    local vars = args.len() > 2 && typeof args[2] == "array" ? clone args[2] : [];
    vars.insert(0, ["perk", PERK]);
    if (args.len() > 2) args[2] = vars; else args.push(vars);
    if (typeof _text != "string") return tooltip.acall(args);
    local i = _text.find(GRUPO);
    if (i == null) {
        local n = separaRango(_text), linea = n == null ? _text : _text.slice(0, n);
        args[1] = ::Rosetta.translate(linea);
        if (args[1] == linea) args[1] = coloreado(linea);
        if (n != null) args[1] += ::std.Str.replace(_text.slice(n), " to ", " a ");
        return tooltip.acall(args);
    }
    // Una profesión que llega entera en inglés: su ficha en la hoja del personaje
    // sale por onQueryStatusEffectTooltipData, sin pasar por la consulta de abajo.
    if (_text.find(" profession tree", i) != null) {
        args[1] = profesion(_text);
        return tooltip.acall(args);
    }
    local cabeza = _text.slice(0, i), n = i;
    while (n > 0 && cabeza[n - 1] <= ' ') n--;
    args[1] = cabeza;
    return tooltip.acall(args) + cabeza.slice(n) + _text.slice(i);
}

// Las profesiones de Legends 20 llevan el mismo montaje que las ventajas:
// afterHooks/profession_tooltips.nut deja en Tooltip strip(descripción) + "\n"
// + «From the X or Y profession trees», y esa suma no tiene par. El Tooltip se
// rehace aquí con sus dos piezas, y no en ::Const.Strings.ProfessionDescription,
// porque Legends busca la línea inglesa al volver al menú principal. Las
// descripciones del corpus empiezan y acaban en salto, como en su fichero.
// La clave de cada árbol es la primera palabra de su constante
// (SweetTalkerProfessionTree da «Sweet»).
local ARBOLES = {Core = "Básico", Alchemist = "Alquimista", Bard = "Bardo", Beast = "Cazador de bestias",
    Blacksmith = "Herrero", Bounty = "Cazarrecompensas", Caravaneering = "Caravanero", Cartography = "Cartografía",
    Chirurgeon = "Cirujano", Cooking = "Cocina", Dog = "Cría de perros", Enchanter = "Encantador",
    Fletcher = "Flechero", Gladiator = "Gladiador", Guildsman = "Agremiado", Highwayman = "Salteador",
    Inventor = "Inventor", Mining = "Minería", Negotiator = "Negociante", Organized = "Organizado",
    Pathfinder = "Rastreador", Pennypincher = "Tacaño", Recruiter = "Reclutador", Scavenger = "Carroñero",
    Scribe = "Escriba", Spy = "Espía", Sweet = "Zalamero", Tailor = "Sastre", Tanner = "Curtidor",
    Tradesman = "Comerciante", Trainer = "Entrenador", Trapper = "Trampero", Woodsman = "Montaraz",
    Woodworking = "Carpintería"};
// «a, b y c» o «a, b o c», con «e» y «u» ante el sonido que las pide.
local enumera = function (_nombres, _union) {
    local texto = "";
    foreach (i, n in _nombres) {
        if (i > 0) {
            local c = n.tolower(), u = _union, empieza = @(_p) ::std.Str.startswith(c, _p);
            if (u == "y" && (empieza("i") || empieza("hi") && !empieza("hie"))) u = "e";
            else if (u == "o" && (empieza("o") || empieza("ho"))) u = "u";
            texto += i == _nombres.len() - 1 ? " " + u + " " : ", ";
        }
        texto += n;
    }
    return texto;
}
profesion = function (_t) {
    if (typeof _t != "string") return _t;
    local i = _t.find(GRUPO), cabeza = strip(i == null ? _t : _t.slice(0, i));
    // Hay descripciones sin la línea del árbol, y otras que ya son castellano.
    local par = "\n" + cabeza + "\n", es = ::Rosetta._(par);
    es = es == par ? ::Rosetta._(cabeza) : strip(es);
    if (i == null) return es == cabeza ? ::Rosetta._(_t) : "\n" + es + "\n";
    local cola = _t.slice(i + GRUPO.len()), j = cola.find(" profession tree");
    if (j == null) return es + "\n\n" + _t.slice(i);
    local nombres = [];
    foreach (trozo in ::std.Str.split(", ", ::std.Str.replace(cola.slice(0, j), " or ", ", ")))
        nombres.push(trozo in ARBOLES ? ARBOLES[trozo] : trozo);
    return es + "\n\n[color=#0b0084]" + (nombres.len() == 1 ? "Del árbol de profesiones " : "De los árboles de profesiones ")
        + enumera(nombres, "o") + "[/color]";
}
// «Leads to X and Y» y «Locked until X or Y is learned»: los nombres salen en
// inglés de getNames; la frase la traduce el corpus.
if ("Professions" in ::Legends && "Branches" in ::Legends.Professions)
    envuelveSq(::Legends.Professions.Branches, "getNames", @(nombres) function (_professions, _last) {
        return enumera(_professions.map(@(p) ::Rosetta._(::Legends.Professions.ProfessionDefObjects[p].Name)),
                       _last == " or " ? "o" : "y");
    })

// «Desert» es en el corpus el sufijo de las armas («del desierto»); como nombre
// de terreno va aquí.
local terreno = @(_n) _n == "Desert" ? "Desierto" : ::Rosetta._(_n);

// Tres grupos de ventajas se llaman igual que un objeto o un adjetivo del juego
// base, y su par global («Espada recta», «Alabarda», «de recio porte») no vale
// para el grupo. El tooltip de los grupos que conoce el personaje
// (extendKnownPerksTooltip, que Legends añade a character_background) los pone
// aquí con su nombre de grupo antes de que lo vea Rosetta; en la línea de grupos
// de cada ventaja lo hacen las reglas del corpus.
// Swordsman y Trained no tienen par global (Swordsman es también nombre de
// token); van con el nombre que les dan las reglas de la línea de grupo.
local GRUPOS = {Sword = "Espada", Polearm = "Arma de asta", Sturdy = "Recio",
                Swordsman = "Espadachín", Trained = "Entrenado"};
// La última línea de cada ventaja: «From the Sparring, Trained, Fast, Juggler or
// Agile perk groups». El corpus tenía una regla por número de grupos y otra por
// cada sitio que podía ocupar un nombre de GRUPOS, hasta cuatro: con cinco se
// quedaba en inglés, o «Sword» salía «Espada recta» (batería del 28/12). La llama
// la regla propia de piezas.nut. La descripción de delante ya viene en castellano.
::BattleBrothersEs.grupos <- function (_t) {
    local i = _t.find(GRUPO);
    if (i == null || !::std.Str.endswith(_t, "[/color]")) return null;
    local cola = _t.slice(i + GRUPO.len()), j = cola.find(" perk group");
    if (j == null) return null;
    local nombres = ::std.Str.split(", ", ::std.Str.replace(cola.slice(0, j), " or ", ", "))
        .map(@(g) g in GRUPOS ? GRUPOS[g] : ::Rosetta._(g));
    return _t.slice(0, i) + "[color=#0b0084]" + (nombres.len() == 1 ? "Del grupo de ventajas " : "De los grupos de ventajas ")
        + enumera(nombres, "o") + "[/color]";
};
// Las cabeceras de categoría llegan como "\n[u]Weapon[/u]", sin par.
local CATEGORIAS = {Weapon = "Armas", Defense = "Defensa", Traits = "Rasgos", Enemy = "Enemigos",
                    Class = "Clase", Profession = "Profesión", Magic = "Magia", Other = "Otros", Special = "Especial"};
// hook y no hookTree: Legends define las dos funciones solo en esta clase, y en
// las subclases Modern Hooks 0.6.0 rehace getPerkTreeGroupDescription con
// compilestring y escribe su `_prefix = ""` como `_prefix = `, que no compila.
mod.hook("scripts/skills/backgrounds/character_background", function (q) {
    q.extendKnownPerksTooltip = @(__original) function (_arr) {
        local n = _arr.len();
        __original(_arr);
        for (local i = n; i < _arr.len(); i++) {
            local fila = _arr[i];
            if (!("type" in fila)) continue;
            if (fila.type == "textDualColumn" && fila.text in GRUPOS)
                fila.text = GRUPOS[fila.text];
            else if (fila.type == "text" && ::std.Str.startswith(fila.text, "\n[u]")) {
                local c = fila.text.slice(4, -4);
                if (c in CATEGORIAS) fila.text = "\n[u]" + CATEGORIAS[c] + "[/u]";
            }
        }
    }
    // «Background Type: Female, Crusader» se compone con los nombres de
    // ::Const.BackgroundTypeName; el corpus tiene cada nombre, no la suma.
    q.getBackgroundTypes = @(__original) function () {
        local ret = "";
        foreach (type, name in ::Const.BackgroundTypeName)
            if (this.isBackgroundType(::Const.BackgroundType[type])) ret += ::Rosetta._(name) + ", ";
        if (ret.len() == 0) return "";
        return "[color=%negative%]Tipo de trasfondo: " + ret.slice(0, -2) + "[/color]";
    }
    // Las líneas de terreno son "<Terreno> [color=...]+25%[/color]", con el
    // nombre inglés de una tabla local de la función.
    q.getBackgroundDescriptionTooltip = @(__original) function (_desc) {
        local ret = __original(_desc);
        foreach (fila in ret)
            if ("icon" in fila && fila.icon == "ui/icons/tracking_disabled.png" && typeof fila.text == "string") {
                local i = fila.text.find(" [color");
                if (i != null) fila.text = terreno(fila.text.slice(0, i)) + fila.text.slice(i);
            }
        return ret;
    }
    // La línea de aptitudes del trasfondo («Has an aptitude for swords, maces
    // and bows.») se compone con " and " entre descripciones de grupo al azar;
    // el corpus tiene el prefijo y cada descripción, pero la frase entera nunca
    // casaba. Se rehace con las piezas traducidas, mismo sorteo y misma forma.
    q.getPerkTreeGroupDescription = @(__original) function (_p, _prefix = "") {
        if (_p.len() == 0) return "";
        local partes = _p.map(@(g) ::Rosetta._(g.Descriptions[::Math.rand(0, g.Descriptions.len() - 1)]));
        local text = partes[0];
        for (local i = 1; i < partes.len(); i++)
            text += (i == partes.len() - 1 ? " y " : ", ") + partes[i];
        return (_prefix == "" ? "" : ::Rosetta._(_prefix)) + " " + text + ".\n";
    }
})

// El jinete montado toma el nombre «<jinete> and <caballo>»
// (legends_player_horserider.setScenarioValues). Una regla "<a:str> and <b:str>"
// casaría con cualquier frase; aquí se cambia solo esa unión.
mod.hookTree("scripts/entity/tactical/legends_player_horserider", function (q) {
    q.setScenarioValues = @(__original) function () {
        __original();
        local cola = " and " + this.getHorse().getName();
        if (::std.Str.endswith(this.m.Name, cola))
            this.m.Name = this.m.Name.slice(0, -cola.len()) + " y " + this.getHorse().getName();
    }
})

// Legends sustituye addStatsToUIData entero (hooks/ui/global/data_helper.nut)
// con mods_hookNewObjectOnce, que escribe en la instancia y tapa cualquier
// enganche de clase, también el del caso 14 de los hooks. La etiqueta de la
// barra de moral ("Steady") se traduce con el mismo mecanismo, registrado
// después del suyo.
// Lo mismo con otras tres que Legends sustituye ahí: la lista de partidas
// guardadas («Day 14 (Veteran/Expert Ironman)» y «Legends Version: ...») y el
// árbol de ventajas de la ficha y de la contratación, cuyas ventajas llevan
// el Name inglés de PerkDefObjects (el diálogo de desbloqueo lo pinta tal
// cual). El árbol se copia: es el del personaje.
::mods_hookNewObjectOnce("ui/global/data_helper", function (o) {
    envuelveSq(o, "addStatsToUIData", @(addStats) function (_entity, _target) {
        addStats.call(this, _entity, _target);
        if ("moraleLabel" in _target) _target.moraleLabel = ::Rosetta._(_target.moraleLabel);
    })
    envuelveSq(o, "convertCampaignStorageToUIData", @(partida) function (_meta) {
        local r = partida.call(this, _meta);
        foreach (k in ["dayName", "legendsVersion"])
            if (k in r && typeof r[k] == "string" && r[k] != "") r[k] = ::Rosetta._(r[k]);
        return r;
    })
    // Legends 20 suma las profesiones: su árbol (professionTree, copias de
    // ProfessionDefObjects que el diálogo de desbloqueo pinta con Name y
    // Tooltip) y las velocidades de cada tienda del campamento (CampWorkSpeeds,
    // con el Name de ::Legends.Professions.Exp.Stations). convertProfessionsToUIData
    // y convertProfessionToUIData no se tocan: el JS no pinta lo que devuelven.
    local copia = function (_p, _campos) {
        local c = clone _p;
        foreach (k in _campos)
            if (k in c && typeof c[k] == "string") c[k] = k == "Tooltip" ? profesion(c[k]) : ::Rosetta._(c[k]);
        return c;
    }
    local arbol = function (r) {
        if ("perkTree" in r && typeof r.perkTree == "array")
            r.perkTree = r.perkTree.map(@(fila) fila.map(@(p) copia(p, ["Name"])));
        if ("professionTree" in r && typeof r.professionTree == "array")
            r.professionTree = r.professionTree.map(@(fila) fila.map(@(p) copia(p, ["Name", "Tooltip"])));
        if ("CampWorkSpeeds" in r && typeof r.CampWorkSpeeds == "array")
            foreach (s in r.CampWorkSpeeds) if ("Name" in s && typeof s.Name == "string") s.Name = ::Rosetta._(s.Name);
        return r;
    }
    envuelveSq(o, "convertEntityToUIData", @(ficha) function (_entity, _activeEntity) { return arbol(ficha.call(this, _entity, _activeEntity)); })
    envuelveSq(o, "convertEntityHireInformationToUIData", @(contrata) function (_entity) { return arbol(contrata.call(this, _entity)); })
})

// El pago de los contratos. El enganche del base (caso 2 de los hooks) pasa
// "Payment" a "Pago" por dentro del de Legends (hooks/contracts/contract.nut),
// que busca "Payment" para añadirle los objetos y quitar las 100 coronas de
// relleno cuando no hay bolsa. Como no lo encuentra, añade un segundo bloque
// "Payment" en inglés. Este enganche va por fuera de los dos: funde ese bloque
// en el de "Pago" y hace lo que Legends no pudo.
::mods_hookBaseClass("contracts/contract", function (o) {
    o = nivelConId(o);
    if (o == null) return;
    envuelveSq(o, "getUIBulletpoints", @(getUIBulletpoints) function (_objectives = true, _payment = true) {
        local ret = getUIBulletpoints.call(this, _objectives, _payment);
        if (!_payment) return ret;
        local pago = null, extra = null, PAGO = ::Rosetta._("Payment");
        foreach (e in ret)
            if ("title" in e) {
                if (e.title == "Payment") extra = e;
                else if (e.title == PAGO) pago = e;
            }
        if (extra == null) return ret;
        // " on completion" se separa a mano: "You gain <item:str>" del base casaría con la frase entera.
        local COLA = " on completion";
        foreach (it in extra.items)
            it.text = ::std.Str.endswith(it.text, COLA)
                ? ::Rosetta._(it.text.slice(0, -COLA.len())) + " al completar" : ::Rosetta._(it.text);
        if (pago == null) {
            extra.title = PAGO;
            return ret;
        }
        if (this.m.Payment.Pool == 0) pago.items = [];
        pago.items.extend(extra.items);
        ret.remove(ret.find(extra));
        return ret;
    })
})

// Lo mismo con dos consultas de tooltip que Legends rehace en la instancia
// (hooks/ui/screens/tooltip/obituary_tooltips.nut y tooltip_events.nut): sus
// ramas propias (cabeceras del obituario, huecos del séquito) devuelven el
// texto sin pasar por el enganche de Rosetta. Lo que ya llega en castellano
// por la rama original sale igual.
local traducirTooltip = function (orig) {
    return function (...) {
        vargv.insert(0, this);
        return ::Rosetta.translateTooltip(orig.acall(vargv));
    }
}
// Las piezas famosas que añade Legends, como nombre propio (piezas.nut).
foreach (clase in ["accessory/gloves/legend_named_glove", "accessory/legend_named_accessory", "legend_armor/legend_cloth_named",
                   "legend_armor/legend_named_armor", "legend_armor/legend_named_armor_upgrade",
                   "legend_helmets/legend_named_helmet", "legend_helmets/legend_named_helmet_upgrade"])
    mod.hookTree("scripts/items/" + clase, ::BattleBrothersEs.enganchaPieza);

// El pergamino manda a la ficha, tal cual, la frase de lo que ha hecho. Los
// avisos de que no se puede usar pasan por ::Legends.tooltip y ya se traducen.
mod.hook("scripts/items/misc/legend_scroll_item", function (q) {
    q.applyScrollEffect = @(__original) function (_result = null, _actor = null) {
        return ::Rosetta.translate(__original(_result, _actor));
    }
})

// Las habilidades del caído, en el obituario (Legends 20.0.10): a las
// descripciones de rasgos, lesiones y trasfondos les borra todos los «%», con
// lo que ni casan con su par ni conservan los porcentajes ni los colores. Se
// rehacen desde la descripción entera, con los tokens de género en neutro, que
// aquí es el masculino, y sin nombre, que ya no hay personaje de donde sacarlo.
// Lo que llega ha pasado ya por ::Legends.tooltip (patchTooltip), con los colores
// resueltos: por eso las profesiones se rehacen desde su Tooltip original y las
// demás se comparan después del mismo paso.
local CAIDO = [["name", "este personaje"], ["fullname", "este personaje"]];
foreach (clave, formas in L.PronounTable) CAIDO.push([clave, formas[0]]);
local caido = function (_t, _script) {
    if (typeof _t != "string") return _t;
    local s = ::new(_script), id = s.getID(), d = s.m.Description;
    if ("Professions" in ::Legends && "LookupMap" in ::Legends.Professions && id in ::Legends.Professions.LookupMap)
        return ::Legends.tooltip(profesion(::Legends.Professions.LookupMap[id].Tooltip));
    return d.find("%") != null && ::Legends.tooltip(::std.Str.replace(d, "%", "")) == _t ? ::Legends.tooltip(d, CAIDO) : _t;
}
::mods_hookNewObject("ui/screens/tooltip/tooltip_events", function (o) {
    envuelveSq(o, "onQueryUIElementTooltipData", @(consulta) function (_entityId, _elementId, _elementOwner) {
        local r = consulta.call(this, _entityId, _elementId, _elementOwner);
        if (typeof r == "array" && typeof _elementId == "string" && _elementId.find("scripts/skills/") != null)
            foreach (l in r) if ("type" in l && l.type == "description" && "text" in l) l.text = caido(l.text, _elementId);
        return r;
    })
    // onQueryUIProfessionTooltipData es de Legends 20 y Rosetta no la conoce:
    // el título es el Name inglés de la profesión.
    foreach (f in ["onQueryUIElementTooltipData", "onQueryFollowerTooltipData", "onQueryUIProfessionTooltipData"])
        envuelveSq(o, f, traducirTooltip);
    // La descripción de la profesión se compone dentro, con las variables del
    // personaje: se le da ya traducida y se devuelve la suya, que es la del árbol
    // compartido y Legends la busca en inglés. Si la profesión no está en el árbol
    // del personaje (casi siempre al contratar), Legends saca un clon nuevo de
    // Branches.getProfession en cada llamada: mientras dura la consulta, esos
    // clones salen ya traducidos.
    envuelveSq(o, "general_queryUIProfessionTooltipData", @(consulta) function (_entityId, _professionId) {
        local e = ::Tactical.getEntityByID(_entityId), p = null;
        if (e != null) p = e.getBackground().getProfession(_professionId);
        if (p == null) return consulta.call(this, _entityId, _professionId);
        local suyo = p.Tooltip, r = null, fallo = null;
        local ramas = ::Legends.Professions.Branches, saca = "getProfession" in ramas ? ramas.getProfession : null;
        p.Tooltip = profesion(suyo);
        if (saca != null) ramas.getProfession = function (_id) {
            local c = saca.call(this, _id);
            if (c != null) c.Tooltip = profesion(c.Tooltip);
            return c;
        }
        try { r = consulta.call(this, _entityId, _professionId); } catch (x) { fallo = x; }
        if (saca != null) ramas.getProfession = saca;
        p.Tooltip = suyo;
        if (fallo != null) throw fallo;
        return r;
    })
    // En las habilidades, solo la rama de Legends para cambiar de objeto de la
    // bolsa («Switch to ...»); las demás ya llegan traducidas.
    envuelveSq(o, "onQuerySkillTooltipData", @(skill) function (_entityId, _skillId) {
        local r = skill.call(this, _entityId, _skillId);
        return r != null && r.len() > 0 && "text" in r[0] && typeof r[0].text == "string"
            && ::std.Str.startswith(r[0].text, "Switch to ") ? ::Rosetta.translateTooltip(r) : r;
    })
})

// El campamento de Legends manda a su pantalla los títulos y nombres en
// inglés: el título y el subtítulo de la ventana (camp_manager), los de cada
// diálogo de tienda (queryLoad, o queryRosterInformation en barbero y pintura)
// y el nombre de cada tienda (camp_building.getName y getTitle). Los pares
// están en el corpus; aquí pasan por Rosetta.
local tituloES = function (_t) {
    foreach (k in ["Title", "SubTitle"]) if (k in _t && typeof _t[k] == "string") _t[k] = ::Rosetta._(_t[k]);
    return _t;
}
mod.hook("scripts/states/world/camp_manager", function (q) {
    q.getUIInformation = @(__original) function () { return tituloES(__original()); }
})

// El rótulo del asentamiento en el mapa. El setSize de Legends lo escribe con
// this.m.Name a pelo, sin pasar por getName(), que es lo que traduce Rosetta:
// en campaña nueva el pueblo salía en inglés en el mapa y en castellano en su
// tooltip. Se reescribe con getName() y en cp1252, como el caso 34 de los hooks.
mod.hook("scripts/entity/world/settlement", function (q) {
    q.setSize = @(__original) function (_v) {
        __original(_v);
        try {
            if (this.hasLabel("name"))
                this.getLabel("name").Text = ::BattleBrothersEs.aLatin1(this.getName());
        } catch (e) {}
    }
})
// El nombre de los lugares anexos a un pueblo (alto horno, molino...). Legends
// redefine attached_location.getName para pegarle " (Ruins)" o " (Abandoned)"
// al nombre, o para devolver "New X Construction", y como es la subclase, el
// getName que engancha Rosetta en world_entity no ve el resultado: salía
// "Alto horno (Ruins)". La coletilla se traduce aparte (tiene par propio) y la
// obra nueva va por su patrón; el nombre suelto ya llega traducido.
mod.hook("scripts/entity/world/attached_location", function (q) {
    q.getName = @(__original) function () {
        local s = __original();
        if (typeof s != "string") return s;
        foreach (coletilla in [" (Ruins)", " (Abandoned)"])
            if (s.len() > coletilla.len() && s.slice(-coletilla.len()) == coletilla)
                return s.slice(0, -coletilla.len()) + ::Rosetta._(coletilla);
        if (s.find("New ") == 0 && s.len() > 17 && s.slice(-13) == " Construction")
            return ::Rosetta._(s);
        return s;
    }
})
// La frase que dos eventos del cultista (cultist_vs_uneducated y su versión del
// origen) pegan a la descripción del trasfondo: RawDescription ya está en
// castellano y le suman " X helped Y see the darkness.", con lo que la ficha
// acababa en inglés. El corpus tiene esa frase como patrón con su espacio
// delante; se corta por el último punto antes de " helped " y se traduce sola.
mod.hook("scripts/skills/backgrounds/character_background", function (q) {
    q.buildDescription = @(__original) function (_isFinal = false) {
        try {
            local r = this.m.RawDescription, fin = " see the darkness.";
            if (typeof r == "string" && r.len() > fin.len() && r.slice(-fin.len()) == fin) {
                local h = null, p = r.find(" helped ");
                while (p != null) { h = p; p = r.find(" helped ", p + 1); }
                if (h != null) {
                    local s = null, d = r.find(". ");
                    while (d != null && d < h) { s = d; d = r.find(". ", d + 1); }
                    if (s != null) {
                        local cola = r.slice(s + 1), tr = ::Rosetta._(cola);
                        if (tr != cola) this.m.RawDescription = r.slice(0, s + 1) + tr;
                    }
                }
            }
        } catch (e) {}
        return __original(_isFinal);
    }
})
// Y al cargar. Legends sustituye entero world_entity.onDeserialize, y como la
// cola de los hooks del pack corre antes que la suya, se lleva por delante la
// conversión a cp1252 del caso 34: al cargar una partida, los rótulos con
// tilde o eñe salían rotos. Aquí se engancha después de Legends.
mod.hook("scripts/entity/world/world_entity", function (q) {
    q.onDeserialize = @(__original) function (_in) {
        __original(_in);
        try {
            if (this.hasLabel("name")) {
                local l = this.getLabel("name");
                l.Text = ::BattleBrothersEs.aLatin1(l.Text);
            }
        } catch (e) {}
    }
})
local CAMP = "scripts/ui/screens/world/modules/camp_screen/camp_";
foreach (m in ["commander", "enchanter", "healer", "kitchen", "repair", "workshop"])
    mod.hook(CAMP + m + "_dialog_module", function (q) {
        q.queryLoad = @(__original) function () { return tituloES(__original()); }
    })
// El JS de fabricación de Legends 20 (camp_screen_crafting_dialog_module.js,
// loadFromData) enseña sus filtros solo si el título es "Crafting". El título
// va traducido, y el inglés viaja aparte en TitleEn: legends_es.js se lo da al
// original y pinta después el castellano.
mod.hook(CAMP + "crafting_dialog_module", function (q) {
    q.queryLoad = @(__original) function () {
        local t = __original();
        if (typeof t == "table" && "Title" in t && typeof t.Title == "string") t.TitleEn <- t.Title;
        return tituloES(t);
    }
})
foreach (m in ["barber", "painter"])
    mod.hook(CAMP + m + "_dialog_module", function (q) {
        q.queryRosterInformation = @(__original) function () { return tituloES(__original()); }
    })
mod.hookTree("scripts/entity/world/camp/camp_building", function (q) {
    q.getName = @(__original) function () { return ::Rosetta._(__original()); }
    q.getTitle = @(__original) function () { return ::Rosetta._(__original()); }
})
// La tienda de curación lista las lesiones con getNameOnly, que no pasa por
// Rosetta; se traducen aquí y no en el getter, como el templo (caso 36).
mod.hook("scripts/entity/world/camp/buildings/healer_building", function (q) {
    q.getRoster = @(__original) function () {
        local ret = __original();
        foreach (e in ret) foreach (i in e.Injuries) i.name = ::Rosetta._(i.name);
        return ret;
    }
})

// Jimmy's Tooltips crea sus ajustes de MSU sin nombre visible, y MSU muestra el
// id ("ItemDurability"). Se les pone nombre sin tocar el id, que es lo que
// guarda la configuración. En Legends 20 va integrado (::Legends.JimmysTooltips)
// y sus ajustes son de Legends, en la página «Tooltips / UI», que ya trae
// título con par; en la 19 era el mod suelto ::ModJimmysTooltips, con su página
// «page_one». Si faltan o cambian los ids, no se toca nada.
local nombresJimmy = {DefaultTooltip = "Ficha por defecto", ProgressBarValues = "Valores en las barras",
    Items = "Objetos", ItemDurability = "Durabilidad de objetos", Skills = "Habilidades", Stats = "Atributos"};
if ("JimmysTooltips" in ::Legends) {
    try {
        foreach (id, nombre in nombresJimmy) ::Legends.Mod.ModSettings.getSetting(id).Name = nombre;
    } catch (e) {}
} else if ("ModJimmysTooltips" in getroottable() && "Mod" in ::ModJimmysTooltips) {
    try {
        local ajustes = ::ModJimmysTooltips.Mod.ModSettings;
        local pagina = ajustes.getPage("page_one");
        pagina.Name = "Ficha táctica de Jimmy";
        pagina.get("title").Name = "Puedes elegir qué se ve en la ficha táctica";
        foreach (id, nombre in nombresJimmy) ajustes.getSetting(id).Name = nombre;
    } catch (e) {}
}

// Legends une las listas con arrayToText («A, B and C»), y una captura del corpus
// recibe la lista entera con su «and». Aquí se traduce cada elemento y la
// conjunción, con «e» y «u» ante i- y o-. Los trasfondos de la caza llegan con su
// nombre inglés; «Barbarian» tiene en el base el par adjetival «de bárbaros».
local arrayToText = L.Language.arrayToText;
local CONJ = {["and"] = ["y", "e", "i"], ["or"] = ["o", "u", "o"]};
L.Language.arrayToText = function (_arr, _finalSeparator = "and", _highlight = false) {
    local arr = _arr.map(@(s) s == "Barbarian" ? "Bárbaro" : ::Rosetta._(s));
    local sep = _finalSeparator;
    if (sep in CONJ && arr.len() > 1) {
        local c = CONJ[sep], ultimo = ::std.Str.replace(arr.top().tolower(), "h", "");
        sep = ultimo.len() > 0 && ultimo[0] == c[2][0] && !::std.Str.startswith(ultimo, "ie") ? c[1] : c[0];
    }
    return arrayToText(arr, sep, _highlight);
}

// La ventaja Adaptativo sin activar enumera los grupos que puede dar
// («A, B, or C»). El corpus solo tiene reglas de 2 y 3 grupos, y con la lista
// de rasgos son hasta 13; se rehace la línea con arrayToText y los nombres de
// grupo propios. Con un solo grupo siguen valiendo las reglas del corpus.
// Legends 20 quitó la ventaja (y el campamento de caza, más abajo): con la 20,
// engancharlas deja en el log de Modern Hooks «The BB class ... was never
// proceessed for hooks». Solo se enganchan con la 19. MH guarda la versión
// como ModVersion si es semver ("20.0.9"); si no lo fuera, se trata como la 20.
local legends19 = false;
try { legends19 = ::Hooks.getMod("mod_legends").getVersion() < ::Hooks.SQClass.ModVersion("20.0.0"); } catch (e) {}
local ADAPTATIVO = "Activating this Perk will randomly grant one of the following Perk Groups:\n[color=#0b0084]";
if (legends19) mod.hookTree("scripts/skills/perks/perk_legend_adaptive", function (q) {
    q.getUnactivatedPerkTooltipHints = @(__original) function (_actor = null) {
        local ret = __original(_actor);
        foreach (h in ret) {
            if (!("text" in h) || typeof h.text != "string" || !::std.Str.startswith(h.text, ADAPTATIVO)
                    || !::std.Str.endswith(h.text, "[/color]")) continue;
            local nombres = [];
            foreach (p in split(h.text.slice(ADAPTATIVO.len(), -8), ",")) {
                p = strip(p);
                if (::std.Str.startswith(p, "or ")) p = p.slice(3);
                nombres.push(p in GRUPOS ? GRUPOS[p] : p);
            }
            h.text = ::Rosetta._(ADAPTATIVO.slice(0, -15)) + "[color=#0b0084]" + L.Language.arrayToText(nombres, "or") + "[/color]";
            ::BattleBrothersEs.Hechos[h.text] <- true;
        }
        return ret;
    }
})

// Las líneas de información del campamento de caza (getInfo) y los nombres de
// entrenamiento de la pantalla de adiestramiento llevan HTML (<span>, <u>, <div>),
// y un patrón de Rosetta no puede escribir «<» literal. Si la línea entera no
// tiene par, se traduce cada trozo de texto entre etiquetas.
local trozo = function (_t) {
    local s = strip(_t);
    if (s == "") return _t;
    local i = _t.find(s);
    if (::std.Str.startswith(s, "Requires ") && !::std.Str.startswith(s, "Requires Hunt Tier "))
        s = "Requiere " + s.slice(9);   // la lista ya llega traducida por arrayToText
    else if (::std.Str.startswith(s, "Current: "))
        s = "Actual: " + s.slice(9);    // nombre de rasgo, ya traducido por su getter
    else
        s = ::Rosetta._(s);
    return _t.slice(0, i) + s + _t.slice(i + strip(_t).len());
}
local trHTML = function (_s) {
    if (typeof _s != "string") return _s;
    local ret = ::Rosetta._(_s);
    if (ret != _s) return ret;
    ret = "";
    local i = 0;
    while (i < _s.len()) {
        local a = _s.find("<", i), b = a == null ? null : _s.find(">", a);
        if (b == null) return ret + trozo(_s.slice(i));
        ret += trozo(_s.slice(i, a)) + _s.slice(a, b + 1);
        i = b + 1;
    }
    return ret;
}
// Legends 20 quitó el campamento de caza y pasó sus líneas (bioma, nivel de
// caza, presas) al edificio de recolección.
foreach (edificio in (legends19 ? ["hunter_building", "gatherer_building"] : ["gatherer_building"]))
    mod.hook("scripts/entity/world/camp/buildings/" + edificio, function (q) {
        q.getInfo = @(__original) function () { return __original().map(trHTML); }
    })
// Legends reescribe entera queryRosterInformation de la sala de entrenamiento
// (mods_hookExactClass, con Title y SubTitle en inglés), y el barbero y el
// taxidermista ponen su SubTitle en inglés tras el original. Un
// mods_hookExactClass nuestro quedaba por DENTRO del suyo aunque se registrara
// después (prueba del 24/10: el título del taxidermista salía traducido y el
// subtítulo no), así que estos enganches van a la instancia ya creada
// (mods_hookNewObject), que siempre envuelve la función final.
local WTS = "ui/screens/world/modules/world_town_screen/";
::mods_hookNewObject(WTS + "town_training_dialog_module", function (o) {
    envuelveSq(o, "queryRosterInformation", @(f) function () {
        local ret = tituloES(f.call(this));
        foreach (e in ret.Roster)
            if ("Training" in e) foreach (t in e.Training) t.name = trHTML(t.name);
        return ret;
    })
    // El aviso de rasgo entrenado llega compuesto con format() y va directo a JS.
    envuelveSq(o, "showTraitPopup", @(popup) function (_text) { return popup.call(this, ::Rosetta._(_text)); })
})
// Cada uno con su enganche escrito entero: en un foreach, las funciones
// comparten la variable del bucle, y al correr el enganche los dos envolvían la
// función del último (el taxidermista salía en inglés).
::mods_hookNewObject(WTS + "town_barber_dialog_module", function (o) {
    envuelveSq(o, "queryRosterInformation", @(f) function () { return tituloES(f.call(this)); })
})
::mods_hookNewObject(WTS + "town_taxidermist_dialog_module", function (o) {
    envuelveSq(o, "queryBlueprints", @(f) function () { return tituloES(f.call(this)); })
})
// La taberna: Legends pisa RightInfo en inglés después del original (caso 19).
::mods_hookNewObject(WTS + "town_tavern_dialog_module", function (o) {
    envuelveSq(o, "queryData", @(f) function () {
        local ret = f.call(this);
        if (ret != null && "RightInfo" in ret && typeof ret.RightInfo == "string") ret.RightInfo = ::Rosetta._(ret.RightInfo);
        return ret;
    })
})
// Más funciones que Legends sustituye entera o añade (mods_hookExactClass):
// el menú de escenarios (tapa el caso 3b), el nombre de la formación de la
// ficha («Formation 1»; el que escribe el jugador no tiene par y no cambia) y
// el texto de progreso de la pantalla de carga al generar el mapa.
::mods_hookNewObject("states/main_menu_state", function (o) {
    envuelveSq(o, "scenario_menu_module_onQueryData", @(f) function () {
        local ret = f.call(this);
        foreach (r in ret)
            foreach (k in ["name", "description"])
                if (k in r && typeof r[k] == "string") r[k] = ::Rosetta._(r[k]);
        return ret;
    })
})
::mods_hookNewObject("ui/screens/character/character_screen", function (o) {
    envuelveSq(o, "queryData", @(f) function () {
        local ret = f.call(this);
        if (ret != null && "formationName" in ret && typeof ret.formationName == "string")
            ret.formationName = ::Rosetta._(ret.formationName);
        return ret;
    })
})
::mods_hookNewObject("ui/screens/loading/loading_screen", function (o) {
    envuelveSq(o, "updateProgress", @(f) function (_text) { return f.call(this, ::Rosetta._(_text)); })
})

// El tooltip de la plantilla pinta "<terreno> [color]50.00%[/color]" con los
// nombres en inglés que getRosterDescription (asset_manager.nut) deja en
// TerrainModifiers; se traducen ahí, antes de componerlos.
mod.hook("scripts/states/world/asset_manager", function (q) {
    q.getRosterDescription = @(__original) function () {
        local ret = __original();
        foreach (t in ret.TerrainModifiers) t[0] = terreno(t[0]);
        return ret;
    }
})
// Legends sustituye addBrotherEnding, así que la marca del caso 39 no llega y
// el epílogo de jubilación entra entero en buildGameFinishText, sin casar con
// nada. Se marca aquí, con el mismo carácter; sin Legends vale el del base.
local MARCA_FIN = format("%c", 1);
::mods_hookNewObject("states/world/asset_manager", function (o) {
    envuelveSq(o, "addBrotherEnding", @(f) function (_brothers, _excludedBackgrounds, _isPositive) {
        local r = f.call(this, _brothers, _excludedBackgrounds, _isPositive);
        return typeof r == "string" && r != "" ? MARCA_FIN + r + MARCA_FIN : r;
    })
})

// Los consejos del campamento (_legend_tips_encounter): Legends los pega todos
// con "\n- " bajo «Here are some tips for you:», y la suma no casa con ningún
// par. Se rehace el texto con cada consejo traducido, una línea en blanco entre
// ellos, la cabecera en color y los términos de juego y los nombres entre
// comillas resaltados (decisión del propietario, QA del 22/10).
local TERMINOS = ["puntos de acción", "puntos de vida", "zona de control", "ventajas", "ventaja",
    "rasgos", "rasgo", "heridas", "herida", "resolución", "fatiga", "iniciativa", "moral",
    "renombre", "séquito", "ambiciones", "ambición", "contratos", "contrato", "coronas",
    "herramientas", "munición", "provisiones", "experiencia", "campamento", "orígenes", "origen", "sangrado"];
local esLetra = @(_c) (_c >= 'a' && _c <= 'z') || (_c >= 'A' && _c <= 'Z') || _c >= 0x80 || _c < 0;
local esCifra = @(_c) _c >= '0' && _c <= '9';
local CIERRA = "[/color]";
// Fuera de cualquier [color]: tantas aperturas como cierres antes de la posición.
local fueraDeColor = function (_antes) {
    local ab = 0, ce = 0, k = 0;
    while ((k = _antes.find("[color=", k)) != null) { ab++; k++; }
    k = 0;
    while ((k = _antes.find(CIERRA, k)) != null) { ce++; k++; }
    return ab == ce;
}
// Cifras sueltas («15%», «+10%», «30»), en _color y fuera de otro [color].
local resaltaCifras = function (_s, _color) {
    local ret = "", i = 0, n = _s.len();
    while (i < n) {
        local c = _s[i];
        if ((esCifra(c) || (c == '+' && i + 1 < n && esCifra(_s[i + 1])))
                && (i == 0 || !(esLetra(_s[i - 1]) || esCifra(_s[i - 1]) || _s[i - 1] == '=' || _s[i - 1] == '#'))
                && fueraDeColor(_s.slice(0, i))) {
            local f = i + 1;
            while (f < n && (esCifra(_s[f]) || ((_s[f] == '.' || _s[f] == ',') && f + 1 < n && esCifra(_s[f + 1])))) f++;
            if (f < n && _s[f] == '%') f++;
            if (f < n && esLetra(_s[f])) { ret += _s.slice(i, f); i = f; continue; }
            ret += "[color=" + _color + "]" + _s.slice(i, f) + CIERRA;
            i = f;
            continue;
        }
        ret += _s.slice(i, i + 1);
        i++;
    }
    return ret;
}
// Con _primera, cada término solo se colorea la primera vez que aparece.
local resalta = function (_s, _color, _terminos = TERMINOS, _primera = false) {
    local abre = "[color=" + _color + "]";
    // «...» entero; luego cada término suelto, con su mayúscula inicial también.
    local ret = "", i = 0;
    while (true) {
        local a = _s.find("«", i), b = a == null ? null : _s.find("»", a);
        if (b == null) break;
        ret += _s.slice(i, a) + abre + _s.slice(a, b + "»".len()) + CIERRA;
        i = b + "»".len();
    }
    _s = ret + _s.slice(i);
    foreach (t in _terminos) {
        local hecho = false;
        foreach (forma in [t, t.slice(0, 1).toupper() + t.slice(1)]) {
            ret = ""; i = 0;
            while (true) {
                local j = _s.find(forma, i);
                if (j == null) break;
                local fin = j + forma.len();
                local antes = _s.slice(0, j);
                local libre = (antes.len() == 0 || !esLetra(antes[antes.len() - 1]))
                    && (fin >= _s.len() || !esLetra(_s[fin]));
                if (libre && !hecho && fueraDeColor(antes)) {
                    ret += _s.slice(i, j) + abre + forma + CIERRA;
                    hecho = _primera;
                }
                else ret += _s.slice(i, fin);
                i = fin;
            }
            _s = ret + _s.slice(i);
        }
    }
    return _s;
}
local colorResalte = @() "getHighlightLightBackgroundValue" in ::Const.UI.Color
    ? ::Const.UI.Color.getHighlightLightBackgroundValue() : "#1e468f";
// Para fondos oscuros (pantalla de eventos), el resalte oscuro de Legends,
// también ajustable en sus ajustes de MSU.
local colorResalteOscuro = @() "getHighlightDarkBackgroundValue" in ::Const.UI.Color
    ? ::Const.UI.Color.getHighlightDarkBackgroundValue() : "#6f91c9";
// Se engancha buildText de la clase base y no createScreens del encuentro: el
// enganche de createScreens no llegaba a la partida (la prueba del 23/10 seguía
// desbordando la pila con el texto inglés). buildText es lo que pasa el texto
// de la pantalla a Rosetta; para los consejos se devuelve el texto ya montado,
// sin pasar por ella, también en los clics siguientes, en los que la pantalla
// ya guarda el castellano.
local CONSEJOS = "Here are some tips for you:", consejos = null;
mod.hook("scripts/encounters/encounter", function (q) {
    // El título de la pantalla no pasa por buildText ni por Rosetta (getUITitle
    // lo devuelve tal cual: «Walking through the market...»).
    q.getUITitle = @(__original) function () { return ::Rosetta._(__original()); }
    // Las filas de resultado («Barbering unlocked in camp»): Rosetta solo
    // traduce las de event y contract. Se copian porque la lista es la de la
    // pantalla y getUIList se llama más de una vez.
    q.getUIList = @(__original) function () {
        local ret = __original();
        foreach (l in ret) {
            if (typeof l.title == "string" && l.title != "") l.title = ::Rosetta._(l.title);
            l.items = l.items.map(function (r) {
                local c = clone r;
                if ("text" in c && typeof c.text == "string") c.text = ::Rosetta._(c.text);
                return c;
            });
        }
        return ret;
    }
    q.buildText = @(__original) function (_text, _full = true) {
        if (typeof _text != "string" || this.m.Type != "encounter.legend_tips_encounter"
                || !(::std.Str.startswith(_text, CONSEJOS) || _text == consejos))
            return __original(_text, _full);
        if (consejos == null) {
            local color = colorResalteOscuro();  // los consejos salen en la pantalla de eventos
            consejos = "[color=" + color + "]" + ::Rosetta._(CONSEJOS) + "[/color]";
            foreach (tip in ::Const.TipOfTheDay) consejos += "\n\n- " + resalta(::Rosetta._(tip), color);
            ::BattleBrothersEs.Hechos[consejos] <- true;  // por si otra vía lo pasa a translate()
        }
        return consejos;
    }
})

// El nombre de las armaduras y cascos por capas une las piezas con " on "
// (legend_armor.nut y legend_helmet.nut, makeName), y las piezas ya llegan en
// castellano por los getters de Rosetta. El corpus lo resolvía con la regla
// "<upgrade:str> on <armor:str>", que casaba con cualquier frase inglesa con un
// " on " dentro; aquí se cambia solo la unión.
foreach (clase in ["scripts/items/legend_armor/legend_armor", "scripts/items/legend_helmets/legend_helmet"])
    mod.hookTree(clase, function (q) {
        q.makeName = @(__original) function () {
            return ::std.Str.replace(__original(), " on ", " sobre ");
        }
    })

// La descripción de esas piezas suma, tras la suya, la frase de cada capa
// (" " + u.getArmorDescription()), un getter que Rosetta no envuelve.
foreach (clase in ["scripts/items/legend_armor/legend_armor_upgrade", "scripts/items/legend_helmets/legend_helmet_upgrade"])
    mod.hookTree(clase, function (q) {
        q.getArmorDescription = @(__original) function () {
            return ::Rosetta._(__original());
        }
    })

// El tooltip táctico de Jimmy's Tooltips (integrado en Legends,
// mod_Jimmys_Tooltips/config/tooltip_helper.nut) pone sus cabeceras en inglés
// y la lista de ventajas con m.Name, que no pasa por los getters de Rosetta, y
// con la inicial ya coloreada aparte, así que ningún par la casa. Aquí se
// cambian las cabeceras (sin los dos puntos sueltos de dos de ellas) y se
// rehace la lista con cada nombre traducido. actor.nut busca la función en la
// tabla en cada llamada, así que basta con sustituirla. En Legends 20 la tabla
// es ::Legends.JimmysTooltips (helper/jimmys_tooltips.nut) y trae además los
// efectos de estado, las inmunidades (la misma lista con la inicial en color)
// y «Item(s) on the ground»; en la 19 era ::ModJimmysTooltips.
local jimmy = "JimmysTooltips" in ::Legends ? ::Legends.JimmysTooltips
    : "ModJimmysTooltips" in getroottable() ? ::ModJimmysTooltips : null;
if (jimmy != null && "modTacticalTooltip" in jimmy) {
    local CABECERAS = {
        "Status perks": "Ventajas de estado", "Usable perks": "Ventajas utilizables", "Perks": "Ventajas",
        "Equipped Items:": "Objetos equipados", "Bags": "Bolsas", "Accessory": "Accesorio", "Ammo": "Munición",
        "Item on ground": "Objeto en el suelo", "Items on ground": "Objetos en el suelo",
        "Item on the ground": "Objeto en el suelo", "Items on the ground": "Objetos en el suelo",
        "Status effects": "Efectos de estado", "Immunities": "Inmunidades",
        "Chance to loot equipment:": "Probabilidad de saquear el equipo"
    };
    local LISTAS = {["ui/icons/perks.png"] = true, ["ui/icons/immunity.png"] = true};
    local INI = "[color=%negative%]", FIN = "[/color]";
    // La inicial en color, como la pone Legends; si es una vocal con tilde, sus dos bytes.
    local inicial = @(s) (s[0] & 0xFF) >= 0xC0 ? 2 : 1;
    local ventajas = function (_text) {
        local nombres = [];
        foreach (trozo in split(_text, ",")) {
            local n = ::std.Str.replace(::std.Str.replace(strip(trozo), INI, ""), FIN, "");
            n = ::Rosetta._(n);
            if (n.len() > 1) nombres.push(INI + n.slice(0, inicial(n)) + FIN + n.slice(inicial(n)));
        }
        return nombres.len() ? ::std.Str.join(", ", nombres) : _text;
    }
    local original = jimmy.modTacticalTooltip;
    jimmy.modTacticalTooltip = function (_tooltip, _targetedWithSkill, _entity) {
        local ret = original(_tooltip, _targetedWithSkill, _entity);
        foreach (fila in ret) {
            // Los efectos de cada herida van en children, donde translateTooltip no entra.
            if ("children" in fila && typeof fila.children == "array")
                foreach (h in fila.children)
                    if (typeof h == "table" && "text" in h && typeof h.text == "string") h.text = ::Rosetta._(h.text);
            if (!("text" in fila) || typeof fila.text != "string") continue;
            local t = fila.text;
            if (::std.Str.startswith(t, "[u][size=14]") && ::std.Str.endswith(t, "[/size][/u]")) {
                local titulo = t.slice(12, -11);
                if (titulo in CABECERAS) fila.text = "[u][size=14]" + CABECERAS[titulo] + "[/size][/u]";
            } else if ("icon" in fila && fila.icon in LISTAS && t.find(INI) == 0) {
                fila.text = ventajas(t);
            } else if (t.find(" Ammo: ") != null || ::std.Str.endswith(t, " Ammo: infinite")) {
                fila.text = ::std.Str.replace(::std.Str.replace(t, " Ammo: infinite", " Munición: infinita"), " Ammo: ", " Munición: ");
            }
        }
        return ret;
    }
}

// Las descripciones de las tiendas del campamento son bloques de texto plano
// (salvo la cocina, que ya trae algo de color). Con el criterio del propietario
// (QA del 23/10: solo color, sin tocar la redacción), se traducen aquí y se les
// resaltan las cifras y los recursos y términos de juego. El texto ya hecho se
// apunta para que el enganche de tooltips de Rosetta no lo vuelva a recorrer.
local TERMINOS_CAMPAMENTO = clone TERMINOS;
TERMINOS_CAMPAMENTO.extend(["medicinas", "medicina", "comida", "vendas", "durabilidad",
    "trasfondos", "trasfondo", "runas", "tiendas mejoradas", "tienda mejorada"]);
mod.hookTree("scripts/entity/world/camp/camp_building", function (q) {
    q.getTooltip = @(__original) function () {
        local ret = __original();
        foreach (fila in ret)
            if (fila.type == "description" && typeof fila.text == "string") {
                local s = ::Rosetta._(fila.text);
                if (s == fila.text) continue;  // sin par: se deja a Rosetta
                s = resaltaCifras(resalta(s, colorResalte(), TERMINOS_CAMPAMENTO, true), ::Const.UI.Color.PositiveValue);
                ::BattleBrothersEs.Hechos[s] <- true;
                fila.text = s;
            }
        return ret;
    }
})

// La contratación del séquito de Legends pide los requisitos a
// getRequirementsForUI (hooks/retinue/follower.nut), no a getRequirements, que
// es el que traduce el caso 10 de los hooks. Los textos con cifras ya llegan
// compuestos (UpdateText en evaluate) y los cubren los pares y patrones del
// corpus; el método devuelve clones, así que se puede escribir en ellos.
::mods_hookBaseClass("retinue/follower", function (o) {
    o = nivelConId(o);
    if (o == null || !("getRequirementsForUI" in o)) return;
    envuelveSq(o, "getRequirementsForUI", @(getReq) function () {
        local ret = getReq.call(this);
        foreach (r in ret) if ("Text" in r) r.Text = ::Rosetta._(r.Text);
        return ret;
    })
})

// El oponente más poderoso del obituario se guarda con su nombre inglés
// (getKilledName al morir el enemigo); en las partidas guardadas ya está
// escrito, así que se traduce al consultar el tooltip. Legends reescribe
// getRosterTooltip del jugador y del caído con mods_hookExactClass.
foreach (c in ["entity/tactical/player", "entity/tactical/player_corpse_stub"])
    ::mods_hookNewObject(c, function (o) {
        envuelveSq(o, "getRosterTooltip", @(f) function () {
            local s = this.m.LifetimeStats;
            if ("MostPowerfulVanquished" in s && s.MostPowerfulVanquished != "")
                s.MostPowerfulVanquished = ::Rosetta._(s.MostPowerfulVanquished);
            return f.call(this);
        })
    })

// modGetHitFactors (hooks/skills/skill.nut de Legends) reescribe filas de la
// probabilidad de golpe como "<color>N%</color> <descripción>" y usa la
// descripción inglesa de clave: se traduce la descripción después.
::mods_hookBaseClass("skills/skill", function (o) {
    o = nivelConId(o);
    if (o == null || !("modGetHitFactors" in o)) return;
    envuelveSq(o, "modGetHitFactors", @(f) function (_ret, _targetTile) {
        local ret = f.call(this, _ret, _targetTile);
        foreach (fila in ret) {
            if (typeof fila != "table" || !("text" in fila) || typeof fila.text != "string") continue;
            local s = fila.text, i = s.find("[/color] ");
            fila.text = s.find("[color=") == 0 && i != null ? s.slice(0, i + 9) + ::Rosetta._(s.slice(i + 9)) : ::Rosetta._(s);
        }
        return ret;
    })
})

// La ficha de una situación del pueblo suma los oficios que trae: «More likely
// recruits: Witchhunter, Beast Slayer». La suma no tiene par; cada oficio, sí.
local RECLUTAS = "More likely recruits: ";
mod.hookTree("scripts/entity/world/settlements/situations/situation", function (q) {
    q.getTooltip = @(__original) function () {
        local ret = __original();
        foreach (fila in ret) {
            if (typeof fila != "table" || !("text" in fila) || typeof fila.text != "string" || fila.text.find(RECLUTAS) != 0) continue;
            local oficios = ::std.Str.split(", ", fila.text.slice(RECLUTAS.len())).map(@(o) ::Rosetta._(o));
            fila.text = "Reclutas más probables: " + oficios.reduce(@(a, b) a + ", " + b);
        }
        return ret;
    }
})

// Los libros de habilidad se llaman "<libro> <grupo>" («Astrology and Tarot
// Readings: Trained»); la suma no casa con ningún par.
mod.hookTree("scripts/items/misc/legend_skill_book", function (q) {
    q.getName = @(__original) function () {
        local ret = __original(), libro = this.m.BookName, grupo = this.m.PerkGroupSelection;
        if (libro == "" || typeof grupo != "string" || ret != libro + " " + grupo) return ret;
        return ::Rosetta._(libro) + " " + (grupo in GRUPOS ? GRUPOS[grupo] : ::Rosetta._(grupo));
    }
})

// La comprobación de lugares legendarios de Legends
// (legend_legendary_locations_check_event) suma la cabecera, un lugar por
// línea y el cierre, y ninguna regla casa con la suma: se traduce línea a
// línea. Va a la instancia: la pantalla y su start se crean en create().
::mods_hookNewObject("events/events/legends/legend_legendary_locations_check_event", function (o) {
    foreach (s in o.m.Screens)
        if (s.ID == "A" && "start" in s) {
            local start = s.start;
            s.start = function (_event) {
                start.call(this, _event);
                if (typeof this.Text != "string") return;
                local t = ::std.Str.join("\n", porLineas(this.Text).map(@(l) l == "" ? l : ::Rosetta._(l)));
                ::BattleBrothersEs.Hechos[t] <- true;
                this.Text = t;
            }
        }
})
