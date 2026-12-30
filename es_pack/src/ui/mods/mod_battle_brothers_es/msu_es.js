// MSU texts that are written in its JS and do not go through Rosetta: the
// header and the buttons of the settings screen, the "Mod Options" button of
// the menus and the notice windows of MSU and Modern Hooks. It replaces no MSU
// file: it wraps its methods and changes the texts afterwards.
//
// If a new version of MSU renames any of the things touched here, the wrapper
// is not installed or its adjustment fails silently: MSU keeps working the
// same and those texts show in English again. Never the other way round.
(function ()
{
	var subtitulo = 'Elige un mod de la lista';

	// Wraps _obj[_nombre] to run _despues after the original. If the method does
	// not exist, it does nothing. If _despues fails, the error is swallowed.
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

		// Legends 20 (ui/mods/msu_new_campaign_dialog.js) wraps switchToPage and
		// rewrites the title and the save button at every page change: "New
		// Campaign" and "Start Campaign" on its new campaign page, and "Mod
		// Settings" and "Save" on the others. It decides by _page.name, which
		// Rosetta translates in getUIData ("Campaign Options" arrives as "Campaña"),
		// so with the pack it never recognizes its page: the new campaign came out
		// with the mod list in view and the "Save" button. Here the decision is made
		// by _page.id, which is not translated, and the same thing Legends does is
		// done in Spanish. On the other pages, whatever is written there is
		// translated.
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

		// The wrapper has to end up outside the Legends one, and the order in which
		// the game loads the mods' JS is not guaranteed. It is installed here and
		// again before each show, when all of them are already loaded. If the
		// outermost one is already ours, it is not wrapped again.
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
			// "Save" saves and closes (MSU calls it OK): with "Aplicar" ("Apply") next
			// to it, the convention for dialogs in Spanish is "Aceptar" ("OK").
			this.mContainer.find('.main-save-button').changeButtonText('Aceptar');
		});

		envuelve(pantalla, 'hide', function ()
		{
			this.mDialogContainer.findDialogSubTitle().html(subtitulo);
		});

		// The pack's info page is made of MSU titles with paragraphs inside. MSU
		// gives each title a fixed 4rem row (the paragraphs would overlap) and a
		// tooltip with its name (it would show the HTML): the row is adjusted and
		// the tooltip removed. Only on this pack's page.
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

	// The "Mod Options" button is created by addModOptionsButton with the text
	// written in JS. While it runs, createTextButton changes that label and
	// nothing else. The one in the main menu is already drawn when the game loads
	// this file, so that one is renamed right here. The campaign and combat menus
	// are created later and the wrapper covers them.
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

	// The two notice windows: the MSU one (popup.js), which shows the mod notices
	// and the updates, and the Modern Hooks error one (fps_module.js). Rosetta
	// requires MSU, so this file always loads. Both may already be drawn when it
	// arrives (late JS files load after MSU and MH register their screens):
	// besides wrapping whatever rewrites their texts, any window already there is
	// adjusted.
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

	// MSU: the fixed title, the button that setForceQuit rewrites ("Quit Game" or
	// "Ok"), the count in the small box and, in each update that
	// msu_connection.js builds, "(Update Available)" and the text that toggles on
	// click.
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
		// MSU rewrites the text in its own click handler; this one is bound after
		// it.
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

	// Modern Hooks: "Mod Error" or "Fatal Mod Error" and the button, which
	// forceQuit switches between "Ok" and "Quit Game". The messages are those of
	// the error, technical, and stay as they arrive.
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

	// Mod settings (MSU): the buttons of the list settings show the value as is,
	// which is English and is also what Legends compares (for example "Enabled").
	// Only what is painted changes, never the value, and only if all the values
	// of the setting have a translation: that way languages are not mixed within
	// one button.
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
		// Reforged. The names are the ones used by the descriptions of those
		// settings in its corpus.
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
		// Sellswords: hostile companies and the perk of its origin. Its code
		// compares the English value (mod_sellswords.nut, sellswords_scenario.nut).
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
