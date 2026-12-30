// Comprueba el rótulo de pausa de Reforged (reforged_es.js) contra el JS real
// del mod: al pausar, RF_showMessage escribe los dos textos y la capa castellana
// los cambia, también con la tecla que tenga el jugador en los ajustes.
//
// Uso (lo lanza test_build_dist.py):
//   node js_probe_reforged.js <tactical_screen.js de Reforged> <reforged_es.js>
// Al final imprime "FALLOS: <n>".
'use strict';
var fs = require('fs');
var vm = require('vm');

// Lo poco de jQuery que toca la pausa: hojas con texto dentro de un contenedor.
var Hoja = function (_t) { this.t = _t; this.length = 1; };
Hoja.prototype.html = Hoja.prototype.text = function (_v) { if (_v === undefined) return this.t; this.t = _v; return this; };
Hoja.prototype.children = function () { return {length: 0}; };
var cabecera = new Hoja('PAUSED'), pie = new Hoja('(Press Spacebar)');
var contenedor = {
	removeClass: function () {}, addClass: function () {},
	find: function () { return {addBack: function () { return {each: function (_f) { [cabecera, pie].forEach(function (h) { _f.call(h); }); }}; }}; }
};
var ctx = {
	$: function (_x) { return _x; }, console: console,
	Reforged: {Hooks: {}}, TacticalScreen: function () {}, RF_HitchanceOverlay: function () {}
};
ctx.TacticalScreen.prototype = {createDIV: function () {}, destroyDIV: function () {}};
vm.createContext(ctx);
vm.runInContext(fs.readFileSync(process.argv[2], 'utf8'), ctx);
vm.runInContext(fs.readFileSync(process.argv[3], 'utf8'), ctx);

var pantalla = {mRF_PausedWrapper: contenedor, mRF_PausedDiv: cabecera, mRF_PausedSpacebarDiv: pie};
var fallos = 0;
[['(Press Ctrl+Space to unpause)', '(Pulsa Ctrl+Espacio para reanudar)'], [null, null]].forEach(function (caso)
{
	ctx.TacticalScreen.prototype.RF_showMessage.call(pantalla, {Header: 'Paused', Subheader: caso[0]});
	if (cabecera.t !== 'En pausa' || pie.t !== caso[1]) { fallos++; console.log('  FALLO  ' + cabecera.t + ' / ' + pie.t); }
});
console.log('FALLOS: ' + fallos);
