// Comprueba con node y el guide.js real de la guía de habilidades de Fantasy
// Brothers que fantasybro_guia_es.js deja los encabezados en castellano sin que
// pierdan su formato de encabezado, y no toca nada más.
//
// Uso (lo lanza test_build_dist.py):
//   node js_probe_fantasybro_guia.js <guide.js del mod> <fantasybro_guia_es.js>
// Al final imprime "FALLOS: <n>".
'use strict';
const fs = require('fs');
const vm = require('vm');
const { $, J, comprobador } = require('./js_mini_jquery.js');

const [guiaJs, guiaEs] = process.argv.slice(2);
const { comprueba, fallos } = comprobador();

// Lo que usa renderList y el jQuery mínimo no trae.
J.prototype.val = function () { return ''; };
J.prototype.scrollTop = function () { return 0; };
J.prototype.toggleClass = function (_c, _si) { return _si ? this.addClass(_c) : this.removeClass(_c); };

const contexto = { $: $, document: {}, registerScreen: () => {} };
contexto.window = contexto;
vm.createContext(contexto);
[guiaJs, guiaEs].forEach((f) => vm.runInContext(fs.readFileSync(f, 'utf8'), contexto, { filename: f }));

const pinta = (_encabezados) =>
{
	const guia = contexto.SkillbookGuideInstance;
	if (_encabezados) guia.setConfig({ EncabezadosEs: _encabezados });
	guia.search = $('<input/>');
	guia.list = $('<div class="fg-index"></div>');
	guia.page = $('<div class="fg-page"></div>');
	contexto.SkillbookData = [{
		id: 'actives.sb_prueba', name: '1. Prueba',
		lines: ['Description', 'Ataca al objetivo.', 'Basic Info', 'PA 4 / Fatiga 15', 'Additional Info', '+3 a todo.']
	}];
	guia.renderList();
	const textos = (_s) => guia.page.find(_s).nodos.map((n) => $(n).text());
	return { h3: textos('h3'), p: textos('p'), h2: textos('h2') };
};

const enIngles = pinta(null);
comprueba('sin la tabla, los encabezados del mod', enIngles.h3.join('|'), 'Description|Basic Info|Additional Info');
const es = pinta({ 'Description': 'Descripción', 'Basic Info': 'Información básica', 'Additional Info': 'Información adicional' });
comprueba('encabezados en castellano', es.h3.join('|'), 'Descripción|Información básica|Información adicional');
comprueba('el texto no cambia', es.p.join('|'), 'Ataca al objetivo.|PA 4 / Fatiga 15|+3 a todo.');
comprueba('el nombre no cambia', es.h2.join('|'), '1. Prueba');
console.log('FALLOS: ' + fallos());
