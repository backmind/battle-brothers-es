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
    {
        en = "Unified Perk Descriptions (UPD)"
        es = ""
    }
    // FILE: upd\config.nut
    // context: ::UPD.buildDescription
    {
        // ret += "• " + desc + "\n";
        mode = "pattern"
        en = "• <desc>\n"
        es = ""
    }
    // context: ::UPD.Strings.HeaderString
    {
        en = "Requires"
        es = ""
    }
    // context: ::UPD.Strings.HeaderString
    {
        en = "Passive"
        es = ""
    }
    // context: ::UPD.Strings.HeaderString
    {
        en = "Active"
        es = ""
    }
    // context: ::UPD.Strings.HeaderString
    {
        en = "One-Time Effect"
        es = ""
    }
    // context: ::UPD.Strings.getHeader.::MSU.Text.color().format()
    {
        // return ::MSU.Text.color(this.getHeaderColor(_headerType), format("[u]%s:%s[/u]", this.getHeaderString(_headerType), _heading == "" ? "" : " " + _heading));
        mode = "pattern"
        en = "<::MSU.Text.color(this.getHeaderColor(_headerType), [u]this.getHeaderString(_headerType):[/u])>"
        es = ""
    }
    // context: ::UPD.Strings.getHeader.::MSU.Text.color().format()
    {
        // return ::MSU.Text.color(this.getHeaderColor(_headerType), format("[u]%s:%s[/u]", this.getHeaderString(_headerType), _heading == "" ? "" : " " + _heading));
        mode = "pattern"
        en = "<::MSU.Text.color(this.getHeaderColor(_headerType), [u]this.getHeaderString(_headerType):  + _heading[/u])>"
        es = ""
    }
    // FILE: upd\testing.nut
    // en = "Colossus"
    // en base_es
    // context: ::UPD.setPerkDescription().::UPD.getDescription().Fluff
    {
        en = "test fluff"
        es = ""
    }
    // context: ::UPD.setPerkDescription().::UPD.getDescription().Requirement
    {
        en = "test requirement"
        es = ""
    }
    // context: ::UPD.setPerkDescription().::UPD.getDescription().Effects.Description
    {
        en = "Does something"
        es = ""
    }
    // context: ::UPD.setPerkDescription().::UPD.getDescription().Effects.Description
    {
        en = "Does something 2"
        es = ""
    }
    // context: ::UPD.setPerkDescription().::UPD.getDescription().Effects.Description
    {
        en = "Does something 3"
        es = ""
    }
    // context: ::UPD.setPerkDescription().::UPD.getDescription().Effects.Description
    {
        en = "Does something 4"
        es = ""
    }
    // context: ::UPD.setPerkDescription().::UPD.getDescription().Effects.Description
    {
        en = "One Time effect 1"
        es = ""
    }
    // context: ::UPD.setPerkDescription().::UPD.getDescription().Effects.Description
    {
        en = "One Time effect 2"
        es = ""
    }
    // context: ::UPD.setPerkDescription().::UPD.getDescription().Footer
    {
        en = "test footer"
        es = ""
    }
    // FILE: upd\vanilla_perk_descriptions.nut
    // en = "Relentless"
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Don't slow down!"
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "Initiative is reduced only by [color=" + ::Const.UI.Color.NegativeValue + "]50%[/color] of your accumulated Fatigue, instead of all of it.",
        mode = "pattern"
        en = "Initiative is reduced only by [color=<::Const.UI.Color.NegativeValue>]50%[/color] of your accumulated Fatigue, instead of all of it."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Using the 'Wait' command will no longer give you a penalty to Initiative in the next round."
        es = ""
    }
    // en = "Rotation"
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Allows to switch places with an adjacent allied character while ignoring Zone of Control."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Does not work if either character is stunned, rooted or otherwise disabled."
        es = ""
    }
    // en = "Footwork"
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Allows to leave a Zone of Control without triggering free attacks."
        es = ""
    }
    // en = "Indomitable"
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "Grants a [color=" + ::Const.UI.Color.PositiveValue + "]50%[/color] damage reduction and immunity to being stunned, knocked back or grabbed for one turn."
        mode = "pattern"
        en = "Grants a [color=<::Const.UI.Color.PositiveValue>]50%[/color] damage reduction and immunity to being stunned, knocked back or grabbed for one turn."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Rally fleeing allies, and raise morale of all nearby allies to a steady level."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "The higher the Resolve of the character using the skill, the higher the chance to succeed."
        es = ""
    }
    // en = "Adrenaline"
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Feel the adrenaline rushing through your veins!"
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Puts you first in the turn order for the next round, to have another turn before your enemies do."
        es = ""
    }
    // en = "Fearsome"
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Make them scatter and flee!"
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Any attack that inflicts at least 1 point of damage to hitpoints triggers a morale check for the opponent with an additional penalty."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "This penalty is [color=" + ::Const.UI.Color.NegativeValue + "]20%[/color] of (Resolve - 10)",
        mode = "pattern"
        en = "This penalty is [color=<::Const.UI.Color.NegativeValue>]20%[/color] of (Resolve - 10)"
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "The penalty can not be greater than 20."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Go for the head!"
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Hitting the head of a target will give you a guaranteed hit to the head also with your next hit."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Connecting with your hit will reset the effect."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "A miss does not reset the effect."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Adapt to your opponent's moves!"
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "Gain an additional stacking [color=" + ::Const.UI.Color.PositiveValue + "]+10%[/color] chance to hit with each attack that misses an opponent.",
        mode = "pattern"
        en = "Gain an additional stacking [color=<::Const.UI.Color.PositiveValue>]+10%[/color] chance to hit with each attack that misses an opponent."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Bonus is reset upon landing a hit."
        es = ""
    }
    // en = "Inflict additional <v:val_tag> damage against targets that have sustained any injury effects, like a broken arm."
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Hits to the head no longer cause critical damage to this character."
        es = ""
    }
    // en = "Anticipation"
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "When being attacked with ranged weapons, gain [color=" + ::Const.UI.Color.PositiveValue + "]1 + 10% of your base Ranged Defense[/color] as additional Ranged Defense per tile that the attacker is away.",
        mode = "pattern"
        en = "When being attacked with ranged weapons, gain [color=<::Const.UI.Color.PositiveValue>]1 + 10% of your base Ranged Defense[/color] as additional Ranged Defense per tile that the attacker is away."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "This bonus is always at least [color=" + ::Const.UI.Color.PositiveValue + "]+10[/color] to Ranged Defense."
        mode = "pattern"
        en = "This bonus is always at least [color=<::Const.UI.Color.PositiveValue>]+10[/color] to Ranged Defense."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Keep it together!"
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "Any negative status effect with a finite duration (e.g. Bleeding, Charmed) has its duration reduced to [color=" + ::Const.UI.Color.NegativeValue + "]1[/color] turn.",
        mode = "pattern"
        en = "Any negative status effect with a finite duration (e.g. Bleeding, Charmed) has its duration reduced to [color=<::Const.UI.Color.NegativeValue>]1[/color] turn."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Status effects that have their effects grow weaker over several turns (e.g. Goblin Poison) are at their weakest state from the start."
        es = ""
    }
    // en = "Dodge"
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Too fast for you!"
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "Gain [color=" + ::Const.UI.Color.PositiveValue + "]15%[/color] of the character\'s current Initiative as a bonus to Melee and Ranged Defense."
        mode = "pattern"
        en = "Gain [color=<::Const.UI.Color.PositiveValue>]15%[/color] of the character's current Initiative as a bonus to Melee and Ranged Defense."
        es = ""
    }
    // en = "Nimble"
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Specialize in light armor! By nimbly dodging or deflecting blows, convert any hits to glancing hits."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "Hitpoint damage taken is reduced by up to [color=" + ::Const.UI.Color.PositiveValue + "]60%[/color]",
        mode = "pattern"
        en = "Hitpoint damage taken is reduced by up to [color=<::Const.UI.Color.PositiveValue>]60%[/color]"
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "This bonus is lowered exponentially by the total penalty to Maximum Fatigue from body and head armor above [color=" + ::Const.UI.Color.PositiveValue + "]15[/color].",
        mode = "pattern"
        en = "This bonus is lowered exponentially by the total penalty to Maximum Fatigue from body and head armor above [color=<::Const.UI.Color.PositiveValue>]15[/color]."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Brawny does not affect this perk."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Does not affect damage from mental attacks or status effects."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Specialize in heavy armor!"
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "Armor damage taken is reduced by a percentage equal to [color=" + ::Const.UI.Color.PositiveValue + "]5%[/color] of the current total armor value of both body and head armor.",
        mode = "pattern"
        en = "Armor damage taken is reduced by a percentage equal to [color=<::Const.UI.Color.PositiveValue>]5%[/color] of the current total armor value of both body and head armor."
        es = ""
    }
    // en = "Duelist"
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Become one with your weapon and go for the weak spots!"
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Requirement
    {
        en = "One-Handed Weapon, Unarmed"
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "With the offhand free or carrying a throwable tool (e.g. throwing net), an additional [color=" + ::Const.UI.Color.PositiveValue + "]+25%[/color] of any damage ignores armor."
        mode = "pattern"
        en = "With the offhand free or carrying a throwable tool (e.g. throwing net), an additional [color=<::Const.UI.Color.PositiveValue>]+25%[/color] of any damage ignores armor."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Cripple your enemies!"
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "Lowers the threshold to inflict injuries by [color=" + ::Const.UI.Color.NegativeValue + "]33%[/color] for both melee and ranged attacks."
        mode = "pattern"
        en = "Lowers the threshold to inflict injuries by [color=<::Const.UI.Color.NegativeValue>]33%[/color] for both melee and ranged attacks."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Looking for this?"
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Swapping any item in battle except for shields becomes a free action with no Action Point cost once every turn."
        es = ""
    }
    // en = "Bullseye"
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Nailed it!"
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "The penalty to hitchance when shooting at a target you have no clear line of fire to is reduced from [color=" + ::Const.UI.Color.NegativeValue + "]75%[/color] to [color=" + ::Const.UI.Color.NegativeValue + "]50%[/color] for ranged weapons."
        mode = "pattern"
        en = "The penalty to hitchance when shooting at a target you have no clear line of fire to is reduced from [color=<::Const.UI.Color.NegativeValue>]75%[/color] to [color=<::Const.UI.Color.NegativeValue>]50%[/color] for ranged weapons."
        es = ""
    }
    // en = "Berserk"
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "RAAARGH!"
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "Once per turn, upon killing an enemy, [color=" + ::Const.UI.Color.PositiveValue + "]4[/color] Action Points are immediately regained.",
        mode = "pattern"
        en = "Once per turn, upon killing an enemy, [color=<::Const.UI.Color.PositiveValue>]4[/color] Action Points are immediately regained."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Characters can not regain more than their maximum Action Points and no more than 4 for a single attack."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Go into a killing frenzy!"
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "A kill increases all damage by [color=" + ::Const.UI.Color.PositiveValue + "]25%[/color] for 2 turns.",
        mode = "pattern"
        en = "A kill increases all damage by [color=<::Const.UI.Color.PositiveValue>]25%[/color] for 2 turns."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Does not stack, but another kill will reset the timer."
        es = ""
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
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Bring it on!"
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "Hitpoints are increased by [color=" + ::Const.UI.Color.PositiveValue + "]25%[/color], which also reduces the chance to sustain debilitating injuries when being hit."
        mode = "pattern"
        en = "Hitpoints are increased by [color=<::Const.UI.Color.PositiveValue>]25%[/color], which also reduces the chance to sustain debilitating injuries when being hit."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Learn to better deflect hits to the side instead of blocking them head on."
        es = ""
    }
    // en = "Shield"
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "The shield defense bonus is increased by [color=" + ::Const.UI.Color.PositiveValue + "]25%[/color]. This also applies to the additional defense bonus of the Shieldwall skill.",
        mode = "pattern"
        en = "The shield defense bonus is increased by [color=<::Const.UI.Color.PositiveValue>]25%[/color]. This also applies to the additional defense bonus of the Shieldwall skill."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "Shield damage received is reduced by [color=" + ::Const.UI.Color.NegativeValue + "]50%[/color] to a minimum of 1.",
        mode = "pattern"
        en = "Shield damage received is reduced by [color=<::Const.UI.Color.NegativeValue>]50%[/color] to a minimum of 1."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "The \'Knock Back\' skill gains [color=" + ::Const.UI.Color.PositiveValue + "]+15%[/color] chance to hit."
        mode = "pattern"
        en = "The 'Knock Back' skill gains [color=<::Const.UI.Color.PositiveValue>]+15%[/color] chance to hit."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Once per battle, upon receiving a killing blow, survive instead with a few hitpoints left and have all damage over time effects (e.g. bleeding, poisoned) cured."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "When this effect triggeres, gain increased stats until your next turn"
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Unlock two extra bag slots to carry all your favorite things."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Items placed in bags no longer give a penalty to Maximum Fatigue, except for two-handed weapons."
        es = ""
    }
    // en = "Student"
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Everything can be learned if you put your mind to it."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "At the eleventh character level, you gain an additional perk point and this perk becomes inert."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Playing the 'Manhunters' origin, your indebted get the perk point refunded at the seventh character level."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "Gain additional [color=" + ::Const.UI.Color.PositiveValue + "]20%[/color] experience from battle."
        mode = "pattern"
        en = "Gain additional [color=<::Const.UI.Color.PositiveValue>]20%[/color] experience from battle."
        es = ""
    }
    // en = "Gifted"
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Mercenary life comes easy when you're naturally gifted."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Instantly gain a levelup to increase this character's attributes with maximum rolls, but without talents."
        es = ""
    }
    // en = "Pathfinder"
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Learn to move on difficult terrain."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "Action Point costs for movement on all terrain is reduced by [color=" + ::Const.UI.Color.NegativeValue + "]-1[/color] to a minimum of 2 Action Points per tile, and Fatigue cost is reduced to half.",
        mode = "pattern"
        en = "Action Point costs for movement on all terrain is reduced by [color=<::Const.UI.Color.NegativeValue>]-1[/color] to a minimum of 2 Action Points per tile, and Fatigue cost is reduced to half."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Changing height levels also has no additional Action Point cost anymore."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "An iron will is not swayed from the true path easily."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "Resolve is increased by [color=" + ::Const.UI.Color.PositiveValue + "]25%[/color]."
        mode = "pattern"
        en = "Resolve is increased by [color=<::Const.UI.Color.PositiveValue>]25%[/color]."
        es = ""
    }
    // en = "Underdog"
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "I'm used to it."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "The defense malus due to being surrounded by opponents no longer applies to this character."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "If an attacker has the Backstabber perk, the effect of that perk is negated, and the normal defense malus due to being surrounded is applied instead."
        es = ""
    }
    // en = "Recover"
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "Allows for resting a turn in order to reduce accumulated Fatigue by [color=" + ::Const.UI.Color.NegativeValue + "]50%[/color]."
        mode = "pattern"
        en = "Allows for resting a turn in order to reduce accumulated Fatigue by [color=<::Const.UI.Color.NegativeValue>]50%[/color]."
        es = ""
    }
    // en = "Backstabber"
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Honor doesn't win you fights, stabbing the enemy where it hurts does."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "The bonus to hitchance in melee is doubled to [color=" + ::Const.UI.Color.PositiveValue + "]+10%[/color] for each ally surrounding and distracting your target."
        mode = "pattern"
        en = "The bonus to hitchance in melee is doubled to [color=<::Const.UI.Color.PositiveValue>]+10%[/color] for each ally surrounding and distracting your target."
        es = ""
    }
    // en = "I work best alone."
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "With no ally within 3 tiles of distance, gain a [color=" + ::Const.UI.Color.PositiveValue + "]15%[/color] bonus to Melee Skill, Ranged Skill, Melee Defense, Ranged Defense, and Resolve."
        mode = "pattern"
        en = "With no ally within 3 tiles of distance, gain a [color=<::Const.UI.Color.PositiveValue>]15%[/color] bonus to Melee Skill, Ranged Skill, Melee Defense, Ranged Defense, and Resolve."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Learn to use the superior reach of large weapons to keep the enemy from getting close enough to land a good hit."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Requirement
    {
        en = "Two-Handed Melee Weapon"
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "Each hit with a two-handed melee weapon adds a stack of Reach Advantage that increases your Melee Defense by [color=" + ::Const.UI.Color.PositiveValue + "]+5[/color], up to a maximum of 5 stacks, until this character\'s next turn.",
        mode = "pattern"
        en = "Each hit with a two-handed melee weapon adds a stack of Reach Advantage that increases your Melee Defense by [color=<::Const.UI.Color.PositiveValue>]+5[/color], up to a maximum of 5 stacks, until this character's next turn."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "A single attack hitting multiple targets can add several stacks at once."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "If you put away your weapon, you lose all stacks."
        es = ""
    }
    // en = "Overwhelm"
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Learn to take advantage of your high Initiative and prevent the enemy from attacking effectively by overwhelming them with your attacks!"
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "With every attack, hit or miss, against an opponent that acts after you in the current round, inflict the 'Overwhelmed' status."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "The \'Overwhelmed\' effect lowers both Melee Skill and Ranged Skill by [color=" + ::Const.UI.Color.NegativeValue + "]10%[/color] for one turn.",
        mode = "pattern"
        en = "The 'Overwhelmed' effect lowers both Melee Skill and Ranged Skill by [color=<::Const.UI.Color.NegativeValue>]10%[/color] for one turn."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "The effect stacks with each attack, and can be applied to multiple targets at once with a single attack."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Master the art of archery and pelting your opponents with arrows from afar."
        es = ""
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
        en = "Skills build up [color=<::Const.UI.Color.NegativeValue>]25%[/color] less Fatigue."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "View range is increased by [color=" + ::Const.UI.Color.PositiveValue + "]+1[/color].",
        mode = "pattern"
        en = "View range is increased by [color=<::Const.UI.Color.PositiveValue>]+1[/color]."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "Maximum firing range with bows is increased by [color=" + ::Const.UI.Color.PositiveValue + "]+1[/color]."
        mode = "pattern"
        en = "Maximum firing range with bows is increased by [color=<::Const.UI.Color.PositiveValue>]+1[/color]."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Master crossbows and firearms, and learn where to aim best."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Requirement
    {
        en = "Crossbow, Firearm"
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "An additional [color=" + ::Const.UI.Color.PositiveValue + "]20%[/color] of damage inflicted with crossbows ignores armor.",
        mode = "pattern"
        en = "An additional [color=<::Const.UI.Color.PositiveValue>]20%[/color] of damage inflicted with crossbows ignores armor."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "Handgonnes now require [color=" + ::Const.UI.Color.NegativeValue + "]6[/color] Action Points to reload and can be fired every turn instead of every other turn."
        mode = "pattern"
        en = "Handgonnes now require [color=<::Const.UI.Color.NegativeValue>]6[/color] Action Points to reload and can be fired every turn instead of every other turn."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Master throwing weapons to wound or kill the enemy before they even get close."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Requirement
    {
        en = "Throwing Weapon"
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "Damage is increased by [color=" + ::Const.UI.Color.PositiveValue + "]30%[/color] when attacking at 2 tiles of distance.",
        mode = "pattern"
        en = "Damage is increased by [color=<::Const.UI.Color.PositiveValue>]30%[/color] when attacking at 2 tiles of distance."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "Damage is increased by [color=" + ::Const.UI.Color.PositiveValue + "]20%[/color] when attacking at 3 tiles of distance."
        mode = "pattern"
        en = "Damage is increased by [color=<::Const.UI.Color.PositiveValue>]20%[/color] when attacking at 3 tiles of distance."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Master combat with axes and destroying shields."
        es = ""
    }
    // en = "Axe"
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "Split Shield damage to shields is increased by [color=" + ::Const.UI.Color.PositiveValue + "]50%[/color] when used with axes.",
        mode = "pattern"
        en = "Split Shield damage to shields is increased by [color=<::Const.UI.Color.PositiveValue>]50%[/color] when used with axes."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "Round Swing gains [color=" + ::Const.UI.Color.PositiveValue + "]+5%[/color] chance to hit.",
        mode = "pattern"
        en = "Round Swing gains [color=<::Const.UI.Color.PositiveValue>]+5%[/color] chance to hit."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "The Longaxe no longer has a penalty for attacking targets directly adjacent."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Master cleavers to inflict gruesome wounds."
        es = ""
    }
    // en = "Cleaver"
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "Bleeding damage inflicted by cleavers and whips is doubled to [color=" + ::Const.UI.Color.PositiveValue + "]10[/color] and [color=" + ::Const.UI.Color.PositiveValue + "]20[/color] per turn, respectively.",
        mode = "pattern"
        en = "Bleeding damage inflicted by cleavers and whips is doubled to [color=<::Const.UI.Color.PositiveValue>]10[/color] and [color=<::Const.UI.Color.PositiveValue>]20[/color] per turn, respectively."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Disarm only has half the penalty to hit."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Master swift and deadly daggers."
        es = ""
    }
    // en = "Dagger"
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Stab, Puncture and Deathblow have a reduced Action Point cost to allow for an additional attack each turn."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Master the art of swordfighting and using your opponent's mistakes to your advantage."
        es = ""
    }
    // en = "Sword"
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Riposte no longer has a penalty to hitchance."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "Gash has a [color=" + ::Const.UI.Color.NegativeValue + "]50%[/color] lower threshold to inflict injuries.",
        mode = "pattern"
        en = "Gash has a [color=<::Const.UI.Color.NegativeValue>]50%[/color] lower threshold to inflict injuries."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "Split and Swing no longer have a penalty to hitchance and gain [color=" + ::Const.UI.Color.PositiveValue + "]+5%[/color] chance to hit."
        mode = "pattern"
        en = "Split and Swing no longer have a penalty to hitchance and gain [color=<::Const.UI.Color.PositiveValue>]+5%[/color] chance to hit."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Master fighting with spears and keeping the enemy at bay."
        es = ""
    }
    // en = "Spear"
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Spearwall is no longer disabled once an opponent manages to overcome it."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Spearwall can now be used while adjacent to an opponent."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "The Spetum and Warfork no longer have a penalty for attacking targets directly adjacent."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Master polearms and keeping the enemy at bay."
        es = ""
    }
    // en = "Polearm"
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "Polearm skills have their Action Point cost reduced to [color=" + ::Const.UI.Color.NegativeValue + "]5[/color]",
        mode = "pattern"
        en = "Polearm skills have their Action Point cost reduced to [color=<::Const.UI.Color.NegativeValue>]5[/color]"
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Polearms no longer have a penalty for attacking targets directly adjacent."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Master hammers and fighting against heavily armored opponents."
        es = ""
    }
    // en = "Hammer"
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "Destroy Armor and Demolish Armor inflict [color=" + ::Const.UI.Color.PositiveValue + "]33%[/color] more damage against armor.",
        mode = "pattern"
        en = "Destroy Armor and Demolish Armor inflict [color=<::Const.UI.Color.PositiveValue>]33%[/color] more damage against armor."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "Shatter gains [color=" + ::Const.UI.Color.PositiveValue + "]+5%[/color] chance to hit.",
        mode = "pattern"
        en = "Shatter gains [color=<::Const.UI.Color.PositiveValue>]+5%[/color] chance to hit."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "The Polehammer no longer has a penalty for attacking targets directly adjacent."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Master maces to beat your opponents into submission, armored or not."
        es = ""
    }
    // en = "Mace"
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "Knock Out, Knock Over and Strike Down have a [color=" + ::Const.UI.Color.PositiveValue + "]100%[/color] chance to stun the target if not immune.",
        mode = "pattern"
        en = "Knock Out, Knock Over and Strike Down have a [color=<::Const.UI.Color.PositiveValue>]100%[/color] chance to stun the target if not immune."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "The Polemace no longer has a penalty for attacking targets directly adjacent."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Master flails and circumvent your opponent's shield."
        es = ""
    }
    // en = "Flail"
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Lash and Hail ignore the defense bonus of shields."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "Pound ignores an additional [color=" + ::Const.UI.Color.PositiveValue + "]+10%[/color] of armor on head hits.",
        mode = "pattern"
        en = "Pound ignores an additional [color=<::Const.UI.Color.PositiveValue>]+10%[/color] of armor on head hits."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "Thresh gains [color=" + ::Const.UI.Color.PositiveValue + "]+5%[/color] chance to hit."
        mode = "pattern"
        en = "Thresh gains [color=<::Const.UI.Color.PositiveValue>]+5%[/color] chance to hit."
        es = ""
    }
]
::Rosetta.add(rosetta, pairs);
