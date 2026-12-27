// Comprueba con node que la causa de muerte del obituario cabe en su columna:
// anchos_es.js sobre el world_obituary_screen.js real, el del pack o el de
// Legends (que tiene más columnas y deja menos sitio).
//
// Uso (lo lanza test_build_dist.py): node js_probe_obituario.js <world_obituary_screen.js> <anchos_es.js> <ancho en rem>
// Al final imprime "FALLOS: <n>".
'use strict';
const fs = require('fs');
const vm = require('vm');
const { $, comprobador } = require('./js_mini_jquery.js');

const [obituarioJs, anchosJs, ancho] = process.argv.slice(2);
const { comprueba, fallos } = comprobador();

const contexto = { $: $, jQuery: $, console: console, Path: { GFX: 'coui://gfx/' }, MSU: { getSettingValue: () => 0 } };
contexto.window = contexto;
vm.createContext(contexto);
[obituarioJs, anchosJs].forEach((f) => vm.runInContext(fs.readFileSync(f, 'utf8'), contexto, { filename: f }));

const pantalla = Object.assign(Object.create(contexto.WorldObituaryScreen.prototype),
	{ mListScrollContainer: $('<div class="scroll-container"/>') });
const causas = [
	'Desangrado',
	'Muerto a golpes por un thrall bárbaro',
	'Acuchillado por un maestro de bestias bárbaro',
	'Muerto a golpes por un arquero de arco largo de compañía libre'
];
causas.forEach((c) => pantalla.addListEntry({ Name: 'Hans', TimeWithCompany: 1, Battles: 1, Kills: 0, KilledBy: c }));
const celdas = pantalla.mListScrollContainer.find('.killed-by');
comprueba('una celda por caído', celdas.length, causas.length);
const letra = (_i) => parseFloat(celdas.eq(_i).css('font-size'));
causas.forEach((c, i) =>
{
	const celda = celdas.eq(i);
	comprueba('el texto no cambia: ' + c, celda.text(), c);
	comprueba('ancho, una línea y puntos suspensivos',
		['width', 'white-space', 'overflow', 'text-overflow'].map((k) => celda.css(k)).join(', '),
		ancho + 'rem, nowrap, hidden, ellipsis');
});
comprueba('letra de siempre si cabe', letra(0) + ', ' + letra(1), '1.8, 1.8');
comprueba('letra menor si no cabe', letra(2) < 1.8 && letra(2) > 1.4, true);
comprueba('letra mínima, y el resto con puntos suspensivos', letra(3), 1.4);

console.log('FALLOS: ' + fallos());
