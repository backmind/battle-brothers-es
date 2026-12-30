// Enganche con la guía de habilidades de Fantasy Brothers (skillbooklist, el mod
// mod_fantasy_skill_guide). Lo incluye el preload desde su cola, solo si está,
// después de él y del corpus de Fantasy Brothers.
//
// La guía tiene su propia ventana (F8) y no pasa por nada que Rosetta traduzca:
// crea cada habilidad, copia m.Name, m.Description y las líneas de getTooltip,
// les quita las etiquetas de color y lo manda todo a su JS. Sin las etiquetas,
// los textos ya no casan con sus pares, así que se traducen antes: se envuelve
// la función que crea las habilidades para entregarlas ya en castellano.
//
// Dos detalles del mod dependen del inglés:
// - Descarta las líneas que empiezan por «Action Points» o «Fatigue» y las que
//   dicen «Cooldown left». En castellano pasarían el filtro: se quitan aquí.
// - Su JS da formato de encabezado a las líneas que casan con una expresión
//   regular en inglés («Description», «Basic Info»...). Los encabezados viajan
//   en inglés y fantasybro_guia_es.js los cambia al pintarlos, con la tabla
//   EncabezadosEs que se añade a la configuración que ya recibe.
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

// Una línea del tooltip puede traer varias («Cooldown : 8 turn \nCooldown left: ...»):
// se quitan las mismas que quitaría el mod mirando el original.
local function limpia( _en, _es ) {
    local en = split(_en, "\n"), es = split(_es, "\n");
    if (en.len() != es.len()) return _es;
    local ret = "";
    foreach (i, linea in es)
        if (!sobra(en[i])) ret += (ret == "" ? "" : "\n") + linea;
    return ret;
}

local function enCastellano( _skill ) {
    // Sin `in`: en el juego los dos campos son de la clase base y daría falso.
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
