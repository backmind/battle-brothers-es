// Checks with node that msu_es.js translates the two notice windows: the MSU one (popup.js, with the
// updates that msu_connection.js builds) and the Modern Hooks error one (fps_module.js), with their real
// JS files.
//
// In the game both windows may already be drawn when msu_es.js loads (registerLateJS comes after MSU and
// MH register their screens), or be drawn later: both orders are tested.
//
// Usage (test_build_dist.py launches it):
//   node js_probe_popups.js <MSU popup.js> <MSU msu_connection.js> <MH fps_module.js> <msu_es.js>
//
// At the end it prints "FALLOS: <n>".
'use strict';
const fs = require('fs');
const vm = require('vm');
const { $, J, comprobador } = require('./js_mini_jquery.js');

const [popupJs, conexionJs, fpsJs, msuEs] = process.argv.slice(2);
const { comprueba, fallos } = comprobador();

// $(document).ready ignores the function: the MH screen is created by hand.
J.prototype.ready = function () { return this; };
const creaContexto = () =>
{
	const contexto = {
		$: $, jQuery: $, console: console, Path: { GFX: 'coui://gfx/' },
		document: {}, engine: { call: () => {} }, setTimeout: () => {}, SQ: { call: () => {} },
		openURL: () => {}, Screens: {},
		// The base of MSUConnection (backend_connection.js): nothing of it is needed.
		MSUBackendConnection: function () {},
		// The one in the game's main.html, which fps_module.js stores and replaces.
		registerScreens: function () {}
	};
	contexto.registerScreen = (_nombre, _pantalla) => { contexto.Screens[_nombre] = _pantalla; };
	contexto.window = contexto;
	vm.createContext(contexto);
	contexto.carga = (_f) => vm.runInContext(fs.readFileSync(_f, 'utf8'), contexto, { filename: _f });
	contexto.carga(popupJs);
	contexto.carga(conexionJs);
	contexto.carga(fpsJs);
	contexto.MSU = { Popup: contexto.Screens.MSUPopup };
	// setState animates with velocity: it is not needed to read the texts.
	contexto.Screens.MSUPopup.setState = () => {};
	contexto.Screens.ModernHooksConnection = new contexto.ModernHooksConnection();
	return contexto;
};
const raiz = () => $('<div class="root-screen"/>');
const tituloMSU = (_p) => _p.mTitle.text();
const botonMSU = (_p) => _p.mOkButton.findButtonText().text();
const tituloMH = (_m) => _m.mTitle.text();
const botonMH = (_m) => _m.mFooterContainer.find('.ok-button').findButtonText().text();

console.log('=== MSU: ventana dibujada antes de cargar msu_es.js ===');
{
	const c = creaContexto();
	const p = c.Screens.MSUPopup;
	p.createDIV(raiz());
	comprueba('sin el pack: título en inglés', tituloMSU(p), 'Info Popup');
	c.carga(msuEs);
	comprueba('título', tituloMSU(p), 'Aviso');
	comprueba('botón', botonMSU(p), 'Aceptar');
	p.setForceQuit(true);
	comprueba('error fatal: botón', botonMSU(p), 'Salir del juego');
	p.setForceQuit(false);
	comprueba('sin error fatal: botón', botonMSU(p), 'Aceptar');

	p.createSmallDIV(raiz());
	p.setSmallContainerInfo('3 mods checked<br>1 update');
	comprueba('recuento en plural y singular', p.mSmallContainerInfo.html(), '3 mods comprobados<br>1 actualización');
	p.setSmallContainerInfo('1 mod checked<br>2 updates');
	comprueba('recuento en singular y plural', p.mSmallContainerInfo.html(), '1 mod comprobado<br>2 actualizaciones');

	// An update with notes, built by the real showModUpdates.
	new c.MSUConnection().showModUpdates({
		mod_es: { UpdateInfo: { name: 'Mod ES', currentVersion: '1.0.0', availableVersion: '1.1.0', updateType: 'MINOR', sources: [], changes: 'Arreglos', isNew: true } }
	});
	const entrada = p.mListScrollContainer.children().eq(0);
	comprueba('versión disponible', entrada.find('.msu-mod-version-info').html(), '1.0.0 => 1.<span style="color:red;">1.0</span> (actualización disponible)');
	const nota = () => entrada.find('div').filter(function () { return /notas del parche|patch notes/.test($(this).text()); }).text();
	comprueba('notas: ocultar', nota(), 'Haz clic para ocultar las notas del parche');
	entrada.click();
	comprueba('notas tras un clic: ver', nota(), 'Haz clic para ver las notas del parche');
	entrada.click();
	comprueba('notas tras otro clic: ocultar', nota(), 'Haz clic para ocultar las notas del parche');
	comprueba('recuento de showModUpdates', p.mSmallContainerInfo.html(), '1 mod comprobado<br>1 actualización');
}

console.log('=== MSU: ventana dibujada después ===');
{
	const c = creaContexto();
	c.carga(msuEs);
	const p = c.Screens.MSUPopup;
	p.createDIV(raiz());
	comprueba('título', tituloMSU(p), 'Aviso');
	comprueba('botón', botonMSU(p), 'Aceptar');
}

console.log('=== Modern Hooks: ventana dibujada antes de cargar msu_es.js ===');
{
	const c = creaContexto();
	const m = c.Screens.ModernHooksConnection;
	m.createDIV(raiz());
	comprueba('sin el pack: título en inglés', tituloMH(m), 'Mod Error');
	c.carga(msuEs);
	comprueba('título', tituloMH(m), 'Error de mod');
	comprueba('botón', botonMH(m), 'Aceptar');
	m.forceQuit(true);
	comprueba('error fatal: título', tituloMH(m), 'Error fatal de mod');
	comprueba('error fatal: botón', botonMH(m), 'Salir del juego');
	m.forceQuit(false);
	comprueba('sin error fatal: título', tituloMH(m), 'Error de mod');
	comprueba('sin error fatal: botón', botonMH(m), 'Aceptar');
}

console.log('=== Modern Hooks: ventana dibujada después ===');
{
	const c = creaContexto();
	c.carga(msuEs);
	const m = new c.ModernHooksConnection();
	m.createDIV(raiz());
	comprueba('título', tituloMH(m), 'Error de mod');
	comprueba('botón', botonMH(m), 'Aceptar');
}

console.log('FALLOS: ' + fallos());
