// JS -> Squirrel connection of the debug mode (the JS does not write to the log).
this.conexion <- ::inherit("scripts/mods/msu/js_connection", {
    m = {},

    function connect()
    {
        this.m.JSHandle = ::UI.connect("BattleBrothersEsDepuracion", this);
    }

    function textoIngles( _texto )
    {
        ::logWarning("[es-depuracion] " + _texto);
    }
});
