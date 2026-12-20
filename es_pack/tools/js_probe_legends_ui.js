// Comprueba con node que legends_es.js traduce lo que los JS reales de Legends
// escriben en inglés después de dibujar la pantalla (en cada actualización, con
// .html() o con un texto que llega de Squirrel), y que no estropea lo que
// Legends decide por un texto.
//
// Carga los ficheros de Legends del zip (como el juego, antes que el pack: el
// pack registra su JS con registerLateJS) y después legends_es.js, en un
// contexto con un jQuery mínimo: elementos con clases, html, hijos y data, y
// lo justo de los controles del juego (botones de texto y de pestaña). Llama a
// los métodos reales de Legends sobre un objeto con los miembros que usan.
//
// Uso (lo lanza test_build_dist.py): node js_probe_legends_ui.js <carpeta ui de Legends> <legends_es.js>
// Al final imprime "FALLOS: <n>".
'use strict';
const fs = require('fs');
const path = require('path');
const vm = require('vm');

const [dirUi, legendsEs] = process.argv.slice(2);
let fallos = 0;
const comprueba = (titulo, obtenido, esperado) => {
	const ok = obtenido === esperado;
	if (!ok) fallos++;
	console.log((ok ? '  ok     ' : '  FALLO  ') + titulo + (ok ? '' : `\n           obtenido: ${JSON.stringify(obtenido)}\n           esperado: ${JSON.stringify(esperado)}`));
};

// --- jQuery mínimo -------------------------------------------------------
function Nodo(_tag, _clases, _html)
{
	this.tag = _tag;
	this.clases = new Set(_clases);
	this.interior = _html || '';
	this.hijos = [];
	this.datos = {};
	this.estilo = {};
}
const sinEtiquetas = (_h) => _h.replace(/<[^>]*>/g, '');
const casaSimple = (_n, _s) =>
{
	if (_s === '*') return true;
	const m = /^([a-z]*)((?:\.[\w-]+)*)$/.exec(_s);
	if (!m) return false;
	if (m[1] && m[1] !== _n.tag) return false;
	return m[2].split('.').filter(Boolean).every((c) => _n.clases.has(c));
};
const descendientes = (_n) => _n.hijos.reduce((a, h) => a.concat([h], descendientes(h)), []);
const busca = (_raices, _selector) =>
{
	const res = [];
	_selector.split(',').map((s) => s.trim().split(/\s+/)).forEach((partes) =>
	{
		let actual = _raices;
		partes.forEach((p) => { actual = [].concat(...actual.map((r) => descendientes(r).filter((n) => casaSimple(n, p)))); });
		actual.forEach((n) => { if (!res.includes(n)) res.push(n); });
	});
	return res;
};

function J(_nodos) { this.nodos = _nodos; this.length = _nodos.length; }
const $ = function (_x)
{
	if (_x instanceof J) return _x;
	if (_x instanceof Nodo) return new J([_x]);
	if (typeof _x === 'string')
	{
		const m = /^\s*<(\w+)([^>]*?)(?:\/>|>([\s\S]*)<\/\1>)\s*$/.exec(_x);
		if (m)
		{
			const clase = /class="([^"]*)"/.exec(m[2]);
			return new J([new Nodo(m[1], clase ? clase[1].split(/\s+/).filter(Boolean) : [], m[3])]);
		}
	}
	return new J([]);
};
$.fn = J.prototype;
$.extend = Object.assign;
const primero = (_j) => _j.nodos[0];
J.prototype.html = function (_v)
{
	if (_v === undefined) return primero(this) ? primero(this).interior : undefined;
	this.nodos.forEach((n) => { n.interior = String(_v); n.hijos = []; });
	return this;
};
J.prototype.text = function (_v)
{
	if (_v === undefined) return primero(this) ? sinEtiquetas(primero(this).interior) : '';
	return this.html(String(_v));
};
J.prototype.append = function (_x) { if (primero(this)) primero(this).hijos.push(...$(_x).nodos); return this; };
J.prototype.find = function (_s) { return new J(busca(this.nodos, _s)); };
J.prototype.children = function () { return new J(primero(this) ? primero(this).hijos.slice() : []); };
J.prototype.each = function (_f) { this.nodos.forEach((n, i) => _f.call(n, i, n)); return this; };
J.prototype.filter = function (_f) { return new J(this.nodos.filter((n, i) => _f.call(n, i, n))); };
J.prototype.last = function () { return new J(this.nodos.slice(-1)); };
J.prototype.eq = function (_i) { return new J(this.nodos.slice(_i, _i + 1)); };
J.prototype.addClass = function (_c) { this.nodos.forEach((n) => _c.split(/\s+/).forEach((c) => n.clases.add(c))); return this; };
J.prototype.removeClass = function (_c) { this.nodos.forEach((n) => _c.split(/\s+/).forEach((c) => n.clases.delete(c))); return this; };
J.prototype.hasClass = function (_c) { return this.nodos.some((n) => n.clases.has(_c)); };
J.prototype.css = function (_k, _v)
{
	if (typeof _k === 'string' && _v === undefined) return primero(this) ? primero(this).estilo[_k] : undefined;
	this.nodos.forEach((n) => { if (typeof _k === 'object') Object.assign(n.estilo, _k); else n.estilo[_k] = _v; });
	return this;
};
J.prototype.data = function (_k, _v)
{
	if (_v === undefined) return primero(this) ? primero(this).datos[_k] : undefined;
	this.nodos.forEach((n) => { n.datos[_k] = _v; });
	return this;
};
J.prototype.hide = function () { return this.addClass('display-none'); };
J.prototype.show = function () { return this.removeClass('display-none'); };
J.prototype.bindTooltip = function () { return this; };
J.prototype.unbindTooltip = function () { return this; };
J.prototype.enableButton = function () { return this; };
// Controles del juego: un botón es un nodo con un .label dentro; el callback
// recibe el botón, como en controls/button.js.
const creaBoton = function (_texto, _callback)
{
	const boton = $('<div class="ui-control button"/>');
	boton.append($('<div class="label"/>').html(_texto));
	boton.data('callback', _callback);
	this.append(boton);
	return boton;
};
J.prototype.createTextButton = creaBoton;
J.prototype.createTabTextButton = creaBoton;
J.prototype.findButtonText = function () { return this.find('.label'); };
J.prototype.changeButtonText = function (_t) { this.findButtonText().html(_t); return this; };
J.prototype.click = function () { const cb = this.data('callback'); if (cb) cb(this); return this; };
J.prototype.createPopupDialog = function (_titulo)
{
	const d = $('<div class="popup"/>');
	d.append($('<div class="title"/>').html(_titulo));
	d.addPopupDialogOkButton = () => d;
	d.addPopupDialogContent = (_c) => { d.append(_c); return d; };
	return d;
};
const dialogo = () =>
{
	const d = $('<div class="dialog"/>');
	d.append($('<div class="title"/>')).append($('<div class="subtitle"/>'));
	d.findDialogTitle = () => d.find('.title');
	d.findDialogSubTitle = () => d.find('.subtitle');
	return d;
};

// --- Contexto con los JS de Legends y después legends_es.js ---------------
const contexto = {
	$: $, jQuery: $, console: console, Path: { GFX: 'coui://gfx/' },
	WorldScreenTopbarIdentifier: { TimeInformation: { Day: 'day', Time: 'time', Degree: 'degree' } },
	CharacterScreenDatasourceIdentifier: { InventoryMode: { BattlePreparation: 0, Stash: 1, Ground: 2 } },
	// La pantalla del menú, que Legends no trae en JS: setLMOTD guarda lo que recibe.
	MainMenuScreen: function () {}
};
contexto.MainMenuScreen.prototype.setMOTD = function (_d) { this.motd = _d; };
contexto.MainMenuScreen.prototype.setLMOTD = function (_d) { this.lmotd = _d; };
contexto.window = contexto;
vm.createContext(contexto);
const carga = (_f) => vm.runInContext(fs.readFileSync(_f, 'utf8'), contexto, { filename: _f });
[
	'mods/screens/world/modules/camp/camp_screen_crafting_dialog_module.js',
	'screens/world/modules/world_screen_topbar/world_screen_topbar_daytime_module.js',
	'screens/character/modules/character_screen_right_panel/character_screen_right_panel_header_module.js',
	'screens/menu/modules/campaign_menu/new_campaign_menu_module.js',
	'mods/screens/world/modules/camp/camp_screen_commander_dialog_module.js'
].forEach((f) => carga(path.join(dirUi, f)));
carga(legendsEs);
const nuevo = (_clase, _miembros) => Object.assign(Object.create(contexto[_clase].prototype), _miembros);

// --- Casos ------------------------------------------------------------------
console.log('=== fabricación: los filtros salen con el título traducido ===');
{
	// Squirrel (legends.nut) manda el título traducido y el inglés en TitleEn.
	const filtros = { a: $('<div class="display-none"/>'), b: $('<div class="display-none"/>') };
	const m = nuevo('CampScreenCraftingDialogModule', { mDialogContainer: dialogo(), mCraftingFilters: filtros });
	m.loadFromData({ Title: 'Fabricación', TitleEn: 'Crafting', SubTitle: 'Fabricación' });
	comprueba('filtros visibles', filtros.a.hasClass('display-block') && !filtros.a.hasClass('display-none'), true);
	comprueba('título en castellano', m.mDialogContainer.findDialogTitle().html(), 'Fabricación');
	// Otro título (la misma clase sirve a otras tiendas): sin filtros.
	m.loadFromData({ Title: 'Otra tienda', TitleEn: 'Other' });
	comprueba('otra tienda: filtros ocultos', filtros.a.hasClass('display-none'), true);
	comprueba('otra tienda: título', m.mDialogContainer.findDialogTitle().html(), 'Otra tienda');
}

console.log('=== barra del mapa: el día ===');
{
	const m = nuevo('WorldScreenTopbarDayTimeModule', { mDayTimeText: $('<div/>'), mDayTimeImage: $('<div/>') });
	m.onTimeInformation(null, { day: 12, time: 'Mediodía', degree: 90 });
	comprueba('día y hora', m.mDayTimeText.html(), 'Día 12<br/>Mediodía');
}

console.log('=== ficha: pestañas del panel derecho ===');
{
	const puntos = { ventajas: 0, profesiones: 0 };
	const pestana = (_t) => $('<div class="l-button"/>').createTabTextButton(_t);
	const m = nuevo('CharacterScreenRightPanelHeaderModule', {
		mSwitchToInventoryButton: pestana('Stash'),
		mSwitchToPerksButton: pestana('Perks'),
		mSwitchToProfessionsButton: pestana('Professions'),
		mDataSource: { getBrotherPerkPoints: () => puntos.ventajas, getBrotherProfessionPoints: () => puntos.profesiones }
	});
	const texto = (_b) => m[_b].findButtonText().html();
	comprueba('al crearla: alijo', texto('mSwitchToInventoryButton'), 'Alijo');
	comprueba('al crearla: profesiones', texto('mSwitchToProfessionsButton'), 'Profesiones');
	m.updateButtonsByBrother({});
	comprueba('sin puntos: ventajas', texto('mSwitchToPerksButton'), 'Ventajas');
	comprueba('sin puntos: profesiones', texto('mSwitchToProfessionsButton'), 'Profesiones');
	puntos.ventajas = 2; puntos.profesiones = 1;
	m.updateButtonsByBrother({});
	comprueba('con puntos: ventajas', texto('mSwitchToPerksButton'), 'Ventajas (<span class="font-bold font-color-positive-value">2</span>)');
	comprueba('con puntos: profesiones', texto('mSwitchToProfessionsButton'), 'Profesiones (<span class="font-bold font-color-positive-value">1</span>)');
	const modo = contexto.CharacterScreenDatasourceIdentifier.InventoryMode;
	m.updateButtonsByInventoryMode(modo.Stash);
	comprueba('modo alijo', texto('mSwitchToInventoryButton'), 'Alijo');
	m.updateButtonsByInventoryMode(modo.Ground);
	comprueba('modo suelo (combate)', texto('mSwitchToInventoryButton'), 'Suelo');
}

console.log('=== campaña nueva: cabeceras de la lista de orígenes ===');
{
	const m = nuevo('NewCampaignMenuModule', {});
	const fila = $('<div class="row"/>');
	[0, 3, 4, 98, 99, 5].forEach((g) => m.addScenarioHeader(g, fila, ['Submod Origins']));
	const titulos = fila.children().nodos.map((n) => n.interior);
	comprueba('dificultad', titulos[0], 'Dificultad: <img src="coui://gfx/ui/images/difficulty_easy.png"/>');
	comprueba('con avatar', titulos[1], 'Con avatar');
	comprueba('especiales', titulos[2], 'Especiales');
	comprueba('a medida', titulos[3], 'A medida');
	comprueba('aleatorios', titulos[4], 'Aleatorios');
	comprueba('la de un submod no se toca', titulos[5], 'Submod Origins');
}

console.log('=== campamento: configuración de la recolección ===');
{
	const pulsados = [];
	const m = nuevo('CampScreenCommanderDialogModule', {
		notifyBackendPopupDialogIsVisible: () => {},
		notifyBackendPopupButtonPressed: (_id, _f) => pulsados.push(_id + ' ' + _f)
	});
	m.showGathererPopupDialog({ Buttons: ['Foraging', 'Mining'], States: { Foraging: true, Mining: false } });
	const dialogo = m.mPopupDialog;
	const botones = dialogo.find('.button');
	comprueba('título', dialogo.find('.title').html(), 'Configuración');
	comprueba('forrajeo activado', botones.eq(0).find('.label').text(), 'Forrajeo: sí');
	comprueba('minería desactivada', botones.eq(1).find('.label').text(), 'Minería: no');
	botones.eq(1).click();
	comprueba('tras pulsar: minería activada', botones.eq(1).find('.label').text(), 'Minería: sí');
	comprueba('tras pulsar: el ID sigue en inglés', botones.eq(1).data('ID'), 'Mining');
	comprueba('a Squirrel le llega el modo en inglés', pulsados.join(), 'Mining toggleMode');
	// Fuera de la ventana, createTextButton vuelve a ser el de siempre.
	comprueba('createTextButton restaurado', $('<div/>').createTextButton('Mining: ON').find('.label').text(), 'Mining: ON');
}

console.log('=== menú: aviso de DLC que faltan ===');
{
	// El texto que monta mod_legends/hooks/ui/screens/menu/main_menu_screen.nut
	// en la 20 (sin DLC) y en la 19.
	const m = new contexto.MainMenuScreen();
	m.setLMOTD("You are missing critical files!\nLegends extensively uses features and assets from all official DLCs. We would not be able to offer this mod's experience without all the awesome work from Overhype.\nMissing 'Beasts and Exploration' DLC\nMissing 'Warriors of the North' DLC\nMissing 'Blazing Deserts' DLC");
	comprueba('Legends 20', m.lmotd, "¡Te faltan archivos esenciales!\nLegends usa extensamente funciones y recursos de todos los DLC oficiales. No podríamos ofrecer la experiencia de este mod sin todo el increíble trabajo de Overhype.\nFalta el DLC 'Beasts and Exploration'\nFalta el DLC 'Warriors of the North'\nFalta el DLC 'Blazing Deserts'");
	m.setLMOTD("You are missing critical files!\nMissing 'Warriors of the North' DLC'\nMissing 'Blazing Deserts' DLC'");
	comprueba('Legends 19', m.lmotd, "¡Te faltan archivos esenciales!\nFalta el DLC 'Warriors of the North'\nFalta el DLC 'Blazing Deserts'");
}

console.log('FALLOS: ' + fallos);
