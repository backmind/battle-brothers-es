"use strict";
/* Fantasy Brothers skill guide (skillbooklist): the headings of each entry. Its
   renderList recognizes them by their English text to format them, so they arrive
   in English and are changed after being drawn. The table is sent by
   fantasybro_guia.nut inside the guide's configuration. */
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
