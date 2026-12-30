// Enganche con Stronghold. Lo incluye el preload desde su cola tardía, solo si
// Stronghold está y después de Rosetta, porque envuelve por fuera dos
// funciones que Rosetta ya envolvió para traducir.
//
// «Stronghold» es a la vez el nombre del mod, que se queda en inglés, y el
// nivel 4 de la base, que es «Bastión». El corpus solo puede dar una
// traducción a la cadena suelta, y da la del nivel, que sale en muchos más
// sitios. Aquí se devuelve el nombre del mod a los dos sitios donde lo es: la
// pestaña de la pantalla de ajustes de MSU y el título del botón de la
// comitiva («Click here to learn more about Stronghold.»).
local mod = ::Hooks.getMod("mod_battle_brothers_es");
local id = ::Stronghold.ID;

//
// Dos textos comparten literal con Legends y piden otro castellano: «Collector»
// es allí un rasgo de las casas nobles (Coleccionista) y aquí el edificio que
// reúne plantas y restos de criaturas (Recolector); «Incoming!» es allí una
// habilidad (¡A cubierto!) y aquí el aviso de un ataque (¡Ahí vienen!). El
// corpus es global, así que el de Stronghold no lleva esos pares y su
// castellano se pone aquí, en cada sitio donde el mod los enseña.
local esRecolector = @(_s) _s == "Collector" || _s == ::Rosetta.translate("Collector");

local getUIData = ::MSU.Class.SettingsPanel.getUIData;
::MSU.Class.SettingsPanel.getUIData <- function (_flags = []) {
    local ret = getUIData.call(this, _flags);
    if (this.ID != id) return ret;
    ret.name = this.Name;
    foreach (pagina in ret.pages)
        foreach (ajuste in pagina.settings)
            if (esRecolector(ajuste.name)) ajuste.name = "Recolector";
    return ret;
}

// Los niveles de la base («Puesto avanzado», «Fuerte»...) llevan mayúscula como
// nombre (el de la base en el mapa, la etiqueta del nivel), pero dentro de una
// frase van en minúscula: «Tu puesto avanzado», «Defender tu fuerte». Rosetta
// solo sabe traducir un hueco (<x:t>), así que el corpus marca estos con <x:m>
// y aquí se traducen y se pasan a minúscula antes de que Rosetta arme la
// frase, que inserta tal cual un hueco sin la bandera t. Si lo capturado no
// tiene traducción, la regla falla igual que con <x:t>.
local useRule = ::Rosetta.useRule;
::Rosetta.useRule = function (_rule, _str, _matches, ...) {
    if (!("minuscula" in _rule)) {
        _rule.minuscula <- [];
        foreach (v in _rule)
            if (typeof v == "array")
                foreach (p in v)
                    if (typeof p == "table" && "flags" in p && p.flags == "m") _rule.minuscula.push(p.name);
    }
    foreach (k in _rule.minuscula) {
        local t = _matches[k], tt = this.translate(t);
        if (tt == t && this._isInteresting(t)) return null;
        _matches[k] = tt.slice(0, 1).tolower() + tt.slice(1);
    }
    local args = [this, _rule, _str, _matches];
    args.extend(vargv);  // desde Rosetta 0.7.0 llega un argumento más
    return useRule.acall(args);
}

// La pantalla de la base manda al JS las definiciones del mod
// (::Stronghold.Buildings, Locations, VisualsMap) con el texto en inglés tal
// cual: ningún getter de Rosetta pasa por ahí. No se puede enganchar la
// pantalla: Stronghold la crea, con sus módulos, dentro de su cola, y Modern
// Hooks aplica los enganches a una clase al terminar todas las colas, cuando
// esa instancia ya existe y no admite cambios. Así que se traducen en su sitio
// las definiciones, que solo se leen para pintarlas. Solo el texto visible: los
// ids, rutas, imágenes y las funciones IsValid de los requisitos no se tocan.
// Los niveles (::Stronghold.BaseTiers) tampoco: su nombre en inglés compone el
// de la base, que traducen los patrones del corpus.
local traduceDefinicion = function (_def) {
    foreach (k in ["Name", "Description"])
        if (k in _def && typeof _def[k] == "string") _def[k] = ::Rosetta.translate(_def[k]);
    if ("Requirements" in _def)
        foreach (r in _def.Requirements)
            if ("Text" in r) r.Text = ::Rosetta.translate(r.Text);
    // Es ::Const.MoodStateName por referencia: una copia, sin tocar la del juego.
    if ("MoodStateNames" in _def)
        _def.MoodStateNames = _def.MoodStateNames.map(@(_s) ::Rosetta.translate(_s));
}
foreach (d in ::Stronghold.Buildings) traduceDefinicion(d);
foreach (d in ::Stronghold.Locations) traduceDefinicion(d);
if ("Collector" in ::Stronghold.Locations) ::Stronghold.Locations.Collector.Name = "Recolector";
mod.hook("scripts/entity/world/attached_location/collector_location", function (q) {
    q.getName = @(__original) function () {
        local n = __original();
        return esRecolector(n) ? "Recolector" : n;
    }
    q.getRealName = @(__original) function () {
        local n = __original();
        return esRecolector(n) ? "Recolector" : n;
    }
});
mod.hook("scripts/contracts/contracts/stronghold_defeat_assailant_contract", function (q) {
    q.createScreens = @(__original) function () {
        __original();
        foreach (s in this.m.Screens)
            if ("Title" in s && s.Title == "Incoming!") s.Title = "¡Ahí vienen!";
    }
});
// El autor del aspecto es un nombre propio.
foreach (d in ::Stronghold.VisualsMap) d.Name = ::Rosetta.translate(d.Name);

// El apartado Varios (caminos y regalos) lista las facciones con
// faction.getName() y getPlayerRelationAsText(), y los regalos con item.m.Name:
// nada de eso pasa por Rosetta, y salía «Free City of Maknes» (QA 29/10). El
// pack los traduce en cada pantalla del juego que los enseña (caso 25 de los
// hooks), no en el getter, que hay código que compara. Aquí el módulo no se
// puede enganchar, pero la pantalla lo busca en su tabla m.Modules cada vez
// (getModule), y esa tabla sí se puede tocar: se pone en su lugar un
// envoltorio que reenvía todo al módulo, con el módulo como this (connectUI le
// pasa this al motor), salvo getUIData, que traduce lo que el módulo rellena.
// Solo el texto de esas tres claves; si la tabla no está, no se hace nada.
local claves = {Name = 1, FactionName = 1, Relation = 1};
local traduceEnSitio;
traduceEnSitio = function (_v) {
    if (typeof _v == "array") foreach (e in _v) traduceEnSitio(e);
    else if (typeof _v == "table")
        foreach (k, e in _v) {
            if (typeof e == "string") { if (k in claves) _v[k] = ::Rosetta.translate(e); }
            else traduceEnSitio(e);
        }
}
local envuelveModulo = function (_original) {
    local envoltorio = {
        getUIData = function (_ret) {
            local ret = _original.getUIData(_ret);
            traduceEnSitio(_ret);
            return ret;
        }
    };
    envoltorio.setdelegate({
        _get = function (_k) {
            local v = _original[_k];
            if (typeof v != "function") return v;
            return function (...) {
                local args = [_original];
                args.extend(vargv);
                return v.acall(args);
            };
        }
    });
    return envoltorio;
}
::BattleBrothersEs.envuelveModuloStronghold <- envuelveModulo;
try {
    local entrada = ::Stronghold.StrongholdScreen.m.Modules.MiscModule;
    entrada.Module = envuelveModulo(entrada.Module);
} catch (e) {}

// El rótulo de la base y de su aldea en el mapa. updateTown lo escribe con
// getName() en UTF-8, y el motor lo dibuja en cp1252: la tilde y la eñe salían
// rotas. Se convierte como en el caso 34 de los hooks. Estas sí se pueden
// enganchar: se crean en partida, no en la cola. Cambiar el nombre desde la
// pantalla de la base escribe el rótulo sin pasar por aquí; se arregla en el
// siguiente updateTown (al cargar la partida o al mejorar la base).
// La facción de la base se llama "The " + compañía (stronghold_various.nut,
// buildMainBase), y salía en los tooltips como «Desde The Battle Brothers». Se
// le quita el artículo inglés al leerla, no al crearla: el nombre se guarda con
// la partida, y así vale también para las ya empezadas.
mod.hook("scripts/factions/stronghold_player_faction", function (q) {
    q.getName = @(__original) function () {
        local n = __original(), c = ::World.Assets.getName();
        return n == "The " + c ? c : n;
    }
});

foreach (src in ["stronghold_player_base", "stronghold_hamlet"])
    mod.hook("scripts/entity/world/settlements/" + src, function (q) {
        q.updateTown = @(__original) function () {
            __original();
            try {
                if (this.hasLabel("name")) {
                    local l = this.getLabel("name");
                    l.Text = ::BattleBrothersEs.aLatin1(l.Text);
                }
            } catch (e) {}
        }
    });

// La situación de la base del jugador se llama "The " + compañía + "'s boon",
// y para el posesivo inglés el mod le quita a la compañía la "s" final: «Los
// Halcones Negros» quedaría «Los Halcones Negro», y eso un patrón no lo puede
// devolver. Se compone aquí en castellano, con el nombre entero. Es
// «Comercio» y no «Bendición»: la situación fija los precios del mercado según
// el nivel, y en el puesto avanzado su descripción dice que los mercaderes
// tienen poco que ganar. Los avisos de alta y baja pasarían por la regla del
// base «<actor> now has <name:t>», que dice «sufre de» y no casa con un nombre
// sin par; también van aquí.
mod.hook("scripts/entity/world/settlements/situations/stronghold_well_supplied_situation", function (q) {
    q.defineName = @(__original) function () {
        return "Comercio de " + ::World.Assets.getName();
    }
    q.getAddedString = @(__original) function (_s) {
        return _s + " cuenta ahora con " + this.m.Name;
    }
    q.getRemovedString = @(__original) function (_s) {
        return _s + " ya no cuenta con " + this.m.Name;
    }
});

mod.hook("scripts/ui/screens/tooltip/tooltip_events", function (q) {
    // Con vargv, como el envoltorio de Rosetta: Modern Hooks avisa si una
    // función con vargv se envuelve con parámetros fijos.
    q.onQueryUIElementTooltipData = @(__original) function (...) {
        local args = [this];
        args.extend(vargv);
        local ret = __original.acall(args);
        local id = vargv.len() > 1 ? vargv[1] : null;
        if (id == "stronghold-retinue-button" && ret != null && ret.len() > 0 && ret[0].type == "title")
            ret[0].text = "Stronghold";
        return ret;
    }
});
