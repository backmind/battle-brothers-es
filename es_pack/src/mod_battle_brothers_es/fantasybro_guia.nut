// Hook for the Fantasy Brothers skill guide (skillbooklist, the mod
// mod_fantasy_skill_guide). The preload includes it from its queue, only if it is
// present, after it and after the corpus of Fantasy Brothers.
//
// The guide has its own window (F8) and does not go through anything that Rosetta
// translates: it creates each skill, copies m.Name, m.Description and the lines of
// getTooltip, strips their color tags and sends it all to its JS. Without the tags the
// texts no longer match their pairs, so they are translated before: the function that
// creates the skills is wrapped to hand them over already in Spanish.
//
// Two details of the mod depend on the English:
// - It drops the lines that start with "Action Points" or "Fatigue" and those that say
//   "Cooldown left". In Spanish they would get through the filter: they are removed here.
// - Its JS formats as headings the lines that match a regular expression in English
//   ("Description", "Basic Info"...). The headings travel in English and
//   fantasybro_guia_es.js changes them when drawing them, with the EncabezadosEs table
//   that is added to the configuration it already receives.
local ENCABEZADOS = ["DescHeading", "CostHeading", "EffectsHeading"];
local cfg = ::SkillbookConfig, encabezados = {};
foreach (k in ENCABEZADOS) encabezados[cfg[k]] <- ::Rosetta._(cfg[k]);
local rotulos = {};
foreach (k, v in cfg)
    if (typeof v == "string" && ENCABEZADOS.find(k) == null) rotulos[k] <- ::Rosetta._(v);
foreach (k, v in rotulos) cfg[k] = v;

local getUITable = cfg.getUITable;
cfg.getUITable = function () {
    local ret = getUITable.call(this);
    ret.EncabezadosEs <- encabezados;
    return ret;
}

local function sobra( _text ) {
    if (_text.find("\n") != null) return false;
    local t = ::SkillbookRuntime.trim(::SkillbookRuntime.stripBBCode(_text));
    return t.find("Action Points") == 0 || t.find("Fatigue") == 0
        || t.find("Cooldown left") != null || t.find("cooldown left") != null;
}

// One tooltip line can bring several ("Cooldown : 8 turn \nCooldown left: ..."): the
// ones removed are the same that the mod would remove by looking at the original.
local function limpia( _en, _es ) {
    local en = split(_en, "\n"), es = split(_es, "\n");
    if (en.len() != es.len()) return _es;
    local ret = "";
    foreach (i, linea in es)
        if (!sobra(en[i])) ret += (ret == "" ? "" : "\n") + linea;
    return ret;
}

local function enCastellano( _skill ) {
    // Without `in`: in the game both fields belong to the base class and it would give
    // false.
    foreach (k in ["Name", "Description"])
        try {
            if (typeof _skill.m[k] == "string") _skill.m[k] = ::Rosetta._(_skill.m[k]);
        } catch (e) {}
    local getTooltip = _skill.getTooltip;
    _skill.getTooltip = function () {
        local ret = getTooltip.call(this);
        if (typeof ret != "array") return ret;
        local lineas = [];
        foreach (e in ret) {
            if (typeof e == "table" && "text" in e && typeof e.text == "string") {
                if (sobra(e.text)) continue;
                e.text = limpia(e.text, ::Rosetta._(e.text));
            }
            lineas.push(e);
        }
        return lineas;
    }
    return _skill;
}

local collect = ::SkillbookRuntime.collect;
::SkillbookRuntime.collect = function ( _paths, _factory ) {
    return collect.call(this, _paths, @(_path) enCastellano(_factory(_path)));
}
