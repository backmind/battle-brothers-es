// Textos de Reforged y de Dynamic Perks que van escritos en su JS y no pasan
// por Rosetta. No se sustituye ningún fichero: se envuelven los métodos que
// crean esos elementos y se cambia el texto después. Si un mod renombra algo,
// el envoltorio no se instala o su retoque falla en silencio y ese texto
// vuelve a salir en inglés; el mod sigue funcionando igual.
(function ()
{
	var propio = function (_obj, _clave) { return Object.prototype.hasOwnProperty.call(_obj, _clave); };

	// Envuelve _proto[_nombre] para correr _despues tras el original.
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

	// Cambia el texto de los elementos hoja de _raiz que coinciden entero con
	// una clave de _mapa. Lo que no está en el mapa no se toca.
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
		// Dynamic Perks (el título de su pantalla es el nombre del mod)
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
		// Al pausar, Reforged vuelve a escribir los dos rótulos, ya con la tecla de los ajustes.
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
