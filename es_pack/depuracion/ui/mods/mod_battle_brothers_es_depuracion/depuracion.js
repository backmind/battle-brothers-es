// Debug mode of the pack: looks through what is visible on screen for texts that
// look like English and sends them to Squirrel, which writes them to the log.
// Each text is reported only once per session.
var BattleBrothersEsDepuracion = function ()
{
	MSUBackendConnection.call(this);
	this.mVistos = {};
	this.mPendiente = null;
};
BattleBrothersEsDepuracion.prototype = Object.create(MSUBackendConnection.prototype);
BattleBrothersEsDepuracion.prototype.constructor = BattleBrothersEsDepuracion;

// Words that do not exist in Spanish (so not "a", "has", "no" or "me", which do).
// The game words are there because "Entrenado perk group" has none of the others.
BattleBrothersEsDepuracion.INGLES = /\b(the|of|and|your|you|with|for|is|are|will|this|that|from|by|to|an|be|can|not|it|its|at|or|more|each|their|they|when|which|was|were|been|into|than|only|perks?|group|damage|chance|hit|skills?|turns?|tiles?|armor|attacks?|against|costs?|builds?|used?|less|level|move|gains?|spend|mastery|effect|range)\b/gi;

BattleBrothersEsDepuracion.pareceIngles = function (_t)
{
	if (_t.length < 4) return false;
	var m = _t.match(BattleBrothersEsDepuracion.INGLES);
	if (m === null) return false;
	// With accent marks, only if there are two: "Move to Ciudad Fantasía" yes,
	// "Cielo y Tierra the X" no.
	if (/[áéíóúñ¿¡]/i.test(_t)) return m.length >= 2;
	return m.length >= 2 || (m.length === 1 && _t.split(/\s+/).length >= 3);
};

BattleBrothersEsDepuracion.prototype.onConnection = function (_handle)
{
	MSUBackendConnection.prototype.onConnection.call(this, _handle);
	// First line in the log: if it is not there, the connection never got to start.
	SQ.call(this.mSQHandle, 'textoIngles', '(modo de depuración activo)');
	var self = this;
	var programa = function ()
	{
		if (self.mPendiente !== null) return;
		self.mPendiente = setTimeout(function () { self.mPendiente = null; self.revisa(); }, 700);
	};
	if (typeof MutationObserver !== 'undefined')
		new MutationObserver(programa).observe(document.body, { childList: true, subtree: true, characterData: true });
	else
		setInterval(function () { self.revisa(); }, 3000);
	programa();
};

BattleBrothersEsDepuracion.prototype.revisa = function ()
{
	if (this.mSQHandle === null) return;
	var paseo = document.createTreeWalker(document.body, NodeFilter.SHOW_TEXT, null, false);
	var nodo;
	while ((nodo = paseo.nextNode()) !== null)
	{
		var t = nodo.nodeValue.replace(/\s+/g, ' ').trim();
		if (t in this.mVistos || !BattleBrothersEsDepuracion.pareceIngles(t)) continue;
		var padre = nodo.parentNode;
		if (padre === null || padre.offsetParent === null) continue;  // hidden
		this.mVistos[t] = true;
		SQ.call(this.mSQHandle, 'textoIngles', t);
	}
};

registerScreen("BattleBrothersEsDepuracion", new BattleBrothersEsDepuracion());
