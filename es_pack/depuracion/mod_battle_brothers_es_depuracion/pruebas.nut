// La página «Pruebas» de los ajustes de mods: botones para llegar pronto a lo
// que hay que ver. Hacen falta una campaña abierta y una partida de pruebas,
// porque lo que cambian se queda en ella.
//
// Nada de esto desbloquea logros: el dinero y el renombre se escriben directos,
// sin addMoney ni addBusinessReputation, y con este zip puesto la función que
// los concede queda anulada, porque los concedería el siguiente contrato.
if ("updateAchievement" in getroottable()) ::updateAchievement = function (...) {};

local ID = "mod_battle_brothers_es_depuracion";
local pagina = ::MSU.Class.Mod(ID, "1.3.0", "Battle Brothers en Español (depuración)").ModSettings.addPage("Pruebas", "Pruebas");

local avisa = @(_t) ::logInfo("[es-pruebas] " + _t);
local boton = function (_id, _nombre, _texto, _hace) {
    pagina.addButtonSetting(_id, null, _nombre, _texto).addCallback(function (_data = null) {
        if (!("Assets" in ::World) || ::World.Assets == null || ::World.getPlayerRoster().getSize() == 0)
            return ::logWarning("[es-pruebas] " + _id + ": no hay campaña abierta");
        try { _hace(); avisa(_id + ": hecho"); }
        catch (e) { ::logError("[es-pruebas] " + _id + ": " + e); }
    });
};

// ---- Preparar la partida -------------------------------------------------

// Veinte piezas al azar entre todas las del juego y los mods. Se entregan solo
// las acabadas: las plantillas de las que heredan no tienen nombre, icono o id, y
// una (legend_named_glove) cerró el juego el 28/12 al arrastrarla. Con Legends
// se saltan las armaduras y yelmos de una pieza, que allí van por capas.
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
            pieza.onAddedToStash("");  // aquí se le pone el nombre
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

// ---- Batería de textos ---------------------------------------------------
// Pide al juego el nombre y la ficha de todo lo que encuentra, por las mismas
// funciones que la interfaz, y escribe el resultado en el log, una línea por
// cosa: «[es-bateria] grupo | id | texto | texto...». No cambia la partida:
// nada de lo que crea se mete en el inventario ni en un personaje.

local plano = @(_t) ::std.Str.replace(::std.Str.replace(::std.Str.replace("" + _t, "\r", "(CR)"), "\n", " / "), "<", "(");
local anota = function (_grupo, _id, _textos) {
    local linea = "";
    foreach (t in _textos) if (t != null && t != "") linea += " | " + plano(t);
    if (linea != "") ::logInfo("[es-bateria] " + _grupo + " | " + _id + linea);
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
// La ficha como la ve el jugador: Legends pasa cada línea por ::Legends.tooltip
// (patchTooltip, en su tooltip_events) y después la recoge Rosetta. Los edificios
// tienen por ficha una cadena, y algunos ninguna.
local _ = ::Rosetta._;
local compuesto = @(_t, _con = []) "Legends" in getroottable() && "tooltip" in ::Legends ? ::Legends.tooltip(_t, _con) : _t;
local ficha = function (_que, _conNombre = false) {
    local ret = _conNombre ? [_(_que.getName())] : [], filas = _que.getTooltip();
    if (typeof filas == "string") ret.push(_(filas));
    if (typeof filas != "array") return ret;
    foreach (fila in filas) if (typeof fila == "table" && "text" in fila && typeof fila.text == "string")
        fila.text = compuesto(fila.text, "param" in fila ? fila.param : []);
    ret.extend(textosDe(::Rosetta.translateTooltip(filas)));
    return ret;
};
local eventos = @() ::TooltipScreen.m.TooltipEvents;

local GRUPOS = [
    ["objeto", function (_prueba) {
        foreach (ruta in ::IO.enumerateFiles("scripts/items/")) { local f = ruta; _prueba(f, function () {
            local it = ::new(f), nombres = [];
            if (!("getTooltip" in it) || !("getName" in it)) return [];
            // Las piezas famosas sortean el nombre: cuatro sorteos.
            if ("isItemType" in it && it.isItemType(::Const.Items.ItemType.Named))
                for (local i = 0; i < 4; i++) {
                    it.m.Name = "";
                    it.onAddedToStash("");
                    nombres.push(it.getName());
                }
            nombres.extend(ficha(it, true));
            return nombres;
        }); }
    }],
    ["ventaja", function (_prueba) {
        // Sin preguntar a la interfaz, que solo sabe de las que tiene el personaje.
        foreach (p in ::Const.Perks.PerkDefObjects) if (p != null) {
            local v = p;
            _prueba(v.ID, function () {
                local es = ::Rosetta.translatePerk(clone v);
                return [es.Name, _(compuesto(es.Tooltip))];
            });
        }
    }],
    ["habilidad", function (_prueba) {
        // Se le presta el personaje para que calcule sus cifras, sin dársela.
        local bro = ::World.getPlayerRoster().getAll()[0];
        foreach (ruta in ::IO.enumerateFiles("scripts/skills/")) { local f = ruta; _prueba(f, function () {
            local h = ::new(f);
            if (!("getTooltip" in h) || !("setContainer" in h)) return [];
            h.setContainer(bro.getSkills());
            local ret = [_(h.getName()), _(h.getDescription())];
            try { ret.extend(ficha(h)); } catch (e) { ret.push("(sin ficha: " + e + ")"); }
            h.setContainer(null);
            return ret;
        }); }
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
    ["asentamiento", function (_prueba) {
        foreach (s in ::World.EntityManager.getSettlements()) {
            local a = s;
            _prueba(a.getName(), @() ficha(a));
            foreach (x in a.getSituations()) { local y = x; _prueba(a.getName() + "/situación", @() ficha(y)); }
            foreach (x in a.m.Buildings) if (x != null) { local y = x; _prueba(a.getName() + "/edificio", @() ficha(y, true)); }
            foreach (x in a.getAttachedLocations()) { local y = x; _prueba(a.getName() + "/ubicación", @() ficha(y)); }
        }
    }],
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
        foreach (a in ::World.Ambitions.m.Ambitions) { local x = a; _prueba(x.getID(), @() [_(x.getButtonText()), "ambicion" in ::BattleBrothersEs ? ::BattleBrothersEs.ambicion(x.getUIText()) : _(x.getUIText()), _(x.getTooltipText())]); }
    }],
    ["origen", function (_prueba) {
        foreach (o in ::Const.ScenarioManager.getScenariosForUI()) { local x = o; _prueba(x.ID, @() [_(x.Name), _(x.Description)]); }
    }],
];

boton("Bateria", "Batería de textos", "Recorre objetos, ventajas, habilidades, mapa y demás, y lo deja en el log. El juego se queda parado mientras dura.", function () {
    foreach (g in GRUPOS) {
        local grupo = g[0], bien = 0, mal = 0;
        ::logInfo("[es-bateria] " + grupo + ": empieza");
        local prueba = function (_id, _textos) {
            try { anota(grupo, _id, _textos()); bien++; }
            catch (e) { mal++; ::logInfo("[es-bateria-fallo] " + grupo + " | " + _id + " | " + e); }
        };
        try { g[1](prueba); }
        catch (e) { ::logError("[es-bateria] " + grupo + " se cortó: " + e); }
        ::logInfo("[es-bateria] " + grupo + ": " + bien + " bien, " + mal + " con fallo");
    }
});
