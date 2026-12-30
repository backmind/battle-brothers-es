// Legends texts that are written in its JS and do not go through Rosetta.
// Legends replaces several files that this pack also replaces
// (main_menu_module, new_campaign_menu_module...) and Legends wins, so the menu
// and the new campaign screen came out in English. No file is replaced here:
// the Legends methods are wrapped and the texts are changed afterwards, with
// the same wording as the pack's translated .js files, so that the base game
// and Legends say the same thing. The failure mode is always the same: if
// Legends renames something, the wrapper is not installed or its adjustment
// fails silently and that text shows in English again. Legends keeps working
// the same.
(function ()
{
	var propio = function (_obj, _clave) { return Object.prototype.hasOwnProperty.call(_obj, _clave); };
	var tr = function (_mapa, _texto) { return typeof _texto === 'string' && propio(_mapa, _texto) ? _mapa[_texto] : _texto; };

	// Wraps _obj[_nombre] to run _despues after the original. If the method does
	// not exist, it does nothing. If _despues fails, the error is swallowed.
	var envuelve = function (_obj, _nombre, _despues)
	{
		if (_obj === undefined || _obj === null || typeof _obj[_nombre] !== 'function') return;
		var original = _obj[_nombre];
		_obj[_nombre] = function ()
		{
			var ret = original.apply(this, arguments);
			try { _despues.apply(this, arguments); } catch (e) {}
			return ret;
		};
	};

	// Changes the text of the leaf elements of _raiz that match a key of _mapa
	// word for word. Whatever is not in the map is left alone.
	var retoca = function (_raiz, _selector, _mapa)
	{
		_raiz.find(_selector).each(function ()
		{
			var e = $(this);
			if (e.children().length === 0 && propio(_mapa, e.text())) e.html(_mapa[e.text()]);
		});
	};

	// Main menu, campaign menu and combat menu. While _fn runs (conTextos), the
	// buttons and the dialog titles it creates are translated through _mapa.
	var menu = {
		'New Campaign': 'Nueva campaña',
		'Load Campaign': 'Cargar campaña',
		'Scenarios': 'Escenarios',
		'Options': 'Opciones',
		'Tutorial Videos': 'Videos tutoriales',
		'Credits': 'Créditos',
		'Quit': 'Salir',
		'Resume': 'Reanudar',
		'Save Campaign': 'Guardar campaña',
		'Retire': 'Retirarse',
		'Retreat': 'Retirarse',
		'Save & Quit': 'Guardar y salir',
		'Are you sure you want to retire from the company? This will permanently end your campaign and leave the men in charge.':
			'¿Seguro que quieres retirarte de la compañía? Tu campaña terminará para siempre y los hombres quedarán al mando.'
	};

	var conTextos = function (_mapa, _fn, _this, _args)
	{
		var crea = $.fn.createTextButton;
		var popup = $.fn.createPopupDialog;
		if (typeof crea === 'function')
			$.fn.createTextButton = function (_texto)
			{
				var args = Array.prototype.slice.call(arguments);
				args[0] = tr(_mapa, _texto);
				// The "Retirarse" (Retire) dialog is created on click, when _fn is already
				// over.
				if (_texto === 'Retire' && typeof args[1] === 'function')
				{
					var click = args[1];
					args[1] = function () { return conTextos(_mapa, click, this, arguments); };
				}
				return crea.apply(this, args);
			};
		if (typeof popup === 'function')
			$.fn.createPopupDialog = function (_titulo)
			{
				var args = Array.prototype.slice.call(arguments);
				args[0] = tr(_mapa, _titulo);
				return popup.apply(this, args);
			};
		try { return _fn.apply(_this, _args); }
		finally { $.fn.createTextButton = crea; $.fn.createPopupDialog = popup; }
	};

	if (typeof MainMenuModule !== 'undefined')
	{
		var modulo = MainMenuModule.prototype;
		['createMainMenuButtons', 'createWorldMapMenuButtons', 'createTacticalMapMenuButtons'].forEach(function (_nombre)
		{
			if (typeof modulo[_nombre] !== 'function') return;
			var original = modulo[_nombre];
			modulo[_nombre] = function () { return conTextos(menu, original, this, arguments); };
		});

		envuelve(modulo, 'createWorldMapMenuButtons', function ()
		{
			this.mButtonContainer.find('.is-map-seed').each(function ()
			{
				$(this).html($(this).html().replace('Map Seed:', 'Semilla:'));
			});
		});

		if (typeof modulo.createRetireDialogContent === 'function')
		{
			var contenido = modulo.createRetireDialogContent;
			modulo.createRetireDialogContent = function ()
			{
				var ret = contenido.apply(this, arguments);
				try { retoca(ret, '.row div', menu); } catch (e) {}
				return ret;
			};
		}
	}

	// The main menu is already drawn when the game loads this file.
	try { retoca($('.main-menu-module'), '.label', menu); } catch (e) {}

	// The notice at the bottom right (setMOTD, which Legends calls in connect). It
	// is also painted before this file arrives: it is wrapped for the following
	// times, and the one already there is repainted.
	var motd = {
		'Welcome to Legends. \n\n To report bugs, share strategies and ideas, or try out new test builds, join us on https://discord.gg/ZfCHGuC':
			'Te damos la bienvenida a Legends. \n\n Para informar de errores, compartir estrategias e ideas o probar nuevas versiones de prueba, únete a nosotros en https://discord.gg/ZfCHGuC'
	};
	if (typeof MainMenuScreen !== 'undefined' && typeof MainMenuScreen.prototype.setMOTD === 'function')
	{
		var setMOTD = MainMenuScreen.prototype.setMOTD;
		MainMenuScreen.prototype.setMOTD = function (_data) { return setMOTD.call(this, tr(motd, _data)); };
		try
		{
			var pintado = $('.motd');
			Object.keys(motd).forEach(function (_en)
			{
				if (pintado.text().indexOf('Welcome to Legends.') !== 0) return;
				pintado.html(XBBCODE.process({ text: motd[_en], removeMisalignedTags: false, addInLineBreaks: true }).html);
				// The repaint erases the pack's line (portada_es.js): it is put back.
				if (typeof window.BattleBrothersEsPortada === 'function') window.BattleBrothersEsPortada();
			});
		} catch (e) {}
	}

	// The missing DLC notice (setLMOTD) is built by Squirrel by concatenating
	// fragments, so it arrives as a single string that Rosetta does not recognize:
	// it is translated fragment by fragment. The stray apostrophes are the ones
	// Legends writes. The Legends 19 keys go before those of 20: "...North' DLC"
	// (20) is the beginning of "...North' DLC'" (19), and if it were applied first
	// it would leave the apostrophe from 19 dangling.
	var lmotd = {
		'You are missing critical files!': '¡Te faltan archivos esenciales!',
		'\nLegends extensively uses features and assets from all official DLC. We would not be able to offer this mod experience without all the awesome work from Overhype.':
			'\nLegends usa extensamente funciones y recursos de todos los DLC oficiales. No podríamos ofrecer la experiencia de este mod sin todo el increíble trabajo de Overhype.',
		'\nLegends extensively uses features and assets from all official DLCs. We would not be able to offer this mod\'s experience without all the awesome work from Overhype.':
			'\nLegends usa extensamente funciones y recursos de todos los DLC oficiales. No podríamos ofrecer la experiencia de este mod sin todo el increíble trabajo de Overhype.',
		'\nMissing \'Beasts and Exploration\' DLC': '\nFalta el DLC \'Beasts and Exploration\'',
		'\nMissing \'Warriors of the North\' DLC\'': '\nFalta el DLC \'Warriors of the North\'',
		'\nMissing \'Blazing Deserts\' DLC\'': '\nFalta el DLC \'Blazing Deserts\'',
		'\nMissing \'Warriors of the North\' DLC': '\nFalta el DLC \'Warriors of the North\'',
		'\nMissing \'Blazing Deserts\' DLC': '\nFalta el DLC \'Blazing Deserts\''
	};
	var traduceLMOTD = function (_texto)
	{
		if (typeof _texto !== 'string') return _texto;
		Object.keys(lmotd).forEach(function (_en) { _texto = _texto.split(_en).join(lmotd[_en]); });
		return _texto.replace(/\nMissing (\S+) file ([^\n]*)/g, '\nFalta el archivo $1 $2');
	};
	if (typeof MainMenuScreen !== 'undefined' && typeof MainMenuScreen.prototype.setLMOTD === 'function')
	{
		var setLMOTD = MainMenuScreen.prototype.setLMOTD;
		MainMenuScreen.prototype.setLMOTD = function (_data) { return setLMOTD.call(this, traduceLMOTD(_data)); };
		try
		{
			var pintadoL = $('.legends-motd');
			if (pintadoL.text().indexOf('You are missing critical files!') === 0)
			{
				var crudo = pintadoL.html().replace(/<br\s*\/?>/g, '\n');
				if (traduceLMOTD(crudo) !== crudo)
					pintadoL.html(XBBCODE.process({ text: traduceLMOTD(crudo), removeMisalignedTags: false, addInLineBreaks: true }).html);
			}
		} catch (e) {}
	}

	// New campaign screen. Its labels are raw HTML inside createDIV, and the
	// footer buttons change text with changeButtonText when moving between the
	// three panels: the labels are adjusted once the screen is drawn, and the text
	// change of those two buttons is translated.
	var campania = {
		'New Campaign': 'Nueva campaña',
		'Company Origin': 'Origen de la compañía',
		'Company Name': 'Nombre de la compañía',
		'Late Game Crisis': 'Crisis de juego tardío',
		'Random': 'Aleatorio',
		'Nobles at War': 'Guerra de nobles',
		'Greenskin Invasion': 'Invasión de pieles verdes',
		'Undead Scourge': 'Plaga de no muertos',
		'Holy War': 'Guerra santa',
		'Permanent Destruction': 'Destrucción permanente',
		'Economic Difficulty': 'Dificultad económica',
		'Starting Funds': 'Fondos iniciales',
		'Combat Difficulty': 'Dificultad de combate',
		'Beginner': 'Principiante',
		'Veteran': 'Veterano',
		'Expert': 'Experto',
		'Legendary': 'Legendario',
		'High': 'Altos',
		'Medium': 'Medios',
		'Low': 'Bajos',
		'None': 'Ninguno',
		'Ironman Mode': 'Modo Hombre de hierro',
		'Ironman': 'Hombre de hierro',
		'Unexplored Map': 'Mapa inexplorado',
		'Map Seed': 'Semilla de mapa',
		'Next': 'Siguiente',
		'Previous': 'Volver',
		'Back': 'Volver',
		'Choose Banner': 'Elegir estandarte',
		'Cancel': 'Cancelar',
		'Start': 'Empezar'
	};

	var traduceCampania = function (_m)
	{
		if (!_m || !_m.mContainer) return;
		var titulo = _m.mDialogContainer.findDialogTitle();
		titulo.html(tr(campania, titulo.text()));
		retoca(_m.mContainer, 'label, .title, .label', campania);
		['mStartButton', 'mCancelButton'].forEach(function (_nombre)
		{
			var boton = _m[_nombre];
			if (!boton || boton.es_legends) return;
			boton.es_legends = true;
			boton.changeButtonText = function (_texto) { return $.fn.changeButtonText.call(this, tr(campania, _texto)); };
		});
	};

	if (typeof NewCampaignMenuModule !== 'undefined')
		envuelve(NewCampaignMenuModule.prototype, 'createDIV', function () { traduceCampania(this); });

	// Group headers of the origin list (Legends 20, addScenarioHeader): they are
	// drawn when the origins arrive, after createDIV. The ones from submods bring
	// their own text and are left alone.
	var gruposOrigen = { 'Solo Avatar': 'Con avatar', 'Special': 'Especiales', 'Custom': 'A medida', 'Random': 'Aleatorios' };
	var traduceCabecera = function (_cabecera)
	{
		if (!_cabecera.hasClass('title')) return;
		var html = _cabecera.html();
		if (/^Difficulty: /.test(html)) _cabecera.html(html.replace(/^Difficulty: /, 'Dificultad: '));
		else if (propio(gruposOrigen, html)) _cabecera.html(gruposOrigen[html]);
	};
	if (typeof NewCampaignMenuModule !== 'undefined')
		envuelve(NewCampaignMenuModule.prototype, 'addScenarioHeader', function (_grupo, _fila)
		{
			traduceCabecera(_fila.children().last());
		});
	try { traduceCampania(Screens.MainMenuScreen.mNewCampaignModule); } catch (e) {}
	// The main menu receives the origins when it connects, before the game loads
	// this file: the headers are already painted and are gone over here.
	try
	{
		Screens.MainMenuScreen.mNewCampaignModule.mScenariosRow.children().each(function () { traduceCabecera($(this)); });
	} catch (e) {}

	// Screens that Legends adds or replaces (camp, obituary, retinue, shops, load
	// and save, character header). Their fixed texts are written in the JS, so the
	// leaf elements already drawn are adjusted, again with a map of exact matches.
	// What Squirrel sends to those screens (camp titles and subtitles, tent names,
	// the menu notice) is not touched here: Rosetta or a Squirrel hook translates
	// it. The texts are the ones the pack already uses in its translated .js files
	// of the base game.
	var interfaz = {
		// Buttons
		'Leave': 'Salir',
		'Camp': 'Campamento',
		'Save': 'Guardar',
		'Load': 'Cargar',
		'Cancel': 'Cancelar',
		'Close': 'Cerrar',
		'Delete': 'Borrar',
		'Hire': 'Contratar',
		'Try out': 'Probar',
		'Dismiss': 'Despedir',
		'Accept': 'Aceptar',
		'Confirm': 'Confirmar',
		'Craft': 'Elaborar',
		'Craft Forever': 'Fabricar siempre',
		'Building': 'Edificio',
		// Dialog and popup titles
		'Obituary': 'Obituario',
		'Load Campaign': 'Cargar campaña',
		'Save Campaign': 'Guardar campaña',
		'Enter Name': 'Ingresar nombre',
		'Change Name & Title': 'Cambiar nombre y título',
		'Level Up': 'Sube de nivel',
		'Configuration': 'Configuración',
		'Customize Preset Name': 'Personalizar nombre del preajuste',
		'Hire Follower': 'Contratar seguidor',
		'Barber': 'Barbero',
		'Taxidermist': 'Taxidermista',
		'Fletcher': 'Flechero',
		'Gather': 'Recolección',
		'Hunting': 'Caza',
		'Painter': 'Pintura',
		'Rest': 'Descanso',
		'Scout': 'Exploración',
		'Training': 'Entrenamiento',
		// Headers and labels
		'Name': 'Nombre',
		'Name:': 'Nombre:',
		'Title': 'Título',
		'Fate': 'Destino',
		'Lv': 'Nv',
		'Traits': 'Rasgos',
		'Perks': 'Ventajas',
		'Show Perks': 'Mostrar ventajas',
		'Swap Stat Order': 'Cambiar orden de atributos',
		'Stacked Stars': 'Estrellas apiladas',
		'Stash': 'Alijo',
		'Shop': 'Tienda',
		'Repairs': 'Reparaciones',
		'Salvage': 'Recuperación',
		'Armor': 'Armadura',
		'Helmet': 'Casco',
		'Weapon': 'Arma',
		'Shield': 'Escudo',
		'Crafting Queue': 'Cola de fabricación',
		'Components Required': 'Componentes requeridos',
		'Injury Queue': 'Cola de heridas',
		'Injuries List': 'Lista de heridas',
		'Effects': 'Efectos',
		'Requirements': 'Requisitos',
		'Costs': 'Coste',
		'Up Front': 'Total',
		'Daily': 'Diario',
		'Variant:': 'Variante:',
		'New Savegame': 'Nuevo guardado',
		'Add to obituary?': '¿Añadir al obituario?',
		'Click here to level up!': '¡Sube de nivel!',
		// Legends 20: relations, retinue, painter and obituary.
		'Factions & Relations': 'Facciones y relaciones',
		'Purchase Camp Tools': 'Comprar útiles de acampada',
		'Mainhand': 'Mano principal',
		'Offhand': 'Mano secundaria',
		'Professions': 'Profesiones',
		'Nothing can be crafted from your combination of trophies.': 'No se puede fabricar nada a partir de tu combinación de trofeos.',
		'No one has been assigned to this tent.': 'No hay nadie asignado a esta tienda.'
	};

	// Texts with variable parts, as [expression, replacement] pairs applied to the
	// HTML of an element. The name of the character or of the saved game is kept.
	var variables = [
		[/^Really dismiss (.*)\?$/, '¿Quieres despedir a $1?'],
		[/^Really free (.*)\?$/, '¿Quieres liberar a $1?'],
		[/^(.*) will permanently leave you and place his <br\/?>current equipment in the stash\.$/, '$1 te dejará de forma permanente y colocará <br/>su equipo actual en el alijo.'],
		[/^(.*) will permanently leave the company\. Current equipment will be placed in the stash\.$/, '$1 dejará la compañía de forma permanente. Su equipo actual irá al alijo.'],
		[/^Pay (<img[^>]*>)(\d+) Compensation$/, 'Paga $1$2 de compensación'],
		[/^Pay (<img[^>]*>)(\d+) Reparations$/, 'Paga $1$2 por reparaciones'],
		[/^Permanently delete the campaign (<span[^>]*>.*<\/span>)\?$/, '¿Eliminar definitivamente la campaña $1?']
	];

	var retocaVariables = function (_raiz, _selector)
	{
		_raiz.find(_selector).each(function ()
		{
			var e = $(this);
			var html = e.html();
			for (var i = 0; i < variables.length; i++)
			{
				if (variables[i][0].test(html)) { e.html(html.replace(variables[i][0], variables[i][1])); break; }
			}
		});
	};

	// Each container is adjusted only once. The mark goes on the container and not
	// on the module, because the game may draw the whole module again.
	var traduceVista = function (_m)
	{
		if (!_m || !_m.mContainer || _m.mContainer.data('es_legends')) return;
		_m.mContainer.data('es_legends', true);
		// "Up Front" is "Total" where you pay once. When hiring in a town the daily
		// pay comes after it, and there it is "Inicial" ("Initial").
		if (_m.mContainer.find('.is-daily-costs').length > 0) retoca(_m.mContainer, '.costs-label', { 'Up Front': 'Inicial' });
		retoca(_m.mContainer, '*', interfaz);
	};

	// Variants of envuelve: the original returns something that has to be
	// adjusted, or the return value is needed besides the arguments.
	var envuelveRet = function (_obj, _nombre, _despues)
	{
		if (_obj === undefined || _obj === null || typeof _obj[_nombre] !== 'function') return;
		var original = _obj[_nombre];
		_obj[_nombre] = function ()
		{
			var ret = original.apply(this, arguments);
			try { _despues.call(this, ret, arguments); } catch (e) {}
			return ret;
		};
	};

	// Functions that create popup content: both the window (its title and its
	// buttons, which already exist) and the content they return are adjusted.
	var envuelvePopup = function (_obj, _nombre)
	{
		envuelveRet(_obj, _nombre, function (_ret, _args)
		{
			var ventana = _args[0] || this.mCurrentPopupDialog;
			if (ventana) retoca(ventana, '*', interfaz);
			if (_ret)
			{
				retoca(_ret, '*', interfaz);
				retocaVariables(_ret, '*');
			}
		});
	};

	['CampScreenMainDialogModule', 'CampScreenCommanderDialogModule', 'CampScreenCraftingDialogModule',
		'CampScreenFletcherDialogModule', 'CampScreenGathererDialogModule', 'CampScreenHealerDialogModule',
		'CampScreenHunterDialogModule', 'CampScreenPainterDialogModule', 'CampScreenRepairDialogModule',
		'CampScreenRestDialogModule', 'CampScreenScoutDialogModule', 'CampScreenTrainingDialogModule',
		'CampScreenWorkshopDialogModule', 'WorldObituaryScreen', 'WorldCampfireScreenMainDialogModule',
		'WorldCampfireScreenHireDialogModule', 'WorldTownScreenBarberDialogModule', 'WorldTownScreenHireDialogModule',
		'WorldTownScreenMainDialogModule', 'WorldTownScreenShopDialogModule', 'WorldTownScreenTaxidermistDialogModule',
		'LoadCampaignMenuModule', 'SaveCampaignMenuModule', 'WorldRelationsScreen'].forEach(function (_nombre)
	{
		var clase = window[_nombre];
		if (typeof clase !== 'function') return;
		// When drawn, and when shown in case it was already drawn when this file
		// loaded.
		envuelve(clase.prototype, 'createDIV', function () { traduceVista(this); });
		envuelve(clase.prototype, 'show', function () { traduceVista(this); });
	});

	// Popups created when a button is clicked. The five buttons of the hunting
	// tent have as their text the key of the mode, which is also its ID for
	// Squirrel and for the tooltip: only what is painted changes, never the ID.
	var modosCaza = {
		'Default': 'Por defecto',
		'Cook': 'Cocina',
		'Brew': 'Destilación',
		'Hunt': 'Caza',
		'Forage': 'Recolección'
	};
	if (typeof CampScreenCommanderDialogModule !== 'undefined')
		['showPresetNamePopupDialog', 'showHunterPopupDialog'].forEach(function (_nombre)
		{
			envuelve(CampScreenCommanderDialogModule.prototype, _nombre, function ()
			{
				if (!this.mPopupDialog) return;
				retoca(this.mPopupDialog, '*', interfaz);
				if (_nombre === 'showHunterPopupDialog') retoca(this.mPopupDialog, '.label', modosCaza);
			});
		});

	// Legends 20: gathering configuration. Each button says "<mode>: ON" or "OFF",
	// and when it is clicked its callback rewrites it with data('ID'), which is
	// the mode in English and what goes back to Squirrel. While the window is
	// being created, createTextButton translates what is painted and wraps the
	// callback to translate it again after each click. data('ID') is left alone.
	// The title is handled by `fijos` ("Configuration"), and the title of the
	// healer's window comes from Squirrel.
	var modosRecoleccion = { 'Foraging': 'Forrajeo', 'Hunting': 'Caza', 'Mining': 'Minería', 'Woodcutting': 'Tala' };
	var estadoModo = function (_texto)
	{
		var m = /^(.*): (ON|OFF)$/.exec(_texto);
		return m ? tr(modosRecoleccion, m[1]) + (m[2] === 'ON' ? ': sí' : ': no') : _texto;
	};
	if (typeof CampScreenCommanderDialogModule !== 'undefined'
		&& typeof CampScreenCommanderDialogModule.prototype.showGathererPopupDialog === 'function')
	{
		var recoleccion = CampScreenCommanderDialogModule.prototype.showGathererPopupDialog;
		CampScreenCommanderDialogModule.prototype.showGathererPopupDialog = function ()
		{
			var crea = $.fn.createTextButton;
			$.fn.createTextButton = function (_texto, _callback)
			{
				var args = Array.prototype.slice.call(arguments);
				args[0] = estadoModo(_texto);
				if (typeof _callback === 'function')
					args[1] = function (_boton)
					{
						var ret = _callback.apply(this, arguments);
						try { var etiqueta = _boton.find('.label'); etiqueta.text(estadoModo(etiqueta.text())); } catch (e) {}
						return ret;
					};
				return crea.apply(this, args);
			};
			try { return recoleccion.apply(this, arguments); }
			finally { $.fn.createTextButton = crea; }
		};
	}

	// Legends 20: the two inventory automation thresholds (right click on mark for
	// repair or for salvage).
	if (typeof CharacterScreenInventoryListModule !== 'undefined'
		&& typeof CharacterScreenInventoryListModule.prototype.createAutomationThresholdSettingsPopup === 'function')
	{
		var umbral = CharacterScreenInventoryListModule.prototype.createAutomationThresholdSettingsPopup;
		var umbrales = {
			'Gold per 10 durability repaired': 'Coronas por cada 10 de durabilidad reparada',
			'Gold per tool recovered': 'Coronas por herramienta recuperada'
		};
		CharacterScreenInventoryListModule.prototype.createAutomationThresholdSettingsPopup = function (_titulo)
		{
			var args = Array.prototype.slice.call(arguments);
			args[0] = tr(umbrales, _titulo);
			return umbral.apply(this, args);
		};
	}

	// Crafting tent: loadFromData shows its filters only if the title is
	// "Crafting", and Squirrel sends it translated (legends.nut, queryLoad). The
	// English travels in TitleEn: the original receives a copy with that title and
	// the Spanish is painted afterwards.
	if (typeof CampScreenCraftingDialogModule !== 'undefined'
		&& typeof CampScreenCraftingDialogModule.prototype.loadFromData === 'function')
	{
		var cargaFabricacion = CampScreenCraftingDialogModule.prototype.loadFromData;
		CampScreenCraftingDialogModule.prototype.loadFromData = function (_data)
		{
			if (!_data || typeof _data.TitleEn !== 'string' || _data.TitleEn === _data.Title)
				return cargaFabricacion.apply(this, arguments);
			var ret = cargaFabricacion.call(this, $.extend({}, _data, { Title: _data.TitleEn }));
			try { this.mDialogContainer.findDialogTitle().html(_data.Title); } catch (e) {}
			return ret;
		};
	}

	if (typeof CharacterScreenLeftPanelHeaderModule !== 'undefined')
		['createDismissDialogContent', 'createChangeNameAndTitleDialogContent', 'createLevelUpDialogContent'].forEach(function (_nombre)
		{
			envuelvePopup(CharacterScreenLeftPanelHeaderModule.prototype, _nombre);
		});

	// Formations: the module title is raw HTML and the rename dialog did not go
	// through envuelvePopup (its title is already in `fijos`).
	if (typeof CharacterScreenFormationsModule !== 'undefined')
	{
		envuelve(CharacterScreenFormationsModule.prototype, 'createDIV', function ()
		{
			retoca(this.mContainer, '.title-row', { 'Stables': 'Establos' });
		});
		envuelvePopup(CharacterScreenFormationsModule.prototype, 'createChangeFormationNameDialogContent');
	}

	[typeof LoadCampaignMenuModule !== 'undefined' ? LoadCampaignMenuModule : null,
		typeof SaveCampaignMenuModule !== 'undefined' ? SaveCampaignMenuModule : null].forEach(function (_clase)
	{
		if (!_clase) return;
		envuelvePopup(_clase.prototype, 'createDeleteDialogContent');
		envuelvePopup(_clase.prototype, 'createEnterNameDialogContent');
	});

	if (typeof SaveCampaignMenuModule !== 'undefined')
		envuelve(SaveCampaignMenuModule.prototype, 'addNewSavegameEntryToList', function ()
		{
			retoca(this.mListScrollContainer, '.label', interfaz);
		});

	// Experience bar in the character header.
	if (typeof $.fn.changeProgressbarLabel === 'function')
	{
		var etiqueta = $.fn.changeProgressbarLabel;
		$.fn.changeProgressbarLabel = function (_texto)
		{
			var args = Array.prototype.slice.call(arguments);
			args[0] = tr(interfaz, _texto);
			return etiqueta.apply(this, args);
		};
	}

	// Buttons, tabs and popup titles that Legends writes in English in the files
	// it replaces (brothers list, perks, loot, formations, tactical dialog). The
	// pack's .js files already create them in Spanish, so an English key of this
	// map can only come from Legends.
	var fijos = {
		'Start Battle': 'Empezar batalla',
		'Statistics': 'Estadísticas',
		'Loot': 'Botín',
		'Continue': 'Continuar',
		'Leave': 'Salir',
		'Yes': 'Sí',
		'Close': 'Cerrar',
		'Unlock Perk': 'Desbloquear ventaja',
		'Perks': 'Ventajas',
		'Notice': 'Aviso',
		'Stash Size Changed': 'Cambio de tamaño del inventario',
		'Change Formation Name': 'Cambiar nombre de la formación',
		'Stash': 'Alijo',
		'Professions': 'Profesiones',
		// Legends 20: known perks window, profession unlock, configuration windows of
		// the camp, healer and retinue.
		'Perks and Professions': 'Ventajas y profesiones',
		'Unlock Profession': 'Desbloquear profesión',
		'Configuration': 'Configuración',
		'Intensive Care': 'Cuidados intensivos',
		'Intensive: On': 'Intensivos: sí',
		'Intensive: Off': 'Intensivos: no',
		'Purchase': 'Comprar',
		// Pre-combat dialog, which Legends has shipped since 20.0.11.
		'Engage!': '¡Ataquen!',
		'To Arms!': '¡A las armas!'
	};
	// The tent button on the commander's screen measures about 17.5rem, but the
	// frame drawn in its image leaves 15.5 inside, and there is no room to widen
	// it: the text is kept to 15. The font size is lowered just enough, with the
	// text width calculated by letter types, as in anchos_es.js, which does the
	// same with the Mod settings tabs.
	var anchoEm = function (_texto)
	{
		var total = 0;
		for (var i = 0; i < _texto.length; ++i)
		{
			var c = _texto.charAt(i);
			total += "iíltfrjI/ .,'()".indexOf(c) >= 0 ? 0.31 : 'mMwW'.indexOf(c) >= 0 ? 0.87
				: c !== c.toLowerCase() ? 0.67 : 0.56;
		}
		return total;
	};
	var ajustaLetra = function (_boton, _texto)
	{
		if (typeof _texto !== 'string' || _texto === '') return;
		var letra = Math.min(1.8, Math.floor(1500 / anchoEm(_texto)) / 100);
		_boton.findButtonText().css('font-size', letra < 1.8 ? letra + 'rem' : '');
	};

	['createTextButton', 'createTabTextButton', 'changeButtonText', 'createPopupDialog'].forEach(function (_nombre)
	{
		var original = $.fn[_nombre];
		if (typeof original !== 'function') return;
		$.fn[_nombre] = function (_texto)
		{
			var args = Array.prototype.slice.call(arguments);
			args[0] = tr(fijos, _texto);
			var ret = original.apply(this, args);
			try
			{
				if (_nombre === 'changeButtonText' && this.parent().hasClass('l-tent-button-175-43')) ajustaLetra(this, args[0]);
			}
			catch (e) {}
			return ret;
		};
	});

	// Camp speeds on the character screen (Legends 20): each tent has about 8rem
	// for its name, on a single line, and "Encantamiento" measures 9.7. The icon
	// is narrowed, the font size is lowered to 1.2rem and names with several long
	// words break into two lines.
	if (typeof CharacterScreenProfessionModule !== 'undefined')
		envuelve(CharacterScreenProfessionModule.prototype, 'updateCampPanel', function ()
		{
			this.mCampPanel.find('.station').each(function ()
			{
				var celda = $(this), nombre = celda.find('.name'), dos = nombre.text().length > 14;
				celda.find('img').css({ 'left': '0.2rem', 'width': '2.6rem', 'height': '2.6rem' });
				nombre.css({ 'left': '3.1rem', 'font-size': '1.2rem' });
				if (dos) nombre.css({ 'top': '0.2rem', 'height': '2.6rem', 'line-height': '1.3rem', 'white-space': 'normal' });
				celda.find('.speed').css(dos ? { 'left': '3.1rem', 'top': '2.7rem' } : { 'left': '3.1rem' });
			});
		});

	// Tabs of the right panel of the character screen (Legends 20 has its own copy
	// of the module). updateButtonsByBrother and updateButtonsByInventoryMode
	// rewrite their text with .html() every time a brother is selected and every
	// time the inventory mode changes: "Perks (<span>2</span>)", "Ground"... They
	// are translated afterwards, keeping the <span> with the points.
	var pestanas = { 'Stash': 'Alijo', 'Ground': 'Suelo', 'Perks': 'Ventajas', 'Professions': 'Profesiones' };
	var traducePestana = function (_boton)
	{
		if (!_boton) return;
		var texto = _boton.findButtonText();
		var html = texto.html();
		var conPuntos = /^(Perks|Professions)( \(.*\))$/.exec(html);
		if (conPuntos) texto.html(pestanas[conPuntos[1]] + conPuntos[2]);
		else if (propio(pestanas, html)) texto.html(pestanas[html]);
	};
	if (typeof CharacterScreenRightPanelHeaderModule !== 'undefined')
	{
		envuelve(CharacterScreenRightPanelHeaderModule.prototype, 'updateButtonsByBrother', function ()
		{
			traducePestana(this.mSwitchToPerksButton);
			traducePestana(this.mSwitchToProfessionsButton);
		});
		envuelve(CharacterScreenRightPanelHeaderModule.prototype, 'updateButtonsByInventoryMode', function ()
		{
			traducePestana(this.mSwitchToInventoryButton);
		});
	}

	// Barber: the labels of each control arrive as the first argument.
	if (typeof WorldTownScreenBarberDialogModule !== 'undefined')
	{
		var barbero = {
			'Hair Color': 'Color del pelo',
			'Head': 'Cabeza',
			'Hair': 'Pelo',
			'Beard': 'Barba',
			'Body': 'Cuerpo',
			'Tattoo': 'Tatuaje',
			'Head Tattoo': 'Tatuaje (cabeza)'
		};
		var control = WorldTownScreenBarberDialogModule.prototype.createAppearanceControlDIV;
		if (typeof control === 'function')
			WorldTownScreenBarberDialogModule.prototype.createAppearanceControlDIV = function (_label)
			{
				var args = Array.prototype.slice.call(arguments);
				args[0] = tr(barbero, _label);
				return control.apply(this, args);
			};
	}

	// Shop: notices when selling. Only what is painted (Prompt and Text) is
	// translated.
	if (typeof WorldTownScreenShopDialogModule !== 'undefined')
		envuelveRet(WorldTownScreenShopDialogModule.prototype, 'getSwapConfirmationOptionsFromResult', function (_ret)
		{
			var venta = {
				'Are you sure?': '¿Estás seguro?',
				'Not sellable.': 'No vendible.',
				'This item may not be acquirable later if you sell it.': 'Es posible que este artículo no pueda adquirirse más adelante si lo vendes.',
				'This item is unique and can\'t be acquired again later!': '¡Este artículo es único y no podrá adquirirse nuevamente más tarde!',
				'This item cannot be sold.': 'Este objeto no puede ser vendido.'
			};
			_ret.Prompt = tr(venta, _ret.Prompt);
			_ret.Text = tr(venta, _ret.Text);
		});

	// Pre-combat dialog: Legends has shipped its own copy since 20.0.11, with the
	// full list of enemies. The buttons are translated by `fijos`.
	if (typeof WorldCombatDialog !== 'undefined')
		envuelve(WorldCombatDialog.prototype, 'loadFromData', function ()
		{
			var titulo = this.mDialogContainer.findDialogTitle();
			titulo.html(tr({
				'Prepare for Combat': '¡Prepárate para el combate!',
				'You are being attacked': '¡Estás siendo atacado!'
			}, titulo.html()));
			retoca(this.mDialogContainer, '.title-label', {
				'Your scout reports that he has seen the following...': 'Tu explorador informa de lo que ha visto...'
			});
		});

	// Combat result: headers of the loot and of the stash, and the reduced
	// inventory notice.
	if (typeof TacticalCombatResultScreenLootPanel !== 'undefined')
		envuelve(TacticalCombatResultScreenLootPanel.prototype, 'createDIV', function ()
		{
			retoca(this.mContainer, '.is-header', { 'Found Loot': 'Botín encontrado', 'Stash': 'Alijo' });
		});
	if (typeof TacticalCombatResultScreen !== 'undefined')
		envuelveRet(TacticalCombatResultScreen.prototype, 'createStashResizeHeader', function (_ret)
		{
			var e = _ret.find('.header-text');
			e.html(e.html().replace(/^By continuing you would delete the last (\d+) items in your stash\.$/,
				'Si continúas, se borrarán los últimos $1 objetos de tu alijo.'));
		});

	// Hiring a follower (retinue): the description and effects boxes measure more
	// than the space they have (absolute, with a fixed height), and the Spanish,
	// which is longer, ran over what is below. They are shortened so that they
	// scroll.
	if (typeof WorldCampfireScreenHireDialogModule !== 'undefined')
	{
		envuelve(WorldCampfireScreenHireDialogModule.prototype, 'createDIV', function ()
		{
			var d = this.mDetailsPanel.Container;
			d.find('.column.is-character-background-container .row.is-bottom').css('height', '13.0rem');
			d.find('.row.is-ingredients-container > .is-components-container')
				.css({ top: '3.0rem', width: '47.0rem', height: '11.0rem' });
		});
		envuelve(WorldCampfireScreenHireDialogModule.prototype, 'updateDetailsPanel', function ()
		{
			retoca(this.mDetailsPanel.RequirementsContainer, 'div',
				{ 'Fulfill one of the below requirements:': 'Cumple uno de los siguientes requisitos:' });
		});
	}

	// Notice in the top bar when camping: the container measures 12.8rem and
	// "ACAMPANDO" does not fit, so the line overflowed to the right (text-align
	// does not center a line that overflows). The box is widened and centered with
	// a negative margin, (12.8 - width) / 2. The line break of the heading is made
	// explicit: in HTML the \n is a space.
	//
	// The day in the map bar. Legends 20 has its own copy of the module, which
	// wins over the pack's, and onTimeInformation writes "Day n" at every change
	// of hour. Wrapping onTimeInformation does not work: the module's constructor
	// registers it with jQuery.proxy, and screens.js builds the screens before the
	// game loads this file, so the time keeps reaching the original function. What
	// gets changed is the element it writes to, when it is drawn (the map screen
	// is drawn on entering a campaign, after this file loads).
	var traduceDia = function (_m)
	{
		var texto = _m && _m.mDayTimeText;
		if (!texto || texto.es_legends) return;
		texto.es_legends = true;
		texto.html = function (_html)
		{
			if (arguments.length === 0) return $.fn.html.call(this);
			return $.fn.html.call(this, typeof _html === 'string' ? _html.replace(/^Day /, 'Día ') : _html);
		};
		var puesto = texto.html();
		if (puesto) texto.html(puesto);
	};
	if (typeof WorldScreenTopbarDayTimeModule !== 'undefined')
		envuelve(WorldScreenTopbarDayTimeModule.prototype, 'createDIV', function () { traduceDia(this); });
	try { traduceDia(Screens.WorldScreen.mTopbarDayTimeModule); } catch (e) {}

	if (typeof WorldScreenTopbarDayTimeModule !== 'undefined')
		envuelve(WorldScreenTopbarDayTimeModule.prototype, 'showMessage', function ()
		{
			var centra = function (_d, _ancho)
			{
				_d.css({ 'text-align': 'center', 'width': _ancho + 'rem', 'margin-left': ((12.8 - _ancho) / 2) + 'rem' });
			};
			this.mPausedDiv.html(this.mPausedDiv.html().replace(/\n/g, '<br>'));
			centra(this.mPausedDiv, 48);
			centra(this.mPausedSpacebarDiv, 40);
		});

	// Main menu: the advertisement has an image inside, so only its first text
	// node is changed.
	var anuncio = function (_m)
	{
		var nodo = _m.mMarketing.contents().get(0);
		if (nodo && nodo.nodeType === 3 && nodo.nodeValue === 'Wishlist our new game!') nodo.nodeValue = '¡A tu lista de deseados!';
	};
	if (typeof MainMenuScreen !== 'undefined')
		envuelve(MainMenuScreen.prototype, 'addCrossMarketing', function () { anuncio(this); });
	try { anuncio(Screens.MainMenuScreen); } catch (e) {}

	// Obituary: loadFromData writes the subtitle with .text() every time the list
	// arrives, and the number of fallen men goes inside the sentence.
	if (typeof WorldObituaryScreen !== 'undefined')
		envuelve(WorldObituaryScreen.prototype, 'loadFromData', function ()
		{
			var subtitulo = this.mDialogContainer.findDialogSubTitle();
			var texto = subtitulo.text();
			var n = /^(\d+) men have fallen since you took command$/.exec(texto);
			if (n) subtitulo.text('Han caído ' + n[1] + ' hombres desde que asumiste el mando');
			else subtitulo.text(tr({
				'No one has fallen since you took command': 'Nadie ha caído desde que asumiste el mando',
				'A single man has fallen since you took command': 'Un solo hombre ha caído desde que asumiste el mando'
			}, texto));
		});

	// Armor filter of the inventory (Legends): the labels are raw HTML in a panel
	// that is added in createDIV. It only exists outside combat. It is also
	// adjusted on show, in case this file loads before the Legends one.
	if (typeof CharacterScreenInventoryListModule !== 'undefined')
	{
		var filtroArmadura = function ()
		{
			if (this.mArmorFilterPanel) retoca(this.mArmorFilterPanel, '*', { 'Body': 'Cuerpo', 'Head': 'Cabeza', 'All': 'Todos' });
		};
		envuelve(CharacterScreenInventoryListModule.prototype, 'createDIV', filtroArmadura);
		envuelve(CharacterScreenInventoryListModule.prototype, 'show', filtroArmadura);
	}

	// Saved games from another version or without the DLC in load and save: the
	// label is passed as a literal to the function that writes the day in the
	// list, both in the Legends .js files and in the pack's.
	if (typeof $.fn.assignListCampaignDayName === 'function')
	{
		var diaPartida = $.fn.assignListCampaignDayName;
		var incompatible = {
			'- Incompatible Version or DLC Missing -': '- Versión incompatible o DLC ausente -',
			'- Incompatible Version -': '- Versión incompatible -'
		};
		$.fn.assignListCampaignDayName = function (_valor)
		{
			var args = Array.prototype.slice.call(arguments);
			args[0] = tr(incompatible, _valor);
			return diaPartida.apply(this, args);
		};
	}
})();
