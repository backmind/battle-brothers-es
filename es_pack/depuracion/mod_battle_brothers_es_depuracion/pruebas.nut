// La página «Pruebas» de los ajustes de mods: botones para llegar pronto a lo
// que hay que ver. Hacen falta una campaña abierta y una partida de pruebas,
// porque lo que cambian se queda en ella.
//
// Nada de esto desbloquea logros: el dinero y el renombre se escriben directos,
// sin addMoney ni addBusinessReputation, y con este zip puesto la función que
// los concede queda anulada, porque los concedería el siguiente contrato.
if ("updateAchievement" in getroottable()) ::updateAchievement = function (...) {};

local ID = "mod_battle_brothers_es_depuracion";
local pagina = ::MSU.Class.Mod(ID, "1.2.0", "Battle Brothers en Español (depuración)").ModSettings.addPage("Pruebas", "Pruebas");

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

// Piezas reales, no las plantillas de las que heredan: legend_named_glove, sin
// nombre ni icono, cerró el juego el 28/12 al arrastrarla. Lo comprueba un test.
local PIEZAS = [
    "weapons/named/legend_named_flamberge", "weapons/named/legend_named_lute", "weapons/named/legend_named_longsword",
    "weapons/named/legend_named_warhammer", "weapons/named/named_axe", "weapons/named/named_dagger",
    "weapons/named/named_crossbow", "weapons/named/named_spear", "weapons/named/named_javelin",
    "shields/named/named_dragon_shield", "shields/named/named_buckler_shield",
    "accessory/gloves/legend_cestus_item_named",
    "legend_armor/chain/legend_armor_hauberk_full_named", "legend_armor/plate/legend_armor_scale_coat_named",
    "legend_armor/cloth/legend_armor_gambeson_named",
    "legend_helmets/helm/legend_helmet_sallet_named", "legend_helmets/helm/legend_helmet_barbute_named",
];
local daPiezas = function () {
    local bolsa = ::World.Assets.getStash();
    foreach (p in PIEZAS) {
        try {
            local pieza = ::new("scripts/items/" + p);
            pieza.onAddedToStash("");  // aquí se le pone el nombre
            if (pieza.getName() == "" || pieza.getIcon() == "") throw "sin nombre o sin icono";
            if (!bolsa.hasEmptySlot()) { avisa("inventario lleno: no caben más piezas"); return; }
            bolsa.add(pieza);
        } catch (e) { avisa("sin " + p + ": " + e); }  // las de Legends, cuando no está
    }
};

boton("Preparar", "Preparar la compañía", "40.000 coronas, 3.000 de renombre, cinco puntos de ventaja para cada hermano y piezas con nombre.", function () {
    ::World.Assets.m.Money += 40000;
    ::World.Assets.m.BusinessReputation += 3000;
    foreach (bro in ::World.getPlayerRoster().getAll()) bro.m.PerkPoints += 5;
    daPiezas();
    ::World.State.updateTopbarAssets();
});
boton("Piezas", "Dar piezas con nombre", "Otra tanda, con otros nombres.", daPiezas);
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
// Nombre y ficha juntos. extend() no devuelve la lista en el Squirrel del juego.
local ficha = function (_que, _conNombre = false) {
    local ret = _conNombre ? [_que.getName()] : [];
    ret.extend(textosDe(::Rosetta.translateTooltip(_que.getTooltip())));
    return ret;
};
local eventos = @() ::TooltipScreen.m.TooltipEvents;

local GRUPOS = [
    ["objeto", function (_prueba) {
        foreach (ruta in ::IO.enumerateFiles("scripts/items/")) { local f = ruta; _prueba(f, function () {
            local it = ::new(f), nombres = [];
            if (!("getTooltip" in it) || !("getName" in it)) return [];
            // Las piezas famosas sortean el nombre: cuatro sorteos.
            if ("NameList" in it.m && it.m.NameList.len() > 0)
                for (local i = 0; i < 4; i++) {
                    it.m.Name = "";
                    it.onAddedToStash("");
                    nombres.push(it.getName());
                }
            else nombres.push(it.getName());
            nombres.extend(ficha(it));
            return nombres;
        }); }
    }],
    ["ventaja", function (_prueba) {
        local bro = ::World.getPlayerRoster().getAll()[0];
        foreach (p in ::Const.Perks.PerkDefObjects) if (p != null) {
            local id = p.ID;
            _prueba(id, @() textosDe(eventos().onQueryUIPerkTooltipData(bro.getID(), id)));
        }
    }],
    ["habilidad", function (_prueba) {
        // Se le presta el personaje para que calcule sus cifras, sin dársela.
        local bro = ::World.getPlayerRoster().getAll()[0];
        foreach (ruta in ::IO.enumerateFiles("scripts/skills/")) { local f = ruta; _prueba(f, function () {
            local h = ::new(f);
            if (!("getTooltip" in h) || !("setContainer" in h)) return [];
            h.setContainer(bro.getSkills());
            local ret = [h.getName(), h.getDescription()];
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
            _prueba("" + x.getID(), @() [x.getName(), x.getMotto(), x.getDescription()]);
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
                local ret = [x.getName(), x.getDescription()];
                ret.extend(x.getEffects());
                foreach (r in x.getRequirements()) ret.push(r.Text);
                return ret;
            });
        }
    }],
    ["ambición", function (_prueba) {
        foreach (a in ::World.Ambitions.m.Ambitions) { local x = a; _prueba(x.getID(), @() [x.getButtonText(), x.getUIText(), x.getTooltipText()]); }
    }],
    ["origen", function (_prueba) {
        foreach (o in ::Const.ScenarioManager.getScenariosForUI()) { local x = o; _prueba(x.ID, @() [x.Name, x.Description]); }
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
