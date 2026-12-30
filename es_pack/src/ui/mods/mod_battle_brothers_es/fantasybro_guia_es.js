"use strict";
/* Guía de habilidades de Fantasy Brothers (skillbooklist): los encabezados de
   cada ficha. Su renderList los reconoce por el inglés para darles formato, así
   que llegan en inglés y se cambian después de pintarlos. La tabla la manda
   fantasybro_guia.nut dentro de la configuración de la guía. */
(function () {
    if (typeof SkillbookGuideScreen === 'undefined') return;
    var renderList = SkillbookGuideScreen.prototype.renderList;
    SkillbookGuideScreen.prototype.renderList = function () {
        renderList.apply(this, arguments);
        var es = SkillbookUIConfig.EncabezadosEs;
        if (!es || !this.page) return;
        this.page.find('h3').each(function () {
            var t = $(this).text();
            if (es.hasOwnProperty(t)) $(this).text(es[t]);
        });
    };
})();
