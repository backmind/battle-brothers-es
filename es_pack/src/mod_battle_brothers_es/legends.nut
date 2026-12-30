// Hook for Legends. The preload (mod_battle_brothers_es.nut) includes it from its
// queue, only if Legends is present and after it: by then Legends has already
// defined ::Const.LegendMod (config/z_legends_language.nut), and the tokens are
// not filled in until the game composes a text in play.
local mod = ::Hooks.getMod("mod_battle_brothers_es");
local L = ::Const.LegendMod;

// Wraps _o[_nombre] with what _fabrica(original) returns. If a version of Legends
// removes or renames the function, it is not wrapped: that text comes out in
// English, but the class loads with no error.
local envuelveSq = function (_o, _nombre, _fabrica) {
    if (_nombre in _o && typeof _o[_nombre] == "function") _o[_nombre] = _fabrica(_o[_nombre]);
}

// A ::mods_hookBaseClass receives the table of each child class. The code climbs
// the inheritance up to the level whose m has ID, which is where the methods to
// wrap live. There are classes that do not declare m: Legends 20 has children of
// skill that only define create (legend_demon_hound_aura_source_effect,
// legend_rss_radiance_effect). Reading o.m in them threw an error and the game
// did not load that Legends script. Returns null if it does not find the level.
local nivelConId = function (_o) {
    while (!("m" in _o) || !("ID" in _o.m)) {
        if (!("SuperName" in _o) || !(_o.SuperName in _o)) return null;
        _o = _o[_o.SuperName];
    }
    return _o;
}

// Spanish gender tokens (es_pack/legends/BRIEF.md). For each key of Pronouns,
// extendVarsWithPronouns fills in %clave% and %clave_<personaje>% with the column
// of PronounTable that goes with the gender (neuter, man, woman; here the neuter
// is the masculine), and capitalizes it if the key starts with a capital. There
// is no "El": Legends capitalizes byte by byte and would break the "é".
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
    // Legends 20: %partner% is the partner of the character (a man has a wife)
    // and %viscount%, the title. In Legends 19 they are not needed, but they do
    // no harm.
    pareja = ["pareja", "esposa", "esposo"]
    vizconde = ["vizconde", "vizconde", "vizcondesa"]
}) L.PronounTable[clave] <- formas;
L.Pronouns.extend(["o", "el", "lo", "Lo", "un", "Un", "hombre", "Hombre",
                   "art", "Art", "del", "Del", "al", "Al", "ese", "Ese",
                   "pareja", "Pareja", "vizconde", "Vizconde"]);

// Titles after the name ("el Valiente"): the corpus translates them in the
// masculine and here they become feminine if the character is a woman, with the
// table that build_dist generates in titulos_es.nut (the rule is in
// es_pack/tools/titulos.py). These getters wrap those of Rosetta
// (rosetta/hooks.nut), which are registered earlier, so they receive the title
// already in Spanish.
local fem = ::BattleBrothersEs.TitulosFemeninos;
mod.hookTree("scripts/entity/tactical/actor", function (q) {
    q.getTitle = @(__original) function () {
        local ret = __original();
        return this.getGender() == 1 && ret in fem ? fem[ret] : ret;
    }
    // Rosetta composes the name as name + " " + title. If the translated title is
    // not at the end, the name comes from somewhere else and is left alone.
    q.getName = @(__original) function () {
        local ret = __original();
        if (this.getGender() != 1 || this.m.Title == "") return ret;
        local masc = ::Rosetta._(this.m.Title);
        if (!(masc in fem)) return ret;
        local n = ret.len() - masc.len();
        return n >= 0 && ret.slice(n) == masc ? ret.slice(0, n) + fem[masc] : ret;
    }
})

// Descriptions of perks and runes. They are @"..." strings that start and end
// with a line break (runes end with a line break and a tab), and
// ::Legends.tooltip trims them with strip before passing them through the
// template: the Rosetta wrapper received the text without its edges and the
// corpus key, which has them, did not match. Here the raw text is translated,
// before the strip. Legends defines the function in its queue
// (!!config/_tooltip_templates.nut) and calls it from the afterHooks, which it
// loads when the main menu connects: this hook goes in between. On returning to
// the main menu, perk_tooltips.nut passes each description again, which already
// has its "From the X perk group" line. That line is set aside and returned as it
// is, so that the wrapper does not see it: Legends looks for it in English to
// rebuild it, and ::BattleBrothersEs.grupos, below, translates it when the
// tooltip is shown.
local tooltip = ::Legends.tooltip, GRUPO = "[color=#0b0084]From the ";
// The color of the perk names (%perk%, #008060) was hard to read on the parchment
// of the tooltip (test of 25 Oct): a darker one is used, which is not confused
// with the green of the favorable figures either. Legends fixes its palette in a
// local table on loading, so the new color is put here ahead of its variables.
local PERK = "#00594a";
// This uses translate, not _: translate is the one of the preload, which leaves
// the texts in Hechos (done texts) as they are and remembers what is already
// translated. Legends 20 also passes through here each tooltip line that is
// already translated (patchTooltip, in
// hooks/ui/screens/tooltip/tooltip_events.nut). That second pass is also made by
// the Rosetta wrapper around ::buildTextFromTemplate, which ::Legends.tooltip
// calls, so skipping it here does not avoid it. With the ShowPotentialOnItems
// setting (on by default), Legends adds the possible range after the lines of
// every named item: "\n[20% to 40]%" or " [100 to 140]"
// (helper/inventory/items_named.nut). The whole line has no pair, so the range is
// set aside, the line is translated on its own and the range is put back.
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
local profesion = null;  // the description of a profession, further down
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
        if (n != null) args[1] += ::std.Str.replace(_text.slice(n), " to ", " a ");
        return tooltip.acall(args);
    }
    // A profession that arrives whole in English: its tooltip on the character
    // sheet comes out through onQueryStatusEffectTooltipData, without going
    // through the query below.
    if (_text.find(" profession tree", i) != null) {
        args[1] = profesion(_text);
        return tooltip.acall(args);
    }
    local cabeza = _text.slice(0, i), n = i;
    while (n > 0 && cabeza[n - 1] <= ' ') n--;
    args[1] = cabeza;
    return tooltip.acall(args) + cabeza.slice(n) + _text.slice(i);
}

// The professions of Legends 20 are put together like the perks:
// afterHooks/profession_tooltips.nut leaves in Tooltip strip(description) + "\n"
// + "From the X or Y profession trees", and that concatenation has no pair. The
// Tooltip is rebuilt here from its two pieces, and not in
// ::Const.Strings.ProfessionDescription, because Legends looks for the English
// line on returning to the main menu. The descriptions in the corpus start and
// end with a line break, as in their file. The key of each tree is the first word
// of its constant (SweetTalkerProfessionTree gives "Sweet").
local ARBOLES = {Core = "Básico", Alchemist = "Alquimista", Bard = "Bardo", Beast = "Cazador de bestias",
    Blacksmith = "Herrero", Bounty = "Cazarrecompensas", Caravaneering = "Caravanero", Cartography = "Cartografía",
    Chirurgeon = "Cirujano", Cooking = "Cocina", Dog = "Cría de perros", Enchanter = "Encantador",
    Fletcher = "Flechero", Gladiator = "Gladiador", Guildsman = "Agremiado", Highwayman = "Salteador",
    Inventor = "Inventor", Mining = "Minería", Negotiator = "Negociante", Organized = "Organizado",
    Pathfinder = "Rastreador", Pennypincher = "Tacaño", Recruiter = "Reclutador", Scavenger = "Carroñero",
    Scribe = "Escriba", Spy = "Espía", Sweet = "Zalamero", Tailor = "Sastre", Tanner = "Curtidor",
    Tradesman = "Comerciante", Trainer = "Entrenador", Trapper = "Trampero", Woodsman = "Montaraz",
    Woodworking = "Carpintería"};
// "a, b y c" or "a, b o c", with "e" and "u" before the sound that calls for
// them.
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
    // There are descriptions without the tree line, and others that are already
    // in Spanish.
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
// "Leads to X and Y" and "Locked until X or Y is learned": the names come out of
// getNames in English. The corpus translates the sentence.
if ("Professions" in ::Legends && "Branches" in ::Legends.Professions)
    envuelveSq(::Legends.Professions.Branches, "getNames", @(nombres) function (_professions, _last) {
        return enumera(_professions.map(@(p) ::Rosetta._(::Legends.Professions.ProfessionDefObjects[p].Name)),
                       _last == " or " ? "o" : "y");
    })

// In the corpus "Desert" is the suffix of the weapons ("del desierto", "of the
// desert"). As the name of a terrain it goes here.
local terreno = @(_n) _n == "Desert" ? "Desierto" : ::Rosetta._(_n);

// Three perk groups have the same name as an item or an adjective of the base
// game, and their global pair ("Espada recta", "Alabarda", "de recio porte") does
// not work for the group. In the tooltip of the groups the character knows
// (extendKnownPerksTooltip, which Legends adds to character_background), they are
// given their group name here, before Rosetta sees them. In the group line of
// each perk, ::BattleBrothersEs.grupos does it with this same table. Swordsman
// and Trained have no global pair (Swordsman is also the name of a token). Their
// name is only here.
local GRUPOS = {Sword = "Espada", Polearm = "Arma de asta", Sturdy = "Recio",
                Swordsman = "Espadachín", Trained = "Entrenado"};
// The last line of each perk: "From the Sparring, Trained, Fast, Juggler or Agile
// perk groups". The corpus had one rule for each number of groups and another for
// each place that a name in GRUPOS could take, up to four: with five it stayed in
// English, or "Sword" came out as "Espada recta" (battery of 28 Dec). This
// function is called by the pack's own rule in piezas.nut. The description in
// front already comes in Spanish.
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
// The category headings arrive as "\n[u]Weapon[/u]", with no pair.
local CATEGORIAS = {Weapon = "Armas", Defense = "Defensa", Traits = "Rasgos", Enemy = "Enemigos",
                    Class = "Clase", Profession = "Profesión", Magic = "Magia", Other = "Otros", Special = "Especial"};
// hook and not hookTree: Legends defines the two functions only in this class,
// and in the subclasses Modern Hooks 0.6.0 rebuilds getPerkTreeGroupDescription
// with compilestring and writes its `_prefix = ""` as `_prefix = `, which does
// not compile.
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
    // The terrain lines are "<Terreno> [color=...]+25%[/color]", with the English
    // name from a local table of the function.
    q.getBackgroundDescriptionTooltip = @(__original) function (_desc) {
        local ret = __original(_desc);
        foreach (fila in ret)
            if ("icon" in fila && fila.icon == "ui/icons/tracking_disabled.png" && typeof fila.text == "string") {
                local i = fila.text.find(" [color");
                if (i != null) fila.text = terreno(fila.text.slice(0, i)) + fila.text.slice(i);
            }
        return ret;
    }
    // The aptitude line of the background ("Has an aptitude for swords, maces and
    // bows.") is composed with " and " between group descriptions picked at
    // random. The corpus has the prefix and each description, but the whole
    // sentence never matched. It is rebuilt with the translated pieces, with the
    // same draw and the same shape.
    q.getPerkTreeGroupDescription = @(__original) function (_p, _prefix = "") {
        if (_p.len() == 0) return "";
        local partes = _p.map(@(g) ::Rosetta._(g.Descriptions[::Math.rand(0, g.Descriptions.len() - 1)]));
        local text = partes[0];
        for (local i = 1; i < partes.len(); i++)
            text += (i == partes.len() - 1 ? " y " : ", ") + partes[i];
        return (_prefix == "" ? "" : ::Rosetta._(_prefix)) + " " + text + ".\n";
    }
})

// The mounted rider takes the name "<jinete> and <caballo>" ("<rider> and
// <horse>") (legends_player_horserider.setScenarioValues). A rule "<a:str> and
// <b:str>" would match any sentence. Here only that joint is changed.
mod.hookTree("scripts/entity/tactical/legends_player_horserider", function (q) {
    q.setScenarioValues = @(__original) function () {
        __original();
        local cola = " and " + this.getHorse().getName();
        if (::std.Str.endswith(this.m.Name, cola))
            this.m.Name = this.m.Name.slice(0, -cola.len()) + " y " + this.getHorse().getName();
    }
})

// Legends replaces addStatsToUIData whole (hooks/ui/global/data_helper.nut) with
// mods_hookNewObjectOnce, which writes on the instance and hides any class hook,
// including that of Case 14 of the hooks. The label of the morale bar ("Steady")
// is translated with the same mechanism, registered after theirs. The same goes
// for another three that Legends replaces there: the list of saved games ("Day 14
// (Veteran/Expert Ironman)" and "Legends Version: ...") and the perk tree of the
// character sheet and of the hiring screen, whose perks have the English Name of
// PerkDefObjects (the unlock dialog draws it as it is). The tree is copied: it is
// the character's own.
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
    // Legends 20 adds the professions: their tree (professionTree, copies of
    // ProfessionDefObjects that the unlock dialog draws with Name and Tooltip)
    // and the speeds of each camp tent (CampWorkSpeeds, with the Name of
    // ::Legends.Professions.Exp.Stations). convertProfessionsToUIData and
    // convertProfessionToUIData are not touched: the JS does not draw what they
    // return.
    local copia = function (_p, _campos) {
        local c = clone _p;
        foreach (k in _campos)
            if (k in c && typeof c[k] == "string") c[k] = k == "Tooltip" ? profesion(c[k]) : ::BattleBrothersEs.nombreVentaja(c, c[k]);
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

// The payment of the contracts. The base game hook (Case 2 of the hooks) turns
// "Payment" into "Pago" inside the one of Legends (hooks/contracts/contract.nut),
// which looks for "Payment" to add the items to it and to remove the 100 filler
// crowns when there is no payment pool. Since it does not find it, it adds a
// second "Payment" block in English. This hook goes outside the other two: it
// merges that block into the "Pago" one and does what Legends could not.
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
        // " on completion" is split off by hand: "You gain <item:str>" of the
        // base game would match the whole sentence.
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

// The same with two tooltip queries that Legends rebuilds on the instance
// (hooks/ui/screens/tooltip/obituary_tooltips.nut and tooltip_events.nut): their
// own branches (obituary headings, retinue slots) return the text without going
// through the Rosetta hook. What already arrives in Spanish through the original
// branch comes out the same.
local traducirTooltip = function (orig) {
    return function (...) {
        vargv.insert(0, this);
        return ::Rosetta.translateTooltip(orig.acall(vargv));
    }
}
// The famed items that Legends adds, as a proper name (piezas.nut).
foreach (clase in ["accessory/gloves/legend_named_glove", "accessory/legend_named_accessory", "legend_armor/legend_cloth_named",
                   "legend_armor/legend_named_armor", "legend_armor/legend_named_armor_upgrade",
                   "legend_helmets/legend_named_helmet", "legend_helmets/legend_named_helmet_upgrade"])
    mod.hookTree("scripts/items/" + clase, ::BattleBrothersEs.enganchaPieza);

// The scroll sends to the character sheet, as it is, the sentence about what it
// has done. The notices that it cannot be used go through ::Legends.tooltip and
// are already translated.
mod.hook("scripts/items/misc/legend_scroll_item", function (q) {
    q.applyScrollEffect = @(__original) function (_result = null, _actor = null) {
        return ::Rosetta.translate(__original(_result, _actor));
    }
})

// The skills of the fallen, in the obituary (Legends 20.0.10): it deletes every
// "%" from the descriptions of traits, injuries and backgrounds, so they neither
// match their pair nor keep the percentages or the colors. They are rebuilt from
// the whole description, with the gender tokens in the neuter, which here is the
// masculine, and without a name, because there is no character left to take it
// from. What arrives has already gone through ::Legends.tooltip (patchTooltip),
// with the colors resolved: that is why the professions are rebuilt from their
// original Tooltip and the rest are compared after the same step.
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
    // onQueryUIProfessionTooltipData is from Legends 20 and Rosetta does not know
    // it: the title is the English Name of the profession.
    foreach (f in ["onQueryUIElementTooltipData", "onQueryFollowerTooltipData", "onQueryUIProfessionTooltipData"])
        envuelveSq(o, f, traducirTooltip);
    // The description of the profession is composed inside, with the variables of
    // the character: it is handed over already translated and then its own one is
    // put back, which is that of the shared tree and which Legends looks for in
    // English. If the profession is not in the tree of the character (almost
    // always when hiring), Legends takes a new clone from Branches.getProfession
    // on each call: while the query lasts, those clones come out already
    // translated.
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
    // In the skills, only the Legends branch for swapping an item from the bag
    // ("Switch to ..."). The rest already arrive translated.
    envuelveSq(o, "onQuerySkillTooltipData", @(skill) function (_entityId, _skillId) {
        local r = skill.call(this, _entityId, _skillId);
        return r != null && r.len() > 0 && "text" in r[0] && typeof r[0].text == "string"
            && ::std.Str.startswith(r[0].text, "Switch to ") ? ::Rosetta.translateTooltip(r) : r;
    })
})

// The Legends camp sends its titles and names to its screen in English: the title
// and the subtitle of the window (camp_manager), those of each tent dialog
// (queryLoad, or queryRosterInformation in the barber and the painter) and the
// name of each tent (camp_building.getName and getTitle). The pairs are in the
// corpus. Here they go through Rosetta.
local tituloES = function (_t) {
    foreach (k in ["Title", "SubTitle"]) if (k in _t && typeof _t[k] == "string") _t[k] = ::Rosetta._(_t[k]);
    return _t;
}
mod.hook("scripts/states/world/camp_manager", function (q) {
    q.getUIInformation = @(__original) function () { return tituloES(__original()); }
})

// The label of the settlement on the map. The setSize of Legends writes it
// straight from this.m.Name, without going through getName(), which is what
// Rosetta translates: in a new campaign the town came out in English on the map
// and in Spanish in its tooltip. It is rewritten with getName() and in cp1252, as
// in Case 34 of the hooks.
mod.hook("scripts/entity/world/settlement", function (q) {
    q.setSize = @(__original) function (_v) {
        __original(_v);
        try {
            if (this.hasLabel("name"))
                this.getLabel("name").Text = ::BattleBrothersEs.aLatin1(this.getName());
        } catch (e) {}
    }
})
// The name of the locations attached to a town (blast furnace, mill...). Legends
// redefines attached_location.getName to add " (Ruins)" or " (Abandoned)" to the
// name, or to return "New X Construction", and since it is the subclass, the
// getName that Rosetta hooks in world_entity does not see the result: "Alto horno
// (Ruins)" came out. The suffix is translated separately (it has its own pair)
// and the new construction goes through its pattern. The name on its own already
// arrives translated.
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
// The sentence that two cultist events (cultist_vs_uneducated and its version for
// the origin) add to the description of the background: RawDescription is already
// in Spanish and they append " X helped Y see the darkness.", so the character
// sheet ended in English. The corpus has that sentence as a pattern with its
// space in front. The text is cut at the last period before " helped " and the
// sentence is translated on its own.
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
// And on loading. Legends replaces world_entity.onDeserialize whole, and since
// the queue of the pack's hooks runs before its own, it wipes out the cp1252
// conversion of Case 34: on loading a campaign, the labels with an accent mark or
// an ñ came out broken. Here it is hooked after Legends.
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
// The crafting JS of Legends 20 (camp_screen_crafting_dialog_module.js,
// loadFromData) shows its filters only if the title is "Crafting". The title goes
// translated, and the English travels separately in TitleEn: legends_es.js gives
// it to the original and then draws the Spanish.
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
// The healing tent lists the injuries with getNameOnly, which does not go through
// Rosetta. They are translated here and not in the getter, like the temple (Case
// 36).
mod.hook("scripts/entity/world/camp/buildings/healer_building", function (q) {
    q.getRoster = @(__original) function () {
        local ret = __original();
        foreach (e in ret) foreach (i in e.Injuries) i.name = ::Rosetta._(i.name);
        return ret;
    }
})

// Jimmy's Tooltips creates its MSU settings with no visible name, and MSU shows
// the id ("ItemDurability"). They are given a name without touching the id, which
// is what the saved configuration uses. In Legends 20 it is built in
// (::Legends.JimmysTooltips) and its settings belong to Legends, on the "Tooltips
// / UI" page, which already has a title with a pair. In 19 it was the separate
// mod ::ModJimmysTooltips, with its "page_one" page. If the ids are missing or
// change, nothing is touched.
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

// Legends joins lists with arrayToText ("A, B and C"), and a capture of the
// corpus receives the whole list with its "and". Here each element and the
// conjunction are translated, with "e" and "u" before i- and o-. The backgrounds
// of the hunt arrive with their English name. "Barbarian" has in the base game
// the adjectival pair "de bárbaros" ("of barbarians").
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

// The Adaptativo (Adaptive) perk, when not activated, lists the groups it can
// give ("A, B, or C"). The corpus only has rules for 2 and 3 groups, and with the
// list of traits there are up to 13. The line is rebuilt with arrayToText and the
// group names of the pack. With a single group the corpus rules still work.
// Legends 20 removed the perk (and the hunting camp, further down): with 20,
// hooking them leaves "The BB class ... was never proceessed for hooks" in the
// Modern Hooks log. They are hooked only with 19. MH stores the version as
// ModVersion if it is semver ("20.0.9"). If it were not, it is treated as 20.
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

// The information lines of the hunting camp (getInfo) and the training names of
// the training screen have HTML (<span>, <u>, <div>), and a Rosetta pattern
// cannot write a literal "<". If the whole line has no pair, each fragment of
// text between tags is translated.
local trozo = function (_t) {
    local s = strip(_t);
    if (s == "") return _t;
    local i = _t.find(s);
    if (::std.Str.startswith(s, "Requires ") && !::std.Str.startswith(s, "Requires Hunt Tier "))
        s = "Requiere " + s.slice(9);   // arrayToText has already translated the list
    else if (::std.Str.startswith(s, "Current: "))
        s = "Actual: " + s.slice(9);    // name of a trait, already translated by its getter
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
// Legends 20 removed the hunting camp and moved its lines (biome, hunt level,
// prey) to the gathering building.
foreach (edificio in (legends19 ? ["hunter_building", "gatherer_building"] : ["gatherer_building"]))
    mod.hook("scripts/entity/world/camp/buildings/" + edificio, function (q) {
        q.getInfo = @(__original) function () { return __original().map(trHTML); }
    })
// Legends rewrites the queryRosterInformation of the training hall whole
// (mods_hookExactClass, with Title and SubTitle in English), and the barber and
// the taxidermist set their SubTitle in English after the original. A
// mods_hookExactClass of ours ended up INSIDE theirs even when registered later
// (test of 24 Oct: the title of the taxidermist came out translated and the
// subtitle did not), so these hooks go on the instance once it is created
// (mods_hookNewObject), which always wraps the final function.
local WTS = "ui/screens/world/modules/world_town_screen/";
::mods_hookNewObject(WTS + "town_training_dialog_module", function (o) {
    envuelveSq(o, "queryRosterInformation", @(f) function () {
        local ret = tituloES(f.call(this));
        foreach (e in ret.Roster)
            if ("Training" in e) foreach (t in e.Training) t.name = trHTML(t.name);
        return ret;
    })
    // The trained trait notice arrives composed with format() and goes straight
    // to JS.
    envuelveSq(o, "showTraitPopup", @(popup) function (_text) { return popup.call(this, ::Rosetta._(_text)); })
})
// Each one with its hook written out in full: in a foreach, the functions share
// the loop variable, and when the hook ran both wrapped the function of the last
// one (the taxidermist came out in English).
::mods_hookNewObject(WTS + "town_barber_dialog_module", function (o) {
    envuelveSq(o, "queryRosterInformation", @(f) function () { return tituloES(f.call(this)); })
})
::mods_hookNewObject(WTS + "town_taxidermist_dialog_module", function (o) {
    envuelveSq(o, "queryBlueprints", @(f) function () { return tituloES(f.call(this)); })
})
// The tavern: Legends overwrites RightInfo in English after the original (Case
// 19).
::mods_hookNewObject(WTS + "town_tavern_dialog_module", function (o) {
    envuelveSq(o, "queryData", @(f) function () {
        local ret = f.call(this);
        if (ret != null && "RightInfo" in ret && typeof ret.RightInfo == "string") ret.RightInfo = ::Rosetta._(ret.RightInfo);
        return ret;
    })
})
// More functions that Legends replaces whole or adds (mods_hookExactClass): the
// scenario menu (it hides Case 3b), the name of the formation on the character
// screen ("Formation 1"; the one the player types has no pair and does not
// change) and the progress text of the loading screen while the map is generated.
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

// The roster tooltip draws "<terreno> [color]50.00%[/color]" with the English
// names that getRosterDescription (asset_manager.nut) leaves in TerrainModifiers.
// They are translated there, before they are composed.
mod.hook("scripts/states/world/asset_manager", function (q) {
    q.getRosterDescription = @(__original) function () {
        local ret = __original();
        foreach (t in ret.TerrainModifiers) t[0] = terreno(t[0]);
        return ret;
    }
})
// Legends replaces addBrotherEnding, so the marker of Case 39 does not arrive and
// the retirement epilogue goes whole into buildGameFinishText, without matching
// anything. It is marked here, with the same character. Without Legends, the one
// of the base game works.
local MARCA_FIN = format("%c", 1);
::mods_hookNewObject("states/world/asset_manager", function (o) {
    envuelveSq(o, "addBrotherEnding", @(f) function (_brothers, _excludedBackgrounds, _isPositive) {
        local r = f.call(this, _brothers, _excludedBackgrounds, _isPositive);
        return typeof r == "string" && r != "" ? MARCA_FIN + r + MARCA_FIN : r;
    })
})

// The camp tips (_legend_tips_encounter): Legends joins them all with "\n- "
// under "Here are some tips for you:", and the concatenation matches no pair. The
// text is rebuilt with each tip translated, a blank line between them, the
// heading in color, and the game terms and the names in quotes highlighted
// (decision of the maintainer, QA of 22 Oct).
local TERMINOS = ["puntos de acción", "puntos de vida", "zona de control", "ventajas", "ventaja",
    "rasgos", "rasgo", "heridas", "herida", "resolución", "fatiga", "iniciativa", "moral",
    "renombre", "séquito", "ambiciones", "ambición", "contratos", "contrato", "coronas",
    "herramientas", "munición", "provisiones", "experiencia", "campamento", "orígenes", "origen", "sangrado"];
local esLetra = @(_c) (_c >= 'a' && _c <= 'z') || (_c >= 'A' && _c <= 'Z') || _c >= 0x80 || _c < 0;
local esCifra = @(_c) _c >= '0' && _c <= '9';
local CIERRA = "[/color]";
// Outside any [color]: as many openings as closings before the position.
local fueraDeColor = function (_antes) {
    local ab = 0, ce = 0, k = 0;
    while ((k = _antes.find("[color=", k)) != null) { ab++; k++; }
    k = 0;
    while ((k = _antes.find(CIERRA, k)) != null) { ce++; k++; }
    return ab == ce;
}
// Loose figures ("15%", "+10%", "30"), in _color and outside another [color].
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
// With _primera, each term is colored only the first time it appears.
local resalta = function (_s, _color, _terminos = TERMINOS, _primera = false) {
    local abre = "[color=" + _color + "]";
    // «...» whole, then each loose term, also with its initial capital.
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
// For dark backgrounds (event screen), the dark highlight of Legends, which can
// also be adjusted in its MSU settings.
local colorResalteOscuro = @() "getHighlightDarkBackgroundValue" in ::Const.UI.Color
    ? ::Const.UI.Color.getHighlightDarkBackgroundValue() : "#6f91c9";
// buildText of the base class is hooked and not createScreens of the encounter:
// the createScreens hook did not reach the game (the test of 23 Oct still
// overflowed the stack with the English text). buildText is what passes the text
// of the screen to Rosetta. For the tips, the text is returned already assembled,
// without going through it, and also on later clicks, when the screen already
// holds the Spanish.
local CONSEJOS = "Here are some tips for you:", consejos = null;
mod.hook("scripts/encounters/encounter", function (q) {
    // The title of the screen does not go through buildText or Rosetta
    // (getUITitle returns it as it is: "Walking through the market...").
    q.getUITitle = @(__original) function () { return ::Rosetta._(__original()); }
    // The result rows ("Barbering unlocked in camp"): Rosetta only translates
    // those of event and contract. They are copied because the list is the one of
    // the screen and getUIList is called more than once.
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
            local color = colorResalteOscuro();  // the tips appear on the event screen
            consejos = "[color=" + color + "]" + ::Rosetta._(CONSEJOS) + "[/color]";
            foreach (tip in ::Const.TipOfTheDay) consejos += "\n\n- " + resalta(::Rosetta._(tip), color);
            ::BattleBrothersEs.Hechos[consejos] <- true;  // in case another path passes it to translate()
        }
        return consejos;
    }
})

// The name of layered armors and helmets joins the pieces with " on "
// (legend_armor.nut and legend_helmet.nut, makeName), and the pieces already
// arrive in Spanish through the Rosetta getters. The corpus solved it with the
// rule "<upgrade:str> on <armor:str>", which matched any English sentence with an
// " on " inside. Here only the joint is changed. The rule is still in the corpus.
foreach (clase in ["scripts/items/legend_armor/legend_armor", "scripts/items/legend_helmets/legend_helmet"])
    mod.hookTree(clase, function (q) {
        q.makeName = @(__original) function () {
            return ::std.Str.replace(__original(), " on ", " sobre ");
        }
    })

// The description of those items adds, after its own, the sentence of each layer
// (" " + u.getArmorDescription()), a getter that Rosetta does not wrap.
foreach (clase in ["scripts/items/legend_armor/legend_armor_upgrade", "scripts/items/legend_helmets/legend_helmet_upgrade"])
    mod.hookTree(clase, function (q) {
        q.getArmorDescription = @(__original) function () {
            return ::Rosetta._(__original());
        }
    })

// The tactical tooltip of Jimmy's Tooltips (built into Legends,
// mod_Jimmys_Tooltips/config/tooltip_helper.nut) writes its headings in English
// and the list of perks with m.Name, which does not go through the Rosetta
// getters, and with the initial already colored separately, so no pair matches
// it. Here the headings are changed (without the stray colon of two of them) and
// the list is rebuilt with each name translated. actor.nut looks up the function
// in the table on each call, so replacing it is enough. In Legends 20 the table
// is ::Legends.JimmysTooltips (helper/jimmys_tooltips.nut) and it also brings the
// status effects, the immunities (the same list with the initial in color) and
// "Item(s) on the ground". In 19 it was ::ModJimmysTooltips.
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
    // The initial in color, as Legends writes it. If it is a vowel with an accent
    // mark, its two bytes.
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

// The descriptions of the camp tents are blocks of plain text (except the
// kitchen, which already has some color). Following the maintainer's criterion
// (QA of 23 Oct: color only, without touching the wording), they are translated
// here, and the figures, the resources and the game terms are highlighted. The
// finished text is recorded so that the Rosetta tooltip hook does not go through
// it again.
local TERMINOS_CAMPAMENTO = clone TERMINOS;
TERMINOS_CAMPAMENTO.extend(["medicinas", "medicina", "comida", "vendas", "durabilidad",
    "trasfondos", "trasfondo", "runas", "tiendas mejoradas", "tienda mejorada"]);
mod.hookTree("scripts/entity/world/camp/camp_building", function (q) {
    q.getTooltip = @(__original) function () {
        local ret = __original();
        foreach (fila in ret)
            if (fila.type == "description" && typeof fila.text == "string") {
                local s = ::Rosetta._(fila.text);
                if (s == fila.text) continue;  // no pair: left to Rosetta
                s = resaltaCifras(resalta(s, colorResalte(), TERMINOS_CAMPAMENTO, true), ::Const.UI.Color.PositiveValue);
                ::BattleBrothersEs.Hechos[s] <- true;
                fila.text = s;
            }
        return ret;
    }
})

// Hiring for the Legends retinue asks getRequirementsForUI for the requirements
// (hooks/retinue/follower.nut), not getRequirements, which is the one that Case
// 10 of the hooks translates. The texts with figures already arrive composed
// (UpdateText in evaluate) and are covered by the pairs and patterns of the
// corpus. The method returns clones, so they can be written to.
::mods_hookBaseClass("retinue/follower", function (o) {
    o = nivelConId(o);
    if (o == null || !("getRequirementsForUI" in o)) return;
    envuelveSq(o, "getRequirementsForUI", @(getReq) function () {
        local ret = getReq.call(this);
        foreach (r in ret) if ("Text" in r) r.Text = ::Rosetta._(r.Text);
        return ret;
    })
})

// The most powerful opponent of the obituary is saved with its English name
// (getKilledName when the enemy dies). In saved games it is already written, so
// it is translated when the tooltip is queried. Legends rewrites the
// getRosterTooltip of the player and of the fallen with mods_hookExactClass.
foreach (c in ["entity/tactical/player", "entity/tactical/player_corpse_stub"])
    ::mods_hookNewObject(c, function (o) {
        envuelveSq(o, "getRosterTooltip", @(f) function () {
            local s = this.m.LifetimeStats;
            if ("MostPowerfulVanquished" in s && s.MostPowerfulVanquished != "")
                s.MostPowerfulVanquished = ::Rosetta._(s.MostPowerfulVanquished);
            return f.call(this);
        })
    })

// Skill books are named "<libro> <grupo>" ("<book> <group>"), as in "Astrology
// and Tarot Readings: Trained". The concatenation matches no pair.
mod.hookTree("scripts/items/misc/legend_skill_book", function (q) {
    q.getName = @(__original) function () {
        local ret = __original(), libro = this.m.BookName, grupo = this.m.PerkGroupSelection;
        if (libro == "" || typeof grupo != "string" || ret != libro + " " + grupo) return ret;
        return ::Rosetta._(libro) + " " + (grupo in GRUPOS ? GRUPOS[grupo] : ::Rosetta._(grupo));
    }
})
