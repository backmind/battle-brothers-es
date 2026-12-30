// The pack's line under the main menu notice (the one at the bottom right). It
// shows with any notice: the base game one (always the same, the DLCs do not
// change it) or the Legends one, which replaces it. It is added AFTER the
// notice is painted, so the order in which setMOTD gets wrapped does not
// matter: whether legends_es.js translates it before or after, the line always
// goes at the end.
//
// VERSION has to match the pack's version: test_build_dist checks it.
(function ()
{
	var VERSION = '6.0.0';
	var linea = 'Juegas con Battle Brothers en Español ' + VERSION + '. ¡Gracias por jugar en castellano!';

	var pon = function ()
	{
		var motd = $('.motd');
		if (motd.length === 0) return;
		motd.find('.es-motd').remove();
		motd.append($('<div class="es-motd"/>').css({ 'margin-top': '1.0rem' }).text(linea));
		// Legends gives the box a fixed height (12.4rem) that its welcome text
		// already fills: the line was left outside. As the box is anchored at the
		// bottom, it grows upwards.
		motd.closest('.motd-container').css({ 'height': 'auto' });
	};

	if (typeof MainMenuScreen !== 'undefined' && typeof MainMenuScreen.prototype.setMOTD === 'function')
	{
		var setMOTD = MainMenuScreen.prototype.setMOTD;
		MainMenuScreen.prototype.setMOTD = function (_data)
		{
			var ret = setMOTD.apply(this, arguments);
			try { pon(); } catch (e) {}
			return ret;
		};
	}

	// The notice is already painted when the game loads this file. With Legends,
	// legends_es.js repaints it translated when it loads (and takes the line away
	// with it): that is why this function is left within reach, so that
	// legends_es.js calls it after repainting. The line is also put back a moment
	// later, whether that file loads before or after this one.
	window.BattleBrothersEsPortada = pon;
	try { pon(); } catch (e) {}
	setTimeout(function () { try { pon(); } catch (e) {} }, 500);
})();
