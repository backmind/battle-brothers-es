// Retoques de estilo de pantallas del juego base en las que el castellano no
// cabe. Van aquí y no en la copia traducida de cada .js para que esas copias
// solo se distingan del juego en el texto (check_ui_drift.py). Se cargan
// siempre, con Legends o sin él y con MSU o sin ella. Si el juego renombra
// algo, el retoque no se instala y la pantalla queda como la original.
(function ()
{
	// Ancho del texto por tipos de letra (FreeUniversal, medido con la tipografía
	// del juego: se desvía menos de un 3 %), como en legends_es.js.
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

	// Pestañas de Ajustes de mods: miden 17.4rem y el marco dibujado en su
	// imagen deja 15.5 por dentro. «Depuración y desarrollo» pasaba a una
	// segunda línea que la pestaña oculta. Se baja la letra lo justo.
	if (typeof $.fn.createTabTextButton === 'function')
	{
		var pestania = $.fn.createTabTextButton;
		$.fn.createTabTextButton = function (_texto)
		{
			var ret = pestania.apply(this, arguments);
			try
			{
				if (typeof _texto === 'string' && _texto !== '' && this.closest('.msu-settings-screen').length > 0)
				{
					var letra = Math.floor(1500 / anchoEm(_texto)) / 100;
					if (letra < 1.8) ret.findButtonText().css('font-size', letra + 'rem');
				}
			}
			catch (e) {}
			return ret;
		};
	}

	// Aviso al vender una pieza única: el nombre tiene sitio para una línea y,
	// si parte en dos, la segunda cae debajo de la descripción («Capa Nocturna
	// de Oswall el Extraño»). Con la altura libre, la descripción baja con él;
	// los que caben en una línea quedan donde estaban.
	if (typeof WorldTownScreenShopDialogModule !== 'undefined'
		&& typeof WorldTownScreenShopDialogModule.prototype.createSwapConfirmationDialogContent === 'function')
	{
		var aviso = WorldTownScreenShopDialogModule.prototype.createSwapConfirmationDialogContent;
		WorldTownScreenShopDialogModule.prototype.createSwapConfirmationDialogContent = function ()
		{
			var ret = aviso.apply(this, arguments);
			try
			{
				ret.find('.right-column .name').css({ 'height': 'auto', 'line-height': '2.6rem', 'padding-top': '1.45rem' });
				ret.find('.right-column .description').css({ 'height': 'auto', 'margin-top': '0.3rem' });
			}
			catch (e) {}
			return ret;
		};
	}

	// Puerto: el nombre del destino tiene el 81 % de la fila. «Navegar a Muelle
	// de la Roca» pasaba a una segunda línea que la fila oculta. Va en una sola,
	// que cabe en la fila entera, y los más largos con la letra algo menor.
	if (typeof WorldTownScreenTravelDialogModule !== 'undefined'
		&& typeof WorldTownScreenTravelDialogModule.prototype.addListEntry === 'function')
	{
		var destino = WorldTownScreenTravelDialogModule.prototype.addListEntry;
		WorldTownScreenTravelDialogModule.prototype.addListEntry = function (_data)
		{
			var ret = destino.apply(this, arguments);
			try
			{
				this.mListScrollContainer.find('.row.is-top .name').each(function ()
				{
					var nombre = $(this);
					nombre.css({ 'white-space': 'nowrap', 'font-size': nombre.text().length > 30 ? '1.6rem' : '1.8rem' });
				});
			}
			catch (e) {}
			return ret;
		};
	}

	// Obituario: la causa de muerte no tiene ancho y, con un matador de nombre
	// largo, pisaba la columna del nivel de Legends. Se le da el de su columna;
	// si el texto no cabe, la letra baja hasta 1.4rem y lo que aún sobre acaba
	// en puntos suspensivos. Con Legends hay 35.9rem entre las dos columnas; en
	// el juego base es la última y le quedan unos 34 hasta el borde de la lista.
	if (typeof WorldObituaryScreen !== 'undefined'
		&& typeof WorldObituaryScreen.prototype.addListEntry === 'function')
	{
		var caido = WorldObituaryScreen.prototype.addListEntry;
		WorldObituaryScreen.prototype.addListEntry = function (_data)
		{
			var ret = caido.apply(this, arguments);
			try
			{
				// createIconGroup solo existe en la pantalla de Legends.
				var ancho = typeof this.createIconGroup === 'function' ? 34.9 : 32;
				var causa = this.mListScrollContainer.find('.killed-by').last();
				// El rem de menos es el margen de anchoEm.
				var letra = Math.floor(100 * (ancho - 1) / anchoEm(causa.text())) / 100;
				causa.css({
					'width': ancho + 'rem', 'white-space': 'nowrap', 'overflow': 'hidden', 'text-overflow': 'ellipsis',
					'font-size': Math.max(1.4, Math.min(1.8, letra)) + 'rem'
				});
			}
			catch (e) {}
			return ret;
		};
	}
})();
