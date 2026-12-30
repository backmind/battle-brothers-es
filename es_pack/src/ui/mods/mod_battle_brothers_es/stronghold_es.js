// Texts of the Stronghold base screen that are written in its JS and do not go through Rosetta.
// What comes from Squirrel (names and descriptions of buildings, locations, requirements, looks)
// is translated by src/mod_battle_brothers_es/stronghold.nut in the definitions. The rest goes
// here, along with the only requirement that Squirrel builds with figures. Almost everything is
// in the Stronghold.Text table (ui/mods/const/stronghold_text.js), which is rewritten in place.
// The little that is written inside the modules is changed by wrapping their methods, as in
// legends_es.js. The failure mode is always the same: if Stronghold renames something, that text
// shows in English again and the screen keeps working.
(function ()
{
	if (typeof Stronghold === 'undefined' || !Stronghold.Text) return;

	var propio = function (_obj, _clave) { return Object.prototype.hasOwnProperty.call(_obj, _clave); };
	var tr = function (_mapa, _texto) { return typeof _texto === 'string' && propio(_mapa, _texto) ? _mapa[_texto] : _texto; };

	// Copies the values of _es over _en, branch by branch. Only what already exists in _en and has
	// the same type is overwritten: a key that Stronghold removes or renames is left out without
	// breaking anything, and functions are left alone.
	var vuelca = function (_en, _es)
	{
		for (var k in _es)
		{
			if (!propio(_es, k) || !propio(_en, k)) continue;
			if (typeof _es[k] === 'string' && typeof _en[k] === 'string') _en[k] = _es[k];
			else if ($.isArray(_es[k]) && $.isArray(_en[k]) && _es[k].length === _en[k].length) _en[k] = _es[k].slice();
			else if (typeof _es[k] === 'object' && typeof _en[k] === 'object') vuelca(_en[k], _es[k]);
		}
	};

	var envuelve = function (_obj, _nombre, _despues)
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

	// Changes the text of the leaf elements of _raiz that match a key of _mapa in full, and applies
	// the expressions of _variables to their HTML.
	var retoca = function (_raiz, _mapa, _variables)
	{
		if (!_raiz || typeof _raiz.find !== 'function') return;
		_raiz.find('*').addBack().each(function ()
		{
			var e = $(this);
			if (e.children().length === 0 && propio(_mapa, e.text())) { e.html(_mapa[e.text()]); return; }
			if (!_variables) return;
			var html = e.html();
			for (var i = 0; i < _variables.length; i++)
				if (_variables[i][0].test(html)) { e.html(html.replace(_variables[i][0], _variables[i][1])); return; }
		});
	};

	vuelca(Stronghold.Text, {
		Error: 'Se ha producido un error.',
		Requirements: 'Requisitos',
		Advantages: 'Ventajas',
		General: {
			// Only used inside sentences ("Mejora tu base a fuerte para poder construir caminos", "Mejora
			// tu puesto avanzado a fuerte": upgrade your base, or your outpost, to a fort).
			Tier1: 'puesto avanzado',
			Tier2: 'fuerte',
			Tier3: 'castillo',
			Tier4: 'bastión',
			Hamlet: 'Aldea',
			Houses: 'Casas',
			Mercenaries: 'Mercenarios',
			Price: 'Precio: {0} coronas.'
		},
		MainModule: {
			Title: 'Resumen',
			LastEnterLog: {
				Days: 'Días desde la última visita: {0}',
				Gold: 'Coronas acumuladas: {0}',
				Tools: 'Herramientas acumuladas: {0}',
				Items: 'Otros objetos acumulados: {0}',
				Experience: 'Experiencia obtenida: {0}'
			},
			BaseSettings: {
				ShowEffectRadius: 'Mostrar el radio de efecto de tu base en el mapa del mundo.',
				ShowBanner: 'Mostrar el estandarte de tu base en el mapa del mundo.'
			},
			RaidedTitle: 'Asaltado',
			RaidedText: 'Tu base ha sufrido un asalto hace poco. Despejar los escombros y dejarla del todo accesible llevará {0} días. También puedes pagar {1} coronas para acelerar la limpieza.',
			RaidedButton: 'Pagar {0} coronas',
			OverflowTitle: 'Objetos sobrantes',
			OverflowText: '{0} objetos no caben en tu almacén. Pulsa este botón para añadirlos a tu almacén. <b>¡Cuidado!</b> Tendrás que hacerles sitio, o se perderán al salir de la base.',
			PopupButton: 'Ver objetos',
			OverflowButton: 'Recoger objetos',
			UpgradingTitle: 'Mejorando tu base',
			UpgradingText: 'Mientras la base se mejora al siguiente nivel, muchas de sus funciones no están disponibles. Espera un ataque cada 12 a 24 horas, y cada oleada será más fuerte que la anterior.'
		},
		MiscModule: {
			BuildRoad: {
				Title: 'Construir un camino',
				Description: 'Construir un camino hasta la red de caminos permite que tus caravanas viajen y que tus patrullas recorran la zona. También podrás enviar regalos a las facciones conectadas.',
				BuildTo: 'Construir camino hasta: ',
				Faction: 'Facción: {0}',
				Distance: 'Distancia (en línea recta): {0}',
				Segments: 'Tramos de camino: {0}',
				Requirements: {
					BaseTier: 'Mejora tu base a {0} para poder construir caminos a otros asentamientos.'
				}
			},
			SendGifts: {
				Title: 'Enviar regalos',
				TargetTitle: 'Facción de destino',
				Description: 'Puedes enviar a una facción una delegación cargada de regalos. Se llevará los tesoros que tengas en tu almacén y mejorará tu relación con esa facción según el valor de los regalos. La caravana pedirá {0} coronas por transportar la mercancía.<br>La caravana viajará por los caminos hacia la ciudad de destino y, aunque irá protegida por varios mercenarios, quizá quieras acompañarla.',
				SendTo: 'Enviar regalos a: ',
				Requirements: {
					Faction: 'Al menos una facción está conectada contigo por caminos y aún no es tu aliada',
					Price: 'Precio: {price} (por el transporte de los regalos)',
					HaveGifts: 'Tener regalos (objetos de tesoro) en tu almacén.'
				},
				CurrentRelation: 'Relación actual: {num} ({numText})',
				TargetTown: 'Ciudad de destino: {town}',
				ReputationGain: 'Reputación que darán los regalos: {reputation}',
				OnSend: 'La caravana viaja hacia {town}'
			},
			TrainBrother: {
				Title: 'Entrenar a un hermano',
				Description: 'Contrata al instructor para que entrene a uno de tus hermanos. El entrenamiento debe de ser atroz, porque ningún hermano está dispuesto a pasar por él más de una vez.<br>El hermano ganará una estrella de talento en el atributo elegido. Solo se pueden elegir atributos con menos de tres estrellas de talento.<br> Los valores se aplican con efecto retroactivo: un hermano por encima del nivel 1 tendrá los atributos que habría tenido si hubiera entrenado en el nivel 1 y subido de nivel después.<br>Además, el hermano obtendrá un efecto especial de entrenamiento que multiplica por {0} la experiencia que gana en los próximos {1} combates.',
				Invalid: 'Aquí nadie puede darte el entrenamiento que buscas.',
				Requirements: {
					FoundTrainer: 'Encontrar a alguien que pueda dar el entrenamiento que buscas. [Recompensa de contrato]'
				},
				ConfirmButton: 'Entrenar a este hermano',
				ChooseButton: 'Elegir hermano',
				AttributeNames: ['Puntos de vida', 'Resolución', 'Fatiga', 'Iniciativa', 'Habilidad cuerpo a cuerpo', 'Habilidad a distancia', 'Defensa cuerpo a cuerpo', 'Defensa a distancia'],
				SuccessTalent: 'Tu hermano ha superado el entrenamiento. Su talento en {0} sube a {1}.<br>',
				SuccessAttribute: 'Su {0} actual aumenta en {1}.',
				NoChangeAttribute: 'Su {0} actual no cambia.'
			},
			BuyWater: {
				Title: 'Comprar un odre de agua',
				Description: 'Compra un odre de agua con propiedades míticas.',
				Requirements: {
					Unlocked: 'Haber recuperado la receta para preparar la mítica agua de la vida. [Recompensa de contrato]',
					EmptySlot: 'Tener un hueco libre en tu alijo.'
				},
				ConfirmButton: 'Comprar el odre de agua'
			},
			HireMercenaries: {
				Title: 'Contratar mercenarios',
				Description: 'Contrata a un grupo de mercenarios para que te acompañe en tus viajes. Seguirán a tu grupo y se unirán a cualquier combate durante {0} días.',
				Requirements: {
					Unlocked: 'Has atraído a compañías de mercenarios dispuestas a trabajar para ti. [Recompensa de contrato]',
					NoMercenaries: 'No tener ya mercenarios que te sigan.'
				},
				ConfirmButton: 'Contratar a los mercenarios'
			},
			RemoveBase: {
				Title: 'Eliminar tu base',
				Description: 'Elimina esta base y la aldea conectada, si la hay. Esta acción no se puede deshacer.',
				Requirements: {
					NoContract: 'No puedes tener un contrato activo.'
				},
				Warning: '¡ÚLTIMO AVISO! ¿Seguro que quieres eliminar tu base?'
			}
		},
		RosterModule: {
			Attributes: 'Atributos',
			Skills: 'Habilidades',
			Portrait: 'Retrato'
		},
		StructureModule: {Build: 'Construir', Remove: 'Eliminar', Upgrade: 'Mejorar'},
		BuildingsModule: {Build: 'Construir', Remove: 'Eliminar', Upgrade: 'Mejorar'},
		LocationsModule: {
			Build: 'Construir',
			Upgrade: 'Mejorar',
			Remove: 'Eliminar',
			Level: ' (Nivel: {0}/{1})',
			MaxForBaseLevel: 'El nivel de tu base ({0}) tiene que ser mayor que el de la ubicación ({1})',
			MaxTotal: 'El nivel de tu base ({0}) admite hasta {1} ubicaciones distintas. (Ahora: {2})',
			MaxLevel: 'Has alcanzado el nivel más alto posible de esta ubicación.',
			CurrentDetails: 'Nivel actual:<br>',
			NextDetails: 'Siguiente nivel:<br>'
		},
		VisualsModule: {
			Title: 'Cambiar aspecto',
			Spriteset: '{0}, de {1}{2}',
			Current: ' (aspecto actual)',
			Button: 'Aplicar aspecto'
		},
		UpgradeModule: {
			Title: 'Mejorar tu base',
			Name: 'Mejorar',
			Description: 'Mejora tu base para desbloquear funciones nuevas. Una base puede tener cuatro niveles en total.',
			Requirements: {
				MaxSize: '¡Tu base está mejorada al máximo!',
				Warehouse: 'Tu almacén tiene que estar mejorado al mismo nivel que la base.',
				Price: 'Tener dinero suficiente ({0})',
				NoContract: 'No puedes tener un contrato activo.',
				Renown: 'Tener al menos {0} de renombre (ahora: {1})'
			},
			UpgradeDescription: 'Mejora tu {0} a {1} para desbloquear estas funciones:',
			GeneralUnlockDescription: '<li>Puedes construir un edificio más y dos ubicaciones más.</li><li>Las ubicaciones se pueden mejorar un nivel más.</li><li>Los precios de compra y venta mejoran un 5 %, y la mercancía de los comerciantes gana en rareza y cantidad.</li><li>El radio de efecto de tu base aumenta.</li>',
			UnlockDescriptions: {
				2: '<li>Puedes construir caminos a otros asentamientos para conectar tu base con el mundo.</li>',
				3: '<li>Habrá disponibles varios contratos únicos.</li>',
				4: '<li>Se construirá una aldea conectada a tu base.</li>'
			}
		},
		Locations: {
			Warehouse: {
				UpgradeDescription: {
					MaxItemSlots: '<li>Guarda hasta {0} objetos en tu base.</li>',
					UpgradeBase: '<li>Permite mejorar tu base al nivel {0}.</li>'
				}
			},
			Collector: {
				UpgradeDescription: {
					Description: '<li>Cada día, el recolector tiene un {0} % de probabilidad de encontrar objetos y añadirlos a tu almacén.</li>',
					Rarity: '<li>Mejorar el recolector añade objetos más raros a lo que puede encontrar.</li>'
				}
			},
			Workshop: {
				UpgradeDescription: {
					Amounts: '<li>El taller producirá {0} herramientas al día, y tu almacén podrá guardar {1} en total.</li>'
				}
			},
			Ore_Smelter: {
				UpgradeDescription: {
					Weaponsmith: '<li>La fundición de mineral aumenta la mercancía del herrero local.</li>',
					Reforge: '<li>Podrás reforjar objetos con nombre por un {0} % de su valor base. Para reforjar un objeto con nombre, ponlo en el almacén y haz Mayús + clic derecho sobre él. [Atajo de MSU; se puede cambiar en el menú de ajustes.]</li>'
				}
			},
			Blast_Furnace: {
				UpgradeDescription: {
					Armorsmith: '<li>El alto horno aumenta la mercancía del armero local.</li>',
					RepairMultiplier: '<li>Podrás reparar objetos de tu alijo y de tu almacén mientras estés en la base, con un coste un {0} % menor que en un armero o un herrero.</li>'
				}
			},
			Stone_Watchtower: {
				UpgradeDescription: {
					FOV: '<li>Revela a los enemigos ocultos por la niebla de guerra alrededor de la base, y te avisa de los ataques que se acercan cuando la base enemiga está dentro del radio de efecto de tu base.</li>',
					VisionIncrease: '<li>La visión aumenta en {0} dentro del radio de efecto de la base.</li>',
					MovementSpeedIncrease: '<li>La velocidad de movimiento del grupo aumenta un {0} % dentro del radio de efecto de la base.</li>'
				}
			},
			Troop_Quarters: {
				UpgradeDescription: {
					Slots: '<li>Esta ubicación aloja a tus hermanos y te permite dejar hasta {0} de ellos en tu base.</li>',
					WageCost: '<li>Los hermanos de la base cuestan solo el {0} % de su salario diario normal.</li>',
					Mood: '<li>Con el tiempo, el ánimo de los hermanos alojados en la base tiende a {0}.</li>'
				}
			},
			Militia_Trainingcamp: {
				UpgradeDescription: {
					DailyIncome: '<li>El campo de instrucción genera {0} de experiencia al día, que se reparte entre todos los hermanos alojados por debajo del nivel {1}.</li>',
					NPC: '<li>Tus mercenarios y auxiliares aliados entrenarán aquí, lo que aumenta la fuerza de los grupos mercenarios y de las caravanas.</li>',
					Hamlet: '<li>Si tu base tiene una aldea, cada campo de instrucción aumentará en {0} el número de reclutas que se ofrecerán a unirse a ti.</li>'
				}
			},
			Wheat_Fields: {
				UpgradeDescription: {
					StatBuff: "<li>Los hermanos de tu grupo obtienen el efecto 'Bien alimentado', que aumenta en {0} su Resolución, sus Puntos de vida y su Fatiga. El efecto dura {1} días después de salir del radio de la base.</li>"
				}
			},
			Gold_Mine: {
				UpgradeDescription: {
					DailyIncome: '<li>La mina de oro genera {0} coronas al día, que se suman a tus arcas cuando visitas la base.</li>'
				}
			}
		}
	});

	// What is written inside the modules.
	var interfaz = {
		'Your Base': 'Tu base',
		'Leave': 'Salir',
		'Settings': 'Ajustes',
		'Brother': 'Hermano',
		'Advantages': 'Ventajas',
		'Stats': 'Atributos',
		'Player Stash': 'Tu alijo',
		'Town Stash': 'Almacén de la base',
		'Player': 'Tú',
		'Town': 'Base',
		// Popup titles and labels of their contents
		'Change Name & Title': 'Cambiar nombre y título',
		'Dismiss': 'Despedir',
		'Warning': 'Aviso',
		'Confirm reforging': 'Confirmar reforja',
		'Name': 'Nombre',
		'Title': 'Título',
		'Insufficient Stash Slot': 'Espacio insuficiente en el alijo'
	};
	// The same wording as the base game's character screen.
	var variables = [
		[/^Really dismiss (.*)\?$/, '¿Quieres despedir a $1?'],
		[/^Really free (.*)\?$/, '¿Quieres liberar a $1?'],
		[/^(.*) will permanently leave you and place his <br\/?>current equipment in the stash\.$/, '$1 te dejará de forma permanente y colocará <br/>su equipo actual en el alijo.'],
		[/^Pay (<img[^>]*>)(\d+) Compensation$/, 'Paga $1$2 de compensación'],
		[/^Pay (<img[^>]*>)(\d+) Reparations$/, 'Paga $1$2 por reparaciones'],
		[/^Your stash needs to free (-?\d+) slot\(s\) or <br\/?>any excess will be discarded and lost forever\.$/, 'Tienes que liberar $1 huecos del alijo o <br/>lo que sobre se descartará y se perderá para siempre.'],
		[/^Are you sure you want to reforge the (.*) \? This will cost (.*) crowns\.$/, '¿Seguro que quieres reforjar $1? Costará $2 coronas.'],
		[/^You can't afford to reforge the (.*) ! \((.*) crowns\.\)$/, '¡No te alcanza para reforjar $1! ($2 coronas)'],
		[/^Level: (\d+)$/, 'Nivel: $1'],
		[/^Maximum amount of buildings for this base level: (-?\d+) \/ (-?\d+)$/, 'Número máximo de edificios para este nivel de base: $1 / $2']
	];
	var aplica = function (_texto)
	{
		if (typeof _texto !== 'string') return _texto;
		for (var i = 0; i < variables.length; i++)
			if (variables[i][0].test(_texto)) return _texto.replace(variables[i][0], variables[i][1]);
		return _texto;
	};

	// Names of the buttons on the left and titles of each module. The screen is created when
	// stronghold_screen.js loads, before this file, so the instance already created is the one
	// changed.
	var botones = {
		MainModule: ['Principal', 'Resumen'],
		VisualsModule: ['Aspecto', 'Cambiar aspecto'],
		StashModule: ['Almacén', 'Tu almacén'],
		RosterModule: ['Plantilla', 'Tu plantilla'],
		BuildingsModule: ['Edificios', 'Tus edificios'],
		LocationsModule: ['Ubicaciones', 'Tus ubicaciones'],
		UpgradeModule: ['Mejorar', 'Mejorar tu base'],
		MiscModule: ['Varios', 'Varios']
	};
	try
	{
		var pantalla = Screens.StrongholdScreen;
		$.each(botones, function (_id, _textos)
		{
			var m = pantalla.mModules[_id];
			if (!m) return;
			m.ButtonName = _textos[0];
			if (m.Module) m.Module.mTitle = _textos[1];
		});
	}
	catch (e) {}

	if (typeof StrongholdScreen !== 'undefined')
	{
		envuelve(StrongholdScreen.prototype, 'create', function () { retoca(this.mContainer, interfaz, null); });
		// The original drops the "Warehouse" button to the medium font size, because it did not fit. In
		// Spanish "Almacén" fits and the one that does not is "Ubicaciones": 10.1 rem at the normal
		// size and 9.0 at the medium one, which did not fit either in the QA of 29 Oct ("Warehouse" at
		// the medium size, 8.4, does). At the small size it measures 7.8.
		envuelve(StrongholdScreen.prototype, 'createModuleOptionsButtons', function ()
		{
			this.mModules.StashModule.Button.removeClass('text-font-medium').addClass('text-font-normal');
			this.mModules.LocationsModule.Button.removeClass('text-font-normal').addClass('text-font-small');
		});
	}

	// Indentation of the rows of the summary and of the settings, which the original draws right
	// against the edge of the box.
	try
	{
		$('<style type="text/css"/>').text(
			'.main-module .main-module-asset-row { padding-left: 1.5rem; }\n' +
			'.main-module table { padding-left: 1.5rem; }'
		).appendTo('head');
	}
	catch (e) {}

	if (typeof StrongholdScreenModuleTemplate !== 'undefined')
	{
		var fila = StrongholdScreenModuleTemplate.prototype.addRequirementRow;
		if (typeof fila === 'function')
			StrongholdScreenModuleTemplate.prototype.addRequirementRow = function (_tabla, _requisito)
			{
				var args = Array.prototype.slice.call(arguments);
				args[1] = aplica(_requisito);
				return fila.apply(this, args);
			};
		var crea = StrongholdScreenModuleTemplate.prototype.createPopup;
		if (typeof crea === 'function')
			StrongholdScreenModuleTemplate.prototype.createPopup = function (_titulo)
			{
				var args = Array.prototype.slice.call(arguments);
				args[0] = tr(interfaz, _titulo);
				return crea.apply(this, args);
			};
	}

	if (typeof StrongholdScreenRosterModule !== 'undefined')
		$.each(['createChangeNameAndTitleDialogContent', 'createDismissDialogContent', 'createTransferConfirmationDialogContent'], function (_i, _nombre)
		{
			envuelve(StrongholdScreenRosterModule.prototype, _nombre, function (_ret) { retoca(_ret, interfaz, variables); });
		});

	if (typeof StrongholdScreenStashModule !== 'undefined')
		envuelve(StrongholdScreenStashModule.prototype, 'createConfirmReforgeContent', function (_ret) { retoca(_ret, interfaz, variables); });

	if (typeof StrongholdScreenMiscModule !== 'undefined')
	{
		envuelve(StrongholdScreenMiscModule.prototype, 'createTrainBrotherPopupContent', function (_ret, _args) { retoca(_args[0], interfaz, variables); });
		envuelve(StrongholdScreenMiscModule.prototype, 'selectBrotherToTrain', function () { retoca(this.mTrainBrotherLevel, interfaz, variables); });
	}
})();
