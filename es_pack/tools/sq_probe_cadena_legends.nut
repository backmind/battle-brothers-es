// Probe of the hook chain with Legends 20.
//
// Modern Hooks applies the raw hooks of each class in registration order, and
// Legends registers its own (::mods_hookExactClass from its queue) after the
// queue of the pack's hooks file, which only asks for >mod_rosetta. So a pack
// hook ends up INSIDE the Legends one. If Legends replaces the function
// without calling the original, the pack's hook never runs; if it calls it and
// then rewrites in English what was translated, it is no use either.
//
// The probe loads the pack's real hooks file with a ::Hooks that stores the
// queues, and the real .nut files of mod_legends/hooks that touch the pack's
// classes. It registers in MH order: first the pack queues without
// >mod_legends, then Legends, then the pack queues with >mod_legends. After
// that it applies the hooks of each class to a shadow table that records, at
// each layer, whether the function was read before being rewritten (capture of
// the original) and says, for each function of the pack:
//   - whether a later Legends layer replaces it without capturing it (overridden);
//   - whether a later Legends layer wraps it (the pack ends up inside).
// Either of the two counts as a failure unless it is in the lists below with
// its reason. An entry of the lists that no longer happens also fails, so that
// no old reasons are left behind.
//
// Environment: HOOKS_NUT (the pack's hooks file) and LEGENDS_HOOKS (paths of
// the Legends .nut files separated by ";", in the order in which Legends
// includes them).

// Functions that Legends 20 replaces without calling the original and that the
// pack already covers by another route that goes on the outside (legends.nut
// runs in the Legends queue; the JS, in the browser).
local PISADAS_CUBIERTAS = {
    ["ui/screens/menu/main_menu_screen.connect"] = "Legends manda su propio aviso; lo traduce legends_es.js (setMOTD)",
    ["states/main_menu_state.scenario_menu_module_onQueryData"] = "legends.nut lo envuelve en la instancia (scenario_menu_module_onQueryData)",
    ["ui/global/data_helper.addStatsToUIData"] = "legends.nut lo envuelve después de Legends (moraleLabel)",
    ["ui/global/data_helper.convertPerksToUIData"] = "Legends devuelve la plantilla; legends.nut traduce el perkTree de cada hermano",
    ["ui/screens/world/modules/world_town_screen/town_training_dialog_module.queryRosterInformation"] = "legends.nut lo envuelve en la instancia (mods_hookNewObject)",
    ["entity/world/world_entity.onDeserialize"] = "legends.nut repite la conversión a cp1252 después de Legends",
    ["states/world/asset_manager.addBrotherEnding"] = "legends.nut pone la marca del caso 39 en la instancia"
};

// Functions that Legends 20 wraps calling the original, with the pack inside.
local DENTRO_A_PROPOSITO = {
    ["contracts/contract.getUIBulletpoints"] = "Legends busca \"Payment\" y no lo encuentra; legends.nut funde su bloque por fuera",
    ["entity/tactical/tactical_entity_manager.setupEntity"] = "Legends añade escalado y armas; no toca texto",
    ["entity/world/settlement.getUIInformation"] = "Legends añade los iconos de categoría de los contratos",
    ["events/event.getUIList"] = "Legends pasa cada texto por ::Legends.tooltip, que el pack ya traduce",
    ["states/world/asset_manager.getGameFinishData"] = "Legends borra el guardado de hierro antes; no toca texto",
    ["states/world_state.onDeserialize"] = "Legends carga su estado; no toca texto",
    ["ui/global/data_helper.convertAssetsInformationToUIData"] = "Legends añade los máximos de provisiones",
    ["ui/screens/menu/main_menu_screen.connect"] = "load.nut incluye afterHooks y llama al original",
    ["ui/screens/world/modules/topbar/world_screen_topbar_daytime_module.showMessage"] = "Legends compara el inglés (\"ENCAMPED\", \"PAUSED\") antes de llamar al pack: tiene que quedar dentro",
    ["ui/screens/world/modules/world_town_screen/town_barber_dialog_module.queryRosterInformation"] = "Legends pisa SubTitle; legends.nut lo traduce en la instancia",
    ["ui/screens/world/modules/world_town_screen/town_shop_dialog_module.queryShopInformation"] = "Legends añade un booleano",
    ["ui/screens/world/modules/world_town_screen/town_tavern_dialog_module.queryData"] = "Legends pisa RightInfo; legends.nut lo traduce en la instancia",
    ["ui/screens/world/modules/world_town_screen/town_taxidermist_dialog_module.queryBlueprints"] = "Legends pisa Title y SubTitle; legends.nut los traduce en la instancia",
    ["ui/screens/world/modules/world_town_screen/town_temple_dialog_module.onTreatInjury"] = "Legends añade un efecto; no toca texto"
};

// --- Permissive environment --------------------------------------------
// The bodies of the hooks read ::Const, ::Legends, ::MSU... when they
// register. Any missing global is a wildcard that can be read, called and
// written. Inside its methods it is named with ::, because a bare name is
// looked up first in the instance and would enter _get again.
class Comodin {
    function _get(_k) { return ::Comodin(); }
    function _set(_k, _v) {}
    function _newslot(_k, _v) {}
    function _call(...) { return ::Comodin(); }
    function _nexti(_i) { return null; }
}
local permisiva = {};
permisiva._get <- function (_k) { return {}.setdelegate(permisiva); };
permisiva._set <- function (_k, _v) {};
permisiva._newslot <- function (_k, _v) {};
getroottable().setdelegate({
    _get = function (_k) { return Comodin(); }
    _set = function (_k, _v) { getroottable().rawset(_k, _v); }
});

local registro = [];   // {quien, tipo, src, f, origen}
local quienRegistra = "pack";
local origen = "";
local normaliza = @(_s) _s.len() > 8 && _s.slice(0, 8) == "scripts/" ? _s.slice(8) : _s;
local apunta = function (_tipo, _src, _f) {
    registro.push({ quien = quienRegistra, tipo = _tipo, src = normaliza(_src), f = _f, origen = origen });
};

local colas = [];
class ModFalso {
    function require(...) {}
    function conflictWith(...) {}
    function queue(...) {
        local deps = [], f = null;
        foreach (a in vargv) {
            if (typeof a == "function") f = a;
            else if (typeof a == "string") deps.push(a);
        }
        colas.push({ deps = deps, f = f });
    }
    function hook(_src, _f) { apunta("q", _src, _f); }
    function hookTree(_src, _f) { apunta("arbol", _src, _f); }
    function _get(_k) { return ::Comodin(); }
}
::Hooks <- { register = @(_id, _v, _n) ModFalso(), QueueBucket = Comodin() };
::Rosetta <- { _ = @(_s) _s, translate = @(_s) _s, registerTranslation = @(...) null };
::mods_hookExactClass <- @(_src, _f) apunta("o", _src, _f);
::mods_hookBaseClass <- @(_src, _f) apunta("o", _src, _f);
::mods_hookClass <- @(_src, _f, ...) apunta("o", _src, _f);
::mods_hookNewObject <- @(_src, _f) apunta("instancia", _src, _f);
::mods_hookNewObjectOnce <- @(_src, _f) apunta("instancia", _src, _f);
::mods_hookDescendants <- @(_src, _f) apunta("arbol", _src, _f);
::mods_hookChildren <- @(_src, _f) apunta("arbol", _src, _f);

// --- Registration in MH order ------------------------------------------
local hooksNut = ::getenv("HOOKS_NUT");
local ficherosLegends = split(::getenv("LEGENDS_HOOKS"), ";");
origen = "mod_battle_brothers_es_hooks.nut";
dofile(hooksNut, true);
local tardias = [];
foreach (c in colas) {
    if (c.deps.find(">mod_legends") != null) { tardias.push(c); continue; }
    c.f();
}
quienRegistra = "legends";
foreach (ruta in ficherosLegends) {
    origen = ruta;
    try { dofile(ruta, true); }
    catch (e) { print("AVISO  no se pudo cargar " + ruta + ": " + e + "\n"); }
}
quienRegistra = "pack";
origen = "mod_battle_brothers_es_hooks.nut (cola >mod_legends)";
foreach (c in tardias) c.f();

// --- Application to the shadow table -----------------------------------
// MH order per class: raw hooks (q and o) in registration order; then the tree
// ones and last the instance ones, which always go on the outside. Only the
// functions that the pack hooks with raw hooks are watched.
local vigiladas = {};   // src -> {fn -> true}
foreach (r in registro)
    if (r.quien == "pack" && r.tipo == "q") {
        if (!(r.src in vigiladas)) vigiladas[r.src] <- {};
        local campos = {};
        local q = {}.setdelegate({
            _set = function (_k, _v) { campos[_k] <- true; }
            _newslot = function (_k, _v) { campos[_k] <- true; }
            _get = function (_k) { return Comodin(); }
        });
        try { r.f(q); } catch (e) {}
        foreach (k, _ in campos) vigiladas[r.src][k] <- true;
    }

local fallos = 0;
local usadasPisadas = {}, usadasDentro = {};
local orden = { q = 0, o = 0, arbol = 1, instancia = 2 };
local srcs = [];
foreach (src, _ in vigiladas) srcs.push(src);
srcs.sort();
foreach (src in srcs) {
    local fns = vigiladas[src];
    local sombra = {}, capas = {};   // fn -> [{quien, origen, captura}]
    foreach (fn, _ in fns) { sombra[fn] <- function (...) { return null; }; capas[fn] <- []; }
    local aplicables = registro.filter(@(_i, _r) _r.src == src);
    local porOrden = [];
    foreach (nivel in [0, 1, 2])
        foreach (r in aplicables) if (orden[r.tipo] == nivel) porOrden.push(r);
    foreach (r in porOrden) {
        local leidas = {}, escritas = {};
        // With ID and Flags, because Legends climbs the inheritance up to the
        // m that has them; o.m.Payment.Items <- [] and the like fall into
        // permissive tables.
        local m = { ID = "sonda", Flags = null }.setdelegate(permisiva);
        local escribe = function (_k, _v) {
            if (_k in fns) { escritas[_k] <- true; sombra[_k] = _v; }
        };
        local o = {}.setdelegate({
            _get = function (_k) {
                if (_k == "m") return m;
                if (_k in fns) { leidas[_k] <- true; return sombra[_k]; }
                return function (...) { return Comodin(); };
            }
            _set = escribe
            _newslot = escribe
        });
        try {
            if (r.tipo == "q") {
                local q = {}.setdelegate({
                    _set = function (_k, _v) {
                        if (_k in fns) { escritas[_k] <- true; leidas[_k] <- true; sombra[_k] = _v(sombra[_k]); }
                    }
                    _get = function (_k) { return Comodin(); }
                });
                r.f(q);
            }
            else r.f(o);
        } catch (e) {
            print("AVISO  " + src + ": el enganche de " + r.origen + " lanzó al aplicarse: " + e + "\n");
        }
        foreach (fn, _ in escritas)
            capas[fn].push({ quien = r.quien, origen = r.origen, captura = fn in leidas });
    }
    foreach (fn, lista in capas) {
        local clave = src + "." + fn;
        foreach (i, capa in lista) {
            if (capa.quien != "pack") continue;
            local pisada = null, envuelta = null;
            for (local j = i + 1; j < lista.len(); j++) {
                if (lista[j].quien != "legends") continue;
                if (!lista[j].captura && pisada == null) pisada = lista[j];
                if (lista[j].captura && envuelta == null) envuelta = lista[j];
            }
            if (pisada != null) {
                if (clave in PISADAS_CUBIERTAS) { usadasPisadas[clave] <- true; print("ok     pisada y cubierta  " + clave + "\n"); }
                else { fallos++; print("FALLO  " + clave + ": Legends la sustituye sin llamar al original (" + pisada.origen + ") y el enganche del pack (" + capa.origen + ") no corre nunca\n"); }
            }
            if (envuelta != null) {
                if (clave in DENTRO_A_PROPOSITO) { usadasDentro[clave] <- true; print("ok     dentro a propósito " + clave + "\n"); }
                else { fallos++; print("FALLO  " + clave + ": Legends la envuelve (" + envuelta.origen + ") con el enganche del pack dentro; ¿reescribe lo traducido?\n"); }
            }
            if (pisada == null && envuelta == null) print("ok     por fuera          " + clave + "\n");
        }
    }
}
foreach (clave, motivo in PISADAS_CUBIERTAS)
    if (!(clave in usadasPisadas)) { fallos++; print("FALLO  sobra en PISADAS_CUBIERTAS: " + clave + "\n"); }
foreach (clave, motivo in DENTRO_A_PROPOSITO)
    if (!(clave in usadasDentro)) { fallos++; print("FALLO  sobra en DENTRO_A_PROPOSITO: " + clave + "\n"); }
print("FALLOS: " + fallos + "\n");
