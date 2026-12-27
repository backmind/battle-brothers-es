// Textos de Legends que van escritos en su JS y no pasan por Rosetta. Legends
// sustituye varios ficheros que este pack también sustituye (main_menu_module,
// new_campaign_menu_module...) y gana Legends, así que el menú y la pantalla
// de nueva campaña salían en inglés. Aquí no se sustituye ningún fichero: se
// envuelven los métodos de Legends y se cambian los textos después, con las
// mismas formas que los .js traducidos del pack, para que el juego base y
// Legends digan lo mismo. El modo de fallo es siempre el mismo: si Legends
// renombra algo, el envoltorio no se instala o su retoque falla en silencio y
// ese texto vuelve a salir en inglés; Legends sigue funcionando igual.
(function ()
{
	var propio = function (_obj, _clave) { return Object.prototype.hasOwnProperty.call(_obj, _clave); };
	var tr = function (_mapa, _texto) { return typeof _texto === 'string' && propio(_mapa, _texto) ? _mapa[_texto] : _texto; };

	// Envuelve _obj[_nombre] para correr _despues tras el original. Si el
	// método no existe, no hace nada; si _despues falla, lo traga.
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

	// Cambia el texto de los elementos hoja de _raiz que coinciden palabra por
	// palabra con una clave de _mapa. Lo que no está en el mapa no se toca.
	var retoca = function (_raiz, _selector, _mapa)
	{
		_raiz.find(_selector).each(function ()
		{
			var e = $(this);
			if (e.children().length === 0 && propio(_mapa, e.text())) e.html(_mapa[e.text()]);
		});
	};

	// Menú principal, de partida y de combate. Mientras corre _fn (conTextos),
	// los botones y el título de los diálogos que crea se traducen por _mapa.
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
				// El diálogo de "Retirarse" se crea al pulsar, ya fuera de _fn.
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

	// El menú principal ya está dibujado cuando el juego carga este fichero.
	try { retoca($('.main-menu-module'), '.label', menu); } catch (e) {}

	// El aviso de abajo a la derecha (setMOTD, que Legends llama en connect).
	// También llega pintado antes que este fichero: se envuelve para las
	// siguientes veces y se repinta el que ya está.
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
				// El repintado borra la línea del pack (portada_es.js): se repone.
				if (typeof window.BattleBrothersEsPortada === 'function') window.BattleBrothersEsPortada();
			});
		} catch (e) {}
	}

	// El aviso de DLC que faltan (setLMOTD) lo monta Squirrel concatenando trozos,
	// así que llega como una sola cadena que Rosetta no reconoce: se traduce por
	// trozos. Los apóstrofos sobrantes son los que escribe Legends.
	// Las claves de Legends 19 van antes que las de la 20: «...North' DLC» (20)
	// es el principio de «...North' DLC'» (19), y aplicada antes dejaría suelto
	// el apóstrofo de la 19.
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

	// Pantalla de nueva campaña. Sus rótulos son HTML a pelo dentro de
	// createDIV, y los botones de pie cambian de texto al navegar entre los
	// tres paneles con changeButtonText: se retocan los rótulos al acabar de
	// dibujarla y se traduce el cambio de texto de esos dos botones.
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

	// Cabeceras de grupo de la lista de orígenes (Legends 20, addScenarioHeader):
	// se dibujan al llegar los orígenes, después de createDIV. Las de los
	// submods traen su propio texto y no se tocan.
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
	// El menú principal recibe los orígenes al conectarse, antes de que el juego
	// cargue este fichero: las cabeceras ya están pintadas y se repasan aquí.
	try
	{
		Screens.MainMenuScreen.mNewCampaignModule.mScenariosRow.children().each(function () { traduceCabecera($(this)); });
	} catch (e) {}

	// Ajustes de mods (MSU): los botones de los ajustes de lista enseñan el
	// valor tal cual, que es inglés y es también lo que Legends compara (por
	// ejemplo "Enabled"). Solo se cambia lo que se pinta, nunca el valor, y
	// solo si todos los valores del ajuste tienen traducción: así no se mezclan
	// idiomas dentro de un mismo botón.
	var ajustes = {
		'Disabled': 'Desactivado',
		'Enabled': 'Activado',
		'Enabled (Cosmetic)': 'Activado (estético)',
		'Disabled (Cosmetic)': 'Desactivado (estético)',
		'Random': 'Aleatorio',
		'Male': 'Hombre',
		'Female': 'Mujer',
		'Perks': 'Ventajas',
		'Professions': 'Profesiones',
		'Traits': 'Rasgos',
		'Left': 'Izquierda',
		'Middle': 'Centro',
		'Right': 'Derecha',
		'Below': 'Debajo',
		'All Ingredients Available': 'Todos los ingredientes disponibles',
		'One Ingredient Available': 'Un ingrediente disponible',
		'Always': 'Siempre',
		'Default': 'Por defecto',
		'Limited': 'Limitado',
		// Sellswords: compañías hostiles y la ventaja de su origen. Su código
		// compara el valor inglés (mod_sellswords.nut, sellswords_scenario.nut).
		'Enabled until destroyed': 'Activado hasta su destrucción',
		'Back to Basics': 'Volver a lo básico',
		'Backstabber': 'Oportunista',
		'Berserker': 'Berserker',
		'Dodge': 'Esquivar',
		'Escape Artist': 'Escapista',
		'Footwork': 'Juego de pies',
		'Fortified Mind': 'Mentalidad fuerte',
		'Mind Over Body': 'Mente sobre cuerpo',
		'Nine Lives': 'Nueve vidas',
		'Pathfinder': 'Rastreador',
		'Quick Hands': 'Manos ágiles',
		'Rotation': 'Rotación',
		'Steel Brow': 'Cabeza dura',
		'Student': 'Estudiante',
		'Thrives in Chaos': 'Prosperar en el caos',
		'Underdog': 'Desvalido'
	};

	var traduceBoton = function (_ajuste)
	{
		var valores = _ajuste.data.array;
		if (!valores.every(function (_v) { return propio(ajustes, _v); })) return;
		_ajuste.button.changeButtonText(tr(ajustes, _ajuste.data.value));
	};

	if (typeof EnumSetting !== 'undefined')
	{
		envuelve(EnumSetting.prototype, 'cycle', function () { traduceBoton(this); });
		envuelve(EnumSetting.prototype, 'updateValue', function () { traduceBoton(this); });

		if (typeof ModSettingsScreen !== 'undefined')
			envuelve(ModSettingsScreen.prototype, 'switchToPage', function ()
			{
				this.mActiveSettings.forEach(function (_ajuste)
				{
					if (_ajuste instanceof EnumSetting) traduceBoton(_ajuste);
				});
			});
	}

	// Pantallas que Legends añade o sustituye (campamento, obituario, séquito,
	// tiendas, cargar y guardar, cabecera del personaje). Sus textos fijos van
	// escritos en el JS, así que se retocan los elementos hoja ya dibujados, con
	// el mismo mapa exacto. Lo que Squirrel manda a esas pantallas (títulos y
	// subtítulos del campamento, nombres de tienda, el aviso del menú) no se toca
	// aquí: lo traduce Rosetta o un enganche de Squirrel. Los textos son los que
	// el pack ya usa en sus .js traducidos del juego base.
	var interfaz = {
		// Botones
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
		// Títulos de diálogos y ventanas emergentes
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
		// Cabeceras y rótulos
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
		// Legends 20: relaciones, séquito, pintor y obituario.
		'Factions & Relations': 'Facciones y relaciones',
		'Purchase Camp Tools': 'Comprar útiles de acampada',
		'Mainhand': 'Mano principal',
		'Offhand': 'Mano secundaria',
		'Professions': 'Profesiones',
		'Nothing can be crafted from your combination of trophies.': 'No se puede fabricar nada a partir de tu combinación de trofeos.',
		'No one has been assigned to this tent.': 'No hay nadie asignado a esta tienda.'
	};

	// Textos con partes variables, como pares [expresión, sustitución] sobre el
	// HTML de un elemento. El nombre del personaje o de la partida se conserva.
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

	// Cada contenedor se retoca una sola vez. La marca va en el contenedor y no
	// en el módulo, porque el juego puede volver a dibujar el módulo entero.
	var traduceVista = function (_m)
	{
		if (!_m || !_m.mContainer || _m.mContainer.data('es_legends')) return;
		_m.mContainer.data('es_legends', true);
		// «Up Front» es «Total» donde se paga una vez; al contratar en la ciudad
		// viene después el pago diario, y ahí es «Inicial».
		if (_m.mContainer.find('.is-daily-costs').length > 0) retoca(_m.mContainer, '.costs-label', { 'Up Front': 'Inicial' });
		retoca(_m.mContainer, '*', interfaz);
	};

	// Variantes de envuelve: el original devuelve algo que hay que retocar, o se
	// necesita el valor de retorno además de los argumentos.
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

	// Creadores de contenido de ventanas emergentes: se retocan la ventana (su
	// título y sus botones, que ya existen) y el contenido que devuelven.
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
		// Al dibujarse, y al mostrarse por si ya estaba dibujado cuando cargó este fichero.
		envuelve(clase.prototype, 'createDIV', function () { traduceVista(this); });
		envuelve(clase.prototype, 'show', function () { traduceVista(this); });
	});

	// Ventanas emergentes que se crean al pulsar un botón. Los cinco botones de la
	// tienda de caza llevan como texto la clave del modo, que es también su ID para
	// Squirrel y para el tooltip: solo se cambia lo que se pinta, nunca el ID.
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

	// Legends 20: configuración de la recolección. Cada botón dice «<modo>: ON»
	// u «OFF», y al pulsarlo su callback lo reescribe con data('ID'), que es el
	// modo en inglés y lo que vuelve a Squirrel. Mientras se crea la ventana,
	// createTextButton traduce lo pintado y envuelve el callback para volver a
	// traducirlo después de cada clic; data('ID') no se toca. El título lo pone
	// fijos («Configuration») y el de la del sanador llega de Squirrel.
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

	// Legends 20: los dos umbrales de automatización del inventario (clic
	// derecho en marcar para reparar o para desguazar).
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

	// Tienda de fabricación: loadFromData enseña sus filtros solo si el título es
	// "Crafting", y Squirrel lo manda traducido (legends.nut, queryLoad). El
	// inglés viaja en TitleEn: el original recibe una copia con ese título y el
	// castellano se pinta después.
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

	// Formaciones: el título del módulo es HTML a pelo y el diálogo de renombrar
	// no pasaba por envuelvePopup (su título ya está en fijos).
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

	// Barra de experiencia de la cabecera del personaje.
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

	// Botones, pestañas y títulos de ventanas emergentes que Legends escribe en
	// inglés en los ficheros que sustituye (lista de hermanos, ventajas, botín,
	// formaciones, diálogo táctico). Los .js del pack ya los crean en castellano,
	// así que una clave inglesa de este mapa solo puede venir de Legends.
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
		// Legends 20: ventana de ventajas conocidas, desbloqueo de profesión,
		// ventanas de configuración del campamento, sanador y séquito.
		'Perks and Professions': 'Ventajas y profesiones',
		'Unlock Profession': 'Desbloquear profesión',
		'Configuration': 'Configuración',
		'Intensive Care': 'Cuidados intensivos',
		'Intensive: On': 'Intensivos: sí',
		'Intensive: Off': 'Intensivos: no',
		'Purchase': 'Comprar'
	};
	// Botones de ancho fijo cuyo texto castellano no cabe a 1.8rem: el de la
	// tienda en la pantalla del comandante y las pestañas de Ajustes de mods.
	// Los dos miden unos 17.5rem, pero el marco dibujado en su imagen deja 15.5
	// por dentro, y no hay sitio para ensancharlos: el texto se queda en 15.
	// Se baja la letra lo justo, con el ancho del texto calculado por tipos de letra (FreeUniversal, medido con la tipografía del
	// juego: se desvía menos de un 3 %).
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
				else if (_nombre === 'createTabTextButton' && this.closest('.msu-settings-screen').length > 0) ajustaLetra(ret, args[0]);
			}
			catch (e) {}
			return ret;
		};
	});

	// Velocidades del campamento en la ficha (Legends 20): cada tienda tiene
	// unos 8rem para el nombre, en una sola línea, y «Encantamiento» mide 9.7.
	// Se estrecha el icono, se baja la letra a 1.2rem y los nombres de varias
	// palabras largas parten en dos líneas.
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

	// Pestañas del panel derecho de la ficha (Legends 20 trae su copia del
	// módulo). updateButtonsByBrother y updateButtonsByInventoryMode reescriben
	// su texto con .html() en cada selección de hermano y en cada cambio de modo
	// de inventario: «Perks (<span>2</span>)», «Ground»... Se traducen después,
	// conservando el <span> con los puntos.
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

	// Barbero: los rótulos de cada control llegan como primer argumento.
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

	// Tienda: avisos al vender. Solo se traduce lo que se pinta (Prompt y Text).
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

	// Resultado del combate: cabeceras del botín y del alijo, y aviso de inventario reducido.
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

	// Contratar seguidor (séquito): las cajas de descripción y de efectos miden
	// más que el hueco que tienen (absolutas, de alto fijo), y el castellano,
	// más largo, se montaba sobre lo de debajo. Se acortan para que hagan scroll.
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

	// Aviso de la barra superior al acampar: el contenedor mide 12.8rem y
	// «ACAMPANDO» no cabe, así que la línea desbordaba hacia la derecha
	// (text-align no centra una línea que desborda). Se ensancha la caja y se
	// centra con margen negativo, (12.8 - ancho) / 2. El salto del encabezado
	// se hace explícito: en HTML el \n es un espacio.
	// El día de la barra del mapa. Legends 20 trae su propia copia del módulo, que
	// gana a la del pack, y onTimeInformation escribe «Day n» en cada cambio de
	// hora. Envolver onTimeInformation no sirve: el constructor del módulo la
	// registra con jQuery.proxy, y screens.js construye las pantallas antes de que
	// el juego cargue este fichero, así que la hora sigue llegando a la función
	// original. Lo que se cambia es el elemento donde escribe, al dibujarse (la
	// pantalla del mapa se dibuja al entrar en partida, después de esta carga).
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

	// Menú principal: el anuncio lleva una imagen dentro, así que se cambia
	// solo su primer nodo de texto.
	var anuncio = function (_m)
	{
		var nodo = _m.mMarketing.contents().get(0);
		if (nodo && nodo.nodeType === 3 && nodo.nodeValue === 'Wishlist our new game!') nodo.nodeValue = '¡A tu lista de deseados!';
	};
	if (typeof MainMenuScreen !== 'undefined')
		envuelve(MainMenuScreen.prototype, 'addCrossMarketing', function () { anuncio(this); });
	try { anuncio(Screens.MainMenuScreen); } catch (e) {}

	// Obituario: el subtítulo lo escribe loadFromData con .text() cada vez que
	// llega la lista, y el número de caídos va dentro de la frase.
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

	// Filtro de armadura del inventario (Legends): los rótulos son HTML a pelo en
	// un panel que cuelga de createDIV. Solo existe fuera del combate. Se retoca
	// también al mostrar por si este fichero carga antes que el de Legends.
	if (typeof CharacterScreenInventoryListModule !== 'undefined')
	{
		var filtroArmadura = function ()
		{
			if (this.mArmorFilterPanel) retoca(this.mArmorFilterPanel, '*', { 'Body': 'Cuerpo', 'Head': 'Cabeza', 'All': 'Todos' });
		};
		envuelve(CharacterScreenInventoryListModule.prototype, 'createDIV', filtroArmadura);
		envuelve(CharacterScreenInventoryListModule.prototype, 'show', filtroArmadura);
	}

	// Partidas de otra versión o sin el DLC en cargar y guardar: el rótulo va como
	// literal al día de la lista, tanto en los .js de Legends como en los del pack.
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
