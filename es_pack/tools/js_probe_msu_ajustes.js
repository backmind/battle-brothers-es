// Checks with node that the mod settings screen says "Ajustes de mods" ("Mod settings") and "Aceptar"
// ("OK"), and that the new campaign page of Legends 20 says "Nueva campaña" ("New campaign") and "Empezar
// campaña" ("Start campaign") and hides the list of mods, whatever the order in which the game loads
// msu_es.js and the real msu_new_campaign_dialog.js of Legends. The page name arrives translated
// ("Campaña"), as Rosetta sends it from getUIData; the id does not.
//
// The screen is a mock with the MSU flow: show() calls switchToPage(), which is what Legends wraps. The
// elements are a registry by selector, with just the bits of jQuery the two files use.
//
// Usage (test_build_dist.py launches it): node js_probe_msu_ajustes.js <msu_es.js>
// <msu_new_campaign_dialog.js>
//
// At the end it prints "FALLOS: <n>".
'use strict';
const fs = require('fs');
const vm = require('vm');

const [msuEs, legends] = process.argv.slice(2);
let fallos = 0;
const comprueba = (titulo, obtenido, esperado) => {
	const ok = obtenido === esperado;
	if (!ok) fallos++;
	console.log((ok ? '  ok     ' : '  FALLO  ') + titulo + (ok ? '' : `\n           obtenido: ${JSON.stringify(obtenido)}\n           esperado: ${JSON.stringify(esperado)}`));
};

function Elemento(registro, selector)
{
	this.registro = registro;
	this.selector = selector;
	this.texto = '';
	this.oculto = false;
	this.estilo = {};
	this.length = 1;
}
Elemento.prototype.text = function (_t) { if (_t === undefined) return this.texto; this.texto = String(_t); return this; };
Elemento.prototype.html = Elemento.prototype.text;
Elemento.prototype.hide = function () { this.oculto = true; return this; };
Elemento.prototype.show = function () { this.oculto = false; return this; };
Elemento.prototype.css = function (_k, _v)
{
	if (typeof _k === 'object') Object.assign(this.estilo, _k); else this.estilo[_k] = _v;
	return this;
};
Elemento.prototype.find = function (_sel) { return this.registro.get(_sel); };
Elemento.prototype.filter = function () { return this; };
Elemento.prototype.changeButtonText = function (_t) { this.registro.get(this.selector + ' .label').text(_t); return this; };
Elemento.prototype.findDialogTitle = function () { return this.registro.get('titulo'); };
Elemento.prototype.findDialogSubTitle = function () { return this.registro.get('subtitulo'); };
Elemento.prototype.findDialogContentContainer = function () { return this.registro.get('contenido'); };

function Registro() { this.elementos = {}; }
Registro.prototype.get = function (_sel)
{
	if (!(_sel in this.elementos)) this.elementos[_sel] = new Elemento(this, _sel);
	return this.elementos[_sel];
};

// MSU: createDIV paints the texts in English; show and switchToPage change the page.
function ModSettingsScreen() { this.registro = new Registro(); }
ModSettingsScreen.prototype.createDIV = function ()
{
	this.mContainer = this.registro.get('pantalla');
	this.mDialogContainer = this.mContainer;
	this.mDialogContainer.findDialogTitle().text('Mod Settings');
	this.mContainer.find('.main-save-button').changeButtonText('Save');
	this.mActiveSettings = [];
};
ModSettingsScreen.prototype.switchToPage = function (_panel, _page) { this.mActivePage = _page; };
ModSettingsScreen.prototype.show = function (_panel, _page) { this.switchToPage(_panel, _page); };
ModSettingsScreen.prototype.hide = function () {};

const legendsPanel = { id: 'mod_legends' };
const campania = { id: 'Campaign Options', name: 'Campaña' };
const general = { id: 'General', name: 'General' };
const otroPanel = { id: 'mod_otro' };

const escenario = (_titulo, _ficheros) =>
{
	console.log('=== ' + _titulo + ' ===');
	const $ = () => new Registro().get('suelto');
	const contexto = { ModSettingsScreen: function () { ModSettingsScreen.call(this); }, $: $, console: console };
	contexto.ModSettingsScreen.prototype = Object.create(ModSettingsScreen.prototype);
	contexto.window = contexto;
	vm.createContext(contexto);
	_ficheros.forEach((f) => vm.runInContext(fs.readFileSync(f, 'utf8'), contexto, { filename: f }));
	const p = new contexto.ModSettingsScreen();
	p.createDIV();
	const titulo = () => p.registro.get('titulo').text();
	const boton = () => p.registro.get('.main-save-button .label').text();
	const lista = () => p.registro.get('.l-list-container').oculto;
	const izquierda = () => p.registro.get('.l-page-container').estilo.left;

	p.show(legendsPanel, campania);
	comprueba('campaña nueva: título', titulo(), 'Nueva campaña');
	comprueba('campaña nueva: botón', boton(), 'Empezar campaña');
	comprueba('campaña nueva: lista de mods oculta', lista(), true);
	comprueba('campaña nueva: página a 13rem', izquierda(), '13rem');
	p.switchToPage(legendsPanel, general);
	comprueba('otra página de Legends: título', titulo(), 'Ajustes de mods');
	comprueba('otra página de Legends: botón', boton(), 'Aceptar');
	p.switchToPage(otroPanel, general);
	comprueba('página de otro mod: título', titulo(), 'Ajustes de mods');
	comprueba('página de otro mod: botón', boton(), 'Aceptar');
	// A second opening does not wrap again.
	const antes = contexto.ModSettingsScreen.prototype.switchToPage;
	p.show(legendsPanel, campania);
	comprueba('segunda apertura: título', titulo(), 'Nueva campaña');
	comprueba('segunda apertura: no se vuelve a envolver', contexto.ModSettingsScreen.prototype.switchToPage === antes, true);
};

escenario('msu_es.js antes que Legends', [msuEs, legends]);
escenario('Legends antes que msu_es.js', [legends, msuEs]);

console.log('FALLOS: ' + fallos);
