// Rosetta files each rule under the first word of its en, once the captures are
// removed together with what is attached to them. If the capture is inside a
// tag ("[color=%positive%]+<n:int>[/color] Melee Skill"), what is left is
// "[color=", which no real text has on its own because translate() removes
// whole tags: the rule is never tried (this is the family of
// Suor/battle-brothers-rosetta#13). Here the key skips those fragments (and the
// loose "=" left by "[color=<c:str>]") and takes the next word. The preload
// includes this file before each mod corpus. The one of the base game is
// already loaded and does not change.
local R = ::Rosetta;
// Rosetta 0.7.0 replaces _iterKeys with _words, which also gives the stop words
// and the figures: they are removed here, as its _ruleKey does.
local palabras = "_iterKeys" in R ? @(_s) R._iterKeys(_s) : function (_s) {
    local ret = R._words(_s).filter(@(_, w) !(w in R.stop) && (w[0] < 0 || w[0] > ' ' && w[0] < '0' || w[0] > '9'));
    ret.push("");
    return ret;
};
R._ruleKey = function ( _pat ) {
    // The space at the end, as in Rosetta: without it, the expression runs past
    // the end of the text.
    local str = ::std.Re.replace(_pat + " ", R.patternKeyRe, function ( _prefix, _sub, _suffix ) {
        return _sub == "tag" || ::std.Str.endswith(_sub, "_tag") ? (_prefix || "") + " " + (_suffix || "") : "";
    });
    foreach (w in palabras(str))
        if (w.find("[") == null && w.find("]") == null && w.find("=") == null) return w;
};
