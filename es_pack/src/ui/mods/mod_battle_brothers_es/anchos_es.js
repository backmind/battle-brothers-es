// Retoques de estilo de pantallas del juego base en las que el castellano no
// cabe. Van aquí y no en la copia traducida de cada .js para que esas copias
// solo se distingan del juego en el texto (check_ui_drift.py). Se cargan
// siempre, con Legends o sin él y con MSU o sin ella. Si el juego renombra
// algo, el retoque no se instala y la pantalla queda como la original.
(function ()
{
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
		// Ancho del texto por tipos de letra, como en legends_es.js: se desvía de
		// la tipografía del juego menos de un 3 %, y de ahí el rem de margen.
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
		var caido = WorldObituaryScreen.prototype.addListEntry;
		WorldObituaryScreen.prototype.addListEntry = function (_data)
		{
			var ret = caido.apply(this, arguments);
			try
			{
				// createIconGroup solo existe en la pantalla de Legends.
				var ancho = typeof this.createIconGroup === 'function' ? 34.9 : 32;
				var causa = this.mListScrollContainer.find('.killed-by').last();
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
