// Checks the JS layer of Stronghold
// (src/ui/mods/mod_battle_brothers_es/stronghold_es.js) against the mod's real
// text table (ui/mods/const/stronghold_text.js): after loading it, no leaf of
// Stronghold.Text is still in English, each translation keeps the markers of
// the original ({0}, {price}, HTML tags) and the Spanish table has no keys
// that the mod no longer has, which would be silently lost.
//
// Usage (test_build_dist.py launches it):
//   node js_probe_stronghold.js <stronghold_text.js> <stronghold_es.js>
//
// At the end it prints "FALLOS: <n>".
'use strict';
var fs = require('fs');
var vm = require('vm');

var fallos = 0;
var falla = function (_msg) { fallos++; console.log('  FALLO  ' + _msg); };

// The little of jQuery that stronghold_es.js uses when it loads.
var $ = function () { throw new Error('jQuery no está en la sonda'); };
$.isArray = Array.isArray;
$.each = function (_o, _f) { Object.keys(_o).forEach(function (k) { _f(k, _o[k]); }); };
var ctx = {Stronghold: {}, $: $, console: console};
vm.createContext(ctx);
vm.runInContext(fs.readFileSync(process.argv[2], 'utf8'), ctx);
var ingles = JSON.parse(JSON.stringify(ctx.Stronghold.Text));

// The keys that vuelca() ignores: they are found by loading the Spanish into
// an empty table with the same shape, without going through vuelca.
var codigo = fs.readFileSync(process.argv[3], 'utf8');
var tabla = codigo.slice(codigo.indexOf('vuelca(Stronghold.Text, {') + 'vuelca(Stronghold.Text, '.length);
tabla = tabla.slice(0, tabla.indexOf('\n\t});') + 3);
var castellano = vm.runInNewContext('(' + tabla + ')');
vm.runInContext(codigo, ctx);
var resultado = ctx.Stronghold.Text;

var marcas = function (_s) { return (_s.match(/\{\w+\}|<\/?\w+>|<br>/g) || []).sort().join(' '); };
var hojas = 0;
var recorre = function (_en, _res, _ruta)
{
	Object.keys(_en).forEach(function (k)
	{
		var ruta = _ruta + '.' + k;
		if (typeof _en[k] === 'string')
		{
			hojas++;
			if (_res[k] === _en[k] && _en[k] !== '<li></li>') falla(ruta + ' sigue en inglés: ' + _en[k]);
			else if (marcas(_res[k]) !== marcas(_en[k])) falla(ruta + ' cambia las marcas: «' + marcas(_en[k]) + '» → «' + marcas(_res[k]) + '»');
		}
		else if (_en[k] !== null && typeof _en[k] === 'object') recorre(_en[k], _res[k], ruta);
	});
};
recorre(ingles, resultado, 'Text');

var sobra = function (_es, _en, _ruta)
{
	Object.keys(_es).forEach(function (k)
	{
		var ruta = _ruta + '.' + k;
		if (!(k in _en)) falla(ruta + ' no existe en el mod');
		else if (_es[k] !== null && typeof _es[k] === 'object' && !Array.isArray(_es[k])) sobra(_es[k], _en[k], ruta);
	});
};
sobra(castellano, ingles, 'Text');

console.log('  hojas revisadas: ' + hojas);
console.log('FALLOS: ' + fallos);
