if (!("Rosetta" in getroottable())) return;
if (::Hooks.SQClass.ModVersion(::Rosetta.Version) < ::Hooks.SQClass.ModVersion("0.5.0")) return;

local rosetta = {
    mod = {id = "mod_upd", version = "0.1.2"}
    author = "..."
    lang = "es"
}
local pairs = [
    // FILE: scripts\!mods_preload\upd_aa.nut
    // context: ::UPD.Name
    // en = "Unified Perk Descriptions (UPD)"  // nombre del mod, no se traduce
    // FILE: upd\config.nut
    // context: ::UPD.buildDescription
    // en = "• <desc>\n"  // código (viñeta)
    // context: ::UPD.Strings.HeaderString
    {
        en = "Requires"
        es = "Requiere"
    }
    // context: ::UPD.Strings.HeaderString
    {
        en = "Passive"
        es = "Pasiva"
    }
    // context: ::UPD.Strings.HeaderString
    {
        en = "Active"
        es = "Activa"
    }
    // context: ::UPD.Strings.HeaderString
    {
        en = "One-Time Effect"
        es = "Efecto único"
    }
    // context: ::UPD.Strings.getHeader.::MSU.Text.color().format()
    // en = "<::MSU.Text.color(this.getHeaderColor(_headerType), [u]this.getHeaderString(_headerType):[/u])>"  // código
    // context: ::UPD.Strings.getHeader.::MSU.Text.color().format()
    // en = "<::MSU.Text.color(this.getHeaderColor(_headerType), [u]this.getHeaderString(_headerType):  + _heading[/u])>"  // código
    // FILE: upd\testing.nut
    // en = "Colossus"
    // en base_es
    // context: ::UPD.setPerkDescription().::UPD.getDescription().Fluff
    // en = "test fluff"  // testing.nut, que UPD no carga
    // context: ::UPD.setPerkDescription().::UPD.getDescription().Requirement
    // en = "test requirement"  // testing.nut, que UPD no carga
    // context: ::UPD.setPerkDescription().::UPD.getDescription().Effects.Description
    // en = "Does something"  // testing.nut, que UPD no carga
    // context: ::UPD.setPerkDescription().::UPD.getDescription().Effects.Description
    // en = "Does something 2"  // testing.nut, que UPD no carga
    // context: ::UPD.setPerkDescription().::UPD.getDescription().Effects.Description
    // en = "Does something 3"  // testing.nut, que UPD no carga
    // context: ::UPD.setPerkDescription().::UPD.getDescription().Effects.Description
    // en = "Does something 4"  // testing.nut, que UPD no carga
    // context: ::UPD.setPerkDescription().::UPD.getDescription().Effects.Description
    // en = "One Time effect 1"  // testing.nut, que UPD no carga
    // context: ::UPD.setPerkDescription().::UPD.getDescription().Effects.Description
    // en = "One Time effect 2"  // testing.nut, que UPD no carga
    // context: ::UPD.setPerkDescription().::UPD.getDescription().Footer
    // en = "test footer"  // testing.nut, que UPD no carga
    // FILE: upd\vanilla_perk_descriptions.nut
    // en = "Relentless"
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Don't slow down!"
        es = "¡No aflojes!"
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "Initiative is reduced only by [color=" + ::Const.UI.Color.NegativeValue + "]50%[/color] of your accumulated Fatigue, instead of all of it.",
        mode = "pattern"
        en = "Initiative is reduced only by [color=<c1:str>]50%[/color] of your accumulated Fatigue, instead of all of it."
        es = "La Iniciativa solo se reduce en un [color=<c1>]50%[/color] de tu Fatiga acumulada, en lugar de en toda ella."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Using the 'Wait' command will no longer give you a penalty to Initiative in the next round."
        es = "Usar la orden «Esperar» ya no te penaliza la Iniciativa en la ronda siguiente."
    }
    // en = "Rotation"
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Allows to switch places with an adjacent allied character while ignoring Zone of Control."
        es = "Permite intercambiar el sitio con un personaje aliado adyacente ignorando la Zona de Control."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Does not work if either character is stunned, rooted or otherwise disabled."
        es = "No funciona si alguno de los dos personajes está aturdido, inmovilizado o incapacitado de otro modo."
    }
    // en = "Footwork"
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Allows to leave a Zone of Control without triggering free attacks."
        es = "Permite abandonar una Zona de Control sin provocar ataques de oportunidad."
    }
    // en = "Indomitable"
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "Grants a [color=" + ::Const.UI.Color.PositiveValue + "]50%[/color] damage reduction and immunity to being stunned, knocked back or grabbed for one turn."
        mode = "pattern"
        en = "Grants a [color=<c1:str>]50%[/color] damage reduction and immunity to being stunned, knocked back or grabbed for one turn."
        es = "Otorga una reducción de daño del [color=<c1>]50%[/color] e inmunidad a ser aturdido, empujado o agarrado durante un turno."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Rally fleeing allies, and raise morale of all nearby allies to a steady level."
        es = "Reúne a los aliados que huyen y eleva la moral de todos los aliados cercanos hasta un nivel estable."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "The higher the Resolve of the character using the skill, the higher the chance to succeed."
        es = "Cuanto mayor sea la Resolución del personaje que usa la habilidad, mayor será la probabilidad de éxito."
    }
    // en = "Adrenaline"
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Feel the adrenaline rushing through your veins!"
        es = "¡Siente la adrenalina corriendo por tus venas!"
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Puts you first in the turn order for the next round, to have another turn before your enemies do."
        es = "Te pone el primero en el orden de turnos de la siguiente ronda, para volver a actuar antes que tus enemigos."
    }
    // en = "Fearsome"
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Make them scatter and flee!"
        es = "¡Haz que se dispersen y huyan!"
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Any attack that inflicts at least 1 point of damage to hitpoints triggers a morale check for the opponent with an additional penalty."
        es = "Cualquier ataque que cause al menos 1 punto de daño a los puntos de vida provoca una prueba de moral en el oponente con una penalización adicional."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "This penalty is [color=" + ::Const.UI.Color.NegativeValue + "]20%[/color] of (Resolve - 10)",
        mode = "pattern"
        en = "This penalty is [color=<c1:str>]20%[/color] of (Resolve - 10)"
        es = "Esta penalización es el [color=<c1>]20%[/color] de (Resolución - 10)"
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "The penalty can not be greater than 20."
        es = "La penalización no puede ser mayor que 20."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Go for the head!"
        es = "¡Apunta a la cabeza!"
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Hitting the head of a target will give you a guaranteed hit to the head also with your next hit."
        es = "Golpear a un objetivo en la cabeza te garantiza que tu siguiente golpe también le dé en la cabeza."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Connecting with your hit will reset the effect."
        es = "Acertar ese golpe reinicia el efecto."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "A miss does not reset the effect."
        es = "Fallar no reinicia el efecto."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Adapt to your opponent's moves!"
        es = "¡Adáptate a los movimientos de tu oponente!"
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "Gain an additional stacking [color=" + ::Const.UI.Color.PositiveValue + "]+10%[/color] chance to hit with each attack that misses an opponent.",
        mode = "pattern"
        en = "Gain an additional stacking [color=<c1:str>]+10%[/color] chance to hit with each attack that misses an opponent."
        es = "Ganas un [color=<c1>]+10%[/color] adicional y acumulable de probabilidad de acertar con cada ataque que falla a un oponente."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Bonus is reset upon landing a hit."
        es = "La bonificación se reinicia al acertar un golpe."
    }
    // en = "Inflict additional <v:val_tag> damage against targets that have sustained any injury effects, like a broken arm."
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Hits to the head no longer cause critical damage to this character."
        es = "Los golpes en la cabeza ya no causan daño crítico a este personaje."
    }
    // en = "Anticipation"
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "When being attacked with ranged weapons, gain [color=" + ::Const.UI.Color.PositiveValue + "]1 + 10% of your base Ranged Defense[/color] as additional Ranged Defense per tile that the attacker is away.",
        mode = "pattern"
        en = "When being attacked with ranged weapons, gain [color=<c1:str>]1 + 10% of your base Ranged Defense[/color] as additional Ranged Defense per tile that the attacker is away."
        es = "Cuando te atacan con armas a distancia, ganas [color=<c1>]1 + el 10% de tu Defensa a distancia base[/color] como Defensa a distancia adicional por cada casilla de distancia a la que esté el atacante."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "This bonus is always at least [color=" + ::Const.UI.Color.PositiveValue + "]+10[/color] to Ranged Defense."
        mode = "pattern"
        en = "This bonus is always at least [color=<c1:str>]+10[/color] to Ranged Defense."
        es = "Esta bonificación es siempre de al menos [color=<c1>]+10[/color] a la Defensa a distancia."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Keep it together!"
        es = "¡Mantén la compostura!"
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "Any negative status effect with a finite duration (e.g. Bleeding, Charmed) has its duration reduced to [color=" + ::Const.UI.Color.NegativeValue + "]1[/color] turn.",
        mode = "pattern"
        en = "Any negative status effect with a finite duration (e.g. Bleeding, Charmed) has its duration reduced to [color=<c1:str>]1[/color] turn."
        es = "Cualquier efecto de estado negativo de duración limitada (p. ej., Sangrando, Encantado) reduce su duración a [color=<c1>]1[/color] turno."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Status effects that have their effects grow weaker over several turns (e.g. Goblin Poison) are at their weakest state from the start."
        es = "Los efectos de estado que se debilitan a lo largo de varios turnos (p. ej., Veneno Goblin) están en su estado más débil desde el principio."
    }
    // en = "Dodge"
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Too fast for you!"
        es = "¡Demasiado rápido para ti!"
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "Gain [color=" + ::Const.UI.Color.PositiveValue + "]15%[/color] of the character\'s current Initiative as a bonus to Melee and Ranged Defense."
        mode = "pattern"
        en = "Gain [color=<c1:str>]15%[/color] of the character's current Initiative as a bonus to Melee and Ranged Defense."
        es = "Ganas el [color=<c1>]15%[/color] de la Iniciativa actual del personaje como bonificación a la Defensa cuerpo a cuerpo y a distancia."
    }
    // en = "Nimble"
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Specialize in light armor! By nimbly dodging or deflecting blows, convert any hits to glancing hits."
        es = "¡Especialízate en armaduras ligeras! Esquivando o desviando los golpes con agilidad, convierte cualquier impacto en un golpe de refilón."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "Hitpoint damage taken is reduced by up to [color=" + ::Const.UI.Color.PositiveValue + "]60%[/color]",
        mode = "pattern"
        en = "Hitpoint damage taken is reduced by up to [color=<c1:str>]60%[/color]"
        es = "El daño recibido a los puntos de vida se reduce hasta un [color=<c1>]60%[/color]"
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "This bonus is lowered exponentially by the total penalty to Maximum Fatigue from body and head armor above [color=" + ::Const.UI.Color.PositiveValue + "]15[/color].",
        mode = "pattern"
        en = "This bonus is lowered exponentially by the total penalty to Maximum Fatigue from body and head armor above [color=<c1:str>]15[/color]."
        es = "Esta bonificación disminuye de forma exponencial según la penalización total a la Fatiga máxima de la armadura corporal y de cabeza por encima de [color=<c1>]15[/color]."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Brawny does not affect this perk."
        es = "Fornido no afecta a esta ventaja."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Does not affect damage from mental attacks or status effects."
        es = "No afecta al daño de los ataques mentales ni de los efectos de estado."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Specialize in heavy armor!"
        es = "¡Especialízate en armaduras pesadas!"
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "Armor damage taken is reduced by a percentage equal to [color=" + ::Const.UI.Color.PositiveValue + "]5%[/color] of the current total armor value of both body and head armor.",
        mode = "pattern"
        en = "Armor damage taken is reduced by a percentage equal to [color=<c1:str>]5%[/color] of the current total armor value of both body and head armor."
        es = "El daño a la armadura recibido se reduce en un porcentaje igual al [color=<c1>]5%[/color] del valor actual total de la armadura corporal y de cabeza."
    }
    // en = "Duelist"
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Become one with your weapon and go for the weak spots!"
        es = "¡Hazte uno con tu arma y busca los puntos débiles!"
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Requirement
    {
        en = "One-Handed Weapon, Unarmed"
        es = "Arma a una mano, desarmado"
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "With the offhand free or carrying a throwable tool (e.g. throwing net), an additional [color=" + ::Const.UI.Color.PositiveValue + "]+25%[/color] of any damage ignores armor."
        mode = "pattern"
        en = "With the offhand free or carrying a throwable tool (e.g. throwing net), an additional [color=<c1:str>]+25%[/color] of any damage ignores armor."
        es = "Con la mano secundaria libre o llevando una herramienta arrojadiza (p. ej., una red), un [color=<c1>]+25%[/color] adicional de cualquier daño ignora la armadura."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Cripple your enemies!"
        es = "¡Lisia a tus enemigos!"
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "Lowers the threshold to inflict injuries by [color=" + ::Const.UI.Color.NegativeValue + "]33%[/color] for both melee and ranged attacks."
        mode = "pattern"
        en = "Lowers the threshold to inflict injuries by [color=<c1:str>]33%[/color] for both melee and ranged attacks."
        es = "Reduce un [color=<c1>]33%[/color] el umbral para causar lesiones, tanto en ataques cuerpo a cuerpo como a distancia."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Looking for this?"
        es = "¿Buscabas esto?"
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Swapping any item in battle except for shields becomes a free action with no Action Point cost once every turn."
        es = "Una vez por turno, cambiar cualquier objeto en combate, salvo los escudos, pasa a ser una acción gratuita sin coste de Puntos de acción."
    }
    // en = "Bullseye"
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Nailed it!"
        es = "¡En el blanco!"
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "The penalty to hitchance when shooting at a target you have no clear line of fire to is reduced from [color=" + ::Const.UI.Color.NegativeValue + "]75%[/color] to [color=" + ::Const.UI.Color.NegativeValue + "]50%[/color] for ranged weapons."
        mode = "pattern"
        en = "The penalty to hitchance when shooting at a target you have no clear line of fire to is reduced from [color=<c1:str>]75%[/color] to [color=<c2:str>]50%[/color] for ranged weapons."
        es = "La penalización a la probabilidad de acertar al disparar a un objetivo sin línea de tiro despejada se reduce del [color=<c1>]75%[/color] al [color=<c2>]50%[/color] con armas a distancia."
    }
    // en = "Berserk"
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "RAAARGH!"
        es = "¡RAAARGH!"
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "Once per turn, upon killing an enemy, [color=" + ::Const.UI.Color.PositiveValue + "]4[/color] Action Points are immediately regained.",
        mode = "pattern"
        en = "Once per turn, upon killing an enemy, [color=<c1:str>]4[/color] Action Points are immediately regained."
        es = "Una vez por turno, al matar a un enemigo, recuperas de inmediato [color=<c1>]4[/color] Puntos de acción."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Characters can not regain more than their maximum Action Points and no more than 4 for a single attack."
        es = "Un personaje no puede recuperar más de su máximo de Puntos de acción ni más de 4 por un solo ataque."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Go into a killing frenzy!"
        es = "¡Entra en un frenesí asesino!"
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "A kill increases all damage by [color=" + ::Const.UI.Color.PositiveValue + "]25%[/color] for 2 turns.",
        mode = "pattern"
        en = "A kill increases all damage by [color=<c1:str>]25%[/color] for 2 turns."
        es = "Cada muerte aumenta todo el daño un [color=<c1>]25%[/color] durante 2 turnos."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Does not stack, but another kill will reset the timer."
        es = "No se acumula, pero otra muerte reinicia la cuenta."
    }
    // en = "Brawny"
    // en base_es
    // en = "The fatigue and initiative penalty from wearing armor and helmet is reduced by <v:val_tag>."
    // en base_es
    // en = "Taunt"
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Makes the targeted opponent take offensive actions instead of defensive ones, and attack the taunting character over another, potentially more vulnerable one."
        es = "Hace que el oponente elegido tome acciones ofensivas en lugar de defensivas y ataque al personaje que lo provoca en vez de a otro, quizá más vulnerable."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Bring it on!"
        es = "¡Venga, adelante!"
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "Hitpoints are increased by [color=" + ::Const.UI.Color.PositiveValue + "]25%[/color], which also reduces the chance to sustain debilitating injuries when being hit."
        mode = "pattern"
        en = "Hitpoints are increased by [color=<c1:str>]25%[/color], which also reduces the chance to sustain debilitating injuries when being hit."
        es = "Los Puntos de vida aumentan un [color=<c1>]25%[/color], lo que también reduce la probabilidad de sufrir lesiones debilitantes al ser golpeado."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Learn to better deflect hits to the side instead of blocking them head on."
        es = "Aprende a desviar mejor los golpes hacia un lado en lugar de bloquearlos de frente."
    }
    // en = "Shield"
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "The shield defense bonus is increased by [color=" + ::Const.UI.Color.PositiveValue + "]25%[/color]. This also applies to the additional defense bonus of the Shieldwall skill.",
        mode = "pattern"
        en = "The shield defense bonus is increased by [color=<c1:str>]25%[/color]. This also applies to the additional defense bonus of the Shieldwall skill."
        es = "La bonificación de defensa del escudo aumenta un [color=<c1>]25%[/color]. También se aplica a la bonificación de defensa adicional de la habilidad Muro de escudos."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "Shield damage received is reduced by [color=" + ::Const.UI.Color.NegativeValue + "]50%[/color] to a minimum of 1.",
        mode = "pattern"
        en = "Shield damage received is reduced by [color=<c1:str>]50%[/color] to a minimum of 1."
        es = "El daño recibido por el escudo se reduce un [color=<c1>]50%[/color], hasta un mínimo de 1."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "The \'Knock Back\' skill gains [color=" + ::Const.UI.Color.PositiveValue + "]+15%[/color] chance to hit."
        mode = "pattern"
        en = "The 'Knock Back' skill gains [color=<c1:str>]+15%[/color] chance to hit."
        es = "La habilidad «Golpe de escudo» gana un [color=<c1>]+15%[/color] de probabilidad de acertar."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Once per battle, upon receiving a killing blow, survive instead with a few hitpoints left and have all damage over time effects (e.g. bleeding, poisoned) cured."
        es = "Una vez por combate, al recibir un golpe mortal, sobrevives con unos pocos puntos de vida y se curan todos los efectos de daño continuo (p. ej., sangrado, envenenamiento)."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "When this effect triggeres, gain increased stats until your next turn"
        es = "Cuando se activa este efecto, tus atributos aumentan hasta tu siguiente turno"
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Unlock two extra bag slots to carry all your favorite things."
        es = "Desbloquea dos huecos de bolsa más para llevar todas tus cosas favoritas."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Items placed in bags no longer give a penalty to Maximum Fatigue, except for two-handed weapons."
        es = "Los objetos guardados en las bolsas ya no penalizan la Fatiga máxima, salvo las armas a dos manos."
    }
    // en = "Student"
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Everything can be learned if you put your mind to it."
        es = "Todo se puede aprender si te lo propones."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "At the eleventh character level, you gain an additional perk point and this perk becomes inert."
        es = "Al llegar al undécimo nivel del personaje, ganas un punto de ventaja adicional y esta ventaja queda inactiva."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Playing the 'Manhunters' origin, your indebted get the perk point refunded at the seventh character level."
        es = "Con el origen «Cazahombres», tus endeudados recuperan el punto de ventaja al séptimo nivel del personaje."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "Gain additional [color=" + ::Const.UI.Color.PositiveValue + "]20%[/color] experience from battle."
        mode = "pattern"
        en = "Gain additional [color=<c1:str>]20%[/color] experience from battle."
        es = "Ganas un [color=<c1>]20%[/color] más de experiencia en combate."
    }
    // en = "Gifted"
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Mercenary life comes easy when you're naturally gifted."
        es = "La vida de mercenario es fácil cuando tienes un don natural."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Instantly gain a levelup to increase this character's attributes with maximum rolls, but without talents."
        es = "Ganas al instante una subida de nivel que aumenta los atributos de este personaje con tiradas máximas, pero sin talentos."
    }
    // en = "Pathfinder"
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Learn to move on difficult terrain."
        es = "Aprende a moverte por terrenos difíciles."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "Action Point costs for movement on all terrain is reduced by [color=" + ::Const.UI.Color.NegativeValue + "]-1[/color] to a minimum of 2 Action Points per tile, and Fatigue cost is reduced to half.",
        mode = "pattern"
        en = "Action Point costs for movement on all terrain is reduced by [color=<c1:str>]-1[/color] to a minimum of 2 Action Points per tile, and Fatigue cost is reduced to half."
        es = "El coste de Puntos de acción para moverse por cualquier terreno se reduce en [color=<c1>]-1[/color], hasta un mínimo de 2 Puntos de acción por casilla, y el coste de Fatiga se reduce a la mitad."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Changing height levels also has no additional Action Point cost anymore."
        es = "Cambiar de nivel de altura ya no tiene coste adicional de Puntos de acción."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "An iron will is not swayed from the true path easily."
        es = "Una voluntad de hierro no se aparta fácilmente del verdadero camino."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "Resolve is increased by [color=" + ::Const.UI.Color.PositiveValue + "]25%[/color]."
        mode = "pattern"
        en = "Resolve is increased by [color=<c1:str>]25%[/color]."
        es = "La Resolución aumenta un [color=<c1>]25%[/color]."
    }
    // en = "Underdog"
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "I'm used to it."
        es = "Ya estoy acostumbrado."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "The defense malus due to being surrounded by opponents no longer applies to this character."
        es = "La penalización de defensa por estar rodeado de oponentes ya no se aplica a este personaje."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "If an attacker has the Backstabber perk, the effect of that perk is negated, and the normal defense malus due to being surrounded is applied instead."
        es = "Si un atacante tiene la ventaja Oportunista, su efecto se anula y en su lugar se aplica la penalización de defensa normal por estar rodeado."
    }
    // en = "Recover"
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "Allows for resting a turn in order to reduce accumulated Fatigue by [color=" + ::Const.UI.Color.NegativeValue + "]50%[/color]."
        mode = "pattern"
        en = "Allows for resting a turn in order to reduce accumulated Fatigue by [color=<c1:str>]50%[/color]."
        es = "Permite descansar un turno para reducir la Fatiga acumulada un [color=<c1>]50%[/color]."
    }
    // en = "Backstabber"
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Honor doesn't win you fights, stabbing the enemy where it hurts does."
        es = "El honor no gana combates; apuñalar al enemigo donde duele, sí."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "The bonus to hitchance in melee is doubled to [color=" + ::Const.UI.Color.PositiveValue + "]+10%[/color] for each ally surrounding and distracting your target."
        mode = "pattern"
        en = "The bonus to hitchance in melee is doubled to [color=<c1:str>]+10%[/color] for each ally surrounding and distracting your target."
        es = "La bonificación a la probabilidad de acertar cuerpo a cuerpo se duplica hasta un [color=<c1>]+10%[/color] por cada aliado que rodee y distraiga a tu objetivo."
    }
    // en = "I work best alone."
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "With no ally within 3 tiles of distance, gain a [color=" + ::Const.UI.Color.PositiveValue + "]15%[/color] bonus to Melee Skill, Ranged Skill, Melee Defense, Ranged Defense, and Resolve."
        mode = "pattern"
        en = "With no ally within 3 tiles of distance, gain a [color=<c1:str>]15%[/color] bonus to Melee Skill, Ranged Skill, Melee Defense, Ranged Defense, and Resolve."
        es = "Sin ningún aliado a 3 casillas o menos, ganas una bonificación del [color=<c1>]15%[/color] a la Habilidad cuerpo a cuerpo, la Habilidad a distancia, la Defensa cuerpo a cuerpo, la Defensa a distancia y la Resolución."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Learn to use the superior reach of large weapons to keep the enemy from getting close enough to land a good hit."
        es = "Aprende a usar el mayor alcance de las armas grandes para impedir que el enemigo se acerque lo bastante como para asestar un buen golpe."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Requirement
    {
        en = "Two-Handed Melee Weapon"
        es = "Arma cuerpo a cuerpo a dos manos"
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "Each hit with a two-handed melee weapon adds a stack of Reach Advantage that increases your Melee Defense by [color=" + ::Const.UI.Color.PositiveValue + "]+5[/color], up to a maximum of 5 stacks, until this character\'s next turn.",
        mode = "pattern"
        en = "Each hit with a two-handed melee weapon adds a stack of Reach Advantage that increases your Melee Defense by [color=<c1:str>]+5[/color], up to a maximum of 5 stacks, until this character's next turn."
        es = "Cada golpe con un arma cuerpo a cuerpo a dos manos añade una acumulación de Ventaja del alcance que aumenta tu Defensa cuerpo a cuerpo en [color=<c1>]+5[/color], hasta un máximo de 5 acumulaciones, hasta el siguiente turno de este personaje."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "A single attack hitting multiple targets can add several stacks at once."
        es = "Un solo ataque que alcance a varios objetivos puede añadir varias acumulaciones a la vez."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "If you put away your weapon, you lose all stacks."
        es = "Si guardas el arma, pierdes todas las acumulaciones."
    }
    // en = "Overwhelm"
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Learn to take advantage of your high Initiative and prevent the enemy from attacking effectively by overwhelming them with your attacks!"
        es = "¡Aprende a aprovechar tu alta Iniciativa e impide que el enemigo ataque con eficacia abrumándolo con tus ataques!"
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "With every attack, hit or miss, against an opponent that acts after you in the current round, inflict the 'Overwhelmed' status."
        es = "Con cada ataque, acierte o falle, contra un oponente que actúe después de ti en la ronda actual, le infliges el estado «Abrumado»."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "The \'Overwhelmed\' effect lowers both Melee Skill and Ranged Skill by [color=" + ::Const.UI.Color.NegativeValue + "]10%[/color] for one turn.",
        mode = "pattern"
        en = "The 'Overwhelmed' effect lowers both Melee Skill and Ranged Skill by [color=<c1:str>]10%[/color] for one turn."
        es = "El efecto «Abrumado» reduce la Habilidad cuerpo a cuerpo y la Habilidad a distancia un [color=<c1>]10%[/color] durante un turno."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "The effect stacks with each attack, and can be applied to multiple targets at once with a single attack."
        es = "El efecto se acumula con cada ataque y puede aplicarse a varios objetivos a la vez con un solo ataque."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Master the art of archery and pelting your opponents with arrows from afar."
        es = "Domina el arte del tiro con arco y acribilla a flechazos a tus oponentes desde lejos."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Requirement
    {
        en = "Bow"
        es = "Arco"
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "Skills build up [color=" + ::Const.UI.Color.NegativeValue + "]25%[/color] less Fatigue.",
        mode = "pattern"
        en = "Skills build up [color=<c1:str>]25%[/color] less Fatigue."
        es = "Las habilidades acumulan un [color=<c1>]25%[/color] menos de Fatiga."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "View range is increased by [color=" + ::Const.UI.Color.PositiveValue + "]+1[/color].",
        mode = "pattern"
        en = "View range is increased by [color=<c1:str>]+1[/color]."
        es = "El alcance de visión aumenta en [color=<c1>]+1[/color]."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "Maximum firing range with bows is increased by [color=" + ::Const.UI.Color.PositiveValue + "]+1[/color]."
        mode = "pattern"
        en = "Maximum firing range with bows is increased by [color=<c1:str>]+1[/color]."
        es = "El alcance máximo de disparo con arcos aumenta en [color=<c1>]+1[/color]."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Master crossbows and firearms, and learn where to aim best."
        es = "Domina las ballestas y las armas de fuego y aprende dónde apuntar mejor."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Requirement
    {
        en = "Crossbow, Firearm"
        es = "Ballesta, arma de fuego"
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "An additional [color=" + ::Const.UI.Color.PositiveValue + "]20%[/color] of damage inflicted with crossbows ignores armor.",
        mode = "pattern"
        en = "An additional [color=<c1:str>]20%[/color] of damage inflicted with crossbows ignores armor."
        es = "Un [color=<c1>]20%[/color] adicional del daño causado con ballestas ignora la armadura."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "Handgonnes now require [color=" + ::Const.UI.Color.NegativeValue + "]6[/color] Action Points to reload and can be fired every turn instead of every other turn."
        mode = "pattern"
        en = "Handgonnes now require [color=<c1:str>]6[/color] Action Points to reload and can be fired every turn instead of every other turn."
        es = "Los cañones de mano ahora necesitan [color=<c1>]6[/color] Puntos de acción para recargarse y se pueden disparar cada turno en lugar de en turnos alternos."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Master throwing weapons to wound or kill the enemy before they even get close."
        es = "Domina las armas arrojadizas para herir o matar al enemigo antes incluso de que se acerque."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Requirement
    {
        en = "Throwing Weapon"
        es = "Arma arrojadiza"
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "Damage is increased by [color=" + ::Const.UI.Color.PositiveValue + "]30%[/color] when attacking at 2 tiles of distance.",
        mode = "pattern"
        en = "Damage is increased by [color=<c1:str>]30%[/color] when attacking at 2 tiles of distance."
        es = "El daño aumenta un [color=<c1>]30%[/color] al atacar a 2 casillas de distancia."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "Damage is increased by [color=" + ::Const.UI.Color.PositiveValue + "]20%[/color] when attacking at 3 tiles of distance."
        mode = "pattern"
        en = "Damage is increased by [color=<c1:str>]20%[/color] when attacking at 3 tiles of distance."
        es = "El daño aumenta un [color=<c1>]20%[/color] al atacar a 3 casillas de distancia."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Master combat with axes and destroying shields."
        es = "Domina el combate con hachas y la destrucción de escudos."
    }
    // en = "Axe"
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "Split Shield damage to shields is increased by [color=" + ::Const.UI.Color.PositiveValue + "]50%[/color] when used with axes.",
        mode = "pattern"
        en = "Split Shield damage to shields is increased by [color=<c1:str>]50%[/color] when used with axes."
        es = "El daño de Romper escudo a los escudos aumenta un [color=<c1>]50%[/color] cuando se usa con hachas."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "Round Swing gains [color=" + ::Const.UI.Color.PositiveValue + "]+5%[/color] chance to hit.",
        mode = "pattern"
        en = "Round Swing gains [color=<c1:str>]+5%[/color] chance to hit."
        es = "Golpe circular gana un [color=<c1>]+5%[/color] de probabilidad de acertar."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "The Longaxe no longer has a penalty for attacking targets directly adjacent."
        es = "La Hachalarga ya no tiene penalización al atacar a objetivos directamente adyacentes."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Master cleavers to inflict gruesome wounds."
        es = "Domina las cuchillas para causar heridas atroces."
    }
    // en = "Cleaver"
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "Bleeding damage inflicted by cleavers and whips is doubled to [color=" + ::Const.UI.Color.PositiveValue + "]10[/color] and [color=" + ::Const.UI.Color.PositiveValue + "]20[/color] per turn, respectively.",
        mode = "pattern"
        en = "Bleeding damage inflicted by cleavers and whips is doubled to [color=<c1:str>]10[/color] and [color=<c2:str>]20[/color] per turn, respectively."
        es = "El daño por sangrado que causan las cuchillas y los látigos se duplica hasta [color=<c1>]10[/color] y [color=<c2>]20[/color] por turno, respectivamente."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Disarm only has half the penalty to hit."
        es = "Desarmar solo tiene la mitad de penalización a la probabilidad de acertar."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Master swift and deadly daggers."
        es = "Domina las dagas, rápidas y letales."
    }
    // en = "Dagger"
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Stab, Puncture and Deathblow have a reduced Action Point cost to allow for an additional attack each turn."
        es = "Puñalada, Punción y Golpe mortal tienen un coste de Puntos de acción reducido que permite un ataque adicional cada turno."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Master the art of swordfighting and using your opponent's mistakes to your advantage."
        es = "Domina el arte de la esgrima y aprovecha en tu favor los errores de tu oponente."
    }
    // en = "Sword"
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Riposte no longer has a penalty to hitchance."
        es = "Contraataque ya no tiene penalización a la probabilidad de acertar."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "Gash has a [color=" + ::Const.UI.Color.NegativeValue + "]50%[/color] lower threshold to inflict injuries.",
        mode = "pattern"
        en = "Gash has a [color=<c1:str>]50%[/color] lower threshold to inflict injuries."
        es = "Tajo debilitante tiene un umbral para causar lesiones un [color=<c1>]50%[/color] más bajo."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "Split and Swing no longer have a penalty to hitchance and gain [color=" + ::Const.UI.Color.PositiveValue + "]+5%[/color] chance to hit."
        mode = "pattern"
        en = "Split and Swing no longer have a penalty to hitchance and gain [color=<c1:str>]+5%[/color] chance to hit."
        es = "Dividir y Corte amplio ya no tienen penalización a la probabilidad de acertar y ganan un [color=<c1>]+5%[/color] de probabilidad de acertar."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Master fighting with spears and keeping the enemy at bay."
        es = "Domina el combate con lanzas y mantén a raya al enemigo."
    }
    // en = "Spear"
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Spearwall is no longer disabled once an opponent manages to overcome it."
        es = "Muro de lanzas ya no se desactiva cuando un oponente consigue superarlo."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Spearwall can now be used while adjacent to an opponent."
        es = "Muro de lanzas ahora se puede usar estando adyacente a un oponente."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "The Spetum and Warfork no longer have a penalty for attacking targets directly adjacent."
        es = "El Spetum y la Horca de guerra ya no tienen penalización al atacar a objetivos directamente adyacentes."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Master polearms and keeping the enemy at bay."
        es = "Domina las armas de asta y mantén a raya al enemigo."
    }
    // en = "Polearm"
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "Polearm skills have their Action Point cost reduced to [color=" + ::Const.UI.Color.NegativeValue + "]5[/color]",
        mode = "pattern"
        en = "Polearm skills have their Action Point cost reduced to [color=<c1:str>]5[/color]"
        es = "Las habilidades de armas de asta reducen su coste de Puntos de acción a [color=<c1>]5[/color]"
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Polearms no longer have a penalty for attacking targets directly adjacent."
        es = "Las armas de asta ya no sufren penalización al atacar a objetivos directamente adyacentes."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Master hammers and fighting against heavily armored opponents."
        es = "Domina los martillos y el combate contra oponentes con armadura pesada."
    }
    // en = "Hammer"
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "Destroy Armor and Demolish Armor inflict [color=" + ::Const.UI.Color.PositiveValue + "]33%[/color] more damage against armor.",
        mode = "pattern"
        en = "Destroy Armor and Demolish Armor inflict [color=<c1:str>]33%[/color] more damage against armor."
        es = "Destruir armadura y Demoler armadura causan un [color=<c1>]33%[/color] más de daño a la armadura."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "Shatter gains [color=" + ::Const.UI.Color.PositiveValue + "]+5%[/color] chance to hit.",
        mode = "pattern"
        en = "Shatter gains [color=<c1:str>]+5%[/color] chance to hit."
        es = "Destrozar gana un [color=<c1>]+5%[/color] de probabilidad de acertar."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "The Polehammer no longer has a penalty for attacking targets directly adjacent."
        es = "El Martillo enastado ya no tiene penalización al atacar a objetivos directamente adyacentes."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Master maces to beat your opponents into submission, armored or not."
        es = "Domina las mazas para someter a golpes a tus oponentes, lleven armadura o no."
    }
    // en = "Mace"
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "Knock Out, Knock Over and Strike Down have a [color=" + ::Const.UI.Color.PositiveValue + "]100%[/color] chance to stun the target if not immune.",
        mode = "pattern"
        en = "Knock Out, Knock Over and Strike Down have a [color=<c1:str>]100%[/color] chance to stun the target if not immune."
        es = "Aturdir, Derribar y Demoler tienen un [color=<c1>]100%[/color] de probabilidad de aturdir al objetivo si no es inmune."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "The Polemace no longer has a penalty for attacking targets directly adjacent."
        es = "La maza enastada ya no sufre penalización al atacar a objetivos directamente adyacentes."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Master flails and circumvent your opponent's shield."
        es = "Domina los mayales y esquiva el escudo de tu oponente."
    }
    // en = "Flail"
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Lash and Hail ignore the defense bonus of shields."
        es = "Hostigar y Granizo ignoran la bonificación de defensa de los escudos."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "Pound ignores an additional [color=" + ::Const.UI.Color.PositiveValue + "]+10%[/color] of armor on head hits.",
        mode = "pattern"
        en = "Pound ignores an additional [color=<c1:str>]+10%[/color] of armor on head hits."
        es = "Machacar ignora un [color=<c1>]+10%[/color] adicional de armadura en los golpes a la cabeza."
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "Thresh gains [color=" + ::Const.UI.Color.PositiveValue + "]+5%[/color] chance to hit."
        mode = "pattern"
        en = "Thresh gains [color=<c1:str>]+5%[/color] chance to hit."
        es = "Trillar gana un [color=<c1>]+5%[/color] de probabilidad de acertar."
    }
]
::Rosetta.add(rosetta, pairs);
