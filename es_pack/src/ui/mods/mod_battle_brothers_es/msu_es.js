// Textos de MSU que van escritos en su JS y no pasan por Rosetta: la cabecera
// y los botones de la pantalla de ajustes, el botón "Mod Options" de los
// menús y las ventanas de avisos de MSU y de Modern Hooks. No sustituye
// ningún fichero de MSU: envuelve sus métodos y cambia los textos después.
//
// Si una versión nueva de MSU renombra algo de lo que se toca aquí, el
// envoltorio no se instala o su retoque falla en silencio: MSU sigue
// funcionando igual y esos textos vuelven a salir en inglés. Nunca al revés.
(function ()
{
	var subtitulo = 'Elige un mod de la lista';

	// Envuelve _obj[_nombre] para correr _despues tras el original. Si el
	// método no existe, no hace nada; si _despues falla, lo traga.
	var envuelve = function (_obj, _nombre, _despues)
	{
		if (_obj === undefined || typeof _obj[_nombre] !== 'function') return;
		var original = _obj[_nombre];
		_obj[_nombre] = function ()
		{
			var ret = original.apply(this, arguments);
			try { _despues.apply(this, arguments); } catch (e) {}
			return ret;
		};
	};

	if (typeof ModSettingsScreen !== 'undefined')
	{
		var pantalla = ModSettingsScreen.prototype;

		// Legends 20 (ui/mods/msu_new_campaign_dialog.js) envuelve switchToPage y
		// en cada cambio de página reescribe el título y el botón de guardar:
		// «New Campaign» y «Start Campaign» en su página de campaña nueva, y «Mod
		// Settings» y «Save» en las demás. Decide por _page.name, que Rosetta
		// traduce en getUIData («Campaign Options» llega como «Campaña»), así que
		// con el pack nunca reconoce su página: la campaña nueva salía con la
		// lista de mods a la vista y el botón «Save». Aquí se decide por
		// _page.id, que no se traduce, y se hace lo mismo que Legends en
		// castellano. En las demás páginas se traduce lo que haya escrito.
		var paginasCampania = ['Campaign Options', 'Map Options'];
		var rotulos = {
			'Mod Settings': 'Ajustes de mods',
			'New Campaign': 'Nueva campaña',
			'Save': 'Aceptar',
			'Start Campaign': 'Empezar campaña'
		};
		var traduceTexto = function (_e)
		{
			if (Object.prototype.hasOwnProperty.call(rotulos, _e.text())) _e.text(rotulos[_e.text()]);
		};
		var ajustaPagina = function (_panel, _page)
		{
			var titulo = this.mDialogContainer.findDialogTitle();
			var boton = this.mDialogContainer.find('.main-save-button .label');
			if (_panel && _panel.id === 'mod_legends' && _page && paginasCampania.indexOf(_page.id) >= 0)
			{
				titulo.text('Nueva campaña');
				boton.text('Empezar campaña');
				var contenido = this.mContainer.findDialogContentContainer();
				contenido.find('.l-list-container').hide();
				contenido.find('.l-page-container').css('left', '13rem');
				return;
			}
			traduceTexto(titulo);
			traduceTexto(boton);
		};

		// El envoltorio tiene que quedar por fuera del de Legends, y el orden en
		// que el juego carga los JS de los mods no está garantizado. Se instala
		// aquí y otra vez antes de cada show, cuando ya están todos cargados; si
		// el de fuera ya es el nuestro, no se vuelve a envolver.
		var instalaAjustaPagina = function ()
		{
			var actual = pantalla.switchToPage;
			if (typeof actual !== 'function' || actual.es_ajustaPagina) return;
			var nuevo = function ()
			{
				var ret = actual.apply(this, arguments);
				try { ajustaPagina.apply(this, arguments); } catch (e) {}
				return ret;
			};
			nuevo.es_ajustaPagina = true;
			pantalla.switchToPage = nuevo;
		};
		instalaAjustaPagina();
		if (typeof pantalla.show === 'function')
		{
			var show = pantalla.show;
			pantalla.show = function ()
			{
				try { instalaAjustaPagina(); } catch (e) {}
				return show.apply(this, arguments);
			};
		}

		envuelve(pantalla, 'createDIV', function ()
		{
			this.mDialogContainer.findDialogTitle().html('Ajustes de mods');
			this.mDialogContainer.findDialogSubTitle().html(subtitulo);
			this.mContainer.find('.main-cancel-button').changeButtonText('Cancelar');
			this.mContainer.find('.main-reset-button').changeButtonText('Restablecer');
			this.mContainer.find('.main-apply-button').changeButtonText('Aplicar');
			// "Save" guarda y cierra (MSU lo llama OK): con "Aplicar" al lado,
			// la convención de los diálogos en castellano es "Aceptar".
			this.mContainer.find('.main-save-button').changeButtonText('Aceptar');
		});

		envuelve(pantalla, 'hide', function ()
		{
			this.mDialogContainer.findDialogSubTitle().html(subtitulo);
		});

		// La ficha del pack son títulos de MSU con párrafos dentro. MSU da a
		// cada título una fila de 4rem fija (los párrafos se montarían) y un
		// tooltip con su nombre (enseñaría el HTML): se ajusta la fila y se
		// quita el tooltip. Solo en la página de este pack.
		envuelve(pantalla, 'switchToPage', function (_panel)
		{
			if (_panel.id !== 'mod_battle_brothers_es') return;
			this.mActiveSettings.forEach(function (element)
			{
				if (!(element instanceof TitleSetting)) return;
				element.title.unbindTooltip();
				element.unbindTooltip = function () {};
				if (element.title.find('.es-parrafo').length > 0)
					element.layout.css({ 'height': 'auto', 'margin': '0.6rem 0' });
			});
		});
	}

	// El botón "Mod Options" lo crea addModOptionsButton con el texto escrito
	// en JS. Mientras corre, createTextButton cambia ese rótulo y nada más.
	// El del menú principal ya está dibujado cuando el juego carga este
	// fichero, así que ése se renombra aquí mismo; los menús de partida y de
	// combate se crean después y los cubre el envoltorio.
	try
	{
		$('.ui-control .label').filter(function () { return $(this).text() === 'Mod Options'; })
			.html('Ajustes de mods');
	}
	catch (e) {}

	if (typeof MainMenuModule !== 'undefined'
		&& typeof MainMenuModule.prototype.addModOptionsButton === 'function')
	{
		var addModOptionsButton = MainMenuModule.prototype.addModOptionsButton;
		MainMenuModule.prototype.addModOptionsButton = function ()
		{
			var createTextButton = $.fn.createTextButton;
			$.fn.createTextButton = function (_text)
			{
				var args = Array.prototype.slice.call(arguments);
				if (_text === 'Mod Options') args[0] = 'Ajustes de mods';
				return createTextButton.apply(this, args);
			};
			try { return addModOptionsButton.apply(this, arguments); }
			finally { $.fn.createTextButton = createTextButton; }
		};
	}

	// Las dos ventanas de avisos: la de MSU (popup.js), con la que salen los
	// avisos de mods y las actualizaciones, y la de errores de Modern Hooks
	// (fps_module.js). Rosetta exige MSU, así que este fichero siempre carga.
	// Las dos pueden estar ya dibujadas cuando llega (los JS tardíos cargan
	// después de que MSU y MH registren sus pantallas): además de envolver lo
	// que reescribe sus textos, se retoca la que haya.
	var rotulosAviso = {
		'Info Popup': 'Aviso',
		'Mod Error': 'Error de mod',
		'Fatal Mod Error': 'Error fatal de mod',
		'Ok': 'Aceptar',
		'Quit Game': 'Salir del juego'
	};
	var traduceRotulo = function (_e)
	{
		if (!_e || _e.length === 0) return;
		var t = _e.text();
		if (Object.prototype.hasOwnProperty.call(rotulosAviso, t)) _e.text(rotulosAviso[t]);
	};
	var pantallaRegistrada = function (_nombre)
	{
		try { return Screens[_nombre]; } catch (e) { return undefined; }
	};

	// MSU: el título fijo, el botón que setForceQuit reescribe («Quit Game» u
	// «Ok»), el recuento del recuadro pequeño y, en cada actualización que monta
	// msu_connection.js, «(Update Available)» y el texto que alterna al pulsar.
	var notasParche = {
		'Click to hide patch notes': 'Haz clic para ocultar las notas del parche',
		'Click to show patch notes': 'Haz clic para ver las notas del parche'
	};
	var traduceActualizacion = function (_c)
	{
		if (!_c || typeof _c.find !== 'function') return;
		_c.find('.msu-mod-version-info').each(function ()
		{
			var e = $(this);
			e.html(e.html().replace(/ \(Update Available\)$/, ' (actualización disponible)'));
		});
		// MSU reescribe el texto en su propio clic; este va enlazado después.
		var notas = function ()
		{
			_c.find('div').each(function ()
			{
				var e = $(this), t = e.text();
				if (Object.prototype.hasOwnProperty.call(notasParche, t)) e.text(notasParche[t]);
			});
		};
		notas();
		_c.click(notas);
	};
	var recuento = function (_t)
	{
		return String(_t)
			.replace(/^(\d+) mods? checked/, function (_m, _n) { return _n + (_n === '1' ? ' mod comprobado' : ' mods comprobados'); })
			.replace(/<br>(\d+) updates?$/, function (_m, _n) { return '<br>' + _n + (_n === '1' ? ' actualización' : ' actualizaciones'); });
	};
	if (typeof MSUPopup !== 'undefined')
	{
		var retocaMSU = function (_p)
		{
			if (!_p || !_p.mContainer) return;
			traduceRotulo(_p.mTitle);
			if (_p.mOkButton) traduceRotulo(_p.mOkButton.findButtonText());
		};
		envuelve(MSUPopup.prototype, 'createDIV', function () { retocaMSU(this); });
		envuelve(MSUPopup.prototype, 'setForceQuit', function () { retocaMSU(this); });
		envuelve(MSUPopup.prototype, 'addListContent', function (_c) { traduceActualizacion(_c); });
		if (typeof MSUPopup.prototype.setSmallContainerInfo === 'function')
		{
			var infoPequena = MSUPopup.prototype.setSmallContainerInfo;
			MSUPopup.prototype.setSmallContainerInfo = function (_t)
			{
				return infoPequena.call(this, recuento(_t));
			};
		}
		try { retocaMSU(pantallaRegistrada('MSUPopup')); } catch (e) {}
	}

	// Modern Hooks: «Mod Error» o «Fatal Mod Error» y el botón, que forceQuit
	// cambia entre «Ok» y «Quit Game». Los mensajes son los del error, técnicos,
	// y se quedan como llegan.
	if (typeof ModernHooksConnection !== 'undefined')
	{
		var retocaMH = function (_mh)
		{
			if (!_mh || !_mh.mContainer) return;
			traduceRotulo(_mh.mTitle);
			if (_mh.mFooterContainer) traduceRotulo(_mh.mFooterContainer.find('.ok-button').findButtonText());
		};
		envuelve(ModernHooksConnection.prototype, 'createDIV', function () { retocaMH(this); });
		envuelve(ModernHooksConnection.prototype, 'forceQuit', function () { retocaMH(this); });
		try { retocaMH(pantallaRegistrada('ModernHooksConnection')); } catch (e) {}
	}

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
		// Reforged. Los nombres son los que usan las descripciones de esos
		// ajustes en su corpus.
		'Vanilla': 'Original',
		'Negotiation': 'Negociación',
		'Overview': 'Descripción general',
		'Only New Recruits': 'Solo reclutas nuevos',
		'Never': 'Nunca',
		'On Keypress': 'Al pulsar la tecla',
		'All': 'Todos',
		'AI Only': 'Solo la IA',
		'Player Only': 'Solo el jugador',
		'None': 'Ninguno',
		'Overlay': 'Capa',
		'Overlay + Tooltip': 'Capa + descripción',
		'Tooltip': 'Descripción',
		'Off': 'Desactivada',
		'Follow Display Settings': 'Según los ajustes de vista',
		'Primary Attack': 'Ataque principal',
		'Best Hit Chance': 'Mayor probabilidad',
		'Hoverable': 'Interactivas',
		'Click-through': 'No interactivas',
		'Compact': 'Compacto',
		'Skill Icons': 'Iconos de habilidad',
		'Parchment': 'Pergamino',
		'Beside': 'Al lado',
		'Above': 'Encima',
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
		if (!valores.every(function (_v) { return Object.prototype.hasOwnProperty.call(ajustes, _v); })) return;
		_ajuste.button.changeButtonText(ajustes[_ajuste.data.value]);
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
})();
