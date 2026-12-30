// Style adjustments for base game screens where the Spanish does not fit. They
// go here and not in the translated copy of each .js, so that those copies
// differ from the game only in their text (check_ui_drift.py). They always
// load, with or without Legends and with or without MSU. If the game renames
// something, the adjustment is not installed and the screen stays as in the
// original.
(function ()
{
	// Text width by letter types (FreeUniversal, measured with the game's
	// typeface: it is off by less than 3%), as in legends_es.js.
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

	// Mod settings tabs: they measure 17.4rem and the frame drawn in their image
	// leaves 15.5 inside. "Depuración y desarrollo" ("Debugging and development")
	// wrapped to a second line that the tab hides. The font size is lowered just
	// enough.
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

	// Popup when selling a unique item: the name has room for one line and, if it
	// breaks in two, the second one falls behind the description ("Capa Nocturna
	// de Oswall el Extraño"). With the height left free, the description moves
	// down with it. Names that fit on one line stay where they were.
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

	// Harbor: the destination name gets 81% of the row. "Navegar a Muelle de la
	// Roca" ("Sail to" plus the town name) wrapped to a second line that the row
	// hides. It goes on a single line, which fits in the full row, and the
	// longest ones get a slightly smaller font size.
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

	// Obituary: the cause of death has no width and, with a long killer name, it
	// ran over the Legends level column. It gets the width of its own column. If
	// the text does not fit, the font size goes down to 1.4rem and whatever is
	// still left over ends in an ellipsis. With Legends there are 35.9rem between
	// the two columns. In the base game it is the last column and has about 34
	// left up to the edge of the list.
	if (typeof WorldObituaryScreen !== 'undefined'
		&& typeof WorldObituaryScreen.prototype.addListEntry === 'function')
	{
		var caido = WorldObituaryScreen.prototype.addListEntry;
		WorldObituaryScreen.prototype.addListEntry = function (_data)
		{
			var ret = caido.apply(this, arguments);
			try
			{
				// createIconGroup only exists in the Legends screen.
				var ancho = typeof this.createIconGroup === 'function' ? 34.9 : 32;
				var causa = this.mListScrollContainer.find('.killed-by').last();
				// The one rem less is the margin for anchoEm.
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
