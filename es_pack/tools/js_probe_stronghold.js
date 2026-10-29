// Comprueba la capa JS de Stronghold (src/ui/mods/mod_battle_brothers_es/
// stronghold_es.js) contra la tabla de textos real del mod
// (ui/mods/const/stronghold_text.js): después de cargarla, ninguna hoja de
// Stronghold.Text sigue en inglés, cada traducción conserva los marcadores del
// original ({0}, {price}, etiquetas HTML) y la tabla castellana no tiene
// claves que el mod ya no tenga, que se perderían en silencio.
//
// Uso (lo lanza test_build_dist.py):
//   node js_probe_stronghold.js <stronghold_text.js> <stronghold_es.js>
// Al final imprime "FALLOS: <n>".
'use strict';
var fs = require('fs');
var vm = require('vm');

var fallos = 0;
var falla = function (_msg) { fallos++; console.log('  FALLO  ' + _msg); };

// Lo poco de jQuery que usa stronghold_es.js al cargarse.
var $ = function () { throw new Error('jQuery no está en la sonda'); };
$.isArray = Array.isArray;
$.each = function (_o, _f) { Object.keys(_o).forEach(function (k) { _f(k, _o[k]); }); };
var ctx = {Stronghold: {}, $: $, console: console};
vm.createContext(ctx);
vm.runInContext(fs.readFileSync(process.argv[2], 'utf8'), ctx);
var ingles = JSON.parse(JSON.stringify(ctx.Stronghold.Text));

// Las claves que vuelca() ignora: se ven cargando el castellano en una tabla
// vacía con la misma forma, sin pasar por vuelca.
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
