// The "Pruebas" (tests) page of the mod settings: buttons to get quickly to what
// has to be looked at. They need an open campaign, and one kept for testing,
// because what they change stays in it.
//
// None of this unlocks achievements: money and renown are written directly, without
// addMoney or addBusinessReputation, and while this zip is installed the function
// that grants them is disabled, because the next contract would grant them.
if ("updateAchievement" in getroottable()) ::updateAchievement = function (...) {};

local ID = "mod_battle_brothers_es_depuracion";
local pagina = ::MSU.Class.Mod(ID, "1.4.5", "Battle Brothers en Español (depuración)").ModSettings.addPage("Pruebas", "Pruebas");

local avisa = @(_t) ::logInfo("[es-pruebas] " + _t);
local boton = function (_id, _nombre, _texto, _hace) {
    pagina.addButtonSetting(_id, null, _nombre, _texto).addCallback(function (_data = null) {
        if (!("Assets" in ::World) || ::World.Assets == null || ::World.getPlayerRoster().getSize() == 0)
            return ::logWarning("[es-pruebas] " + _id + ": no hay campaña abierta");
        try { _hace(); avisa(_id + ": hecho"); }
        catch (e) { ::logError("[es-pruebas] " + _id + ": " + e); }
    });
};

// ---- Setting up the campaign ---------------------------------------------

// Twenty random items out of all those in the game and the mods. Only finished ones
// are given: the templates they inherit from have no name, icon or id, and one of
// them (legend_named_glove) crashed the game on 28 Dec when it was dragged. With
// Legends, one-piece armors and helmets are skipped, because there they go in
// layers.
local daPiezas = function () {
    local bolsa = ::World.Assets.getStash(), rutas = [], dadas = 0;
    foreach (f in ::IO.enumerateFiles("scripts/items/"))
        if (f.find("named") != null && !("Legends" in getroottable() && (f.find("items/armor/") != null || f.find("items/helmets/") != null)))
            rutas.push(f);
    while (dadas < 20 && rutas.len() > 0) {
        if (!bolsa.hasEmptySlot()) { avisa("inventario lleno: no caben más piezas"); return; }
        local i = ::Math.rand(0, rutas.len() - 1), f = rutas[i];
        rutas.remove(i);
        try {
            local pieza = ::new(f);
            if (!pieza.isItemType(::Const.Items.ItemType.Named)) continue;
            pieza.onAddedToStash("");  // the name is set here
            if (pieza.getName() == "" || pieza.getIcon() == "" || pieza.getID() == "") continue;
            bolsa.add(pieza);
            avisa("pieza: " + f + " | " + pieza.getName());
            dadas++;
        } catch (e) { avisa("sin " + f + ": " + e); }
    }
};

boton("Preparar", "Preparar la compañía", "40.000 coronas, 3.000 de renombre, cinco puntos de ventaja para cada hermano y piezas con nombre.", function () {
    ::World.Assets.m.Money += 40000;
    ::World.Assets.m.BusinessReputation += 3000;
    foreach (bro in ::World.getPlayerRoster().getAll()) bro.m.PerkPoints += 5;
    daPiezas();
    ::World.State.updateTopbarAssets();
});
boton("Piezas", "Dar piezas con nombre", "Veinte al azar entre todas las que hay: armas, escudos, armaduras, yelmos y accesorios.", daPiezas);
boton("Casas", "Enemistar o reconciliar a las casas nobles", "La primera vez las enfada; la siguiente, las reconcilia.", function () {
    local casas = ::World.FactionManager.getFactionsOfType(::Const.FactionType.NobleHouse), enfada = false;
    foreach (c in casas) if (c.getPlayerRelation() > 25.0) enfada = true;
    foreach (c in casas) c.addPlayerRelation(enfada ? -70.0 : 60.0, "Botón de pruebas");
    avisa(enfada ? "casas enemistadas" : "casas reconciliadas");
});
if (::Hooks.hasMod("mod_stronghold"))
    boton("Stronghold", "Abaratar Stronghold", "Precios a una milésima y sin renombre mínimo, hasta cerrar el juego. No toca tus ajustes.", function () {
        ::Stronghold.GeneralSettings.PriceMult = 1;
        ::Stronghold.Misc.RenownCost = 0;
    });

// The Sellswords content shown in the screenshots: some weapons, the perk Apuntar
// (Take Aim) in the tree and the introduction of La Hoja (the Blade), which works
// for any company. An event does not open with a menu in front: it waits until the
// player is back on the map.
if (::Hooks.hasMod("mod_sellswords")) {
    local vez = 0, presenta = null;
    presenta = function (_vez) {
        // The button has been pressed again, or there is no campaign any more.
        if (_vez != vez || !("State" in ::World) || ::World.State == null || ::World.State.isNull()) return;
        local pantalla = ::World.State.getEventScreen();
        if (::World.State.getMenuStack().hasBacksteps() || pantalla.isVisible() || pantalla.isAnimating())
            ::Time.scheduleEvent(::TimeUnit.Real, 500, presenta, _vez);
        else avisa("La Hoja: " + (::World.Events.fire("event.ssu_blade_scenario_intro") ? "presentada" : "no se ha podido abrir"));
    };
    boton("Capturas", "Preparar capturas de Sellswords", "Tres armas legendarias, tres de acero higgariano y un arcabuz al inventario, y la ventaja Apuntar en la primera fila de cada hermano. Al volver al mapa se abre la presentación de La Hoja.", function () {
        local bolsa = ::World.Assets.getStash();
        foreach (f in ["legendary/ssu_legendary_dagger", "legendary/ssu_legendary_flail", "legendary/ssu_legendary_axe", "ssu_arquebus",
                       "higgarian/ssu_higgarian_sword_fencing", "higgarian/ssu_higgarian_whip", "higgarian/ssu_higgarian_axe_polearm"]) {
            local arma = ::new("scripts/items/weapons/" + f);
            if (bolsa.getItemByID(arma.getID()) != null) continue;
            if (!bolsa.hasEmptySlot()) { avisa("inventario lleno: no caben más armas"); break; }
            bolsa.add(arma);
        }
        foreach (bro in ::World.getPlayerRoster().getAll()) bro.getBackground().addPerk(::Legends.Perk.SsuTakeAim, 0);
        presenta(++vez);
    });
}

// ---- Text battery --------------------------------------------------------
// Asks the game for the name and the tooltip of everything it finds, through the
// same functions as the interface, and writes the result to the log, one line per
// thing: "[es-bateria] grupo | id | texto | texto...". For what can only be read
// raw (events, contracts, string tables) it writes down what has no translation. It
// does not change the campaign: nothing it creates is put in the stash, on a
// character or in the world. The log is read with es_pack/tools/lee_bateria.py.
//
// No `"getTooltip" in objeto` here: with the game's objects it gives false if the
// function is inherited, and the 1,547 skills came out empty on 28 Dec with no
// warning at all. The function is just called. That is why each group also counts
// the empty ones.

local cambia = @(_t, _de, _a) ::std.Str.replace(_t, _de, _a);
local plano = @(_t) cambia(cambia(cambia(cambia("" + _t, "\r", "(CR)"), "\n", "\\n"), "&", "&amp;"), "<", "&lt;");
local anota = function (_grupo, _id, _textos) {
    local linea = "";
    foreach (t in _textos) if (t != null && t != "") linea += " | " + plano(t);
    if (linea != "") ::logInfo("[es-bateria] " + _grupo + " | " + _id + linea);
    return linea != "";
};
local textosDe = null;
textosDe = function (_ficha) {
    local ret = [];
    if (typeof _ficha != "array") return ret;
    foreach (fila in _ficha) {
        if (typeof fila != "table") continue;
        if ("text" in fila && typeof fila.text == "string") ret.push(fila.text);
        if ("children" in fila) ret.extend(textosDe(fila.children));
    }
    return ret;
};
// The tooltip as the player sees it: Legends passes each line through
// ::Legends.tooltip (patchTooltip, in its tooltip_events) and then Rosetta picks it
// up. Buildings have a string as their tooltip, and some have none.
local _ = ::Rosetta._;
local compuesto = @(_t, _con = []) "Legends" in getroottable() && "tooltip" in ::Legends ? ::Legends.tooltip(_t, _con) : _t;
local ficha = function (_que, _conNombre = false, _filas = null) {
    local ret = _conNombre ? [_(_que.getName())] : [], filas = _filas != null ? _filas : _que.getTooltip();
    if (typeof filas == "string") ret.push(_(filas));
    if (typeof filas != "array") return ret;
    foreach (fila in filas) if (typeof fila == "table" && "text" in fila && typeof fila.text == "string")
        fila.text = compuesto(fila.text, "param" in fila ? fila.param : []);
    ret.extend(textosDe(::Rosetta.translateTooltip(filas)));
    return ret;
};
local eventos = @() ::TooltipScreen.m.TooltipEvents;
// The strings inside a table, at any depth, that stay as they were when translated.
local sinTraducir = null;
sinTraducir = function (_x, _ret, _fondo = 0) {
    if (typeof _x == "string") { if (_x != "" && _(_x) == _x) _ret.push(_x); }
    else if ((typeof _x == "table" || typeof _x == "array") && _fondo < 6)
        foreach (y in _x) sinTraducir(y, _ret, _fondo + 1);
    return _ret;
};
// The screens of an event, a contract or an encounter, raw: the template is
// translated before it is filled in. What its start() adds is not here.
local pantallas = function (_x) {
    local ret = [];
    foreach (s in _x.m.Screens) {
        foreach (k in ["Title", "Text"]) if (k in s) sinTraducir(s[k], ret);
        if ("Options" in s) foreach (o in s.Options) if ("Text" in o) sinTraducir(o.Text, ret);
    }
    return ret;
};
local porFichero = @(_carpeta, _hace) function (_prueba) {
    local rutas = ::IO.enumerateFiles(_carpeta);
    if (rutas != null) foreach (ruta in rutas) { local f = ruta; _prueba(f, @() _hace(::new(f))); }
};

// What touches the most game code (skills, contracts) goes at the end: if something
// crashed the game, everything before it would already be in the log.
local GRUPOS = [
    ["objeto", porFichero("scripts/items/", function (_it) {
        local nombres = [];
        // Famed items draw their name at random: four draws.
        if (_it.isItemType(::Const.Items.ItemType.Named))
            for (local i = 0; i < 4; i++) {
                _it.m.Name = "";
                _it.onAddedToStash("");
                nombres.push(_it.getName());
            }
        nombres.extend(ficha(_it, true));
        return nombres;
    })],
    ["ventaja", function (_prueba) {
        // Without asking the interface, which only knows about the ones the
        // character has. PerkDefObjects belongs to Legends. In all other cases they
        // are in LookupMap.
        foreach (p in "PerkDefObjects" in ::Const.Perks ? ::Const.Perks.PerkDefObjects : ::Const.Perks.LookupMap) if (p != null) {
            local v = p;
            _prueba(v.ID, function () {
                local es = ::Rosetta.translatePerk(clone v);
                return [es.Name, _(compuesto(es.Tooltip))];
            });
        }
    }],
    ["personaje", function (_prueba) {
        foreach (bro in ::World.getPlayerRoster().getAll()) {
            local id = bro.getID();
            foreach (h in bro.getSkills().m.Skills) if (!h.isHidden()) {
                local hid = h.getID();
                _prueba(bro.getNameOnly() + "/" + hid, @() textosDe(eventos().onQueryStatusEffectTooltipData(id, hid)));
            }
        }
    }],
    ["interfaz", function (_prueba) {
        local id = ::World.getPlayerRoster().getAll()[0].getID();
        foreach (x in ::BattleBrothersEsInterfaz) { local cual = x; _prueba(cual, @() textosDe(eventos().onQueryUIElementTooltipData(id, cual, null))); }
    }],
    ["asentamiento", function (_prueba) {
        foreach (s in ::World.EntityManager.getSettlements()) {
            local a = s;
            _prueba(a.getName(), @() ficha(a));
            foreach (x in a.m.Buildings) if (x != null) { local y = x; _prueba(a.getName() + "/edificio", @() ficha(y, true)); }
            foreach (x in a.getAttachedLocations()) { local y = x; _prueba(a.getName() + "/ubicación", @() ficha(y)); }
        }
    }],
    // All the ones that exist, not only those on the map today.
    ["situación", porFichero("scripts/entity/world/settlements/situations/", @(_s) ficha(_s, true))],
    ["lugar", function (_prueba) {
        foreach (l in ::World.EntityManager.getLocations()) { local x = l; _prueba("" + x.getTypeID(), @() ficha(x)); }
    }],
    ["facción", function (_prueba) {
        foreach (f in ::World.FactionManager.getFactions()) if (f != null) {
            local x = f;
            _prueba("" + x.getID(), @() [_(x.getName()), _(x.getMotto()), _(x.getDescription())]);
            foreach (u in x.getUnits()) { local y = u; _prueba("grupo", @() ficha(y)); }
        }
    }],
    ["receta", function (_prueba) {
        foreach (b in ::World.Crafting.m.Blueprints) { local x = b; _prueba(x.getID(), @() ficha(x, true)); }
    }],
    ["séquito", function (_prueba) {
        foreach (f in ::World.Retinue.m.Followers) {
            local x = f;
            _prueba(x.getID(), function () {
                local ret = [_(x.getName()), _(x.getDescription())];
                foreach (e in x.getEffects()) ret.push(_(e));
                foreach (r in x.getRequirements()) ret.push(_(r.Text));
                return ret;
            });
        }
    }],
    ["ambición", function (_prueba) {
        foreach (a in ::World.Ambitions.m.Ambitions) {
            local x = a;
            _prueba(x.getID(), @() [_(x.getButtonText()), _(x.getUIText()), _(x.getTooltipText()), _(x.getSuccessText())]);
        }
    }],
    ["origen", function (_prueba) {
        foreach (o in ::Const.ScenarioManager.getScenariosForUI()) { local x = o; _prueba(x.ID, @() [_(x.Name), _(x.Description)]); }
    }],
    // The tooltips that mods register in MSU: the Reforged concepts and the simple
    // ones. The rest ask for a specific character or item.
    ["concepto", function (_prueba) {
        local recorre = null;
        recorre = function (_tabla, _ruta) {
            foreach (k, v in _tabla) {
                local x = v, ruta = _ruta + "." + k;
                if (typeof x == "table") recorre(x, ruta);
                else if (typeof x == "instance" && (x instanceof ::MSU.Class.BasicTooltip || ruta.find(".Concept.") != null))
                    _prueba(ruta, @() ficha(null, false, x.getUIData({ExtraData = null})));
            }
        };
        foreach (id, tabla in ::MSU.System.Tooltips.Mods) recorre(tabla, id);
    }],
    ["ajuste", function (_prueba) {
        foreach (a in ::MSU.System.ModSettings.getAllElementsAsArray()) {
            local x = a;
            _prueba(x.getID(), @() [x.getName() != x.getID() ? _(x.getName()) : "", _(x.getDescription())]);
        }
    }],
    ["cadenas", function (_prueba) {
        foreach (k, v in ::Const.Strings) { local x = v; _prueba(k, @() sinTraducir(x, [])); }
    }, true],
    ["evento", function (_prueba) {
        foreach (e in ::World.Events.m.Events) { local x = e; _prueba(x.getID(), @() pantallas(x)); }
    }, true],
    ["habilidad", function (_prueba) {
        // The character is lent to the skill so that it can work out its figures,
        // without giving the skill to the character.
        local de = ::World.getPlayerRoster().getAll()[0].getSkills();
        porFichero("scripts/skills/", function (_h) {
            _h.setContainer(de);
            // A background writes its story the first time it is used.
            if (_h.isType(::Const.SkillType.Background)) _h.buildDescription();
            local ret = [_(_h.getName()), _(_h.getDescription())];
            try { ret.extend(ficha(_h)); } catch (e) { ret.push("(sin ficha: " + e + ")"); }
            _h.setContainer(null);
            return ret;
        })(_prueba);
    }],
    ["contrato", porFichero("scripts/contracts/contracts/", pantallas), true],
    ["encuentro", porFichero("scripts/encounters/", pantallas), true]
];
if (::Hooks.hasMod("mod_dynamic_perks"))
    GRUPOS.insert(2, ["grupo de ventajas", function (_prueba) {
        foreach (g in ::DynamicPerks.PerkGroups.getAll()) { local x = g; _prueba(x.getID(), @() ficha(x)); }
    }]);

// A group with the third value set writes only what fails: coming out empty is the
// good result. In the others, a group that is all empty means that nothing was
// looked at.
boton("Bateria", "Batería de textos", "Recorre objetos, ventajas, habilidades, interfaz, mapa, eventos, contratos y demás, y lo deja en el log. El juego se queda parado mientras dura.", function () {
    foreach (g in GRUPOS) {
        local grupo = g[0], bien = 0, vacios = 0, mal = 0;
        ::logInfo("[es-bateria] " + grupo + ": empieza");
        local prueba = function (_id, _textos) {
            try { if (anota(grupo, _id, _textos())) bien++; else vacios++; }
            catch (e) { mal++; ::logInfo("[es-bateria-fallo] " + grupo + " | " + _id + " | " + e); }
        };
        try { g[1](prueba); }
        catch (e) { ::logError("[es-bateria] " + grupo + " se cortó: " + e); }
        ::logInfo("[es-bateria] " + grupo + ": " + bien + " con texto, " + vacios + (g.len() > 2 ? " sin nada pendiente, " : " vacíos, ") + mal + " con fallo");
    }
});
