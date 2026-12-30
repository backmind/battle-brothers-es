// Checks with node the style tweaks of anchos_es.js on the real modules of the port and the shop (the pack's
// copies, which only differ from the game's in the text: check_ui_drift.py watches that).
//
// Usage (test_build_dist.py launches it): node js_probe_anchos.js <..._travel_dialog_module.js>
// <..._shop_dialog_module.js> <anchos_es.js>
//
// At the end it prints "FALLOS: <n>".
'use strict';
const fs = require('fs');
const vm = require('vm');
const { $, comprobador } = require('./js_mini_jquery.js');

const [puertoJs, tiendaJs, anchosJs] = process.argv.slice(2);
const { comprueba, fallos } = comprobador();
$.fn.createImage = function () { const img = $('<img/>'); this.append(img); return img; };

const contexto = {
	$: $, jQuery: $, console: console, Path: { GFX: 'coui://gfx/', ITEMS: 'coui://gfx/ui/items/' },
	XBBCODE: { process: (_o) => ({ html: _o.text }) },
	Asset: { ICON_ASSET_MONEY: 'money.png' }, Helper: { numberWithCommas: String }
};
contexto.window = contexto;
vm.createContext(contexto);
const carga = (_f) => vm.runInContext(fs.readFileSync(_f, 'utf8'), contexto, { filename: _f });

// Without the port module, the file does nothing and does not fail.
let error = null;
try { carga(anchosJs); } catch (e) { error = String(e); }
comprueba('sin el módulo del puerto no falla', error, null);

carga(puertoJs);
carga(tiendaJs);
// The screen is built before the late JS loads, as in the game.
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

// The sale notice: the name can take up two lines without running over the description.
const aviso = contexto.WorldTownScreenShopDialogModule.prototype.createSwapConfirmationDialogContent.call(
	{}, { Icon: 'a.png', Name: 'Capa Nocturna de Oswall el Extraño' }, '¡Este artículo es único!');
comprueba('aviso de venta: el nombre no cambia', aviso.find('.name').text(), 'Capa Nocturna de Oswall el Extraño');
comprueba('aviso de venta: altura libre', aviso.find('.name').css('height') + ' ' + aviso.find('.name').css('line-height'), 'auto 2.6rem');
comprueba('aviso de venta: la descripción va detrás', aviso.find('.description').css('margin-top'), '0.3rem');

// The tabs of the mod settings.
const letra = (_b) => parseFloat(_b.find('.label').css('font-size') || '1.8');
const barra = $('<div class="l-tab-button"/>');
$('<div class="msu-settings-screen"/>').append(barra);
comprueba('pestaña de ajustes larga', letra(barra.createTabTextButton('Depuración y desarrollo')) <= 1.38, true);
comprueba('pestaña de ajustes corta', letra(barra.createTabTextButton('Obituario')), 1.8);
comprueba('otras pestañas no se tocan', letra($('<div/>').createTabTextButton('Depuración y desarrollo')), 1.8);

console.log('FALLOS: ' + fallos());
