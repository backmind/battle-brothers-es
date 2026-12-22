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
})();
