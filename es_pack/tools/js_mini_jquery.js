// Minimal jQuery for the JS probes with node (js_probe_legends_ui.js,
// js_probe_popups.js and others): elements with classes, html, children, data
// and events, and just enough of the game's controls (text, tab and image
// buttons, scrolling lists, dialogs). It is not a DOM: it is enough to call the
// real methods of the mods and read what they leave painted.
'use strict';

function Nodo(_tag, _clases, _html)
{
	this.tag = _tag;
	this.clases = new Set(_clases);
	this.interior = _html || '';
	this.hijos = [];
	this.datos = {};
	this.estilo = {};
	this.eventos = {};
}
const sinEtiquetas = (_h) => _h.replace(/<[^>]*>/g, '');
const casaSimple = (_n, _s) =>
{
	if (_s === '*') return true;
	const m = /^([a-z]\w*|)((?:\.[\w-]+)*)$/.exec(_s);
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
		partes.forEach((p) =>
		{
			const soloPrimero = /:first$/.test(p);
			const s = p.replace(/:first$/, '');
			actual = [].concat(...actual.map((r) => descendientes(r).filter((n) => casaSimple(n, s))));
			if (soloPrimero) actual = actual.slice(0, 1);
		});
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
		// <div/>, <div>...</div> and unclosed <div>, which jQuery also accepts.
		const m = /^\s*<(\w+)([^>]*?)(?:\/>|>([\s\S]*)<\/\1>|>)\s*$/.exec(_x);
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
$.isArray = Array.isArray;
$.proxy = (_f, _this) => function () { return _f.apply(_this, arguments); };
$.each = function (_obj, _f)
{
	if (Array.isArray(_obj)) _obj.forEach((v, i) => _f(i, v));
	else Object.keys(_obj).forEach((k) => _f(k, _obj[k]));
};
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
const adopta = (_padre, _nodos) => { _nodos.forEach((n) => { n.padre = _padre; }); return _nodos; };
J.prototype.append = function (_x) { if (primero(this)) primero(this).hijos.push(...adopta(primero(this), $(_x).nodos)); return this; };
J.prototype.prepend = function (_x) { if (primero(this)) primero(this).hijos.unshift(...adopta(primero(this), $(_x).nodos)); return this; };
J.prototype.parent = function () { return new J(primero(this) && primero(this).padre ? [primero(this).padre] : []); };
// closest only with ".clase", which is what the pack's .js files use.
J.prototype.closest = function (_s)
{
	let n = primero(this);
	while (n && !n.clases.has(_s.slice(1))) n = n.padre;
	return new J(n ? [n] : []);
};
J.prototype.appendTo = function (_x) { $(_x).append(this); return this; };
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
J.prototype.attr = function (_k, _v)
{
	if (_v === undefined) return primero(this) ? (primero(this).atributos || {})[_k] : undefined;
	this.nodos.forEach((n) => { (n.atributos = n.atributos || {})[_k] = _v; });
	return this;
};
J.prototype.hide = function () { return this.addClass('display-none'); };
J.prototype.show = function () { return this.removeClass('display-none'); };
J.prototype.remove = function () { return this; };
J.prototype.empty = function () { this.nodos.forEach((n) => { n.interior = ''; n.hijos = []; }); return this; };
J.prototype.bindTooltip = function () { return this; };
J.prototype.unbindTooltip = function () { return this; };
J.prototype.enableButton = function () { return this; };
// Events: on, off and trigger as in jQuery; click(fn) and mousedown(fn) bind,
// click() with no argument fires. The handlers receive the node as this.
J.prototype.on = function (_evento, _f)
{
	this.nodos.forEach((n) => { (n.eventos[_evento] = n.eventos[_evento] || []).push(_f); });
	return this;
};
J.prototype.off = function (_evento) { this.nodos.forEach((n) => { delete n.eventos[_evento]; }); return this; };
J.prototype.trigger = function (_evento)
{
	this.nodos.forEach((n) => (n.eventos[_evento] || []).slice().forEach((f) => f.call(n, { stopPropagation: () => {} })));
	return this;
};
J.prototype.click = function (_f) { return typeof _f === 'function' ? this.on('click', _f) : this.trigger('click'); };
J.prototype.mousedown = function (_f) { return this.on('mousedown', _f); };
// Game controls: a button is a node with a .label inside. The callback receives
// the button, as in controls/button.js, and is bound as a click (off removes
// it, as in the game).
const creaBoton = function (_texto, _callback, _clases)
{
	const boton = $('<div class="ui-control button"/>');
	if (_clases) boton.addClass(_clases);
	boton.append($('<div class="label"/>').html(_texto));
	boton.data('callback', _callback);
	if (typeof _callback === 'function') boton.on('click', function () { _callback(boton); });
	this.append(boton);
	return boton;
};
J.prototype.createTextButton = creaBoton;
J.prototype.createTabTextButton = creaBoton;
J.prototype.createImageButton = function (_imagen, _callback) { return creaBoton.call(this, '', _callback); };
J.prototype.changeButtonImage = function () { return this; };
J.prototype.findButtonText = function () { return this.find('.label'); };
J.prototype.changeButtonText = function (_t) { this.findButtonText().html(_t); return this; };
J.prototype.createList = function (_n, _clases)
{
	const lista = $('<div class="ui-control list"/>');
	if (_clases) lista.addClass(_clases);
	lista.append($('<div class="scroll-container"/>'));
	this.append(lista);
	return lista;
};
J.prototype.findListScrollContainer = function () { return this.find('.scroll-container'); };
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

// Count of checks: comprueba(título, obtenido, esperado) (title, obtained,
// expected) prints "ok" or "FALLO" with the two values, and fallos() gives the
// total.
const comprobador = () =>
{
	let fallos = 0;
	const comprueba = (titulo, obtenido, esperado) =>
	{
		const ok = obtenido === esperado;
		if (!ok) fallos++;
		console.log((ok ? '  ok     ' : '  FALLO  ') + titulo + (ok ? '' : `\n           obtenido: ${JSON.stringify(obtenido)}\n           esperado: ${JSON.stringify(esperado)}`));
	};
	return { comprueba, fallos: () => fallos };
};

module.exports = { $, J, Nodo, dialogo, comprobador };
