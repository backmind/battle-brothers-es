// Reforged and Dynamic Perks texts that are written in their JS and do not go
// through Rosetta. No file is replaced: the methods that create those elements
// are wrapped and the text is changed afterwards. If a mod renames something,
// the wrapper is not installed or its adjustment fails silently and that text
// shows in English again. The mod keeps working the same.
(function ()
{
	var propio = function (_obj, _clave) { return Object.prototype.hasOwnProperty.call(_obj, _clave); };

	// Wraps _proto[_nombre] to run _despues after the original.
	var envuelve = function (_proto, _nombre, _despues)
	{
		if (_proto === undefined || _proto === null || typeof _proto[_nombre] !== 'function') return;
		var original = _proto[_nombre];
		_proto[_nombre] = function ()
		{
			var ret = original.apply(this, arguments);
			try { _despues.apply(this, arguments); } catch (e) {}
			return ret;
		};
	};

	// Changes the text of the leaf elements of _raiz that match a key of _mapa in
	// full. Whatever is not in the map is left alone.
	var retoca = function (_raiz, _mapa)
	{
		if (_raiz === undefined || _raiz === null) return;
		_raiz.find('div, span').addBack().each(function ()
		{
			var e = $(this);
			if (e.children().length === 0 && propio(_mapa, e.text())) e.text(_mapa[e.text()]);
		});
	};

	var textos = {
		// Reforged
		'Perk Groups': 'Grupos de ventajas',
		'Perks': 'Ventajas',
		'PAUSED': 'EN PAUSA',
		'Paused': 'En pausa',
		'(Press Spacebar)': '(Pulsa Espacio)',
		// Dynamic Perks (the title of its screen is the name of the mod)
		'Filter by name': 'Filtrar por nombre',
		'Leave': 'Salir'
	};

	if (typeof CharacterScreenPerksModule !== 'undefined')
		envuelve(CharacterScreenPerksModule.prototype, 'createDIV', function () { retoca(this.mContainer, textos); });
	if (typeof WorldTownScreenHireDialogModule !== 'undefined')
		envuelve(WorldTownScreenHireDialogModule.prototype, 'createDIV', function () { retoca(this.mDetailsPanel.Container, textos); });
	if (typeof TacticalScreen !== 'undefined')
	{
		envuelve(TacticalScreen.prototype, 'createDIV', function () { retoca(this.mRF_PausedWrapper, textos); });
		// On pausing, Reforged writes both labels again, now with the key from the
		// settings.
		envuelve(TacticalScreen.prototype, 'RF_showMessage', function ()
		{
			retoca(this.mRF_PausedWrapper, textos);
			var tecla = /^\(Press (.+) to unpause\)$/.exec(this.mRF_PausedSpacebarDiv.text());
			if (tecla !== null) this.mRF_PausedSpacebarDiv.text('(Pulsa ' + tecla[1].replace(/\bSpace\b/g, 'Espacio').replace(/ or /g, ' o ') + ' para reanudar)');
		});
	}
	if (typeof DynamicPerksOverviewScreen !== 'undefined')
	{
		envuelve(DynamicPerksOverviewScreen.prototype, 'createDIV', function () { retoca(this.mContainer, textos); });
	}
})();
