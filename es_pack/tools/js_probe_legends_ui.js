// Comprueba con node que legends_es.js traduce lo que los JS reales de Legends
// escriben en inglés después de dibujar la pantalla (en cada actualización, con
// .html() o con un texto que llega de Squirrel), y que no estropea lo que
// Legends decide por un texto.
//
// Carga los ficheros de Legends del zip (como el juego, antes que el pack: el
// pack registra su JS con registerLateJS) y después legends_es.js, en un
// contexto con el jQuery mínimo de js_mini_jquery.js. Llama a los métodos
// reales de Legends sobre un objeto con los miembros que usan.
//
// Uso (lo lanza test_build_dist.py): node js_probe_legends_ui.js <carpeta ui de Legends> <legends_es.js>
// Al final imprime "FALLOS: <n>".
'use strict';
const fs = require('fs');
const path = require('path');
const vm = require('vm');
const { $, dialogo, comprobador } = require('./js_mini_jquery.js');

const [dirUi, legendsEs] = process.argv.slice(2);
const { comprueba, fallos } = comprobador();

// --- Contexto con los JS de Legends y después legends_es.js ---------------
const contexto = {
	$: $, jQuery: $, console: console, Path: { GFX: 'coui://gfx/' },
	WorldScreenTopbarIdentifier: { TimeInformation: { Day: 'day', Time: 'time', Degree: 'degree' } },
	WorldScreenTopbarDatasourceIdentifier: { TimeInformation: { Updated: 'topbar.time-information.updated' } },
	Asset: {},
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
	'screens/character/modules/character_screen_right_panel/character_screen_profession_module.js',
	'screens/menu/modules/campaign_menu/new_campaign_menu_module.js',
	'mods/screens/world/modules/camp/camp_screen_commander_dialog_module.js',
	'screens/tooltip/tooltip_identifier.js',
	'screens/world/modules/world_town_screen/world_town_screen_hire_dialog_module.js',
	'screens/world/modules/world_town_screen/world_town_screen_taxidermist_dialog_module.js',
	'screens/world/modules/world_campfire_screen/world_campfire_screen_hire_dialog_module.js',
	'screens/world/world_combat_dialog.js'
].forEach((f) => carga(path.join(dirUi, f)));
const nuevo = (_clase, _miembros) => Object.assign(Object.create(contexto[_clase].prototype), _miembros);

// Lo que en el juego ya existe cuando llega legends_es.js: screens.js construye
// las pantallas (y sus módulos registran sus manejadores con jQuery.proxy en el
// constructor) y el menú principal pinta los orígenes al conectarse.
const alConstruir = {};
const datosBarra = { addListener: (_canal, _f) => { alConstruir[_canal] = _f; } };
const campaniaPintada = nuevo('NewCampaignMenuModule', {
	mScenariosRow: $('<div class="row"/>'),
	mContainer: $('<div/>'),
	mDialogContainer: dialogo()
});
campaniaPintada.mBannerListButton = campaniaPintada.mContainer.createTextButton('Choose Banner');
campaniaPintada.mCancelButton = campaniaPintada.mContainer.createTextButton('Cancel');
[0, 3, 4, 98, 99, 5].forEach((g) =>
{
	campaniaPintada.addScenarioHeader(g, campaniaPintada.mScenariosRow, ['Submod Origins']);
	campaniaPintada.mScenariosRow.append($('<div class="control">Special</div>'));
});
contexto.Screens = {
	MainMenuScreen: { mNewCampaignModule: campaniaPintada },
	WorldScreen: { mTopbarDayTimeModule: new contexto.WorldScreenTopbarDayTimeModule(datosBarra) }
};
carga(legendsEs);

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
	// El módulo se construyó antes de cargar legends_es.js y se dibuja después, al
	// entrar en el mapa. La hora llega por el manejador registrado al construirlo.
	const m = contexto.Screens.WorldScreen.mTopbarDayTimeModule;
	const registrados = Object.values(alConstruir);
	comprueba('el constructor registra un manejador', registrados.length, 1);
	m.createDIV($('<div/>'));
	registrados[0](null, { day: 12, time: 'Mediodía', degree: 90 });
	comprueba('día y hora', m.mDayTimeText.html(), 'Día 12<br/>Mediodía');
	registrados[0](null, { day: 13, time: 'Noche', degree: 180 });
	comprueba('al cambiar de día', m.mDayTimeText.html(), 'Día 13<br/>Noche');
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

console.log('=== campaña nueva: cabeceras pintadas antes de cargar legends_es.js ===');
{
	const pintado = campaniaPintada.mScenariosRow.children().nodos.map((n) => n.interior);
	comprueba('dificultad', pintado[0], 'Dificultad: <img src="coui://gfx/ui/images/difficulty_easy.png"/>');
	comprueba('las demás', [2, 4, 6, 8, 10].map((i) => pintado[i]).join(' | '), 'Con avatar | Especiales | A medida | Aleatorios | Submod Origins');
	comprueba('los orígenes no se tocan', pintado[1], 'Special');
}

console.log('=== campaña nueva: lista de estandartes (20.0.10) ===');
{
	const texto = (_b) => campaniaPintada[_b].find('.label').text();
	comprueba('botón', texto('mBannerListButton'), 'Elegir estandarte');
	campaniaPintada.mCancelButton.changeButtonText('Back');
	comprueba('volver de la lista', texto('mCancelButton'), 'Volver');
	campaniaPintada.mCancelButton.changeButtonText('Previous');
	comprueba('volver al origen', texto('mCancelButton'), 'Volver');
}

console.log('=== campamento: configuración de la recolección ===');
{
	const pulsados = [];
	const m = nuevo('CampScreenCommanderDialogModule', {
		notifyBackendPopupDialogIsVisible: () => {},
		notifyBackendPopupButtonPressed: (_id, _f) => pulsados.push(_id + ' ' + _f)
	});
	m.showGathererPopupDialog({ Buttons: ['Foraging', 'Mining'], States: { Foraging: true, Mining: false } });
	const ventana = m.mPopupDialog;
	const botones = ventana.find('.button');
	comprueba('título', ventana.find('.title').html(), 'Configuración');
	comprueba('forrajeo activado', botones.eq(0).find('.label').text(), 'Forrajeo: sí');
	comprueba('minería desactivada', botones.eq(1).find('.label').text(), 'Minería: no');
	botones.eq(1).click();
	comprueba('tras pulsar: minería activada', botones.eq(1).find('.label').text(), 'Minería: sí');
	comprueba('tras pulsar: el ID sigue en inglés', botones.eq(1).data('ID'), 'Mining');
	comprueba('a Squirrel le llega el modo en inglés', pulsados.join(), 'Mining toggleMode');
	// Fuera de la ventana, createTextButton vuelve a ser el de siempre.
	comprueba('createTextButton restaurado', $('<div/>').createTextButton('Mining: ON').find('.label').text(), 'Mining: ON');
}

console.log('=== anchos: lo que no cabe con la letra del original ===');
{
	// El botón de la tienda: 17.5rem con su marco. Los nombres largos bajan de
	// letra y los cortos recuperan la suya.
	const hueco = $('<div class="l-tent-button-175-43"/>');
	const boton = hueco.createTextButton('Building');
	const letra = (_b) => parseFloat(_b.find('.label').css('font-size') || '1.8');
	boton.changeButtonText('Campo de entrenamiento');
	comprueba('tienda: nombre largo', letra(boton) >= 1.2 && letra(boton) <= 1.3, true);
	comprueba('tienda: el nombre no cambia', boton.find('.label').text(), 'Campo de entrenamiento');
	boton.changeButtonText('Cocina');
	comprueba('tienda: nombre corto', letra(boton), 1.8);
	const otro = $('<div class="l-button"/>').createTextButton('x');
	otro.changeButtonText('Campo de entrenamiento');
	comprueba('otros botones no se tocan', letra(otro), 1.8);

	const ajustes = $('<div class="msu-settings-screen"/>');
	const barra = $('<div class="l-tab-button"/>');
	ajustes.append(barra);
	comprueba('pestaña de ajustes larga', letra(barra.createTabTextButton('Descripciones / Interfaz')) <= 1.38, true);
	comprueba('pestaña de ajustes corta', letra(barra.createTabTextButton('Obituario')), 1.8);

	const ficha = nuevo('CharacterScreenProfessionModule', { mCampPanel: $('<div class="profession-camp-panel"/>') });
	ficha.updateCampPanel({ CampWorkSpeeds: [
		{ Name: 'Fabricación de flechas', Speed: 100, Icon: 'a.png' }, { Name: 'Encantamiento', Speed: 90, Icon: 'b.png' }] });
	const nombres = ficha.mCampPanel.find('.name'), veloz = ficha.mCampPanel.find('.speed');
	comprueba('velocidades: dos líneas', nombres.eq(0).css('white-space') + ' ' + veloz.eq(0).css('top'), 'normal 2.7rem');
	comprueba('velocidades: una línea', nombres.eq(1).css('white-space') + ' ' + nombres.eq(1).css('font-size'), 'undefined 1.2rem');
}

console.log('=== desglose de costes: el rótulo de cada pantalla ===');
{
	// Al contratar hay además un pago diario; en el taxidermista, uno solo. El
	// séquito de Legends no lleva rótulo. createDIV es el de Legends.
	$.fn.createDialog = function ()
	{
		const d = dialogo();
		['Tab', 'Content', 'Footer'].forEach((z) =>
		{
			const zona = $('<div/>');
			d.append(zona);
			d['findDialog' + z + 'Container'] = () => zona;
		});
		this.append(d);
		return d;
	};
	$.fn.createInput = function () { return $('<input/>'); };
	$.fn.createImage = function () { const img = $('<img/>'); this.append(img); return img; };
	const rotulos = (_clase) =>
	{
		const m = nuevo(_clase, { mDetailsPanel: {}, mCraftingFilters: {}, mSearch: {}, mAssets: { createDIV: () => {} } });
		m.createDIV($('<div/>'));
		return m.mContainer.find('.costs-label').nodos.map((n) => n.interior).join(', ');
	};
	comprueba('contratar', rotulos('WorldTownScreenHireDialogModule'), 'Inicial, Diario');
	comprueba('taxidermista', rotulos('WorldTownScreenTaxidermistDialogModule'), 'Total');
	comprueba('séquito', rotulos('WorldCampfireScreenHireDialogModule'), '');
}

console.log('=== diálogo previo al combate (20.0.11) ===');
{
	const creado = $.fn.createDialog;
	$.fn.createDialog = function (_titulo) { const d = creado.apply(this, arguments); d.findDialogTitle().html(_titulo); return d; };
	const pinta = (_datos) =>
	{
		const m = nuevo('WorldCombatDialog', { mDialogContainer: null, mEntityList: null, mContainer: $('<div/>') });
		m.loadFromData(Object.assign({ Image: null, AllyBanners: [], EnemyBanners: [], Text: '', DisengageText: 'Retirarse' }, _datos));
		const d = m.mDialogContainer;
		return [d.findDialogTitle().html(), d.find('.title-label').text(), d.find('.label').nodos.map((n) => n.interior).join(', ')].join(' | ');
	};
	const enemigos = [{ Icon: 'a', Overlay: null, Name: 'Bandidos' }];
	comprueba('atacas', pinta({ AllowDisengage: true, Entities: enemigos }),
		'¡Prepárate para el combate! | Tu explorador informa de lo que ha visto... | ¡Ataquen!, Retirarse');
	comprueba('te atacan', pinta({ AllowDisengage: false, Entities: enemigos }),
		'¡Estás siendo atacado! | Tu explorador informa de lo que ha visto... | ¡A las armas!');
	$.fn.createDialog = creado;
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

console.log('FALLOS: ' + fallos());
