// Comprueba con node los retoques de estilo de anchos_es.js sobre el módulo real
// del puerto (la copia del pack, que solo se distingue de la del juego en el
// texto: lo vigila check_ui_drift.py).
//
// Uso (lo lanza test_build_dist.py): node js_probe_anchos.js <world_town_screen_travel_dialog_module.js> <anchos_es.js>
// Al final imprime "FALLOS: <n>".
'use strict';
const fs = require('fs');
const vm = require('vm');
const { $, comprobador } = require('./js_mini_jquery.js');

const [puertoJs, anchosJs] = process.argv.slice(2);
const { comprueba, fallos } = comprobador();
$.fn.createImage = function () { const img = $('<img/>'); this.append(img); return img; };

const contexto = {
	$: $, jQuery: $, console: console, Path: { GFX: 'coui://gfx/' },
	Asset: { ICON_ASSET_MONEY: 'money.png' }, Helper: { numberWithCommas: String }
};
contexto.window = contexto;
vm.createContext(contexto);
const carga = (_f) => vm.runInContext(fs.readFileSync(_f, 'utf8'), contexto, { filename: _f });

// Sin el módulo del puerto, el fichero no hace nada ni falla.
let error = null;
try { carga(anchosJs); } catch (e) { error = String(e); }
comprueba('sin el módulo del puerto no falla', error, null);

carga(puertoJs);
// La pantalla se construye antes de que cargue el JS tardío, como en el juego.
const puerto = Object.assign(Object.create(contexto.WorldTownScreenTravelDialogModule.prototype),
	{ mListScrollContainer: $('<div class="scroll-container"/>') });
carga(anchosJs);
['Navegar a Muelle de la Roca', 'Navegar a Desembarco del Caballero'].forEach((n) =>
	puerto.addListEntry({ ListName: n, ListImagePath: 'a.png', FactionImagePath: null, Cost: 100 }));
const nombres = puerto.mListScrollContainer.find('.row.is-top .name');
comprueba('dos destinos', nombres.length, 2);
comprueba('el texto no cambia', nombres.eq(0).text(), 'Navegar a Muelle de la Roca');
comprueba('una sola línea', nombres.eq(0).css('white-space') + ', ' + nombres.eq(1).css('white-space'), 'nowrap, nowrap');
comprueba('letra del destino corto', nombres.eq(0).css('font-size'), '1.8rem');
comprueba('letra del destino largo', nombres.eq(1).css('font-size'), '1.6rem');

console.log('FALLOS: ' + fallos());
