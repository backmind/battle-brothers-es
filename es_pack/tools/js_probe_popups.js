// Comprueba con node que msu_es.js traduce las dos ventanas de avisos: la de
// MSU (popup.js, con las actualizaciones que monta msu_connection.js) y la de
// errores de Modern Hooks (fps_module.js), con sus JS reales.
//
// En el juego las dos ventanas pueden estar ya dibujadas cuando carga
// msu_es.js (registerLateJS va después de que MSU y MH registren sus
// pantallas), o dibujarse después: se prueban los dos órdenes.
//
// Uso (lo lanza test_build_dist.py):
//   node js_probe_popups.js <popup.js de MSU> <msu_connection.js de MSU> <fps_module.js de MH> <msu_es.js>
// Al final imprime "FALLOS: <n>".
'use strict';
const fs = require('fs');
const vm = require('vm');
const { $, J, comprobador } = require('./js_mini_jquery.js');

const [popupJs, conexionJs, fpsJs, msuEs] = process.argv.slice(2);
const { comprueba, fallos } = comprobador();

// $(document).ready guarda la función: la pantalla de MH se crea a mano.
J.prototype.ready = function () { return this; };
const creaContexto = () =>
{
	const contexto = {
		$: $, jQuery: $, console: console, Path: { GFX: 'coui://gfx/' },
		document: {}, engine: { call: () => {} }, setTimeout: () => {}, SQ: { call: () => {} },
		openURL: () => {}, Screens: {},
		// La base de MSUConnection (backend_connection.js): no hace falta nada suyo.
		MSUBackendConnection: function () {},
		// La del main.html del juego, que fps_module.js guarda y sustituye.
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
	// setState anima con velocity: no hace falta para leer los textos.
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

	// Una actualización con notas, montada por el showModUpdates real.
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
