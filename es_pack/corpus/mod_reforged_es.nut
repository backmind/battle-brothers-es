if (!("Rosetta" in getroottable())) return;
if (::Hooks.SQClass.ModVersion(::Rosetta.Version) < ::Hooks.SQClass.ModVersion("0.5.0")) return;

local rosetta = {
    mod = {id = "mod_reforged", version = "0.9.3"}
    author = "..."
    lang = "es"
}
local pairs = [
    // FILE: mod_reforged\actor_tooltip_functions.nut
    // context: ::Reforged.TacticalTooltip.getTooltipAttributesSmall.formatString.format()
    {
        // return format("<span class='rf_tacticalTooltipAttributeEntry'><img src='coui://%s'/> <span class='rf_tacticalTooltipAttributeValue'>%i</span><span class='rf_tacticalTooltipAttributeDelta'>%s</span></span>", _img, _attributeCurrent, attributeDeltaText);
        mode = "pattern"
        en = "<span class='rf_tacticalTooltipAttributeEntry'><img src='coui://<_img>'/> <span class='rf_tacticalTooltipAttributeValue'><_attributeCurrent></span><span class='rf_tacticalTooltipAttributeDelta'><attributeDeltaText></span></span>"
        es = ""
    }
    // context: ::Reforged.TacticalTooltip.getReachElement.format()
    {
        // return format("<span class='rf_tacticalTooltipReach'>%s Unaffected</span>", reachImg);
        mode = "pattern"
        en = "<span class='rf_tacticalTooltipReach'><reachImg> Unaffected</span>"
        es = ""
    }
    // context: ::Reforged.TacticalTooltip.getReachElement.format()
    {
        // return format("<span class='rf_tacticalTooltipReach'>%s %i (%s %i, %s %i)</span>", reachImg, reach, reachAtkImg, reachAtk, reachDefImg, reachDef);
        mode = "pattern"
        en = "<span class='rf_tacticalTooltipReach'><reachImg> <reach> (<reachAtkImg> <reachAtk>, <reachDefImg> <reachDef>)</span>"
        es = ""
    }
    // context: ::Reforged.TacticalTooltip.getVisionElement.formatString.format()
    {
        // return format("<span class='rf_tacticalTooltipAttributeEntry rf_tacticalTooltipVision'><img src='coui://%s'/> <span class='rf_tacticalTooltipAttributeValue'>%i</span><span class='rf_tacticalTooltipAttributeDelta'>%s</span></span>", _img, _attributeCurrent, attributeDeltaText);
        mode = "pattern"
        en = "<span class='rf_tacticalTooltipAttributeEntry rf_tacticalTooltipVision'><img src='coui://<_img>'/> <span class='rf_tacticalTooltipAttributeValue'><_attributeCurrent></span><span class='rf_tacticalTooltipAttributeDelta'><attributeDeltaText></span></span>"
        es = ""
    }
    // en = "Effects"
    // context: ::Reforged.TacticalTooltip.getTooltipEffects.extraData
    {
        // local extraData = "entityId:" + _actor.getID();
        mode = "pattern"
        en = "entityId:<_actor.getID()>"
        es = ""
    }
    // context: ::Reforged.TacticalTooltip.getTooltipTraits.pushSectionName()
    {
        en = "Traits"
        es = "Rasgos"
    }
    // en = "Perks"
    // en base_es
    // context: ::Reforged.TacticalTooltip.getTooltipEquippedItems.::Reforged.TacticalTooltip.pushSectionName()
    {
        en = "Equipped Items"
        es = ""
    }
    // context: ::Reforged.TacticalTooltip.getTooltipEquippedItems.itemList.push().text.::Reforged.Mod.Tooltips.parseString().format()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(format("[%s|Item+%s,itemId:%s,itemOwner:entity,entityId:%i]", mainhandItem.getName(), mainhandItem.ClassName, mainhandItem.getInstanceID(), actorID))
        mode = "pattern"
        en = "[<mainhandItem.getName()>|Item+<mainhandItem.ClassName>,itemId:<mainhandItem.getInstanceID()>,itemOwner:entity,entityId:<actorID>]"
        es = ""
    }
    // context: ::Reforged.TacticalTooltip.getTooltipEquippedItems.itemList.push().text.::Reforged.Mod.Tooltips.parseString().format()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(format("[%s|Item+%s,itemId:%s,itemOwner:entity,entityId:%i]", offhandItem.getName(), offhandItem.ClassName, offhandItem.getInstanceID(), actorID))
        mode = "pattern"
        en = "[<offhandItem.getName()>|Item+<offhandItem.ClassName>,itemId:<offhandItem.getInstanceID()>,itemOwner:entity,entityId:<actorID>]"
        es = ""
    }
    // context: ::Reforged.TacticalTooltip.getTooltipEquippedItems.itemList.push().text.::Reforged.Mod.Tooltips.parseString().format()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(format("[%s|Item+%s,itemId:%s,itemOwner:entity,entityId:%i]", accessory.getName(), accessory.ClassName, accessory.getInstanceID(), actorID))
        mode = "pattern"
        en = "[<accessory.getName()>|Item+<accessory.ClassName>,itemId:<accessory.getInstanceID()>,itemOwner:entity,entityId:<actorID>]"
        es = ""
    }
    // context: ::Reforged.TacticalTooltip.getTooltipBagItems.::Reforged.TacticalTooltip.pushSectionName()
    {
        en = "Items in bag"
        es = ""
    }
    // context: ::Reforged.TacticalTooltip.getTooltipBagItems.itemList.push().text.::Reforged.Mod.Tooltips.parseString().format()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(format("[%s|Item+%s,itemId:%s,itemOwner:entity,entityId:%i]", bagItem.getName(), bagItem.ClassName, bagItem.getInstanceID(), actorID))
        mode = "pattern"
        en = "[<bagItem.getName()>|Item+<bagItem.ClassName>,itemId:<bagItem.getInstanceID()>,itemOwner:entity,entityId:<actorID>]"
        es = ""
    }
    // context: ::Reforged.TacticalTooltip.getGroundItems.::Reforged.TacticalTooltip.pushSectionName()
    {
        en = "Items on ground"
        es = ""
    }
    // context: ::Reforged.TacticalTooltip.getGroundItems.itemList.push().text.::Reforged.Mod.Tooltips.parseString().format()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(format("[%s|Item+%s,itemId:%s,itemOwner:ground]", groundItem.getName(), groundItem.ClassName, groundItem.getInstanceID()))
        mode = "pattern"
        en = "[<groundItem.getName()>|Item+<groundItem.ClassName>,itemId:<groundItem.getInstanceID()>,itemOwner:ground]"
        es = ""
    }
    // context: ::Reforged.TacticalTooltip.getActiveSkills.::Reforged.TacticalTooltip.pushSectionName()
    {
        en = "Actives"
        es = ""
    }
    // context: ::Reforged.TacticalTooltip.getActiveSkills.ret.push().text.::Reforged.Mod.Tooltips.parseString().format()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(format("%s (%s, %s)", ::Reforged.NestedTooltips.getNestedSkillName(skill, extraData), ::MSU.Text.colorNegative(skill.getActionPointCost()), ::MSU.Text.colorPositive(skill.getFatigueCost())))
        mode = "pattern"
        en = "<::Reforged.NestedTooltips.getNestedSkillName(skill, extraData)> (<::MSU.Text.colorNegative(skill.getActionPointCost())>, <::MSU.Text.colorPositive(skill.getFatigueCost())>)"
        es = ""
    }
    // context: ::Reforged.TacticalTooltip.getAttributeEntry.entryText
    {
        // local entryText = "[img]gfx/ui/icons/" + _icon + "[/img] " + _currentValue;
        mode = "pattern"
        en = "[img]gfx/ui/icons/<_icon>[/img] <_currentValue>"
        es = ""
    }
    // FILE: mod_reforged\config\globals.nut
    // context: ::MSU.Table.merge().__toggleDevMode.::Reforged.Mod.ModSettings.getPage()
    {
        // foreach (s in ::Reforged.Mod.ModSettings.getPage("Debug").getAllElementsAsArray(::MSU.Class.BooleanSetting).filter(@(_, _e) _e.getID().len() > 4 && _e.getID().slice(0, 4) == "Dev_"))
        mode = "pattern"
        en = "<::Reforged.Mod.ModSettings.getPage(Debug).getAllElementsAsArray(::MSU.Class.BooleanSetting).filter>"
        es = ""
    }
    // FILE: mod_reforged\config\math\math.nut
    // context: ::Reforged.Math.seedRandomString
    {
        // seed += s ? "true" : "false";
        en = "true"
        es = ""
    }
    // context: ::Reforged.Math.seedRandomString
    {
        // seed += s ? "true" : "false";
        en = "false"
        es = ""
    }
    // FILE: mod_reforged\config\msu_excluded_injuries.nut
    // context: ::Const.Injury.ExcludedInjuries.add()
    {
        en = "Face"
        es = ""
    }
    // FILE: mod_reforged\config\perk_defs.nut
    // context: ::DynamicPerks.Perks.addPerks().verifyPrerequisites._tooltip.push().text
    {
        en = "Locked because this character has already spent a perk point"
        es = ""
    }
    // context: ::DynamicPerks.Perks.addPerks().verifyPrerequisites._tooltip.push().text
    {
        en = "Locked because this character does not have access to at least 2 weapon perk groups"
        es = ""
    }
    // context: ::DynamicPerks.Perks.addPerks().verifyPrerequisites._tooltip.push().text
    {
        en = "Locked until this character has unlocked at least 1 weapon perk"
        es = ""
    }
    // context: ::DynamicPerks.Perks.addPerks().verifyPrerequisites._tooltip.push().text
    {
        en = "Locked because this character already has another Swordmaster perk"
        es = ""
    }
    // context: ::DynamicPerks.Perks.addPerks().verifyPrerequisites._tooltip.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Locked because this character has the " + ::Reforged.NestedTooltips.getNestedPerkName(poison) + " perk")
        mode = "pattern"
        en = "Locked because this character has the <::Reforged.NestedTooltips.getNestedPerkName(poison)> perk"
        es = ""
    }
    // FILE: mod_reforged\config\text\text.nut
    // context: ::Reforged.Text.getNumberAsText
    {
        en = "zero"
        es = ""
    }
    // context: ::Reforged.Text.getNumberAsText.ret
    {
        en = "negative "
        es = ""
    }
    // en = "one"
    // en base_es
    // en = "two"
    // en base_es
    // en = "three"
    // en base_es
    // en = "four"
    // en base_es
    // en = "five"
    // en base_es
    // en = "six"
    // en base_es
    // en = "seven"
    // en base_es
    // en = "eight"
    // en base_es
    // en = "nine"
    // en base_es
    // en = "ten"
    // en base_es
    // en = "eleven"
    // en base_es
    // en = "twelve"
    // en base_es
    // en = "thirteen"
    // en base_es
    // en = "fourteen"
    // en base_es
    // en = "fifteen"
    // en base_es
    // en = "sixteen"
    // en base_es
    // en = "seventeen"
    // en base_es
    // en = "eighteen"
    // en base_es
    // en = "nineteen"
    // en base_es
    // en = "twenty"
    // en base_es
    // en = "thirty"
    // en base_es
    // context: ::Reforged.Text.getNumberAsText.tens
    {
        en = "forty"
        es = ""
    }
    // context: ::Reforged.Text.getNumberAsText.tens
    {
        en = "fifty"
        es = ""
    }
    // context: ::Reforged.Text.getNumberAsText.tens
    {
        en = "sixty"
        es = ""
    }
    // context: ::Reforged.Text.getNumberAsText.tens
    {
        en = "seventy"
        es = ""
    }
    // context: ::Reforged.Text.getNumberAsText.tens
    {
        en = "eighty"
        es = ""
    }
    // context: ::Reforged.Text.getNumberAsText.tens
    {
        en = "ninety"
        es = ""
    }
    // context: ::Reforged.Text.getNumberAsText.getPart
    {
        // str += units[_n / 100] + " hundred";
        mode = "pattern"
        en = "<units[_n/100]> hundred"
        es = ""
    }
    // context: ::Reforged.Text.getNumberAsText.getPart
    {
        en = " and "
        es = ""
    }
    // context: ::Reforged.Text.getNumberAsText
    {
        // ret += getPart(n / 1000000) + " million";
        mode = "pattern"
        en = "<getPart(n/1000000)> million"
        es = ""
    }
    // context: ::Reforged.Text.getNumberAsText
    {
        // ret += (n < 100 ? " and " : " ");
        en = " "
        es = ""
    }
    // context: ::Reforged.Text.getNumberAsText
    {
        // ret += getPart(n / 1000) + " thousand";
        mode = "pattern"
        en = "<getPart(n/1000)> thousand"
        es = ""
    }
    // context: ::Reforged.Text.getDayHourString.dayHourString
    {
        en = "1 day and "
        es = ""
    }
    // context: ::Reforged.Text.getDayHourString.dayHourString
    {
        // dayHourString = days + " days and ";
        mode = "pattern"
        en = "<days> days and "
        es = ""
    }
    // context: ::Reforged.Text.getDayHourString
    {
        // dayHourString += (hours == 0) ? "" : hours + " hours";
        mode = "pattern"
        en = "<hours> hours"
        es = ""
    }
    // en = "a day"
    // en base_es
    // en = "<days:int> days"
    // en base_es
    // context: ::Reforged.Text.getDaysAndHalf
    {
        // return this.getNumberAsText(daysAndHalf.tointeger()) + " and a half days";
        mode = "pattern"
        en = "<this.getNumberAsText(daysAndHalf.tointeger())> and a half days"
        es = ""
    }
    // context: ::Reforged.Text.getDaysRemainingText
    {
        en = "a long while"
        es = ""
    }
    // context: ::Reforged.Text.getDaysRemainingText
    {
        en = "another week or so"
        es = ""
    }
    // context: ::Reforged.Text.getDaysRemainingText
    {
        en = "several more days"
        es = ""
    }
    // context: ::Reforged.Text.getDaysRemainingText
    {
        en = "a couple more days"
        es = ""
    }
    // context: ::Reforged.Text.getDaysRemainingText
    {
        en = "another day or so"
        es = ""
    }
    // context: ::Reforged.Text.getDaysRemainingText
    {
        en = "less than a day"
        es = ""
    }
    // context: ::Reforged.Text.getDaysAgoAsText
    {
        en = "a long time ago"
        es = ""
    }
    // context: ::Reforged.Text.getDaysAgoAsText
    {
        en = "a week or so ago"
        es = ""
    }
    // context: ::Reforged.Text.getDaysAgoAsText
    {
        en = "several days ago"
        es = ""
    }
    // context: ::Reforged.Text.getDaysAgoAsText
    {
        en = "a couple days ago"
        es = ""
    }
    // context: ::Reforged.Text.getDaysAgoAsText
    {
        en = "yesterday"
        es = ""
    }
    // context: ::Reforged.Text.getDaysAgoAsText
    {
        en = "today"
        es = ""
    }
    // FILE: mod_reforged\dynamic_spawns\parties\bandit_parties.nut
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.BanditBalanced"
    // identificador con puntos
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.BanditFast"
    // identificador con puntos
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.BanditTough"
    // identificador con puntos
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.BanditRanged"
    // identificador con puntos
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.BanditDog"
    // identificador con puntos
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.BanditElite"
    // identificador con puntos
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.BanditBoss"
    // identificador con puntos
    // context: parties.onBeforeSpawnStart.getSpawnable()
    {
        // this.getSpawnable("Unit.RF.BanditThug").StartingResourceMax = 250;
        mode = "pattern"
        en = "<this.getSpawnable(Unit.RF.BanditThug).StartingResourceMax>"
        es = ""
    }
    // context: parties.onBeforeSpawnStart.getSpawnable()
    {
        // this.getSpawnable("Unit.RF.RF_BanditThugTough").StartingResourceMax = 250;
        mode = "pattern"
        en = "<this.getSpawnable(Unit.RF.RF_BanditThugTough).StartingResourceMax>"
        es = ""
    }
    // context: parties.onBeforeSpawnStart.baron.getSpawnable()
    // en = "Unit.RF.RF_BanditBaron"
    // identificador con puntos
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.BanditDisguisedDirewolf"
    // identificador con puntos
    // FILE: mod_reforged\dynamic_spawns\parties\barbarian_parties.nut
    // en = "Barbarians"
    // en base_es
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.BarbarianFrontline"
    // identificador con puntos
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.BarbarianSupport"
    // identificador con puntos
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.BarbarianDog"
    // identificador con puntos
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.BarbarianBeastmaster"
    // identificador con puntos
    // context: parties.onBeforeSpawnStart.thrall.getSpawnable()
    // en = "Unit.RF.BarbarianThrall"
    // identificador con puntos
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.BarbarianHunterFrontline"
    // identificador con puntos
    // context: parties.StaticDefs.Units.BaseID
    // en = "Unit.RF.BarbarianChosen"
    // identificador con puntos
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.BarbarianUnhold"
    // identificador con puntos
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.BarbarianUnholdFrost"
    // identificador con puntos
    // FILE: mod_reforged\dynamic_spawns\parties\beast_parties.nut
    // en = "Direwolves"
    // en base_es
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.Direwolf"
    // identificador con puntos
    // context: parties.onBeforeSpawnStart.direwolf.getSpawnable()
    // en = "Unit.RF.Direwolf"
    // identificador con puntos
    // context: parties.onBeforeSpawnStart.high.getSpawnable()
    // en = "Unit.RF.DirewolfHIGH"
    // identificador con puntos
    // en = "Ghouls"
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.Ghoul"
    // identificador con puntos
    // context: parties.onBeforeSpawnStart.low.getSpawnable()
    // en = "Unit.RF.GhoulLOW"
    // identificador con puntos
    // context: parties.onBeforeSpawnStart.med.getSpawnable()
    // en = "Unit.RF.Ghoul"
    // identificador con puntos
    // context: parties.onBeforeSpawnStart.high.getSpawnable()
    // en = "Unit.RF.GhoulHIGH"
    // identificador con puntos
    // en = "Lindwurm"
    // en base_es
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.Lindwurm"
    // identificador con puntos
    // en = "Unhold"
    // en base_es
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.Unhold"
    // identificador con puntos
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.UnholdFrost"
    // identificador con puntos
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.UnholdBog"
    // identificador con puntos
    // en = "Spiders"
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.Spider"
    // identificador con puntos
    // en = "Alps"
    // en base_es
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.Alp"
    // identificador con puntos
    // en = "Animals"
    // context: parties.DynamicDefs.Parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.Hollenhund"
    // identificador con puntos
    // context: parties.onBeforeSpawnStart.getSpawnable()
    {
        // this.getSpawnable("Unit.RF.DirewolfHIGH").StartingResourceMin = 395;
        mode = "pattern"
        en = "<this.getSpawnable(Unit.RF.DirewolfHIGH).StartingResourceMin>"
        es = ""
    }
    // context: parties.onBeforeSpawnStart.getSpawnable()
    {
        // this.getSpawnable("Animals").ExclusionChance = 50;
        mode = "pattern"
        en = "<this.getSpawnable(Animals).ExclusionChance>"
        es = ""
    }
    // context: parties.onBeforeSpawnStart.getSpawnable()
    {
        // this.getSpawnable("UnitBlock.RF.Direwolf").HardMax = 0;
        mode = "pattern"
        en = "<this.getSpawnable(UnitBlock.RF.Direwolf).HardMax>"
        es = ""
    }
    // en = "Schrats"
    // en base_es
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.Schrat"
    // identificador con puntos
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.Hexe"
    // identificador con puntos
    // en = "Bandits"
    // context: parties.DynamicDefs.Parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.DirewolfBodyguard"
    // identificador con puntos
    // context: parties.DynamicDefs.Parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.SpiderBodyguard"
    // identificador con puntos
    // en = "Unholds"
    // en base_es
    // context: parties.onBeforeSpawnStart.getSpawnable()
    {
        // this.getSpawnable("UnitBlock.RF.Hexe").HardMax = ::MSU.Class.WeightedContainer([
        mode = "pattern"
        en = "<this.getSpawnable(UnitBlock.RF.Hexe).HardMax>"
        es = ""
    }
    // context: parties.onBeforeSpawnStart.potential
    {
        // local potential = ["Bandits", "Spiders", "Ghouls", "Direwolves", "Unholds", "Schrats"]
        //      .map(@(_id) self.getSpawnable(_id))
        mode = "pattern"
        en = "<[>Bandits<, >Spiders<, >Ghouls<, >Direwolves<, >Unholds<, >Schrats<].map>"
        es = ""
    }
    // context: parties.onBeforeSpawnStart.unholds.getSpawnable()
    {
        // unholds.getSpawnable("UnitBlock.RF.UnholdBog").HardMax = 0;
        mode = "pattern"
        en = "<unholds.getSpawnable(UnitBlock.RF.UnholdBog).HardMax>"
        es = ""
    }
    // context: parties.onBeforeSpawnStart.unholds.getSpawnable()
    {
        // unholds.getSpawnable("UnitBlock.RF.Unhold").HardMax = 0;
        mode = "pattern"
        en = "<unholds.getSpawnable(UnitBlock.RF.Unhold).HardMax>"
        es = ""
    }
    // context: parties.onBeforeSpawnStart.getSpawnable()
    {
        // this.getSpawnable("UnitBlock.RF.Spider").HardMax = 0;
        mode = "pattern"
        en = "<this.getSpawnable(UnitBlock.RF.Spider).HardMax>"
        es = ""
    }
    // en = "Hexen"
    // en base_es
    // en = "Hyenas"
    // en base_es
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.Hyena"
    // identificador con puntos
    // en = "Serpents"
    // en base_es
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.Serpent"
    // identificador con puntos
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.SandGolem"
    // identificador con puntos
    // context: parties.onBeforeSpawnStart.getSpawnable()
    {
        // this.getSpawnable("Unit.RF.SandGolemHIGH").HardMax = 0;
        mode = "pattern"
        en = "<this.getSpawnable(Unit.RF.SandGolemHIGH).HardMax>"
        es = ""
    }
    // context: parties.onBeforeSpawnStart.getSpawnable()
    {
        // this.getSpawnable("Unit.RF.SandGolemMEDIUM").RatioMax = 0.3;
        mode = "pattern"
        en = "<this.getSpawnable(Unit.RF.SandGolemMEDIUM).RatioMax>"
        es = ""
    }
    // context: parties.onBeforeSpawnStart.getSpawnable()
    {
        // this.getSpawnable("Unit.RF.SandGolemMEDIUM").HardMax = 0;
        mode = "pattern"
        en = "<this.getSpawnable(Unit.RF.SandGolemMEDIUM).HardMax>"
        es = ""
    }
    // FILE: mod_reforged\dynamic_spawns\parties\draugr_parties.nut
    // context: parties.StaticDefs.Units.BaseID
    // en = "Unit.RF.RF_DraugrHuskarl"
    // identificador con puntos
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.DraugrStandard"
    // identificador con puntos
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.DraugrShaman"
    // identificador con puntos
    // context: parties.DynamicDefs.Units.BaseID
    // en = "Unit.RF.RF_DraugrThrall"
    // identificador con puntos
    // context: parties.DynamicDefs.Units.BaseID
    // en = "Unit.RF.RF_DraugrWarrior"
    // identificador con puntos
    // context: parties.onBeforeSpawnStart.getSpawnable()
    {
        // this.getSpawnable("Unit.RF.RF_DraugrHuskarl").StartingResourceMin = 5000; // we want Barrows to have 1 Huskarl only
        mode = "pattern"
        en = "<this.getSpawnable(Unit.RF.RF_DraugrHuskarl).StartingResourceMin>"
        es = ""
    }
    // context: parties.StaticDefs.Units.BaseID
    // en = "Unit.RF.RF_DraugrHero"
    // identificador con puntos
    // context: parties.StaticDefs.Units.BaseID
    // en = "Unit.RF.RF_DraugrHeroChampion"
    // identificador con puntos
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.DraugrBodyguard"
    // identificador con puntos
    // FILE: mod_reforged\dynamic_spawns\parties\goblin_parties.nut
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.GoblinFrontline"
    // identificador con puntos
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.GoblinRanged"
    // identificador con puntos
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.GoblinFlank"
    // identificador con puntos
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.GoblinBoss"
    // identificador con puntos
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.GoblinSupport"
    // identificador con puntos
    // FILE: mod_reforged\dynamic_spawns\parties\greenskin_parties.nut
    // en = "Orcs"
    // en base_es
    // context: parties.DynamicDefs.Parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.OrcYoung"
    // identificador con puntos
    // context: parties.DynamicDefs.Parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.OrcBerserker"
    // identificador con puntos
    // context: parties.DynamicDefs.Parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.OrcWarrior"
    // identificador con puntos
    // context: parties.DynamicDefs.Parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.OrcBoss"
    // identificador con puntos
    // en = "Goblins"
    // en base_es
    // context: parties.onBeforeSpawnStart.getSpawnable()
    {
        // this.getSpawnable("UnitBlock.RF.GoblinFlank").SpawnWeightMult = 5.0;
        mode = "pattern"
        en = "<this.getSpawnable(UnitBlock.RF.GoblinFlank).SpawnWeightMult>"
        es = ""
    }
    // context: parties.onBeforeSpawnStart.getSpawnable()
    {
        // this.getSpawnable("UnitBlock.RF.OrcWarrior").SpawnWeightMult = 5.0;
        mode = "pattern"
        en = "<this.getSpawnable(UnitBlock.RF.OrcWarrior).SpawnWeightMult>"
        es = ""
    }
    // context: parties.onBeforeSpawnStart.getSpawnable()
    {
        // this.getSpawnable("UnitBlock.RF.OrcYoung").SpawnWeightMult = ::Reforged.Math.lerpClamp(res, 150, 1.0, 1100, 0.4);
        mode = "pattern"
        en = "<this.getSpawnable(UnitBlock.RF.OrcYoung).SpawnWeightMult>"
        es = ""
    }
    // FILE: mod_reforged\dynamic_spawns\parties\human_parties.nut
    // en = "Cultists"
    // en base_es
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.CultistAmbush"
    // identificador con puntos
    // en = "Peasants"
    // en base_es
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.Peasant"
    // identificador con puntos
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.PeasantArmed"
    // identificador con puntos
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.SouthernPeasant"
    // identificador con puntos
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.BountyHunter"
    // identificador con puntos
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.BountyHunterRanged"
    // identificador con puntos
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.Wardog"
    // identificador con puntos
    // en = "Mercenaries"
    // en base_es
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.MercenaryFrontline"
    // identificador con puntos
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.MercenaryRanged"
    // identificador con puntos
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.MercenaryElite"
    // identificador con puntos
    // en = "Militia"
    // en base_es
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.MilitiaFrontline"
    // identificador con puntos
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.MilitiaRanged"
    // identificador con puntos
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.MilitiaCaptain"
    // identificador con puntos
    // en = "Caravan"
    // en base_es
    // context: parties.Variants.::MSU.Class.WeightedContainer().StaticDefs.Units.BaseID
    // en = "Unit.RF.CaravanDonkey"
    // identificador con puntos
    // context: parties.Variants.::MSU.Class.WeightedContainer().DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.CaravanDonkey"
    // identificador con puntos
    // context: parties.Variants.::MSU.Class.WeightedContainer().DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.CaravanHand"
    // identificador con puntos
    // context: parties.Variants.::MSU.Class.WeightedContainer().DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.CaravanGuard"
    // identificador con puntos
    // FILE: mod_reforged\dynamic_spawns\parties\noble_parties.nut
    // en = "Noble"
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.NobleFrontline"
    // identificador con puntos
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.NobleBackline"
    // identificador con puntos
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.NobleRanged"
    // identificador con puntos
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.NobleElite"
    // identificador con puntos
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.NobleSupport"
    // identificador con puntos
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.NobleOfficer"
    // identificador con puntos
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.NobleLeader"
    // identificador con puntos
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.NobleFlank"
    // identificador con puntos
    // context: parties.StaticDefs.Units
    // en = "Unit.RF.NobleCaravanDonkey"
    // identificador con puntos
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.NobleDonkey"
    // identificador con puntos
    // FILE: mod_reforged\dynamic_spawns\parties\nomad_parties.nut
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.NomadFrontline"
    // identificador con puntos
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.NomadRanged"
    // identificador con puntos
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.NomadLeader"
    // identificador con puntos
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.NomadElite"
    // identificador con puntos
    // context: parties.onBeforeSpawnStart.getSpawnable()
    {
        // this.getSpawnable("Unit.RF.NomadArcher").StartingResourceMin = 142;
        mode = "pattern"
        en = "<this.getSpawnable(Unit.RF.NomadArcher).StartingResourceMin>"
        es = ""
    }
    // FILE: mod_reforged\dynamic_spawns\parties\scourge_parties.nut
    // context: parties.DynamicDefs.Parties.ID
    {
        en = "Skeletons"
        es = ""
    }
    // context: parties.DynamicDefs.Parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.SkeletonFrontline"
    // identificador con puntos
    // context: parties.DynamicDefs.Parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.SkeletonBackline"
    // identificador con puntos
    // context: parties.DynamicDefs.Parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.SkeletonElite"
    // identificador con puntos
    // context: parties.DynamicDefs.Parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.SkeletonSupport"
    // identificador con puntos
    // context: parties.DynamicDefs.Parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.SkeletonDecanus"
    // identificador con puntos
    // context: parties.DynamicDefs.Parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.SkeletonCenturion"
    // identificador con puntos
    // context: parties.DynamicDefs.Parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.SkeletonLegatus"
    // identificador con puntos
    // context: parties.DynamicDefs.Parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.Vampire"
    // identificador con puntos
    // context: parties.DynamicDefs.Parties.ID
    {
        en = "Zombies"
        es = "Zombis"
    }
    // context: parties.DynamicDefs.Parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.ZombieFrontline"
    // identificador con puntos
    // context: parties.DynamicDefs.Parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.NecromancerUpgrade"
    // identificador con puntos
    // context: parties.DynamicDefs.Parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.GhoulMedium"
    // identificador con puntos
    // context: parties.DynamicDefs.Parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.Ghost"
    // identificador con puntos
    // context: parties.DynamicDefs.Parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.Banshee"
    // identificador con puntos
    // FILE: mod_reforged\dynamic_spawns\parties\southern_parties.nut
    // en = "Southern"
    // en base_es
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.SouthernFrontline"
    // identificador con puntos
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.SouthernBackline"
    // identificador con puntos
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.SouthernRanged"
    // identificador con puntos
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.Assassin"
    // identificador con puntos
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.Officer"
    // identificador con puntos
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.Siege"
    // identificador con puntos
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.Slave"
    // identificador con puntos
    // context: parties.StaticDefs.Units.BaseID
    // en = "Unit.RF.SouthernDonkey"
    // identificador con puntos
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.SouthernCaravanDonkey"
    // identificador con puntos
    // context: parties.ID
    {
        en = "Slaves"
        es = "Esclavos"
    }
    // en = "Assassins"
    // en base_es
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.Engineer"
    // identificador con puntos
    // FILE: mod_reforged\dynamic_spawns\parties\undead_parties.nut
    // en = "Vampires"
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.VampireOnly"
    // identificador con puntos
    // context: parties.StaticDefs.Units.BaseID
    // en = "Unit.RF.SkeletonHeavyBodyguard"
    // identificador con puntos
    // context: parties.StaticDefs.Units.BaseID
    // en = "Unit.RF.RF_SkeletonHeavyEliteBodyguard"
    // identificador con puntos
    // FILE: mod_reforged\dynamic_spawns\parties\zombie_parties.nut
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.ZombieOrcYoung"
    // identificador con puntos
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.ZombieOrcBerserker"
    // identificador con puntos
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.ZombieOrcWarrior"
    // identificador con puntos
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.ZombieOrcWarlord"
    // identificador con puntos
    // context: parties.ID
    {
        en = "Ghosts"
        es = "Fantasmas"
    }
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.GhoulLowOnly"
    // identificador con puntos
    // context: parties.onBeforeSpawnStart.getSpawnable()
    {
        // this.getSpawnable("Unit.RF.ZombieKnight").StartingResourceMin = 175; // Vanilla 176
        mode = "pattern"
        en = "<this.getSpawnable(Unit.RF.ZombieKnight).StartingResourceMin>"
        es = ""
    }
    // context: parties.onBeforeSpawnStart.getSpawnable()
    {
        // this.getSpawnable("Unit.RF.RF_ZombieHero").StartingResourceMin = 225;
        mode = "pattern"
        en = "<this.getSpawnable(Unit.RF.RF_ZombieHero).StartingResourceMin>"
        es = ""
    }
    // en = "Necromancer"
    // en base_es
    // context: parties.Variants.::MSU.Class.WeightedContainer().DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.NecromancerWithBodyguards"
    // identificador con puntos
    // context: parties.Variants.::MSU.Class.WeightedContainer().DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.NecromancerWithBodyguardsOrc"
    // identificador con puntos
    // context: parties.Variants.::MSU.Class.WeightedContainer().DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.NecromancerWithBodyguardsNomad"
    // identificador con puntos
    // context: parties.Variants.::MSU.Class.WeightedContainer().DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.ZombieFrontlineSouthern"
    // identificador con puntos
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.ZombieLight"
    // identificador con puntos
    // context: parties.onBeforeSpawnStart.getSpawnable()
    {
        // this.getSpawnable("Zombies").HardMax = 0;
        mode = "pattern"
        en = "<this.getSpawnable(Zombies).HardMax>"
        es = ""
    }
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.ZombieBodyguard"
    // identificador con puntos
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.ZombieBodyguardOrc"
    // identificador con puntos
    // context: parties.onBeforeSpawnStart.getSpawnable()
    {
        // this.getSpawnable("UnitBlock.RF.ZombieBodyguardOrc").HardMax = 0;
        mode = "pattern"
        en = "<this.getSpawnable(UnitBlock.RF.ZombieBodyguardOrc).HardMax>"
        es = ""
    }
    // context: parties.onBeforeSpawnStart.getSpawnable()
    {
        // this.getSpawnable("UnitBlock.RF.ZombieBodyguard").HardMax = 0;
        mode = "pattern"
        en = "<this.getSpawnable(UnitBlock.RF.ZombieBodyguard).HardMax>"
        es = ""
    }
    // context: parties.DynamicDefs.UnitBlocks.BaseID
    // en = "UnitBlock.RF.ZombieBodyguardNomad"
    // identificador con puntos
    // context: parties.onBeforeSpawnStart.getSpawnable()
    {
        // this.getSpawnable("UnitBlock.RF.ZombieBodyguardNomad").HardMax = 0;
        mode = "pattern"
        en = "<this.getSpawnable(UnitBlock.RF.ZombieBodyguardNomad).HardMax>"
        es = ""
    }
    // FILE: mod_reforged\dynamic_spawns\unit_blocks\bandit_blocks.nut
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.BanditThug"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.RF_BanditPillager"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.BanditRaider"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.RF_BanditMarauder"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.RF_BanditVandal"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.RF_BanditOutlaw"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.RF_BanditHighwayman"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.RF_BanditThugTough"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.RF_BanditPillagerTough"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.RF_BanditRaiderTough"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.RF_BanditMarauderTough"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.BanditMarksmanLOW"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.BanditMarksman"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.RF_BanditSharpshooter"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.Wardog"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.ArmoredWardog"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.::MSU.Class.WeightedContainer().BaseID
    // en = "Unit.RF.MasterArcher"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.::MSU.Class.WeightedContainer().BaseID
    // en = "Unit.RF.HedgeKnight"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.::MSU.Class.WeightedContainer().BaseID
    // en = "Unit.RF.Swordmaster"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.BanditLeader"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.BanditRaiderWolf"
    // identificador con puntos
    // FILE: mod_reforged\dynamic_spawns\unit_blocks\barbarian_blocks.nut
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.BarbarianMarauder"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.BarbarianChampion"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.BarbarianDrummer"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.Warhound"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.BarbarianBeastmasterU"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.BarbarianBeastmasterF"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.BarbarianBeastmasterUU"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.BarbarianBeastmasterFF"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.BarbarianUnhold"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.BarbarianUnholdFrost"
    // identificador con puntos
    // FILE: mod_reforged\dynamic_spawns\unit_blocks\beast_blocks.nut
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.Lindwurm"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.Unhold"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.UnholdFrost"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.UnholdBog"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.Spider"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.Alp"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.Schrat"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.Hyena"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.HyenaHIGH"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.Serpent"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.SandGolem"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.SandGolemMEDIUM"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.SandGolemHIGH"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.Hexe"
    // identificador con puntos
    // context: unitBlocks.ID
    // en = "UnitBlock.RF.HexeNoBodyguard"
    // identificador con puntos
    // context: unitBlocks.ID
    // en = "UnitBlock.RF.HexeWithBodyguard"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.HexeOneSpider"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.HexeTwoSpider"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.HexeOneDirewolf"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.HexeTwoDirewolf"
    // identificador con puntos
    // context: unitBlocks.ID
    // en = "UnitBlock.RF.HexeNoSpider"
    // identificador con puntos
    // context: unitBlocks.ID
    // en = "UnitBlock.RF.HexeBandit"
    // identificador con puntos
    // context: unitBlocks.ID
    // en = "UnitBlock.RF.HexeBanditRanged"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.SpiderBodyguard"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.DirewolfBodyguard"
    // identificador con puntos
    // FILE: mod_reforged\dynamic_spawns\unit_blocks\draugr_blocks.nut
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.RF_DraugrShaman"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.RF_DraugrShamanWithBodyguards"
    // identificador con puntos
    // context: unitBlocks.ID
    // en = "UnitBlock.RF.DraugrShamanWithBodyguards"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.RF_DraugrThrallBodyguard"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.RF_DraugrWarriorBodyguard"
    // identificador con puntos
    // FILE: mod_reforged\dynamic_spawns\unit_blocks\goblin_blocks.nut
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.GoblinSkirmisher"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.GoblinAmbusher"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.GoblinWolfrider"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.GoblinOverseer"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.GoblinShaman"
    // identificador con puntos
    // FILE: mod_reforged\dynamic_spawns\unit_blocks\greenskin_blocks.nut
    // context: unitBlocks.ID
    // en = "UnitBlock.RF.GoblinRegular"
    // identificador con puntos
    // FILE: mod_reforged\dynamic_spawns\unit_blocks\human_blocks.nut
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.Mercenary"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.MercenaryRanged"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.BountyHunter"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.BountyHunterRanged"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.Slave"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.CultistAmbush"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.Peasant"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.SouthernPeasant"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.PeasantArmed"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.CaravanHand"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.CaravanGuard"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.Militia"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.MilitiaVeteran"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.MilitiaRanged"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.MilitiaCaptain"
    // identificador con puntos
    // FILE: mod_reforged\dynamic_spawns\unit_blocks\noble_blocks.nut
    // context: unitBlocks.DynamicDefs.Units
    // en = "Unit.RF.Footman"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units
    // en = "Unit.RF.RF_FootmanHeavy"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units
    // en = "Unit.RF.Billman"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units
    // en = "Unit.RF.RF_BillmanHeavy"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units
    // en = "Unit.RF.Arbalester"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units
    // en = "Unit.RF.RF_ArbalesterHeavy"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.::MSU.Class.WeightedContainer()
    // en = "Unit.RF.RF_ManAtArms"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.::MSU.Class.WeightedContainer()
    // en = "Unit.RF.Greatsword"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.::MSU.Class.WeightedContainer()
    // en = "Unit.RF.RF_Fencer"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.StandardBearer"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.RF_Herald"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.Sergeant"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.RF_Marshal"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units
    // en = "Unit.RF.Knight"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.RF_KnightAnointed"
    // identificador con puntos
    // FILE: mod_reforged\dynamic_spawns\unit_blocks\nomad_blocks.nut
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.NomadCutthroat"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.NomadOutlaw"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.NomadSlinger"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.NomadArcher"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.NomadLeader"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.::MSU.Class.WeightedContainer().BaseID
    // en = "Unit.RF.Executioner"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.::MSU.Class.WeightedContainer().BaseID
    // en = "Unit.RF.DesertStalker"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.::MSU.Class.WeightedContainer().BaseID
    // en = "Unit.RF.DesertDevil"
    // identificador con puntos
    // FILE: mod_reforged\dynamic_spawns\unit_blocks\orc_blocks.nut
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.OrcYoung"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.OrcWarrior"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.OrcBerserker"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.OrcWarlord"
    // identificador con puntos
    // FILE: mod_reforged\dynamic_spawns\unit_blocks\scourge_blocks.nut
    // context: unitBlocks.ID
    // en = "UnitBlock.RF.ScourgeSupport"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.::MSU.Class.WeightedContainer().BaseID
    // en = "Unit.RF.SkeletonPriestPH"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.::MSU.Class.WeightedContainer().BaseID
    // en = "Unit.RF.SkeletonPriestHH"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.::MSU.Class.WeightedContainer().BaseID
    // en = "Unit.RF.NecromancerWithBodyguards"
    // identificador con puntos
    // context: unitBlocks.ID
    // en = "UnitBlock.RF.ScourgeSupportOrc"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.::MSU.Class.WeightedContainer().BaseID
    // en = "Unit.RF.NecromancerWithBodyguardsOrc"
    // identificador con puntos
    // FILE: mod_reforged\dynamic_spawns\unit_blocks\southern_blocks.nut
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.Conscript"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.Conscript_Polearm"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.Assassin"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.Officer"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.Gunner"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.Mortar"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.Engineer"
    // identificador con puntos
    // FILE: mod_reforged\dynamic_spawns\unit_blocks\undead_blocks.nut
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.SkeletonLight"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.SkeletonMedium"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.RF_SkeletonMediumElite"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.SkeletonMediumPolearm"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.RF_SkeletonMediumElitePolearm"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.SkeletonHeavy"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.RF_SkeletonHeavyElite"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.SkeletonPriestP"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.SkeletonPriestPP"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.Vampire"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.RF_VampireLord"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.RF_SkeletonDecanus"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.RF_SkeletonCenturion"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.RF_SkeletonLegatus"
    // identificador con puntos
    // FILE: mod_reforged\dynamic_spawns\unit_blocks\zombie_blocks.nut
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.Zombie"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.ZombieYeoman"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.ZombieKnight"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.RF_ZombieHero"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.ZombieNomad"
    // identificador con puntos
    // context: unitBlocks.ID
    // en = "UnitBlock.RF.ZombieElite"
    // identificador con puntos
    // context: unitBlocks.ID
    // en = "UnitBlock.RF.ZombieSouthern"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.RF_ZombieOrcYoung"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.RF_ZombieOrcBerserker"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.RF_ZombieOrcWarrior"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.RF_ZombieOrcWarlord"
    // identificador con puntos
    // context: unitBlocks.ID
    // en = "UnitBlock.RF.Necromancer"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.Necromancer"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.NecromancerWithBodyguardsNomad"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.ZombieBodyguard"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.ZombieYeomanBodyguard"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.ZombieKnightBodyguard"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.RF_ZombieHeroBodyguard"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.ZombieNomadBodyguard"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.RF_ZombieOrcYoungBodyguard"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.RF_ZombieOrcWarriorBodyguard"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.Ghost"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.RF_Hollenhund"
    // identificador con puntos
    // context: unitBlocks.DynamicDefs.Units.BaseID
    // en = "Unit.RF.RF_Banshee"
    // identificador con puntos
    // FILE: mod_reforged\dynamic_spawns\units\bandit_units.nut
    // en = "Wardog"
    // en base_es
    // FILE: mod_reforged\dynamic_spawns\units\barbarian_units.nut
    // en = "Warhound"
    // en base_es
    // FILE: mod_reforged\dynamic_spawns\units\beast_units.nut
    // en = "Direwolf"
    // en base_es
    // context: units.Troop
    {
        en = "DirewolfHIGH"
        es = ""
    }
    // context: units.Troop
    {
        en = "GhoulLOW"
        es = ""
    }
    // context: units.Troop
    {
        en = "Ghoul"
        es = "Necrófago"
    }
    // context: units.Troop
    {
        en = "GhoulHIGH"
        es = ""
    }
    // context: units.Troop
    {
        en = "Spider"
        es = ""
    }
    // en = "Alp"
    // en base_es
    // en = "Schrat"
    // en base_es
    // context: units.ID
    // en = "Unit.RF.Kraken"
    // identificador con puntos
    // en = "Kraken"
    // en base_es
    // en = "Hyena"
    // en base_es
    // context: units.Troop
    {
        en = "HyenaHIGH"
        es = ""
    }
    // en = "Serpent"
    // en base_es
    // en = "Hexe"
    // en base_es
    // FILE: mod_reforged\dynamic_spawns\units\draugr_units.nut
    // context: units.ID
    // en = "Unit.RF.RF_DraugrHuskarlBodyguard"
    // identificador con puntos
    // FILE: mod_reforged\dynamic_spawns\units\human_units.nut
    // en = "Peasant"
    // en base_es
    // context: units.ID
    // en = "Unit.RF.NorthernSlave"
    // identificador con puntos
    // en = "Mercenary"
    // en base_es
    // en = "Swordmaster"
    // en base_es
    // FILE: mod_reforged\dynamic_spawns\units\noble_units.nut
    // en = "Footman"
    // en base_es
    // en = "Billman"
    // en base_es
    // en = "Arbalester"
    // en base_es
    // en = "Sergeant"
    // en base_es
    // en = "Greatsword"
    // en base_es
    // en = "Knight"
    // en base_es
    // context: units.StaticDefs.Units.BaseID
    // en = "Unit.RF.RF_Squire"
    // identificador con puntos
    // context: units.StaticDefs.Units.BaseID
    // en = "Unit.RF.RF_HeraldsBodyguard"
    // identificador con puntos
    // FILE: mod_reforged\dynamic_spawns\units\nomad_units.nut
    // en = "Executioner"
    // en base_es
    // FILE: mod_reforged\dynamic_spawns\units\southern_units.nut
    // en = "Conscript"
    // en base_es
    // en = "Officer"
    // en base_es
    // en = "Gunner"
    // en base_es
    // en = "Engineer"
    // en base_es
    // en = "Mortar"
    // en base_es
    // en = "Assassin"
    // en base_es
    // context: units.Troop
    {
        en = "Slave"
        es = ""
    }
    // FILE: mod_reforged\dynamic_spawns\units\undead_units.nut
    // en = "Vampire"
    // en base_es
    // context: units.ID
    // en = "Unit.RF.SkeletonPriest"
    // identificador con puntos
    // FILE: mod_reforged\dynamic_spawns\units\zombie_units.nut
    // context: units.Troop
    {
        en = "Zombie"
        es = "Zombi"
    }
    // en = "Ghost"
    // en base_es
    // FILE: mod_reforged\hooks\ambitions\ambition.nut
    // context: ambition.q.getButtonTooltip.getButtonTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeValue(this.getRenownOnSuccess(), {AddSign = true}) + " [Renown|Concept.BusinessReputation]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeValue(this.getRenownOnSuccess(), {AddSign=true})> [Renown|Concept.BusinessReputation]"
        es = ""
    }
    // FILE: mod_reforged\hooks\config\character.nut
    // context: ::Const.RF_ActionPointsStateName
    {
        en = "Spent"
        es = ""
    }
    // context: ::Const.RF_ActionPointsStateName
    {
        en = "Slowing Down"
        es = ""
    }
    // context: ::Const.RF_ActionPointsStateName
    {
        en = "Measured"
        es = ""
    }
    // context: ::Const.RF_ActionPointsStateName
    {
        en = "Primed"
        es = ""
    }
    // FILE: mod_reforged\hooks\config\character_heads.nut
    // en = "grey"
    // en = "black"
    // FILE: mod_reforged\hooks\config\character_names.nut
    // context: ::Const.Strings.RF_BansheeNames
    {
        en = "Sybilla"
        es = ""
    }
    // context: ::Const.Strings.RF_BansheeNames
    {
        en = "Elsbeth"
        es = ""
    }
    // context: ::Const.Strings.RF_BansheeNames
    {
        en = "Roheline"
        es = ""
    }
    // context: ::Const.Strings.RF_BansheeNames
    {
        en = "Velda"
        es = ""
    }
    // context: ::Const.Strings.RF_BansheeNames
    {
        en = "Gertrun"
        es = ""
    }
    // context: ::Const.Strings.RF_BansheeNames
    {
        en = "Brida"
        es = "Brida"
    }
    // context: ::Const.Strings.RF_BansheeNames
    {
        en = "Marga"
        es = ""
    }
    // context: ::Const.Strings.RF_BansheeNames
    {
        en = "Elswin"
        es = ""
    }
    // en = "Hilda"
    // en base_es
    // context: ::Const.Strings.RF_BansheeNames
    {
        en = "Freya"
        es = ""
    }
    // context: ::Const.Strings.RF_BansheeNames
    {
        en = "Mechthild"
        es = "Mechthild"
    }
    // en = "Brunhild"
    // en base_es
    // context: ::Const.Strings.RF_BansheeNames
    {
        en = "Kunigunde"
        es = "Kunigunde"
    }
    // context: ::Const.Strings.RF_BansheeNames
    {
        en = "Ursula"
        es = "Ursula"
    }
    // context: ::Const.Strings.RF_BansheeNames
    {
        en = "Margarethe"
        es = ""
    }
    // en = "Gudrun"
    // en base_es
    // context: ::Const.Strings.RF_BansheeNames
    {
        en = "Isolde"
        es = ""
    }
    // context: more.push()
    {
        // more.push("Lady " + n);
        mode = "pattern"
        en = "Lady <n>"
        es = ""
    }
    // context: more.push()
    {
        // more.push("Mother " + n);
        mode = "pattern"
        en = "Mother <n>"
        es = ""
    }
    // context: more.push()
    {
        // more.push("Old " + n);
        mode = "pattern"
        en = "Old <n>"
        es = ""
    }
    // context: more.push()
    {
        // more.push("Dame " + n )
        mode = "pattern"
        en = "Dame <n>"
        es = ""
    }
    // context: ::Const.Strings.RF_BansheeTitles
    {
        en = "the Unmourned"
        es = ""
    }
    // context: ::Const.Strings.RF_BansheeTitles
    {
        en = "of the Ruined Womb"
        es = ""
    }
    // context: ::Const.Strings.RF_BansheeTitles
    {
        en = "the Severed"
        es = ""
    }
    // en = "the Hollow"
    // en base_es
    // en = "the Unburied"
    // en base_es
    // context: ::Const.Strings.RF_BansheeTitles
    {
        en = "the Widow"
        es = ""
    }
    // context: ::Const.Strings.RF_BansheeTitles
    {
        en = "the Mourner"
        es = ""
    }
    // context: ::Const.Strings.RF_BansheeTitles
    {
        en = "the Dirgewife"
        es = ""
    }
    // context: ::Const.Strings.RF_BansheeTitles
    {
        en = "the Screaming Matron"
        es = ""
    }
    // context: ::Const.Strings.RF_BansheeTitles
    {
        en = "the Loveless"
        es = ""
    }
    // context: ::Const.Strings.RF_BansheeTitles
    {
        en = "the Vowless"
        es = ""
    }
    // context: ::Const.Strings.RF_BansheeTitles
    {
        en = "the Veiled"
        es = ""
    }
    // context: ::Const.Strings.RF_VampireLordNames
    {
        en = "Cynfael"
        es = ""
    }
    // context: ::Const.Strings.RF_VampireLordNames
    {
        en = "Duradel"
        es = ""
    }
    // context: ::Const.Strings.RF_VampireLordNames
    {
        en = "Auberon"
        es = ""
    }
    // context: ::Const.Strings.RF_VampireLordNames
    {
        en = "Lestat"
        es = ""
    }
    // context: ::Const.Strings.RF_VampireLordNames
    {
        en = "Ichabod"
        es = ""
    }
    // context: ::Const.Strings.RF_VampireLordNames
    {
        en = "Mortas"
        es = ""
    }
    // context: ::Const.Strings.RF_VampireLordNames
    {
        en = "Draven"
        es = ""
    }
    // context: ::Const.Strings.RF_VampireLordNames
    {
        en = "Dregan"
        es = ""
    }
    // context: ::Const.Strings.RF_VampireLordNames
    {
        en = "Zadimus"
        es = ""
    }
    // context: ::Const.Strings.RF_VampireLordNames
    {
        en = "Malachi"
        es = ""
    }
    // context: ::Const.Strings.RF_VampireLordNames
    {
        en = "Davorin"
        es = ""
    }
    // context: ::Const.Strings.RF_VampireLordNames
    {
        en = "Raphael"
        es = ""
    }
    // context: ::Const.Strings.RF_VampireLordNames
    {
        en = "Melchior"
        es = ""
    }
    // context: ::Const.Strings.RF_VampireLordNames
    {
        en = "Vladimir"
        es = ""
    }
    // context: ::Const.Strings.RF_VampireLordNames
    {
        en = "Zaros"
        es = ""
    }
    // context: ::Const.Strings.RF_VampireLordNames
    {
        en = "Orpheus"
        es = ""
    }
    // en = "the Impaler"
    // en base_es
    // context: ::Const.Strings.RF_VampireLordTitles
    {
        en = "the Immortal"
        es = "el Inmortal"
    }
    // context: ::Const.Strings.RF_VampireLordTitles
    {
        en = "the Everliving"
        es = ""
    }
    // en = "the Bloodletter"
    // en base_es
    // context: ::Const.Strings.RF_VampireLordTitles
    {
        en = "the Deathless"
        es = ""
    }
    // context: ::Const.Strings.RF_VampireLordTitles
    {
        en = "the Crimson"
        es = ""
    }
    // en = "the Scourge"
    // en base_es
    // context: ::Const.Strings.RF_VampireLordTitles
    {
        en = "the Nightmare"
        es = ""
    }
    // context: ::Const.Strings.RF_VampireLordTitles
    {
        en = "the Terror"
        es = ""
    }
    // context: ::Const.Strings.RF_VampireLordTitles
    {
        en = "the Devil"
        es = ""
    }
    // context: ::Const.Strings.RF_VampireLordTitles
    {
        en = "the Fiend"
        es = ""
    }
    // context: ::Const.Strings.RF_VampireLordTitles
    {
        en = "the Demon"
        es = ""
    }
    // context: ::Const.Strings.RF_VampireLordTitles
    {
        en = "the Sadist"
        es = ""
    }
    // context: ::Const.Strings.RF_VampireLordTitles
    {
        en = "the Vicious"
        es = ""
    }
    // en = "the Returned"
    // en base_es
    // en = "the Restorator"
    // en base_es
    // en = "the Ancient"
    // en base_es
    // en = "the Destroyer"
    // en base_es
    // en = "the Herald"
    // en base_es
    // en = "the Unearthed"
    // en base_es
    // en = "the Honored"
    // en base_es
    // en = "the Defender"
    // en base_es
    // en = "the Glorious"
    // en base_es
    // en = "the Favored"
    // en base_es
    // context: ::Const.Strings.RF_ManAtArmsTitles
    {
        en = "the Bull of %factionname%"
        es = ""
    }
    // context: ::Const.Strings.RF_ManAtArmsTitles
    {
        en = "the Shield of %factionname%"
        es = ""
    }
    // context: ::Const.Strings.RF_ManAtArmsTitles
    {
        en = "the Sword of %factionname%"
        es = ""
    }
    // context: ::Const.Strings.RF_ManAtArmsTitles
    {
        en = "the Hammer of %factionname% "
        es = ""
    }
    // context: ::Const.Strings.RF_ManAtArmsTitles
    {
        en = "the Hero of %factionname% "
        es = ""
    }
    // en = "the Butcher"
    // en base_es
    // en = "the Ox"
    // en base_es
    // en = "the Bear"
    // en base_es
    // en = "the Proud"
    // en base_es
    // en = "the Hero"
    // en base_es
    // en = "the Brave"
    // en base_es
    // en = "Steelwielder"
    // en base_es
    // en = "Orcslayer"
    // en base_es
    // context: ::Const.Strings.RF_ManAtArmsTitles
    {
        en = "the Greenskins' Bane"
        es = ""
    }
    // en = "the Crusader"
    // en base_es
    // context: ::Const.Strings.RF_ManAtArmsTitles
    {
        en = "the Indestructable"
        es = ""
    }
    // context: ::Const.Strings.RF_ManAtArmsTitles
    {
        en = "the Bitter Blade"
        es = ""
    }
    // context: ::Const.Strings.RF_ManAtArmsTitles
    {
        en = "Bittersteel"
        es = ""
    }
    // en = "the Lion"
    // en base_es
    // context: ::Const.Strings.RF_ManAtArmsTitles
    {
        en = "the Courageous"
        es = ""
    }
    // context: ::Const.Strings.RF_ManAtArmsTitles
    {
        en = "Brightblade"
        es = ""
    }
    // context: ::Const.Strings.RF_ManAtArmsTitles
    {
        en = "the Gallant"
        es = ""
    }
    // context: ::Const.Strings.RF_ManAtArmsTitles
    {
        en = "the Oathkeeper"
        es = ""
    }
    // en = "the Undefeated"
    // en base_es
    // context: ::Const.Strings.RF_ManAtArmsTitles
    {
        en = "Ironborn"
        es = ""
    }
    // en = "the Wolf"
    // en base_es
    // en = "the Quick"
    // en base_es
    // en = "Quickblade"
    // en base_es
    // context: ::Const.Strings.RF_FencerTitles
    {
        en = "the Thorn"
        es = ""
    }
    // context: ::Const.Strings.RF_FencerTitles
    {
        en = "the Heartpiercer"
        es = ""
    }
    // context: ::Const.Strings.RF_FencerTitles
    {
        en = "the Skewer"
        es = ""
    }
    // en = "Longblade"
    // en base_es
    // en = "the Falcon"
    // en base_es
    // en = "the Hawk"
    // en base_es
    // en = "the Eagle"
    // en base_es
    // context: ::Const.Strings.RF_FencerTitles
    {
        en = "the Blade of %factionname% "
        es = ""
    }
    // context: ::Const.Strings.RF_FencerTitles
    {
        en = "the Singing Blade"
        es = ""
    }
    // context: ::Const.Strings.RF_ZweihanderTitles
    {
        en = "the Greenskin's Bane"
        es = ""
    }
    // context: ::Const.Strings.RF_ZweihanderTitles
    {
        en = "the Whirlwind"
        es = ""
    }
    // context: ::Const.Strings.RF_ZweihanderTitles
    {
        en = "the Tempest"
        es = ""
    }
    // context: ::Const.Strings.RF_ZweihanderTitles
    {
        en = "Coldsteel"
        es = ""
    }
    // context: ::Const.Strings.RF_DraugrNames
    {
        en = "Skarn"
        es = ""
    }
    // context: ::Const.Strings.RF_DraugrNames
    {
        en = "Hrod"
        es = ""
    }
    // context: ::Const.Strings.RF_DraugrNames
    {
        en = "Varr"
        es = ""
    }
    // context: ::Const.Strings.RF_DraugrNames
    {
        en = "Keld"
        es = ""
    }
    // context: ::Const.Strings.RF_DraugrNames
    {
        en = "Rask"
        es = ""
    }
    // context: ::Const.Strings.RF_DraugrNames
    {
        en = "Uld"
        es = ""
    }
    // context: ::Const.Strings.RF_DraugrNames
    {
        en = "Threg"
        es = ""
    }
    // context: ::Const.Strings.RF_DraugrNames
    {
        en = "Morn"
        es = ""
    }
    // context: ::Const.Strings.RF_DraugrNames
    {
        en = "Grith"
        es = "Grith"
    }
    // context: ::Const.Strings.RF_DraugrNames
    {
        en = "Jarnh"
        es = ""
    }
    // context: ::Const.Strings.RF_DraugrNames
    {
        en = "Valk"
        es = ""
    }
    // context: ::Const.Strings.RF_DraugrNames
    {
        en = "Husk"
        es = "Cascarón"
    }
    // context: ::Const.Strings.RF_DraugrNames
    {
        en = "Dreng"
        es = ""
    }
    // context: ::Const.Strings.RF_DraugrNames
    {
        en = "Orm"
        es = "Orm"
    }
    // context: ::Const.Strings.RF_DraugrNames
    {
        en = "Ruun"
        es = ""
    }
    // context: ::Const.Strings.RF_DraugrNames
    {
        en = "Kael"
        es = ""
    }
    // context: ::Const.Strings.RF_DraugrNames
    {
        en = "Fjor"
        es = ""
    }
    // context: ::Const.Strings.RF_DraugrNames
    {
        en = "Stenn"
        es = ""
    }
    // context: ::Const.Strings.RF_DraugrNames
    {
        en = "Yr"
        es = ""
    }
    // context: ::Const.Strings.RF_DraugrNames
    {
        en = "Kroth"
        es = ""
    }
    // context: ::Const.Strings.RF_DraugrNames
    {
        en = "Hrimr"
        es = ""
    }
    // context: ::Const.Strings.RF_DraugrNames
    {
        en = "Bal"
        es = ""
    }
    // context: ::Const.Strings.RF_DraugrNames
    {
        en = "Skeldr"
        es = ""
    }
    // context: ::Const.Strings.RF_DraugrNames
    {
        en = "Vor"
        es = ""
    }
    // context: ::Const.Strings.RF_DraugrNames
    {
        en = "Dagrun"
        es = "Dagrun"
    }
    // context: ::Const.Strings.RF_DraugrNames
    {
        en = "Karn"
        es = ""
    }
    // context: ::Const.Strings.RF_DraugrNames
    {
        en = "Ulth"
        es = ""
    }
    // context: ::Const.Strings.RF_DraugrNames
    {
        en = "Reth"
        es = ""
    }
    // context: ::Const.Strings.RF_DraugrNames
    {
        en = "Brann"
        es = ""
    }
    // context: ::Const.Strings.RF_DraugrNames
    {
        en = "Gol"
        es = ""
    }
    // context: ::Const.Strings.RF_DraugrTitles
    {
        en = "the Barrowbound"
        es = ""
    }
    // context: ::Const.Strings.RF_DraugrTitles
    {
        en = "the Unburned"
        es = ""
    }
    // context: ::Const.Strings.RF_DraugrTitles
    {
        en = "the Hill Watcher"
        es = ""
    }
    // context: ::Const.Strings.RF_DraugrTitles
    {
        en = "the Stone Sworn"
        es = ""
    }
    // context: ::Const.Strings.RF_DraugrTitles
    {
        en = "the Last of His Kin"
        es = ""
    }
    // context: ::Const.Strings.RF_DraugrTitles
    {
        en = "the Cold Eyed"
        es = ""
    }
    // context: ::Const.Strings.RF_DraugrTitles
    {
        en = "the Cairn King"
        es = ""
    }
    // context: ::Const.Strings.RF_DraugrTitles
    {
        en = "the Silent Champion"
        es = ""
    }
    // context: ::Const.Strings.RF_DraugrTitles
    {
        en = "the Frostbound"
        es = ""
    }
    // context: ::Const.Strings.RF_DraugrTitles
    {
        en = "the Frost Held"
        es = ""
    }
    // context: ::Const.Strings.RF_DraugrTitles
    {
        en = "the Tomb Lord"
        es = ""
    }
    // context: ::Const.Strings.RF_DraugrTitles
    {
        en = "the Ever Waking"
        es = ""
    }
    // context: ::Const.Strings.RF_DraugrTitles
    {
        en = "the Barrow Lord"
        es = ""
    }
    // context: ::Const.Strings.RF_DraugrTitles
    {
        en = "the Bone Crowned"
        es = ""
    }
    // context: ::Const.Strings.RF_DraugrTitles
    {
        en = "the Sleepless"
        es = ""
    }
    // context: ::Const.Strings.RF_DraugrTitles
    {
        en = "the Grave Kept"
        es = ""
    }
    // context: ::Const.Strings.RF_DraugrTitles
    {
        en = "the Kinbound"
        es = ""
    }
    // context: ::Const.Strings.RF_DraugrTitles
    {
        en = "the Remembered"
        es = ""
    }
    // context: ::Const.Strings.RF_DraugrTitles
    {
        en = "the Unresting"
        es = ""
    }
    // context: ::Const.Strings.RF_DraugrTitles
    {
        en = "the Stone Blooded"
        es = ""
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Agnar"
        es = ""
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Alard"
        es = ""
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Alaric"
        es = ""
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Albert"
        es = "Albert"
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Albterus"
        es = ""
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Aldwin"
        es = ""
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Ansgar"
        es = "Ansgar"
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Badulf"
        es = ""
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Baldarich"
        es = "Baldarich"
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Baldo"
        es = ""
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Baldovin"
        es = ""
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Baldwin"
        es = "Baldwin"
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Baranor"
        es = ""
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Bertilo"
        es = ""
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Bjorn"
        es = ""
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Brando"
        es = ""
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Burchard"
        es = "Burchard"
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Carolus"
        es = ""
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Cenric"
        es = ""
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Conrad"
        es = ""
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Dagfinn"
        es = ""
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Dunstan"
        es = "Dunstan"
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Eckhart"
        es = ""
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Edgar"
        es = ""
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Egino"
        es = ""
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Elof"
        es = ""
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Emelrich"
        es = "Emelrich"
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Eswig"
        es = ""
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Faramund"
        es = ""
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Farvald"
        es = ""
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Filibert"
        es = "Filibert"
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Franco"
        es = ""
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Friduhelm"
        es = ""
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Gaufrid"
        es = "Gaufrid"
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Gautvin"
        es = ""
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Gerbold"
        es = ""
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Gilbert"
        es = "Gilbert"
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Giselbert"
        es = "Giselbert"
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Gismund"
        es = ""
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Godric"
        es = ""
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Grimm"
        es = "Grimm"
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Hadubert"
        es = ""
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Hagano"
        es = ""
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Harold"
        es = "Harold"
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Hartwin"
        es = ""
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Heidrich"
        es = ""
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Helmfried"
        es = ""
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Helmo"
        es = ""
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Helmut"
        es = ""
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Herman"
        es = "Herman"
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Kuno"
        es = "Kuno"
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Lambert"
        es = "Lambert"
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Landulf"
        es = ""
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Lanzo"
        es = ""
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Leofric"
        es = "Leofric"
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Leonard"
        es = ""
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Leudagar"
        es = ""
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Leuthar"
        es = ""
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Leutwin"
        es = ""
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Manno"
        es = ""
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Meino"
        es = ""
    }
    // en = "Meinrad"
    // en base_es
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Milo"
        es = "Milo"
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Norbert"
        es = "Norbert"
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Odo"
        es = "Odo"
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Olvir"
        es = ""
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Oswin"
        es = ""
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Pipin"
        es = ""
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Randulf"
        es = ""
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Regin"
        es = ""
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Reinald"
        es = ""
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Reinhard"
        es = "Reinhard"
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Richard"
        es = "Richard"
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Roland"
        es = "Roland"
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Sigimar"
        es = ""
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Silvan"
        es = ""
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Siward"
        es = "Siward"
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Svenn"
        es = ""
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Theo"
        es = ""
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Theodar"
        es = ""
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Thiemo"
        es = ""
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Valdemar"
        es = "Valdemar"
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Veremund"
        es = ""
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Waldo"
        es = ""
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Waldomar"
        es = ""
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Walther"
        es = "Walther"
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Widald"
        es = ""
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Wido"
        es = "Wido"
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Wigand"
        es = ""
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Wighart"
        es = ""
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Wilfred"
        es = ""
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Wolfhart"
        es = ""
    }
    // context: ::Const.Strings.CharacterNames.extend()
    {
        en = "Wulfric"
        es = ""
    }
    // context: ::Const.Strings.SwordmasterTitles.extend()
    {
        en = "the Leopard"
        es = ""
    }
    // context: ::Const.Strings.SwordmasterTitles.extend()
    {
        en = "the Keen"
        es = ""
    }
    // context: ::Const.Strings.SwordmasterTitles.extend()
    {
        en = "Bladesage"
        es = ""
    }
    // context: ::Const.Strings.SwordmasterTitles.extend()
    {
        en = "the Duelist"
        es = ""
    }
    // context: ::Const.Strings.SwordmasterTitles.extend()
    {
        en = "the Iron Tempest"
        es = ""
    }
    // context: ::Const.Strings.SwordmasterTitles.extend()
    {
        en = "the Dancing Steel"
        es = ""
    }
    // context: ::Const.Strings.KnightNames.push()
    {
        // ::Const.Strings.KnightNames.push("Sir " + characterName);
        mode = "pattern"
        en = "Sir <characterName>"
        es = ""
    }
    // context: ::Const.Strings.RF_KnightAnointedNames.::Const.Strings.KnightNames.map().::String.replace()
    {
        en = "Sir"
        es = ""
    }
    // en = "Lord"
    // en base_es
    // en = "The Robber Baron"
    // en base_es
    // en = "the Fencer"
    // en base_es
    // en = "Bladedancer"
    // en base_es
    // context: ::Const.Strings.SouthernNames.extend()
    {
        en = "Adil"
        es = "Adil"
    }
    // context: ::Const.Strings.SouthernNames.extend()
    {
        en = "Akil"
        es = ""
    }
    // context: ::Const.Strings.SouthernNames.extend()
    {
        en = "Akram"
        es = ""
    }
    // context: ::Const.Strings.SouthernNames.extend()
    {
        en = "Amin"
        es = ""
    }
    // context: ::Const.Strings.SouthernNames.extend()
    {
        en = "Anwar"
        es = ""
    }
    // context: ::Const.Strings.SouthernNames.extend()
    {
        en = "Asim"
        es = "Asim"
    }
    // context: ::Const.Strings.SouthernNames.extend()
    {
        en = "Badr"
        es = "Badr"
    }
    // context: ::Const.Strings.SouthernNames.extend()
    {
        en = "Bashir"
        es = "Bashir"
    }
    // context: ::Const.Strings.SouthernNames.extend()
    {
        en = "Fahad"
        es = ""
    }
    // context: ::Const.Strings.SouthernNames.extend()
    {
        en = "Faisal"
        es = "Faisal"
    }
    // context: ::Const.Strings.SouthernNames.extend()
    {
        en = "Farid"
        es = ""
    }
    // context: ::Const.Strings.SouthernNames.extend()
    {
        en = "Ghassan"
        es = ""
    }
    // context: ::Const.Strings.SouthernNames.extend()
    {
        en = "Habib"
        es = ""
    }
    // context: ::Const.Strings.SouthernNames.extend()
    {
        en = "Hadi"
        es = ""
    }
    // context: ::Const.Strings.SouthernNames.extend()
    {
        en = "Hakim"
        es = ""
    }
    // context: ::Const.Strings.SouthernNames.extend()
    {
        en = "Harith"
        es = ""
    }
    // context: ::Const.Strings.SouthernNames.extend()
    {
        en = "Idris"
        es = "Idris"
    }
    // context: ::Const.Strings.SouthernNames.extend()
    {
        en = "Ihsan"
        es = ""
    }
    // context: ::Const.Strings.SouthernNames.extend()
    {
        en = "Imad"
        es = ""
    }
    // context: ::Const.Strings.SouthernNames.extend()
    {
        en = "Imran"
        es = ""
    }
    // context: ::Const.Strings.SouthernNames.extend()
    {
        en = "Ishaq"
        es = ""
    }
    // context: ::Const.Strings.SouthernNames.extend()
    {
        en = "Jafar"
        es = ""
    }
    // context: ::Const.Strings.SouthernNames.extend()
    {
        en = "Jamal"
        es = ""
    }
    // context: ::Const.Strings.SouthernNames.extend()
    {
        en = "Jibril"
        es = "Jibril"
    }
    // context: ::Const.Strings.SouthernNames.extend()
    {
        en = "Karim"
        es = ""
    }
    // context: ::Const.Strings.SouthernNames.extend()
    {
        en = "Khalid"
        es = "Khalid"
    }
    // context: ::Const.Strings.SouthernNames.extend()
    {
        en = "Khalil"
        es = "Khalil"
    }
    // context: ::Const.Strings.SouthernNames.extend()
    {
        en = "Latif"
        es = "Latif"
    }
    // context: ::Const.Strings.SouthernNames.extend()
    {
        en = "Layth"
        es = ""
    }
    // context: ::Const.Strings.SouthernNames.extend()
    {
        en = "Mahdi"
        es = "Mahdi"
    }
    // context: ::Const.Strings.SouthernNames.extend()
    {
        en = "Mahir"
        es = ""
    }
    // context: ::Const.Strings.SouthernNames.extend()
    {
        en = "Marwan"
        es = ""
    }
    // context: ::Const.Strings.SouthernNames.extend()
    {
        en = "Munir"
        es = ""
    }
    // context: ::Const.Strings.SouthernNames.extend()
    {
        en = "Nadir"
        es = ""
    }
    // context: ::Const.Strings.SouthernNames.extend()
    {
        en = "Najeeb"
        es = ""
    }
    // context: ::Const.Strings.SouthernNames.extend()
    {
        en = "Naji"
        es = ""
    }
    // context: ::Const.Strings.SouthernNames.extend()
    {
        en = "Nawfal"
        es = ""
    }
    // context: ::Const.Strings.SouthernNames.extend()
    {
        en = "Qadir"
        es = "Qadir"
    }
    // context: ::Const.Strings.SouthernNames.extend()
    {
        en = "Qasim"
        es = ""
    }
    // context: ::Const.Strings.SouthernNames.extend()
    {
        en = "Qays"
        es = ""
    }
    // context: ::Const.Strings.SouthernNames.extend()
    {
        en = "Rafiq"
        es = "Rafiq"
    }
    // context: ::Const.Strings.SouthernNames.extend()
    {
        en = "Saad"
        es = ""
    }
    // context: ::Const.Strings.SouthernNames.extend()
    {
        en = "Safwan"
        es = ""
    }
    // context: ::Const.Strings.SouthernNames.extend()
    {
        en = "Salah"
        es = ""
    }
    // context: ::Const.Strings.SouthernNames.extend()
    {
        en = "Salim"
        es = "Salim"
    }
    // context: ::Const.Strings.SouthernNames.extend()
    {
        en = "Samir"
        es = "Samir"
    }
    // context: ::Const.Strings.SouthernNames.extend()
    {
        en = "Suhayl"
        es = ""
    }
    // context: ::Const.Strings.SouthernNames.extend()
    {
        en = "Talib"
        es = "Talib"
    }
    // context: ::Const.Strings.SouthernNames.extend()
    {
        en = "Thabit"
        es = ""
    }
    // context: ::Const.Strings.SouthernNames.extend()
    {
        en = "Wahid"
        es = "Wahid"
    }
    // context: ::Const.Strings.SouthernNames.extend()
    {
        en = "Waqas"
        es = ""
    }
    // context: ::Const.Strings.SouthernNames.extend()
    {
        en = "Yasir"
        es = ""
    }
    // context: ::Const.Strings.SouthernNames.extend()
    {
        en = "Zafar"
        es = ""
    }
    // context: ::Const.Strings.SouthernNames.extend()
    {
        en = "Zayd"
        es = ""
    }
    // context: ::Const.Strings.SouthernNames.extend()
    {
        en = "Zeeshan"
        es = ""
    }
    // context: ::Const.Strings.SouthernNames.extend()
    {
        en = "Ziyad"
        es = ""
    }
    // context: ::Const.Strings.SouthernNames.extend()
    {
        en = "Zuhayr"
        es = ""
    }
    // context: ::Const.Strings.SouthernNames.extend()
    {
        en = "Zahid"
        es = ""
    }
    // context: ::Const.Strings.SouthernNames.extend()
    {
        en = "Zubayr"
        es = ""
    }
    // context: ::Const.Strings.SouthernNamesLast.push()
    {
        // ::Const.Strings.SouthernNamesLast.push("Ibn " + name);
        mode = "pattern"
        en = "Ibn <name>"
        es = ""
    }
    // context: ::Const.Strings.SouthernNamesLast.push()
    {
        // ::Const.Strings.SouthernNamesLast.push("Al-" + name);
        mode = "pattern"
        en = "Al-<name>"
        es = ""
    }
    // context: ::Const.Strings.SouthernOfficerTitles.push()
    {
        // ::Const.Strings.SouthernOfficerTitles.push("Al-" + name + " Ibn " + ::MSU.Array.rand(::Const.Strings.SouthernNames));
        mode = "pattern"
        en = "Al-<name> Ibn <::MSU.Array.rand(::Const.Strings.SouthernNames)>"
        es = ""
    }
    // FILE: mod_reforged\hooks\config\faction_bandits.nut
    // context: ::Reforged.Entities.addEntity()
    {
        en = "Brigand Pillager"
        es = ""
    }
    // context: ::Reforged.Entities.addEntity()
    {
        en = "Brigand Pillagers"
        es = ""
    }
    // en = "Brigand Marauder"
    // en base_es
    // en = "Brigand Marauders"
    // en base_es
    // context: ::Reforged.Entities.addEntity()
    {
        en = "Brigand Vandal"
        es = ""
    }
    // context: ::Reforged.Entities.addEntity()
    {
        en = "Brigand Vandals"
        es = ""
    }
    // context: ::Reforged.Entities.addEntity()
    {
        en = "Brigand Outlaw"
        es = ""
    }
    // context: ::Reforged.Entities.addEntity()
    {
        en = "Brigand Outlaws"
        es = ""
    }
    // context: ::Reforged.Entities.addEntity()
    {
        en = "Brigand Highwayman"
        es = ""
    }
    // context: ::Reforged.Entities.addEntity()
    {
        en = "Brigand Highwaymen"
        es = ""
    }
    // context: ::Reforged.Entities.addEntity()
    {
        en = "Brigand Sharpshooter"
        es = ""
    }
    // context: ::Reforged.Entities.addEntity()
    {
        en = "Brigand Sharpshooters"
        es = ""
    }
    // en = "Robber Baron"
    // en base_es
    // context: ::Reforged.Entities.addEntity()
    {
        en = "Robber Barons"
        es = "Barones ladrones"
    }
    // FILE: mod_reforged\hooks\config\faction_civilian.nut
    // en = "Oathbringer"
    // en base_es
    // FILE: mod_reforged\hooks\config\faction_military.nut
    // context: ::Reforged.Entities.addEntity()
    {
        en = "Heavy Footman"
        es = ""
    }
    // context: ::Reforged.Entities.addEntity()
    {
        en = "Heavy Footmen"
        es = ""
    }
    // context: ::Reforged.Entities.addEntity()
    {
        en = "Halberdier"
        es = "Alabardero"
    }
    // context: ::Reforged.Entities.addEntity()
    {
        en = "Halberdiers"
        es = "Alabarderos"
    }
    // context: ::Reforged.Entities.editEntity().::Const.Strings.EntityName[::Const.EntityType.Arbalester]
    {
        en = "Crossbowman"
        es = ""
    }
    // context: ::Reforged.Entities.editEntity().::Const.Strings.EntityNamePlural[::Const.EntityType.Arbalester]
    {
        en = "Crossbowmen"
        es = ""
    }
    // en = "Arbalesters"
    // en base_es
    // context: ::Reforged.Entities.addEntity()
    {
        en = "Man at Arms"
        es = ""
    }
    // context: ::Reforged.Entities.addEntity()
    {
        en = "Men at Arms"
        es = ""
    }
    // context: ::Reforged.Entities.addEntity()
    {
        en = "Fencer"
        es = "Esgrimista"
    }
    // context: ::Reforged.Entities.addEntity()
    {
        en = "Fencers"
        es = "Esgrimistas"
    }
    // context: ::Reforged.Entities.addEntity()
    {
        en = "Anointed Knight"
        es = ""
    }
    // context: ::Reforged.Entities.addEntity()
    {
        en = "Anointed Knights"
        es = ""
    }
    // en = "Squire"
    // en base_es
    // context: ::Reforged.Entities.addEntity()
    {
        en = "Squires"
        es = "Escuderos"
    }
    // context: ::Reforged.Entities.addEntity()
    {
        en = "Marshal"
        es = ""
    }
    // context: ::Reforged.Entities.addEntity()
    {
        en = "Marshals"
        es = ""
    }
    // context: ::Reforged.Entities.addEntity()
    {
        en = "Herald"
        es = ""
    }
    // context: ::Reforged.Entities.addEntity()
    {
        en = "Heralds"
        es = ""
    }
    // context: ::Reforged.Entities.addEntity()
    {
        en = "Herald's Bodyguard"
        es = ""
    }
    // context: ::Reforged.Entities.addEntity()
    {
        en = "Herald's Bodyguards"
        es = ""
    }
    // FILE: mod_reforged\hooks\config\faction_southern.nut
    // en = "Gladiator"
    // en base_es
    // FILE: mod_reforged\hooks\config\faction_undead.nut
    // context: ::Reforged.Entities.addEntity()
    {
        en = "Ancient Triarius"
        es = ""
    }
    // context: ::Reforged.Entities.addEntity()
    {
        en = "Ancient Triarii"
        es = ""
    }
    // context: ::Reforged.Entities.editEntity().::Const.Strings.EntityName[::Const.EntityType.SkeletonHeavy]
    {
        en = "Ancient Praetorian"
        es = ""
    }
    // context: ::Reforged.Entities.editEntity().::Const.Strings.EntityNamePlural[::Const.EntityType.SkeletonHeavy]
    {
        en = "Ancient Praetorians"
        es = ""
    }
    // en = "Ancient Honor Guard"
    // en base_es
    // en = "Ancient Honor Guards"
    // en base_es
    // context: ::Reforged.Entities.addEntity()
    {
        en = "Ancient Decanus"
        es = ""
    }
    // context: ::Reforged.Entities.addEntity()
    {
        en = "Ancient Decani"
        es = ""
    }
    // context: ::Reforged.Entities.addEntity()
    {
        en = "Ancient Centurion"
        es = ""
    }
    // context: ::Reforged.Entities.addEntity()
    {
        en = "Ancient Centurions"
        es = ""
    }
    // context: ::Reforged.Entities.addEntity()
    {
        en = "Ancient Legatus"
        es = ""
    }
    // context: ::Reforged.Entities.addEntity()
    {
        en = "Ancient Legati"
        es = ""
    }
    // context: ::Reforged.Entities.addEntity()
    {
        en = "Necrosavant Lord"
        es = "Señor necrosavante"
    }
    // context: ::Reforged.Entities.addEntity()
    {
        en = "Necrosavant Lords"
        es = "Señores necrosavantes"
    }
    // context: ::Reforged.Entities.addEntity()
    {
        en = "Barrowkin Thrall"
        es = ""
    }
    // context: ::Reforged.Entities.addEntity()
    {
        en = "Barrowkin Thralls"
        es = ""
    }
    // context: ::Reforged.Entities.addEntity()
    {
        en = "Barrowkin Drengr"
        es = ""
    }
    // context: ::Reforged.Entities.addEntity()
    {
        en = "Barrowkin Huskarl"
        es = ""
    }
    // context: ::Reforged.Entities.addEntity()
    {
        en = "Barrowkin Huskarls"
        es = ""
    }
    // context: ::Reforged.Entities.addEntity()
    {
        en = "Barrowkin Hero"
        es = ""
    }
    // context: ::Reforged.Entities.addEntity()
    {
        en = "Barrowkin Heroes"
        es = ""
    }
    // context: ::Reforged.Entities.addEntity()
    {
        en = "Barrow Seer"
        es = ""
    }
    // context: ::Reforged.Entities.addEntity()
    {
        en = "Barrow Seers"
        es = ""
    }
    // context: ::Reforged.Entities.editEntity().::Const.Strings.EntityName[::Const.EntityType.ZombieKnight]
    {
        en = "Fallen Knight"
        es = ""
    }
    // context: ::Reforged.Entities.editEntity().::Const.Strings.EntityNamePlural[::Const.EntityType.ZombieKnight]
    {
        en = "Fallen Knights"
        es = ""
    }
    // en = "Fallen Hero"
    // en base_es
    // en = "Fallen Heroes"
    // en base_es
    // context: ::Reforged.Entities.addEntity()
    {
        en = "Hollenhund"
        es = ""
    }
    // context: ::Reforged.Entities.addEntity()
    {
        en = "Hollenhunds"
        es = ""
    }
    // context: ::Reforged.Entities.addEntity()
    {
        en = "Klagmutter"
        es = ""
    }
    // context: ::Reforged.Entities.addEntity()
    {
        en = "Klagmutters"
        es = ""
    }
    // context: ::Reforged.Entities.addEntity()
    {
        en = "Wiederganger Orc Young"
        es = ""
    }
    // context: ::Reforged.Entities.addEntity()
    {
        en = "Wiederganger Orc Berserker"
        es = ""
    }
    // context: ::Reforged.Entities.addEntity()
    {
        en = "Wiederganger Orc Berserkers"
        es = ""
    }
    // context: ::Reforged.Entities.addEntity()
    {
        en = "Wiederganger Orc Warrior"
        es = ""
    }
    // context: ::Reforged.Entities.addEntity()
    {
        en = "Wiederganger Orc Warriors"
        es = ""
    }
    // context: ::Reforged.Entities.addEntity()
    {
        en = "Wiederganger Orc Warlord"
        es = ""
    }
    // context: ::Reforged.Entities.addEntity()
    {
        en = "Wiederganger Orc Warlords"
        es = ""
    }
    // FILE: mod_reforged\hooks\config\item_names.nut
    // en = "Bardiche"
    // en base_es
    // en = "Voulge"
    // en base_es
    // en = "Betrayer"
    // en base_es
    // context: ::Const.Strings.CrossbowNames.extend()
    {
        en = "Scorpion"
        es = ""
    }
    // context: ::Const.Strings.CrossbowNames.extend()
    {
        en = "Ironsight"
        es = ""
    }
    // context: ::Const.Strings.CrossbowNames.extend()
    {
        en = "Thunderbolt"
        es = ""
    }
    // context: ::Const.Strings.CrossbowNames.extend()
    {
        en = "Ravenshrike"
        es = ""
    }
    // context: ::Const.Strings.CrossbowNames.extend()
    {
        en = "Bloodbolt"
        es = ""
    }
    // context: ::Const.Strings.CrossbowNames.extend()
    {
        en = "Grimshot"
        es = ""
    }
    // context: ::Const.Strings.CrossbowNames.extend()
    {
        en = "Wyrmfang"
        es = ""
    }
    // context: ::Const.Strings.CrossbowNames.extend()
    {
        en = "Blackthorn"
        es = ""
    }
    // context: ::Const.Strings.CrossbowNames.extend()
    {
        en = "Stormbreaker"
        es = ""
    }
    // context: ::Const.Strings.CrossbowNames.extend()
    {
        en = "Steelwind"
        es = ""
    }
    // en = "Estoc"
    // en base_es
    // context: ::Const.Strings.HandgonneNames.extend()
    {
        en = "Deafener"
        es = ""
    }
    // context: ::Const.Strings.HandgonneNames.extend()
    {
        en = "Eisenknall"
        es = ""
    }
    // context: ::Const.Strings.HandgonneNames.extend()
    {
        en = "Volcano"
        es = ""
    }
    // context: ::Const.Strings.HandgonneNames.extend()
    {
        en = "Ironspark"
        es = ""
    }
    // context: ::Const.Strings.HandgonneNames.extend()
    {
        en = "Thundermuzzle"
        es = ""
    }
    // context: ::Const.Strings.HandgonneNames.extend()
    {
        en = "Stormfire"
        es = ""
    }
    // context: ::Const.Strings.HandgonneNames.extend()
    {
        en = "Inferno"
        es = ""
    }
    // context: ::Const.Strings.HandgonneNames.extend()
    {
        en = "Blazeburst"
        es = ""
    }
    // context: ::Const.Strings.LongaxeNames.extend()
    {
        en = "Culler"
        es = ""
    }
    // context: ::Const.Strings.SwordlanceNames.extend()
    {
        en = "Bloodmoon"
        es = ""
    }
    // context: ::Const.Strings.SwordlanceNames.extend()
    {
        en = "Ghoul's Bane"
        es = ""
    }
    // context: ::Const.Strings.SwordlanceNames.extend()
    {
        en = "Soulstrike"
        es = ""
    }
    // context: ::Const.Strings.SwordlanceNames.extend()
    {
        en = "Shadowreaper"
        es = ""
    }
    // context: ::Const.Strings.SwordlanceNames.extend()
    {
        en = "Death's Hand"
        es = ""
    }
    // context: ::Const.Strings.SwordlanceNames.extend()
    {
        en = "Grimharvest"
        es = ""
    }
    // context: ::Const.Strings.SwordlanceNames.extend()
    {
        en = "Bloodstorm"
        es = ""
    }
    // context: ::Const.Strings.SwordlanceNames.extend()
    {
        en = "Warbringer"
        es = ""
    }
    // context: ::Const.Strings.SwordlanceNames.extend()
    {
        en = "Deathwind"
        es = ""
    }
    // en = "Kriegsmesser"
    // en base_es
    // context: ::Const.Strings.WhipNames.extend()
    {
        en = "Slavedriver"
        es = ""
    }
    // context: ::Const.Strings.WhipNames.extend()
    {
        en = "Tendril"
        es = ""
    }
    // context: ::Const.Strings.WhipNames.extend()
    {
        en = "Vine"
        es = ""
    }
    // en = "Bloodletter"
    // en base_es
    // context: ::Const.Strings.WhipNames.extend()
    {
        en = "Spikelash"
        es = ""
    }
    // context: ::Const.Strings.WhipNames.extend()
    {
        en = "Thornwhip"
        es = "Látigo de espinas"
    }
    // context: ::Const.Strings.WhipNames.extend()
    {
        en = "Bloodlash"
        es = ""
    }
    // en = "Ripper"
    // en base_es
    // en = "Slicer"
    // en base_es
    // en = "Cutter"
    // en base_es
    // en = "Beheader"
    // en base_es
    // en = "Ravager"
    // en base_es
    // en = "Bloodspiller"
    // en base_es
    // en = "Bloodthirster"
    // en base_es
    // en = "Madness"
    // en base_es
    // en = "Carver"
    // en base_es
    // en = "War Cleaver"
    // en base_es
    // en = "Lacerator"
    // en base_es
    // en = "Mangler"
    // en base_es
    // en = "Gasher"
    // en base_es
    // en = "Mutilator"
    // en base_es
    // en = "Maimer"
    // en base_es
    // en = "Tormentor"
    // en base_es
    // en = "Render"
    // en base_es
    // en = "Beidhander"
    // en base_es
    // en = "Blade"
    // en base_es
    // en = "Slayer"
    // en base_es
    // en = "Vanquisher"
    // en base_es
    // en = "Calamity"
    // en base_es
    // en = "Fleshripper"
    // en base_es
    // en = "Fleshrender"
    // en base_es
    // en = "Slasher"
    // en base_es
    // en = "Sword"
    // en base_es
    // en = "Deathdealer"
    // en base_es
    // en = "Mercy"
    // en base_es
    // en = "Edge"
    // en base_es
    // en = "Warblade"
    // en base_es
    // en = "Oathkeeper"
    // en base_es
    // en = "Glimmer"
    // en base_es
    // en = "Reckoning"
    // en base_es
    // en = "Avenger"
    // en base_es
    // en = "Red Rivers"
    // en base_es
    // en = "Stinger"
    // en base_es
    // en = "Lightning"
    // en base_es
    // en = "Striker"
    // en base_es
    // en = "Razor"
    // en base_es
    // en = "Windblade"
    // en base_es
    // en = "Swiftblade"
    // en base_es
    // en = "Vengeance"
    // en base_es
    // en = "Honor"
    // en base_es
    // FILE: mod_reforged\hooks\config\items.nut
    // context: ::Const.Items.addNewItemType()
    {
        en = "Fencing Item"
        es = ""
    }
    // FILE: mod_reforged\hooks\config\rumors.nut
    // context: ::Const.Strings.LegendaryLocationAdjective
    {
        en = "overwhelming"
        es = ""
    }
    // context: ::Const.Strings.LegendaryLocationAdjective
    {
        en = "mystical"
        es = ""
    }
    // context: ::Const.Strings.LegendaryLocationAdjective
    {
        en = "mindblowing"
        es = ""
    }
    // context: ::Const.Strings.LegendaryLocationAdjective
    {
        en = "never before seen"
        es = ""
    }
    // context: ::Const.Strings.LegendaryLocationAdjective
    {
        en = "spectacular"
        es = ""
    }
    // context: ::Const.Strings.LegendaryLocationAdjective
    {
        en = "surreal"
        es = ""
    }
    // context: ::Const.Strings.RumorsUniqueLocation
    {
        en = "{I keep hearing talk | Some traveller mentioned something | Some pilgrim mentioned something} about a %legendaryLocationAdjective% {place | location} {%direction% from here | %distance% from here %terrain% }"
        es = ""
    }
    // context: ::Const.Strings.RumorsUniqueLocation
    {
        en = "{An explorer | A cartographer} just recently came by, said he found {a | some} %legendaryLocationAdjective% {place | location} %distance% from here {that he | } {called | named} %location%. If only some more details slipped out of his mouth..."
        es = ""
    }
    // context: ::Const.Strings.RumorsUniqueLocation
    {
        en = "{Some guy from %randomtown% | %randomname%} told me 'bout %location% the other day. He said it was {%direction% | %wrongDirection% | %wrongDirection%} from here. {But he was drunk so I wouldn't trust his word | I'm probably remembering it wrong}."
        es = ""
    }
    // context: ::Const.Strings.RumorsUniqueLocation
    {
        en = "There is an {urban | old} {tale | legend | story} about a {place | location} called %location%. {Some | Some folk} {say | insist} it's {%distance% from here %terrain% while others estimate it %wrongDistance% from here %wrongTerrain% | %wrongDistance% from here %wrongTerrain% while others estimate it %distance% from here %terrain%}."
        es = ""
    }
    // context: ::Const.Strings.RumorsUniqueLocation
    {
        en = "Just {the other day | yesterday | this morning} a drunk guy {was talking | came up} to me, said he {discovered | found | stumbled upon} {a | some} {place | location} called %location% on one of his adventures. First he claimed it was {%direction%, then he corrected himself saying it was %wrongDirection% | %wrongDirection%, then he corrected himself saying it was %direction%}. In the end he {insisted | swore} on it being {%direction% | %wrongDirection%}"
        es = ""
    }
    // context: ::Const.Strings.RumorsUniqueLocation
    {
        // "{Some | %randomname%s} kid told me {this | a} story {the other day | yesterday | this morning}. It was about {a | some} {place | location} {he calls | called} %location%. He told me it\'s supposed to be {%distance% | %wrongDistance%} to the {%direction% | %wrongDirection%} from here, {%terrain% | %wrongTerrain%}. You {know, I think that story is | believe any of this? Me neither, it\'s} a load of {horse | horse | horse | horse | unhold} shit."
        mode = "pattern"
        en = "{Some | %randomname%s} kid told me {this | a} story {the other day | yesterday | this morning}. It was about {a | some} {place | location} {he calls | called} %location%. He told me it's supposed to be {%distance% | %wrongDistance%} to the {%direction% | %wrongDirection%} from here, {%terrain% | %wrongTerrain%}. You {know, I think that story is | believe any of this? Me neither, it's} a load of {horse | horse | horse | horse | unhold} shit."
        es = ""
    }
    // FILE: mod_reforged\hooks\config\strings.nut
    // context: ::MSU.Table.merge().RF_Angler
    {
        en = "Angler"
        es = "Pescador"
    }
    // context: ::MSU.Table.merge().RF_BattleFervor
    {
        en = "Battle Fervor"
        es = "Fervor de batalla"
    }
    // context: ::MSU.Table.merge().RF_BackToBasics
    {
        en = "Back to Basics"
        es = "Volver a lo básico"
    }
    // context: ::MSU.Table.merge().RF_CalculatedStrikes
    {
        en = "Calculated Strikes"
        es = "Golpes calculados"
    }
    // context: ::MSU.Table.merge().RF_CheapTrick
    {
        en = "Cheap Trick"
        es = "Truco sucio"
    }
    // context: ::MSU.Table.merge().RF_Command
    {
        en = "Command"
        es = "Mando"
    }
    // context: ::MSU.Table.merge().RF_Skirmisher
    {
        en = "Skirmisher"
        es = "Hostigador"
    }
    // context: ::MSU.Table.merge().RF_BearDown
    {
        en = "Bear Down"
        es = "Presión implacable"
    }
    // context: ::MSU.Table.merge().RF_BestialVigor
    {
        en = "Bestial Vigor"
        es = "Vigor bestial"
    }
    // context: ::MSU.Table.merge().RF_BetweenTheEyes
    {
        en = "Between the Eyes"
        es = "Entre los ojos"
    }
    // context: ::MSU.Table.merge().RF_BetweenTheRibs
    {
        en = "Between the Ribs"
        es = "Entre las costillas"
    }
    // context: ::MSU.Table.merge().RF_Blitzkrieg
    {
        en = "Blitzkrieg"
        es = "Guerra relámpago"
    }
    // context: ::MSU.Table.merge().RF_Bloodlust
    {
        en = "Bloodlust"
        es = "Sed de sangre"
    }
    // context: ::MSU.Table.merge().RF_DeathDealer
    {
        en = "Death Dealer"
        es = "Sembrador de muerte"
    }
    // context: ::MSU.Table.merge().RF_Bolster
    {
        en = "Bolster"
        es = "Reforzar"
    }
    // context: ::MSU.Table.merge().RF_BoneBreaker
    {
        en = "Bone Breaker"
        es = "Quiebrahuesos"
    }
    // context: ::MSU.Table.merge().RF_Bully
    {
        en = "Bully"
        es = "Matón"
    }
    // en = "Bulwark"
    // en base_es
    // context: ::MSU.Table.merge().RF_Finesse
    {
        en = "Finesse"
        es = "Finura"
    }
    // context: ::MSU.Table.merge().RF_Centurion
    {
        en = "Centurion"
        es = "Centurión"
    }
    // context: ::MSU.Table.merge().RF_Combo
    {
        en = "Combo"
        es = "Combo"
    }
    // context: ::MSU.Table.merge().RF_ConcussiveStrikes
    {
        en = "Concussive Strikes"
        es = "Golpes conmocionantes"
    }
    // context: ::MSU.Table.merge().RF_Decanus
    {
        en = "Decanus"
        es = "Decano"
    }
    // context: ::MSU.Table.merge().RF_Decisive
    {
        en = "Decisive"
        es = "Decisivo"
    }
    // context: ::MSU.Table.merge().RF_DeepCuts
    {
        en = "Deep Cuts"
        es = "Cortes profundos"
    }
    // context: ::MSU.Table.merge().RF_DeepImpact
    {
        en = "Deep Impact"
        es = "Impacto profundo"
    }
    // context: ::MSU.Table.merge().RF_DentArmor
    {
        en = "Dent Armor"
        es = "Abollar armadura"
    }
    // context: ::MSU.Table.merge().RF_DiscoveredTalent
    {
        en = "Discovered Talent"
        es = "Talento descubierto"
    }
    // context: ::MSU.Table.merge().RF_Dismantle
    {
        en = "Dismantle"
        es = "Desmantelar"
    }
    // context: ::MSU.Table.merge().RF_Dismemberment
    {
        en = "Dismemberment"
        es = "Desmembramiento"
    }
    // context: ::MSU.Table.merge().RF_DoubleStrike
    {
        en = "Double Strike"
        es = "Golpe doble"
    }
    // context: ::MSU.Table.merge().RF_DynamicDuo
    {
        en = "Dynamic Duo"
        es = "Dúo dinámico"
    }
    // context: ::MSU.Table.merge().RF_EnGarde
    {
        en = "En Garde"
        es = "En guardia"
    }
    // context: ::MSU.Table.merge().RF_Entrenched
    {
        en = "Entrenched"
        es = "Atrincherado"
    }
    // context: ::MSU.Table.merge().RF_ExploitOpening
    {
        en = "Exploit Opening"
        es = "Aprovechar la apertura"
    }
    // context: ::MSU.Table.merge().RF_ExudeConfidence
    {
        en = "Exude Confidence"
        es = "Rebosar confianza"
    }
    // context: ::MSU.Table.merge().RF_FailedPotential
    {
        en = "Failed Potential"
        es = "Potencial frustrado"
    }
    // context: ::MSU.Table.merge().RF_FamilyPride
    {
        en = "Family Pride"
        es = "Orgullo familiar"
    }
    // context: ::MSU.Table.merge().RF_FeralRage
    {
        en = "Feral Rage"
        es = "Furia salvaje"
    }
    // context: ::MSU.Table.merge().RF_FlailSpinner
    {
        en = "Flail Spinner"
        es = "Giro de mayal"
    }
    // context: ::MSU.Table.merge().RF_FlamingArrows
    {
        en = "Flaming Arrows"
        es = "Flechas en llamas"
    }
    // context: ::MSU.Table.merge().RF_FollowUp
    {
        en = "Follow Up"
        es = "Seguimiento"
    }
    // context: ::MSU.Table.merge().RF_FormidableApproach
    {
        en = "Formidable Approach"
        es = "Avance temible"
    }
    // context: ::MSU.Table.merge().RF_FreshAndFurious
    {
        en = "Fresh and Furious"
        es = "Fresco y furioso"
    }
    // context: ::MSU.Table.merge().RF_FromAllSides
    {
        en = "From all Sides"
        es = "Desde todos los flancos"
    }
    // context: ::MSU.Table.merge().RF_FruitsOfLabor
    {
        en = "Fruits of Labor"
        es = "Frutos del trabajo"
    }
    // context: ::MSU.Table.merge().RF_Ghostlike
    {
        en = "Ghostlike"
        es = "Fantasmal"
    }
    // context: ::MSU.Table.merge().RF_HaleAndHearty
    {
        en = "Hale and Hearty"
        es = "Sano y fuerte"
    }
    // context: ::MSU.Table.merge().RF_TrickstersPurses
    {
        en = "Trickster's Purses"
        es = "Bolsas del embaucador"
    }
    // context: ::MSU.Table.merge().RF_HipShooter
    {
        en = "Hip Shooter"
        es = "Tirador desde la caderageneral"
    }
    // context: ::MSU.Table.merge().RF_HoldSteady
    {
        en = "Hold Steady"
        es = "Mantenerse firme"
    }
    // context: ::MSU.Table.merge().RF_Hybridization
    {
        en = "Hybridization"
        es = "Hibridación"
    }
    // context: ::MSU.Table.merge().RF_Supporter
    {
        en = "Supporter"
        es = "Respaldo"
    }
    // en = "Inspiring Presence"
    // en base_es
    // context: ::MSU.Table.merge().RF_IronSights
    {
        en = "Iron Sights"
        es = "Miras de hierro"
    }
    // context: ::MSU.Table.merge().RF_Kingfisher
    {
        en = "Kingfisher"
        es = "Martín Pescador"
    }
    // context: ::MSU.Table.merge().RF_KingOfAllWeapons
    {
        en = "King of all Weapons"
        es = "Rey de todas las armas"
    }
    // context: ::MSU.Table.merge().RF_Legatus
    {
        en = "Legatus"
        es = "Legado"
    }
    // context: ::MSU.Table.merge().RF_Leverage
    {
        en = "Leverage"
        es = "Palanca"
    }
    // en = "Line Breaker"
    // en base_es
    // context: ::MSU.Table.merge().RF_Poise
    {
        en = "Poise"
        es = "Aplomo"
    }
    // en = "Long Reach"
    // en base_es
    // context: ::MSU.Table.merge().RF_ManOfSteel
    {
        en = "Man of Steel"
        es = "Hombre de acero"
    }
    // context: ::MSU.Table.merge().RF_Marksmanship
    {
        en = "Marksmanship"
        es = "Puntería"
    }
    // en = "Mauler"
    // en base_es
    // context: ::MSU.Table.merge().RF_Menacing
    {
        en = "Menacing"
        es = "Amenazante"
    }
    // context: ::MSU.Table.merge().RF_Mentor
    {
        en = "Mentor"
        es = "Mentor"
    }
    // context: ::MSU.Table.merge().RF_NailedIt
    {
        en = "Nailed It"
        es = "Clavado"
    }
    // context: ::MSU.Table.merge().RF_OffhandTraining
    {
        en = "Offhand Training"
        es = "Entrenamiento de la mano secundaria"
    }
    // context: ::MSU.Table.merge().RF_Opportunist
    {
        en = "Opportunist"
        es = "Ventajista"
    }
    // context: ::MSU.Table.merge().RF_PassingStep
    {
        en = "Passing Step"
        es = "Paso cruzado"
    }
    // context: ::MSU.Table.merge().RF_PatternRecognition
    {
        en = "Pattern Recognition"
        es = "Reconocimiento de patrones"
    }
    // en = "Phalanx"
    // en base_es
    // en = "Professional"
    // en base_es
    // context: ::MSU.Table.merge().RF_PromisedPotential
    {
        en = "Promised Potential"
        es = "Potencial prometido"
    }
    // context: ::MSU.Table.merge().RF_Onslaught
    {
        en = "Onslaught"
        es = "Embestida"
    }
    // context: ::MSU.Table.merge().RF_Rattle
    {
        en = "Rattle"
        es = "Zarandear"
    }
    // context: ::MSU.Table.merge().RF_RealizedPotential
    {
        en = "Realized Potential"
        es = "Potencial realizado"
    }
    // context: ::MSU.Table.merge().RF_Rebuke
    {
        en = "Rebuke"
        es = "Escarmiento"
    }
    // context: ::MSU.Table.merge().RF_RisingStar
    {
        en = "Rising Star"
        es = "Estrella en ascenso"
    }
    // context: ::MSU.Table.merge().RF_Sanguinary
    {
        en = "Sanguinary"
        es = "Sanguinario"
    }
    // context: ::MSU.Table.merge().RF_SavageStrength
    {
        en = "Savage Strength"
        es = "Fuerza salvaje"
    }
    // context: ::MSU.Table.merge().RF_SecondWind
    {
        en = "Second Wind"
        es = "Segundo aliento"
    }
    // context: ::MSU.Table.merge().RF_ShieldSergeant
    {
        en = "Shield Sergeant"
        es = "Sargento de escudos"
    }
    // context: ::MSU.Table.merge().RF_SmallTarget
    {
        en = "Small Target"
        es = "Blanco pequeño"
    }
    // context: ::MSU.Table.merge().RF_SoulLink
    {
        en = "Soul Link"
        es = "Vínculo de almas"
    }
    // context: ::MSU.Table.merge().RF_SteadyBrace
    {
        en = "Steady Brace"
        es = "Apoyo firme"
    }
    // context: ::MSU.Table.merge().RF_StrengthInNumbers
    {
        en = "Strength in Numbers"
        es = "La unión hace la fuerza"
    }
    // context: ::MSU.Table.merge().RF_SurvivalInstinct
    {
        en = "Survival Instinct"
        es = "Instinto de supervivencia"
    }
    // context: ::MSU.Table.merge().RF_SweepingStrikes
    {
        en = "Sweeping Strikes"
        es = "Golpes de barrido"
    }
    // context: ::MSU.Table.merge().RF_SwiftStabs
    {
        en = "Swift Stabs"
        es = "Puñaladas rápidas"
    }
    // en = "Blade Dancer"
    // en base_es
    // context: ::MSU.Table.merge().RF_SwordmasterGrappler
    {
        en = "Grappler"
        es = "Experto en agarres"
    }
    // context: ::MSU.Table.merge().RF_SwordmasterJuggernaut
    {
        en = "Juggernaut"
        es = "Arrollador"
    }
    // context: ::MSU.Table.merge().RF_SwordmasterMetzger
    {
        en = "Metzger"
        es = "Metzger"
    }
    // context: ::MSU.Table.merge().RF_SwordmasterPrecise
    {
        en = "Precise"
        es = "Preciso"
    }
    // en = "Reaper"
    // en base_es
    // context: ::MSU.Table.merge().RF_SwordmasterVersatileSwordsman
    {
        en = "Versatile Swordsman"
        es = "Espadachín versátil"
    }
    // context: ::MSU.Table.merge().RF_TargetPractice
    {
        en = "Target Practice"
        es = "Práctica de tiro"
    }
    // context: ::MSU.Table.merge().RF_Tempo
    {
        en = "Tempo"
        es = "Tempo"
    }
    // context: ::MSU.Table.merge().RF_TerrifyingVisage
    {
        en = "Terrifying Visage"
        es = "Rostro aterrador"
    }
    // context: ::MSU.Table.merge().RF_TheRushOfBattle
    {
        en = "The Rush of Battle"
        es = "El fragor de la batalla"
    }
    // context: ::MSU.Table.merge().RF_ThroughTheGaps
    {
        en = "Through the Gaps"
        es = "Por las rendijas"
    }
    // context: ::MSU.Table.merge().RF_ThroughTheRanks
    {
        en = "Through the Ranks"
        es = "Entre las filas"
    }
    // context: ::MSU.Table.merge().RF_TrickShooter
    {
        en = "Trick Shooter"
        es = "Tirador artero"
    }
    // context: ::MSU.Table.merge().RF_TripArtist
    {
        en = "Trip Artist"
        es = "Experto en zancadillas"
    }
    // context: ::MSU.Table.merge().RF_Unstoppable
    {
        en = "Unstoppable"
        es = "Imparable"
    }
    // context: ::MSU.Table.merge().RF_Retribution
    {
        en = "Retribution"
        es = "Represalia"
    }
    // context: ::MSU.Table.merge().RF_VengefulSpite
    {
        en = "Vengeful Spite"
        es = "Rencor vengativo"
    }
    // context: ::MSU.Table.merge().RF_Vigilant
    {
        en = "Vigilant"
        es = "Vigilante"
    }
    // context: ::MSU.Table.merge().RF_VigorousAssault
    {
        en = "Vigorous Assault"
        es = "Asalto vigoroso"
    }
    // context: ::MSU.Table.merge().RF_WeaponMaster
    {
        en = "Weapon Master"
        es = "Maestro de armas"
    }
    // context: ::MSU.Table.merge().RF_WearThemDown
    {
        en = "Wear Them Down"
        es = "Desgastarlos"
    }
    // context: ::MSU.Table.merge().RF_WearsItWell
    {
        en = "Wears it Well"
        es = "Lo lleva bien"
    }
    // context: ::MSU.Table.merge().RF_WhirlingDeath
    {
        en = "Whirling Death"
        es = "Torbellino de muerte"
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Specialize in heavy armor!"
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "Armor damage taken is reduced by a percentage equal to " + ::MSU.Text.colorPositive("5%") + " of the current total armor value of both body and head armor.",
        mode = "pattern"
        en = "Armor damage taken is reduced by a percentage equal to <::MSU.Text.colorPositive(5%)> of the current total armor value of both body and head armor."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "When attacking a target against whom you have a [Reach Disadvantage|Concept.ReachDisadvantage], reduce this disadvantage by 1 for every 300 current combined head and body armor durability you have."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Does not affect damage from mental attacks or status effects."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Cannot be learned if you have [$ $|Perk+perk_nimble] or [$ $|Perk+perk_rf_poise]."
        es = ""
    }
    // en = "Bullseye"
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "One in the hand is worth two in the bush."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Requirement
    {
        en = "Ranged Weapon"
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "The penalty to hitchance when shooting at a target you have no clear line of shooting to is reduced from " + ::MSU.Text.colorNegative("75%") + " to " + ::MSU.Text.colorNegative("50%") + ".",
        mode = "pattern"
        en = "The penalty to hitchance when shooting at a target you have no clear line of shooting to is reduced from <::MSU.Text.colorNegative(75%)> to <::MSU.Text.colorNegative(50%)>."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "Against targets who are not in cover, gain " + ::MSU.Text.colorPositive("+10%") + " armor penetration when using a bow and " + ::MSU.Text.colorPositive("+20%") + " otherwise."
        mode = "pattern"
        en = "Against targets who are not in cover, gain <::MSU.Text.colorPositive(+10%)> armor penetration when using a bow and <::MSU.Text.colorPositive(+20%)> otherwise."
        es = ""
    }
    // en = "Rotation"
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "And they say mercenaries can't dance."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Unlocks the [$ $|Skill+rotation] skill which allows you to switch places with an adjacent allied character while ignoring [Zone of Control|Concept.ZoneOfControl]."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Cannot be used if either character is [$ $|Skill+stunned_effect], [$ $|Skill+rooted_effect] or otherwise disabled."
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
        en = "The damage threshold for triggering [morale checks|Concept.Morale] with your attacks is reduced to 1."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "These morale checks now have an additional penalty to [Resolve|Concept.Bravery] of " + ::MSU.Text.colorPositive("20%") + " of your [Resolve|Concept.Bravery]."
        mode = "pattern"
        en = "These morale checks now have an additional penalty to [Resolve|Concept.Bravery] of <::MSU.Text.colorPositive(20%)> of your [Resolve|Concept.Bravery]."
        es = ""
    }
    // en = "Footwork"
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Slip right from an opponent's grasp!"
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Unlocks the [$ $|Skill+footwork] skill which allows you to leave a [Zone of Control|Concept.ZoneOfControl] without triggering free attacks."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Unlocks the [$ $|Skill+rf_sprint_skill] skill that allows you to travel longer distances during your [turn|Concept.Turn]."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "A friendly horn of war has never ceased to steel the hearts of men."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Unlocks the [$ $|Skill+rally_the_troops] skill which can raise [morale|Concept.Morale] of all nearby allies of your faction to a steady level."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "The higher the [Resolve|Concept.Bravery] of the character using this skill, the higher the chance to succeed."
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
        en = "Unlocks the [$ $|Skill+adrenaline_skill] skill which puts you first in the [turn|Concept.Turn] order for the next [round|Concept.Round], to have another [turn|Concept.Turn] before your enemies do."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Under the effects of [$ $|Skill+adrenaline_effect] you cannot receive and are not affected by [temporary injuries|Concept.InjuryTemporary]."
        es = ""
    }
    // en = "Anticipation"
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "I saw that coming!"
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "When being attacked with ranged weapons, gain " + ::MSU.Text.colorPositive("1 + 10%") + " of your [base|Concept.BaseAttribute] [Ranged Defense|Concept.RangeDefense] as additional [Ranged Defense|Concept.RangeDefense] per tile that the attacker is away, and always at least " + ::MSU.Text.colorPositive("+10") + " + [Ranged Defense|Concept.RangeDefense]."
        mode = "pattern"
        en = "When being attacked with ranged weapons, gain <::MSU.Text.colorPositive(1 + 10%)> of your [base|Concept.BaseAttribute] [Ranged Defense|Concept.RangeDefense] as additional [Ranged Defense|Concept.RangeDefense] per tile that the attacker is away, and always at least <::MSU.Text.colorPositive(+10)> + [Ranged Defense|Concept.RangeDefense]."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Preparedness is the key to victory."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Unlock two extra [bag slots|Concept.BagSlots]."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Items placed in [bags|Concept.BagSlots] no longer apply a penalty to [Maximum Fatigue|Concept.MaximumFatigue], except for two-handed weapons."
        es = ""
    }
    // en = "Taunt"
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Look at this filly fiddler!"
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Unlocks the [$ $|Skill+taunt] skill which makes the targeted opponent take offensive actions instead of defensive ones, and attack the taunting character over another, potentially more vulnerable one."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "When used on an adjacent target, reduces their [Melee Defense|Concept.MeleeDefense] and [Ranged Defense|Concept.RangeDefense] by " + ::MSU.Text.colorPositive("20%") + " of the user's [Resolve|Concept.Bravery]."
        mode = "pattern"
        en = "When used on an adjacent target, reduces their [Melee Defense|Concept.MeleeDefense] and [Ranged Defense|Concept.RangeDefense] by <::MSU.Text.colorPositive(20%)> of the user's [Resolve|Concept.Bravery]."
        es = ""
    }
    // en = "Recover"
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Better to rest for a moment than lose your head forever."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Unlocks the [$ $|Skill+recover_skill] skill which allows for resting a [turn|Concept.Turn] in order to reduce accumulated [Fatigue|Concept.Fatigue]."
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
        en = "The defense malus due to being [surrounded|Concept.Surrounding] by opponents no longer applies to this character."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "If an attacker has the [$ $|Perk+perk_backstabber] perk, the effect of that perk is negated, and the normal defense malus due to being [surrounded|Concept.Surrounding] is applied instead."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "'Off with their heads!'"
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "Damage is increased by " + ::MSU.Text.colorPositive("20%") + " against enemies who have sustained an [injury|Concept.Injury] or are [$ $|Skill+sleeping_effect], [$ $|Skill+stunned_effect], [$ $|Skill+net_effect], [$ $|Skill+web_effect], or [$ $|Skill+rooted_effect]."
        mode = "pattern"
        en = "Damage is increased by <::MSU.Text.colorPositive(20%)> against enemies who have sustained an [injury|Concept.Injury] or are [$ $|Skill+sleeping_effect], [$ $|Skill+stunned_effect], [$ $|Skill+net_effect], [$ $|Skill+web_effect], or [$ $|Skill+rooted_effect]."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Make sure to give it a nice twist when it's in there!"
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "Lowers the [threshold|Concept.InjuryThreshold] to inflict [injuries|Concept.Injury] by " + ::MSU.Text.colorNegative("33%") + " for both melee and ranged attacks."
        mode = "pattern"
        en = "Lowers the [threshold|Concept.InjuryThreshold] to inflict [injuries|Concept.Injury] by <::MSU.Text.colorNegative(33%)> for both melee and ranged attacks."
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
        en = "Weapon whose primary melee attack has a Base [Action Point|Concept.ActionPoints] cost of 4 or less"
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "Additional damage ignores armor. This bonus is " + ::MSU.Text.colorPositive("25%") + " for one-handed weapons, " + ::MSU.Text.colorPositive("35%") + " for one-handed weapon with shield, and " + ::MSU.Text.colorPositive("15%") + " for two-handed weapons.",
        mode = "pattern"
        en = "Additional damage ignores armor. This bonus is <::MSU.Text.colorPositive(25%)> for one-handed weapons, <::MSU.Text.colorPositive(35%)> for one-handed weapon with shield, and <::MSU.Text.colorPositive(15%)> for two-handed weapons."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Shields now also negate the [Reach Advantage|Concept.ReachAdvantage] of the target when attacking."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Footer.::MSU.Text.colorNegative()
    {
        // Footer = ::MSU.Text.colorNegative("This perk ONLY works with melee non-AOE attacks that have a Base Maximum Range of 1 tile, with the exception of [$ $|Skill+lunge_skill].")
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(This perk ONLY works with melee non-AOE attacks that have a Base Maximum Range of 1 tile, with the exception of [$ $|Skill+lunge_skill].)>"
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Keep it together!"
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "Any negative [status effect|Concept.StatusEffect] with a finite duration (e.g. [$ $|Skill+disarmed_effect], [$ $|Skill+charmed_effect]) has its duration reduced to " + ::MSU.Text.colorPositive(1) + " [turn|Concept.Turn].",
        mode = "pattern"
        en = "Any negative [status effect|Concept.StatusEffect] with a finite duration (e.g. [$ $|Skill+disarmed_effect], [$ $|Skill+charmed_effect]) has its duration reduced to <::MSU.Text.colorPositive(1)> [turn|Concept.Turn]."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "[Status effects|Concept.StatusEffect] that have their effects grow weaker over several [turns|Concept.Turn] (e.g. [$ $|Skill+goblin_poison_effect]) are at their weakest state from the start."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "The effects of [$ $|Skill+bleeding_effect] are " + ::MSU.Text.colorPositive("halved") + "."
        mode = "pattern"
        en = "The effects of [$ $|Skill+bleeding_effect] are <::MSU.Text.colorPositive(halved)>."
        es = ""
    }
    // en = "Indomitable"
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "'Mountains cannot be moved, nor taken down!'"
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Unlocks the [$ $|Skill+indomitable] skill that reduces incoming damage and grants immunity to being [$ $|Skill+stunned_effect], knocked back or grabbed."
        es = ""
    }
    // en = "I work best alone."
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "When no members of your faction are adjacent to you nor are there more than 1 within 2 tiles of distance from you, gain a " + ::MSU.Text.colorPositive("15%") + " bonus to [Melee Skill|Concept.MeleeSkill], [Ranged Skill|Concept.RangeSkill], [Melee Defense|Concept.MeleeDefense], [Ranged Defense|Concept.RangeDefense], and [Resolve|Concept.Bravery]."
        mode = "pattern"
        en = "When no members of your faction are adjacent to you nor are there more than 1 within 2 tiles of distance from you, gain a <::MSU.Text.colorPositive(15%)> bonus to [Melee Skill|Concept.MeleeSkill], [Ranged Skill|Concept.RangeSkill], [Melee Defense|Concept.MeleeDefense], [Ranged Defense|Concept.RangeDefense], and [Resolve|Concept.Bravery]."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Master combat with axes and disable enemy armaments."
        es = ""
    }
    // en = "Axe"
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "Skills build up " + ::MSU.Text.colorPositive("25%") + " less [Fatigue|Concept.Fatigue].",
        mode = "pattern"
        en = "Skills build up <::MSU.Text.colorPositive(25%)> less [Fatigue|Concept.Fatigue]."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "[$ $|Skill+round_swing] gains " + ::MSU.Text.colorPositive("+5%") + " chance to hit."
        mode = "pattern"
        en = "[$ $|Skill+round_swing] gains <::MSU.Text.colorPositive(+5%)> chance to hit."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "The [$ $|Item+longaxe] and [$ $|Item+rf_poleaxe] no longer have a penalty for attacking targets directly adjacent."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Unlocks the [$ $|Skill+rf_bearded_blade_skill] skill which allows you to disarm your opponents during an attack or when they miss attacks against you."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Unlocks the [$ $|Skill+rf_hook_shield_skill] skill which allows you to reduce the effectiveness of your target's shield."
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
        // "[Vision|Concept.SightDistance] and maximum shooting range with bows is increased by " + ::MSU.Text.colorPositive("+1") + "."
        mode = "pattern"
        en = "[Vision|Concept.SightDistance] and maximum shooting range with bows is increased by <::MSU.Text.colorPositive(+1)>."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Unlocks the [$ $|Skill+rf_arrow_to_the_knee_skill] skill to debilitate your opponents' capability to move around the battlefield."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Master cleavers and fight with a bloodlust."
        es = ""
    }
    // en = "Cleaver"
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Gain the [$ $|Perk+perk_rf_bloodlust] perk."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Attacks from cleavers apply an additional stack of [$ $|Skill+bleeding_effect]."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "[$ $|Skill+disarm_skill] only has half the penalty to hit."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "[$ $|Skill+rf_gouge_skill] has a " + ::MSU.Text.colorNegative("50%") + " lower [threshold|Concept.InjuryThreshold] to inflict [injuries|Concept.InjuryTemporary].",
        mode = "pattern"
        en = "[$ $|Skill+rf_gouge_skill] has a <::MSU.Text.colorNegative(50%)> lower [threshold|Concept.InjuryThreshold] to inflict [injuries|Concept.InjuryTemporary]."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "The [$ $|Item+rf_voulge] no longer has a penalty for attacking targets directly adjacent."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Master crossbows and firearms, and how best to aim."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Requirement
    {
        en = "Crossbow or Firearm"
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "[$ $|Item+heavy_crossbow] now require " + ::MSU.Text.colorNegative("4") + " [Action Points|Concept.ActionPoints] to [$ $|Skill+reload_bolt], just like regular crossbows, allowing you to shoot, reload and move.",
        mode = "pattern"
        en = "[$ $|Item+heavy_crossbow] now require <::MSU.Text.colorNegative(4)> [Action Points|Concept.ActionPoints] to [$ $|Skill+reload_bolt], just like regular crossbows, allowing you to shoot, reload and move."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "[$ $|Item+handgonne] now require " + ::MSU.Text.colorNegative("6") + " [Action Points|Concept.ActionPoints] to [$ $|Skill+reload_handgonne_skill] and can be fired every turn instead of every other turn."
        mode = "pattern"
        en = "[$ $|Item+handgonne] now require <::MSU.Text.colorNegative(6)> [Action Points|Concept.ActionPoints] to [$ $|Skill+reload_handgonne_skill] and can be fired every turn instead of every other turn."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Unlocks the [$ $|Skill+rf_take_aim_skill] skill which allows you to target opponents behind obstacles with a [$ $|Item+crossbow] or hit more targets with a [$ $|Item+handgonne]."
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
        en = "Attacks from daggers against targets who act after you in the current [round|Concept.Round] ignore all of the target's [reach advantage|Concept.ReachAdvantage]."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "[$ $|Skill+stab], [$ $|Skill+puncture] and [$ $|Skill+deathblow_skill] have a reduced [Action Point|Concept.ActionPoints] cost to allow for an additional attack each turn."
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
        en = "[$ $|Skill+lash_skill] and [$ $|Skill+hail_skill] ignore the defense bonus granted by shields but not by [$ $|Skill+shieldwall_effect]."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Gain the [$ $|Perk+perk_rf_from_all_sides] perk."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "[$ $|Skill+pound] ignores an additional " + ::MSU.Text.colorPositive("+10%") + " of armor on head hits.",
        mode = "pattern"
        en = "[$ $|Skill+pound] ignores an additional <::MSU.Text.colorPositive(+10%)> of armor on head hits."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "[$ $|Skill+thresh] gains " + ::MSU.Text.colorPositive("+5%") + " chance to hit.",
        mode = "pattern"
        en = "[$ $|Skill+thresh] gains <::MSU.Text.colorPositive(+5%)> chance to hit."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Poleflails no longer have a penalty for attacking targets directly adjacent."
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
        // "[$ $|Skill+crush_armor] and [$ $|Skill+demolish_armor_skill] inflict " + ::MSU.Text.colorPositive("33%") + " more damage against armor and apply the [$ $|Skill+rf_dented_armor_effect] effect.",
        mode = "pattern"
        en = "[$ $|Skill+crush_armor] and [$ $|Skill+demolish_armor_skill] inflict <::MSU.Text.colorPositive(33%)> more damage against armor and apply the [$ $|Skill+rf_dented_armor_effect] effect."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "[$ $|Skill+shatter_skill] gains " + ::MSU.Text.colorPositive("+5%") + " chance to hit.",
        mode = "pattern"
        en = "[$ $|Skill+shatter_skill] gains <::MSU.Text.colorPositive(+5%)> chance to hit."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "The [$ $|Item+polehammer] no longer has a penalty for attacking targets directly adjacent."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "When using two-handed hammers gain the [$ $|Skill+rf_pummel_skill] skill."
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
        en = "Gain the [$ $|Perk+perk_rf_bear_down] perk."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "[$ $|Skill+knock_out], [$ $|Skill+knock_over_skill] and [$ $|Skill+strike_down_skill] have a " + ::MSU.Text.colorPositive("100%") + " chance to inflict [$ $|Skill+stunned_effect] the target if not immune.",
        mode = "pattern"
        en = "[$ $|Skill+knock_out], [$ $|Skill+knock_over_skill] and [$ $|Skill+strike_down_skill] have a <::MSU.Text.colorPositive(100%)> chance to inflict [$ $|Skill+stunned_effect] the target if not immune."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "The Polemace no longer has a penalty for attacking targets directly adjacent."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Master polearms and supporting your allies."
        es = ""
    }
    // en = "Polearm"
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Gain the [$ $|Perk+perk_rf_bolster] perk."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "All skills with two-handed weapons, with a range of 2 tiles, having an [Action Point|Concept.ActionPoints] cost of " + ::MSU.Text.colorNegative("6") + " have their [Action Point|Concept.ActionPoints] cost reduced to " + ::MSU.Text.colorNegative("5") + ".",
        mode = "pattern"
        en = "All skills with two-handed weapons, with a range of 2 tiles, having an [Action Point|Concept.ActionPoints] cost of <::MSU.Text.colorNegative(6)> have their [Action Point|Concept.ActionPoints] cost reduced to <::MSU.Text.colorNegative(5)>."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Polearms no longer have a penalty for attacking targets directly adjacent."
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
        en = "[$ $|Skill+spearwall] is no longer disabled once an opponent manages to overcome it. Instead, [$ $|Skill+spearwall] can still be used and continues to give free attacks on any further opponent attempting to enter the [Zone of Control|Concept.ZoneOfControl]"
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "When starting your [turn|Concept.Turn] with a spear equipped, the first piercing spear attack costs " + ::MSU.Text.colorPositive("no") + " [Action Points|Concept.ActionPoints] and builds " + ::MSU.Text.colorPositive("50%") + " less [Fatigue|Concept.Fatigue]. This expires upon moving from your position if using a two-handed spear, or moving more than 1 tile if using a one-handed spear.",
        mode = "pattern"
        en = "When starting your [turn|Concept.Turn] with a spear equipped, the first piercing spear attack costs <::MSU.Text.colorPositive(no)> [Action Points|Concept.ActionPoints] and builds <::MSU.Text.colorPositive(50%)> less [Fatigue|Concept.Fatigue]. This expires upon moving from your position if using a two-handed spear, or moving more than 1 tile if using a one-handed spear."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "The [$ $|Item+spetum] and [$ $|Item+warfork] no longer have a penalty for attacking targets directly adjacent."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Master the art of swordfighting and using your opponent's mistakes to your advantage."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "[$ $|Skill+riposte] no longer has a penalty to hitchance."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "[$ $|Skill+gash_skill] has a " + ::MSU.Text.colorNegative("50%") + " lower [threshold|Concept.InjuryThreshold] to inflict [injuries|Concept.InjuryTemporary].",
        mode = "pattern"
        en = "[$ $|Skill+gash_skill] has a <::MSU.Text.colorNegative(50%)> lower [threshold|Concept.InjuryThreshold] to inflict [injuries|Concept.InjuryTemporary]."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "[$ $|Skill+split] and [$ $|Skill+swing] no longer have a penalty to hitchance and gain " + ::MSU.Text.colorPositive("+5%") + " chance to hit."
        mode = "pattern"
        en = "[$ $|Skill+split] and [$ $|Skill+swing] no longer have a penalty to hitchance and gain <::MSU.Text.colorPositive(+5%)> chance to hit."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "Unlocks the [$ $|Skill+rf_passing_step_skill] skill which, immediately after a successful attack, allows you to move one tile ignoring [Zone of Control|Concept.ZoneOfControl] with reduced [Action Point|Concept.ActionPoints] cost but " + ::MSU.Text.colorNegative("+2") + " [Fatigue|Concept.Fatigue] cost.",
        mode = "pattern"
        en = "Unlocks the [$ $|Skill+rf_passing_step_skill] skill which, immediately after a successful attack, allows you to move one tile ignoring [Zone of Control|Concept.ZoneOfControl] with reduced [Action Point|Concept.ActionPoints] cost but <::MSU.Text.colorNegative(+2)> [Fatigue|Concept.Fatigue] cost."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "The target tile for the movement must be adjacent to an enemy."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Requires a cutting attack from a two-handed or double-gripped sword."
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
        // "Damage is increased by " + ::MSU.Text.colorPositive("30%") + " when attacking at a distance of 2 tiles and by " + ::MSU.Text.colorPositive("20%") + " when attacking at a distance of 3 tiles.",
        mode = "pattern"
        en = "Damage is increased by <::MSU.Text.colorPositive(30%)> when attacking at a distance of 2 tiles and by <::MSU.Text.colorPositive(20%)> when attacking at a distance of 3 tiles."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "Hits from throwing attacks now apply certain debuffs on the target. Piercing type attacks have a " + ::MSU.Text.colorPositive("50%") + " chance to inflict the [$ $|Skill+rf_arrow_to_the_knee_debuff_effect] effect. Cutting type attacks always apply the [$ $|Skill+overwhelmed_effect] effect. Blunt type attacks have a " + ::MSU.Text.colorPositive("50%") + " chance to inflict [$ $|Skill+staggered_effect] and if the target is already [$ $|Skill+staggered_effect], " + ::MSU.Text.colorPositive("100%") + " chance to inflict [$ $|Skill+stunned_effect]."
        mode = "pattern"
        en = "Hits from throwing attacks now apply certain debuffs on the target. Piercing type attacks have a <::MSU.Text.colorPositive(50%)> chance to inflict the [$ $|Skill+rf_arrow_to_the_knee_debuff_effect] effect. Cutting type attacks always apply the [$ $|Skill+overwhelmed_effect] effect. Blunt type attacks have a <::MSU.Text.colorPositive(50%)> chance to inflict [$ $|Skill+staggered_effect] and if the target is already [$ $|Skill+staggered_effect], <::MSU.Text.colorPositive(100%)> chance to inflict [$ $|Skill+stunned_effect]."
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
        // "Gain additional " + ::MSU.Text.colorPositive("20%") + " experience from battle."
        mode = "pattern"
        en = "Gain additional <::MSU.Text.colorPositive(20%)> experience from battle."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Footer.::MSU.Text.colorNegative()
    {
        // Footer = ::MSU.Text.colorNegative("This perk cannot be refunded.") // This line is new, rest is the same
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(This perk cannot be refunded.)>"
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
    // en = "Nimble"
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Specialize in light armor! By nimbly dodging or deflecting blows, convert any hits to glancing hits."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "Damage to [Hitpoints|Concept.Hitpoints] is reduced by " + ::MSU.Text.colorPositive("50%") + " and that to armor by " + ::MSU.Text.colorPositive("25%") + ".",
        mode = "pattern"
        en = "Damage to [Hitpoints|Concept.Hitpoints] is reduced by <::MSU.Text.colorPositive(50%)> and that to armor by <::MSU.Text.colorPositive(25%)>."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "The bonus drops exponentially when wearing head and body armor whose total penalty to [Maximum Fatigue|Concept.MaximumFatigue] exceeds 15 and is more than 15% of your [Base|Concept.BaseAttribute] [Maximum Fatigue|Concept.Fatigue] including the effects of [traits|Concept.Trait] and [permanent injuries|Concept.InjuryPermanent]."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Does not affect damage from mental attacks or status effects, but can help to avoid receiving them."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "When attacking a target against whom you have a [Reach Disadvantage|Concept.ReachAdvantage], reduce this disadvantage by " + ::MSU.Text.colorPositive(1) + " if your [Initiative|Concept.Initiative] is greater than that of your target."
        mode = "pattern"
        en = "When attacking a target against whom you have a [Reach Disadvantage|Concept.ReachAdvantage], reduce this disadvantage by <::MSU.Text.colorPositive(1)> if your [Initiative|Concept.Initiative] is greater than that of your target."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "[$ $|Perk+perk_brawny] does not affect this perk."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Cannot be learned if you have [$ $|Perk+perk_rf_poise] or [$ $|Perk+perk_battle_forged]."
        es = ""
    }
    // en = "Overwhelm"
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Learn to take advantage of your high [Initiative|Concept.Initiative] and prevent the enemy from attacking effectively by overwhelming them with your attacks!"
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "With every attack, hit or miss, against an opponent that acts after you in the current round, inflict the [$ $|Skill+overwhelmed_effect] status effect which lowers both [Melee Skill|Concept.MeleeSkill] and [Ranged Skill|Concept.RangeSkill] by " + ::MSU.Text.colorNegative("-10%") + " for one [turn|Concept.Turn].",
        mode = "pattern"
        en = "With every attack, hit or miss, against an opponent that acts after you in the current round, inflict the [$ $|Skill+overwhelmed_effect] status effect which lowers both [Melee Skill|Concept.MeleeSkill] and [Ranged Skill|Concept.RangeSkill] by <::MSU.Text.colorNegative(-10%)> for one [turn|Concept.Turn]."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "The effect stacks with each attack, up to a maximum of 7 times, and can be applied to multiple targets at once with a single attack."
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
        // "[Action Point|Concept.ActionPoints] costs for movement on all terrain is reduced by " + ::MSU.Text.colorPositive("1") + " to a minimum of 2 [Action Points|Concept.ActionPoints] per tile, and [Fatigue|Concept.Fatigue] cost is reduced to half.",
        mode = "pattern"
        en = "[Action Point|Concept.ActionPoints] costs for movement on all terrain is reduced by <::MSU.Text.colorPositive(1)> to a minimum of 2 [Action Points|Concept.ActionPoints] per tile, and [Fatigue|Concept.Fatigue] cost is reduced to half."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Changing height levels also has no additional [Action Point|Concept.ActionPoints] cost anymore."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Fastest hands in the West."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Swapping any item in battle becomes a free action with no [Action Point|Concept.ActionPoints] cost once every [turn|Concept.Turn]."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Does not work when swapping a shield, or when swapping from one Two-Handed melee weapon to another Two-Handed melee weapon."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Does not stack with other free swap skills."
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
        // "The shield defense bonus is increased by " + ::MSU.Text.colorPositive("25%") + ". This also applies to the additional defense bonus of the [$ $|Skill+shieldwall] skill.",
        mode = "pattern"
        en = "The shield defense bonus is increased by <::MSU.Text.colorPositive(25%)>. This also applies to the additional defense bonus of the [$ $|Skill+shieldwall] skill."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        // "The drop in shield defense bonus at maximum [fatigue|Concept.Fatigue] is reduced from " + ::MSU.Text.colorNegative("50%") + " to " + ::MSU.Text.colorNegative("25%") + ".",
        mode = "pattern"
        en = "The drop in shield defense bonus at maximum [fatigue|Concept.Fatigue] is reduced from <::MSU.Text.colorNegative(50%)> to <::MSU.Text.colorNegative(25%)>."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Missed attacks against you no longer increase your [Fatigue|Concept.Fatigue]."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Unlocks the [$ $|Skill+rf_cover_ally_skill] skill which allows you to target an ally to allow them to move 1 tile ignoring [Zone of Control|Concept.ZoneOfControl] on their [turn|Concept.Turn] while improving their position in the turn order in the next [round|Concept.Round]."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "'I can take it!'"
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Hits to the head no longer cause critical damage to this character, which also lowers the risk of sustaining debilitating head [injuries|Concept.Injury] significantly."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Curiosity may have killed the cat but it sure took awhile."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Once per battle, upon receiving a killing blow, survive instead with a few [Hitpoints|Concept.Hitpoints] left and have all damage over time effects (e.g. [$ $|Skill+bleeding_effect], [$ $|Skill+spider_poison_effect]) cured."
        es = ""
    }
    // context: vanillaDescriptions.Description.::UPD.getDescription().Effects.Description
    {
        en = "Upon triggering, gain [$ $|Skill+nine_lives_effect] until the start of your next [turn|Concept.Turn]."
        es = ""
    }
    // en = "Brawny"
    // en base_es
    // context: vanillaDescriptions.Description.::UPD.getDescription().Fluff
    {
        en = "Wear your armor like a tortoise wears its shell."
        es = ""
    }
    // en = "The fatigue and initiative penalty from wearing armor and helmet is reduced by <v:val_tag>."
    // en base_es
    // context: ::MSU.Table.merge().RF_Angler.::UPD.getDescription().Fluff
    {
        en = "Throw nets in a way that perfectly billows around your targets."
        es = ""
    }
    // en = "Throwing Net"
    // en base_es
    // context: ::MSU.Table.merge().RF_Angler.::UPD.getDescription().Effects.Description
    {
        en = "You can [$ $|Skill+throw_net] one further tile away up to a maximum of 3 tiles."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Angler.::UPD.getDescription().Effects.Description
    {
        // "Enemies [$ $|Skill+net_effect] by you at a distance of 2 or fewer tiles have a " + ::MSU.Text.colorNegative("50%") + " increased [Action Point|Concept.ActionPoints] cost for using the [$ $|Skill+break_free_skill] skill."
        mode = "pattern"
        en = "Enemies [$ $|Skill+net_effect] by you at a distance of 2 or fewer tiles have a <::MSU.Text.colorNegative(50%)> increased [Action Point|Concept.ActionPoints] cost for using the [$ $|Skill+break_free_skill] skill."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Angler.::UPD.getDescription().Effects.Description
    {
        en = "Unlocks the [$ $|Skill+rf_net_pull_skill] skill that allows you to pull a target and [net|Skill+net_effect] it."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_BattleFervor.::UPD.getDescription().Fluff
    {
        en = "It is our destiny!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_BattleFervor.::UPD.getDescription().Effects.Description
    {
        // "Receive a [morale check|Concept.Morale] at the start of every [turn|Concept.Turn] if you are [Confident|Concept.Morale] and if successful, gain a stack, up to a maximum of 4. For each stack, [Resolve|Concept.Bravery], [Melee Skill|Concept.MeleeSkill], [Ranged Skill|Concept.RangeSkill], [Melee Defense|Concept.MeleeDefense] and [Ranged Defense|Concept.RangeDefense] are increased by " + ::MSU.Text.colorPositive("5%") + ".",
        mode = "pattern"
        en = "Receive a [morale check|Concept.Morale] at the start of every [turn|Concept.Turn] if you are [Confident|Concept.Morale] and if successful, gain a stack, up to a maximum of 4. For each stack, [Resolve|Concept.Bravery], [Melee Skill|Concept.MeleeSkill], [Ranged Skill|Concept.RangeSkill], [Melee Defense|Concept.MeleeDefense] and [Ranged Defense|Concept.RangeDefense] are increased by <::MSU.Text.colorPositive(5%)>."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_BattleFervor.::UPD.getDescription().Effects.Description
    {
        // "Lose " + ::MSU.Text.colorNegative(1) + " stack upon ending a [turn|Concept.Turn] without having attacked.",
        mode = "pattern"
        en = "Lose <::MSU.Text.colorNegative(1)> stack upon ending a [turn|Concept.Turn] without having attacked."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_BattleFervor.::UPD.getDescription().Effects.Description
    {
        en = "Lose all stacks immediately upon losing Confident [morale|Concept.Morale]."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_BackToBasics.::UPD.getDescription().Fluff
    {
        en = "Captain told you to focus on the basics, trying fancy stuff is only going to get you killed!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_BackToBasics.::UPD.getDescription().Effects.Description
    {
        en = "Gain 2 perk points."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_BackToBasics.::UPD.getDescription().Effects.Description
    {
        // "Drop your [perk tier|Concept.PerkTier] down to " + ::MSU.Text.colorNegative(2) + "."
        mode = "pattern"
        en = "Drop your [perk tier|Concept.PerkTier] down to <::MSU.Text.colorNegative(2)>."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Skirmisher.::UPD.getDescription().Fluff
    {
        en = "Gain increased speed and endurance by balancing your armor and mobility."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Skirmisher.::UPD.getDescription().Effects.Description
    {
        // "The penalty to [Initiative|Concept.Initiative] from head and body armor is reduced by " + ::MSU.Text.colorPositive("30%") + ".",
        mode = "pattern"
        en = "The penalty to [Initiative|Concept.Initiative] from head and body armor is reduced by <::MSU.Text.colorPositive(30%)>."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Skirmisher.::UPD.getDescription().Effects.Description
    {
        // "At all times your [Initiative|Concept.Initiative] is reduced only by " + ::MSU.Text.colorPositive("50%") + " of accumulated [Fatigue|Concept.Fatigue], instead of all of it.",
        mode = "pattern"
        en = "At all times your [Initiative|Concept.Initiative] is reduced only by <::MSU.Text.colorPositive(50%)> of accumulated [Fatigue|Concept.Fatigue], instead of all of it."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Skirmisher.::UPD.getDescription().Effects.Description
    {
        en = "Stacks [multiplicatively|Concept.StackMultiplicatively] with the [$ $|Perk+perk_relentless] perk."
        es = ""
    }
    // context: ::MSU.Table.merge().BattleFlow.::UPD.getDescription().Fluff
    {
        en = "On to the next!"
        es = ""
    }
    // context: ::MSU.Table.merge().BattleFlow.::UPD.getDescription().Effects.Description
    {
        // "Once per [turn|Concept.Turn], killing an opponent reduces current [Fatigue|Concept.Fatigue] by " + ::MSU.Text.colorPositive("10%") + " of [Base|Concept.BaseAttribute] [Maximum Fatigue|Concept.MaximumFatigue]."
        mode = "pattern"
        en = "Once per [turn|Concept.Turn], killing an opponent reduces current [Fatigue|Concept.Fatigue] by <::MSU.Text.colorPositive(10%)> of [Base|Concept.BaseAttribute] [Maximum Fatigue|Concept.MaximumFatigue]."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_BearDown.::UPD.getDescription().Fluff
    {
        en = "'Give their 'ed a nice knock, then move in for the kill!'"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_BearDown.::UPD.getDescription().Effects.Description
    {
        // "Gain " + ::MSU.Text.colorPositive("+15%") + " chance to hit the head and " + ::MSU.Text.colorPositive("33%") + " reduced [threshold|Concept.InjuryThreshold] to inflict [injuries|Concept.InjuryTemporary] when attacking a [$ $|Skill+rf_rattled_effect], [$ $|Skill+stunned_effect], [$ $|Skill+dazed_effect], [$ $|Skill+net_effect], [$ $|Skill+sleeping_effect], [$ $|Skill+staggered_effect], [$ $|Skill+web_effect], or [$ $|Skill+rooted_effect] target."
        mode = "pattern"
        en = "Gain <::MSU.Text.colorPositive(+15%)> chance to hit the head and <::MSU.Text.colorPositive(33%)> reduced [threshold|Concept.InjuryThreshold] to inflict [injuries|Concept.InjuryTemporary] when attacking a [$ $|Skill+rf_rattled_effect], [$ $|Skill+stunned_effect], [$ $|Skill+dazed_effect], [$ $|Skill+net_effect], [$ $|Skill+sleeping_effect], [$ $|Skill+staggered_effect], [$ $|Skill+web_effect], or [$ $|Skill+rooted_effect] target."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_BestialVigor.::UPD.getDescription().Fluff
    {
        en = "Unleash the beast within!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_BestialVigor.::UPD.getDescription().Effects.Description
    {
        en = "Unlocks the [$ $|Skill+rf_bestial_vigor_skill] skill which can be used to reduce [Fatigue|Concept.Fatigue] and gain [Action Points|Concept.ActionPoints] during combat."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_BetweenTheEyes.::UPD.getDescription().Fluff
    {
        en = "Like splitting butter!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_BetweenTheEyes.::UPD.getDescription().Requirement
    {
        en = "Melee Attack"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_BetweenTheEyes.::UPD.getDescription().Effects.Description
    {
        en = "Unlocks the [$ $|Skill+rf_between_the_eyes_skill] skill."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_BetweenTheRibs.::UPD.getDescription().Fluff
    {
        en = "Striking when an enemy is distracted allows this character to aim for the vulnerable bits!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_BetweenTheRibs.::UPD.getDescription().Requirement
    {
        en = "Piercing Attack with Dagger"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_BetweenTheRibs.::UPD.getDescription().Effects.Description
    {
        // "Attacks against [surrounded|Concept.Surrounding] targets deal " + ::MSU.Text.colorPositive("10%") + " more damage and have " + ::MSU.Text.colorPositive("+10%") + " armor penetration per character surrounding the target."
        mode = "pattern"
        en = "Attacks against [surrounded|Concept.Surrounding] targets deal <::MSU.Text.colorPositive(10%)> more damage and have <::MSU.Text.colorPositive(+10%)> armor penetration per character surrounding the target."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Blitzkrieg.::UPD.getDescription().Fluff
    {
        en = "It will be over in a flash!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Blitzkrieg.::UPD.getDescription().Effects.Description
    {
        en = "Unlocks the [$ $|Skill+rf_blitzkrieg_skill] skill which allows you and the rest of your company to gain the [$ $|Skill+adrenaline_effect] effect."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Bloodlust.::UPD.getDescription().Fluff
    {
        en = "When surrounded by carnage, you feel revitalized and right at home!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Bloodlust.::UPD.getDescription().Effects.Description
    {
        // "After inflicting a fatality, gain " + ::MSU.Text.colorPositive("2") + " stacks of Bloodlust, up to a maximum of 2 stacks.",
        mode = "pattern"
        en = "After inflicting a fatality, gain <::MSU.Text.colorPositive(2)> stacks of Bloodlust, up to a maximum of 2 stacks."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Bloodlust.::UPD.getDescription().Effects.Description
    {
        // "For each stack [Resolve|Concept.Bravery], [Initiative|Concept.Initiative] and [Fatigue Recovery|Concept.FatigueRecovery] rate are increased by " + ::MSU.Text.colorPositive("15%") + " stacking [additively|Concept.StackAdditively].",
        mode = "pattern"
        en = "For each stack [Resolve|Concept.Bravery], [Initiative|Concept.Initiative] and [Fatigue Recovery|Concept.FatigueRecovery] rate are increased by <::MSU.Text.colorPositive(15%)> stacking [additively|Concept.StackAdditively]."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Bloodlust.::UPD.getDescription().Effects.Description
    {
        // "You lose " + ::MSU.Text.colorNegative("1") + " stack at the start of every [turn|Concept.Turn]."
        mode = "pattern"
        en = "You lose <::MSU.Text.colorNegative(1)> stack at the start of every [turn|Concept.Turn]."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Command.::UPD.getDescription().Fluff
    {
        en = "'You shall do it!'"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Command.::UPD.getDescription().Effects.Description
    {
        en = "Unlocks the [$ $|Skill+rf_command_skill] skill which allows you move allies forward in the turn order."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_CalculatedStrikes.::UPD.getDescription().Fluff
    {
        en = "Take your time and strike true!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_CalculatedStrikes.::UPD.getDescription().Effects.Description
    {
        // "Deal " + ::MSU.Text.colorPositive("20%") + " more damage against anyone who has not started their [turn|Concept.Turn] yet in the current [round|Concept.Round]."
        mode = "pattern"
        en = "Deal <::MSU.Text.colorPositive(20%)> more damage against anyone who has not started their [turn|Concept.Turn] yet in the current [round|Concept.Round]."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_CalculatedStrikes.::UPD.getDescription().Effects.Description
    {
        // "[Initiative|Concept.Initiative] is reduced by " + ::MSU.Text.colorNegative("20%") + "."
        mode = "pattern"
        en = "[Initiative|Concept.Initiative] is reduced by <::MSU.Text.colorNegative(20%)>."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_CheapTrick.::UPD.getDescription().Fluff
    {
        en = "Fighting dirty? We call that winning."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_CheapTrick.::UPD.getDescription().Effects.Description
    {
        en = "Unlocks the [$ $|Skill+rf_cheap_trick_skill] skill which increases the hitchance of your next attack but reduces its damage."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_DeathDealer.::UPD.getDescription().Fluff
    {
        en = "Like wheat before a scythe!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_DeathDealer.::UPD.getDescription().Requirement
    {
        en = "Melee AOE Attack"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_DeathDealer.::UPD.getDescription().Effects.Description
    {
        // "Melee [AOE|Concept.AOE] attacks gain " + ::MSU.Text.colorPositive("+10%") + " chance to hit and deal " + ::MSU.Text.colorPositive("10%") + " increased damage."
        mode = "pattern"
        en = "Melee [AOE|Concept.AOE] attacks gain <::MSU.Text.colorPositive(+10%)> chance to hit and deal <::MSU.Text.colorPositive(10%)> increased damage."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Bolster.::UPD.getDescription().Fluff
    {
        en = "Your battle brothers feel confident when you're there backing them up!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Bolster.::UPD.getDescription().Requirement
    {
        en = "Weapon with 6 or more [Reach|Concept.Reach]"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Bolster.::UPD.getDescription().Effects.Description
    {
        en = "While not [engaged in melee|Concept.ZoneOfControl], whenever you attack, hit or miss, trigger a Positive [Morale Check|Concept.Morale] for adjacent members of your company who are not [fleeing|Concept.Morale]."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_BoneBreaker.::UPD.getDescription().Fluff
    {
        en = "Snap, crunch, crumble. Music to your ears!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_BoneBreaker.::UPD.getDescription().Requirement
    {
        en = "Blunt Attack with Mace"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_BoneBreaker.::UPD.getDescription().Effects.Description
    {
        // "Attacks that do at least " + ::MSU.Text.colorNegative(5) + " damage to [Hitpoints|Concept.Hitpoints] and apply a valid [status effect|Concept.StatusEffect] or are against characters with a valid [status effect|Concept.StatusEffect] have a chance to inflict an [injury|Concept.Injury]. This chance is " + ::MSU.Text.colorPositive("100%") + " for two-handed maces and " + ::MSU.Text.colorPositive("50%") + " for one-handed maces.",
        mode = "pattern"
        en = "Attacks that do at least <::MSU.Text.colorNegative(5)> damage to [Hitpoints|Concept.Hitpoints] and apply a valid [status effect|Concept.StatusEffect] or are against characters with a valid [status effect|Concept.StatusEffect] have a chance to inflict an [injury|Concept.Injury]. This chance is <::MSU.Text.colorPositive(100%)> for two-handed maces and <::MSU.Text.colorPositive(50%)> for one-handed maces."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_BoneBreaker.::UPD.getDescription().Effects.Description
    {
        en = "If the damage was sufficient to inflict an [injury|Concept.Injury], it inflicts an additional [injury|Concept.Injury]."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_BoneBreaker.::UPD.getDescription().Effects.Description
    {
        en = "In a single turn, cannot trigger more than once on the same target."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_BoneBreaker.::UPD.getDescription().Effects.Description
    {
        en = "Valid status effects include: [$ $|Skill+stunned_effect], [$ $|Skill+net_effect], [$ $|Skill+web_effect], [$ $|Skill+rooted_effect], [$ $|Skill+sleeping_effect]."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Bully.::UPD.getDescription().Fluff
    {
        en = "Did you say stop?"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Bully.::UPD.getDescription().Effects.Description
    {
        // "Attacks against characters with a lower [morale|Concept.Morale] than you deal " + ::MSU.Text.colorPositive("10%") + " more damage per level of [morale|Concept.Morale] difference."
        mode = "pattern"
        en = "Attacks against characters with a lower [morale|Concept.Morale] than you deal <::MSU.Text.colorPositive(10%)> more damage per level of [morale|Concept.Morale] difference."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Bulwark.::UPD.getDescription().Fluff
    {
        en = "'Not much to be afraid of behind a suit of plate!'"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Bulwark.::UPD.getDescription().Effects.Description
    {
        // "Gain " + ::MSU.Text.colorPositive("5%") + " of your current combined head and body armor durability as [Resolve|Concept.Bravery] during [morale checks|Concept.Morale]. This is doubled against negative [morale checks|Concept.Morale].",
        mode = "pattern"
        en = "Gain <::MSU.Text.colorPositive(5%)> of your current combined head and body armor durability as [Resolve|Concept.Bravery] during [morale checks|Concept.Morale]. This is doubled against negative [morale checks|Concept.Morale]."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Bulwark.::UPD.getDescription().Effects.Description
    {
        en = "Does nothing against mental attacks."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Finesse.::UPD.getDescription().Fluff
    {
        en = "Years of combat training have given you insight into the most efficient way of carrying yourself on the battlefield."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Finesse.::UPD.getDescription().Effects.Description
    {
        // "[Fatigue|Concept.Fatigue] cost of skills is reduced by " + ::MSU.Text.colorPositive("20%") + "."
        mode = "pattern"
        en = "[Fatigue|Concept.Fatigue] cost of skills is reduced by <::MSU.Text.colorPositive(20%)>."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Centurion.::UPD.getDescription().Fluff
    {
        en = "Faster!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Centurion.::UPD.getDescription().Effects.Description
    {
        en = "Triggers the [$ $|Skill+rf_centurion_command_effect] effect for allied skeletons up to 6 tiles away."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Combo.::UPD.getDescription().Fluff
    {
        en = "The good ole' one-two."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Combo.::UPD.getDescription().Effects.Description
    {
        // "Using any skill that costs [Action Points|Concept.ActionPoints] reduces the [Action Point|Concept.ActionPoints] cost of all skills by " + ::MSU.Text.colorPositive("1") + " to a minimum of 3.",
        mode = "pattern"
        en = "Using any skill that costs [Action Points|Concept.ActionPoints] reduces the [Action Point|Concept.ActionPoints] cost of all skills by <::MSU.Text.colorPositive(1)> to a minimum of 3."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Combo.::UPD.getDescription().Effects.Description
    {
        en = "The effect expires upon using any non-free skill, [waiting|Concept.Wait] or ending your [turn|Concept.Turn]."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_ConcussiveStrikes.::UPD.getDescription().Fluff
    {
        en = "A strike to the head from this character means goodnight!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_ConcussiveStrikes.::UPD.getDescription().Effects.Description
    {
        en = "Hits to the head with one-handed maces [stun|Skill+stunned_effect] for 1 [turn|Concept.Turn] if the target is already [$ $|Skill+dazed_effect] or if the attack inflicts [$ $|Skill+dazed_effect]. Otherwise inflict [$ $|Skill+dazed_effect] for 1 [turn|Concept.Turn] instead."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_ConcussiveStrikes.::UPD.getDescription().Effects.Description
    {
        en = "Hits to the head with two-handed maces [stun|Skill+stunned_effect] the target for 1 [turn|Concept.Turn]."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Decanus.::UPD.getDescription().Fluff
    {
        en = "Fight in formation!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Decanus.::UPD.getDescription().Effects.Description
    {
        en = "Triggers the [$ $|Skill+rf_decanus_command_effect] effect for allied skeletons up to 4 tiles away."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Decisive.::UPD.getDescription().Fluff
    {
        en = "There is no time to wait!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Decisive.::UPD.getDescription().Effects.Description
    {
        en = "Gain a stack whenever you end your [turn|Concept.Turn] without having used [Wait|Concept.Wait], up to a maximum of 3 stacks."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Decisive.::UPD.getDescription().Effects.Description
    {
        // "[Resolve|Concept.Bravery] and [Initiative|Concept.Initiative] are both increased by " + ::MSU.Text.colorPositive("15%") + " while you have at least 1 stack.",
        mode = "pattern"
        en = "[Resolve|Concept.Bravery] and [Initiative|Concept.Initiative] are both increased by <::MSU.Text.colorPositive(15%)> while you have at least 1 stack."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Decisive.::UPD.getDescription().Effects.Description
    {
        // "Skills build up " + ::MSU.Text.colorPositive("15%") + " less [Fatigue|Concept.Fatigue] while you have at least 2 stacks.",
        mode = "pattern"
        en = "Skills build up <::MSU.Text.colorPositive(15%)> less [Fatigue|Concept.Fatigue] while you have at least 2 stacks."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Decisive.::UPD.getDescription().Effects.Description
    {
        // "Deal " + ::MSU.Text.colorPositive("15%") + " more damage while you have 3 stacks.",
        mode = "pattern"
        en = "Deal <::MSU.Text.colorPositive(15%)> more damage while you have 3 stacks."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Decisive.::UPD.getDescription().Effects.Description
    {
        en = "You lose all stacks if you use [Wait|Concept.Wait]."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_DeepCuts.::UPD.getDescription().Fluff
    {
        en = "You know the best whetstone techniques to get your cutting edge wickedly sharp!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_DeepCuts.::UPD.getDescription().Requirement
    {
        en = "Cutting Damage"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_DeepCuts.::UPD.getDescription().Effects.Description
    {
        // "During your [turn|Concept.Turn], after a successful attack against a target, all subsequent attacks have a " + ::MSU.Text.colorNegative("33%") + " reduced [threshold|Concept.InjuryThreshold] to inflict [injury|Concept.InjuryTemporary] and will inflict [$ $|Skill+bleeding_effect]. If any of the attacks inflicted an [injury|Concept.InjuryTemporary]., the attacks inflict additional [$ $|Skill+bleeding_effect].",
        mode = "pattern"
        en = "During your [turn|Concept.Turn], after a successful attack against a target, all subsequent attacks have a <::MSU.Text.colorNegative(33%)> reduced [threshold|Concept.InjuryThreshold] to inflict [injury|Concept.InjuryTemporary] and will inflict [$ $|Skill+bleeding_effect]. If any of the attacks inflicted an [injury|Concept.InjuryTemporary]., the attacks inflict additional [$ $|Skill+bleeding_effect]."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_DeepCuts.::UPD.getDescription().Effects.Description
    {
        en = "The effect expires upon switching your target, moving, swapping an item, waiting or ending a [turn|Concept.Turn], or using any skill except a cutting attack."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_DeepImpact.::UPD.getDescription().Fluff
    {
        en = "'Roll out the barrel, feel it in your bones!'"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_DeepImpact.::UPD.getDescription().Requirement
    {
        en = "Blunt Attack with Hammer"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_DeepImpact.::UPD.getDescription().Effects.Description
    {
        en = "Unlocks the [$ $|Skill+rf_deep_impact_skill] skill which allows you to debilitate a target."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_DentArmor.::UPD.getDescription().Fluff
    {
        en = "'Can't fight if they can't walk.'"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_DentArmor.::UPD.getDescription().Requirement
    {
        en = "Blunt Damage"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_DentArmor.::UPD.getDescription().Effects.Description
    {
        // "Successful attacks have a " + ::MSU.Text.colorPositive("66%") + " chance to apply the [$ $|Skill+rf_dented_armor_effect] effect."
        mode = "pattern"
        en = "Successful attacks have a <::MSU.Text.colorPositive(66%)> chance to apply the [$ $|Skill+rf_dented_armor_effect] effect."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_DiscoveredTalent.::UPD.getDescription().Fluff
    {
        en = "You don't know where it came from, but you've suddenly started excelling at everything you do!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_DiscoveredTalent.::UPD.getDescription().Effects.Description
    {
        // "Every time you spend a level-up, gain between " + ::MSU.Text.colorPositive(1) + " and " + ::MSU.Text.colorPositive(3) + " [talent|Concept.Talent] stars in a random attribute in which you have fewer than 3 stars.",
        mode = "pattern"
        en = "Every time you spend a level-up, gain between <::MSU.Text.colorPositive(1)> and <::MSU.Text.colorPositive(3)> [talent|Concept.Talent] stars in a random attribute in which you have fewer than 3 stars."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_DiscoveredTalent.::UPD.getDescription().Effects.Description
    {
        en = "Can only trigger once per attribute and cannot increase the number of [talent|Concept.Talent] stars in an attribute beyond 3."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_DiscoveredTalent.::UPD.getDescription().Footer.::MSU.Text.colorNegative()
    {
        // Footer = ::MSU.Text.colorNegative("This perk cannot be picked after you have spent a perk point elsewhere. This perk cannot be refunded.")
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(This perk cannot be picked after you have spent a perk point elsewhere. This perk cannot be refunded.)>"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Dismantle.::UPD.getDescription().Fluff
    {
        en = "Strip them of their protection while they still wear it!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Dismantle.::UPD.getDescription().Requirement
    {
        en = "Cutting Attack with Axe"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Dismantle.::UPD.getDescription().Effects.Description
    {
        // "Every successful hit has a chance to apply the [$ $|Skill+rf_dismantled_effect] effect, which causes the target to receive a stacking " + ::MSU.Text.colorNegative("+20%") + " damage received ignoring armor on the body part hit for the remainder of the combat.",
        mode = "pattern"
        en = "Every successful hit has a chance to apply the [$ $|Skill+rf_dismantled_effect] effect, which causes the target to receive a stacking <::MSU.Text.colorNegative(+20%)> damage received ignoring armor on the body part hit for the remainder of the combat."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Dismantle.::UPD.getDescription().Effects.Description
    {
        en = "The chance is equal to the ratio of armor damage inflicted to remaining armor on the body part hit."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Dismemberment.::UPD.getDescription().Fluff
    {
        en = "Welcome to the chopping block!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Dismemberment.::UPD.getDescription().Effects.Description
    {
        en = "When inflicting an [injury|Concept.InjuryTemporary] with an attack, if you meet the [threshold|Concept.InjuryThreshold] for the lowest possible injury, instead inflict one with the highest [threshold|Concept.InjuryThreshold]."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Dismemberment.::UPD.getDescription().Effects.Description
    {
        // "This [injury|Concept.InjuryTemporary] triggers at least one additional [morale check|Concept.Morale] on the target and can trigger up to " + ::MSU.Text.colorNegative(3) + " [morale checks|Concept.Morale], one for every " + ::MSU.Text.colorPositive("33%") + " of [Hitpoints|Concept.Hitpoints] damage dealt compared to remaining [Hitpoints|Concept.Hitpoints]."
        mode = "pattern"
        en = "This [injury|Concept.InjuryTemporary] triggers at least one additional [morale check|Concept.Morale] on the target and can trigger up to <::MSU.Text.colorNegative(3)> [morale checks|Concept.Morale], one for every <::MSU.Text.colorPositive(33%)> of [Hitpoints|Concept.Hitpoints] damage dealt compared to remaining [Hitpoints|Concept.Hitpoints]."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_DoubleStrike.::UPD.getDescription().Fluff
    {
        en = "Here, have another!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_DoubleStrike.::UPD.getDescription().Effects.Description
    {
        // "A successful hit increases the damage of your next attack by " + ::MSU.Text.colorNegative("20%") + ".",
        mode = "pattern"
        en = "A successful hit increases the damage of your next attack by <::MSU.Text.colorNegative(20%)>."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_DoubleStrike.::UPD.getDescription().Effects.Description
    {
        en = "The effect is lost upon moving, swapping an item, using any skill except a single-target attack, missing an attack, or [waiting|Concept.Wait] or ending your [turn|Concept.Turn]."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_DynamicDuo.::UPD.getDescription().Fluff
    {
        en = "You've learned that you fight best with a buddy to watch your back!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_DynamicDuo.::UPD.getDescription().Effects.Description
    {
        en = "Allows you to choose another member of your company as your partner. You will remain partners until one of you dies or leaves the company. You and your partner gain the following bonuses when there is no ally next to you or your partner."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_DynamicDuo.::UPD.getDescription().Effects.Description
    {
        // "Gain " + ::MSU.Text.colorPositive("+10") + " [Melee Skill|Concept.MeleeSkill] against enemies that attack your partner, and " + ::MSU.Text.colorPositive("+10") + " [Melee Defense|Concept.MeleeDefense] against enemies attacked by your partner, for one [turn|Concept.Turn].",
        mode = "pattern"
        en = "Gain <::MSU.Text.colorPositive(+10)> [Melee Skill|Concept.MeleeSkill] against enemies that attack your partner, and <::MSU.Text.colorPositive(+10)> [Melee Defense|Concept.MeleeDefense] against enemies attacked by your partner, for one [turn|Concept.Turn]."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_DynamicDuo.::UPD.getDescription().Effects.Description
    {
        // "A partner\'s melee [AOE|Concept.AOE] attacks never have more than " + ::MSU.Text.colorPositive(::Const.Combat.MV_HitChanceMin + "%") + " chance to hit their partner and inflict " + ::MSU.Text.colorPositive("50%") + " less damage.",
        mode = "pattern"
        en = "A partner's melee [AOE|Concept.AOE] attacks never have more than <::MSU.Text.colorPositive(::Const.Combat.MV_HitChanceMin + %)> chance to hit their partner and inflict <::MSU.Text.colorPositive(50%)> less damage."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_DynamicDuo.::UPD.getDescription().Effects.Description
    {
        en = "The partner does not need to learn this [perk|Concept.Perk] in order to gain the benefits."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_DynamicDuo.::UPD.getDescription().Effects.Description
    {
        en = "Gain the [$ $|Skill+rf_dynamic_duo_shuffle_skill] skill that allows you to swap places with your partner once per [turn|Concept.Turn] and put them next in the [turn|Concept.Turn] order immediately after you."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_EnGarde.::UPD.getDescription().Fluff
    {
        en = "You've become so well-practiced with a blade that attacking and defending are done congruously!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_EnGarde.::UPD.getDescription().Effects.Description
    {
        // "With less than " + ::MSU.Text.colorNegative("10") + " weight in your offhand, southern swords retain their double grip bonus and use [$ $|Skill+gash_skill] instead of [$ $|Skill+slash] when performing free attacks."
        mode = "pattern"
        en = "With less than <::MSU.Text.colorNegative(10)> weight in your offhand, southern swords retain their double grip bonus and use [$ $|Skill+gash_skill] instead of [$ $|Skill+slash] when performing free attacks."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_EnGarde.::UPD.getDescription().Effects.Description
    {
        // "Use [$ $|Skill+riposte] for free at the end of your [turn|Concept.Turn] if you have access to [$ $|Skill+riposte]. Otherwise, gain [$ $|Perk+perk_rf_rebuke] instead for one [turn|Concept.Turn], with an additional chance of " + ::MSU.Text.colorPositive("+15%") + " for returning a missed attack. The attacks triggered from this [$ $|Perk+perk_rf_rebuke] do not build [Fatigue|Concept.Fatigue].",
        mode = "pattern"
        en = "Use [$ $|Skill+riposte] for free at the end of your [turn|Concept.Turn] if you have access to [$ $|Skill+riposte]. Otherwise, gain [$ $|Perk+perk_rf_rebuke] instead for one [turn|Concept.Turn], with an additional chance of <::MSU.Text.colorPositive(+15%)> for returning a missed attack. The attacks triggered from this [$ $|Perk+perk_rf_rebuke] do not build [Fatigue|Concept.Fatigue]."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_EnGarde.::UPD.getDescription().Effects.Description
    {
        // "You only gain the free [$ $|Skill+riposte_effect] or [$ $|Perk+perk_rf_rebuke] if you have at least " + ::MSU.Text.colorNegative(15) + " [Fatigue|Concept.Fatigue] remaining, but this does not cost any [Action Points|Concept.ActionPoints] nor builds any [Fatigue|Concept.Fatigue]."
        mode = "pattern"
        en = "You only gain the free [$ $|Skill+riposte_effect] or [$ $|Perk+perk_rf_rebuke] if you have at least <::MSU.Text.colorNegative(15)> [Fatigue|Concept.Fatigue] remaining, but this does not cost any [Action Points|Concept.ActionPoints] nor builds any [Fatigue|Concept.Fatigue]."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Entrenched.::UPD.getDescription().Fluff
    {
        en = "You've learned to fight in formation, trusting in the comrades to your front and sides to keep you safe while you go to work!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Entrenched.::UPD.getDescription().Effects.Description
    {
        // "When standing adjacent to an ally wielding a melee weapon who is not [engaged in melee|Concept.ZoneOfControl], gain " + ::MSU.Text.colorPositive("+7") + " [Ranged Skill|Concept.RangeSkill], [Ranged Defense|Concept.RangeDefense], and [Resolve|Concept.Bravery]. The bonus increases by " + ::MSU.Text.colorPositive("+2") + " every [turn|Concept.Turn] up to a maximum of " + ::MSU.Text.colorPositive("+15") + " as long as you continue to start your [turn|Concept.Turn] adjacent to any ally wielding a melee weapon who is not [engaged in melee|Concept.ZoneOfControl]."
        mode = "pattern"
        en = "When standing adjacent to an ally wielding a melee weapon who is not [engaged in melee|Concept.ZoneOfControl], gain <::MSU.Text.colorPositive(+7)> [Ranged Skill|Concept.RangeSkill], [Ranged Defense|Concept.RangeDefense], and [Resolve|Concept.Bravery]. The bonus increases by <::MSU.Text.colorPositive(+2)> every [turn|Concept.Turn] up to a maximum of <::MSU.Text.colorPositive(+15)> as long as you continue to start your [turn|Concept.Turn] adjacent to any ally wielding a melee weapon who is not [engaged in melee|Concept.ZoneOfControl]."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_ExploitOpening.::UPD.getDescription().Fluff
    {
        en = "A low shield. A slobby stab. A fake stumble. All are ways that you've learned to tempt your opponent into a fatal false move!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_ExploitOpening.::UPD.getDescription().Effects.Description
    {
        // "Against opponents who have missed a melee attack against you gain " + ::MSU.Text.colorPositive("+10%") + " chance to hit or ignore the defense granted by shield, whichever is greater, and deal " + ::MSU.Text.colorPositive("20%") + " more damage. Expires upon your next attack or [waiting|Concept.Wait] or ending your [turn|Concept.Turn]."
        mode = "pattern"
        en = "Against opponents who have missed a melee attack against you gain <::MSU.Text.colorPositive(+10%)> chance to hit or ignore the defense granted by shield, whichever is greater, and deal <::MSU.Text.colorPositive(20%)> more damage. Expires upon your next attack or [waiting|Concept.Wait] or ending your [turn|Concept.Turn]."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_ExudeConfidence.::UPD.getDescription().Fluff
    {
        en = "With you by their side, your comrades feel they can conquer mountains!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_ExudeConfidence.::UPD.getDescription().Effects.Description
    {
        // "At the start of your [turn|Concept.Turn], if you have at least Steady [morale|Concept.Morale], improve the [morale state|Concept.Morale] of adjacent allies by " + ::MSU.Text.colorPositive(1) + " as long as their [morale state|Concept.Morale] is lower than yours."
        mode = "pattern"
        en = "At the start of your [turn|Concept.Turn], if you have at least Steady [morale|Concept.Morale], improve the [morale state|Concept.Morale] of adjacent allies by <::MSU.Text.colorPositive(1)> as long as their [morale state|Concept.Morale] is lower than yours."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_FailedPotential.::UPD.getDescription().Fluff
    {
        // Fluff = "This character looked promising, but either due to bad luck or simply lack of talent, they have not fulfilled the potential you thought they had. " + ::MSU.Text.colorNegative("This perk does nothing."),
        mode = "pattern"
        en = "This character looked promising, but either due to bad luck or simply lack of talent, they have not fulfilled the potential you thought they had. <::MSU.Text.colorNegative(This perk does nothing.)>"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_FamilyPride.::UPD.getDescription().Fluff
    {
        en = "Death before dishonor!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_FamilyPride.::UPD.getDescription().Effects.Description
    {
        en = "Always start battles at Confident [morale|Concept.Morale]."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_FamilyPride.::UPD.getDescription().Effects.Description
    {
        // "[Resolve|Concept.Bravery] is increased by " + ::MSU.Text.colorPositive("50%") + " against negative [morale checks|Concept.Morale]."
        mode = "pattern"
        en = "[Resolve|Concept.Bravery] is increased by <::MSU.Text.colorPositive(50%)> against negative [morale checks|Concept.Morale]."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_FamilyPride.::UPD.getDescription().Effects.Description
    {
        en = "Removes the [$ $|Skill+insecure_trait] and [$ $|Skill+dastard_trait] traits."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Fencer.::UPD.getDescription().Fluff
    {
        en = "Master the art of fighting with a nimble sword."
        es = ""
    }
    // en = "Fencing Sword"
    // en base_es
    // context: ::MSU.Table.merge().RF_Fencer.::UPD.getDescription().Effects.Description
    {
        // "Skills build up " + ::MSU.Text.colorPositive("20%") + " less [Fatigue|Concept.Fatigue] and gain " + ::MSU.Text.colorPositive("+10%") + " chance to hit.",
        mode = "pattern"
        en = "Skills build up <::MSU.Text.colorPositive(20%)> less [Fatigue|Concept.Fatigue] and gain <::MSU.Text.colorPositive(+10%)> chance to hit."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Fencer.::UPD.getDescription().Effects.Description
    {
        en = "The Damage Type requirement from [$ $|Skill+rf_passing_step_skill] is removed."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Fencer.::UPD.getDescription().Effects.Description
    {
        // "When using a one-handed fencing sword, the [Action Point|Concept.ActionPoints] costs of [$ $|Skill+rf_sword_thrust_skill], [$ $|Skill+riposte] and [$ $|Skill+lunge_skill] are reduced by " + ::MSU.Text.colorPositive(1) + ".",
        mode = "pattern"
        en = "When using a one-handed fencing sword, the [Action Point|Concept.ActionPoints] costs of [$ $|Skill+rf_sword_thrust_skill], [$ $|Skill+riposte] and [$ $|Skill+lunge_skill] are reduced by <::MSU.Text.colorPositive(1)>."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Fencer.::UPD.getDescription().Effects.Description
    {
        // "When using a two-handed fencing sword, the range of [$ $|Skill+lunge_skill] is increased by " + ::MSU.Text.colorPositive(1) + " tile."
        mode = "pattern"
        en = "When using a two-handed fencing sword, the range of [$ $|Skill+lunge_skill] is increased by <::MSU.Text.colorPositive(1)> tile."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_FeralRage.::UPD.getDescription().Fluff
    {
        en = "Like sheep before a wolf!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_FeralRage.::UPD.getDescription().Effects.Description
    {
        en = "Gain stacking rage during combat. You gain 1 rage for getting hit, 3 for killing a target, and 2 for every successful hit against an adjacent target. You lose 3 rage at the start of every [turn|Concept.Turn]."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_FeralRage.::UPD.getDescription().Effects.Description
    {
        // "Each stack of rage increases [Resolve|Concept.Bravery] and [Initiative|Concept.Initiative] by " + ::MSU.Text.colorPositive("+2") + " and Melee Damage by " + ::MSU.Text.colorPositive("2%") + ". Each stack lowers [Melee Defense|Concept.MeleeDefense] by " + ::MSU.Text.colorNegative("-1") + " and lowers damage received by " + ::MSU.Text.colorPositive("2%") + ", up to a maximum of 70%."
        mode = "pattern"
        en = "Each stack of rage increases [Resolve|Concept.Bravery] and [Initiative|Concept.Initiative] by <::MSU.Text.colorPositive(+2)> and Melee Damage by <::MSU.Text.colorPositive(2%)>. Each stack lowers [Melee Defense|Concept.MeleeDefense] by <::MSU.Text.colorNegative(-1)> and lowers damage received by <::MSU.Text.colorPositive(2%)>, up to a maximum of 70%."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_FlailSpinner.::UPD.getDescription().Fluff
    {
        en = "Use the momentum of your flail to enable quick follow-up blows!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_FlailSpinner.::UPD.getDescription().Effects.Description
    {
        // "During your turn, attacks have a " + ::MSU.Text.colorPositive("50%") + " chance to perform a free extra attack of the same type with " + ::MSU.Text.colorNegative("50%") + " reduced damage."
        mode = "pattern"
        en = "During your turn, attacks have a <::MSU.Text.colorPositive(50%)> chance to perform a free extra attack of the same type with <::MSU.Text.colorNegative(50%)> reduced damage."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_FlamingArrows.::UPD.getDescription().Fluff
    {
        en = "Burn them all!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_FlamingArrows.::UPD.getDescription().Effects.Description
    {
        en = "Unlocks the [$ $|Skill+rf_flaming_arrows_skill] skill."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_FollowUp.::UPD.getDescription().Fluff
    {
        en = "'When your buddy's hittin' 'em, you hit 'em too!'"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_FollowUp.::UPD.getDescription().Effects.Description
    {
        en = "Unlocks the [$ $|Skill+rf_follow_up_skill] skill which allows you to attack enemies who are hit by your allies during your allies' [turn|Concept.Turn]."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_FormidableApproach.::UPD.getDescription().Fluff
    {
        en = "Make them think twice about getting close!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_FormidableApproach.::UPD.getDescription().Effects.Description
    {
        // "Gain " + ::MSU.Text.colorPositive("+1") + " [Reach|Concept.Reach].",
        mode = "pattern"
        en = "Gain <::MSU.Text.colorPositive(+1)> [Reach|Concept.Reach]."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_FormidableApproach.::UPD.getDescription().Effects.Description
    {
        // "The bonus from each point of [Reach Advantage|Concept.ReachAdvantage] you have is increased by " + ::MSU.Text.colorPositive("+1") + " against enemies in your [Zone of Control|Concept.ZoneOfControl] until they hit you. After being hit this effect expires, but is reset if the [Zone of Control|Concept.ZoneOfControl] is broken."
        mode = "pattern"
        en = "The bonus from each point of [Reach Advantage|Concept.ReachAdvantage] you have is increased by <::MSU.Text.colorPositive(+1)> against enemies in your [Zone of Control|Concept.ZoneOfControl] until they hit you. After being hit this effect expires, but is reset if the [Zone of Control|Concept.ZoneOfControl] is broken."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_FreshAndFurious.::UPD.getDescription().Fluff
    {
        en = "The period of vigor at the beginning of the fight is when you do the most damage!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_FreshAndFurious.::UPD.getDescription().Effects.Description
    {
        // "Before [waiting|Concept.Wait] in a [round|Concept.Round], the first skill use that costs [Action Points|Concept.ActionPoints] refunds " + ::MSU.Text.colorPositive("half") + " of its [Action Point|Concept.ActionPoint] cost.",
        mode = "pattern"
        en = "Before [waiting|Concept.Wait] in a [round|Concept.Round], the first skill use that costs [Action Points|Concept.ActionPoints] refunds <::MSU.Text.colorPositive(half)> of its [Action Point|Concept.ActionPoint] cost."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_FreshAndFurious.::UPD.getDescription().Effects.Description
    {
        // "The effect becomes disabled if you start a [turn|Concept.Turn] with " + ::MSU.Text.colorNegative("30%") + " or more [Fatigue|Concept.Fatigue] built and remains disabled until you use [$ $|Skill+recover_skill]."
        mode = "pattern"
        en = "The effect becomes disabled if you start a [turn|Concept.Turn] with <::MSU.Text.colorNegative(30%)> or more [Fatigue|Concept.Fatigue] built and remains disabled until you use [$ $|Skill+recover_skill]."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_FromAllSides.::UPD.getDescription().Fluff
    {
        en = "You've learned to use the unpredictable swings of your flail to keep your enemies guessing!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_FromAllSides.::UPD.getDescription().Effects.Description
    {
        // "Successful hits from Flails progressively reduce the target's [Melee Defense|Concept.MeleeDefense] and [Ranged Defense|Concept.RangeDefense] by a stacking " + ::MSU.Text.colorNegative(-5) + " for one [turn|Concept.Turn].",
        mode = "pattern"
        en = "Successful hits from Flails progressively reduce the target's [Melee Defense|Concept.MeleeDefense] and [Ranged Defense|Concept.RangeDefense] by a stacking <::MSU.Text.colorNegative(-5)> for one [turn|Concept.Turn]."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_FromAllSides.::UPD.getDescription().Effects.Description
    {
        en = "The effect is doubled if the attacks hit the head."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_FruitsOfLabor.::UPD.getDescription().Fluff
    {
        en = "You've quickly realized that your years of hard labor give you an edge in mercenary work!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_FruitsOfLabor.::UPD.getDescription().Effects.Description
    {
        // "[Hitpoints|Concept.Hitpoints] and [Maximum Fatigue|Concept.MaximumFatigue] are increased by " + ::MSU.Text.colorPositive("10%") + " of their respective base values."
        mode = "pattern"
        en = "[Hitpoints|Concept.Hitpoints] and [Maximum Fatigue|Concept.MaximumFatigue] are increased by <::MSU.Text.colorPositive(10%)> of their respective base values."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Ghostlike.::UPD.getDescription().Fluff
    {
        en = "Blink and you'll miss me."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Ghostlike.::UPD.getDescription().Requirement
    {
        en = "Total armor weight up to 20"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Ghostlike.::UPD.getDescription().Effects.Description
    {
        en = "When the number of adjacent allies is greater than or equal to the number of adjacent enemies, you may ignore [Zone of Control|Concept.ZoneOfControl] for your next movement action."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Ghostlike.::UPD.getDescription().Effects.Description
    {
        // "When wielding a melee weapon with up to 4 [Reach|Concept.Reach] and ending your movement next to a [surrounded|Concept.Surrounding] enemy, the next attack against that enemy deals " + ::MSU.Text.colorPositive("25%") + " more damage and " + ::MSU.Text.colorPositive("+20%") + " damage ignoring armor. This bonus expires upon taking any action other than an attack."
        mode = "pattern"
        en = "When wielding a melee weapon with up to 4 [Reach|Concept.Reach] and ending your movement next to a [surrounded|Concept.Surrounding] enemy, the next attack against that enemy deals <::MSU.Text.colorPositive(25%)> more damage and <::MSU.Text.colorPositive(+20%)> damage ignoring armor. This bonus expires upon taking any action other than an attack."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_HaleAndHearty.::UPD.getDescription().Fluff
    {
        en = "'Who's this chunk of meat?'"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_HaleAndHearty.::UPD.getDescription().Effects.Description
    {
        // "Fatigue Recovery is increased by " + ::MSU.Text.colorPositive("5%") + " of your [Maximum Fatigue|Concept.MaximumFatigue] after gear."
        mode = "pattern"
        en = "Fatigue Recovery is increased by <::MSU.Text.colorPositive(5%)> of your [Maximum Fatigue|Concept.MaximumFatigue] after gear."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_TrickstersPurses.::UPD.getDescription().Fluff
    {
        en = "My bags contain goodies of all sorts..."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_TrickstersPurses.::UPD.getDescription().Effects.Description
    {
        en = "Unlocks the [$ $|Skill+rf_pocket_sand_skill] skill which allows you to store sand in your empty [bag slots|Concept.BagSlots] to distract nearby enemies with."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_HipShooter.::UPD.getDescription().Fluff
    {
        en = "They shall cower in the shade of your arrows!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_HipShooter.::UPD.getDescription().Effects.Description
    {
        // "The [Action Point|Concept.ActionPoints] cost of [$ $|Skill+quick_shot] is reduced by " + ::MSU.Text.colorPositive(1) + ".",
        mode = "pattern"
        en = "The [Action Point|Concept.ActionPoints] cost of [$ $|Skill+quick_shot] is reduced by <::MSU.Text.colorPositive(1)>."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_HipShooter.::UPD.getDescription().Effects.Description
    {
        // "Each subsequent [$ $|Skill+quick_shot] in a [turn|Concept.Turn] builds " + ::MSU.Text.colorNegative("10%") + " more [Fatigue|Concept.Fatigue]."
        mode = "pattern"
        en = "Each subsequent [$ $|Skill+quick_shot] in a [turn|Concept.Turn] builds <::MSU.Text.colorNegative(10%)> more [Fatigue|Concept.Fatigue]."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_HoldSteady.::UPD.getDescription().Fluff
    {
        en = "Direct your troops to stand their ground!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_HoldSteady.::UPD.getDescription().Effects.Description
    {
        en = "Unlocks the [$ $|Skill+rf_hold_steady_skill] skill which allows you and nearby allies to gain increased [Melee Defense|Concept.MeleeDefense], [Ranged Defense|Concept.RangeDefense] and [Resolve|Concept.Bravery] and immunity to being [$ $|Skill+stunned_effect], knocked back or grabbed."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Hybridization.::UPD.getDescription().Fluff
    {
        en = "'Hatchet, throwing axe, spear, javelin... they all kill just the same!'"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Hybridization.::UPD.getDescription().Effects.Description
    {
        // "Gain " + ::MSU.Text.colorPositive("10%") + " of your Base [Ranged Skill|Concept.RangeSkill] as additional [Melee Skill|Concept.MeleeSkill] and [Melee Defense|Concept.MeleeDefense].",
        mode = "pattern"
        en = "Gain <::MSU.Text.colorPositive(10%)> of your Base [Ranged Skill|Concept.RangeSkill] as additional [Melee Skill|Concept.MeleeSkill] and [Melee Defense|Concept.MeleeDefense]."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Hybridization.::UPD.getDescription().Effects.Description
    {
        // "Throwing attacks gain " + ::MSU.Text.colorPositive("20%") + " of your current [Melee Skill|Concept.MeleeSkill] as additional chance to hit."
        mode = "pattern"
        en = "Throwing attacks gain <::MSU.Text.colorPositive(20%)> of your current [Melee Skill|Concept.MeleeSkill] as additional chance to hit."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Hybridization.::UPD.getDescription().Effects.Description
    {
        en = "Can switch to or from a throwing weapon for free once per [turn|Concept.Turn]. Does not stack with other free swap skills."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Supporter.::UPD.getDescription().Fluff
    {
        en = "I've got your back!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Supporter.::UPD.getDescription().Effects.Description
    {
        // "Once per [turn|Concept.Turn], after you use a skill targeting an adjacent ally, recover " + ::MSU.Text.colorPositive("3") + " [Action Points|Concept.ActionPoints]."
        mode = "pattern"
        en = "Once per [turn|Concept.Turn], after you use a skill targeting an adjacent ally, recover <::MSU.Text.colorPositive(3)> [Action Points|Concept.ActionPoints]."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Supporter.::UPD.getDescription().Effects.Description
    {
        en = "Gain the [$ $|Skill+rf_encourage_skill] skill which allows you to increase the [morale|Concept.Morale] of an ally."
        es = ""
    }
    // context: ::MSU.Table.merge().InspiringPresence.::UPD.getDescription().Fluff
    {
        en = "Standing next to the company's banner inspires your men to go beyond their limits!"
        es = ""
    }
    // context: ::MSU.Table.merge().InspiringPresence.::UPD.getDescription().Requirement
    {
        en = "Banner"
        es = ""
    }
    // context: ::MSU.Table.merge().InspiringPresence.::UPD.getDescription().Effects.Description
    {
        // "Any ally who is adjacent to an enemy, or is adjacent to an ally who is adjacent to an enemy, gains " + ::MSU.Text.colorPositive("+3") + " [Action Points|Concept.ActionPoints] as long as they start their [turn|Concept.Turn] adjacent to you.",
        mode = "pattern"
        en = "Any ally who is adjacent to an enemy, or is adjacent to an ally who is adjacent to an enemy, gains <::MSU.Text.colorPositive(+3)> [Action Points|Concept.ActionPoints] as long as they start their [turn|Concept.Turn] adjacent to you."
        es = ""
    }
    // context: ::MSU.Table.merge().InspiringPresence.::UPD.getDescription().Effects.Description
    {
        en = "Only members of your company are considered allies for this [perk|Concept.Perk]."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_IronSights.::UPD.getDescription().Fluff
    {
        en = "With a little tinkering, you've managed to rig up sighting methods for your ranged weapons that allow more focused shots!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_IronSights.::UPD.getDescription().Effects.Description
    {
        // "Attacks have an additional " + ::MSU.Text.colorPositive("25%") + " chance to hit the head.",
        mode = "pattern"
        en = "Attacks have an additional <::MSU.Text.colorPositive(25%)> chance to hit the head."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_IronSights.::UPD.getDescription().Effects.Description
    {
        // "Headshots from firearms apply the [$ $|Skill+shellshocked_effect] effect except on characters with " + ::Const.MoraleStateName[::Const.MoraleState.Ignore] + " [morale|Concept.Morale]."
        mode = "pattern"
        en = "Headshots from firearms apply the [$ $|Skill+shellshocked_effect] effect except on characters with <::Const.MoraleStateName[::Const.MoraleState.Ignore]> [morale|Concept.Morale]."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Kingfisher.::UPD.getDescription().Fluff
    {
        en = "'Teach a man to fish and he'll be worth his salt to the end of his days.'"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Kingfisher.::UPD.getDescription().Effects.Description
    {
        en = "During your [turn|Concept.Turn], while holding a [net|Item+throwing_net], every successful melee attack against an adjacent target has a chance, equal to the hit chance, to [trap|Skill+net_effect] the target without expending the [net|Item+throwing_net]."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Kingfisher.::UPD.getDescription().Effects.Description
    {
        en = "You cannot use or swap this [net|Item+throwing_net] until the target breaks free or dies. Attempts to break free are always successful."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Kingfisher.::UPD.getDescription().Effects.Description
    {
        en = "If you move away from the target, the target remains [trapped|Skill+net_effect] but you lose the [net|Item+throwing_net]."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Kingfisher.::UPD.getDescription().Effects.Description
    {
        // "Gain " + ::MSU.Text.colorPositive("+2") + " [Reach|Concept.Reach] while holding a [net|Item+throwing_net] and not currently [trapping|Skill+net_effect] a target."
        mode = "pattern"
        en = "Gain <::MSU.Text.colorPositive(+2)> [Reach|Concept.Reach] while holding a [net|Item+throwing_net] and not currently [trapping|Skill+net_effect] a target."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_KingOfAllWeapons.::UPD.getDescription().Fluff
    {
        en = "One King to rule them all!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_KingOfAllWeapons.::UPD.getDescription().Requirement
    {
        en = "Piercing Attack with Spear"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_KingOfAllWeapons.::UPD.getDescription().Effects.Description
    {
        // "Attacks have a chance equal to " + ::MSU.Text.colorPositive("66%") + " of your current [Melee Skill|Concept.MeleeSkill] to target the body part with the lower armor."
        mode = "pattern"
        en = "Attacks have a chance equal to <::MSU.Text.colorPositive(66%)> of your current [Melee Skill|Concept.MeleeSkill] to target the body part with the lower armor."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Legatus.::UPD.getDescription().Fluff
    {
        en = "Conquer them all!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Legatus.::UPD.getDescription().Effects.Description
    {
        en = "Triggers the [$ $|Skill+rf_legatus_command_effect] effect for allied skeletons up to 8 tiles away."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Leverage.::UPD.getDescription().Fluff
    {
        en = "Use the reach of your weapon to find an angle on the head!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Leverage.::UPD.getDescription().Requirement
    {
        en = "Weapon with a Max Range of 2 tiles"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Leverage.::UPD.getDescription().Effects.Description
    {
        // "When attacking a target at a range of 2 tiles, gain " + ::MSU.Text.colorNegative("+20%") + " chance to hit the head."
        mode = "pattern"
        en = "When attacking a target at a range of 2 tiles, gain <::MSU.Text.colorNegative(+20%)> chance to hit the head."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_LineBreaker.::UPD.getDescription().Fluff
    {
        en = "'Make way for the bad guy!'"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_LineBreaker.::UPD.getDescription().Effects.Description
    {
        // "[$ $|Skill+knock_back] gains " + ::MSU.Text.colorPositive("+15%") + " chance to hit."
        mode = "pattern"
        en = "[$ $|Skill+knock_back] gains <::MSU.Text.colorPositive(+15%)> chance to hit."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_LineBreaker.::UPD.getDescription().Effects.Description
    {
        en = "Unlocks the [$ $|Skill+rf_shield_bash_skill] skill which allows you to [daze|Skill+dazed_effect] a target."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_LineBreaker.::UPD.getDescription().Effects.Description
    {
        en = "Unlocks the [$ $|Skill+rf_line_breaker_skill] skill which allows you to knock back an enemy and take their place, all in one action."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Poise.::UPD.getDescription().Fluff
    {
        en = "Specialize in Medium Armor! Not as nimble as some but more lithe than others!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Poise.::UPD.getDescription().Effects.Description
    {
        // "Damage to [Hitpoints|Concept.Hitpoints] is reduced by " + ::MSU.Text.colorPositive("30%") + " and to Armor by " + ::MSU.Text.colorPositive("20%") + ".",
        mode = "pattern"
        en = "Damage to [Hitpoints|Concept.Hitpoints] is reduced by <::MSU.Text.colorPositive(30%)> and to Armor by <::MSU.Text.colorPositive(20%)>."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Poise.::UPD.getDescription().Effects.Description
    {
        en = "The bonus drops exponentially when wearing head and body armor whose total penalty to [Maximum Fatigue|Concept.MaximumFatigue] exceeds 35 and is more than 30% of your [Base|Concept.BaseAttribute] [Maximum Fatigue|Concept.Fatigue] including the effects of [traits|Concept.Trait] and [permanent injuries|Concept.InjuryPermanent]."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Poise.::UPD.getDescription().Effects.Description
    {
        en = "Cannot be learned if you have [$ $|Perk+perk_nimble] or [$ $|Perk+perk_battle_forged]."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_LongReach.::UPD.getDescription().Fluff
    {
        en = "'If the target is watchin' the head of yer pike, they're sure not watchin' their back!'"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_LongReach.::UPD.getDescription().Effects.Description
    {
        en = "Enemies within 2 tiles are considered [surrounded|Concept.Surrounding] by you for the purposes of hit-chance bonus for any allies attacking that target."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_ManOfSteel.::UPD.getDescription().Fluff
    {
        en = "'S' is the symbol for 'Hope'"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_ManOfSteel.::UPD.getDescription().Effects.Description
    {
        // "Armor penetrating damage received is reduced by a percentage equal to " + ::MSU.Text.colorPositive("10%") + " of the current durability of the armor piece hit."
        mode = "pattern"
        en = "Armor penetrating damage received is reduced by a percentage equal to <::MSU.Text.colorPositive(10%)> of the current durability of the armor piece hit."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Mauler.::UPD.getDescription().Fluff
    {
        en = "Flesh is the canvas on which you paint!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Mauler.::UPD.getDescription().Requirement
    {
        en = "Cutting Attack with Cleaver"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Mauler.::UPD.getDescription().Effects.Description
    {
        en = "Attacks from cleavers apply an additional stack of [$ $|Skill+bleeding_effect] on the target."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Mauler.::UPD.getDescription().Effects.Description
    {
        // "When attacking a target which already has at least 3 stacks of [$ $|Skill+bleeding_effect], you have a " + ::MSU.Text.colorPositive("33%") + " chance to apply an injury. If the attack already applied an injury, this applies an additional injury."
        mode = "pattern"
        en = "When attacking a target which already has at least 3 stacks of [$ $|Skill+bleeding_effect], you have a <::MSU.Text.colorPositive(33%)> chance to apply an injury. If the attack already applied an injury, this applies an additional injury."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Marksmanship.::UPD.getDescription().Fluff
    {
        en = "Intuitively calculate wind velocity and distance to target your enemies' weak spots!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Marksmanship.::UPD.getDescription().Effects.Description
    {
        // "Gain " + ::MSU.Text.colorPositive("10%") + " of your Base [Ranged Skill|Concept.RangeSkill] as additional Minimum and Maximum Damage."
        mode = "pattern"
        en = "Gain <::MSU.Text.colorPositive(10%)> of your Base [Ranged Skill|Concept.RangeSkill] as additional Minimum and Maximum Damage."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Menacing.::UPD.getDescription().Fluff
    {
        en = "Your appearance gives your enemies a bit of doubt!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Menacing.::UPD.getDescription().Effects.Description
    {
        // "Lower the [Resolve|Concept.Bravery] of adjacent enemies by " + ::MSU.Text.colorNegative("-10") + " during [morale checks|Concept.Morale]."
        mode = "pattern"
        en = "Lower the [Resolve|Concept.Bravery] of adjacent enemies by <::MSU.Text.colorNegative(-10)> during [morale checks|Concept.Morale]."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Mentor.::UPD.getDescription().Fluff
    {
        en = "I shall guide you to greatness!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Mentor.::UPD.getDescription().Effects.Description
    {
        en = "The student of this character gains the [$ $|Skill+rf_mentors_presence_effect] effect."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Mentor.::UPD.getDescription().Effects.Description
    {
        // "If the student dies, this character will immediately recover " + ::MSU.Text.colorPositive("50%") + " of built [Fatigue|Concept.Fatigue] and gain the [$ $|Skill+adrenaline_effect] effect."
        mode = "pattern"
        en = "If the student dies, this character will immediately recover <::MSU.Text.colorPositive(50%)> of built [Fatigue|Concept.Fatigue] and gain the [$ $|Skill+adrenaline_effect] effect."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_NailedIt.::UPD.getDescription().Fluff
    {
        en = "'One javelin to the head will take 'em right out!'"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_NailedIt.::UPD.getDescription().Requirement
    {
        en = "Ranged attack"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_NailedIt.::UPD.getDescription().Effects.Description
    {
        // "Gain " + ::MSU.Text.colorPositive("+25%") + " chance to hit the head at a distance of 2 tiles. For every tile beyond that, this bonus is reduced by " + ::MSU.Text.colorNegative("-5%") + ".",
        mode = "pattern"
        en = "Gain <::MSU.Text.colorPositive(+25%)> chance to hit the head at a distance of 2 tiles. For every tile beyond that, this bonus is reduced by <::MSU.Text.colorNegative(-5%)>."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_NailedIt.::UPD.getDescription().Effects.Description
    {
        // "The penalty to hitchance from obstructed line of sight is reduced by " + ::MSU.Text.colorPositive("50%") + " at a distance of 2 tiles."
        mode = "pattern"
        en = "The penalty to hitchance from obstructed line of sight is reduced by <::MSU.Text.colorPositive(50%)> at a distance of 2 tiles."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_OffhandTraining.::UPD.getDescription().Fluff
    {
        en = "Frequent use of tools with your offhand has given you an enviable level of ambidexterity!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_OffhandTraining.::UPD.getDescription().Requirement
    {
        en = "Offhand Item weighing less than 10"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_OffhandTraining.::UPD.getDescription().Effects.Description
    {
        // "Once per [turn|Concept.Turn], the first use of your offhand item weighing less than " + ::MSU.Text.colorNegative(10) + " costs no [Action Points|Concept.ActionPoints].",
        mode = "pattern"
        en = "Once per [turn|Concept.Turn], the first use of your offhand item weighing less than <::MSU.Text.colorNegative(10)> costs no [Action Points|Concept.ActionPoints]."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_OffhandTraining.::UPD.getDescription().Effects.Description
    {
        en = "When equipped with a net, gain the [$ $|Skill+rf_trip_artist_effect] effect."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Opportunist.::UPD.getDescription().Fluff
    {
        en = "'I'm not lootin' Captain! Just grabbing my javelin!'"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Opportunist.::UPD.getDescription().Effects.Description
    {
        // "The first two throwing attacks during a battle have their [Action Point|Concept.ActionPoints] costs " + ::MSU.Text.colorPositive("halved") + ". This effect only lasts until the end of your second [turn|Concept.Turn].",
        mode = "pattern"
        en = "The first two throwing attacks during a battle have their [Action Point|Concept.ActionPoints] costs <::MSU.Text.colorPositive(halved)>. This effect only lasts until the end of your second [turn|Concept.Turn]."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Opportunist.::UPD.getDescription().Effects.Description
    {
        // "When using a throwing weapon which uses ammo, whenever you end your movement over an enemy\'s corpse during your [turn|Concept.Turn], recover " + ::MSU.Text.colorPositive(1) + " ammo. Immediately afterward, the next throwing attack costs " + ::MSU.Text.colorPositive("no") + " [Action Points|Concept.ActionPoints] and builds " + ::MSU.Text.colorPositive("50%") + " less [Fatigue|Concept.Fatigue].",
        mode = "pattern"
        en = "When using a throwing weapon which uses ammo, whenever you end your movement over an enemy's corpse during your [turn|Concept.Turn], recover <::MSU.Text.colorPositive(1)> ammo. Immediately afterward, the next throwing attack costs <::MSU.Text.colorPositive(no)> [Action Points|Concept.ActionPoints] and builds <::MSU.Text.colorPositive(50%)> less [Fatigue|Concept.Fatigue]."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Opportunist.::UPD.getDescription().Effects.Description
    {
        en = "A corpse can only be used once per combat and cannot be used by multiple characters with this perk."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_PassingStep.::UPD.getDescription().Fluff
    {
        en = "Practiced footwork allows you to dance around your opponents!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_PassingStep.::UPD.getDescription().Effects.Description
    {
        en = "Unlocks the [$ $|Skill+rf_passing_step_skill] skill which, immediately after a successful attack, allows you to move one tile ignoring [Zone of Control|Concept.ZoneOfControl] with reduced [Action Point|Concept.ActionPoints] cost and [Fatigue|Concept.Fatigue] cost of movement."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_PassingStep.::UPD.getDescription().Effects.Description
    {
        en = "Only works with Two-Handed swords or with One-Handed swords with the offhand free."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_PatternRecognition.::UPD.getDescription().Fluff
    {
        en = "Your experience in battle has led to you being able to quickly adapt to an opponent's fighting style!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_PatternRecognition.::UPD.getDescription().Effects.Description
    {
        // "Every time an opponent attacks you in melee or you attack an opponent, gain a stacking " + ::MSU.Text.colorPositive("+3") + " [Melee Skill|Concept.MeleeSkill] and [Melee Defense|Concept.MeleeDefense] against that opponent for the remainder of the combat.",
        mode = "pattern"
        en = "Every time an opponent attacks you in melee or you attack an opponent, gain a stacking <::MSU.Text.colorPositive(+3)> [Melee Skill|Concept.MeleeSkill] and [Melee Defense|Concept.MeleeDefense] against that opponent for the remainder of the combat."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_PatternRecognition.::UPD.getDescription().Effects.Description
    {
        // "Once the total bonus reaches " + ::MSU.Text.colorPositive(15) + ", all subsequent attacks increase it by " + ::MSU.Text.colorPositive("+1") + " only."
        mode = "pattern"
        en = "Once the total bonus reaches <::MSU.Text.colorPositive(15)>, all subsequent attacks increase it by <::MSU.Text.colorPositive(+1)> only."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Phalanx.::UPD.getDescription().Fluff
    {
        en = "Learn the ancient art of fighting in a formation."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Phalanx.::UPD.getDescription().Requirement
    {
        en = "Two-Handed Weapon with Piercing Attack, or Shield"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Phalanx.::UPD.getDescription().Effects.Description
    {
        // "When attacking or defending in melee, gain " + ::MSU.Text.colorPositive("+1") + " [Reach|Concept.Reach] per adjacent ally who is wielding a two-handed weapon with a piercing attack or a shield.",
        mode = "pattern"
        en = "When attacking or defending in melee, gain <::MSU.Text.colorPositive(+1)> [Reach|Concept.Reach] per adjacent ally who is wielding a two-handed weapon with a piercing attack or a shield."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Phalanx.::UPD.getDescription().Effects.Description
    {
        en = "Ignore the defense malus from being [surrounded|Concept.Surrounding] by enemies up to the number of such adjacent allies. This includes enemies with the [$ $|Perk+perk_backstabber] perk."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Phalanx.::UPD.getDescription().Effects.Description
    {
        en = "Does not work with bucklers."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Professional.::UPD.getDescription().Fluff
    {
        en = "You're a professional, experienced fighter!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Professional.::UPD.getDescription().Effects.Description
    {
        en = "Gain the first two [perks|Concept.Perk] in a random melee perk group that you have access to."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_PromisedPotential.::UPD.getDescription().Fluff
    {
        en = "The Captain said he'd take a gamble on you, but you'd better not disappoint!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_PromisedPotential.::UPD.getDescription().Effects.Description
    {
        // "Upon reaching level 11, this perk has a " + ::MSU.Text.colorPositive("50%") + " chance of being replaced with [$ $|Perk+perk_rf_realized_potential].",
        mode = "pattern"
        en = "Upon reaching level 11, this perk has a <::MSU.Text.colorPositive(50%)> chance of being replaced with [$ $|Perk+perk_rf_realized_potential]."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_PromisedPotential.::UPD.getDescription().Effects.Description
    {
        en = "If unsuccessful, this perk is replaced by [$ $|Perk+perk_rf_failed_potential] which does nothing."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_PromisedPotential.::UPD.getDescription().Effects.Description
    {
        // "A [$ $|Skill+player_character_trait] has a " + ::MSU.Text.colorPositive("100%") + " chance to succeed."
        mode = "pattern"
        en = "A [$ $|Skill+player_character_trait] has a <::MSU.Text.colorPositive(100%)> chance to succeed."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Onslaught.::UPD.getDescription().Fluff
    {
        en = "Break their ranks, break their backs, break them all!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Onslaught.::UPD.getDescription().Effects.Description
    {
        en = "Unlocks the [$ $|Skill+rf_onslaught_skill] skill which allows you and nearby members of your company to gain increased [Initiative|Concept.Initiative], [Melee Skill|Concept.MeleeSkill] and one use of the [$ $|Skill+rf_line_breaker_skill] skill for 2 [rounds|Concept.Round]. This use of [$ $|Skill+rf_line_breaker_skill] has a reduced [Action Point|Concept.ActionPoints] and [Fatigue|Concept.Fatigue] cost."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Rattle.::UPD.getDescription().Fluff
    {
        en = "Rattle your enemies to their bones to weaken them!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Rattle.::UPD.getDescription().Effects.Description
    {
        en = "Every hit applies the [$ $|Skill+rf_rattled_effect] effect for one [turn|Concept.Turn]."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_RealizedPotential.::UPD.getDescription().Fluff
    {
        en = "From bones to brawn! This character has truly come a long way. Who was once a dreg of society is now a full-fledged mercenary."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_RealizedPotential.::UPD.getDescription().Effects.Description
    {
        // "Require " + ::MSU.Text.colorNegative("100%") + " more daily wage.",
        mode = "pattern"
        en = "Require <::MSU.Text.colorNegative(100%)> more daily wage."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_RealizedPotential.::UPD.getDescription().Effects.Description
    {
        en = "Refund all spent Perk Points."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_RealizedPotential.::UPD.getDescription().Effects.Description
    {
        // "Gain " + ::MSU.Text.colorPositive("+1") + " Perk Point.",
        mode = "pattern"
        en = "Gain <::MSU.Text.colorPositive(+1)> Perk Point."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_RealizedPotential.::UPD.getDescription().Effects.Description
    {
        // "Gain " + ::MSU.Text.colorPositive("1") + " random Shared Perk Group.",
        mode = "pattern"
        en = "Gain <::MSU.Text.colorPositive(1)> random Shared Perk Group."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_RealizedPotential.::UPD.getDescription().Effects.Description
    {
        // "Gain " + ::MSU.Text.colorPositive("2") + " random Weapon Perk Groups.",
        mode = "pattern"
        en = "Gain <::MSU.Text.colorPositive(2)> random Weapon Perk Groups."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_RealizedPotential.::UPD.getDescription().Effects.Description
    {
        // "All Attributes are increased by " + ::MSU.Text.colorPositive("+15") + "."
        mode = "pattern"
        en = "All Attributes are increased by <::MSU.Text.colorPositive(+15)>."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Rebuke.::UPD.getDescription().Fluff
    {
        en = "Show 'em how it's done!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Rebuke.::UPD.getDescription().Effects.Description
    {
        // "Gain a " + ::MSU.Text.colorPositive("25%") + " chance to perform an attack against an adjacent opponent who misses a melee attack against you. This attack costs no [Action Points|Concept.ActionPoints] but can only trigger if you have enough [Fatigue|Concept.Fatigue] to afford it. A resolve check is triggered for you, and if successful, the attack builds no [Fatigue|Concept.Fatigue].",
        mode = "pattern"
        en = "Gain a <::MSU.Text.colorPositive(25%)> chance to perform an attack against an adjacent opponent who misses a melee attack against you. This attack costs no [Action Points|Concept.ActionPoints] but can only trigger if you have enough [Fatigue|Concept.Fatigue] to afford it. A resolve check is triggered for you, and if successful, the attack builds no [Fatigue|Concept.Fatigue]."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Rebuke.::UPD.getDescription().Effects.Description
    {
        // "When wielding a shield, the chance is increased by an additional " + ::MSU.Text.colorPositive("+15%") + " and the attack does not build or require any [Fatigue|Concept.Fatigue]."
        mode = "pattern"
        en = "When wielding a shield, the chance is increased by an additional <::MSU.Text.colorPositive(+15%)> and the attack does not build or require any [Fatigue|Concept.Fatigue]."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_RisingStar.::UPD.getDescription().Fluff
    {
        en = "Captain said take it slow and steady and I could become a legend someday!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_RisingStar.::UPD.getDescription().Effects.Description
    {
        // "[Experience|Concept.Experience] gained is increased by " + ::MSU.Text.colorPositive("20%") + " for the next 5 [levels|Concept.Level] and by " + ::MSU.Text.colorPositive("5%") + " after that."
        mode = "pattern"
        en = "[Experience|Concept.Experience] gained is increased by <::MSU.Text.colorPositive(20%)> for the next 5 [levels|Concept.Level] and by <::MSU.Text.colorPositive(5%)> after that."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_RisingStar.::UPD.getDescription().Effects.Description
    {
        // "Gain " + ::MSU.Text.colorPositive(2) + " perk points upon completing your next 5 [levels|Concept.Level] after picking this perk."
        mode = "pattern"
        en = "Gain <::MSU.Text.colorPositive(2)> perk points upon completing your next 5 [levels|Concept.Level] after picking this perk."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Sanguinary.::UPD.getDescription().Fluff
    {
        en = "Make it rain blood!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Sanguinary.::UPD.getDescription().Effects.Description
    {
        // "The first 2 [fatalities|Concept.Fatality] during your [turn|Concept.Turn] instantly restore " + ::MSU.Text.colorPositive(3) + " [Action Points|Concept.ActionPoints] each.",
        mode = "pattern"
        en = "The first 2 [fatalities|Concept.Fatality] during your [turn|Concept.Turn] instantly restore <::MSU.Text.colorPositive(3)> [Action Points|Concept.ActionPoints] each."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Sanguinary.::UPD.getDescription().Effects.Description
    {
        en = "Can only trigger once per attack."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_SavageStrength.::UPD.getDescription().Fluff
    {
        en = "Orcs call me brother!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_SavageStrength.::UPD.getDescription().Effects.Description
    {
        // "The [Fatigue|Concept.Fatigue] cost of weapon skills is reduced by " + ::MSU.Text.colorNegative("25%") + "."
        mode = "pattern"
        en = "The [Fatigue|Concept.Fatigue] cost of weapon skills is reduced by <::MSU.Text.colorNegative(25%)>."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_SecondWind.::UPD.getDescription().Fluff
    {
        en = "I'm not done yet."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_SecondWind.::UPD.getDescription().Effects.Description
    {
        // "When you use [Wait|Concept.Wait], recover [Action Points|Concept.ActionPoints] until you have " + ::MSU.Text.colorPositive("4") + " [Action Points|Concept.ActionPoints]."
        mode = "pattern"
        en = "When you use [Wait|Concept.Wait], recover [Action Points|Concept.ActionPoints] until you have <::MSU.Text.colorPositive(4)> [Action Points|Concept.ActionPoints]."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_ShieldSergeant.::UPD.getDescription().Fluff
    {
        en = "SHIELDWAAAAAAAALL!!!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_ShieldSergeant.::UPD.getDescription().Effects.Description
    {
        en = "Allies with a shield will use [$ $|Skill+shieldwall] for free at the start of each battle."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_ShieldSergeant.::UPD.getDescription().Effects.Description
    {
        // "Allies within 2 tiles have the [Action Point|Concept.ActionPoints] and [Fatigue|Concept.Fatigue] costs of [$ $|Skill+shieldwall] halved. Cannot reduce the [Action Point|Concept.ActionPoints] cost below " + ::MSU.Text.colorNegative(2) + ".",
        mode = "pattern"
        en = "Allies within 2 tiles have the [Action Point|Concept.ActionPoints] and [Fatigue|Concept.Fatigue] costs of [$ $|Skill+shieldwall] halved. Cannot reduce the [Action Point|Concept.ActionPoints] cost below <::MSU.Text.colorNegative(2)>."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_ShieldSergeant.::UPD.getDescription().Effects.Description
    {
        en = "If you have the [$ $|Skill+shieldwall] skill available, any ally who starts or ends their [turn|Concept.Turn] adjacent to you will use [$ $|Skill+shieldwall] for free."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_ShieldSergeant.::UPD.getDescription().Effects.Description
    {
        en = "You will use [$ $|Skill+shieldwall] for free as long as you start or end your [turn|Concept.Turn] adjacent to an ally who has the [$ $|Skill+shieldwall] skill available."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_ShieldSergeant.::UPD.getDescription().Effects.Description
    {
        en = "Only members of your company are considered allies for the purposes of this [perk|Concept.Perk]."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_SmallTarget.::UPD.getDescription().Fluff
    {
        en = "Training against melons of all types has given you a penchant for hitting heads!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_SmallTarget.::UPD.getDescription().Effects.Description
    {
        // "All attacks, melee or ranged, gain " + ::MSU.Text.colorPositive("+10%") + " chance to hit the head."
        mode = "pattern"
        en = "All attacks, melee or ranged, gain <::MSU.Text.colorPositive(+10%)> chance to hit the head."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_SoulLink.::UPD.getDescription().Fluff
    {
        en = "Till death do us part!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_SoulLink.::UPD.getDescription().Effects.Description
    {
        en = "Link your soul with adjacent allies redirecting a portion of all incoming damage to [Hitpoints|Concept.Hitpoints] to a random adjacent ally. Does not work with allies that also have this perk."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_SteadyBrace.::UPD.getDescription().Fluff
    {
        en = "Hold your ground and take your time to line up a more accurate shot."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_SteadyBrace.::UPD.getDescription().Effects.Description
    {
        // "If you have not moved from your position during your [turn|Concept.Turn], ranged attacks from crossbows have " + ::MSU.Text.colorPositive("+10%") + " armor penetration and those from firearms have " + ::MSU.Text.colorPositive("+10%") + " chance to hit."
        mode = "pattern"
        en = "If you have not moved from your position during your [turn|Concept.Turn], ranged attacks from crossbows have <::MSU.Text.colorPositive(+10%)> armor penetration and those from firearms have <::MSU.Text.colorPositive(+10%)> chance to hit."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_StrengthInNumbers.::UPD.getDescription().Fluff
    {
        en = "'Yeah, skill doesn't mean so much when you're surrounded by 10 angry townsfolk with sharp pitchforks!'"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_StrengthInNumbers.::UPD.getDescription().Effects.Description
    {
        // "For each adjacent ally, gain " + ::MSU.Text.colorPositive("+2") + " [Melee Skill|Concept.MeleeSkill], [Ranged Skill|Concept.RangeSkill], [Melee Defense|Concept.MeleeDefense] and [Ranged Defense|Concept.RangeDefense] and " + ::MSU.Text.colorPositive("+5") + " [Resolve|Concept.Bravery]."
        mode = "pattern"
        en = "For each adjacent ally, gain <::MSU.Text.colorPositive(+2)> [Melee Skill|Concept.MeleeSkill], [Ranged Skill|Concept.RangeSkill], [Melee Defense|Concept.MeleeDefense] and [Ranged Defense|Concept.RangeDefense] and <::MSU.Text.colorPositive(+5)> [Resolve|Concept.Bravery]."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_SurvivalInstinct.::UPD.getDescription().Fluff
    {
        en = "Your will to live is strong!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_SurvivalInstinct.::UPD.getDescription().Effects.Description
    {
        // "Whenever you are attacked, gain a stacking bonus to [Melee Defense|Concept.MeleeDefense] and [Ranged Defense|Concept.RangeDefense] of " + ::MSU.Text.colorPositive("+2") + " on a miss and " + ::MSU.Text.colorPositive("+5") + " on a hit. This can stack up to " + ::MSU.Text.colorPositive("5") + " times for misses and up to " + ::MSU.Text.colorPositive("2") + " times for hits.",
        mode = "pattern"
        en = "Whenever you are attacked, gain a stacking bonus to [Melee Defense|Concept.MeleeDefense] and [Ranged Defense|Concept.RangeDefense] of <::MSU.Text.colorPositive(+2)> on a miss and <::MSU.Text.colorPositive(+5)> on a hit. This can stack up to <::MSU.Text.colorPositive(5)> times for misses and up to <::MSU.Text.colorPositive(2)> times for hits."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_SurvivalInstinct.::UPD.getDescription().Effects.Description
    {
        en = "At the start of every [turn|Concept.Turn] the bonus is reset except the bonus gained from getting hit which is retained for the remainder of the combat."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_SweepingStrikes.::UPD.getDescription().Fluff
    {
        en = "Keep your enemies at bay with the sweeping swings of your weapon!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_SweepingStrikes.::UPD.getDescription().Requirement
    {
        en = "Melee [AOE|Concept.AOE] attack"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_SweepingStrikes.::UPD.getDescription().Effects.Description
    {
        // "AOE attacks, hit or miss, increase your [Reach|Concept.Reach] by " + ::MSU.Text.colorPositive("+3") + ". Additionally, the targeted enemies\' [Reach|Concept.Reach] is reduced by " + ::MSU.Text.colorPositive("-3") + " for their attacks against you.",
        mode = "pattern"
        en = "AOE attacks, hit or miss, increase your [Reach|Concept.Reach] by <::MSU.Text.colorPositive(+3)>. Additionally, the targeted enemies' [Reach|Concept.Reach] is reduced by <::MSU.Text.colorPositive(-3)> for their attacks against you."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_SweepingStrikes.::UPD.getDescription().Effects.Description
    {
        en = "The [effect|Concept.StatusEffect] does not stack and lasts until the start of your next [turn|Concept.Turn]."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_SwiftStabs.::UPD.getDescription().Fluff
    {
        en = "Create an opening, then finish them!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_SwiftStabs.::UPD.getDescription().Effects.Description
    {
        // "A successful attack with your mainhand dagger reduces the [Action Point|Concept.ActionPoints] cost of all its skills by " + ::MSU.Text.colorPositive("2") + " to a minimum of " + ::MSU.Text.colorPositive("2") + " for the remainder of this [turn|Concept.Turn].",
        mode = "pattern"
        en = "A successful attack with your mainhand dagger reduces the [Action Point|Concept.ActionPoints] cost of all its skills by <::MSU.Text.colorPositive(2)> to a minimum of <::MSU.Text.colorPositive(2)> for the remainder of this [turn|Concept.Turn]."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_SwiftStabs.::UPD.getDescription().Effects.Description
    {
        en = "The effect expires upon missing an attack, switching your weapon, switching the target, killing the target, or using any skill that is not a dagger attack."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_SwordmasterBladeDancer.::UPD.getDescription().Fluff
    {
        en = "Let's Dance!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_SwordmasterBladeDancer.::UPD.getDescription().Effects.Description
    {
        en = "Gain additional [Initiative|Concept.Initiative] equal to the armor ignore percentage of your equipped sword."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_SwordmasterBladeDancer.::UPD.getDescription().Effects.Description
    {
        // "When using a non-fencing sword, the [Action Point|Concept.ActionPoints] cost of non-AOE skills is reduced by " + ::MSU.Text.colorPositive(1) + " and these skills build up " + ::MSU.Text.colorPositive("25%") + " less [Fatigue|Concept.Fatigue].",
        mode = "pattern"
        en = "When using a non-fencing sword, the [Action Point|Concept.ActionPoints] cost of non-AOE skills is reduced by <::MSU.Text.colorPositive(1)> and these skills build up <::MSU.Text.colorPositive(25%)> less [Fatigue|Concept.Fatigue]."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_SwordmasterBladeDancer.::UPD.getDescription().Effects.Description
    {
        en = "Allows [$ $|Skill+rf_passing_step_skill] to be usable even while holding something, e.g. a shield, in your offhand."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_SwordmasterBladeDancer.::UPD.getDescription().Effects.Description
    {
        // "[$ $|Skill+rf_passing_step_skill] costs " + ::MSU.Text.colorPositive(2) + " fewer [Action Points|Concept.ActionPoints] and builds " + ::MSU.Text.colorPositive(2) + " less [Fatigue|Concept.Fatigue], both down to a minimum of 0."
        mode = "pattern"
        en = "[$ $|Skill+rf_passing_step_skill] costs <::MSU.Text.colorPositive(2)> fewer [Action Points|Concept.ActionPoints] and builds <::MSU.Text.colorPositive(2)> less [Fatigue|Concept.Fatigue], both down to a minimum of 0."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_SwordmasterBladeDancer.::UPD.getDescription().Footer.::MSU.Text.colorNegative()
    {
        // Footer = ::MSU.Text.colorNegative("You can only pick ONE perk from the Swordmaster perk group.")
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(You can only pick ONE perk from the Swordmaster perk group.)>"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_SwordmasterGrappler.::UPD.getDescription().Fluff
    {
        en = "You have to fight for your place in this world."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_SwordmasterGrappler.::UPD.getDescription().Effects.Description
    {
        en = "Unlocks the [$ $|Skill+rf_swordmaster_kick_skill] skill which allows you to stagger a target, perform a free attack against them. If the attack is successful, the target is knocked back a tile."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_SwordmasterGrappler.::UPD.getDescription().Effects.Description
    {
        en = "Unlocks the [$ $|Skill+rf_swordmaster_push_through_skill] skill which allows you to stagger a target and perform a free attack against them. If the attack is successful, the target is knocked back a tile and you move into their place."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_SwordmasterGrappler.::UPD.getDescription().Effects.Description
    {
        en = "Unlocks the [$ $|Skill+rf_swordmaster_tackle_skill] which performs a free attack against the target. If the attack is successful, the target is [$ $|Skill+stunned_effect] and you exchange positions with the target."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_SwordmasterJuggernaut.::UPD.getDescription().Fluff
    {
        en = "There's a fine line between bravery and stupidity."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_SwordmasterJuggernaut.::UPD.getDescription().Requirement
    {
        en = "Two-Handed Non-Fencing Sword"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_SwordmasterJuggernaut.::UPD.getDescription().Effects.Description
    {
        en = "Unlocks the [$ $|Skill+rf_swordmaster_charge_skill] that allows you to close the gap with your opponents, and attack, all in one action."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_SwordmasterMetzger.::UPD.getDescription().Fluff
    {
        en = "A sword, too, can take someone's head off just fine!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_SwordmasterMetzger.::UPD.getDescription().Requirement
    {
        en = "Non-Fencing Sword"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_SwordmasterMetzger.::UPD.getDescription().Effects.Description
    {
        en = "Gain the [$ $|Skill+decapitate] skill with swords."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_SwordmasterMetzger.::UPD.getDescription().Effects.Description
    {
        en = "Gain all the perks of the Cleaver perk group when using a sword. Swords now additionally qualify as Cleavers for the purposes of these perks."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_SwordmasterMetzger.::UPD.getDescription().Effects.Description
    {
        en = "Attacks from swords inflict [$ $|Skill+bleeding_effect] on the target."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_SwordmasterMetzger.::UPD.getDescription().Effects.Description
    {
        en = "Adds the Cleaver perk group to this character's perk tree."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_SwordmasterPrecise.::UPD.getDescription().Fluff
    {
        en = "Let me show you how to thread a needle... blindfolded!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_SwordmasterPrecise.::UPD.getDescription().Effects.Description
    {
        // "Gain " + ::MSU.Text.colorPositive("+1") + " [Melee Skill|Concept.MeleeSkill] and [Melee Defense|Concept.MeleeDefense] and " + ::MSU.Text.colorPositive("+1%") + " additional damage ignoring armor per character level.",
        mode = "pattern"
        en = "Gain <::MSU.Text.colorPositive(+1)> [Melee Skill|Concept.MeleeSkill] and [Melee Defense|Concept.MeleeDefense] and <::MSU.Text.colorPositive(+1%)> additional damage ignoring armor per character level."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_SwordmasterPrecise.::UPD.getDescription().Effects.Description
    {
        // "While wielding a fencing type sword an additional " + ::MSU.Text.colorPositive("25%") + " of damage ignores armor."
        mode = "pattern"
        en = "While wielding a fencing type sword an additional <::MSU.Text.colorPositive(25%)> of damage ignores armor."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_SwordmasterReaper.::UPD.getDescription().Fluff
    {
        en = "Bring in the harvest!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_SwordmasterReaper.::UPD.getDescription().Effects.Description
    {
        // "The [Action Point|Concept.ActionPoints] costs of AOE sword skills is reduced by " + ::MSU.Text.colorPositive(2) + " and the [Fatigue|Concept.Fatigue] cost by " + ::MSU.Text.colorPositive("10%") + "."
        mode = "pattern"
        en = "The [Action Point|Concept.ActionPoints] costs of AOE sword skills is reduced by <::MSU.Text.colorPositive(2)> and the [Fatigue|Concept.Fatigue] cost by <::MSU.Text.colorPositive(10%)>."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_SwordmasterVersatileSwordsman.::UPD.getDescription().Fluff
    {
        en = "King of all trades. Jack of none."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_SwordmasterVersatileSwordsman.::UPD.getDescription().Effects.Description
    {
        en = "Unlocks three stances which can be switched to during combat for a small [Action Point|Concept.ActionPoints] and [Fatigue|Concept.Fatigue] cost to gain different effects that last as long as the stance is kept."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_TargetPractice.::UPD.getDescription().Fluff
    {
        en = "Time in training has allowed you to come up with an efficient way to organize your ammo, while increasing your accuracy!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_TargetPractice.::UPD.getDescription().Effects.Description
    {
        // "Ranged attacks gain " + ::MSU.Text.colorPositive("+10%") + " chance to hit against enemies wielding ranged weapons or enemies not in cover."
        mode = "pattern"
        en = "Ranged attacks gain <::MSU.Text.colorPositive(+10%)> chance to hit against enemies wielding ranged weapons or enemies not in cover."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Tempo.::UPD.getDescription().Fluff
    {
        en = "By keeping ahead of your opponent, you set the terms of engagement!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Tempo.::UPD.getDescription().Effects.Description
    {
        // "Gain " + ::MSU.Text.colorPositive(1) + " stack for every hit or miss against any target during your [turn|Concept.Turn]."
        mode = "pattern"
        en = "Gain <::MSU.Text.colorPositive(1)> stack for every hit or miss against any target during your [turn|Concept.Turn]."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Tempo.::UPD.getDescription().Effects.Description
    {
        // "Each stack increases your [Initiative|Concept.Initiative] by " + ::MSU.Text.colorPositive("+15") + ". This bonus is carried over into your next [turn|Concept.Turn] but only until the first skill used or upon [waiting|Concept.Wait] that [turn|Concept.Turn].",
        mode = "pattern"
        en = "Each stack increases your [Initiative|Concept.Initiative] by <::MSU.Text.colorPositive(+15)>. This bonus is carried over into your next [turn|Concept.Turn] but only until the first skill used or upon [waiting|Concept.Wait] that [turn|Concept.Turn]."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Tempo.::UPD.getDescription().Effects.Description
    {
        // "During a [turn|Concept.Turn] gain " + ::MSU.Text.colorPositive("half") + " of the stacks gained during the previous [turn|Concept.Turn] as additional [Action Points|Concept.ActionPoints] and attacks build up " + ::MSU.Text.colorPositive("5%") + " less [Fatigue|Concept.Fatigue] per such stack."
        mode = "pattern"
        en = "During a [turn|Concept.Turn] gain <::MSU.Text.colorPositive(half)> of the stacks gained during the previous [turn|Concept.Turn] as additional [Action Points|Concept.ActionPoints] and attacks build up <::MSU.Text.colorPositive(5%)> less [Fatigue|Concept.Fatigue] per such stack."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_TerrifyingVisage.::UPD.getDescription().Fluff
    {
        en = "Gaze upon your death!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_TerrifyingVisage.::UPD.getDescription().Effects.Description
    {
        en = "Each attack that does damage to [Hitpoints|Concept.Hitpoints] triggers a mental [morale check|Concept.Bravery] for the target. If the target fails the morale check, it gains the [$ $|Skill+horrified_effect] effect."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_TheRushOfBattle.::UPD.getDescription().Fluff
    {
        en = "'It's not uncommon to make it to the end of the battle not remembering any details, just that you slew many men!'"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_TheRushOfBattle.::UPD.getDescription().Effects.Description
    {
        // "Whenever you attack or are attacked, hit or miss, gain a stacking " + ::MSU.Text.colorPositive("+5") + " [Initiative|Concept.Initiative] and " + ::MSU.Text.colorPositive("+5%") + " reduction to the [Fatigue|Concept.Fatigue] cost of skills until the end of your next [turn|Concept.Turn], up to a maximum of " + ::MSU.Text.colorPositive("+25") + " and " + ::MSU.Text.colorPositive("+25%") + " respectively.",
        mode = "pattern"
        en = "Whenever you attack or are attacked, hit or miss, gain a stacking <::MSU.Text.colorPositive(+5)> [Initiative|Concept.Initiative] and <::MSU.Text.colorPositive(+5%)> reduction to the [Fatigue|Concept.Fatigue] cost of skills until the end of your next [turn|Concept.Turn], up to a maximum of <::MSU.Text.colorPositive(+25)> and <::MSU.Text.colorPositive(+25%)> respectively."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_TheRushOfBattle.::UPD.getDescription().Effects.Description
    {
        en = "Stacks gained during each [turn|Concept.Turn] are tracked separately."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_ThroughTheGaps.::UPD.getDescription().Fluff
    {
        en = "Learn to call your strikes and target gaps in your opponents' armor!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_ThroughTheGaps.::UPD.getDescription().Effects.Description
    {
        // "Attacks have a random " + ::MSU.Text.colorPositive("+10%") + " to " + ::MSU.Text.colorPositive("+25%") + " armor penetration."
        mode = "pattern"
        en = "Attacks have a random <::MSU.Text.colorPositive(+10%)> to <::MSU.Text.colorPositive(+25%)> armor penetration."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_ThroughTheRanks.::UPD.getDescription().Fluff
    {
        en = "'My projectiles find their own way'"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_ThroughTheRanks.::UPD.getDescription().Effects.Description
    {
        // "Ranged attacks have a " + ::MSU.Text.colorPositive("50%") + " reduced chance to inflict friendly fire."
        mode = "pattern"
        en = "Ranged attacks have a <::MSU.Text.colorPositive(50%)> reduced chance to inflict friendly fire."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_TrickShooter.::UPD.getDescription().Fluff
    {
        en = "Learn to shoot hot and fast!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_TrickShooter.::UPD.getDescription().Effects.Description
    {
        en = "Gain the [$ $|Perk+perk_rf_hip_shooter] and [$ $|Perk+perk_rf_flaming_arrows] perks."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_TripArtist.::UPD.getDescription().Fluff
    {
        en = "'Let me take you on a trip to the floor.'"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_TripArtist.::UPD.getDescription().Requirement
    {
        en = "Equipped Net"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_TripArtist.::UPD.getDescription().Effects.Description
    {
        en = "The first successful melee attack every [turn|Concept.Turn] against an adjacent target will apply the [$ $|Skill+staggered_effect] effect."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_TripArtist.::UPD.getDescription().Effects.Description
    {
        en = "When wielding a weapon with a [Reach|Concept.Reach] of less than 4, gain the difference in [Reach|Concept.Reach] up to 4."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Unstoppable.::UPD.getDescription().Fluff
    {
        en = "Once you get going, you cannot be stopped!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Unstoppable.::UPD.getDescription().Effects.Description
    {
        en = "As long as you have attacked at least once during your [turn|Concept.Turn], if you end the [turn|Concept.Turn] with half or fewer of your [Action Points|Concept.ActionPoints] remaining, gain a stack, up to a maximum of 5 stacks."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Unstoppable.::UPD.getDescription().Effects.Description
    {
        // "Each stack increases [Action Points|Concept.ActionPoints] by " + ::MSU.Text.colorPositive("+1") + " and [Initiative|Concept.Initiative] by " + ::MSU.Text.colorPositive("+10") + ".",
        mode = "pattern"
        en = "Each stack increases [Action Points|Concept.ActionPoints] by <::MSU.Text.colorPositive(+1)> and [Initiative|Concept.Initiative] by <::MSU.Text.colorPositive(+10)>."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Unstoppable.::UPD.getDescription().Effects.Description
    {
        en = "All stacks are lost if you end your [turn|Concept.Turn] with more than half of your [Action Points|Concept.ActionPoints] remaining, use [Wait|Concept.Wait] or [$ $|Skill+recover_skill], or get [$ $|Skill+stunned_effect], rooted or [$ $|Skill+staggered_effect]."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Vanquisher.::UPD.getDescription().Fluff
    {
        en = "Who's next?"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Vanquisher.::UPD.getDescription().Effects.Description
    {
        // "Once per [turn|Concept.Turn], immediately after killing an opponent, if you move into the tile of the killed target, the [Action Point|Concept.ActionPoints] cost of the next skill used is " + ::MSU.Text.colorPositive("halved") + "."
        mode = "pattern"
        en = "Once per [turn|Concept.Turn], immediately after killing an opponent, if you move into the tile of the killed target, the [Action Point|Concept.ActionPoints] cost of the next skill used is <::MSU.Text.colorPositive(halved)>."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Vanquisher.::UPD.getDescription().Effects.Description
    {
        en = "Unlocks the [$ $|Skill+rf_gain_ground_skill] skill which, immediately after killing an adjacent opponent, allows you to move into their tile ignoring [Zone of Control|Concept.ZoneOfControl] and with reduced [Action Point|Concept.ActionPoints] cost."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Retribution.::UPD.getDescription().Fluff
    {
        en = "Revenge is a dish best served with a vengeance."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Retribution.::UPD.getDescription().Effects.Description
    {
        // "Every time you are hit, gain a stacking " + ::MSU.Text.colorPositive("25%") + " damage bonus for your next attack.",
        mode = "pattern"
        en = "Every time you are hit, gain a stacking <::MSU.Text.colorPositive(25%)> damage bonus for your next attack."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Retribution.::UPD.getDescription().Effects.Description
    {
        en = "The effect lasts until your next attack or the end of your [turn|Concept.Turn]."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_VengefulSpite.::UPD.getDescription().Fluff
    {
        en = "They shall pay for this!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_VengefulSpite.::UPD.getDescription().Effects.Description
    {
        // "Whenever an ally dies adjacent to you, gain a stacking " + ::MSU.Text.colorPositive("5%") + " increased damage for the remainder of the combat."
        mode = "pattern"
        en = "Whenever an ally dies adjacent to you, gain a stacking <::MSU.Text.colorPositive(5%)> increased damage for the remainder of the combat."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Vigilant.::UPD.getDescription().Fluff
    {
        en = "'On the battlefield, you must always be ready to defend at a moment's notice, or strike at a narrow opportunity!'"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_Vigilant.::UPD.getDescription().Effects.Description
    {
        // "At the end of your [turn|Concept.Turn], gain " + ::MSU.Text.colorPositive("half") + " of your remaining [Action Points|Concept.ActionPoints], rounded down, as additional [Action Points|Concept.ActionPoints] during your next [turn|Concept.Turn]."
        mode = "pattern"
        en = "At the end of your [turn|Concept.Turn], gain <::MSU.Text.colorPositive(half)> of your remaining [Action Points|Concept.ActionPoints], rounded down, as additional [Action Points|Concept.ActionPoints] during your next [turn|Concept.Turn]."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_VigorousAssault.::UPD.getDescription().Fluff
    {
        en = "You've learned to use the very momentum of your movement as a weapon unto itself!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_VigorousAssault.::UPD.getDescription().Requirement
    {
        en = "Melee or Throwing Attack"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_VigorousAssault.::UPD.getDescription().Effects.Description
    {
        // "For every 2 tiles moved, the [Action Point|Concept.ActionPoints] cost of your next attack is reduced by " + ::MSU.Text.colorPositive(1) + " to a minimum of " + ::MSU.Text.colorPositive(1) + ", and the [Fatigue|Concept.Fatigue] cost is reduced by " + ::MSU.Text.colorPositive("10%") + ".",
        mode = "pattern"
        en = "For every 2 tiles moved, the [Action Point|Concept.ActionPoints] cost of your next attack is reduced by <::MSU.Text.colorPositive(1)> to a minimum of <::MSU.Text.colorPositive(1)>, and the [Fatigue|Concept.Fatigue] cost is reduced by <::MSU.Text.colorPositive(10%)>."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_VigorousAssault.::UPD.getDescription().Effects.Description
    {
        en = "The bonus is lost upon waiting or ending your [turn|Concept.Turn], using any skill, or swapping your weapon except to or from a throwing weapon."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_WeaponMaster.::UPD.getDescription().Fluff
    {
        en = "You've learned well that weapons are like tools, tailor-made to accomplish specific tasks. Therefore, you carry a small arsenal, ready to handle any situation!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_WeaponMaster.::UPD.getDescription().Effects.Description
    {
        en = "Upon equipping a weapon, temporarily gain the first and second [perk|Concept.Perk] of all of its [perk|Concept.Perk] groups if you have the corresponding [perk|Concept.Perk] in any weapon [perk|Concept.Perk] group regardless of tier."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_WeaponMaster.::UPD.getDescription().Effects.Description
    {
        en = "For [non-hybrid|Concept.HybridWeapon] weapons, this extends to the third [perk|Concept.Perk] as well."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_WearThemDown.::UPD.getDescription().Fluff
    {
        en = "Overwhelm your foes with metal and meat!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_WearThemDown.::UPD.getDescription().Effects.Description
    {
        en = "Successful attacks apply the [$ $|Skill+rf_worn_down_effect] effect on the target."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_WearThemDown.::UPD.getDescription().Effects.Description
    {
        // "Gain a stacking " + ::MSU.Text.colorPositive("20%") + " chance that an enemy requires two successful rolls to hit you per negative status effect affecting the enemy. Valid status effects include: [$ $|Skill+rf_worn_down_effect], [$ $|Skill+stunned_effect], [$ $|Skill+dazed_effect], [$ $|Skill+rf_rattled_effect], [$ $|Skill+net_effect], [$ $|Skill+sleeping_effect], [$ $|Skill+staggered_effect], [$ $|Skill+rooted_effect], [$ $|Skill+web_effect]."
        mode = "pattern"
        en = "Gain a stacking <::MSU.Text.colorPositive(20%)> chance that an enemy requires two successful rolls to hit you per negative status effect affecting the enemy. Valid status effects include: [$ $|Skill+rf_worn_down_effect], [$ $|Skill+stunned_effect], [$ $|Skill+dazed_effect], [$ $|Skill+rf_rattled_effect], [$ $|Skill+net_effect], [$ $|Skill+sleeping_effect], [$ $|Skill+staggered_effect], [$ $|Skill+rooted_effect], [$ $|Skill+web_effect]."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_WearsItWell.::UPD.getDescription().Fluff
    {
        en = "Years of carrying heavy loads has given you the capability to carry the burden of your mercenary gear with ease!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_WearsItWell.::UPD.getDescription().Effects.Description
    {
        // "The penalty to [Maximum Fatigue|Concept.MaximumFatigue] and [Initiative|Concept.Initiative] from equipped items in your head, body, mainhand and offhand slots is reduced by " + ::MSU.Text.colorPositive("20%") + ". This effect stacks with [$ $|Perk+perk_brawny]."
        mode = "pattern"
        en = "The penalty to [Maximum Fatigue|Concept.MaximumFatigue] and [Initiative|Concept.Initiative] from equipped items in your head, body, mainhand and offhand slots is reduced by <::MSU.Text.colorPositive(20%)>. This effect stacks with [$ $|Perk+perk_brawny]."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_WhirlingDeath.::UPD.getDescription().Fluff
    {
        en = "Create a whirlwind of death with the spinning head of your flail!"
        es = ""
    }
    // context: ::MSU.Table.merge().RF_WhirlingDeath.::UPD.getDescription().Effects.Description
    {
        // "Every attack with flails increases your current [Reach|Concept.Reach] by " + ::MSU.Text.colorPositive("+1") + " until your next [turn|Concept.Turn].",
        mode = "pattern"
        en = "Every attack with flails increases your current [Reach|Concept.Reach] by <::MSU.Text.colorPositive(+1)> until your next [turn|Concept.Turn]."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_WhirlingDeath.::UPD.getDescription().Effects.Description
    {
        // "With two-handed flails, when attacking a target who has lower current [Reach|Concept.Reach] than you, gain " + ::MSU.Text.colorPositive("+10%") + " chance to hit the head per difference in current [Reach|Concept.Reach] between you and the target.",
        mode = "pattern"
        en = "With two-handed flails, when attacking a target who has lower current [Reach|Concept.Reach] than you, gain <::MSU.Text.colorPositive(+10%)> chance to hit the head per difference in current [Reach|Concept.Reach] between you and the target."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_WhirlingDeath.::UPD.getDescription().Effects.Description
    {
        // "During your [turn|Concept.Turn], when attacking with one-handed flails, perform a free extra attack with " + ::MSU.Text.colorNegative("50%") + " less damage against a different adjacent enemy who has lower current [Reach|Concept.Reach] than you. This extra attack does not increase your [Reach|Concept.Reach].",
        mode = "pattern"
        en = "During your [turn|Concept.Turn], when attacking with one-handed flails, perform a free extra attack with <::MSU.Text.colorNegative(50%)> less damage against a different adjacent enemy who has lower current [Reach|Concept.Reach] than you. This extra attack does not increase your [Reach|Concept.Reach]."
        es = ""
    }
    // context: ::MSU.Table.merge().RF_WhirlingDeath.::UPD.getDescription().Effects.Description
    {
        en = "Does not take into account abilities which ignore or modify [Reach|Concept.Reach] during an attack."
        es = ""
    }
    // en = "far away"
    // en base_es
    // context: ::Const.Strings.Distance[5]
    {
        en = "very far away"
        es = ""
    }
    // FILE: mod_reforged\hooks\config\tip_of_the_day.nut
    // context: ::Const.TipOfTheDay[index]
    {
        en = "Reforged: Similar to Flails, Bolas ignore the defense bonus of shields but not of 'Shieldwall'."
        es = ""
    }
    // context: ::Const.TipOfTheDay.extend()
    {
        en = "Non-player controlled characters will never run out of ammunition for bows, crossbows, and guns."
        es = ""
    }
    // context: ::Const.TipOfTheDay.extend()
    {
        en = "Reforged: While on a caravan mission, you can enter towns up to 2 tiles away instead of only on the same tile."
        es = ""
    }
    // context: ::Const.TipOfTheDay.extend()
    {
        en = "The Mod Options have a lot of customizations regarding quality of life."
        es = ""
    }
    // context: ::Const.TipOfTheDay.extend()
    {
        en = "Morale Checks are harder for every adjacent enemy and easier for every adjacent ally."
        es = ""
    }
    // context: ::Const.TipOfTheDay.extend()
    {
        en = "Reforged: Click on an active contract to focus on its target on the world map, if it is known to you."
        es = ""
    }
    // context: ::Const.TipOfTheDay.extend()
    {
        en = "Reforged: Tavern rumors will never be about legendary locations you have already discovered."
        es = ""
    }
    // context: ::Const.TipOfTheDay.extend()
    {
        en = "Reforged: Enemies will drop loot only if your faction has dealt at least 50% of the total damage received by that enemy, regardless of the killer."
        es = ""
    }
    // context: ::Const.TipOfTheDay.extend()
    {
        en = "Reforged: Experience from slain enemies is awarded depending on how much damage was dealt to them by your brothers."
        es = ""
    }
    // context: ::Const.TipOfTheDay.extend()
    {
        en = "Reforged: You can customize the tactical tooltips of your characters and enemies in the Mod Options."
        es = ""
    }
    // context: ::Const.TipOfTheDay.extend()
    {
        en = "Reforged: Undead can receive specific injuries, although it takes more damage than usual to inflict one."
        es = ""
    }
    // context: ::Const.TipOfTheDay.extend()
    {
        en = "Reforged: Oathtaker brothers will regularly take a new random oath when playing regular origins."
        es = ""
    }
    // context: ::Const.TipOfTheDay.extend()
    {
        en = "If you see colorful squares, do NOT save the game or you might end up with a corrupted save file."
        es = ""
    }
    // context: ::Const.TipOfTheDay.extend()
    {
        en = "Reforged: Weapons worn by your characters will always drop and be recovered after the battle, even if they break."
        es = ""
    }
    // FILE: mod_reforged\hooks\config\world_entity_common.nut
    // context: ::Const.World.Common.RF_getTroopNameTemplateVars.RF_getTroopNameTemplateVars.ret.push()
    {
        en = "factionname"
        es = ""
    }
    // FILE: mod_reforged\hooks\config\world_location_names.nut
    // context: ::Const.World.LocationNames.RF_DraugrBarrows
    {
        en = "Barrows of the Old Wyrd"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrBarrows
    {
        en = "Frozen Cairns"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrBarrows
    {
        en = "Veiled Barrows"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrBarrows
    {
        en = "Barrow-Moot Meadows"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrBarrows
    {
        en = "Snowmarked Ruin"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrBarrows
    {
        en = "Drowned Hearth Graves"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrBarrows
    {
        en = "Whisperfen Hollow"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrBarrows
    {
        en = "Duskfield Graves"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrBarrows
    {
        en = "Helskeld"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrBarrows
    {
        en = "Coldshade Hollow"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrBarrows
    {
        en = "The Howling Mound"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrBarrows
    {
        en = "Gravenhill"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrBarrows
    {
        en = "Barrowmark"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrBarrows
    {
        en = "Oathstone Barrows"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrBarrows
    {
        en = "Vigil of the First Sons"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrBarrows
    {
        en = "Ironwake Barrows"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrBarrows
    {
        en = "Whispering Stones"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrBarrows
    {
        en = "Ancestor's Reach"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrBarrows
    {
        en = "Elder's Hollow"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrBarrows
    {
        en = "Barrow of the Nine Shields"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrBarrows
    {
        en = "Sigfrid's Longrest"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrBarrows
    {
        en = "The King's Bonehill"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrBarrows
    {
        en = "Kinmourne Hollow"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrBarrows
    {
        en = "Grove of Remembering"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrBarrows
    {
        en = "Dreadwake Mound"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrBarrows
    {
        en = "Hollow Cairn"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrBarrows
    {
        en = "Barrow of Ash and Bone"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrBarrows
    {
        en = "Stonefather's Mound"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrBarrows
    {
        en = "Coldwake Barrow"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrBarrows
    {
        en = "The Shaded Hill"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrBarrows
    {
        en = "Silentwatch Cairn"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrBarrows
    {
        en = "Dustbound Hollow"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrBarrows
    {
        en = "Windgrave"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrBarrows
    {
        en = "The Elder's Rest"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrBarrows
    {
        en = "Wyrdstone Mound"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrBarrows
    {
        en = "Pale Hearth Barrow"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrBarrows
    {
        en = "Gravenrise"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrBarrows
    {
        en = "Whispering Barrow"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrBarrows
    {
        en = "The Moss-Touched Cairn"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrBarrows
    {
        en = "Hill of Broken Names"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrBarrows
    {
        en = "Kinwatch Mound"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrBarrows
    {
        en = "Rootwound Hollow"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrBarrows
    {
        en = "Emberrest"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrBarrows
    {
        en = "The Frost Cairn"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrBarrows
    {
        en = "The Cracked Barrow"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrBarrows
    {
        en = "Quietwake"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrBarrows
    {
        en = "Thawgrave"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrBarrows
    {
        en = "Hushed Earth"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrBarrows
    {
        en = "Barrow of Bitter Sleep"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrBarrows
    {
        en = "The Low Cairn"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrBarrows
    {
        en = "Rest of the Faded Banner"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrBarrows
    {
        en = "The Hollow Step"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrBarrows
    {
        en = "Cairn of the Lost Sons"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrBarrows
    {
        en = "The Unearthed Place"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrCrypt
    {
        en = "Crypt of the Oath-Bound"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrCrypt
    {
        en = "Hall of the Flame-Taker"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrCrypt
    {
        en = "Grave of the Last Duel"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrCrypt
    {
        en = "The Fellblade Crypt"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrCrypt
    {
        en = "Chamber of the Unburned"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrCrypt
    {
        en = "Rest of the Sable Fang"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrCrypt
    {
        en = "The Broken Shield Crypt"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrCrypt
    {
        en = "Vault of the Swordfather"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrCrypt
    {
        en = "Hero's Hollow"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrCrypt
    {
        en = "Crypt of Red Valor"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrCrypt
    {
        en = "Halls of Bitter Triumph"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrCrypt
    {
        en = "Deepgrave"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrCrypt
    {
        en = "The War-Sleepers"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrCrypt
    {
        en = "The Vowkeeper's Vault"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrCrypt
    {
        en = "Bladewake Crypt"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrCrypt
    {
        en = "The Thorn-Bound Grave"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrCrypt
    {
        en = "Vault of the Silver Helm"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrCrypt
    {
        en = "Stone-Watch of the Dead"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrCrypt
    {
        en = "Rest of the Storm-Kin"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrCrypt
    {
        en = "Crypt of the Drowned Banner"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrCrypt
    {
        en = "Deepwatch Hold"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrCrypt
    {
        en = "Grave of the Ice-Bitten"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrCrypt
    {
        en = "Wyrdsinger's Tomb"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrCrypt
    {
        en = "Crypt of the Raven-Haired"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrCrypt
    {
        en = "The Fireless Pyre"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrCrypt
    {
        en = "Oathstone Chamber"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrCrypt
    {
        en = "Deathwake Hall"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrCrypt
    {
        en = "Vault of the Lost Reaver"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrCrypt
    {
        en = "Ironrest Crypt"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrCrypt
    {
        en = "The Bound Hall"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrCrypt
    {
        en = "Thane's Rest"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrCrypt
    {
        en = "Thane's Watch"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrFane
    {
        en = "The Wyrd-King's Fane"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrFane
    {
        en = "Hall of the Broken Line"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrFane
    {
        en = "Fane of the Silent Crown"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrFane
    {
        en = "The Dusk-Hallowed Hall"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrFane
    {
        en = "King's End Watch"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrFane
    {
        en = "Thronewake"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrFane
    {
        en = "Fane of the Flame-Entombed"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrFane
    {
        en = "The Vault of Kingsunder"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrFane
    {
        en = "Fane of Wyrdstone and Ash"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrFane
    {
        en = "Hall of the Shattered Oath"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrFane
    {
        en = "The Barrowhold"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrFane
    {
        en = "Crowngrave"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrFane
    {
        en = "The Last High Seat"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrFane
    {
        en = "Fane of the Pale King"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrFane
    {
        en = "Hall of the Gilded Bones"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrFane
    {
        en = "Rest of the Kingsblood"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrFane
    {
        en = "The Cold Throne"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrFane
    {
        en = "The Hollow Hall of Vengeance"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrFane
    {
        en = "Fane of the Silent Host"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrFane
    {
        en = "Gravekeep of the Godsworn"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrFane
    {
        en = "Frostwarden Hall"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrFane
    {
        en = "Fane of the Iron Sleep"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrFane
    {
        en = "The Ancestor's Vigil"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrFane
    {
        en = "The Everwake Fane"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrFane
    {
        en = "Fane of the Burnt Sigil"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrFane
    {
        en = "Dreadwake of the Firstborn"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrFane
    {
        en = "Hall of the Deep Kings"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrFane
    {
        en = "Fane of the Barrowlord"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrFane
    {
        en = "The Longrest Fane"
        es = ""
    }
    // context: ::Const.World.LocationNames.RF_DraugrFane
    {
        en = "The Throne Hall"
        es = ""
    }
    // context: ::Const.World.RF_LocationDescriptions.RF_DraugrBarrows
    {
        en = "Just a hump of stone in the hills, overgrown and wind-worn. Still, the crows won't go near it."
        es = ""
    }
    // context: ::Const.World.RF_LocationDescriptions.RF_DraugrBarrows
    {
        en = "Some old barrow cracked open by frost or fools. Smells of cold iron and old prayers."
        es = ""
    }
    // context: ::Const.World.RF_LocationDescriptions.RF_DraugrBarrows
    {
        en = "They say it's just a family mound. But if so, it's a loud one."
        es = ""
    }
    // context: ::Const.World.RF_LocationDescriptions.RF_DraugrBarrows
    {
        en = "It looks like nothing but a lumpy hill until you see the stones laid in a circle beneath the moss."
        es = ""
    }
    // context: ::Const.World.RF_LocationDescriptions.RF_DraugrBarrows
    {
        en = "No one's tended the graves for generations, but there's fresh scratch marks on the stones."
        es = ""
    }
    // context: ::Const.World.RF_LocationDescriptions.RF_DraugrBarrows
    {
        en = "One of the men saw smoke curling from the mound at dawn. There's no chimney under earth, is there?"
        es = ""
    }
    // context: ::Const.World.RF_LocationDescriptions.RF_DraugrBarrows
    {
        en = "That's where the cold seeps from, they say. Cold and something else."
        es = ""
    }
    // context: ::Const.World.RF_LocationDescriptions.RF_DraugrBarrows
    {
        en = "Barbarians used to bury their kin up there. Now they don't even look that way."
        es = ""
    }
    // context: ::Const.World.RF_LocationDescriptions.RF_DraugrBarrows
    {
        en = "You'll find old coins and maybe a blade or two in the dirt. Just mind what you wake up reaching for them."
        es = ""
    }
    // context: ::Const.World.RF_LocationDescriptions.RF_DraugrBarrows
    {
        en = "Go ahead and dig. Just don't expect to be the only one moving when the shovel hits stone."
        es = ""
    }
    // context: ::Const.World.RF_LocationDescriptions.RF_DraugrCrypt
    {
        en = "Locals say a hero sleeps there with his blade across his chest. Others say he's not sleeping anymore."
        es = ""
    }
    // context: ::Const.World.RF_LocationDescriptions.RF_DraugrCrypt
    {
        en = "The place was sealed with a rune-stone none could read. Now the door's open, and something watches from within."
        es = ""
    }
    // context: ::Const.World.RF_LocationDescriptions.RF_DraugrCrypt
    {
        en = "It's not just bones in that crypt. It's names, titles, honors long turned sour."
        es = ""
    }
    // context: ::Const.World.RF_LocationDescriptions.RF_DraugrCrypt
    {
        en = "Used to be folks came from leagues around to pay respects. Now even the crows keep their distance."
        es = ""
    }
    // context: ::Const.World.RF_LocationDescriptions.RF_DraugrCrypt
    {
        en = "There's a name above the lintel, worn smooth by time. Might be best it stayed unread."
        es = ""
    }
    // context: ::Const.World.RF_LocationDescriptions.RF_DraugrCrypt
    {
        en = "That crypt wasn't just built. It was sealed, like someone wanted what's inside to stay there for good."
        es = ""
    }
    // context: ::Const.World.RF_LocationDescriptions.RF_DraugrCrypt
    {
        en = "The grave goods were stolen long ago. Or so the last band of thieves said before they disappeared."
        es = ""
    }
    // context: ::Const.World.RF_LocationDescriptions.RF_DraugrCrypt
    {
        en = "The warriors buried there followed their chieftain even into death. Trouble is, they still do."
        es = ""
    }
    // context: ::Const.World.RF_LocationDescriptions.RF_DraugrCrypt
    {
        en = "You can still see runes on the walls if you bring a torch. Just don't read them aloud."
        es = ""
    }
    // context: ::Const.World.RF_LocationDescriptions.RF_DraugrCrypt
    {
        en = "Steel echoes down there, like someone's still practicing with a blade he should've laid down centuries ago."
        es = ""
    }
    // context: ::Const.World.RF_LocationDescriptions.RF_DraugrFane
    {
        en = "Built into the mountain itself. Bigger than a lord's hall. But no fires burn within. Just echoes."
        es = ""
    }
    // context: ::Const.World.RF_LocationDescriptions.RF_DraugrFane
    {
        en = "That place was meant to last till the end of the world. Might be the dead inside think it already ended."
        es = ""
    }
    // context: ::Const.World.RF_LocationDescriptions.RF_DraugrFane
    {
        en = "They say kings lie there with their tribes. All of them with eyes that never close."
        es = ""
    }
    // context: ::Const.World.RF_LocationDescriptions.RF_DraugrFane
    {
        en = "The walls are carved with stories in stone. Kings, battles, fires. But the last story never ends."
        es = ""
    }
    // context: ::Const.World.RF_LocationDescriptions.RF_DraugrFane
    {
        en = "No one builds like that anymore. Maybe no one should."
        es = ""
    }
    // context: ::Const.World.RF_LocationDescriptions.RF_DraugrFane
    {
        en = "The dead there weren't buried to rest. They were buried to wait."
        es = ""
    }
    // context: ::Const.World.RF_LocationDescriptions.RF_DraugrFane
    {
        en = "You hear music sometimes. Horns and drums, like a feast starting. There's no feast."
        es = ""
    }
    // context: ::Const.World.RF_LocationDescriptions.RF_DraugrFane
    {
        en = "Even the air inside that mountain feels heavy, like the mountain's trying to keep its secrets."
        es = ""
    }
    // context: ::Const.World.RF_LocationDescriptions.RF_DraugrFane
    {
        en = "A chieftain sleeps there with his entire warband around him. Or maybe they just pretend to sleep."
        es = ""
    }
    // context: ::Const.World.RF_LocationDescriptions.RF_DraugrFane
    {
        en = "The bones are dressed in gold and furs, same as in life. And they guard it with the same hands, too."
        es = ""
    }
    // FILE: mod_reforged\hooks\contracts\contract.nut
    // en = "Negotiation"
    // context: contract.q.RF_getOfferedByText.RF_getOfferedByText.characterString
    {
        // local characterString = ::MSU.isNull(this.getCharacter()) ? "someone" : format("[%s|Tooltip+%s]", this.getCharacter().getName(), ::Reforged.Mod.Tooltips.parseTooltip([{id = 1, type = "title", text = this.getCharacter().getName()}]));
        en = "someone"
        es = ""
    }
    // context: contract.q.RF_getOfferedByText.RF_getOfferedByText.characterString
    {
        // local characterString = ::MSU.isNull(this.getCharacter()) ? "someone" : format("[%s|Tooltip+%s]", this.getCharacter().getName(), ::Reforged.Mod.Tooltips.parseTooltip([{id = 1, type = "title", text = this.getCharacter().getName()}]));
        mode = "pattern"
        en = "[<this.getCharacter().getName()>|Tooltip+<::Reforged.Mod.Tooltips.parseTooltip([{id=1, type=title, text=this.getCharacter().getName()}])>]"
        es = ""
    }
    // context: contract.q.RF_getOfferedByText.RF_getOfferedByText.homeString
    {
        en = " somewhere"
        es = ""
    }
    // context: contract.q.RF_getOfferedByText.RF_getOfferedByText.homeString
    {
        // homeString = " in " + ::Reforged.NestedTooltips.getNestedWorldEntityName(this.getHome());
        mode = "pattern"
        en = " in <::Reforged.NestedTooltips.getNestedWorldEntityName(this.getHome())>"
        es = ""
    }
    // context: contract.q.RF_getOfferedByText.RF_getOfferedByText.factionString
    {
        // factionString = " of " + ::Reforged.NestedTooltips.getNestedFactionName(faction);
        mode = "pattern"
        en = " of <::Reforged.NestedTooltips.getNestedFactionName(faction)>"
        es = ""
    }
    // context: contract.q.RF_getOfferedByText.RF_getOfferedByText.::Reforged.Mod.Tooltips.parseString().format()
    {
        // return ::Reforged.Mod.Tooltips.parseString(format("Offered by %s%s%s", characterString, factionString, homeString));
        mode = "pattern"
        en = "Offered by <characterString><factionString><homeString>"
        es = ""
    }
    // context: contract.q.RF_getOriginText.RF_getOriginText
    {
        en = " then "
        es = ""
    }
    // context: contract.q.RF_getOriginText.RF_getOriginText
    {
        // ret += i == 0 ? "Around " : "around ";
        en = "Around "
        es = ""
    }
    // context: contract.q.RF_getOriginText.RF_getOriginText
    {
        // ret += i == 0 ? "Around " : "around ";
        en = "around "
        es = ""
    }
    // context: contract.q.RF_getOriginText.RF_getOriginText
    {
        // ret += i == 0 ? "Around the " : "around the ";
        en = "Around the "
        es = ""
    }
    // context: contract.q.RF_getOriginText.RF_getOriginText
    {
        // ret += i == 0 ? "Around the " : "around the ";
        en = "around the "
        es = ""
    }
    // context: contract.q.RF_getOriginText.RF_getOriginText
    {
        // ret += ::Const.Strings.TerrainShort[destRegion.Type] + " region of " + destRegion.Name;
        mode = "pattern"
        en = "<::Const.Strings.TerrainShort[destRegion.Type]> region of <destRegion.Name>"
        es = ""
    }
    // context: contract.q.RF_getOriginText.RF_getOriginText.format()
    {
        // ret += format("%s about %s %s of ",
        //     destRegion != null ? "" : ::Reforged.NestedTooltips.getNestedWorldEntityName(d),
        //     ::Reforged.Text.getDaysAndHalf(this.RF_getDaysRequiredToTravel(this.RF_getTile(origin), this.RF_getTile(d)) * ::World.getTime().SecondsPerDay),
        //     ::Const.Strings.Direction8[this.RF_getTile(origin).getDirection8To(this.RF_getTile(d))]);
        mode = "pattern"
        en = " about <::Reforged.Text.getDaysAndHalf(this.RF_getDaysRequiredToTravel(this.RF_getTile(origin), this.RF_getTile(d))*::World.getTime().SecondsPerDay)> <::Const.Strings.Direction8[this.RF_getTile(origin).getDirection8To(this.RF_getTile(d))]> of "
        es = ""
    }
    // context: contract.q.RF_getOriginText.RF_getOriginText.format()
    {
        // ret += format("%s about %s %s of ",
        //     destRegion != null ? "" : ::Reforged.NestedTooltips.getNestedWorldEntityName(d),
        //     ::Reforged.Text.getDaysAndHalf(this.RF_getDaysRequiredToTravel(this.RF_getTile(origin), this.RF_getTile(d)) * ::World.getTime().SecondsPerDay),
        //     ::Const.Strings.Direction8[this.RF_getTile(origin).getDirection8To(this.RF_getTile(d))]);
        mode = "pattern"
        en = "<::Reforged.NestedTooltips.getNestedWorldEntityName(d)> about <::Reforged.Text.getDaysAndHalf(this.RF_getDaysRequiredToTravel(this.RF_getTile(origin), this.RF_getTile(d))*::World.getTime().SecondsPerDay)> <::Const.Strings.Direction8[this.RF_getTile(origin).getDirection8To(this.RF_getTile(d))]> of "
        es = ""
    }
    // context: contract.q.RF_getOriginText.RF_getOriginText
    {
        en = "there"
        es = ""
    }
    // context: contract.q.RF_getOriginText.RF_getOriginText
    {
        // ret += ::Const.Strings.TerrainShort[originRegion.Type] + " region of " + originRegion.Name;
        mode = "pattern"
        en = "<::Const.Strings.TerrainShort[originRegion.Type]> region of <originRegion.Name>"
        es = ""
    }
    // context: contract.q.RF_getOriginText.RF_getOriginText
    {
        // ret += ::MSU.isEqual(::World.State.getCurrentTown(), origin) ? "here" : ::Reforged.NestedTooltips.getNestedWorldEntityName(origin);
        en = "here"
        es = ""
    }
    // context: contract.q.RF_getOriginText.RF_getOriginText.format()
    {
        // ret += format(" about %s %s of ", ::Reforged.Text.getDaysAndHalf(this.RF_getDaysRequiredToTravel(this.RF_getTile(origin), this.getHome().getTile()) * ::World.getTime().SecondsPerDay), ::Const.Strings.Direction8[this.getHome().getTile().getDirection8To(this.RF_getTile(origin))]);
        mode = "pattern"
        en = " about <::Reforged.Text.getDaysAndHalf(this.RF_getDaysRequiredToTravel(this.RF_getTile(origin), this.getHome().getTile())*::World.getTime().SecondsPerDay)> <::Const.Strings.Direction8[this.getHome().getTile().getDirection8To(this.RF_getTile(origin))]> of "
        es = ""
    }
    // context: contract.q.RF_getDestinations.RF_getDestinations.::MSU.isIn()
    {
        // return ::MSU.isIn("Destination", this.m, true) && !::MSU.isNull(this.m.Destination) ? [this.m.Destination] : [this.getOrigin()];
        mode = "pattern"
        en = "<::MSU.isIn(Destination, this.m, true)&&![this.m.Destination]>"
        es = ""
    }
    // context: contract.q.RF_getDestinations.RF_getDestinations.::MSU.isIn()
    {
        // return ::MSU.isIn("Destination", this.m, true) && !::MSU.isNull(this.m.Destination) ? [this.m.Destination] : [this.getOrigin()];
        mode = "pattern"
        en = "<::MSU.isIn(Destination, this.m, true)&&![this.getOrigin()]>"
        es = ""
    }
    // context: contract.q.RF_getTooltip.RF_getTooltip.ret.text
    {
        // text = daysRemaining < 0 ? "Is likely no longer available" : "Will be available for " + ::Reforged.Text.getDaysRemainingText(daysRemaining)
        en = "Is likely no longer available"
        es = ""
    }
    // context: contract.q.RF_getTooltip.RF_getTooltip.ret.text
    {
        // text = daysRemaining < 0 ? "Is likely no longer available" : "Will be available for " + ::Reforged.Text.getDaysRemainingText(daysRemaining)
        mode = "pattern"
        en = "Will be available for <::Reforged.Text.getDaysRemainingText(daysRemaining)>"
        es = ""
    }
    // context: contract.q.RF_getTooltip.RF_getTooltip.ret.image.::String.replace()
    {
        // id = 100, type = "rf_image", image = ::String.replace(this.getUIDifficultySmall(), "difficulty", "rf_difficulty") + "_tooltip.png", cssClass = "rf-contract-difficulty-tooltip"
        mode = "pattern"
        en = "<::String.replace(this.getUIDifficultySmall(), difficulty, rf_difficulty)>_tooltip.png"
        es = ""
    }
    // context: contract.q.RF_getTooltip.RF_getTooltip.strs.push()
    {
        // strs.push(advance + " crowns in advance");
        mode = "pattern"
        en = "<advance> crowns in advance"
        es = ""
    }
    // context: contract.q.RF_getTooltip.RF_getTooltip.strs.push()
    {
        // strs.push(completion + " crowns on completion");
        mode = "pattern"
        en = "<completion> crowns on completion"
        es = ""
    }
    // context: contract.q.RF_getTooltip.RF_getTooltip.strs.push()
    {
        // strs.push(perCount + " crowns per head");
        mode = "pattern"
        en = "<perCount> crowns per head"
        es = ""
    }
    // context: contract.q.RF_getTooltip.RF_getTooltip.str.format()
    {
        // local str = format("%s %s", this.isNegotiated() ? "You negotiated this contract for" : "Offering", strs[0]);
        mode = "pattern"
        en = "You negotiated this contract for <strs[0]>"
        es = ""
    }
    // context: contract.q.RF_getTooltip.RF_getTooltip.str.format()
    {
        // local str = format("%s %s", this.isNegotiated() ? "You negotiated this contract for" : "Offering", strs[0]);
        mode = "pattern"
        en = "Offering <strs[0]>"
        es = ""
    }
    // context: contract.q.RF_getTooltip.RF_getTooltip.::String.replace()
    {
        en = "crowns "
        es = ""
    }
    // context: contract.q.RF_getTooltip.RF_getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString().::Reforged.NestedTooltips.getNestedObjectName()
    {
        en = "contentType:settlement-status-effect"
        es = ""
    }
    // context: contract.q.RF_getUICharacterTooltipID.RF_getUICharacterTooltipID
    {
        // return "WorldEntity+" + this.m.Destination.getID();
        mode = "pattern"
        en = "WorldEntity+<this.m.Destination.getID()>"
        es = ""
    }
    // context: contract.q.RF_getUICharacterTooltipID.RF_getUICharacterTooltipID.::MSU.isKindOf()
    {
        // if (::MSU.isKindOf(v, "actor") && imagePath.find("," + v.getID() + ",") != null)
        mode = "pattern"
        en = "<::MSU.isKindOf(v, , , actor)&&imagePath.find(, + v.getID() + ,)!=null>"
        es = ""
    }
    // context: contract.q.RF_getUICharacterTooltipID.RF_getUICharacterTooltipID
    {
        // return "EventActor+" + v.getID();
        mode = "pattern"
        en = "EventActor+<v.getID()>"
        es = ""
    }
    // context: contract.q.RF_getUICharacterTooltipID.RF_getUICharacterTooltipID
    {
        // return "Faction+" + f.getID();
        mode = "pattern"
        en = "Faction+<f.getID()>"
        es = ""
    }
    // context: contract.q.RF_getUICharacterTooltipID.RF_getUICharacterTooltipID
    {
        // return "EventActor+" + this.m.EmployerID;
        mode = "pattern"
        en = "EventActor+<this.m.EmployerID>"
        es = ""
    }
    // context: contract.q.RF_getUICharacterTooltipID.RF_getUICharacterTooltipID
    {
        // return "Faction+" + ::World.FactionManager.getFaction(this.getFaction()).getID();
        mode = "pattern"
        en = "Faction+<::World.FactionManager.getFaction(this.getFaction()).getID()>"
        es = ""
    }
    // FILE: mod_reforged\hooks\contracts\contracts\decisive_battle_contract.nut
    // context: decisive_battle_contract.q.RF_getOriginText.RF_getOriginText.::Reforged.Mod.Tooltips.parseString().format()
    {
        // format("Against %s about %s %s of %s",
        //  ::Reforged.NestedTooltips.getNestedFactionName(::World.FactionManager.getFaction(this.m.Flags.get("EnemyNobleHouse"))),
        //  ::Reforged.Text.getDaysAndHalf(this.RF_getDaysRequiredToTravel(this.RF_getTile(this.getHome()), this.m.WarcampTile) * ::World.getTime().SecondsPerDay),
        //  ::Const.Strings.Direction8[this.getHome().getTile().getDirection8To(this.m.WarcampTile)],
        //  ::MSU.isEqual(::World.State.getCurrentTown(), this.getHome()) ? "here" : ::Reforged.NestedTooltips.getNestedWorldEntityName(this.getHome())
        // )
        mode = "pattern"
        en = "Against <::Reforged.NestedTooltips.getNestedFactionName(::World.FactionManager.getFaction(this.m.Flags.get(EnemyNobleHouse)))> about <::Reforged.Text.getDaysAndHalf(this.RF_getDaysRequiredToTravel(this.RF_getTile(this.getHome()), this.m.WarcampTile)*::World.getTime().SecondsPerDay)> <::Const.Strings.Direction8[this.getHome().getTile().getDirection8To(this.m.WarcampTile)]> of here"
        es = ""
    }
    // context: decisive_battle_contract.q.RF_getOriginText.RF_getOriginText.::Reforged.Mod.Tooltips.parseString().format()
    {
        // format("Against %s about %s %s of %s",
        //  ::Reforged.NestedTooltips.getNestedFactionName(::World.FactionManager.getFaction(this.m.Flags.get("EnemyNobleHouse"))),
        //  ::Reforged.Text.getDaysAndHalf(this.RF_getDaysRequiredToTravel(this.RF_getTile(this.getHome()), this.m.WarcampTile) * ::World.getTime().SecondsPerDay),
        //  ::Const.Strings.Direction8[this.getHome().getTile().getDirection8To(this.m.WarcampTile)],
        //  ::MSU.isEqual(::World.State.getCurrentTown(), this.getHome()) ? "here" : ::Reforged.NestedTooltips.getNestedWorldEntityName(this.getHome())
        // )
        mode = "pattern"
        en = "Against <::Reforged.NestedTooltips.getNestedFactionName(::World.FactionManager.getFaction(this.m.Flags.get(EnemyNobleHouse)))> about <::Reforged.Text.getDaysAndHalf(this.RF_getDaysRequiredToTravel(this.RF_getTile(this.getHome()), this.m.WarcampTile)*::World.getTime().SecondsPerDay)> <::Const.Strings.Direction8[this.getHome().getTile().getDirection8To(this.m.WarcampTile)]> of <::Reforged.NestedTooltips.getNestedWorldEntityName(this.getHome())>"
        es = ""
    }
    // FILE: mod_reforged\hooks\contracts\contracts\deliver_item_contract.nut
    // context: deliver_item_contract.q.RF_getOriginText.RF_getOriginText
    {
        // return "To " + __original();
        mode = "pattern"
        en = "To <__original()>"
        es = ""
    }
    // FILE: mod_reforged\hooks\contracts\contracts\discover_location_contract.nut
    // context: discover_location_contract.q.RF_getOriginText.RF_getOriginText.::Reforged.Mod.Tooltips.parseString().format()
    {
        // format("%s %s %s of %s around the region of %s",
        //  this.m.Location.getName(),
        //  ::Const.Strings.Distance[::Math.min(::Const.Strings.Distance.len() - 1, distance / 30.0 * (::Const.Strings.Distance.len() - 1))], // same equation as in the vanilla contract
        //  ::Const.Strings.Direction8[this.getHome().getTile().getDirection8To(this.m.Location.getTile())],
        //  ::MSU.isEqual(::World.State.getCurrentTown(), this.getHome()) ? "here" : ::Reforged.NestedTooltips.getNestedWorldEntityName(this.getHome()),
        //  this.m.Flags.get("Region")
        // )
        mode = "pattern"
        en = "<this.m.Location.getName()> <::Const.Strings.Distance[::Math.min(::Const.Strings.Distance.len()-1, distance/30.0*::Const.Strings.Distance.len()-1)]> <::Const.Strings.Direction8[this.getHome().getTile().getDirection8To(this.m.Location.getTile())]> of here around the region of <this.m.Flags.get(Region)>"
        es = ""
    }
    // context: discover_location_contract.q.RF_getOriginText.RF_getOriginText.::Reforged.Mod.Tooltips.parseString().format()
    {
        // format("%s %s %s of %s around the region of %s",
        //  this.m.Location.getName(),
        //  ::Const.Strings.Distance[::Math.min(::Const.Strings.Distance.len() - 1, distance / 30.0 * (::Const.Strings.Distance.len() - 1))], // same equation as in the vanilla contract
        //  ::Const.Strings.Direction8[this.getHome().getTile().getDirection8To(this.m.Location.getTile())],
        //  ::MSU.isEqual(::World.State.getCurrentTown(), this.getHome()) ? "here" : ::Reforged.NestedTooltips.getNestedWorldEntityName(this.getHome()),
        //  this.m.Flags.get("Region")
        // )
        mode = "pattern"
        en = "<this.m.Location.getName()> <::Const.Strings.Distance[::Math.min(::Const.Strings.Distance.len()-1, distance/30.0*::Const.Strings.Distance.len()-1)]> <::Const.Strings.Direction8[this.getHome().getTile().getDirection8To(this.m.Location.getTile())]> of <::Reforged.NestedTooltips.getNestedWorldEntityName(this.getHome())> around the region of <this.m.Flags.get(Region)>"
        es = ""
    }
    // FILE: mod_reforged\hooks\contracts\contracts\privateering_contract.nut
    // context: privateering_contract.q.RF_getOriginText.RF_getOriginText.::Reforged.Mod.Tooltips.parseString().format()
    {
        // return ::Reforged.Mod.Tooltips.parseString(format("Against %s", ::Reforged.NestedTooltips.getNestedFactionName(::World.FactionManager.getFaction(this.m.Flags.get("FeudingHouseID")))));
        mode = "pattern"
        en = "Against <::Reforged.NestedTooltips.getNestedFactionName(::World.FactionManager.getFaction(this.m.Flags.get(FeudingHouseID)))>"
        es = ""
    }
    // FILE: mod_reforged\hooks\contracts\contracts\raid_caravan_contract.nut
    // context: raid_caravan_contract.q.RF_getOriginText.RF_getOriginText.::Reforged.Mod.Tooltips.parseString().format()
    {
        // format("Of %s that is going from %s about %s %s of %s to %s about %s %s from there",
        //  ::Reforged.NestedTooltips.getNestedFactionName(::World.FactionManager.getFaction(this.m.Flags.get("EnemyNobleHouse"))),
        //  ::Reforged.NestedTooltips.getNestedWorldEntityName(interceptStart),
        //  ::Reforged.Text.getDaysAndHalf(this.RF_getDaysRequiredToTravel(this.getHome().getTile(), interceptStart.getTile()) * ::World.getTime().SecondsPerDay),
        //  ::Const.Strings.Direction8[this.getHome().getTile().getDirection8To(interceptStart.getTile())],
        //  ::MSU.isEqual(::World.State.getCurrentTown(), this.getHome()) ? "here" : ::Reforged.NestedTooltips.getNestedWorldEntityName(this.getHome()),
        //  ::Reforged.NestedTooltips.getNestedWorldEntityName(interceptDest),
        //  ::Reforged.Text.getDaysAndHalf(this.RF_getDaysRequiredToTravel(interceptStart.getTile(), interceptDest.getTile()) * ::World.getTime().SecondsPerDay),
        //  ::Const.Strings.Direction8[interceptStart.getTile().getDirection8To(interceptDest.getTile())]
        // )
        mode = "pattern"
        en = "Of <::Reforged.NestedTooltips.getNestedFactionName(::World.FactionManager.getFaction(this.m.Flags.get(EnemyNobleHouse)))> that is going from <::Reforged.NestedTooltips.getNestedWorldEntityName(interceptStart)> about <::Reforged.Text.getDaysAndHalf(this.RF_getDaysRequiredToTravel(this.getHome().getTile(), interceptStart.getTile())*::World.getTime().SecondsPerDay)> <::Const.Strings.Direction8[this.getHome().getTile().getDirection8To(interceptStart.getTile())]> of here to <::Reforged.NestedTooltips.getNestedWorldEntityName(interceptDest)> about <::Reforged.Text.getDaysAndHalf(this.RF_getDaysRequiredToTravel(interceptStart.getTile(), interceptDest.getTile())*::World.getTime().SecondsPerDay)> <::Const.Strings.Direction8[interceptStart.getTile().getDirection8To(interceptDest.getTile())]> from there"
        es = ""
    }
    // context: raid_caravan_contract.q.RF_getOriginText.RF_getOriginText.::Reforged.Mod.Tooltips.parseString().format()
    {
        // format("Of %s that is going from %s about %s %s of %s to %s about %s %s from there",
        //  ::Reforged.NestedTooltips.getNestedFactionName(::World.FactionManager.getFaction(this.m.Flags.get("EnemyNobleHouse"))),
        //  ::Reforged.NestedTooltips.getNestedWorldEntityName(interceptStart),
        //  ::Reforged.Text.getDaysAndHalf(this.RF_getDaysRequiredToTravel(this.getHome().getTile(), interceptStart.getTile()) * ::World.getTime().SecondsPerDay),
        //  ::Const.Strings.Direction8[this.getHome().getTile().getDirection8To(interceptStart.getTile())],
        //  ::MSU.isEqual(::World.State.getCurrentTown(), this.getHome()) ? "here" : ::Reforged.NestedTooltips.getNestedWorldEntityName(this.getHome()),
        //  ::Reforged.NestedTooltips.getNestedWorldEntityName(interceptDest),
        //  ::Reforged.Text.getDaysAndHalf(this.RF_getDaysRequiredToTravel(interceptStart.getTile(), interceptDest.getTile()) * ::World.getTime().SecondsPerDay),
        //  ::Const.Strings.Direction8[interceptStart.getTile().getDirection8To(interceptDest.getTile())]
        // )
        mode = "pattern"
        en = "Of <::Reforged.NestedTooltips.getNestedFactionName(::World.FactionManager.getFaction(this.m.Flags.get(EnemyNobleHouse)))> that is going from <::Reforged.NestedTooltips.getNestedWorldEntityName(interceptStart)> about <::Reforged.Text.getDaysAndHalf(this.RF_getDaysRequiredToTravel(this.getHome().getTile(), interceptStart.getTile())*::World.getTime().SecondsPerDay)> <::Const.Strings.Direction8[this.getHome().getTile().getDirection8To(interceptStart.getTile())]> of <::Reforged.NestedTooltips.getNestedWorldEntityName(this.getHome())> to <::Reforged.NestedTooltips.getNestedWorldEntityName(interceptDest)> about <::Reforged.Text.getDaysAndHalf(this.RF_getDaysRequiredToTravel(interceptStart.getTile(), interceptDest.getTile())*::World.getTime().SecondsPerDay)> <::Const.Strings.Direction8[interceptStart.getTile().getDirection8To(interceptDest.getTile())]> from there"
        es = ""
    }
    // FILE: mod_reforged\hooks\contracts\contracts\raze_attached_location_contract.nut
    // context: raze_attached_location_contract.q.RF_getOriginText.RF_getOriginText.::Reforged.Mod.Tooltips.parseString().format()
    {
        // format("%s near %s about %s %s of %s",
        //  ::Reforged.NestedTooltips.getNestedWorldEntityName(this.m.Destination),
        //  ::Reforged.NestedTooltips.getNestedWorldEntityName(this.m.Settlement),
        //  ::Reforged.Text.getDaysAndHalf(this.RF_getDaysRequiredToTravel(this.getHome().getTile(), this.m.Settlement.getTile()) * ::World.getTime().SecondsPerDay),
        //  ::Const.Strings.Direction8[this.getHome().getTile().getDirection8To(this.m.Destination.getTile())],
        //  ::MSU.isEqual(::World.State.getCurrentTown(), this.getHome()) ? "here" : ::Reforged.NestedTooltips.getNestedWorldEntityName(this.getHome())
        // )
        mode = "pattern"
        en = "<::Reforged.NestedTooltips.getNestedWorldEntityName(this.m.Destination)> near <::Reforged.NestedTooltips.getNestedWorldEntityName(this.m.Settlement)> about <::Reforged.Text.getDaysAndHalf(this.RF_getDaysRequiredToTravel(this.getHome().getTile(), this.m.Settlement.getTile())*::World.getTime().SecondsPerDay)> <::Const.Strings.Direction8[this.getHome().getTile().getDirection8To(this.m.Destination.getTile())]> of here"
        es = ""
    }
    // context: raze_attached_location_contract.q.RF_getOriginText.RF_getOriginText.::Reforged.Mod.Tooltips.parseString().format()
    {
        // format("%s near %s about %s %s of %s",
        //  ::Reforged.NestedTooltips.getNestedWorldEntityName(this.m.Destination),
        //  ::Reforged.NestedTooltips.getNestedWorldEntityName(this.m.Settlement),
        //  ::Reforged.Text.getDaysAndHalf(this.RF_getDaysRequiredToTravel(this.getHome().getTile(), this.m.Settlement.getTile()) * ::World.getTime().SecondsPerDay),
        //  ::Const.Strings.Direction8[this.getHome().getTile().getDirection8To(this.m.Destination.getTile())],
        //  ::MSU.isEqual(::World.State.getCurrentTown(), this.getHome()) ? "here" : ::Reforged.NestedTooltips.getNestedWorldEntityName(this.getHome())
        // )
        mode = "pattern"
        en = "<::Reforged.NestedTooltips.getNestedWorldEntityName(this.m.Destination)> near <::Reforged.NestedTooltips.getNestedWorldEntityName(this.m.Settlement)> about <::Reforged.Text.getDaysAndHalf(this.RF_getDaysRequiredToTravel(this.getHome().getTile(), this.m.Settlement.getTile())*::World.getTime().SecondsPerDay)> <::Const.Strings.Direction8[this.getHome().getTile().getDirection8To(this.m.Destination.getTile())]> of <::Reforged.NestedTooltips.getNestedWorldEntityName(this.getHome())>"
        es = ""
    }
    // FILE: mod_reforged\hooks\contracts\contracts\restore_location_contract.nut
    // context: restore_location_contract.q.RF_getOriginText.RF_getOriginText.::Reforged.Mod.Tooltips.parseString().format()
    {
        // format("Ruined [%s|WorldEntity+%i] %s",
        //  this.m.Location.getRealName(),
        //  this.m.Location.getID(),
        //  ::MSU.isEqual(::World.State.getCurrentTown(), this.getHome()) ? "nearby" : "near " + ::Reforged.NestedTooltips.getNestedWorldEntityName(this.getHome())
        // )
        mode = "pattern"
        en = "Ruined [<this.m.Location.getRealName()>|WorldEntity+<this.m.Location.getID()>] nearby"
        es = ""
    }
    // context: restore_location_contract.q.RF_getOriginText.RF_getOriginText.::Reforged.Mod.Tooltips.parseString().format()
    {
        // format("Ruined [%s|WorldEntity+%i] %s",
        //  this.m.Location.getRealName(),
        //  this.m.Location.getID(),
        //  ::MSU.isEqual(::World.State.getCurrentTown(), this.getHome()) ? "nearby" : "near " + ::Reforged.NestedTooltips.getNestedWorldEntityName(this.getHome())
        // )
        mode = "pattern"
        en = "Ruined [<this.m.Location.getRealName()>|WorldEntity+<this.m.Location.getID()>] near <::Reforged.NestedTooltips.getNestedWorldEntityName(this.getHome())>"
        es = ""
    }
    // FILE: mod_reforged\hooks\contracts\contracts\return_item_contract.nut
    // context: return_item_contract.q.create.create.m.Name
    {
        en = "Return Stolen Item"
        es = "Recuperar el objeto robado"
    }
    // context: return_item_contract.q.createScreens.createScreens.option.Text
    {
        en = "We're paid %reward_completion% to return it, and that's what we'll do."
        es = "Nos pagan %reward_completion% por devolverlo, y eso es lo que haremos."
    }
    // context: return_item_contract.q.RF_getOriginText.RF_getOriginText.::Reforged.Mod.Tooltips.parseString().format()
    {
        // return ::Reforged.Mod.Tooltips.parseString(format("Follow the thieves\' tracks around %s", ::MSU.isEqual(::World.State.getCurrentTown(), this.getHome()) ? "here" : ::Reforged.NestedTooltips.getNestedWorldEntityName(this.getHome())));
        en = "Follow the thieves' tracks around here"
        es = ""
    }
    // context: return_item_contract.q.RF_getOriginText.RF_getOriginText.::Reforged.Mod.Tooltips.parseString().format()
    {
        // return ::Reforged.Mod.Tooltips.parseString(format("Follow the thieves\' tracks around %s", ::MSU.isEqual(::World.State.getCurrentTown(), this.getHome()) ? "here" : ::Reforged.NestedTooltips.getNestedWorldEntityName(this.getHome())));
        mode = "pattern"
        en = "Follow the thieves' tracks around <::Reforged.NestedTooltips.getNestedWorldEntityName(this.getHome())>"
        es = ""
    }
    // FILE: mod_reforged\hooks\contracts\contracts\siege_fortification_contract.nut
    // context: siege_fortification_contract.q.RF_getOriginText.RF_getOriginText.::Reforged.Mod.Tooltips.parseString().format()
    {
        // format("Against %s at %s about %s %s of %s",
        //  ::Reforged.NestedTooltips.getNestedFactionName(::World.FactionManager.getFaction(this.m.Flags.get("RivalHouseID"))),
        //  ::Reforged.NestedTooltips.getNestedWorldEntityName(this.getOrigin()),
        //  ::Reforged.Text.getDaysAndHalf(this.RF_getDaysRequiredToTravel(this.getHome().getTile(), this.getOrigin().getTile()) * ::World.getTime().SecondsPerDay),
        //  ::Const.Strings.Direction8[this.getHome().getTile().getDirection8To(this.getOrigin().getTile())],
        //  ::MSU.isEqual(::World.State.getCurrentTown(), this.getHome()) ? "here" : ::Reforged.NestedTooltips.getNestedWorldEntityName(this.getHome())
        // )
        mode = "pattern"
        en = "Against <::Reforged.NestedTooltips.getNestedFactionName(::World.FactionManager.getFaction(this.m.Flags.get(RivalHouseID)))> at <::Reforged.NestedTooltips.getNestedWorldEntityName(this.getOrigin())> about <::Reforged.Text.getDaysAndHalf(this.RF_getDaysRequiredToTravel(this.getHome().getTile(), this.getOrigin().getTile())*::World.getTime().SecondsPerDay)> <::Const.Strings.Direction8[this.getHome().getTile().getDirection8To(this.getOrigin().getTile())]> of here"
        es = ""
    }
    // context: siege_fortification_contract.q.RF_getOriginText.RF_getOriginText.::Reforged.Mod.Tooltips.parseString().format()
    {
        // format("Against %s at %s about %s %s of %s",
        //  ::Reforged.NestedTooltips.getNestedFactionName(::World.FactionManager.getFaction(this.m.Flags.get("RivalHouseID"))),
        //  ::Reforged.NestedTooltips.getNestedWorldEntityName(this.getOrigin()),
        //  ::Reforged.Text.getDaysAndHalf(this.RF_getDaysRequiredToTravel(this.getHome().getTile(), this.getOrigin().getTile()) * ::World.getTime().SecondsPerDay),
        //  ::Const.Strings.Direction8[this.getHome().getTile().getDirection8To(this.getOrigin().getTile())],
        //  ::MSU.isEqual(::World.State.getCurrentTown(), this.getHome()) ? "here" : ::Reforged.NestedTooltips.getNestedWorldEntityName(this.getHome())
        // )
        mode = "pattern"
        en = "Against <::Reforged.NestedTooltips.getNestedFactionName(::World.FactionManager.getFaction(this.m.Flags.get(RivalHouseID)))> at <::Reforged.NestedTooltips.getNestedWorldEntityName(this.getOrigin())> about <::Reforged.Text.getDaysAndHalf(this.RF_getDaysRequiredToTravel(this.getHome().getTile(), this.getOrigin().getTile())*::World.getTime().SecondsPerDay)> <::Const.Strings.Direction8[this.getHome().getTile().getDirection8To(this.getOrigin().getTile())]> of <::Reforged.NestedTooltips.getNestedWorldEntityName(this.getHome())>"
        es = ""
    }
    // FILE: mod_reforged\hooks\crafting\blueprints\acid_flask_blueprint.nut
    // en = "<name:str> (x<n:int>)"
    // en base_es
    // FILE: mod_reforged\hooks\entity\tactical\actor.nut
    // context: actor.q.getTooltip.getTooltip.text.::Reforged.Mod.Tooltips.parseString().::MSU.String.replace()
    {
        en = " [again|Concept.Wait] "
        es = ""
    }
    // FILE: mod_reforged\hooks\entity\tactical\enemies\kraken.nut
    // en = "Beast of Beasts"
    // en base_es
    // FILE: mod_reforged\hooks\entity\tactical\humans\militia_guest.nut
    // en = "the Militiaman"
    // en base_es
    // FILE: mod_reforged\hooks\entity\tactical\player.nut
    // context: player.q.getProjectedAttributes.getProjectedAttributes.getProjection.propertyName
    {
        // local propertyName = _attributeName == "Fatigue" ? "Stamina" : _attributeName;
        en = "Stamina"
        es = ""
    }
    // context: player.q.getProjectedAttributes.getProjectedAttributes.getProjection.ret
    {
        // ret = this["get" + _attributeName + "Max"]();
        mode = "pattern"
        en = "<this[>get<_attributeName>Max<]>"
        es = ""
    }
    // context: player.q.getProjectedAttributes.getProjectedAttributes.getProjection.ret
    {
        // ret = properties["get" + _attributeName]();
        mode = "pattern"
        en = "<properties[>get<_attributeName]>"
        es = ""
    }
    // FILE: mod_reforged\hooks\entity\world\entity_manager.nut
    // en = "randomname"
    // en = "randomnoble"
    // FILE: mod_reforged\hooks\entity\world\locations\legendary\black_monolith_location.nut
    // en = "Black Monolith"
    // en base_es
    // FILE: mod_reforged\hooks\entity\world\settlement.nut
    // context: settlement.q.RF_getLastVisitInfoTooltip.RF_getLastVisitInfoTooltip.entry.text.format()
    {
        // text = format("You were there %s", ::Reforged.Text.getDaysAgoAsText(::World.getTime().Days - this.getFlags().get("RF_LastVisitDay")))
        mode = "pattern"
        en = "You were there <::Reforged.Text.getDaysAgoAsText(::World.getTime().Days-this.getFlags().get(RF_LastVisitDay))>"
        es = ""
    }
    // context: settlement.q.RF_getLastVisitInfoTooltip.RF_getLastVisitInfoTooltip
    {
        en = " and noticed"
        es = ""
    }
    // context: settlement.q.getTooltip.getTooltip.entry.text.::Reforged.Mod.Tooltips.parseString().::Reforged.NestedTooltips.getNestedObjectName()
    {
        en = "func:RF_getTooltip,contentType:settlement-status-effect"
        es = ""
    }
    // FILE: mod_reforged\hooks\entity\world\settlements\buildings\situations\situation.nut
    // en = "<name:str> (x<n:int>)"
    // en base_es
    // context: situation.q.getTooltip.getTooltip.str.format()
    {
        // str = format("Is likely %s by now", stackedSituations.len() == 1 || (contracts.len() == 0 && i == 0) ? "finished" : "partially resolved");
        en = "Is likely finished by now"
        es = ""
    }
    // context: situation.q.getTooltip.getTooltip.str.format()
    {
        // str = format("Is likely %s by now", stackedSituations.len() == 1 || (contracts.len() == 0 && i == 0) ? "finished" : "partially resolved");
        en = "Is likely partially resolved by now"
        es = ""
    }
    // context: situation.q.getTooltip.getTooltip.str.format()
    {
        // str = format("Is expected to %s " + ::Reforged.Text.getDaysRemainingText(d), stackedSituations.len() == 1 || (contracts.len() == 0 && i == 0) ? "last" : "be partially resolved in");
        mode = "pattern"
        en = "<format(Is expected to %s  + ::Reforged.Text.getDaysRemainingText(d), last)>"
        es = ""
    }
    // context: situation.q.getTooltip.getTooltip.str.format()
    {
        // str = format("Is expected to %s " + ::Reforged.Text.getDaysRemainingText(d), stackedSituations.len() == 1 || (contracts.len() == 0 && i == 0) ? "last" : "be partially resolved in");
        mode = "pattern"
        en = "<format(Is expected to %s  + ::Reforged.Text.getDaysRemainingText(d), be partially resolved in)>"
        es = ""
    }
    // FILE: mod_reforged\hooks\entity\world\settlements\buildings\tavern_building.nut
    // en = "The patrons talk about this and that."
    // en base_es
    // FILE: mod_reforged\hooks\entity\world\world_entity.nut
    // context: world_entity.q.RF_getKnownContractsTooltip.RF_getKnownContractsTooltip.text
    {
        // text = ::World.Retinue.hasFollower("follower.agent") ? "Relevant contracts" : "Known relevant contracts",
        en = "Relevant contracts"
        es = ""
    }
    // context: world_entity.q.RF_getKnownContractsTooltip.RF_getKnownContractsTooltip.text
    {
        // text = ::World.Retinue.hasFollower("follower.agent") ? "Relevant contracts" : "Known relevant contracts",
        en = "Known relevant contracts"
        es = ""
    }
    // context: world_entity.q.RF_addDevSpawnInfo.RF_addDevSpawnInfo._tooltip.push().text.format()
    {
        // text = format("Cost / Strength / Combats: %i / %i / %i", cost.tointeger(), strength.tointeger(), this.getFlags().has("RF_NumCombats") ? this.getFlags().get("RF_NumCombats") : 0)
        mode = "pattern"
        en = "Cost / Strength / Combats: <cost.tointeger()> / <strength.tointeger()> / <this.getFlags().get(RF_NumCombats)>"
        es = ""
    }
    // context: world_entity.q.RF_addDevSpawnInfo.RF_addDevSpawnInfo._tooltip.push().text.format()
    {
        // text = format("Cost / Strength / Combats: %i / %i / %i", cost.tointeger(), strength.tointeger(), this.getFlags().has("RF_NumCombats") ? this.getFlags().get("RF_NumCombats") : 0)
        mode = "pattern"
        en = "Cost / Strength / Combats: <cost.tointeger()> / <strength.tointeger()> / <0>"
        es = ""
    }
    // context: world_entity.q.RF_addDevSpawnInfo.RF_addDevSpawnInfo._tooltip.push().text.format()
    {
        // text = format("Spawned on Day: %i", this.getFlags().has("RF_SpawnDay") ? this.getFlags().get("RF_SpawnDay") : 0)
        mode = "pattern"
        en = "Spawned on Day: <this.getFlags().get(RF_SpawnDay)>"
        es = ""
    }
    // context: world_entity.q.RF_addDevSpawnInfo.RF_addDevSpawnInfo._tooltip.push().text.format()
    {
        // text = format("Spawned on Day: %i", this.getFlags().has("RF_SpawnDay") ? this.getFlags().get("RF_SpawnDay") : 0)
        mode = "pattern"
        en = "Spawned on Day: <0>"
        es = ""
    }
    // context: world_entity.q.RF_addDevSpawnInfo.RF_addDevSpawnInfo._tooltip.push().text
    {
        // text = "Spawnlist: " + spawnListID
        mode = "pattern"
        en = "Spawnlist: <spawnListID>"
        es = ""
    }
    // FILE: mod_reforged\hooks\events\special\choose_ambition_event.nut
    // context: choose_ambition_event.q.createOption.createOption
    {
        en = "Icon"
        es = ""
    }
    // FILE: mod_reforged\hooks\experimental_modules\ai_agent_fixes.nut
    // context: ::Reforged.AgentState.declareExecution.::Reforged.Mod.Debug.printWarning().format()
    {
        // ::Reforged.Mod.Debug.printWarning(format("AgentState.declareExecution() -- %s (%i)", this.Agent.getActor().getName(), this.Agent.getActor().getID()), ::Reforged.DebugFlag.AIAgentFixes);
        mode = "pattern"
        en = "AgentState.declareExecution() -- <this.Agent.getActor().getName()> (<this.Agent.getActor().getID()>)"
        es = ""
    }
    // context: ::Reforged.AgentState.invalidate.::Reforged.Mod.Debug.printWarning().format()
    {
        // ::Reforged.Mod.Debug.printWarning(format("AgentState.invalidate() -- %s (%i) - Cause: %s", this.Agent.getActor().getName(), this.Agent.getActor().getID(), _cause != null ? _cause : split(::getstackinfos(2).src, "/").top() + "." + ::getstackinfos(2).func), ::Reforged.DebugFlag.AIAgentFixes);
        mode = "pattern"
        en = "AgentState.invalidate() -- <this.Agent.getActor().getName()> (<this.Agent.getActor().getID()>) - Cause: <_cause>"
        es = ""
    }
    // context: ::Reforged.AgentState.invalidate.::Reforged.Mod.Debug.printWarning().format()
    {
        // ::Reforged.Mod.Debug.printWarning(format("AgentState.invalidate() -- %s (%i) - Cause: %s", this.Agent.getActor().getName(), this.Agent.getActor().getID(), _cause != null ? _cause : split(::getstackinfos(2).src, "/").top() + "." + ::getstackinfos(2).func), ::Reforged.DebugFlag.AIAgentFixes);
        mode = "pattern"
        en = "AgentState.invalidate() -- <this.Agent.getActor().getName()> (<this.Agent.getActor().getID()>) - Cause: <split(::getstackinfos(2).src, /).top()>.<::getstackinfos(2).func>"
        es = ""
    }
    // context: ::Reforged.AgentState.__getAttributes.ret[attr]
    {
        // ret[attr] = actor["get" + attrName]();
        mode = "pattern"
        en = "<actor[>get<attrName]>"
        es = ""
    }
    // context: ::Reforged.AgentState.__getAttributes.ret[attr]
    {
        // ret[attr] = p["get" + attrName]();
        mode = "pattern"
        en = "<p[>get<attrName]>"
        es = ""
    }
    // context: agent.q.execute.execute.::Reforged.Mod.Debug.printWarning().format()
    {
        // ::Reforged.Mod.Debug.printWarning(format("execute -- %s (%i), ActiveBehavior: %s", this.getActor().getName(), this.getActor().getID(), this.m.ActiveBehavior == null ? "null" : this.m.ActiveBehavior.getName()), ::Reforged.DebugFlag.AIAgentFixes);
        mode = "pattern"
        en = "execute -- <this.getActor().getName()> (<this.getActor().getID()>), ActiveBehavior: null"
        es = ""
    }
    // context: agent.q.execute.execute.::Reforged.Mod.Debug.printWarning().format()
    {
        // ::Reforged.Mod.Debug.printWarning(format("execute -- %s (%i), ActiveBehavior: %s", this.getActor().getName(), this.getActor().getID(), this.m.ActiveBehavior == null ? "null" : this.m.ActiveBehavior.getName()), ::Reforged.DebugFlag.AIAgentFixes);
        mode = "pattern"
        en = "execute -- <this.getActor().getName()> (<this.getActor().getID()>), ActiveBehavior: <this.m.ActiveBehavior.getName()>"
        es = ""
    }
    // context: agent.q.RF_reset.RF_reset.::Reforged.Mod.Debug.printWarning().format()
    {
        //  q.RF_reset <- { function RF_reset()
        //  {
        //   ::Reforged.Mod.Debug.printWarning(format("RF_reset -- %s (%i)", this.getActor().getName(), this.getActor().getID()), ::Reforged.DebugFlag.AIAgentFixes);
        // 
        //   // This resets the `agent.think` function to start its logic from the beginning
        //   this.m.NextBehaviorToEvaluate = -3;
        //   this.m.IsEvaluating = true;
        //   this.m.ActiveBehavior = null;
        // 
        //   // Throw away all existing generator functions of threaded behaviors
        //   // forcing them to start a fresh evaluation
        //   foreach (b in this.m.Behaviors)
        //   {
        //    b.m.Thread = null;
        //    b.onReset();
        //   }
        //  }}.RF_reset;
        mode = "pattern"
        en = "<{functionRF_reset(){::Reforged.Mod.Debug.printWarning(format(>RF_reset -- %s (%i)<, this.getActor().getName(), this.getActor().getID()), ::Reforged.DebugFlag.AIAgentFixes);this.m.NextBehaviorToEvaluate=-3;this.m.IsEvaluating=true;this.m.ActiveBehavior=null;foreach(binthis.m.Behaviors){b.m.Thread=null;b.onReset();}}}.RF_reset>"
        es = ""
    }
    // context: actor.q.onMovementFinish.onMovementFinish.activeEntity.getAIAgent().m.RF_AgentState.invalidate().format()
    {
        // activeEntity.getAIAgent().m.RF_AgentState.invalidate(format("%s (%i).onMovementFinish", this.getName(), this.getID()));
        mode = "pattern"
        en = "<this.getName()> (<this.getID()>).onMovementFinish"
        es = ""
    }
    // context: actor.q.onMovementStart.onMovementStart.activeEntity.getAIAgent().m.RF_AgentState.invalidate().format()
    {
        // activeEntity.getAIAgent().m.RF_AgentState.invalidate(format("%s (%i).onMovementStart", this.getName(), this.getID()));
        mode = "pattern"
        en = "<this.getName()> (<this.getID()>).onMovementStart"
        es = ""
    }
    // context: actor.q.onRemovedFromMap.onRemovedFromMap.activeEntity.getAIAgent().m.RF_AgentState.invalidate().format()
    {
        // activeEntity.getAIAgent().m.RF_AgentState.invalidate(format("%s (%i).onRemovedFromMap", this.getName(), this.getID()));
        mode = "pattern"
        en = "<this.getName()> (<this.getID()>).onRemovedFromMap"
        es = ""
    }
    // context: actor.q.onPlacedOnMap.onPlacedOnMap.activeEntity.getAIAgent().m.RF_AgentState.invalidate().format()
    {
        // activeEntity.getAIAgent().m.RF_AgentState.invalidate(format("%s (%i).onPlacedOnMap", this.getName(), this.getID()));
        mode = "pattern"
        en = "<this.getName()> (<this.getID()>).onPlacedOnMap"
        es = ""
    }
    // context: skill.q.onRemoved.onRemoved.getContainer().getActor().getAIAgent().m.RF_AgentState.invalidate()
    {
        // this.getContainer().getActor().getAIAgent().m.RF_AgentState.invalidate(this.ClassName + ".onRemoved");
        mode = "pattern"
        en = "<this.ClassName>.onRemoved"
        es = ""
    }
    // FILE: mod_reforged\hooks\experimental_modules\onAnySkillExecutedFully.nut
    // context: getSchedulerInfo.caller
    {
        // local caller = infos.locals["this"];
        mode = "pattern"
        en = "<infos.locals[>this<]>"
        es = ""
    }
    // context: ::Reforged.QueueBucket.VeryLate.push().::Time.scheduleEvent.scheduleEvent.info.Callback
    {
        // info.Callback <- _func == null ? "null" : (_func.getinfos().name == null ? "unknown" : _func.getinfos().name);
        en = "null"
        es = ""
    }
    // context: ::Reforged.QueueBucket.VeryLate.push().::Time.scheduleEvent.scheduleEvent.info.Callback
    {
        // info.Callback <- _func == null ? "null" : (_func.getinfos().name == null ? "unknown" : _func.getinfos().name);
        en = "unknown"
        es = "desconocido"
    }
    // context: ::Reforged.QueueBucket.VeryLate.push().::Time.scheduleEvent.scheduleEvent.::isKindOf()
    {
        // if (!::isKindOf(info.Skill, "skill") || info.Skill.m.RF_Schedules.len() == 0)
        mode = "pattern"
        en = "<!::isKindOf(info.Skill, , , skill)||info.Skill.m.RF_Schedules.len()==0>"
        es = ""
    }
    // context: ::Reforged.QueueBucket.VeryLate.push().teleport_6
    {
        // local teleport_6 = ::TacticalNavigator["__sqrat_ol_ teleport_6"];
        mode = "pattern"
        en = "<::TacticalNavigator[>__sqrat_ol_ teleport_6<]>"
        es = ""
    }
    // context: ::Reforged.QueueBucket.VeryLate.push().::TacticalNavigator["__sqrat_ol_ teleport_6"].teleport.prefix.::isKindOf()
    {
        // local prefix = !::isKindOf(info.Skill, "skill") || info.Skill.m.RF_Schedules.len() == 0 ? "OTHER -- " : "";
        mode = "pattern"
        en = "<!>OTHER -- "
        es = ""
    }
    // context: ::Reforged.QueueBucket.VeryLate.push().::TacticalNavigator["__sqrat_ol_ teleport_6"].teleport.reason
    {
        // local reason = !_targetTile.IsEmpty ? "target tile not empty" : "navigator already traveling";
        mode = "pattern"
        en = "<!>target tile not empty"
        es = ""
    }
    // context: ::Reforged.QueueBucket.VeryLate.push().::TacticalNavigator["__sqrat_ol_ teleport_6"].teleport.reason
    {
        // local reason = !_targetTile.IsEmpty ? "target tile not empty" : "navigator already traveling";
        mode = "pattern"
        en = "<!>navigator already traveling"
        es = ""
    }
    // context: ::Reforged.QueueBucket.VeryLate.push().::TacticalNavigator["__sqrat_ol_ teleport_6"].teleport.::Reforged.Mod.Debug.printWarning().format()
    {
        // ::Reforged.Mod.Debug.printWarning(format("%sNot scheduling due to %s -- Caller: %s.%s (%s : %i), Callback: %s", prefix, reason, "ClassName" in info.Skill ? info.Skill.ClassName : split(info.Src, "/").top(), info.Func, info.Src, info.Line, info.Callback), ::Reforged.DebugFlag.onAnySkillExecutedFully);
        mode = "pattern"
        en = "<prefix>Not scheduling due to <reason> -- Caller: <info.Skill.ClassName>.<info.Func> (<info.Src> : <info.Line>), Callback: <info.Callback>"
        es = ""
    }
    // context: ::Reforged.QueueBucket.VeryLate.push().::TacticalNavigator["__sqrat_ol_ teleport_6"].teleport.::Reforged.Mod.Debug.printWarning().format()
    {
        // ::Reforged.Mod.Debug.printWarning(format("%sNot scheduling due to %s -- Caller: %s.%s (%s : %i), Callback: %s", prefix, reason, "ClassName" in info.Skill ? info.Skill.ClassName : split(info.Src, "/").top(), info.Func, info.Src, info.Line, info.Callback), ::Reforged.DebugFlag.onAnySkillExecutedFully);
        mode = "pattern"
        en = "<prefix>Not scheduling due to <reason> -- Caller: <split(info.Src, /).top()>.<info.Func> (<info.Src> : <info.Line>), Callback: <info.Callback>"
        es = ""
    }
    // context: ::Reforged.QueueBucket.VeryLate.push().::TacticalNavigator["__sqrat_ol_ teleport_6"].teleport.teleport_6().getWrapper()
    {
        en = "teleport"
        es = ""
    }
    // context: ::Reforged.QueueBucket.VeryLate.push().teleport_5
    {
        // local teleport_5 = ::TacticalNavigator["__sqrat_ol_ teleport_5"];
        mode = "pattern"
        en = "<::TacticalNavigator[>__sqrat_ol_ teleport_5<]>"
        es = ""
    }
    // context: ::Reforged.QueueBucket.VeryLate.push().::TacticalNavigator.switchEntities.switchEntities.::Reforged.Mod.Debug.printWarning().format()
    {
        // ::Reforged.Mod.Debug.printWarning(format("%sNot scheduling due to navigator already traveling -- Caller: %s.%s (%s : %i), Callback: %s", prefix, reason, "ClassName" in info.Skill ? info.Skill.ClassName : split(info.Src, "/").top(), info.Func, info.Src, info.Line, info.Callback), ::Reforged.DebugFlag.onAnySkillExecutedFully);
        mode = "pattern"
        en = "<format(%sNot scheduling due to navigator already traveling -- Caller: %s.%s (%s : %i), Callback: %s, prefix, reason, info.Skill.ClassName, info.Func, info.Src, info.Line, info.Callback)>"
        es = ""
    }
    // context: ::Reforged.QueueBucket.VeryLate.push().::TacticalNavigator.switchEntities.switchEntities.::Reforged.Mod.Debug.printWarning().format()
    {
        // ::Reforged.Mod.Debug.printWarning(format("%sNot scheduling due to navigator already traveling -- Caller: %s.%s (%s : %i), Callback: %s", prefix, reason, "ClassName" in info.Skill ? info.Skill.ClassName : split(info.Src, "/").top(), info.Func, info.Src, info.Line, info.Callback), ::Reforged.DebugFlag.onAnySkillExecutedFully);
        mode = "pattern"
        en = "<format(%sNot scheduling due to navigator already traveling -- Caller: %s.%s (%s : %i), Callback: %s, prefix, reason, split(info.Src, /).top(), info.Func, info.Src, info.Line, info.Callback)>"
        es = ""
    }
    // context: skill.q[func].::Reforged.Mod.Debug.addPopupMessage()
    {
        en = "There is important debugging information in the game's log. Please send your log.html to the developers for debugging. You can share the file on the Reforged Discord server. Your log.html is found in C:\\Users\\YourName\\Documents\\Battle Brothers\\log.html"
        es = ""
    }
    // context: tactical_state.q.executeEntitySkill.executeEntitySkill.::Tactical.EventLog.log().::MSU.Text.colorNegative()
    {
        // ::Tactical.EventLog.log(::MSU.Text.colorNegative("Already executing a skill!"));
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(Already executing a skill!)>"
        es = ""
    }
    // FILE: mod_reforged\hooks\factions\faction.nut
    // en = "Relations: <playerrelationastext:str>"
    // en base_es
    // context: faction.q.RF_getTooltip.RF_getTooltip.ret.push().text
    {
        en = "Known settlements:"
        es = ""
    }
    // context: faction.q.RF_getTooltip.RF_getTooltip.ret.push().children.settlements.map().text.::Reforged.Mod.Tooltips.parseString().format()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(format("[%s|Obj+%s]", _s.getName(), ::Reforged.Mod.Tooltips.parseObject(_s)))
        mode = "pattern"
        en = "[<_s.getName()>|Obj+<::Reforged.Mod.Tooltips.parseObject(_s)>]"
        es = ""
    }
    // FILE: mod_reforged\hooks\factions\faction_manager.nut
    // context: faction_manager.q.RF_createDraugr.RF_createDraugr.f.setName()
    {
        en = "Barrowkin"
        es = ""
    }
    // FILE: mod_reforged\hooks\items\accessory\accessory.nut
    // en = "Maximum Fatigue <mod:val_tag>"
    // en base_es
    // FILE: mod_reforged\hooks\items\accessory\iron_will_potion_item.nut
    // context: iron_will_potion_item.q.getTooltip.getTooltip.entry.text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Not affected by, and cannot receive, [temporary injuries|Concept.InjuryTemporary]"
        es = ""
    }
    // FILE: mod_reforged\hooks\items\ammo\legendary\quiver_of_coated_arrows.nut
    // context: quiver_of_coated_arrows.q.getTooltip.getTooltip.entry.text.::Reforged.Mod.Tooltips.parseString()
    {
        // entry.text = ::Reforged.Mod.Tooltips.parseString("Inflicts " + ::MSU.Text.colorDamage(this.m.BleedDamage / 5) + " + stacks of [$ $|Skill+bleeding_effect]")
        mode = "pattern"
        en = "Inflicts <::MSU.Text.colorDamage(this.m.BleedDamage/5)> + stacks of [$ $|Skill+bleeding_effect]"
        es = ""
    }
    // FILE: mod_reforged\hooks\items\armor\footman_armor.nut
    // context: footman_armor.q.create.create.m.Description
    {
        en = "A transitional armor consisting of a long mail shirt and a riveted leather gambeson."
        es = ""
    }
    // FILE: mod_reforged\hooks\items\armor_upgrades\direwolf_pelt_upgrade.nut
    // en = "Resolve"
    // en base_es
    // context: RF_getResolveTooltipText._text.::String.replace()
    {
        en = "[Resolve|Concept.Bravery]"
        es = ""
    }
    // context: RF_getResolveTooltipText._text.::String.replace()
    {
        en = "engaged"
        es = ""
    }
    // context: RF_getResolveTooltipText._text.::String.replace()
    {
        en = "[engaged|Concept.ZoneOfControl]"
        es = ""
    }
    // context: RF_getResolveTooltipText
    {
        en = " during [morale checks|Concept.Morale]"
        es = ""
    }
    // FILE: mod_reforged\hooks\items\helmets\sallet_helmet.nut
    // context: sallet_helmet.q.create.create.m.Name
    {
        en = "Open Faced Sallet Helmet"
        es = "Yelmo celada de cara abierta"
    }
    // FILE: mod_reforged\hooks\items\item.nut
    // context: item.q.getTooltip.getTooltip.childrenEntry.blueprints.map().text.::Reforged.Mod.Tooltips.parseString().format()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(format("[%s|Item+%s]", _b.getName(), _b.m.PreviewCraftable.ClassName))
        mode = "pattern"
        en = "[<_b.getName()>|Item+<_b.m.PreviewCraftable.ClassName>]"
        es = ""
    }
    // en = "Can be used to craft items"
    // en base_es
    // context: item.q.getTooltip.getTooltip.identifier
    {
        // local identifier = skill.isType(::Const.SkillType.Perk) && !skill.isType(::Const.SkillType.StatusEffect) ? "Perk" : "Skill";
        mode = "pattern"
        en = "<!>Perk"
        es = ""
    }
    // context: item.q.getTooltip.getTooltip.identifier
    {
        // local identifier = skill.isType(::Const.SkillType.Perk) && !skill.isType(::Const.SkillType.StatusEffect) ? "Perk" : "Skill";
        mode = "pattern"
        en = "<!>Skill"
        es = ""
    }
    // context: item.q.getTooltip.getTooltip.suffix.format()
    {
        // local suffix = skill.isType(::Const.SkillType.Active) ? format(" (%s, %s)", ::MSU.Text.colorPositive(skill.m.ActionPointCost), ::MSU.Text.colorNegative(skill.m.FatigueCost)) : "";
        mode = "pattern"
        en = " (<::MSU.Text.colorPositive(skill.m.ActionPointCost)>, <::MSU.Text.colorNegative(skill.m.FatigueCost)>)"
        es = ""
    }
    // context: item.q.getTooltip.getTooltip.format()
    {
        // skillsString += format("- [%s|%s+%s,itemId:%s,entityId:default]%s\n", skill.getName(), identifier, ::IO.scriptFilenameByHash(skill.ClassNameHash), itemID, suffix);
        mode = "pattern"
        en = "- [<skill.getName()>|<identifier>+<::IO.scriptFilenameByHash(skill.ClassNameHash)>,itemId:<itemID>,entityId:default]<suffix>\n"
        es = ""
    }
    // context: item.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString().format()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(format("Skills: (%s, %s)\n%s", ::MSU.Text.colorPositive("AP"), ::MSU.Text.colorNegative("Fatigue"), skillsString))
        mode = "pattern"
        en = "Skills: (<::MSU.Text.colorPositive(AP)>, <::MSU.Text.colorNegative(Fatigue)>)\n<skillsString>"
        es = ""
    }
    // FILE: mod_reforged\hooks\items\misc\anatomist\hyena_potion_item.nut
    // context: hyena_potion_item.q.getTooltip.getTooltip.entry.text.::Reforged.Mod.Tooltips.parseString()
    {
        // entry.text = ::Reforged.Mod.Tooltips.parseString("The effects of [$ $|Skill+bleeding_effect] are " + ::MSU.Text.colorPositive("halved"));
        mode = "pattern"
        en = "The effects of [$ $|Skill+bleeding_effect] are <::MSU.Text.colorPositive(halved)>"
        es = ""
    }
    // FILE: mod_reforged\hooks\items\shields\named\named_shield.nut
    // en = "<bowyer:str>'s <name:str>"
    // en base_es
    // FILE: mod_reforged\hooks\items\shields\oriental\metal_round_shield.nut
    // context: metal_round_shield.q.create.create.m.Name
    {
        en = "Sipar"
        es = "Sipar"
    }
    // FILE: mod_reforged\hooks\items\shields\oriental\southern_light_shield.nut
    // context: southern_light_shield.q.create.create.m.Name
    {
        en = "Adarga"
        es = "Adarga"
    }
    // FILE: mod_reforged\hooks\items\shields\shield.nut
    // context: shield.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Except when using [$ $|Skill+shieldwall], the defense values drop linearly as you build [Fatigue|Concept.Fatigue] up to " + ::MSU.Text.colorizeMult(this.RF_getDefenseMult()) + " at maximum [Fatigue|Concept.Fatigue]")
        mode = "pattern"
        en = "Except when using [$ $|Skill+shieldwall], the defense values drop linearly as you build [Fatigue|Concept.Fatigue] up to <::MSU.Text.colorizeMult(this.RF_getDefenseMult())> at maximum [Fatigue|Concept.Fatigue]"
        es = ""
    }
    // context: shield.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Ignores " + ::MSU.Text.colorPositive(this.getReachIgnore()) + " [Reach Advantage|Concept.ReachAdvantage]")
        mode = "pattern"
        en = "Ignores <::MSU.Text.colorPositive(this.getReachIgnore())> [Reach Advantage|Concept.ReachAdvantage]"
        es = ""
    }
    // FILE: mod_reforged\hooks\items\shields\special\craftable_kraken_shield.nut
    // context: craftable_kraken_shield.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Reduces the [Resolve|Concept.Bravery] of any adjacent opponent by " + ::MSU.Text.colorNegative(10) + " during [morale checks|Concept.Morale]")
        mode = "pattern"
        en = "Reduces the [Resolve|Concept.Bravery] of any adjacent opponent by <::MSU.Text.colorNegative(10)> during [morale checks|Concept.Morale]"
        es = ""
    }
    // FILE: mod_reforged\hooks\items\shields\special\craftable_lindwurm_shield.nut
    // context: craftable_lindwurm_shield.q.create.create.m.Description
    {
        en = "This sturdy shield fashioned from the shimmering scales of a Lindwurm weighs little but makes for protection nigh indestructible."
        es = ""
    }
    // FILE: mod_reforged\hooks\items\shields\special\craftable_schrat_shield.nut
    // context: craftable_schrat_shield.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("When hit in melee while it is not your [turn|Concept.Turn] and having at least " + ::MSU.Text.colorPositive(this.m.SpawnSaplingConditionThreshold) + " durability, spawns a small " + ::Const.Strings.EntityName[::Const.EntityType.Schrat] + " on an adjacent tile, losing " + ::MSU.Text.colorNegative(this.m.SpawnSaplingConditionLoss) + " points of durability")
        mode = "pattern"
        en = "When hit in melee while it is not your [turn|Concept.Turn] and having at least <::MSU.Text.colorPositive(this.m.SpawnSaplingConditionThreshold)> durability, spawns a small <::Const.Strings.EntityName[::Const.EntityType.Schrat]> on an adjacent tile, losing <::MSU.Text.colorNegative(this.m.SpawnSaplingConditionLoss)> points of durability"
        es = ""
    }
    // FILE: mod_reforged\hooks\items\weapons\greatsword.nut
    // en = "Zweihander"
    // en base_es
    // FILE: mod_reforged\hooks\items\weapons\greenskins\goblin_spiked_balls.nut
    // en = "Bundle of Spiked Bolas"
    // en base_es
    // context: goblin_spiked_balls.q.setAmmo.setAmmo.m.Name
    {
        en = "Bundle of Spiked Bolas (Empty)"
        es = ""
    }
    // FILE: mod_reforged\hooks\items\weapons\named\named_weapon.nut
    // en = "Reach"
    // en base_es
    // FILE: mod_reforged\hooks\items\weapons\weapon.nut
    // context: weapon.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Has a [reach|Concept.Reach] of ") + this.m.Reach
        mode = "pattern"
        en = "<::Reforged.Mod.Tooltips.parseString(Has a [reach|Concept.Reach] of ) + this.m.Reach>"
        es = ""
    }
    // context: weapon.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "The first swap every [turn|Concept.Turn] to/from this weapon costs no [Action Points|Concept.ActionPoints]"
        es = ""
    }
    // context: weapon.q.buildCategoriesFromWeaponType
    {
        en = "One-Handed"
        es = ""
    }
    // context: weapon.q.buildCategoriesFromWeaponType
    {
        en = "Two-Handed"
        es = ""
    }
    // FILE: mod_reforged\hooks\misc.nut
    // en = "Crossbow"
    // en base_es
    // FILE: mod_reforged\hooks\mods\mod_dpf\classes\perk_group.nut
    // context: ::Reforged.HooksMod.hook().q.getTooltip.getTooltip.perks.push().text.format()
    {
        // text = format("[tooltip=mod_msu.Perk+%s]%s[/tooltip]", split(perkDef.Script, "/").top(), perkDef.Name)
        mode = "pattern"
        en = "[tooltip=mod_msu.Perk+<split(perkDef.Script, /).top()>]<perkDef.Name>[/tooltip]"
        es = ""
    }
    // context: ::Reforged.HooksMod.hook().q.getTooltip.getTooltip.ret.push().text
    {
        // text = "Tier " + (i + 1) + ":",
        mode = "pattern"
        en = "Tier <i + 1>:"
        es = ""
    }
    // FILE: mod_reforged\hooks\mods\mod_dpf\classes\perk_tree.nut
    // context: ::Reforged.HooksMod.hook().q.setupProjectedAttributesAvg.setupProjectedAttributesAvg
    {
        // properties[attributeName == "Fatigue" ? "Stamina" : attributeName] += ::Math.round(attributeAvg * ::Math.max(::Const.XP.MaxLevelWithPerkpoints - actor.getLevel() + actor.getLevelUps(), 0));
        mode = "pattern"
        en = "<properties[>Stamina<]>"
        es = ""
    }
    // context: ::Reforged.HooksMod.hook().q.setupProjectedAttributesAvg.setupProjectedAttributesAvg.value
    {
        // value = actor["get" + attributeName + "Max"]();
        mode = "pattern"
        en = "<actor[>get<attributeName>Max<]>"
        es = ""
    }
    // context: ::Reforged.HooksMod.hook().q.setupProjectedAttributesAvg.setupProjectedAttributesAvg.value
    {
        // value = properties["get" + attributeName]();
        mode = "pattern"
        en = "<properties[>get<attributeName]>"
        es = ""
    }
    // FILE: mod_reforged\hooks\retinue\followers\blacksmith_follower.nut
    // context: blacksmith_follower.q.create.create.m.Effects[0].::MSU.String.replace()
    {
        en = ", weapons"
        es = ""
    }
    // FILE: mod_reforged\hooks\retinue\followers\drill_sergeant_follower.nut
    // context: drill_sergeant_follower.q.create.m.Effects[0]
    {
        en = "Makes your men gain 40% more experience at level 1, with 4% less at each further level"
        es = ""
    }
    // FILE: mod_reforged\hooks\scenarios\world\beast_hunters_scenario.nut
    // context: beast_hunters_scenario.q.create.create.additionalDesc
    {
        en = "\n[color=#bcad8c]Brave Hunters:[/color] All recruits have access to the Fortified Mind perk."
        es = ""
    }
    // FILE: mod_reforged\hooks\scenarios\world\militia_scenario.nut
    // context: militia_scenario.q.create.create.additionalDesc
    {
        en = "\n[color=#bcad8c]Militia:[/color] All recruits have access to the Militia perk group."
        es = ""
    }
    // FILE: mod_reforged\hooks\scenarios\world\raiders_scenario.nut
    // context: raiders_scenario.q.create.create.additionalDesc
    {
        en = "\n[color=#bcad8c]Adrenaline:[/color] All recruits have access to the Adrenaline perk."
        es = ""
    }
    // FILE: mod_reforged\hooks\scenarios\world\rangers_scenario.nut
    // context: rangers_scenario.q.create.create.additionalDesc
    {
        en = "\n[color=#bcad8c]Pathfinders:[/color] All recruits have access to the Pathfinder perk."
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\adrenaline_skill.nut
    // context: adrenaline_skill.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Not affected by, and cannot receive, [temporary injuries|Concept.InjuryTemporary] while active"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\aimed_shot.nut
    // en = "Has <ammo:val_tag> arrows left"
    // en base_es
    // en = "<open:tag>Needs a non-empty quiver of arrows equipped<close:tag>"
    // en base_es
    // context: aimed_shot.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString().::MSU.Text.colorNegative()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorNegative("Cannot be used because this character is [engaged in melee|Concept.ZoneOfControl]"))
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(Cannot be used because this character is [engaged in melee|Concept.ZoneOfControl])>"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\alp_teleport_skill.nut
    // context: alp_teleport_skill.q.create.create.m.Description
    {
        en = "Will teleport to a random tile when any Alp is attacked."
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\barbarian_fury_skill.nut
    // context: barbarian_fury_skill.q.create.create.m.Description.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Switch places with an adjacent ally, provided neither you nor the ally is [$ $|Skill+stunned_effect] or rooted. Rotate the battle line to keep fresh troops in front!"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\charge.nut
    // context: charge.q.create.create.m.Description
    {
        en = "Hurl yourself forward, crashing into your enemies with overwhelming force!"
        es = ""
    }
    // context: charge.q.getTooltip.getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Move to the target tile"
        es = ""
    }
    // context: charge.q.getTooltip.getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Has a " + ::MSU.Text.colorPositive("100%") + " chance to stun a random adjacent enemy upon arrival, reduced by the defense granted by target\'s shield and [$ $|Skill+shieldwall_effect]")
        mode = "pattern"
        en = "Has a <::MSU.Text.colorPositive(100%)> chance to stun a random adjacent enemy upon arrival, reduced by the defense granted by target's shield and [$ $|Skill+shieldwall_effect]"
        es = ""
    }
    // en = "Has a range of <v:int_tag> tiles"
    // en base_es
    // context: charge.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Cannot be used because this character is [engaged|Concept.ZoneOfControl] in melee"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\charm_skill.nut
    // context: charm_skill.q.create.create.m.Description.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Try to charm a character, forcing him to turn on his allies and obey you instead. The higher a character's [Resolve|Concept.Bravery], the higher the chance to resist being charmed."
        es = ""
    }
    // context: charm_skill.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Will trigger " + ::MSU.Text.colorNegative("2") + " [morale checks|Concept.Morale] on the target and if both are successful, the target gains the [$ $|Skill+charmed_effect] effect")
        mode = "pattern"
        en = "Will trigger <::MSU.Text.colorNegative(2)> [morale checks|Concept.Morale] on the target and if both are successful, the target gains the [$ $|Skill+charmed_effect] effect"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\cleave.nut
    // context: cleave.q.getTooltip.getTooltip.entry.text.find()
    {
        // if (entry.id == 8 && entry.text.find("bleeding damage per turn") != null)
        mode = "pattern"
        en = "<entry.text.find(bleeding damage per turn)!=null>"
        es = ""
    }
    // context: cleave.q.getTooltip.getTooltip.entry.text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Inflicts stacking [$ $|Skill+bleeding_effect] for additional damage"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\corpse_explosion_skill.nut
    // context: corpse_explosion_skill.q.create.create.m.Description.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Detonate a corpse or Flesh Cradle, destroying it in a gruesome explosion. The blast deals damage to any target standing on the corpse and all adjacent enemies and leaves a lingering miasma on all affected tiles."
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\corpse_hurl_skill.nut
    // context: corpse_hurl_skill.q.create.create.m.Description.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Throw a decayed mass at a target tile, dealing damage on impact to all adjacent characters and leaving behind a corpse at the target location."
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\crack_the_whip_skill.nut
    // context: crack_the_whip_skill.q.create.create.m.Description
    {
        en = "Crack your whip to keep your wild pets obedient."
        es = ""
    }
    // context: crack_the_whip_skill.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Will prevent your animals from going wild for their next [turn|Concept.Turn]"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\darkflight.nut
    // context: darkflight.q.create.create.m.Description.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Transform into a swarm of bats to quickly navigate the field of battle ignoring [Zone of Control|Concept.ZoneOfControl]."
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\drums_of_war_skill.nut
    // context: drums_of_war_skill.q.create.create.m.Description
    {
        en = "Strike a vigorous rhythm making your allies feel less tired and more eager to fight."
        es = ""
    }
    // context: drums_of_war_skill.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Every other ally on the battlefield gains the [$ $|Skill+drums_of_war_effect] effect"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\explode_skill.nut
    // context: explode_skill.q.create.create.m.Description
    {
        en = "Explode into a shrapnel of bone damaging everyone next to you."
        es = ""
    }
    // context: explode_skill.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Deals a small amount of damage to everyone on adjacent tiles"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\fire_handgonne_skill.nut
    // en = "Can hit up to 6 targets"
    // en base_es
    // context: fire_handgonne_skill.q.getTooltip.getTooltip
    {
        en = ". This chance is unaffected by objects or characters in the line of fire"
        es = ""
    }
    // en = "Has <ammo:val_tag> shots left"
    // en base_es
    // en = "<open:tag>Needs a non-empty powder bag equipped<close:tag>"
    // en base_es
    // en = "<open:tag>Must be reloaded before firing again<close:tag>"
    // en base_es
    // context: fire_handgonne_skill.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString().::MSU.Text.colorNegative()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorNegative("Cannot be used because this character is [engaged|Concept.ZoneOfControl] in melee"))
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(Cannot be used because this character is [engaged|Concept.ZoneOfControl] in melee)>"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\fire_mortar_skill.nut
    // context: fire_mortar_skill.q.create.create.m.Description
    {
        en = "Fire a shell high in the air to wreak havoc upon returning to earth with a blasting impact."
        es = ""
    }
    // context: fire_mortar_skill.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Will mark a tile and its surrounding tiles for impact for this character's next [turn|Concept.Turn]. Upon impact, characters in the tiles take damage and may be [$ $|Skill+shellshocked_effect]"
        es = ""
    }
    // context: fire_mortar_skill.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Can only be used once every " + ::MSU.Text.colorNegative(this.m.Cooldown) + " [turns|Concept.Turn]")
        mode = "pattern"
        en = "Can only be used once every <::MSU.Text.colorNegative(this.m.Cooldown)> [turns|Concept.Turn]"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\flail_skill.nut
    // context: flail_skill.q.getTooltip.getTooltip.entry.text.::Reforged.Mod.Tooltips.parseString().format()
    {
        // entry.text = ::Reforged.Mod.Tooltips.parseString(format("Ignores the bonus to [Melee Defense|Concept.MeleeDefense] granted by shields but not by [$ $|Skill+shieldwall_effect]"));
        en = "Ignores the bonus to [Melee Defense|Concept.MeleeDefense] granted by shields but not by [$ $|Skill+shieldwall_effect]"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\flesh_pull_skill.nut
    // context: flesh_pull_skill.q.create.create.m.Description.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Harnessing dark forces, you pull a target toward a corpse or allied flesh golem that is at most 3 tiles away, [staggering|Skill+staggered_effect] it on arrival."
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\fling_back_skill.nut
    // context: fling_back_skill.q.create.create.m.Description
    {
        en = "Fling a character backwards and move into their position!"
        es = ""
    }
    // context: fling_back_skill.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("The target builds " + ::MSU.Text.colorNegative("10") + " [fatigue|Concept.Fatigue]")
        mode = "pattern"
        en = "The target builds <::MSU.Text.colorNegative(10)> [fatigue|Concept.Fatigue]"
        es = ""
    }
    // context: fling_back_skill.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "The target is flung backwards and receives damage upon landing"
        es = ""
    }
    // context: fling_back_skill.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "The target loses effects such as [$ $|Skill+shieldwall_effect], [$ $|Skill+spearwall_effect] and [$ $|Skill+riposte_effect]"
        es = ""
    }
    // context: fling_back_skill.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "You move into the target tile ignoring [Zone of Control|Concept.ZoneOfControl]"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\flurry_skill.nut
    // context: flurry_skill.q.create.create.m.Description.::Reforged.Mod.Tooltips.parseString()
    {
        en = "An unpredictable melee blunt attack that strikes six times, distributing the hits evenly among all adjacent enemies."
        es = ""
    }
    // en = "<actor:str_tag> unleashes a flurry of blows around it"
    // en base_es
    // FILE: mod_reforged\hooks\skills\actives\gash_skill.nut
    // en = "Has <v:val_tag> chance to hit"
    // en base_es
    // context: gash_skill.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Has a " + ::MSU.Text.colorNegative("50%") + " lower [threshold|Concept.InjuryThreshold] to inflict [injuries|Concept.InjuryTemporary]")
        mode = "pattern"
        en = "Has a <::MSU.Text.colorNegative(50%)> lower [threshold|Concept.InjuryThreshold] to inflict [injuries|Concept.InjuryTemporary]"
        es = ""
    }
    // context: gash_skill.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Applies " + ::MSU.Text.colorPositive(this.m.BleedStacks) + " stacks of [$ $|Skill+bleeding_effect] when inflicting at least " + ::MSU.Text.color(::Const.UI.Color.DamageValue, ::Const.Combat.MinDamageToApplyBleeding) + " damage to [Hitpoints|Concept.Hitpoints]")
        mode = "pattern"
        en = "Applies <::MSU.Text.colorPositive(this.m.BleedStacks)> stacks of [$ $|Skill+bleeding_effect] when inflicting at least <::MSU.Text.color(::Const.UI.Color.DamageValue, ::Const.Combat.MinDamageToApplyBleeding)> damage to [Hitpoints|Concept.Hitpoints]"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\ghastly_touch.nut
    // context: ghastly_touch.q.create.create.m.Description
    {
        en = "Attack the very soul of an opponent, damaging them through their armor."
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\goblin_whip.nut
    // context: goblin_whip.q.create.create.m.Description
    {
        en = "Crack the whip and ensure your goblins' motivation for the battle."
        es = ""
    }
    // context: goblin_whip.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Raises the target's [morale|Concept.Morale] to Confident unless they are Fleeing in which case raises it to Steady instead"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\golem_grapple_skill.nut
    // context: golem_grapple_skill.q.create.create.m.Description.::Reforged.Mod.Tooltips.parseString()
    {
        en = "A melee attack that deals no damage but [disarms|Skill+disarmed_effect] the target on a hit."
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\gore_skill.nut
    // context: gore_skill.q.create.create.m.Description
    {
        en = "Charge forward with unnatural spiritual energy and gore the enemy on your massive horns."
        es = ""
    }
    // context: gore_skill.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Will [stagger|Skill+staggered_effect] and knock back all targets around the target tile"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\gorge_skill.nut
    // context: gorge_skill.q.create.create.m.Description
    {
        en = "A forceful bite intended to crush and maul the target to pieces!"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\grant_night_vision_skill.nut
    // context: grant_night_vision_skill.q.create.create.m.Description
    {
        en = "Grant your allies the ability to see clearly in the dark!"
        es = ""
    }
    // context: grant_night_vision_skill.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "The target and allies adjacent to the target will no longer be affected by [$ $|Skill+night_effect] for the course of this battle"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\greater_flesh_golem_attack_skill.nut
    // context: greater_flesh_golem_attack_skill.q.create.create.m.Description.::Reforged.Mod.Tooltips.parseString()
    {
        en = "A heavy blunt melee attack that [stuns|Skill+stunned_effect] the target on hit."
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\grow_shield_skill.nut
    // context: grow_shield_skill.q.create.create.m.Description
    {
        en = "Regrow your shield to protect your most vulnerable parts!"
        es = ""
    }
    // context: grow_shield_skill.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Gain a [$ $|Item+schrat_shield]"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\gruesome_feast.nut
    // context: gruesome_feast.q.create.create.m.Description
    {
        en = "Feast on a corpse to heal yourself and grow larger!"
        es = ""
    }
    // context: gruesome_feast.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "All [Hitpoints|Concept.Hitpoints] and [injuries|Concept.InjuryTemporary] are fully healed"
        es = ""
    }
    // context: gruesome_feast.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Gain the [$ $|Skill+gruesome_feast_effect] effect"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\headbutt_skill.nut
    // context: headbutt_skill.q.create.create.m.Description
    {
        en = "A forceful attack to inflict blunt trauma."
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\hex_skill.nut
    // context: hex_skill.q.create.create.m.Description
    {
        en = "Curse a target to suffer every bit of scratch, itch and pain that dares affect you!"
        es = ""
    }
    // context: hex_skill.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "The target gains the [$ $|Skill+hex_slave_effect]"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\horrific_scream.nut
    // context: horrific_scream.q.create.create.m.Description
    {
        en = "Let loose a scream causing your enemies to flee and scatter!"
        es = ""
    }
    // context: horrific_scream.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("The target receives " + ::MSU.Text.colorNegative(4) + " mental [morale checks|Concept.Morale]")
        mode = "pattern"
        en = "The target receives <::MSU.Text.colorNegative(4)> mental [morale checks|Concept.Morale]"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\horror_skill.nut
    // context: horror_skill.q.create.create.m.Description
    {
        en = "Trigger your targets' deepest fears, causing them to freeze with fright!"
        es = ""
    }
    // context: horror_skill.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("The target receives a negative mental [morale check|Concept.Morale] with a " + ::MSU.Text.colorNegative(-15) + " penalty to [Resolve|Concept.Bravery]")
        mode = "pattern"
        en = "The target receives a negative mental [morale check|Concept.Morale] with a <::MSU.Text.colorNegative(-15)> penalty to [Resolve|Concept.Bravery]"
        es = ""
    }
    // context: horror_skill.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("The target receives an additional mental [morale check|Concept.Morale] with a " + ::MSU.Text.colorNegative(-5) + " penalty to [Resolve|Concept.Bravery]. If this [morale check|Concept.MoraleCheck] succeeds, the target gains the [$ $|Skill+horrified_effect] effect")
        mode = "pattern"
        en = "The target receives an additional mental [morale check|Concept.Morale] with a <::MSU.Text.colorNegative(-5)> penalty to [Resolve|Concept.Bravery]. If this [morale check|Concept.MoraleCheck] succeeds, the target gains the [$ $|Skill+horrified_effect] effect"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\hyena_bite_skill.nut
    // context: hyena_bite_skill.q.create.create.m.Description
    {
        en = "An attack adept at piercing through armor to get to the flesh beneath!"
        es = ""
    }
    // context: hyena_bite_skill.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Inflicts [$ $|Skill+bleeding_effect] when dealing at least " + ::MSU.Text.colorNegative(::Const.Combat.MinDamageToApplyBleeding) + " damage to [Hitpoints|Concept.Hitpoints]")
        mode = "pattern"
        en = "Inflicts [$ $|Skill+bleeding_effect] when dealing at least <::MSU.Text.colorNegative(::Const.Combat.MinDamageToApplyBleeding)> damage to [Hitpoints|Concept.Hitpoints]"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\insects_skill.nut
    // context: insects_skill.q.create.create.m.Description
    {
        en = "Summon a swarm of insects to surround an enemy, reducing their ability to focus on combat!"
        es = ""
    }
    // context: insects_skill.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "The target gains the [$ $|Skill+insect_swarm_effect] effect"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\kraken_bite_skill.nut
    // context: kraken_bite_skill.q.create.create.m.Description
    {
        en = "Mangle the target with your massive maw!"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\kraken_devour_skill.nut
    // context: kraken_devour_skill.q.create.create.m.Description
    {
        en = "Eat them alive!"
        es = ""
    }
    // context: kraken_devour_skill.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Kills the target"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\kraken_ensnare_skill.nut
    // context: kraken_ensnare_skill.q.create.create.m.Description
    {
        en = "Trap the target using a giant tentacle to slowly drag them towards you!"
        es = ""
    }
    // context: kraken_ensnare_skill.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "The target gains the [$ $|Skill+kraken_ensnare_effect] effect"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\kraken_move_ensnared_skill.nut
    // context: kraken_move_ensnared_skill.q.create.create.m.Description
    {
        en = "This character is being dragged towards the Kraken!"
        es = ""
    }
    // context: kraken_move_ensnared_skill.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Every turn you are moved towards the Kraken"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\kraken_move_skill.nut
    // context: kraken_move_skill.q.create.create.m.Description
    {
        en = "Move a tentacle from one place to another."
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\lesser_flesh_golem_attack_skill.nut
    // context: lesser_flesh_golem_attack_skill.q.create.create.m.Description.::Reforged.Mod.Tooltips.parseString()
    {
        en = "A blunt melee attack that [$ $|Skill+dazed_effect] the target on hit if they are not immune to being [$ $|Skill+stunned_effect]."
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\line_breaker.nut
    // context: line_breaker.q.create.create.m.Description
    {
        en = "Shove them out of your way and move forward, breaking their ranks."
        es = ""
    }
    // context: line_breaker.q.getTooltip.getTooltip.ret.push().text
    {
        en = "Pushes back the target and moves you into their position"
        es = ""
    }
    // context: line_breaker.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Inflicts " + ::MSU.Text.colorNegative("10") + " extra [fatigue|Concept.Fatigue]")
        mode = "pattern"
        en = "Inflicts <::MSU.Text.colorNegative(10)> extra [fatigue|Concept.Fatigue]"
        es = ""
    }
    // context: line_breaker.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString().::MSU.Text.colorNegative()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorNegative("Cannot be used while [rooted|Concept.Rooted]"))
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(Cannot be used while [rooted|Concept.Rooted])>"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\load_mortar_skill.nut
    // context: load_mortar_skill.q.create.create.m.Description
    {
        en = "Load a large shell into an adjacent mortar."
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\lunge_skill.nut
    // context: lunge_skill.q.getTooltip.getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Moves the user next to the target, ignoring [Zone of Control|Concept.ZoneOfControl]"
        es = ""
    }
    // context: lunge_skill.q.getTooltip.getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Inflicts additional damage, the higher the user's current [Initiative|Concept.Initiative]"
        es = ""
    }
    // context: lunge_skill.q.getTooltip.getTooltip.ret.push().text
    {
        en = "Requires a clear path and cannot change height levels more than once along the path"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\merge_golem_skill.nut
    // context: merge_golem_skill.q.create.create.m.Description
    {
        en = "Grow larger by bringing together the living sands and stone around you!"
        es = ""
    }
    // context: merge_golem_skill.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Fully heals all [Hitpoints|Concept.Hitpoints]"
        es = ""
    }
    // context: merge_golem_skill.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Consumes 2 adjacent " + ::Const.Strings.EntityNamePlural[entityType] + " and makes you [$ $|Skill+golem_racial] larger")
        mode = "pattern"
        en = "Consumes 2 adjacent <::Const.Strings.EntityNamePlural[entityType]> and makes you [$ $|Skill+golem_racial] larger"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\miasma_skill.nut
    // context: miasma_skill.q.create.create.m.Description
    {
        en = "Summon a toxic miasma in the target area dealing damage to anything that lives and breathes!"
        es = ""
    }
    // context: miasma_skill.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("The targeted tiles gain miasma that lasts " + ::MSU.Text.colorPositive(3) + " [rounds|Concept.Round]")
        mode = "pattern"
        en = "The targeted tiles gain miasma that lasts <::MSU.Text.colorPositive(3)> [rounds|Concept.Round]"
        es = ""
    }
    // context: miasma_skill.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("All characters except the undead receive " + ::MSU.Text.colorNegative(5) + " - " + ::MSU.Text.colorNegative(10) + " damage when they end their [turn|Concept.Turn] in the miasma")
        mode = "pattern"
        en = "All characters except the undead receive <::MSU.Text.colorNegative(5)> - <::MSU.Text.colorNegative(10)> damage when they end their [turn|Concept.Turn] in the miasma"
        es = ""
    }
    // context: miasma_skill.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Blows away existing tile effects like Fire or Smoke"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\move_tail_skill.nut
    // context: move_tail_skill.q.create.create.m.Description
    {
        en = "Bring your tail along with you wherever you go!"
        es = ""
    }
    // context: move_tail_skill.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Brings your tail next to you ignoring [zone of control|Concept.ZoneOfControl]"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\nightmare_skill.nut
    // context: nightmare_skill.q.create.create.m.Description
    {
        en = "Plunge your target into a world of nightmares and feast upon their souls while they sleep!"
        es = ""
    }
    // context: nightmare_skill.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Can only be used on [$ $|Skill+sleeping_effect] targets"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\possess_undead_skill.nut
    // context: possess_undead_skill.q.create.create.m.Description
    {
        en = "Concentrate on one of your wiedergangers to grant him great boons!"
        es = ""
    }
    // context: possess_undead_skill.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "You gain the [$ $|Skill+possessing_undead_effect] effect and the target gains the [$ $|Skill+possessed_undead_effect] effect"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\raise_undead.nut
    // context: raise_undead.q.create.create.m.Description
    {
        en = "Reanimate a corpse to do your bidding!"
        es = ""
    }
    // context: raise_undead.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Raises the targeted resurrectable corpse as a wiederganger"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\recover_skill.nut
    // context: recover_skill.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Will set your [Action Points|Concept.ActionPoints] to " + ::MSU.Text.colorNegative(0) + " and end your [turn|Concept.Turn]")
        mode = "pattern"
        en = "Will set your [Action Points|Concept.ActionPoints] to <::MSU.Text.colorNegative(0)> and end your [turn|Concept.Turn]"
        es = ""
    }
    // context: recover_skill.q.getTooltip.getTooltip.warning
    {
        en = "Cannot be used after movement or having used a skill"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\release_falcon_skill.nut
    // context: release_falcon_skill.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString().format()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(format("Allies who are not [$ $|Skill+stunned_effect], rooted, or [fleeing|Concept.Morale] gain the %s effect", ::Reforged.NestedTooltips.getNestedSkillName(effect))),
        mode = "pattern"
        en = "Allies who are not [$ $|Skill+stunned_effect], rooted, or [fleeing|Concept.Morale] gain the <::Reforged.NestedTooltips.getNestedSkillName(effect)> effect"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\root_skill.nut
    // context: root_skill.q.create.create.m.Description
    {
        en = "Raise thick vines from the ground to trap your enemies in place, hampering their ability to move and defend themselves."
        es = ""
    }
    // context: root_skill.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "The target and all adjacent enemies receive the [$ $|Skill+rooted_effect] effect"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\rupture.nut
    // context: rupture.q.getTooltip.getTooltip.entry.text.::Reforged.Mod.Tooltips.parseString()
    {
        // entry.text = ::Reforged.Mod.Tooltips.parseString("Inflicts [$ $|Skill+bleeding_effect] when dealing at least " + ::MSU.Text.colorDamage(::Const.Combat.MinDamageToApplyBleeding) + " damage to [Hitpoints|Concept.Hitpoints]")
        mode = "pattern"
        en = "Inflicts [$ $|Skill+bleeding_effect] when dealing at least <::MSU.Text.colorDamage(::Const.Combat.MinDamageToApplyBleeding)> damage to [Hitpoints|Concept.Hitpoints]"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\serpent_bite_skill.nut
    // context: serpent_bite_skill.q.create.create.m.Description
    {
        en = "Use your fangs to bite and pierce your target's flesh."
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\serpent_hook_skill.nut
    // context: serpent_hook_skill.q.create.create.m.Description
    {
        en = "Wrap your body around the target and pull them towards a more vulnerable position!"
        es = ""
    }
    // context: serpent_hook_skill.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Will grab the target and pull it to a tile next to you"
        es = ""
    }
    // context: serpent_hook_skill.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "The target becomes [$ $|Skill+staggered_effect]"
        es = ""
    }
    // context: serpent_hook_skill.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "The target loses the [$ $|Skill+shieldwall_effect], [$ $|Skill+spearwall_effect] and [$ $|Skill+riposte_effect] effects"
        es = ""
    }
    // context: serpent_hook_skill.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "The target will receive damage when being pulled to a lower elevation"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\shieldwall.nut
    // context: shieldwall.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Removes the penalty to shield defenses from built [Fatigue|Concept.Fatigue]"
        es = ""
    }
    // context: shieldwall.q.RF_checkForShieldSergeant.RF_checkForShieldSergeant.::Tactical.EventLog.log()
    {
        // ::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(actor) + " uses Shieldwall due to " + ::Const.UI.getColorizedEntityName(hasPerk ? actor : ally) + "\'s Shield Sergeant perk");
        mode = "pattern"
        en = "<::Const.UI.getColorizedEntityName(actor)> uses Shieldwall due to <::Const.UI.getColorizedEntityName(actor)>'s Shield Sergeant perk"
        es = ""
    }
    // context: shieldwall.q.RF_checkForShieldSergeant.RF_checkForShieldSergeant.::Tactical.EventLog.log()
    {
        // ::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(actor) + " uses Shieldwall due to " + ::Const.UI.getColorizedEntityName(hasPerk ? actor : ally) + "\'s Shield Sergeant perk");
        mode = "pattern"
        en = "<::Const.UI.getColorizedEntityName(actor)> uses Shieldwall due to <::Const.UI.getColorizedEntityName(ally)>'s Shield Sergeant perk"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\shoot_bolt.nut
    // en = "Has <ammo:int_tag> bolts left"
    // en base_es
    // en = "<open:tag>Needs a non-empty quiver of bolts equipped<close:tag>"
    // en base_es
    // context: shoot_bolt.q.getTooltip.getTooltip.ret.push().text.::MSU.Text.colorNegative()
    {
        // text = ::MSU.Text.colorNegative("Must be reloaded before shooting again")
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(Must be reloaded before shooting again)>"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\sleep_skill.nut
    // context: sleep_skill.q.create.create.m.Description
    {
        en = "Put your enemies to sleep, making them vulnerable to soul-shattering nightmares!"
        es = ""
    }
    // context: sleep_skill.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "The target receives a mental [morale check|Concept.Morale] with a greater penalty to [Resolve|Concept.Bravery] the closer they are to you. If successful, the target falls [$ $|Skill+sleeping_effect]"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\sling_stone_skill.nut
    // context: sling_stone_skill.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Has a " + ::MSU.Text.colorNegative("100%") + " chance to [$ $|Skill+dazed_effect] the target on a hit to the head")
        mode = "pattern"
        en = "Has a <::MSU.Text.colorNegative(100%)> chance to [$ $|Skill+dazed_effect] the target on a hit to the head"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\spearwall.nut
    // context: spearwall.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString().format()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(format("Attacks do not suffer from %s when it is not your [turn|Concept.Turn]", ::Reforged.NestedTooltips.getNestedSkillName(crowded)))
        mode = "pattern"
        en = "Attacks do not suffer from <::Reforged.NestedTooltips.getNestedSkillName(crowded)> when it is not your [turn|Concept.Turn]"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\spider_bite_skill.nut
    // context: spider_bite_skill.q.create.create.m.Description
    {
        en = "Impale them with your fangs and inject your deadly venom!"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\spike_skill.nut
    // context: spike_skill.q.create.create.m.Description.::Reforged.Mod.Tooltips.parseString()
    {
        en = "A powerful piercing melee attack that strikes up to three enemies in a line."
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\split_shield.nut
    // en = "Inflicts <dmg:int_tag> damage to shields"
    // en base_es
    // context: split_shield.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Inflicts " + ::MSU.Text.colorDamage(this.RF_getFatigueDamage()) + " [Fatigue|Concept.Fatigue] on the target")
        mode = "pattern"
        en = "Inflicts <::MSU.Text.colorDamage(this.RF_getFatigueDamage())> [Fatigue|Concept.Fatigue] on the target"
        es = ""
    }
    // en = "Has a range of <v:int_tag> tiles"
    // en base_es
    // context: split_shield.q.create.create.m.Name
    {
        en = "Smash Shield"
        es = "Destrozar escudo"
    }
    // context: split_shield.q.create.create.m.Description
    {
        en = "An attack specifically aimed at an opponent's shield. Can only be used against targets that carry a shield. Will always hit and do damage to the shield, while tiring the target."
        es = ""
    }
    // context: split_shield.q.onUse.onUse.::Tactical.EventLog.log()
    {
        // ::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(_user) + " uses Smash Shield and destroys " + ::Const.UI.getColorizedEntityName(_targetTile.getEntity()) + "\'s shield");
        mode = "pattern"
        en = "<::Const.UI.getColorizedEntityName(_user)> uses Smash Shield and destroys <::Const.UI.getColorizedEntityName(_targetTile.getEntity())>'s shield"
        es = ""
    }
    // context: split_shield.q.onUse.onUse.::Tactical.EventLog.log()
    {
        // ::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(_user) + " uses Smash Shield and hits " + ::Const.UI.getColorizedEntityName(_targetTile.getEntity()) + "\'s shield for [b]" + (conditionBefore - shield.getCondition()) + "[/b] damage");
        mode = "pattern"
        en = "<::Const.UI.getColorizedEntityName(_user)> uses Smash Shield and hits <::Const.UI.getColorizedEntityName(_targetTile.getEntity())>'s shield for [b]<conditionBefore-shield.getCondition()>[/b] damage"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\swallow_whole_skill.nut
    // context: swallow_whole_skill.q.create.create.m.Description
    {
        en = "Devour an adjacent target whole!"
        es = ""
    }
    // context: swallow_whole_skill.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "The target goes inside your belly, gaining the [$ $|Skill+swallowed_whole_effect] effect"
        es = ""
    }
    // context: swallow_whole_skill.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "The target's [morale|Concept.Morale] is set to [Breaking|Concept.Morale]"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\sweep_skill.nut
    // context: sweep_skill.q.create.create.m.Description
    {
        en = "Swing your fists in a wide arc, hitting up to three adjacent characters in counter-clockwise order!"
        es = ""
    }
    // context: sweep_skill.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Can hit up to " + ::MSU.Text.colorPositive(3) + " targets")
        mode = "pattern"
        en = "Can hit up to <::MSU.Text.colorPositive(3)> targets"
        es = ""
    }
    // context: sweep_skill.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Will knock back targets who are not immune to being knocked back or being rooted. Upon being knocked back, the targets lose the [$ $|Skill+shieldwall_effect], [$ $|Skill+spearwall_effect] and [$ $|Skill+riposte_effect] effects"
        es = ""
    }
    // context: sweep_skill.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Targets immune to being knocked back or rooted are [$ $|Skill+staggered_effect] instead"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\sweep_zoc_skill.nut
    // context: sweep_zoc_skill.q.create.create.m.Description.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Swing your fists at a character who tries to move [away|Concept.ZoneOfControl] from you."
        es = ""
    }
    // context: sweep_zoc_skill.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Will [stagger|Skill+staggered_effect] the target on a hit"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\tail_slam_big_skill.nut
    // context: tail_slam_big_skill.q.create.create.m.Name
    {
        en = "Tail Thresh"
        es = "Trillar con la cola"
    }
    // context: tail_slam_big_skill.q.create.create.m.Description
    {
        en = "Swing your tail in a reckless round swing, threshing all the targets around you, friend and foe alike!"
        es = ""
    }
    // context: tail_slam_big_skill.q.getTooltip.getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Will randomly either [daze|Skill+dazed_effect], [stun|Skill+stunned_effect] or knock back the target"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\tail_slam_skill.nut
    // context: tail_slam_skill.q.create.create.m.Description
    {
        en = "Slam your tail from above with full force to smash the target to bits."
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\tail_slam_split_skill.nut
    // context: tail_slam_split_skill.q.create.create.m.Name
    {
        en = "Tail Split"
        es = "Dividir con la cola"
    }
    // context: tail_slam_split_skill.q.create.create.m.Description
    {
        en = "Slam your tail in a wide-swinging overhead attack that can hit two tiles in a straight line."
        es = ""
    }
    // context: tail_slam_split_skill.q.getTooltip.getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Will randomly either [daze|Skill+dazed_effect] or [stun|Skill+stunned_effect] the target"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\taunt.nut
    // context: taunt.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("When used on an adjacent target, reduces its [Melee Defense|Concept.MeleeDefense] and [Ranged Defense|Concept.RangeDefense] by " + ::MSU.Text.colorizePct(this.m.DefenseModifierFraction) + " of your current [Resolve|Concept.Bravery]")
        mode = "pattern"
        en = "When used on an adjacent target, reduces its [Melee Defense|Concept.MeleeDefense] and [Ranged Defense|Concept.RangeDefense] by <::MSU.Text.colorizePct(this.m.DefenseModifierFraction)> of your current [Resolve|Concept.Bravery]"
        es = ""
    }
    // context: taunt.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("When used on an adjacent target, reduces its [Melee Defense|Concept.MeleeDefense] and [Ranged Defense|Concept.RangeDefense] by " + ::MSU.Text.colorizeValue(this.calculateDefenseModifier()) + " (" + ::MSU.Text.colorizePct(this.m.DefenseModifierFraction) + " of your current [Resolve|Concept.Bravery])")
        mode = "pattern"
        en = "When used on an adjacent target, reduces its [Melee Defense|Concept.MeleeDefense] and [Ranged Defense|Concept.RangeDefense] by <::MSU.Text.colorizeValue(this.calculateDefenseModifier())> (<::MSU.Text.colorizePct(this.m.DefenseModifierFraction)> of your current [Resolve|Concept.Bravery])"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\teleport_skill.nut
    // context: teleport_skill.q.create.create.m.Description
    {
        en = "Travel between the planes to appear at another location in this dimension."
        es = ""
    }
    // context: teleport_skill.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Will transform the terrain around the beginning and end of the teleportation to Snow"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\throw_axe.nut
    // en = "Has <ammo:val_tag> axes left"
    // en base_es
    // en = "<open:tag>No axes left<close:tag>"
    // en base_es
    // FILE: mod_reforged\hooks\skills\actives\throw_balls.nut
    // en = "Has <ammo:val_tag> spiked balls left"
    // en base_es
    // en = "<open:tag>No spiked balls left<close:tag>"
    // en base_es
    // context: throw_balls.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Ignores the bonus to [Ranged Defense|Concept.RangeDefense] granted by shields"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\throw_dirt_skill.nut
    // context: throw_dirt_skill.q.create.create.m.Description
    {
        en = "This character hides a substantial amount of sand in their pockets, ready to be thrown at someone."
        es = ""
    }
    // context: throw_dirt_skill.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Applies the [$ $|Skill+distracted_effect] effect on the target"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\throw_golem_skill.nut
    // context: throw_golem_skill.q.create.create.m.Description
    {
        en = "Throw a boulder of your sand and stone at a target, splitting yourself into smaller living bits!"
        es = ""
    }
    // context: throw_golem_skill.q.getTooltip.getTooltip.ret.extend().text.format()
    {
        // text = format("Will spawn %s%s adjacent to the target", ::Const.Strings.getArticle(::Const.Strings.EntityName[entityType]), ::Const.Strings.EntityName[entityType])
        mode = "pattern"
        en = "Will spawn <::Const.Strings.getArticle(::Const.Strings.EntityName[entityType])><::Const.Strings.EntityName[entityType]> adjacent to the target"
        es = ""
    }
    // context: throw_golem_skill.q.getTooltip.getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Will reduce your size and spawn two " + ::Const.Strings.EntityNamePlural[entityType] + " of this size adjacent to you")
        mode = "pattern"
        en = "Will reduce your size and spawn two <::Const.Strings.EntityNamePlural[entityType]> of this size adjacent to you"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\throw_javelin.nut
    // en = "Has <ammo:val_tag> javelins left"
    // en base_es
    // en = "<open:tag>No javelins left<close:tag>"
    // en base_es
    // FILE: mod_reforged\hooks\skills\actives\throw_net.nut
    // context: throw_net.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Apply [$ $|Skill+net_effect] to the target"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\throw_smoke_bomb_skill.nut
    // context: throw_smoke_bomb_skill.q.getTooltip.getTooltip.entry.text.find()
    {
        // if (entry.id == 5 && entry.text.find("Increases Ranged Defense by ") != null)
        mode = "pattern"
        en = "<entry.text.find(Increases Ranged Defense by )!=null>"
        es = ""
    }
    // context: throw_smoke_bomb_skill.q.getTooltip.getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString().::MSU.Text.colorNegative()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorNegative("50%") + " less [Ranged Skill|Concept.RangeSkill] for anyone inside")
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(50%)> less [Ranged Skill|Concept.RangeSkill] for anyone inside"
        es = ""
    }
    // context: throw_smoke_bomb_skill.q.getTooltip.getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString().::MSU.Text.colorPositive()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorPositive("+30") + " [Ranged Defense|Concept.RangeDefense] for anyone inside")
        mode = "pattern"
        en = "<::MSU.Text.colorPositive(+30)> [Ranged Defense|Concept.RangeDefense] for anyone inside"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\throw_spear_skill.nut
    // en = "Inflicts <dmg:int_tag> damage to shields"
    // en base_es
    // context: throw_spear_skill.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Inflicts " + ::MSU.Text.colorDamage(this.m.FatigueDamage) + " [Fatigue|Concept.Fatigue] when hitting a shield")
        mode = "pattern"
        en = "Inflicts <::MSU.Text.colorDamage(this.m.FatigueDamage)> [Fatigue|Concept.Fatigue] when hitting a shield"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\unstoppable_charge_skill.nut
    // context: unstoppable_charge_skill.q.create.create.m.Description
    {
        en = "Charge into a tile with unstoppable force, wreaking havoc in the area!"
        es = ""
    }
    // context: unstoppable_charge_skill.q.getTooltip.getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Will move you into the target tile and randomly [stun|Skill+stunned_effect], or [stagger|Skill+staggered_effect] and knock back enemies around that tile"
        es = ""
    }
    // context: unstoppable_charge_skill.q.getTooltip.getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Knocked back targets will lose the [$ $|Skill+shieldwall_effect], [$ $|Skill+spearwall_effect] and [$ $|Skill+riposte_effect] effects"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\uproot_skill.nut
    // context: uproot_skill.q.create.create.m.Description
    {
        en = "Raise large thorny roots from the ground to smash and impale multiple targets."
        es = ""
    }
    // context: uproot_skill.q.getTooltip.getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Will attack up to " + ::MSU.Text.colorPositive(3) + " targets in a straight line")
        mode = "pattern"
        en = "Will attack up to <::MSU.Text.colorPositive(3)> targets in a straight line"
        es = ""
    }
    // context: uproot_skill.q.getTooltip.getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Targets become [$ $|Skill+staggered_effect] on a hit"
        es = ""
    }
    // context: uproot_skill.q.getTooltip.getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Does not damage or affect other Schrats"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\uproot_small_skill.nut
    // context: uproot_small_skill.q.create.create.m.Description
    {
        en = "Raise thorny roots from the ground to smash and impale multiple targets."
        es = ""
    }
    // context: uproot_small_skill.q.getTooltip.getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "The target becomes [$ $|Skill+staggered_effect] on a hit"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\uproot_small_zoc_skill.nut
    // context: uproot_small_zoc_skill.q.create.create.m.Description.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Raise thorny roots from the ground to attack someone trying to move [away|Concept.ZoneOfControl] from you!"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\uproot_zoc_skill.nut
    // context: uproot_zoc_skill.q.create.create.m.Description.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Raise large thorny roots from the ground to attack someone trying to move [away|Concept.ZoneOfControl] from you!"
        es = ""
    }
    // context: uproot_zoc_skill.q.getTooltip.getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "The target becomes [$ $|Skill+staggered_effect] and [$ $|Skill+rooted_effect] on a hit"
        es = ""
    }
    // context: uproot_zoc_skill.q.onQueryTooltip.onQueryTooltip._tooltip.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Will [$ $|Skill+rooted_effect] the target upon a successful [attack of opportunity|Concept.ZoneOfControl]"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\warcry.nut
    // context: warcry.q.create.create.m.Description.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Let out a bellowing roar to bolster the [morale|Concept.Morale] of your allies while giving your enemies [second thoughts|Concept.Morale]!"
        es = ""
    }
    // context: warcry.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "All allies and enemies receive positive and negative [morale checks|Concept.Morale] respectively, with those closer to you receiving stronger checks"
        es = ""
    }
    // context: warcry.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("All allies on the battlefield recover " + ::MSU.Text.colorPositive(20) + " [Fatigue|Concept.Fatigue]")
        mode = "pattern"
        en = "All allies on the battlefield recover <::MSU.Text.colorPositive(20)> [Fatigue|Concept.Fatigue]"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\wardog_bite.nut
    // context: wardog_bite.q.create.create.m.Description
    {
        en = "Lash at them with your muzzle, biting and tearing apart flesh."
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\warhound_bite.nut
    // context: warhound_bite.q.create.create.m.Description
    {
        en = "Lash at them with your large muzzle, biting and tearing apart flesh."
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\web_skill.nut
    // context: web_skill.q.create.create.m.Description
    {
        en = "Spin a web around a target, trapping them in place and hindering their ability to fight and defend themselves."
        es = ""
    }
    // context: web_skill.q.getTooltip.getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "The target becomes [$ $|Skill+web_effect]"
        es = ""
    }
    // context: web_skill.q.getTooltip.getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Can only be used once every " + ::MSU.Text.colorNegative(3) + " turns")
        mode = "pattern"
        en = "Can only be used once every <::MSU.Text.colorNegative(3)> turns"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\werewolf_bite.nut
    // context: werewolf_bite.q.create.create.m.Description
    {
        en = "Tear into an enemy with your powerful jaw and sharp teeth."
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\wither_skill.nut
    // context: wither_skill.q.create.create.m.Description
    {
        en = "Curse the target, causing its body to wither away."
        es = ""
    }
    // context: wither_skill.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "The target becomes [$ $|Skill+withered_effect]"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\actives\zombie_bite.nut
    // context: zombie_bite.q.create.create.m.Description
    {
        en = "Use your rotten teeth to deliver a painful bite."
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\backgrounds\butcher_background.nut
    // context: butcher_background.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString().::MSU.Text.colorPositive()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorPositive("+10%") + " chance to hit with [$ $|Item+butchers_cleaver]")
        mode = "pattern"
        en = "<::MSU.Text.colorPositive(+10%)> chance to hit with [$ $|Item+butchers_cleaver]"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\backgrounds\character_background.nut
    // context: character_background.q.getProjectedAttributesHTML.getProjectedAttributesHTML.formatString.format()
    {
        // return format("<span class='attributePredictionItem'><img src='coui://%s'/> <span class='attributePredictionSingle'>%i</span> <span class='attributePredictionRange'>[%i - %i]</span></span>", _img, (min + max) / 2, min, max);
        mode = "pattern"
        en = "<span class='attributePredictionItem'><img src='coui://<_img>'/> <span class='attributePredictionSingle'><min + max/2></span> <span class='attributePredictionRange'>[<min> - <max>]</span></span>"
        es = ""
    }
    // context: character_background.q.getProjectedAttributesHTML.getProjectedAttributesHTML.ret.::Reforged.Mod.Tooltips.parseString()
    {
        // local ret = ::Reforged.Mod.Tooltips.parseString("<div class='attributePredictionHeader'>Projection of this character\'s [base|Concept.BaseAttribute] [attributes|Concept.CharacterAttribute] at [level|Concept.Level] " + ::Const.XP.MaxLevelWithPerkpoints + " including the effects of traits and [permanent injuries|Concept.InjuryPermanent].</div>");
        mode = "pattern"
        en = "<div class='attributePredictionHeader'>Projection of this character's [base|Concept.BaseAttribute] [attributes|Concept.CharacterAttribute] at [level|Concept.Level] <::Const.XP.MaxLevelWithPerkpoints> including the effects of traits and [permanent injuries|Concept.InjuryPermanent].</div>"
        es = ""
    }
    // context: character_background.q.getBaseAttributesTooltip.getBaseAttributesTooltip.formatString.format()
    {
        // return format("<span class='attributePredictionItem'><img src='coui://%s'/> <span class='attributePredictionSingle'>%s</span> <span class='attributePredictionRange'>[%i - %i]</span></span>", _img, baseValue, minValue, maxValue);
        mode = "pattern"
        en = "<span class='attributePredictionItem'><img src='coui://<_img>'/> <span class='attributePredictionSingle'><baseValue></span> <span class='attributePredictionRange'>[<minValue> - <maxValue>]</span></span>"
        es = ""
    }
    // context: character_background.q.getBaseAttributesTooltip.getBaseAttributesTooltip.html
    {
        // local html = "<div class='attributePredictionHeader'>Base Attribute Ranges for this Background:</div>";
        en = "<div class='attributePredictionHeader'>Base Attribute Ranges for this Background:</div>"
        es = ""
    }
    // context: character_background.q.getBaseAttributesTooltip.getBaseAttributesTooltip.formatString()
    {
        // html += formatString("gfx/ui/icons/health.png", "Hitpoints");
        mode = "pattern"
        en = "<formatString(gfx/ui/icons/health.png, Hitpoints)>"
        es = ""
    }
    // context: character_background.q.getBaseAttributesTooltip.getBaseAttributesTooltip.formatString()
    {
        // html += formatString("gfx/ui/icons/fatigue.png", "Stamina");
        mode = "pattern"
        en = "<formatString(gfx/ui/icons/fatigue.png, Stamina)>"
        es = ""
    }
    // context: character_background.q.getBaseAttributesTooltip.getBaseAttributesTooltip.formatString()
    {
        // html += formatString("gfx/ui/icons/bravery.png", "Bravery");
        mode = "pattern"
        en = "<formatString(gfx/ui/icons/bravery.png, Bravery)>"
        es = ""
    }
    // context: character_background.q.getBaseAttributesTooltip.getBaseAttributesTooltip.formatString()
    {
        // html += formatString("gfx/ui/icons/initiative.png", "Initiative");
        mode = "pattern"
        en = "<formatString(gfx/ui/icons/initiative.png, Initiative)>"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\backgrounds\farmhand_background.nut
    // context: farmhand_background.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString().::MSU.Text.colorPositive()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorPositive("+10%") + " chance to hit with [$ $|Item+pitchfork] and " + ::MSU.Text.colorPositive("+5%") + " chance to hit with [$ $|Item+hooked_blade]")
        mode = "pattern"
        en = "<::MSU.Text.colorPositive(+10%)> chance to hit with [$ $|Item+pitchfork] and <::MSU.Text.colorPositive(+5%)> chance to hit with [$ $|Item+hooked_blade]"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\backgrounds\hedge_knight_background.nut
    // context: hedge_knight_background.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Has access to the [$ $|Perk+perk_lone_wolf] [perk|Concept.Perk] at tier 1 of the perk tree"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\backgrounds\lumberjack_background.nut
    // context: lumberjack_background.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString().::MSU.Text.colorPositive()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorPositive("+10%") + " chance to hit with [$ $|Item+woodcutters_axe] and [$ $|Item+hatchet]")
        mode = "pattern"
        en = "<::MSU.Text.colorPositive(+10%)> chance to hit with [$ $|Item+woodcutters_axe] and [$ $|Item+hatchet]"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\backgrounds\miner_background.nut
    // context: miner_background.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString().::MSU.Text.colorPositive()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorPositive("+10%") + " chance to hit with [$ $|Item+pickaxe]")
        mode = "pattern"
        en = "<::MSU.Text.colorPositive(+10%)> chance to hit with [$ $|Item+pickaxe]"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\backgrounds\regent_in_absentia_background.nut
    // context: regent_in_absentia_background.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Has the [$ $|Perk+perk_rf_family_pride] perk permanently for free"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\backgrounds\shepherd_background.nut
    // context: shepherd_background.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString().::MSU.Text.colorPositive()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorPositive("+10%") + " chance to hit with slings")
        mode = "pattern"
        en = "<::MSU.Text.colorPositive(+10%)> chance to hit with slings"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\backgrounds\swordmaster_background.nut
    // context: swordmaster_background.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Has the [$ $|Perk+perk_mastery_sword] perk permanently for free"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\effects\berserker_rage_effect.nut
    // context: berserker_rage_effect.q.create.create.m.Description
    {
        en = "This character is in a berserking rage."
        es = ""
    }
    // context: berserker_rage_effect.q.getTooltip.getTooltip.ret.extend().text
    {
        // text = "All damage received is reduced by " + ::MSU.Text.colorNegative((100.0 - (this.calcDamageTakenMult() * 100.0)) + "%")
        mode = "pattern"
        en = "All damage received is reduced by <::MSU.Text.colorNegative(100.0-this.calcDamageTakenMult()*100.0 + %)>"
        es = ""
    }
    // en = "<v:val_tag> Damage"
    // en base_es
    // context: berserker_rage_effect.q.getTooltip.getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorPositive("+" + this.m.RageStacks) + " [Resolve|Concept.Bravery]")
        mode = "pattern"
        en = "<::MSU.Text.colorPositive(+ + this.m.RageStacks)> [Resolve|Concept.Bravery]"
        es = ""
    }
    // context: berserker_rage_effect.q.getTooltip.getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorPositive("+" + this.m.RageStacks) + " [Initiative|Concept.Initiative]")
        mode = "pattern"
        en = "<::MSU.Text.colorPositive(+ + this.m.RageStacks)> [Initiative|Concept.Initiative]"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\effects\bleeding_effect.nut
    // context: bleeding_effect.q.create.create.m.Description
    {
        en = "This character is bleeding profusely and will lose hitpoints each turn while acting slower and losing courage."
        es = ""
    }
    // context: bleeding_effect.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Receive " + ::MSU.Text.colorNegative(this.getDamage()) + " damage per [turn|Concept.Turn]")
        mode = "pattern"
        en = "Receive <::MSU.Text.colorNegative(this.getDamage())> damage per [turn|Concept.Turn]"
        es = ""
    }
    // context: bleeding_effect.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("[Initiative|Concept.Initiative] and [Resolve|Concept.Bravery] are reduced per stack, up to a maximum of " + ::MSU.Text.colorizeMult(this.m.MaxMalusMult) + ". The reduction per stack is more for characters with lower current [Hitpoints|Concept.Hitpoints]")
        mode = "pattern"
        en = "[Initiative|Concept.Initiative] and [Resolve|Concept.Bravery] are reduced per stack, up to a maximum of <::MSU.Text.colorizeMult(this.m.MaxMalusMult)>. The reduction per stack is more for characters with lower current [Hitpoints|Concept.Hitpoints]"
        es = ""
    }
    // context: bleeding_effect.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeMult(malusMult) + " less [Resolve|Concept.Bravery]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeMult(malusMult)> less [Resolve|Concept.Bravery]"
        es = ""
    }
    // context: bleeding_effect.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeMult(malusMult) + " less [Initiative|Concept.Initiative]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeMult(malusMult)> less [Initiative|Concept.Initiative]"
        es = ""
    }
    // context: bleeding_effect.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("If at least " + ::MSU.Text.colorNegative(this.getStacksForMoraleCheck()) + " stacks are received in a single [turn|Concept.Turn], a negative [morale check|Concept.Morale] is immediately triggered")
        mode = "pattern"
        en = "If at least <::MSU.Text.colorNegative(this.getStacksForMoraleCheck())> stacks are received in a single [turn|Concept.Turn], a negative [morale check|Concept.Morale] is immediately triggered"
        es = ""
    }
    // en = "<name:str> (x<n:int>)"
    // en base_es
    // en = "<actor:str_tag> had his bleeding wound quickly close thanks to his unnatural physiology"
    // en base_es
    // FILE: mod_reforged\hooks\skills\effects\chilled_effect.nut
    // context: chilled_effect.q.onAdded.onAdded.::Tactical.EventLog.log()
    {
        // ::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(actor) + " resists being chilled thanks to " + warmth.getName());
        mode = "pattern"
        en = "<::Const.UI.getColorizedEntityName(actor)> resists being chilled thanks to <warmth.getName()>"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\effects\drums_of_war_effect.nut
    // context: drums_of_war_effect.q.create.create.m.Description
    {
        en = "This character is feeling more energetic, thanks to the vigorous rhythm of his allies' war drums."
        es = ""
    }
    // context: drums_of_war_effect.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Built [Fatigue|Concept.Fatigue] is reduced by " + ::MSU.Text.colorPositive("15") + " when this effect is received")
        mode = "pattern"
        en = "Built [Fatigue|Concept.Fatigue] is reduced by <::MSU.Text.colorPositive(15)> when this effect is received"
        es = ""
    }
    // context: drums_of_war_effect.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Cannot receive this effect more than once per [turn|Concept.Turn]"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\effects\fake_charmed_effect.nut
    // context: fake_charmed_effect.q.create.create.m.Name
    {
        en = "Enthralled"
        es = "Hechizado"
    }
    // context: fake_charmed_effect.q.create.create.m.Description
    {
        en = "This character has been enthralled. They no longer have any control over their actions and are a puppet that has no choice but to obey his master."
        es = ""
    }
    // context: fake_charmed_effect.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString().::MSU.Text.colorPositive()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorPositive("+20") + " [Resolve|Concept.Bravery]")
        mode = "pattern"
        en = "<::MSU.Text.colorPositive(+20)> [Resolve|Concept.Bravery]"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\effects\gruesome_feast_effect.nut
    // context: gruesome_feast_effect.q.create.create.m.Description
    {
        en = "Having feasted on a corpse, this monster has grown larger and more powerful."
        es = ""
    }
    // context: gruesome_feast_effect.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString().::MSU.Text.colorPositive()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorPositive("+120") + " [Hitpoints|Concept.Hitpoints]")
        mode = "pattern"
        en = "<::MSU.Text.colorPositive(+120)> [Hitpoints|Concept.Hitpoints]"
        es = ""
    }
    // context: gruesome_feast_effect.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString().::MSU.Text.colorPositive()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorPositive("+10") + " [Melee Skill|Concept.MeleeSkill]")
        mode = "pattern"
        en = "<::MSU.Text.colorPositive(+10)> [Melee Skill|Concept.MeleeSkill]"
        es = ""
    }
    // context: gruesome_feast_effect.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString().::MSU.Text.colorPositive()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorPositive("+5") + " [Melee Defense|Concept.MeleeDefense]")
        mode = "pattern"
        en = "<::MSU.Text.colorPositive(+5)> [Melee Defense|Concept.MeleeDefense]"
        es = ""
    }
    // context: gruesome_feast_effect.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorNegative("-5") + " [Ranged Defense|Concept.RangeDefense]")
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(-5)> [Ranged Defense|Concept.RangeDefense]"
        es = ""
    }
    // context: gruesome_feast_effect.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString().::MSU.Text.colorPositive()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorPositive("+15") + " Minimum Damage")
        mode = "pattern"
        en = "<::MSU.Text.colorPositive(+15)> Minimum Damage"
        es = ""
    }
    // context: gruesome_feast_effect.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString().::MSU.Text.colorPositive()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorPositive("+20") + " Maximum Damage")
        mode = "pattern"
        en = "<::MSU.Text.colorPositive(+20)> Maximum Damage"
        es = ""
    }
    // context: gruesome_feast_effect.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorNegative("-15") + " [Initiative|Concept.Initiative]")
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(-15)> [Initiative|Concept.Initiative]"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\effects\hex_master_effect.nut
    // context: hex_master_effect.q.create.create.m.Description
    {
        en = "This character has cursed a victim to suffer all the pain inflicted upon this character - a strong deterrent against those who would have hostile intentions."
        es = ""
    }
    // context: hex_master_effect.q.getTooltip.getTooltip.ret.push().text
    {
        // text = "Victim: " + ::Reforged.Mod.Tooltips.parseString(::Reforged.NestedTooltips.getNestedEntityName(victim)),
        mode = "pattern"
        en = "Victim: <::Reforged.Mod.Tooltips.parseString(::Reforged.NestedTooltips.getNestedEntityName(victim))>"
        es = ""
    }
    // context: hex_master_effect.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "All incoming [Hitpoints|Concept.Hitpoints] damage is inflicted in full to the victim as well"
        es = ""
    }
    // context: hex_master_effect.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Will expire in " + ::MSU.Text.colorNegative(this.m.TurnsLeft) + " [turns|Concept.Turn]")
        mode = "pattern"
        en = "Will expire in <::MSU.Text.colorNegative(this.m.TurnsLeft)> [turns|Concept.Turn]"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\effects\lone_wolf_effect.nut
    // context: lone_wolf_effect.q.getTooltip.getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeMultWithText(this.m.BonusMult) + " [Melee Skill|Concept.MeleeSkill]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeMultWithText(this.m.BonusMult)> [Melee Skill|Concept.MeleeSkill]"
        es = ""
    }
    // context: lone_wolf_effect.q.getTooltip.getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeMultWithText(this.m.BonusMult) + " [Ranged Skill|Concept.RangeSkill]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeMultWithText(this.m.BonusMult)> [Ranged Skill|Concept.RangeSkill]"
        es = ""
    }
    // context: lone_wolf_effect.q.getTooltip.getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeMultWithText(this.m.BonusMult) + " [Melee Defense|Concept.MeleeDefense]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeMultWithText(this.m.BonusMult)> [Melee Defense|Concept.MeleeDefense]"
        es = ""
    }
    // context: lone_wolf_effect.q.getTooltip.getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeMultWithText(this.m.BonusMult) + " [Ranged Defense|Concept.RangeDefense]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeMultWithText(this.m.BonusMult)> [Ranged Defense|Concept.RangeDefense]"
        es = ""
    }
    // context: lone_wolf_effect.q.getTooltip.getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeMultWithText(this.m.BonusMult) + " [Resolve|Concept.Bravery]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeMultWithText(this.m.BonusMult)> [Resolve|Concept.Bravery]"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\effects\net_effect.nut
    // en = "<open:tag>Unable to move<close:tag>"
    // en base_es
    // context: net_effect.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeMultWithText(this.m.MeleeDefenseMult) + " [Melee Defense|Concept.MeleeDefense]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeMultWithText(this.m.MeleeDefenseMult)> [Melee Defense|Concept.MeleeDefense]"
        es = ""
    }
    // context: net_effect.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeMultWithText(this.m.RangedDefenseMult) + " [Ranged Defense|Concept.RangeDefense]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeMultWithText(this.m.RangedDefenseMult)> [Ranged Defense|Concept.RangeDefense]"
        es = ""
    }
    // context: net_effect.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeMultWithText(this.m.InitiativeMult) + " [Initiative|Concept.Initiative]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeMultWithText(this.m.InitiativeMult)> [Initiative|Concept.Initiative]"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\effects\nine_lives_effect.nut
    // context: nine_lives_effect.q.create.create.m.Name
    {
        en = "Heightened Reflexes (Nine Lives)"
        es = "Reflejos mejorados (Nueve vidas)"
    }
    // FILE: mod_reforged\hooks\skills\effects\possessed_undead_effect.nut
    // context: possessed_undead_effect.q.create.create.m.Description.::Reforged.Mod.Tooltips.parseString()
    {
        en = "This character is possessed until the end of their [turn|Concept.Turn]."
        es = ""
    }
    // context: possessed_undead_effect.q.getTooltip.getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Maximum [Action Points|Concept.ActionPoints] are set to " + ::MSU.Text.colorPositive("12"))
        mode = "pattern"
        en = "Maximum [Action Points|Concept.ActionPoints] are set to <::MSU.Text.colorPositive(12)>"
        es = ""
    }
    // context: possessed_undead_effect.q.getTooltip.getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString().::MSU.Text.colorPositive()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorPositive("+10") + " [Ranged Defense|Concept.RangeDefense]")
        mode = "pattern"
        en = "<::MSU.Text.colorPositive(+10)> [Ranged Defense|Concept.RangeDefense]"
        es = ""
    }
    // context: possessed_undead_effect.q.getTooltip.getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString().::MSU.Text.colorPositive()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorPositive("+50") + " [Initiative|Concept.Initiative]")
        mode = "pattern"
        en = "<::MSU.Text.colorPositive(+50)> [Initiative|Concept.Initiative]"
        es = ""
    }
    // context: possessed_undead_effect.q.getTooltip.getTooltip.ret.extend().text
    {
        // text = "All damage received is reduced by " + ::MSU.Text.colorNegative("25%")
        mode = "pattern"
        en = "All damage received is reduced by <::MSU.Text.colorNegative(25%)>"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\effects\possessing_undead_effect.nut
    // context: possessing_undead_effect.q.create.create.m.Description
    {
        en = "This character has mysteriously taken direct control of a wiederganger."
        es = ""
    }
    // context: possessing_undead_effect.q.getTooltip.getTooltip.ret.push().text
    {
        // text = "Possessing " + ::Reforged.Mod.Tooltips.parseString(::Reforged.NestedTooltips.getNestedEntityName(this.m.Possessed)),
        mode = "pattern"
        en = "Possessing <::Reforged.Mod.Tooltips.parseString(::Reforged.NestedTooltips.getNestedEntityName(this.m.Possessed))>"
        es = ""
    }
    // context: possessing_undead_effect.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Will be lost upon receiving " + ::MSU.Text.colorDamage(::Const.Combat.InjuryMinDamage) + " damage to [Hitpoints|Concept.Hitpoints] or if the possessed character dies")
        mode = "pattern"
        en = "Will be lost upon receiving <::MSU.Text.colorDamage(::Const.Combat.InjuryMinDamage)> damage to [Hitpoints|Concept.Hitpoints] or if the possessed character dies"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\effects\shieldwall_effect.nut
    // context: shieldwall_effect.q.onTurnStart.onTurnStart.::Tactical.EventLog.log()
    {
        // ::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(actor) + " retains Shieldwall due to " + ::Const.UI.getColorizedEntityName(hasPerk ? actor : ally) + "\'s Shield Sergeant perk");
        mode = "pattern"
        en = "<::Const.UI.getColorizedEntityName(actor)> retains Shieldwall due to <::Const.UI.getColorizedEntityName(actor)>'s Shield Sergeant perk"
        es = ""
    }
    // context: shieldwall_effect.q.onTurnStart.onTurnStart.::Tactical.EventLog.log()
    {
        // ::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(actor) + " retains Shieldwall due to " + ::Const.UI.getColorizedEntityName(hasPerk ? actor : ally) + "\'s Shield Sergeant perk");
        mode = "pattern"
        en = "<::Const.UI.getColorizedEntityName(actor)> retains Shieldwall due to <::Const.UI.getColorizedEntityName(ally)>'s Shield Sergeant perk"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\effects\smoke_effect.nut
    // context: smoke_effect.q.getTooltip.getTooltip.entry.text.::Reforged.Mod.Tooltips.parseString()
    {
        // entry.text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorPositive("+" + this.m.RangedDefenseBonus) + " [Ranged Defense|Concept.RangeDefense]");
        mode = "pattern"
        en = "<::MSU.Text.colorPositive(+ + this.m.RangedDefenseBonus)> [Ranged Defense|Concept.RangeDefense]"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\effects\swallowed_whole_effect.nut
    // context: swallowed_whole_effect.q.create.create.m.Name
    {
        en = "Full Belly"
        es = "Barriga llena"
    }
    // context: swallowed_whole_effect.q.create.create.m.Description
    {
        en = "This character has just devoured another character. The only way to free them is killing this character and slicing its belly open."
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\effects\taunted_effect.nut
    // context: taunted_effect.q.create.create.m.Description
    {
        en = "This character is taunted by another character and is much more likely to engage and attack them."
        es = ""
    }
    // context: taunted_effect.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("[Melee|Concept.MeleeDefense] and [Ranged|Concept.RangeDefense] defenses are reduced by " + ::MSU.Text.colorizePct(resolveFraction) + " of the [$ $|Skill+taunt] [Resolve|Concept.Bravery]")
        mode = "pattern"
        en = "[Melee|Concept.MeleeDefense] and [Ranged|Concept.RangeDefense] defenses are reduced by <::MSU.Text.colorizePct(resolveFraction)> of the [$ $|Skill+taunt] [Resolve|Concept.Bravery]"
        es = ""
    }
    // context: taunted_effect.q.getTooltip.getTooltip.ret.push().text
    {
        // text = "This character has been taunted by " + ::MSU.Text.colorNegative(this.getTauntSource().getName())
        mode = "pattern"
        en = "This character has been taunted by <::MSU.Text.colorNegative(this.getTauntSource().getName())>"
        es = ""
    }
    // context: taunted_effect.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeValue(this.getMeleeDefenseModifier(), {AddSign = true}) + " [Melee Defense|Concept.MeleeDefense]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeValue(this.getMeleeDefenseModifier(), {AddSign=true})> [Melee Defense|Concept.MeleeDefense]"
        es = ""
    }
    // context: taunted_effect.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeValue(this.getRangedDefenseModifier(), {AddSign = true}) + " [Ranged Defense|Concept.RangeDefense]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeValue(this.getRangedDefenseModifier(), {AddSign=true})> [Ranged Defense|Concept.RangeDefense]"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\perks\perk_battle_forged.nut
    // context: perk_battle_forged.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Ignore " + ::MSU.Text.colorPositive(reachIgnore) + " [Reach Disadvantage|Concept.ReachAdvantage] when attacking")
        mode = "pattern"
        en = "Ignore <::MSU.Text.colorPositive(reachIgnore)> [Reach Disadvantage|Concept.ReachAdvantage] when attacking"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\perks\perk_inspiring_presence.nut
    // context: perk_inspiring_presence.q.create.create.m.Description
    {
        en = "This character has an inspiring presence on the battlefield."
        es = ""
    }
    // context: perk_inspiring_presence.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Allies who start their [turn|Concept.Turn] adjacent to this character when they are [engaged|Concept.ZoneOfControl] in melee or are adjacent to an ally [engaged|Concept.ZoneOfControl] in melee will gain the [$ $|Skill+rf_inspiring_presence_buff_effect] effect"
        es = ""
    }
    // context: perk_inspiring_presence.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Only same faction members are considered allies for this [perk|Concept.Perk]"
        es = ""
    }
    // context: perk_inspiring_presence.q.isEnabled.isEnabled.weapon.getID().find()
    {
        // if (weapon != null && weapon.getID().find("banner") != null)
        mode = "pattern"
        en = "<weapon.getID().find(banner)!=null>"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\perks\perk_mastery_cleaver.nut
    // context: perk_mastery_cleaver.q.onQueryTooltip.onQueryTooltip._tooltip.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Inflicts additional [$ $|Skill+bleeding_effect] due to " + ::Reforged.NestedTooltips.getNestedPerkName(this) + " when dealing at least " + ::MSU.Text.color(::Const.UI.Color.DamageValue, ::Const.Combat.MinDamageToApplyBleeding) + " damage to [Hitpoints|Concept.Hitpoints]")
        mode = "pattern"
        en = "Inflicts additional [$ $|Skill+bleeding_effect] due to <::Reforged.NestedTooltips.getNestedPerkName(this)> when dealing at least <::MSU.Text.color(::Const.UI.Color.DamageValue, ::Const.Combat.MinDamageToApplyBleeding)> damage to [Hitpoints|Concept.Hitpoints]"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\perks\perk_mastery_hammer.nut
    // context: perk_mastery_hammer.q.onQueryTooltip.onQueryTooltip._tooltip.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Applies the [$ $|Skill+rf_dented_armor_effect] effect on hitting an armor piece with at least " + this.m.MinArmorToDent + " maximum durability")
        mode = "pattern"
        en = "Applies the [$ $|Skill+rf_dented_armor_effect] effect on hitting an armor piece with at least <this.m.MinArmorToDent> maximum durability"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\perks\perk_mastery_spear.nut
    // context: perk_mastery_spear.q.create.create.m.Description.::Reforged.Mod.Tooltips.parseString()
    {
        en = "This character has mastered the art of fighting with the spear allowing him to perform an extra attack once per [turn|Concept.Turn]."
        es = ""
    }
    // context: perk_mastery_spear.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("The next piercing spear attack costs " + ::MSU.Text.colorPositive("0") + " [Action Points|Concept.ActionPoints] and builds " + ::MSU.Text.colorizeMult(this.m.FatigueCostMultMult, {InvertColor = true}) + " less [Fatigue|Concept.Fatigue]")
        mode = "pattern"
        en = "The next piercing spear attack costs <::MSU.Text.colorPositive(0)> [Action Points|Concept.ActionPoints] and builds <::MSU.Text.colorizeMult(this.m.FatigueCostMultMult, {InvertColor=true})> less [Fatigue|Concept.Fatigue]"
        es = ""
    }
    // context: perk_mastery_spear.q.getTooltip.getTooltip.ret.push().text
    {
        // text = "Will expire upon switching your weapon or moving" + (maxTilesAllowed == 0 ? "" : "more than " + maxTilesAllowed + " tile(s)")
        en = "Will expire upon switching your weapon or moving"
        es = ""
    }
    // context: perk_mastery_spear.q.getTooltip.getTooltip.ret.push().text
    {
        // text = "Will expire upon switching your weapon or moving" + (maxTilesAllowed == 0 ? "" : "more than " + maxTilesAllowed + " tile(s)")
        mode = "pattern"
        en = "Will expire upon switching your weapon or movingmore than <maxTilesAllowed> tile(s)"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\perks\perk_mastery_throwing.nut
    // context: perk_mastery_throwing.q.onTargetHit.onTargetHit.::Tactical.EventLog.log()
    {
        // ::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(actor) + " has stunned " + ::Const.UI.getColorizedEntityName(_targetEntity) + " for " + effect.m.TurnsLeft + " turn");
        mode = "pattern"
        en = "<::Const.UI.getColorizedEntityName(actor)> has stunned <::Const.UI.getColorizedEntityName(_targetEntity)> for <effect.m.TurnsLeft> turn"
        es = ""
    }
    // context: perk_mastery_throwing.q.onTargetHit.onTargetHit.::Tactical.EventLog.log()
    {
        // ::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(actor) + " has staggered " + ::Const.UI.getColorizedEntityName(_targetEntity) + " for " + effect.m.TurnsLeft + " turn");
        mode = "pattern"
        en = "<::Const.UI.getColorizedEntityName(actor)> has staggered <::Const.UI.getColorizedEntityName(_targetEntity)> for <effect.m.TurnsLeft> turn"
        es = ""
    }
    // context: perk_mastery_throwing.q.onTargetHit.onTargetHit.::Tactical.EventLog.log()
    {
        // ::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(actor) + " has impaled " + ::Const.UI.getColorizedEntityName(_targetEntity) + " for " + effect.m.TurnsLeft + " turns");
        mode = "pattern"
        en = "<::Const.UI.getColorizedEntityName(actor)> has impaled <::Const.UI.getColorizedEntityName(_targetEntity)> for <effect.m.TurnsLeft> turns"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\perks\perk_nimble.nut
    // context: perk_nimble.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Damage to [Hitpoints|Concept.Hitpoints] from attacks is reduced by " + ::MSU.Text.colorPositive((100-hpBonus) + "%"))
        mode = "pattern"
        en = "Damage to [Hitpoints|Concept.Hitpoints] from attacks is reduced by <::MSU.Text.colorPositive(100-hpBonus + %)>"
        es = ""
    }
    // context: perk_nimble.q.getTooltip.getTooltip.ret.push().text
    {
        // text = "Damage to armor from attacks is reduced by " + ::MSU.Text.colorPositive((100-armorBonus) + "%")
        mode = "pattern"
        en = "Damage to armor from attacks is reduced by <::MSU.Text.colorPositive(100-armorBonus + %)>"
        es = ""
    }
    // context: perk_nimble.q.getTooltip.getTooltip.ret.push().text.::MSU.Text.colorNegative()
    {
        // text = ::MSU.Text.colorNegative("This character\'s body and head armor are too heavy to gain any benefit from " + this.m.Name)
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(This character's body and head armor are too heavy to gain any benefit from  + this.m.Name)>"
        es = ""
    }
    // context: perk_nimble.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Ignore 1 [Reach Disadvantage|Concept.ReachAdvantage] when attacking a target with lower [Initiative|Concept.Initiative] than yours"
        es = ""
    }
    // context: perk_nimble.q.getTooltip.getTooltip.ret.push().text.::MSU.Text.colorPositive()
    {
        // text = ::MSU.Text.colorPositive("Effective Hitpoints: ") + currHPString + " / " + maxHPString
        mode = "pattern"
        en = "<::MSU.Text.colorPositive(Effective Hitpoints: ) + currHPString> / <maxHPString>"
        es = ""
    }
    // context: perk_nimble.q.getTooltip.getTooltip.ret.push().text.format()
    {
        // text = format("The effectiveness drops above combined head and body armor weight of %i (Current: %i)", this.getStaminaModifierThreshold(), -actor.getItems().getStaminaModifier([::Const.ItemSlot.Body, ::Const.ItemSlot.Head]))
        mode = "pattern"
        en = "The effectiveness drops above combined head and body armor weight of <this.getStaminaModifierThreshold()> (Current: <-actor.getItems().getStaminaModifier([::Const.ItemSlot.Body, ::Const.ItemSlot.Head])>)"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\perks\perk_nine_lives.nut
    // context: perk_nine_lives.q.getDescription.getDescription.::Reforged.Mod.Tooltips.parseString()
    {
        // return ::Reforged.Mod.Tooltips.parseString("Upon receiving the next killing blow, this character will survive with " + ::MSU.Text.colorPositive(this.m.MinHP + "-" + this.m.MaxHP) + " [Hitpoints|Concept.Hitpoints], all damage over time [effects|Concept.StatusEffect] will be removed, and [Melee Skill|Concept.MeleeSkill], [Melee Defense|Concept.MeleeDefense], [Resolve|Concept.Bravery] and [Initiative|Concept.Initiative] will be increased until the start of their next [turn|Concept.Turn].");
        mode = "pattern"
        en = "Upon receiving the next killing blow, this character will survive with <::MSU.Text.colorPositive(this.m.MinHP + - + this.m.MaxHP)> [Hitpoints|Concept.Hitpoints], all damage over time [effects|Concept.StatusEffect] will be removed, and [Melee Skill|Concept.MeleeSkill], [Melee Defense|Concept.MeleeDefense], [Resolve|Concept.Bravery] and [Initiative|Concept.Initiative] will be increased until the start of their next [turn|Concept.Turn]."
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\perks\perk_shield_expert.nut
    // context: perk_shield_expert.q.onEquip.onEquip._item.getID().find()
    {
        // if (_item.isItemType(::Const.Items.ItemType.Shield) && _item.getID().find("buckler") == null)
        mode = "pattern"
        en = "<_item.getID().find(buckler)==null>"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\racial\alp_racial.nut
    // context: alp_racial.q.getTooltip.getTooltip.ret.extend().text.::MSU.Text.colorNegative()
    {
        // text = ::MSU.Text.colorNegative("50%") + " less melee piercing damage received"
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(50%)> less melee piercing damage received"
        es = ""
    }
    // context: alp_racial.q.getTooltip.getTooltip.ret.extend().text.::MSU.Text.colorNegative()
    {
        // text = ::MSU.Text.colorNegative("66%") + " less ranged piercing and ranged blunt damage received"
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(66%)> less ranged piercing and ranged blunt damage received"
        es = ""
    }
    // context: alp_racial.q.getTooltip.getTooltip.ret.extend().text.::MSU.Text.colorNegative()
    {
        // text = ::MSU.Text.colorNegative("66%") + " less cutting damage received from dogs and wolves"
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(66%)> less cutting damage received from dogs and wolves"
        es = ""
    }
    // context: alp_racial.q.getTooltip.getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Whenever this character receives damage to [Hitpoints|Concept.Hitpoints], teleport all Alps to new random locations close to enemies"
        es = ""
    }
    // context: alp_racial.q.getTooltip.getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Not affected by [$ $|Skill+night_effect]"
        es = ""
    }
    // context: alp_racial.q.getTooltip.getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Immune to [$ $|Skill+bleeding_effect]"
        es = ""
    }
    // en = "Immune to Poison"
    // en base_es
    // en = "Immune to being knocked back or grabbed"
    // en base_es
    // context: alp_racial.q.getTooltip.getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Immune to being [$ $|Skill+disarmed_effect]"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\racial\champion_racial.nut
    // context: champion_racial.q.getTooltip.getTooltip.ret.extend().text.::MSU.Text.colorPositive()
    {
        // text = ::MSU.Text.colorPositive("15%") + " more damage dealt"
        mode = "pattern"
        en = "<::MSU.Text.colorPositive(15%)> more damage dealt"
        es = ""
    }
    // context: champion_racial.q.getTooltip.getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString().::MSU.Text.colorPositive()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorPositive("15%") + " more [Melee Skill|Concept.MeleeSkill]")
        mode = "pattern"
        en = "<::MSU.Text.colorPositive(15%)> more [Melee Skill|Concept.MeleeSkill]"
        es = ""
    }
    // context: champion_racial.q.getTooltip.getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString().::MSU.Text.colorPositive()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorPositive("15%") + " more [Ranged Skill|Concept.RangeSkill]")
        mode = "pattern"
        en = "<::MSU.Text.colorPositive(15%)> more [Ranged Skill|Concept.RangeSkill]"
        es = ""
    }
    // context: champion_racial.q.getTooltip.getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorPositive(::Math.floor((this.getDefenseMultiplier() - 1.0) * 100) + "%") + " more [Melee Defense|Concept.MeleeDefense]")
        mode = "pattern"
        en = "<::MSU.Text.colorPositive(::Math.floor(this.getDefenseMultiplier()-1.0*100) + %)> more [Melee Defense|Concept.MeleeDefense]"
        es = ""
    }
    // context: champion_racial.q.getTooltip.getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorPositive(::Math.floor((this.getDefenseMultiplier() - 1.0) * 100) + "%") + " more [Ranged Defense|Concept.RangeDefense]")
        mode = "pattern"
        en = "<::MSU.Text.colorPositive(::Math.floor(this.getDefenseMultiplier()-1.0*100) + %)> more [Ranged Defense|Concept.RangeDefense]"
        es = ""
    }
    // context: champion_racial.q.getTooltip.getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorPositive(::Math.floor((this.getHitpointMult() - 1.0) * 100) + "%") + " more Maximum [Hitpoints|Concept.Hitpoints]")
        mode = "pattern"
        en = "<::MSU.Text.colorPositive(::Math.floor(this.getHitpointMult()-1.0*100) + %)> more Maximum [Hitpoints|Concept.Hitpoints]"
        es = ""
    }
    // context: champion_racial.q.getTooltip.getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString().::MSU.Text.colorPositive()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorPositive("50%") + " more Maximum [Fatigue|Concept.Fatigue]")
        mode = "pattern"
        en = "<::MSU.Text.colorPositive(50%)> more Maximum [Fatigue|Concept.Fatigue]"
        es = ""
    }
    // context: champion_racial.q.getTooltip.getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString().::MSU.Text.colorPositive()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorPositive("50%") + " more [Resolve|Concept.Bravery]")
        mode = "pattern"
        en = "<::MSU.Text.colorPositive(50%)> more [Resolve|Concept.Bravery]"
        es = ""
    }
    // context: champion_racial.q.getTooltip.getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString().::MSU.Text.colorPositive()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorPositive("15%") + " more [Initiative|Concept.Initiative]")
        mode = "pattern"
        en = "<::MSU.Text.colorPositive(15%)> more [Initiative|Concept.Initiative]"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\racial\flesh_golem_racial.nut
    // en = "Flesh Golem"
    // en base_es
    // context: flesh_golem_racial.q.getTooltip.getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeMultWithText(this.m.InjuryThresholdMult) + " [Injury Threshold|Concept.InjuryThreshold]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeMultWithText(this.m.InjuryThresholdMult)> [Injury Threshold|Concept.InjuryThreshold]"
        es = ""
    }
    // context: flesh_golem_racial.q.getTooltip.getTooltip.ret.extend().text
    {
        // text = "Moving costs " + ::MSU.Text.colorizeValue(this.m.MovementAPCostModifier, {AddSign = true, InvertColor = true}) + ::Reforged.Mod.Tooltips.parseString(" [Action Points|Concept.ActionPoints] per tile")
        mode = "pattern"
        en = "Moving costs <::MSU.Text.colorizeValue(this.m.MovementAPCostModifier, {AddSign=true, InvertColor=true}) + ::Reforged.Mod.Tooltips.parseString( [Action Points|Concept.ActionPoints] per tile)>"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\racial\ghost_racial.nut
    // context: ghost_racial.q.getTooltip.getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("When being attacked, gain " + ::MSU.Text.colorPositive("+10") + " [Melee Defense|Concept.MeleeDefense] and [Ranged Defense|Concept.RangeDefense] for each tile between you and the attacker")
        mode = "pattern"
        en = "When being attacked, gain <::MSU.Text.colorPositive(+10)> [Melee Defense|Concept.MeleeDefense] and [Ranged Defense|Concept.RangeDefense] for each tile between you and the attacker"
        es = ""
    }
    // context: ghost_racial.q.getTooltip.getTooltip.ret.extend().text
    {
        en = "Immune to fire"
        es = ""
    }
    // context: ghost_racial.q.getTooltip.getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Immune to being [rooted|Concept.Rooted]"
        es = ""
    }
    // context: ghost_racial.q.getTooltip.getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Immune to being [$ $|Skill+stunned_effect]"
        es = ""
    }
    // context: ghost_racial.q.getTooltip.getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Not affected by [Morale|Concept.Morale]"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\racial\golem_racial.nut
    // context: golem_racial.q.create.create.m.Name
    {
        en = "Golem"
        es = "Gólem"
    }
    // context: golem_racial.q.getTooltip.getTooltip.ret.extend().text.::MSU.Text.colorNegative()
    {
        // text = ::MSU.Text.colorNegative("90%") + " less fire damage received"
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(90%)> less fire damage received"
        es = ""
    }
    // context: golem_racial.q.getTooltip.getTooltip.ret.extend().text
    {
        en = "Cannot receive hits to the head"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\racial\grand_diviner_racial.nut
    // context: grand_diviner_racial.q.getTooltip.getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("[$ $|Skill+censer_castigate_skill] and [$ $|Skill+censer_strike] cost " + ::MSU.Text.colorizeValue(this.m.APAdjust, {AddSign = true, InvertColor = true}) + " [Action Points|Concept.ActionPoints]")
        mode = "pattern"
        en = "[$ $|Skill+censer_castigate_skill] and [$ $|Skill+censer_strike] cost <::MSU.Text.colorizeValue(this.m.APAdjust, {AddSign=true, InvertColor=true})> [Action Points|Concept.ActionPoints]"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\racial\lindwurm_racial.nut
    // context: lindwurm_racial.q.getTooltip.getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Upon receiving a hit from an adjacent enemy that deals at least " + ::MSU.Text.colorPositive("11") + " damage to [Hitpoints|Concept.Hitpoints], apply [$ $|Skill+lindwurm_acid_effect] to them")
        mode = "pattern"
        en = "Upon receiving a hit from an adjacent enemy that deals at least <::MSU.Text.colorPositive(11)> damage to [Hitpoints|Concept.Hitpoints], apply [$ $|Skill+lindwurm_acid_effect] to them"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\racial\schrat_racial.nut
    // context: schrat_racial.q.getName.getName
    {
        // if (this.getContainer().getActor().isArmedWithShield()) return (this.skill.getName() + " (Shielded)");
        mode = "pattern"
        en = "<this.skill.getName()> (Shielded)"
        es = ""
    }
    // context: schrat_racial.q.getTooltip.getTooltip.ret.extend().text.::MSU.Text.colorNegative()
    {
        // text = ::MSU.Text.colorNegative("75%") + " less ranged piercing damage received"
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(75%)> less ranged piercing damage received"
        es = ""
    }
    // context: schrat_racial.q.getTooltip.getTooltip.ret.extend().text.::MSU.Text.colorPositive()
    {
        // text = ::MSU.Text.colorPositive("100%") + " more burning damage received"
        mode = "pattern"
        en = "<::MSU.Text.colorPositive(100%)> more burning damage received"
        es = ""
    }
    // context: schrat_racial.q.getTooltip.getTooltip.ret.push().text.::MSU.Text.colorNegative()
    {
        // text = ::MSU.Text.colorNegative("70%") + " reduced damage received while this character is shielded"
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(70%)> reduced damage received while this character is shielded"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\racial\serpent_racial.nut
    // context: serpent_racial.q.create.create.m.Description
    {
        en = "This character is a serpent"
        es = ""
    }
    // context: serpent_racial.q.getTooltip.getTooltip.ret.extend().text.::MSU.Text.colorNegative()
    {
        // text = ::MSU.Text.colorNegative("33%") + " less burning damage received"
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(33%)> less burning damage received"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\racial\skeleton_racial.nut
    // context: skeleton_racial.q.create.create.m.Name
    {
        en = "Skeleton"
        es = "Esqueleto"
    }
    // context: skeleton_racial.q.getTooltip.getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Cannot receive [temporary injuries|Concept.InjuryTemporary]"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\racial\spider_racial.nut
    // context: spider_racial.q.getTooltip.getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("[Resolve|Concept.Bravery] is increased by " + ::MSU.Text.colorPositive("+3") + " for every other ally on the battlefield of the same faction")
        mode = "pattern"
        en = "[Resolve|Concept.Bravery] is increased by <::MSU.Text.colorPositive(+3)> for every other ally on the battlefield of the same faction"
        es = ""
    }
    // context: spider_racial.q.getTooltip.getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("When attacking a [$ $|Skill+web_effect] target, the damage that ignores armor is increased by " + ::MSU.Text.colorPositive("100%"))
        mode = "pattern"
        en = "When attacking a [$ $|Skill+web_effect] target, the damage that ignores armor is increased by <::MSU.Text.colorPositive(100%)>"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\racial\unhold_racial.nut
    // context: unhold_racial.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("At the start of each [turn|Concept.Turn], this character heals by " + ::MSU.Text.colorPositive("15%") + " of Maximum [Hitpoints|Concept.Hitpoints]")
        mode = "pattern"
        en = "At the start of each [turn|Concept.Turn], this character heals by <::MSU.Text.colorPositive(15%)> of Maximum [Hitpoints|Concept.Hitpoints]"
        es = ""
    }
    // context: unhold_racial.q.getTooltip.getTooltip.roundsForInitiativeBonus
    {
        // local roundsForInitiativeBonus = ::Tactical.isActive() ? (::Tactical.State.isScenarioMode() ? 3 : 2) : "few";
        en = "few"
        es = ""
    }
    // context: unhold_racial.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("[Turn|Concept.Turn] order is determined with " + ::MSU.Text.colorPositive("+40") + " [Initiative|Concept.Initiative] during the first " + roundsForInitiativeBonus + " [rounds|Concept.Round]")
        mode = "pattern"
        en = "[Turn|Concept.Turn] order is determined with <::MSU.Text.colorPositive(+40)> [Initiative|Concept.Initiative] during the first <roundsForInitiativeBonus> [rounds|Concept.Round]"
        es = ""
    }
    // en = "Immune to being disarmed"
    // en base_es
    // context: unhold_racial.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Immune to being [$ $|Skill+rotation]"
        es = ""
    }
    // context: unhold_racial.q.onAdded.onAdded.m.Name
    {
        // this.m.Name = "Armored " + this.m.Name;
        mode = "pattern"
        en = "Armored <this.m.Name>"
        es = ""
    }
    // context: unhold_racial.q.onTurnStart.onTurnStart.::Tactical.EventLog.log()
    {
        // ::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(this.getContainer().getActor()) + " had some of his bleeding wounds close");
        mode = "pattern"
        en = "<::Const.UI.getColorizedEntityName(this.getContainer().getActor())> had some of his bleeding wounds close"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\racial\vampire_racial.nut
    // context: vampire_racial.q.getTooltip.getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Heal " + ::MSU.Text.colorPositive("100%") + " of [Hitpoint|Concept.Hitpoints] damage inflicted on enemies")
        mode = "pattern"
        en = "Heal <::MSU.Text.colorPositive(100%)> of [Hitpoint|Concept.Hitpoints] damage inflicted on enemies"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\skill.nut
    // context: skill.q.getHitFactors.getHitFactors.ret[index].text
    {
        // ret[index].text = ::MSU.Text.colorNegative((::Const.Combat.LevelDifferenceToHitMalus * (_targetTile.Level - this.m.Container.getActor().getTile().Level)) + "% ") + " Height Disadvantage";
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(::Const.Combat.LevelDifferenceToHitMalus*_targetTile.Level-this.m.Container.getActor().getTile().Level + % )> Height Disadvantage"
        es = ""
    }
    // context: skill.q.getHitFactors.getHitFactors.ret[index].text
    {
        // ret[index].text = ::MSU.Text.colorPositive(::Const.Combat.LevelDifferenceToHitBonus + "% ") + " Height Advantage";
        mode = "pattern"
        en = "<::MSU.Text.colorPositive(::Const.Combat.LevelDifferenceToHitBonus + % )> Height Advantage"
        es = ""
    }
    // context: skill.q.getHitFactors.getHitFactors.ret[index].text
    {
        // if (bonus > 0) ret[index].text = ::MSU.Text.colorPositive(bonus + "%") + " Surrounded";
        mode = "pattern"
        en = "<::MSU.Text.colorPositive(bonus + %)> Surrounded"
        es = ""
    }
    // context: skill.q.getHitFactors.getHitFactors.ret.push().text
    {
        // text = ::MSU.Text.colorPositive(bonus + "%") + " Ignores Shield"
        mode = "pattern"
        en = "<::MSU.Text.colorPositive(bonus + %)> Ignores Shield"
        es = ""
    }
    // context: skill.q.getHitFactors.getHitFactors.ret.push().text.format()
    {
        // text = format("No chance to hit head")
        en = "No chance to hit head"
        es = ""
    }
    // context: skill.q.getHitFactors.getHitFactors.ret.push().text.format()
    {
        // text = format("%s chance to hit head for %s damage", ::MSU.Text.colorizeValue(headshotChance, {AddPercent = true}), ::MSU.Text.colorizeMultWithText(headshotDamageMult))
        mode = "pattern"
        en = "<::MSU.Text.colorizeValue(headshotChance, {AddPercent=true})> chance to hit head for <::MSU.Text.colorizeMultWithText(headshotDamageMult)> damage"
        es = ""
    }
    // context: skill.q.contains()
    {
        en = "create"
        es = ""
    }
    // context: skill.q.getTooltip.getTooltip.ret.push().text.format()
    {
        // text = format("Hold %s when selecting to %s",
        //     ::Reforged.Mod.ModSettings.getSetting("ConfirmSkillUseKeybind").getValue(),
        //     ::Reforged.Mod.ModSettings.getSetting("ConfirmSkillUse").getValue() ? "use immediately" : "preview usage")
        mode = "pattern"
        en = "Hold <::Reforged.Mod.ModSettings.getSetting(ConfirmSkillUseKeybind).getValue()> when selecting to use immediately"
        es = ""
    }
    // context: skill.q.getTooltip.getTooltip.ret.push().text.format()
    {
        // text = format("Hold %s when selecting to %s",
        //     ::Reforged.Mod.ModSettings.getSetting("ConfirmSkillUseKeybind").getValue(),
        //     ::Reforged.Mod.ModSettings.getSetting("ConfirmSkillUse").getValue() ? "use immediately" : "preview usage")
        mode = "pattern"
        en = "Hold <::Reforged.Mod.ModSettings.getSetting(ConfirmSkillUseKeybind).getValue()> when selecting to preview usage"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\special\double_grip.nut
    // context: double_grip.q.create.create.m.Description
    {
        en = "With the second hand free, this character can adopt a more versatile fighting style or get a firm double grip on his weapon to inflict additional damage."
        es = ""
    }
    // context: double_grip.q.getBonusTooltip.getBonusTooltip.ret.push().text.::MSU.Text.colorPositive()
    {
        // text = ::MSU.Text.colorPositive("15%") + " more damage"
        mode = "pattern"
        en = "<::MSU.Text.colorPositive(15%)> more damage"
        es = ""
    }
    // context: double_grip.q.getBonusTooltip.getBonusTooltip.ret.push().text.::MSU.Text.colorPositive()
    {
        // text = ::MSU.Text.colorPositive("+15%") + " damage ignores armor"
        mode = "pattern"
        en = "<::MSU.Text.colorPositive(+15%)> damage ignores armor"
        es = ""
    }
    // context: double_grip.q.getBonusTooltip.getBonusTooltip.ret.push().text.::MSU.Text.colorPositive()
    {
        // text = ::MSU.Text.colorPositive("+20%") + " chance to hit the head"
        mode = "pattern"
        en = "<::MSU.Text.colorPositive(+20%)> chance to hit the head"
        es = ""
    }
    // context: double_grip.q.getBonusTooltip.getBonusTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Skills build up " + ::MSU.Text.colorPositive("25%") + " less [Fatigue|Concept.Fatigue]")
        mode = "pattern"
        en = "Skills build up <::MSU.Text.colorPositive(25%)> less [Fatigue|Concept.Fatigue]"
        es = ""
    }
    // context: double_grip.q.getBonusTooltip.getBonusTooltip.ret.push().text
    {
        // text = ::MSU.Text.colorizeMult(this.m.MeleeDamageMult_Dagger) + " more damage"
        mode = "pattern"
        en = "<::MSU.Text.colorizeMult(this.m.MeleeDamageMult_Dagger)> more damage"
        es = ""
    }
    // context: double_grip.q.getBonusTooltip.getBonusTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Gain " + ::MSU.Text.colorPositive("+10%") + " of your [Initiative|Concept.Initiative] as additional [Melee Defense|Concept.MeleeDefense] and [Ranged Defense|Concept.RangeDefense] against opponents who act after you in a [round|Concept.Round]")
        mode = "pattern"
        en = "Gain <::MSU.Text.colorPositive(+10%)> of your [Initiative|Concept.Initiative] as additional [Melee Defense|Concept.MeleeDefense] and [Ranged Defense|Concept.RangeDefense] against opponents who act after you in a [round|Concept.Round]"
        es = ""
    }
    // context: double_grip.q.getBonusTooltip.getBonusTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString().::MSU.Text.colorPositive()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorPositive("+1") + " [Reach|Concept.Reach]")
        mode = "pattern"
        en = "<::MSU.Text.colorPositive(+1)> [Reach|Concept.Reach]"
        es = ""
    }
    // context: double_grip.q.getBonusTooltip.getBonusTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Hits that deal at least " + ::MSU.Text.colorDamage(::Const.Combat.MinDamageToApplyBleeding) + " damage to [Hitpoints|Concept.Hitpoints] apply the [$ $|Skill+dazed_effect] effect")
        mode = "pattern"
        en = "Hits that deal at least <::MSU.Text.colorDamage(::Const.Combat.MinDamageToApplyBleeding)> damage to [Hitpoints|Concept.Hitpoints] apply the [$ $|Skill+dazed_effect] effect"
        es = ""
    }
    // context: double_grip.q.getName.getName.format()
    {
        // return format("%s (%s)", this.m.Name, "Southern Sword");
        mode = "pattern"
        en = "<this.m.Name> (Southern Sword)"
        es = ""
    }
    // context: double_grip.q.getName.getName.format()
    {
        // return format("%s (%s)", this.m.Name, "Fencing Sword");
        mode = "pattern"
        en = "<this.m.Name> (Fencing Sword)"
        es = ""
    }
    // context: double_grip.q.getName.getName.format()
    {
        // return format("%s (%s)", this.m.Name, ::Const.Items.getWeaponTypeName(this.m.CurrWeaponType));
        mode = "pattern"
        en = "<this.m.Name> (<::Const.Items.getWeaponTypeName(this.m.CurrWeaponType)>)"
        es = ""
    }
    // en = "<actor:str_tag> struck a blow that leaves <victim:str_tag> dazed"
    // en base_es
    // FILE: mod_reforged\hooks\skills\special\night_effect.nut
    // en = "Has <additionalhitchance:val_tag> chance to hit per tile of distance"
    // en base_es
    // FILE: mod_reforged\hooks\skills\traits\bleeder_trait.nut
    // context: bleeder_trait.q.create.create.m.Description
    {
        en = "This character is prone to bleeding and will do so more than most others."
        es = ""
    }
    // context: bleeder_trait.q.getTooltip.getTooltip.entry.text.::Reforged.Mod.Tooltips.parseString()
    {
        // entry.text = ::Reforged.Mod.Tooltips.parseString("The effects of [$ $|Skill+bleeding_effect] are " + ::MSU.Text.colorNegative("doubled"));
        mode = "pattern"
        en = "The effects of [$ $|Skill+bleeding_effect] are <::MSU.Text.colorNegative(doubled)>"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\traits\brute_trait.nut
    // context: brute_trait.q.getTooltip.getTooltip.entry.text
    {
        // entry.text = "Deal " + ::MSU.Text.colorPositive("15%") + " more Melee Damage on a hit to the head";
        mode = "pattern"
        en = "Deal <::MSU.Text.colorPositive(15%)> more Melee Damage on a hit to the head"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\traits\disloyal_trait.nut
    // context: disloyal_trait.q.getTooltip.getTooltip.ret.push().text.::MSU.Text.colorNegative()
    {
        // text = ::MSU.Text.colorNegative("100%") + " more chance to desert on low mood"
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(100%)> more chance to desert on low mood"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\traits\gluttonous_trait.nut
    // context: gluttonous_trait.q.getTooltip.getTooltip.ret.push().text
    {
        // text = "Consumes " + ::MSU.Text.colorNegative("+1") + " food daily"
        mode = "pattern"
        en = "Consumes <::MSU.Text.colorNegative(+1)> food daily"
        es = ""
    }
    // context: gluttonous_trait.q.getTooltip.getTooltip.ret.push().text
    {
        // text = "Lose " + ::MSU.Text.colorNegative("100%") + " more mood due to going hungry"
        mode = "pattern"
        en = "Lose <::MSU.Text.colorNegative(100%)> more mood due to going hungry"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\traits\greedy_trait.nut
    // context: greedy_trait.q.getTooltip.getTooltip.ret.push().text.::MSU.Text.colorNegative()
    {
        // text = ::MSU.Text.colorNegative("15%") + " more daily wage"
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(15%)> more daily wage"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\traits\impatient_trait.nut
    // context: impatient_trait.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeValue(this.m.InitiativeForTurnOrderAdditional, {AddSign = true}) + " [Initiative|Concept.Initiative] for [turn|Concept.Turn] order")
        mode = "pattern"
        en = "<::MSU.Text.colorizeValue(this.m.InitiativeForTurnOrderAdditional, {AddSign=true})> [Initiative|Concept.Initiative] for [turn|Concept.Turn] order"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\traits\loyal_trait.nut
    // context: loyal_trait.q.getTooltip.getTooltip.ret.push().text.::MSU.Text.colorPositive()
    {
        // text = ::MSU.Text.colorPositive("50%") + " less chance to desert on low mood"
        mode = "pattern"
        en = "<::MSU.Text.colorPositive(50%)> less chance to desert on low mood"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\traits\spartan_trait.nut
    // context: spartan_trait.q.getTooltip.getTooltip.ret.push().text
    {
        // text = "Consumes " + ::MSU.Text.colorPositive("-1") + " food daily"
        mode = "pattern"
        en = "Consumes <::MSU.Text.colorPositive(-1)> food daily"
        es = ""
    }
    // context: spartan_trait.q.getTooltip.getTooltip.ret.push().text
    {
        // text = "Lose " + ::MSU.Text.colorPositive("50%") + " less mood due to going hungry"
        mode = "pattern"
        en = "Lose <::MSU.Text.colorPositive(50%)> less mood due to going hungry"
        es = ""
    }
    // FILE: mod_reforged\hooks\skills\traits\tiny_trait.nut
    // context: tiny_trait.q.getTooltip.getTooltip.entry.text.::MSU.Text.colorNegative()
    {
        // entry.text = ::MSU.Text.colorNegative("10%") + " less melee damage";
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(10%)> less melee damage"
        es = ""
    }
    // context: tiny_trait.q.getTooltip.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorNegative("-1") + " [Reach|Concept.Reach]")
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(-1)> [Reach|Concept.Reach]"
        es = ""
    }
    // FILE: mod_reforged\hooks\states\tactical_state.nut
    // context: tactical_state.q.setPause.setPause.data.Header
    {
        en = "Paused"
        es = ""
    }
    // context: tactical_state.q.setPause.setPause.data.Subheader
    {
        // data.Subheader = "(Press " + ::Reforged.Mod.Keybinds.getKeybind("Tactical_PauseAI").getKeyCombinationsCapitalized() + " to unpause)";
        mode = "pattern"
        en = "(Press <::Reforged.Mod.Keybinds.getKeybind(Tactical_PauseAI).getKeyCombinationsCapitalized()> to unpause)"
        es = ""
    }
    // FILE: mod_reforged\hooks\ui\screens\tactical\modules\turn_sequence_bar\turn_sequence_bar.nut
    // context: turn_sequence_bar.q.RF_onWaitTurnAllButtonPressed.RF_onWaitTurnAllButtonPressed.::Tactical.State.showDialogPopup()
    {
        en = "Wait Round"
        es = ""
    }
    // context: turn_sequence_bar.q.RF_onWaitTurnAllButtonPressed.RF_onWaitTurnAllButtonPressed.::Tactical.State.showDialogPopup()
    {
        en = "Have all your characters use 'Wait' on this round?"
        es = ""
    }
    // FILE: mod_reforged\hooks\ui\screens\tooltip\tooltip_events.nut
    // en = "Experience"
    // en base_es
    // context: tooltip_events.q.general_queryUIElementTooltipData.general_queryUIElementTooltipData.text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Characters gain experience in battle and if a character has accumulated sufficient experience, he\'ll [level up|Concept.Level].\n\nExperience is gained upon an enemy\'s death, no matter what caused the death, as long as your company dealt some damage to that enemy, and is proportional to the fraction of the total damage dealt to that enemy by your company. Of this experience, " + (::Const.XP.XPForKillerPct * 100) + "% is shared proportionally between the brothers who did damage. The other " + (100 - ::Const.XP.XPForKillerPct * 100) + "% is shared equally among all members of the company.")
        mode = "pattern"
        en = "Characters gain experience in battle and if a character has accumulated sufficient experience, he'll [level up|Concept.Level].\n\nExperience is gained upon an enemy's death, no matter what caused the death, as long as your company dealt some damage to that enemy, and is proportional to the fraction of the total damage dealt to that enemy by your company. Of this experience, <::Const.XP.XPForKillerPct*100>% is shared proportionally between the brothers who did damage. The other <100-::Const.XP.XPForKillerPct*100>% is shared equally among all members of the company."
        es = ""
    }
    // context: tooltip_events.q.general_queryUIElementTooltipData.general_queryUIElementTooltipData.veteranPerksText
    {
        // local veteranPerksText = ::Reforged.Config.VeteranPerksLevelStep == 0 ? "no longer gain perk points" : format("gain perk points every %s", ::Reforged.Config.VeteranPerksLevelStep == 1 ? "level" : ::Reforged.Config.VeteranPerksLevelStep + " levels");
        en = "no longer gain perk points"
        es = ""
    }
    // context: tooltip_events.q.general_queryUIElementTooltipData.general_queryUIElementTooltipData.veteranPerksText
    {
        // local veteranPerksText = ::Reforged.Config.VeteranPerksLevelStep == 0 ? "no longer gain perk points" : format("gain perk points every %s", ::Reforged.Config.VeteranPerksLevelStep == 1 ? "level" : ::Reforged.Config.VeteranPerksLevelStep + " levels");
        en = "gain perk points every level"
        es = ""
    }
    // context: tooltip_events.q.general_queryUIElementTooltipData.general_queryUIElementTooltipData.veteranPerksText
    {
        // local veteranPerksText = ::Reforged.Config.VeteranPerksLevelStep == 0 ? "no longer gain perk points" : format("gain perk points every %s", ::Reforged.Config.VeteranPerksLevelStep == 1 ? "level" : ::Reforged.Config.VeteranPerksLevelStep + " levels");
        mode = "pattern"
        en = "gain perk points every <::Reforged.Config.VeteranPerksLevelStep> levels"
        es = ""
    }
    // en = "Level"
    // en base_es
    // context: tooltip_events.q.general_queryUIElementTooltipData.general_queryUIElementTooltipData.text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("A character\'s level measures [experience|Concept.Experience] in battle. Characters rise in levels as they gain experience and are able to increase their [attributes|Concept.CharacterAttribute] and gain [perks|Concept.Perk] that make them better at the mercenary profession.\n\nBeyond the " + ::Const.XP.MaxLevelWithPerkpoints + "th level, characters are veterans and " + veteranPerksText + ". They can still improve their attributes but the attribute gain per level is small.")
        mode = "pattern"
        en = "A character's level measures [experience|Concept.Experience] in battle. Characters rise in levels as they gain experience and are able to increase their [attributes|Concept.CharacterAttribute] and gain [perks|Concept.Perk] that make them better at the mercenary profession.\n\nBeyond the <::Const.XP.MaxLevelWithPerkpoints>th level, characters are veterans and <veteranPerksText>. They can still improve their attributes but the attribute gain per level is small."
        es = ""
    }
    // context: tooltip_events.q.general_queryUIElementTooltipData.general_queryUIElementTooltipData.entry.text.::String.replace()
    {
        en = "See also: Morale."
        es = ""
    }
    // context: tooltip_events.q.general_queryUIElementTooltipData.general_queryUIElementTooltipData.entry.text.::String.replace().::Reforged.Mod.Tooltips.parseString()
    {
        en = "See also: [Morale|Concept.Morale]."
        es = ""
    }
    // context: tooltip_events.q.general_queryUIElementTooltipData.general_queryUIElementTooltipData.::Reforged.Mod.Tooltips.parseString()
    {
        // entry.text += ::Reforged.Mod.Tooltips.parseString("\n\nEach point of [current|Concept.CurrentAttribute] defense above " + ::Const.Tactical.Settings.AttributeDefenseSoftCap + " counts as half a point.");
        mode = "pattern"
        en = "\n\nEach point of [current|Concept.CurrentAttribute] defense above <::Const.Tactical.Settings.AttributeDefenseSoftCap> counts as half a point."
        es = ""
    }
    // context: tooltip_events.q.RF_getHitchancesForMovementPreview.RF_getHitchancesForMovementPreview.attacks.::Tactical.Entities.getAdjacentActors(_entity.getTile()).filter(@(_,_a)!_a.isAlliedWith(_entity)&&_a.onMovementInZoneOfControl(_entity,false)).map().text
    {
        // text = ::MSU.Text.colorNegative(aoo.getHitchance(_entity) + "%") + " chance to hit with " + ::Reforged.Mod.Tooltips.parseString(::Reforged.NestedTooltips.getNestedSkillName(aoo, "entityId:" + _a.getID()))
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(aoo.getHitchance(_entity) + %)> chance to hit with <::Reforged.Mod.Tooltips.parseString(::Reforged.NestedTooltips.getNestedSkillName(aoo, entityId: + _a.getID()))>"
        es = ""
    }
    // context: tooltip_events.q.RF_getHitchancesForMovementPreview.RF_getHitchancesForMovementPreview.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Will be [attacked on movement|Concept.ZoneOfControl] by:"
        es = ""
    }
    // context: tooltip_events.q.RF_getHitchancesForMovementPreview.RF_getHitchancesForMovementPreview.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Evading these attacks builds " + ::MSU.Text.colorizeValue(fatigueToDodgeAOO, {InvertColor = true}) + " [Fatigue|Concept.Fatigue]")
        mode = "pattern"
        en = "Evading these attacks builds <::MSU.Text.colorizeValue(fatigueToDodgeAOO, {InvertColor=true})> [Fatigue|Concept.Fatigue]"
        es = ""
    }
    // context: tooltip_events.q.RF_getHitchancesAtDestination.RF_getHitchancesAtDestination.spearwallAttacks.::Tactical.Entities.getAdjacentActors(entity.getPreviewMovement().End).filter(@(_,_a)!_a.isAlliedWith(entity)&&_a.onMovementInZoneOfControl(entity,true)).map().text
    {
        // text = ::MSU.Text.colorNegative(aoo.getHitchance(entity) + "%") + " chance to hit with " + ::Reforged.Mod.Tooltips.parseString(::Reforged.NestedTooltips.getNestedSkillName(aoo, "entityId:" + _a.getID()))
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(aoo.getHitchance(entity) + %)> chance to hit with <::Reforged.Mod.Tooltips.parseString(::Reforged.NestedTooltips.getNestedSkillName(aoo, entityId: + _a.getID()))>"
        es = ""
    }
    // context: tooltip_events.q.RF_getHitchancesAtDestination.RF_getHitchancesAtDestination.ret.push().text.::MSU.Text.colorNegative()
    {
        // text = ::MSU.Text.colorNegative("Will be attacked on arrival by:"),
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(Will be attacked on arrival by:)>"
        es = ""
    }
    // context: tooltip_events.q.RF_getHitchancesAtDestination.RF_getHitchancesAtDestination.extraData
    {
        // local extraData = "entityId: " + entity.getID();
        mode = "pattern"
        en = "entityId: <entity.getID()>"
        es = ""
    }
    // context: tooltip_events.q.RF_getHitchancesAtDestination.RF_getHitchancesAtDestination.text.format()
    {
        // text = format("%s with %s", ::MSU.Text.colorPositive(a.getHitchance(enemy) + "%"), ::Reforged.NestedTooltips.getNestedSkillName(a, extraData));
        mode = "pattern"
        en = "<::MSU.Text.colorPositive(a.getHitchance(enemy) + %)> with <::Reforged.NestedTooltips.getNestedSkillName(a, extraData)>"
        es = ""
    }
    // context: tooltip_events.q.RF_getHitchancesAtDestination.RF_getHitchancesAtDestination.format()
    {
        // text += format("%s with %s", ::MSU.Text.colorNegative(hitChance + "%"), ::Reforged.NestedTooltips.getNestedSkillName(enemyAttack, "entityId: " + enemy.getID()));
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(hitChance + %)> with <::Reforged.NestedTooltips.getNestedSkillName(enemyAttack, entityId:  + enemy.getID())>"
        es = ""
    }
    // context: tooltip_events.q.RF_getHitchancesAtDestination.RF_getHitchancesAtDestination.ret.push().text.format()
    {
        // text = format("Chances %s and %s:", ::MSU.Text.colorPositive("to hit"), ::MSU.Text.colorNegative("to be hit"))
        mode = "pattern"
        en = "Chances <::MSU.Text.colorPositive(to hit)> and <::MSU.Text.colorNegative(to be hit)>:"
        es = ""
    }
    // context: tooltip_events.q.RF_getHitchancesAtDestination.RF_getHitchancesAtDestination.ret.push().text
    {
        // text = "Opponents with hitchance below " + ::MSU.Text.colorNegative(collapseThreshold + "%")
        mode = "pattern"
        en = "Opponents with hitchance below <::MSU.Text.colorNegative(collapseThreshold + %)>"
        es = ""
    }
    // context: tooltip_events.q.getBaseAttributesTooltip.getBaseAttributesTooltip.extra.text
    {
        // text = "Fatigue Recovery: " + ::MSU.Text.colorizeValue(c.getFatigueRecoveryRate(), {AddSign = true})
        mode = "pattern"
        en = "Fatigue Recovery: <::MSU.Text.colorizeValue(c.getFatigueRecoveryRate(), {AddSign=true})>"
        es = ""
    }
    // context: tooltip_events.q.getBaseAttributesTooltip.getBaseAttributesTooltip.extra.text
    {
        // text = "Item Weight: " + ::MSU.Text.colorNegative(::Math.abs(-1 * entity.getItems().getStaminaModifier()))
        mode = "pattern"
        en = "Item Weight: <::MSU.Text.colorNegative(::Math.abs(-1*entity.getItems().getStaminaModifier()))>"
        es = ""
    }
    // context: tooltip_events.q.getBaseAttributesTooltip.getBaseAttributesTooltip.extra.text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("[Ignore when attacking|Concept.ReachIgnoreOffensive]: ") + ::MSU.Text.colorizeValue(entity.getCurrentProperties().OffensiveReachIgnore)
        mode = "pattern"
        en = "<::Reforged.Mod.Tooltips.parseString([Ignore when attacking|Concept.ReachIgnoreOffensive]: ) + ::MSU.Text.colorizeValue(entity.getCurrentProperties().OffensiveReachIgnore)>"
        es = ""
    }
    // context: tooltip_events.q.getBaseAttributesTooltip.getBaseAttributesTooltip.extra.text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("[Ignore when defending|Concept.ReachIgnoreDefensive]: ") + ::MSU.Text.colorizeValue(entity.getCurrentProperties().DefensiveReachIgnore)
        mode = "pattern"
        en = "<::Reforged.Mod.Tooltips.parseString([Ignore when defending|Concept.ReachIgnoreDefensive]: ) + ::MSU.Text.colorizeValue(entity.getCurrentProperties().DefensiveReachIgnore)>"
        es = ""
    }
    // context: tooltip_events.q.getBaseAttributesTooltip.getBaseAttributesTooltip.ret.text
    {
        // text = "Base: " + ::MSU.Text.colorizeValue(baseValue, {AddSign = baseValue < 0})
        mode = "pattern"
        en = "Base: <::MSU.Text.colorizeValue(baseValue, {AddSign=baseValue<0})>"
        es = ""
    }
    // context: tooltip_events.q.getBaseAttributesTooltip.getBaseAttributesTooltip.ret.text
    {
        // text = "Modifier: " + ::MSU.Text.colorizeValue(currentValue - baseValue, {AddSign = true})
        mode = "pattern"
        en = "Modifier: <::MSU.Text.colorizeValue(currentValue-baseValue, {AddSign=true})>"
        es = ""
    }
    // FILE: mod_reforged\inherit_helper.nut
    // context: ::Reforged.InheritHelper.slingItemSkill.create.m.ID.::MSU.String.replace()
    {
        en = "throw"
        es = ""
    }
    // context: ::Reforged.InheritHelper.slingItemSkill.create.m.ID.::MSU.String.replace()
    {
        en = "sling"
        es = ""
    }
    // context: ::Reforged.InheritHelper.slingItemSkill.create.m.Name.::MSU.String.replace()
    {
        en = "Throw"
        es = ""
    }
    // context: ::Reforged.InheritHelper.slingItemSkill.create.m.Name.::MSU.String.replace()
    {
        en = "Sling"
        es = "Honda"
    }
    // context: ::Reforged.InheritHelper.slingItemSkill.getTooltip.ret.push().text
    {
        // text = "Has a range of " + ::MSU.Text.colorPositive(this.getMaxRange()) + " tiles on even ground, more if slinging downhill"
        mode = "pattern"
        en = "Has a range of <::MSU.Text.colorPositive(this.getMaxRange())> tiles on even ground, more if slinging downhill"
        es = ""
    }
    // context: ::Reforged.InheritHelper.slingItemSkill.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString().::MSU.Text.colorNegative()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorNegative("Can not be used because this character is [engaged in melee|Concept.ZoneOfControl]"))
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(Can not be used because this character is [engaged in melee|Concept.ZoneOfControl])>"
        es = ""
    }
    // FILE: mod_reforged\mod_conflicts.nut
    // context: ::Reforged.HooksMod.conflictWith()
    {
        en = "mod_betterFencing [Is already included and/or enhanced in Reforged]"
        es = ""
    }
    // context: ::Reforged.HooksMod.conflictWith()
    {
        en = "mod_items_recipes [A similar feature is included in Reforged]"
        es = ""
    }
    // context: ::Reforged.HooksMod.conflictWith()
    {
        en = "mod_tactical_hit_factors [A similar feature is included in Reforged]"
        es = ""
    }
    // context: ::Reforged.HooksMod.conflictWith()
    {
        en = "mod_tactical_tooltip [A similar feature is included in Reforged]"
        es = ""
    }
    // context: ::Reforged.HooksMod.conflictWith()
    {
        en = "tnf_newChampions [Breaks the implementation of champion enemies in Reforged]"
        es = ""
    }
    // context: ::Reforged.checkConflictWithFilename.checkConflictWithFilename.conflicts
    {
        en = "15 or 27 roster limit for all scenarios is incompatible with Reforged. It overwrites various vanilla files and has not been updated in many years. Use Origin Customizer by NgGH707 instead from https://www.nexusmods.com/battlebrothers/mods/445"
        es = ""
    }
    // context: ::Reforged.checkConflictWithFilename.checkConflictWithFilename.conflicts
    {
        en = "Better Combat Log is incompatible with Reforged as it overwrites functions in the actor class that break Reforged behavior. For a compatible mod that shows morale checks in the combat log use MoraleCheck Log by UnauthorizedShell from https://www.nexusmods.com/battlebrothers/mods/663"
        es = ""
    }
    // context: ::Reforged.checkConflictWithFilename.checkConflictWithFilename.conflicts
    {
        en = "Detailed Status Effects is incompatible with Reforged. Reforged has its own tactical tooltip which shows the detailed information via nested tooltips."
        es = ""
    }
    // context: ::Reforged.checkConflictWithFilename.checkConflictWithFilename.conflicts
    {
        en = "mod_numbers is incompatible with Reforged. Causes enemies to have wrong names. Use More Indirect Numeral Adjectives by UnauthorizedShell instead."
        es = ""
    }
    // context: ::Reforged.checkConflictWithFilename.checkConflictWithFilename.conflicts
    {
        en = "Show Enemy Stats is not compatible with Reforged. A similar feature is already included in Reforged."
        es = ""
    }
    // context: ::Reforged.checkConflictWithFilename.checkConflictWithFilename.conflicts
    {
        en = "Smart Recruiter is not compatible with Reforged. Use Clever Recruiter by Enduriel instead."
        es = ""
    }
    // context: ::Reforged.checkConflictWithFilename.checkConflictWithFilename.conflicts
    {
        en = "Uncapped Levels and Perk Points is incompatible with Reforged. In Reforged the maximum player level is uncapped."
        es = ""
    }
    // context: ::Reforged.checkConflictWithFilename.checkConflictWithFilename.conflicts
    {
        en = "tnf_tryout is incompatible with Reforged. Use Clever Recruiter by Enduriel instead."
        es = ""
    }
    // context: ::Reforged.checkConflictWithFilename.checkConflictWithFilename.::Hooks.errorAndQuit()
    {
        en = "You have extra Reforged core files in your data folder. Delete the extra ones and keep the latest version only."
        es = ""
    }
    // context: ::Reforged.checkConflictWithFilename.checkConflictWithFilename.::Hooks.errorAndQuit()
    {
        en = "You have extra Reforged assets files in your data folder. Delete the extra ones and keep the latest version only."
        es = ""
    }
    // FILE: mod_reforged\msu_systems\mod_settings.nut
    // en = "General"
    // en base_es
    // context: generalPage.addTitle()
    {
        en = "Misc"
        es = "Miscelánea"
    }
    // context: generalPage.addEnumSetting()
    {
        en = "One Ingredient Available"
        es = "Un ingrediente disponible"
    }
    // context: generalPage.addEnumSetting()
    {
        en = "Always"
        es = "Siempre"
    }
    // context: generalPage.addEnumSetting()
    {
        en = "All Ingredients Available"
        es = "Todos los ingredientes disponibles"
    }
    // context: generalPage.addEnumSetting()
    {
        en = "Vanilla"
        es = ""
    }
    // context: generalPage.addEnumSetting()
    {
        en = "Blueprints Visible When"
        es = ""
    }
    // context: generalPage.addEnumSetting()
    {
        en = "Crafting Recipes in the Taxidermist will be displayed when this condition is met.\nNote that individual Blueprints (like Snake Oil) may still have custom rules preventing them from being shown.\n\n'Vanilla' means that the visibility behavior is unchanged from how it works in the base game."
        es = ""
    }
    // context: generalPage.addBooleanSetting()
    {
        en = "Confirm Skill Use"
        es = ""
    }
    // context: generalPage.addBooleanSetting()
    {
        en = "If enabled, skills that are normally used immediately (e.g. Shieldwall, Rally) will instead require you to target your character. This allows you to preview Action Point and Fatigue costs and the predicted affordability of other skills. Hold the 'Confirm Skill Use' key (default Ctrl) to bypass this and use the skill immediately.\n\nIf disabled, these skills are used immediately as in vanilla, but the keybind can be used to preview them and require confirmation."
        es = ""
    }
    // context: generalPage.addTitle()
    {
        en = "Contracts"
        es = ""
    }
    // context: generalPage.addEnumSetting()
    {
        en = "Disabled"
        es = "Desactivado"
    }
    // en = "Overview"
    // en base_es
    // context: generalPage.addEnumSetting()
    {
        en = "Skip Contracts To"
        es = ""
    }
    // context: generalPage.addEnumSetting()
    {
        en = "Allows you to save some time by skipping to a certain screen when opening a contract in settlements.\n\nDisabled: Same behavior as vanilla, you have to click through all of the contract's screens.\n\nNegotiation: Skip the introduction screens and go straight to the negotiation.\n\nOverview: Skip to the final screen in the contract where you can accept or reject it. With this option, you will no longer be able to manually negotiate contracts."
        es = ""
    }
    // context: generalPage.addRangeSetting()
    {
        en = "Auto-Negotiate Attempts"
        es = ""
    }
    // context: generalPage.addRangeSetting()
    {
        en = "When clicking on contracts in settlements, auto-negotiate them this many times for more payment. This process will stop as soon as the employer rejects a negotiation attempt (i.e. did not increase his offer), or the negotiations fail."
        es = ""
    }
    // context: tooltipsPage.::Reforged.Mod.ModSettings.addPage()
    {
        en = "Tooltips"
        es = ""
    }
    // context: tooltipsPage.addTitle()
    {
        en = "Character Screen"
        es = ""
    }
    // context: tooltipsPage.addBooleanSetting()
    {
        en = "Show Attribute Projection"
        es = ""
    }
    // context: tooltipsPage.addBooleanSetting()
    {
        en = "If enabled, the character background tooltip will display projected attribute values, estimating how much each attribute could grow if all level-ups are invested into that attribute."
        es = ""
    }
    // context: tooltipsPage.addBooleanSetting()
    {
        en = "Show Base Attribute Ranges (Hiring)"
        es = ""
    }
    // context: tooltipsPage.addBooleanSetting()
    {
        en = "If enabled, the maximum and minimum Base Attribute Ranges for every background is displayed during Hiring, when hovering over the background icon."
        es = ""
    }
    // context: tooltipsPage.addEnumSetting()
    {
        en = "Only New Recruits"
        es = ""
    }
    // context: tooltipsPage.addEnumSetting()
    {
        en = "Never"
        es = ""
    }
    // context: tooltipsPage.addEnumSetting()
    {
        en = "Show Base Attribute Ranges (Regular)"
        es = ""
    }
    // context: tooltipsPage.addEnumSetting()
    {
        en = "When this condition is met, the minimum and maximum Base Attribute Ranges for backgrounds are displayed, when looking at their tooltips. 'Only New Recruits' stops displaying the info, once you have spent one level-up."
        es = ""
    }
    // context: tooltipsPage.addTitle()
    {
        en = "Characters in Combat"
        es = ""
    }
    // context: tooltipsPage.addEnumSetting()
    {
        en = "All"
        es = ""
    }
    // context: tooltipsPage.addEnumSetting()
    {
        en = "AI Only"
        es = ""
    }
    // context: tooltipsPage.addEnumSetting()
    {
        en = "Player Only"
        es = ""
    }
    // en = "None"
    // context: tooltipsPage.addEnumSetting()
    {
        en = "Show Values"
        es = ""
    }
    // context: tooltipsPage.addEnumSetting()
    {
        en = "Show Hitpoints, Armor etc. as values instead of immersive words."
        es = ""
    }
    // context: tooltipsPage.addEnumSetting()
    {
        en = "Show Attributes"
        es = ""
    }
    // context: tooltipsPage.addEnumSetting()
    {
        en = "Show attributes such as Melee Skill, Melee Defense etc. for entities in the Tactical Tooltip."
        es = ""
    }
    // context: tooltipsPage.addEnumSetting()
    {
        en = "Show Effects"
        es = ""
    }
    // context: tooltipsPage.addEnumSetting()
    {
        en = "Show status effects for entities in the Tactical Tooltip."
        es = ""
    }
    // context: tooltipsPage.addEnumSetting()
    {
        en = "Show Perks"
        es = "Mostrar ventajas"
    }
    // context: tooltipsPage.addEnumSetting()
    {
        en = "Show perks for entities in the Tactical Tooltip."
        es = ""
    }
    // context: tooltipsPage.addEnumSetting()
    {
        en = "Show Equipped Items"
        es = ""
    }
    // context: tooltipsPage.addEnumSetting()
    {
        en = "Show equipped items for entities in the Tactical Tooltip."
        es = ""
    }
    // context: tooltipsPage.addEnumSetting()
    {
        en = "Show Bag Items"
        es = ""
    }
    // context: tooltipsPage.addEnumSetting()
    {
        en = "Show items in bag for entities in the Tactical Tooltip."
        es = ""
    }
    // context: tooltipsPage.addEnumSetting()
    {
        en = "Show Active Skills"
        es = ""
    }
    // context: tooltipsPage.addEnumSetting()
    {
        en = "Show all the usable active skills for entities in the Tactical Tooltip."
        es = ""
    }
    // context: tooltipsPage.addRangeSetting()
    {
        en = "Collapse Effects When"
        es = ""
    }
    // context: tooltipsPage.addRangeSetting()
    {
        en = "While the number of effects is below this value all effects display their icon and use a separate line. Otherwise they combine into a single block of text in order to save space."
        es = ""
    }
    // context: tooltipsPage.addRangeSetting()
    {
        en = "Collapse Perks When"
        es = ""
    }
    // context: tooltipsPage.addRangeSetting()
    {
        en = "While the number of perks is below this value all perks display their icon and use a separate line. Otherwise they combine into a single block of text in order to save space."
        es = ""
    }
    // context: tooltipsPage.addRangeSetting()
    {
        en = "Collapse Actives When"
        es = ""
    }
    // context: tooltipsPage.addRangeSetting()
    {
        en = "While the number of active skills is below this value they display their icon and use a separate line. Otherwise they combine into a single block of text in order to save space."
        es = ""
    }
    // context: tooltipsPage.addBooleanSetting()
    {
        en = "Collapse as Text"
        es = ""
    }
    // context: tooltipsPage.addBooleanSetting()
    {
        en = "If enabled, then skills collapse using their names as text, otherwise they collapse using their icons."
        es = ""
    }
    // context: tooltipsPage.addBooleanSetting()
    {
        en = "Show Status Perk And Effect"
        es = ""
    }
    // context: tooltipsPage.addBooleanSetting()
    {
        en = "Some Perks are also Status Effects. Usually their Effect is hidden until some condition is fulfilled. When this setting is enabled, these perks show up in the Perks category even when they show up under Effects (e.g. when their effect is active). When disabled, when they appear under Effects, they will be hidden from the Perks category. This can help save space on the tooltip."
        es = ""
    }
    // context: tooltipsPage.addBooleanSetting()
    {
        en = "Show Header for empty categories"
        es = ""
    }
    // context: tooltipsPage.addTitle()
    {
        en = "Movement Preview"
        es = ""
    }
    // context: tooltipsPage.addEnumSetting()
    {
        en = "Show Predicted Hitchances"
        es = ""
    }
    // context: tooltipsPage.addEnumSetting()
    {
        en = "During movement preview, show predicted chance to hit and to be hit based on the hovered tile."
        es = ""
    }
    // context: tooltipsPage.addRangeSetting()
    {
        en = "Collapse Hitchance Threshold"
        es = ""
    }
    // context: tooltipsPage.addRangeSetting()
    {
        en = "During movement preview, opponents with predicted hitchance equal to this or less are collapsed into a single tooltip entry."
        es = ""
    }
    // en = "Debug"
    // en base_es
    // context: debugPage.::Reforged.Mod.ModSettings.addPage()
    {
        en = "Debug & Dev"
        es = ""
    }
    // context: debugPage.addBooleanSetting()
    {
        // debugPage.addBooleanSetting("Debug_onAnySkillExecutedFully", true, "onAnySkillExecutedFully", "Enable for debug logging of onAnySkillExecutedFully module").addBeforeChangeCallback(@( _newValue ) ::Reforged.Mod.Debug.setFlag(::Reforged.DebugFlag.onAnySkillExecutedFully, _newValue));
        mode = "pattern"
        en = "<debugPage.addBooleanSetting(Debug_onAnySkillExecutedFully, true, onAnySkillExecutedFully, Enable for debug logging of onAnySkillExecutedFully module).addBeforeChangeCallback>"
        es = ""
    }
    // context: debugPage.addBooleanSetting()
    {
        // debugPage.addBooleanSetting("Debug_AIAgentFixes", false, "AIAgentFixes", "Enable for debug logging of AIAgentFixes module").addBeforeChangeCallback(@( _newValue ) ::Reforged.Mod.Debug.setFlag(::Reforged.DebugFlag.AIAgentFixes, _newValue));
        mode = "pattern"
        en = "<debugPage.addBooleanSetting(Debug_AIAgentFixes, false, AIAgentFixes, Enable for debug logging of AIAgentFixes module).addBeforeChangeCallback>"
        es = ""
    }
    // context: debugPage.addTitle()
    {
        en = "Dev Options"
        es = ""
    }
    // context: debugPage.addBooleanSetting()
    {
        en = "Spawns Info"
        es = ""
    }
    // context: debugPage.addBooleanSetting()
    {
        en = "Enable display of various information about spawns on the world map such as party cost/strength, spawn day etc."
        es = ""
    }
    // context: ::Reforged.Mod.Keybinds.addSQKeybind()
    {
        en = "h"
        es = ""
    }
    // context: ::Reforged.Mod.Keybinds.addSQKeybind()
    {
        en = "Wait Turn with all Characters"
        es = ""
    }
    // context: ::Reforged.Mod.Keybinds.addSQKeybind()
    {
        en = "ctrl+space"
        es = ""
    }
    // context: ::Reforged.Mod.Keybinds.addSQKeybind()
    {
        en = "Pause Tactical Combat"
        es = ""
    }
    // context: ::Reforged.Mod.Keybinds.addSQKeybind()
    {
        en = "Used to toggle the confirmation requirement for skills that are normally used immediately (e.g. Shieldwall, Rally). It allows you to either preview the Action Point and Fatigue costs or bypass confirmation, depending on your 'Confirm Skill Use' setting."
        es = ""
    }
    // context: ::Reforged.Mod.Keybinds.addSQKeybind()
    {
        en = "ctrl+tab"
        es = ""
    }
    // context: ::Reforged.Mod.Keybinds.addSQKeybind()
    {
        en = "Toggle Reforged Dev Mode"
        es = ""
    }
    // context: ::Reforged.Mod.Keybinds.addSQKeybind()
    {
        en = "Used to toggle Dev mode for Reforged. This enables/disables the various Dev mode settings all at once."
        es = ""
    }
    // FILE: mod_reforged\msu_systems\nested_tooltips.nut
    // context: actor.q.getName.getName.::Reforged.Mod.Tooltips.parseString().format()
    {
        // return ::Reforged.NestedTooltips.isApplyingNestingForEvents() ? ::Reforged.Mod.Tooltips.parseString(format("[%s|EventActor+%i]", ::Reforged.Mod.Tooltips.removeAllFromString(__original()), this.getID())) : __original();
        mode = "pattern"
        en = "<::Reforged.Mod.Tooltips.parseString([::Reforged.Mod.Tooltips.removeAllFromString(__original())|EventActor+this.getID()])>"
        es = ""
    }
    // context: item.q.getName.getName.::Reforged.Mod.Tooltips.parseString().format()
    {
        // return ::Reforged.NestedTooltips.isApplyingNestingForEvents() ? ::Reforged.Mod.Tooltips.parseString(format("[%s|Obj+%s,contentType:ui-item]", ::Reforged.Mod.Tooltips.removeAllFromString(__original()), ::Reforged.Mod.Tooltips.parseObject(this))) : __original();
        mode = "pattern"
        en = "<::Reforged.Mod.Tooltips.parseString([::Reforged.Mod.Tooltips.removeAllFromString(__original())|Obj+::Reforged.Mod.Tooltips.parseObject(this),contentType:ui-item])>"
        es = ""
    }
    // context: skill.q.getName.getName.::Reforged.Mod.Tooltips.parseString().format()
    {
        // return ::Reforged.NestedTooltips.isApplyingNestingForEvents() ? ::Reforged.Mod.Tooltips.parseString(format("[%s|Skill+%s%s]", ::Reforged.Mod.Tooltips.removeAllFromString(__original()), this.ClassName, ::MSU.isNull(this.getContainer()) ? "" : ",entityId:" + this.getContainer().getActor().getID())) : __original();
        mode = "pattern"
        en = "<::Reforged.Mod.Tooltips.parseString([::Reforged.Mod.Tooltips.removeAllFromString(__original())|Skill+this.ClassName])>"
        es = ""
    }
    // context: skill.q.getName.getName.::Reforged.Mod.Tooltips.parseString().format()
    {
        // return ::Reforged.NestedTooltips.isApplyingNestingForEvents() ? ::Reforged.Mod.Tooltips.parseString(format("[%s|Skill+%s%s]", ::Reforged.Mod.Tooltips.removeAllFromString(__original()), this.ClassName, ::MSU.isNull(this.getContainer()) ? "" : ",entityId:" + this.getContainer().getActor().getID())) : __original();
        mode = "pattern"
        en = "<::Reforged.Mod.Tooltips.parseString([::Reforged.Mod.Tooltips.removeAllFromString(__original())|Skill+this.ClassName,entityId: + this.getContainer().getActor().getID()])>"
        es = ""
    }
    // context: skill.q.getIcon.getIcon.::Reforged.Mod.Tooltips.parseString().format()
    {
        // return ::Reforged.NestedTooltips.isApplyingNestingForEvents() ? ::Reforged.Mod.Tooltips.parseString(format("[Img/gfx/%s|Skill+%s%s]", ::Reforged.Mod.Tooltips.removeAllFromString(__original()), this.ClassName, ::MSU.isNull(this.getContainer()) ? "" : ",entityId:" + this.getContainer().getActor().getID())) : __original();
        mode = "pattern"
        en = "<::Reforged.Mod.Tooltips.parseString([Img/gfx/::Reforged.Mod.Tooltips.removeAllFromString(__original())|Skill+this.ClassName])>"
        es = ""
    }
    // context: skill.q.getIcon.getIcon.::Reforged.Mod.Tooltips.parseString().format()
    {
        // return ::Reforged.NestedTooltips.isApplyingNestingForEvents() ? ::Reforged.Mod.Tooltips.parseString(format("[Img/gfx/%s|Skill+%s%s]", ::Reforged.Mod.Tooltips.removeAllFromString(__original()), this.ClassName, ::MSU.isNull(this.getContainer()) ? "" : ",entityId:" + this.getContainer().getActor().getID())) : __original();
        mode = "pattern"
        en = "<::Reforged.Mod.Tooltips.parseString([Img/gfx/::Reforged.Mod.Tooltips.removeAllFromString(__original())|Skill+this.ClassName,entityId: + this.getContainer().getActor().getID()])>"
        es = ""
    }
    // context: faction.q.getName.getName.::Reforged.Mod.Tooltips.parseString().format()
    {
        // return ::Reforged.NestedTooltips.isApplyingNestingForEvents() ? ::Reforged.Mod.Tooltips.parseString(format("[%s|Faction+%i]", ::Reforged.Mod.Tooltips.removeAllFromString(__original()), this.getID())) : __original();
        mode = "pattern"
        en = "<::Reforged.Mod.Tooltips.parseString([::Reforged.Mod.Tooltips.removeAllFromString(__original())|Faction+this.getID()])>"
        es = ""
    }
    // context: world_entity.q.getName.getName.::Reforged.Mod.Tooltips.parseString().format()
    {
        // return ::Reforged.NestedTooltips.isApplyingNestingForEvents() ? ::Reforged.Mod.Tooltips.parseString(format("[%s|WorldEntity+%i]", ::Reforged.Mod.Tooltips.removeAllFromString(__original()), this.getID())) : __original();
        mode = "pattern"
        en = "<::Reforged.Mod.Tooltips.parseString([::Reforged.Mod.Tooltips.removeAllFromString(__original())|WorldEntity+this.getID()])>"
        es = ""
    }
    // context: ::Reforged.NestedTooltips.getNestedPerkName.format()
    {
        // return format("[%s|Perk+%s%s]", perkDef != null ? perkDef.Name : _obj.m.Name, _obj.ClassName, _extraData == null ? "" : "," + _extraData);
        mode = "pattern"
        en = "[<perkDef.Name>|Perk+<_obj.ClassName>]"
        es = ""
    }
    // context: ::Reforged.NestedTooltips.getNestedPerkName.format()
    {
        // return format("[%s|Perk+%s%s]", perkDef != null ? perkDef.Name : _obj.m.Name, _obj.ClassName, _extraData == null ? "" : "," + _extraData);
        mode = "pattern"
        en = "[<perkDef.Name>|Perk+<_obj.ClassName>,<_extraData>]"
        es = ""
    }
    // context: ::Reforged.NestedTooltips.getNestedPerkName.format()
    {
        // return format("[%s|Perk+%s%s]", perkDef != null ? perkDef.Name : _obj.m.Name, _obj.ClassName, _extraData == null ? "" : "," + _extraData);
        mode = "pattern"
        en = "[<_obj.m.Name>|Perk+<_obj.ClassName>]"
        es = ""
    }
    // context: ::Reforged.NestedTooltips.getNestedPerkName.format()
    {
        // return format("[%s|Perk+%s%s]", perkDef != null ? perkDef.Name : _obj.m.Name, _obj.ClassName, _extraData == null ? "" : "," + _extraData);
        mode = "pattern"
        en = "[<_obj.m.Name>|Perk+<_obj.ClassName>,<_extraData>]"
        es = ""
    }
    // context: ::Reforged.NestedTooltips.getNestedSkillName.format()
    {
        // return format("[%s|Skill+%s%s]", _getName ? _obj.getName() : _obj.m.Name, _obj.ClassName, _extraData == null ? "" : "," + _extraData);
        mode = "pattern"
        en = "[<_obj.getName()>|Skill+<_obj.ClassName>]"
        es = ""
    }
    // context: ::Reforged.NestedTooltips.getNestedSkillName.format()
    {
        // return format("[%s|Skill+%s%s]", _getName ? _obj.getName() : _obj.m.Name, _obj.ClassName, _extraData == null ? "" : "," + _extraData);
        mode = "pattern"
        en = "[<_obj.getName()>|Skill+<_obj.ClassName>,<_extraData>]"
        es = ""
    }
    // context: ::Reforged.NestedTooltips.getNestedSkillName.format()
    {
        // return format("[%s|Skill+%s%s]", _getName ? _obj.getName() : _obj.m.Name, _obj.ClassName, _extraData == null ? "" : "," + _extraData);
        mode = "pattern"
        en = "[<_obj.m.Name>|Skill+<_obj.ClassName>]"
        es = ""
    }
    // context: ::Reforged.NestedTooltips.getNestedSkillName.format()
    {
        // return format("[%s|Skill+%s%s]", _getName ? _obj.getName() : _obj.m.Name, _obj.ClassName, _extraData == null ? "" : "," + _extraData);
        mode = "pattern"
        en = "[<_obj.m.Name>|Skill+<_obj.ClassName>,<_extraData>]"
        es = ""
    }
    // context: ::Reforged.NestedTooltips.getNestedItemName.format()
    {
        // return format("[%s|Item+%s%s]", _obj.getName(), _obj.ClassName, _extraData == null ? "" : "," + _extraData);
        mode = "pattern"
        en = "[<_obj.getName()>|Item+<_obj.ClassName>]"
        es = ""
    }
    // context: ::Reforged.NestedTooltips.getNestedItemName.format()
    {
        // return format("[%s|Item+%s%s]", _obj.getName(), _obj.ClassName, _extraData == null ? "" : "," + _extraData);
        mode = "pattern"
        en = "[<_obj.getName()>|Item+<_obj.ClassName>,<_extraData>]"
        es = ""
    }
    // context: ::Reforged.NestedTooltips.getNestedEntityName.format()
    {
        // return format("[%s|Entity+%i%s]", _obj.getName(), _obj.getID(), _extraData == null ? "" : "," + _extraData);
        mode = "pattern"
        en = "[<_obj.getName()>|Entity+<_obj.getID()>]"
        es = ""
    }
    // context: ::Reforged.NestedTooltips.getNestedEntityName.format()
    {
        // return format("[%s|Entity+%i%s]", _obj.getName(), _obj.getID(), _extraData == null ? "" : "," + _extraData);
        mode = "pattern"
        en = "[<_obj.getName()>|Entity+<_obj.getID()>,<_extraData>]"
        es = ""
    }
    // context: ::Reforged.NestedTooltips.getNestedWorldEntityName.format()
    {
        // return format("[%s|WorldEntity+%i%s]", _obj.getName(), _obj.getID(), _extraData == null ? "" : "," + _extraData);
        mode = "pattern"
        en = "[<_obj.getName()>|WorldEntity+<_obj.getID()>]"
        es = ""
    }
    // context: ::Reforged.NestedTooltips.getNestedWorldEntityName.format()
    {
        // return format("[%s|WorldEntity+%i%s]", _obj.getName(), _obj.getID(), _extraData == null ? "" : "," + _extraData);
        mode = "pattern"
        en = "[<_obj.getName()>|WorldEntity+<_obj.getID()>,<_extraData>]"
        es = ""
    }
    // context: ::Reforged.NestedTooltips.getNestedFactionName.format()
    {
        // return format("[%s|Faction+%i%s]", _obj.getName(), _obj.getID(), _extraData == null ? "" : "," + _extraData);
        mode = "pattern"
        en = "[<_obj.getName()>|Faction+<_obj.getID()>]"
        es = ""
    }
    // context: ::Reforged.NestedTooltips.getNestedFactionName.format()
    {
        // return format("[%s|Faction+%i%s]", _obj.getName(), _obj.getID(), _extraData == null ? "" : "," + _extraData);
        mode = "pattern"
        en = "[<_obj.getName()>|Faction+<_obj.getID()>,<_extraData>]"
        es = ""
    }
    // context: ::Reforged.NestedTooltips.getNestedObjectName.format()
    {
        // return format("[%s|Obj+%s%s]", _obj.getName(), ::Reforged.Mod.Tooltips.parseObject(_obj), _extraData == null ? "" : "," + _extraData);
        mode = "pattern"
        en = "[<_obj.getName()>|Obj+<::Reforged.Mod.Tooltips.parseObject(_obj)>]"
        es = ""
    }
    // context: ::Reforged.NestedTooltips.getNestedObjectName.format()
    {
        // return format("[%s|Obj+%s%s]", _obj.getName(), ::Reforged.Mod.Tooltips.parseObject(_obj), _extraData == null ? "" : "," + _extraData);
        mode = "pattern"
        en = "[<_obj.getName()>|Obj+<::Reforged.Mod.Tooltips.parseObject(_obj)>,<_extraData>]"
        es = ""
    }
    // context: ::Reforged.NestedTooltips.::Reforged.QueueBucket.FirstWorldInit.push().::MSU.Table.merge().Disabled.::MSU.Class.BasicTooltip().::Reforged.Mod.Tooltips.parseString()
    {
        en = "A disabled character is unable to act and will skip their [turn|Concept.Turn].\n\nExamples of [effects|Concept.StatusEffect] which can cause a character to become disabled include [$ $|Skill+stunned_effect] and [$ $|Skill+sleeping_effect]."
        es = ""
    }
    // context: ::Reforged.NestedTooltips.::Reforged.QueueBucket.FirstWorldInit.push().::MSU.Table.merge().Rooted.::MSU.Class.BasicTooltip()
    {
        en = "Rooted"
        es = "Inmovilizado"
    }
    // context: ::Reforged.NestedTooltips.::Reforged.QueueBucket.FirstWorldInit.push().::MSU.Table.merge().Rooted.::MSU.Class.BasicTooltip().::Reforged.Mod.Tooltips.parseString()
    {
        en = "A rooted character is stuck in place - unable to move or be moved from their position.\n\nExamples of [effects|Concept.StatusEffect] which can cause a character to become rooted include [$ $|Skill+net_effect] and [$ $|Skill+web_effect]."
        es = ""
    }
    // en = "Wait"
    // context: ::Reforged.NestedTooltips.::Reforged.QueueBucket.FirstWorldInit.push().::MSU.Table.merge().Wait.::MSU.Class.BasicTooltip().::Reforged.Mod.Tooltips.parseString().format()
    {
        // Wait = ::MSU.Class.BasicTooltip("Wait", ::Reforged.Mod.Tooltips.parseString(format("If you are not the last character in the [turn order|Concept.Turn] in a [round|Concept.Round], you may use the Wait action. This moves you to the end of the current [turn order|Concept.Turn], allowing you to act again before the end of the [round|Concept.Round].\n\nYou can only use Wait once per [turn|Concept.Turn].%s", ::Const.CharacterProperties.InitiativeAfterWaitMult == 1.0 ? "" : "\n\nUsing Wait causes your [turn order|Concept.Turn] in the next [round|Concept.Round] to be calculated with " + ::MSU.Text.colorizeMult(::Const.CharacterProperties.InitiativeAfterWaitMult) + " " + (::Const.CharacterProperties.InitiativeAfterWaitMult > 1.0 ? "more" : "less") + " [Initiative|Concept.Initiative]."))),
        en = "If you are not the last character in the [turn order|Concept.Turn] in a [round|Concept.Round], you may use the Wait action. This moves you to the end of the current [turn order|Concept.Turn], allowing you to act again before the end of the [round|Concept.Round].\n\nYou can only use Wait once per [turn|Concept.Turn]."
        es = ""
    }
    // context: ::Reforged.NestedTooltips.::Reforged.QueueBucket.FirstWorldInit.push().::MSU.Table.merge().Wait.::MSU.Class.BasicTooltip().::Reforged.Mod.Tooltips.parseString().format()
    {
        // Wait = ::MSU.Class.BasicTooltip("Wait", ::Reforged.Mod.Tooltips.parseString(format("If you are not the last character in the [turn order|Concept.Turn] in a [round|Concept.Round], you may use the Wait action. This moves you to the end of the current [turn order|Concept.Turn], allowing you to act again before the end of the [round|Concept.Round].\n\nYou can only use Wait once per [turn|Concept.Turn].%s", ::Const.CharacterProperties.InitiativeAfterWaitMult == 1.0 ? "" : "\n\nUsing Wait causes your [turn order|Concept.Turn] in the next [round|Concept.Round] to be calculated with " + ::MSU.Text.colorizeMult(::Const.CharacterProperties.InitiativeAfterWaitMult) + " " + (::Const.CharacterProperties.InitiativeAfterWaitMult > 1.0 ? "more" : "less") + " [Initiative|Concept.Initiative]."))),
        mode = "pattern"
        en = "If you are not the last character in the [turn order|Concept.Turn] in a [round|Concept.Round], you may use the Wait action. This moves you to the end of the current [turn order|Concept.Turn], allowing you to act again before the end of the [round|Concept.Round].\n\nYou can only use Wait once per [turn|Concept.Turn].\n\nUsing Wait causes your [turn order|Concept.Turn] in the next [round|Concept.Round] to be calculated with <::MSU.Text.colorizeMult(::Const.CharacterProperties.InitiativeAfterWaitMult)> more [Initiative|Concept.Initiative]."
        es = ""
    }
    // context: ::Reforged.NestedTooltips.::Reforged.QueueBucket.FirstWorldInit.push().::MSU.Table.merge().Wait.::MSU.Class.BasicTooltip().::Reforged.Mod.Tooltips.parseString().format()
    {
        // Wait = ::MSU.Class.BasicTooltip("Wait", ::Reforged.Mod.Tooltips.parseString(format("If you are not the last character in the [turn order|Concept.Turn] in a [round|Concept.Round], you may use the Wait action. This moves you to the end of the current [turn order|Concept.Turn], allowing you to act again before the end of the [round|Concept.Round].\n\nYou can only use Wait once per [turn|Concept.Turn].%s", ::Const.CharacterProperties.InitiativeAfterWaitMult == 1.0 ? "" : "\n\nUsing Wait causes your [turn order|Concept.Turn] in the next [round|Concept.Round] to be calculated with " + ::MSU.Text.colorizeMult(::Const.CharacterProperties.InitiativeAfterWaitMult) + " " + (::Const.CharacterProperties.InitiativeAfterWaitMult > 1.0 ? "more" : "less") + " [Initiative|Concept.Initiative]."))),
        mode = "pattern"
        en = "If you are not the last character in the [turn order|Concept.Turn] in a [round|Concept.Round], you may use the Wait action. This moves you to the end of the current [turn order|Concept.Turn], allowing you to act again before the end of the [round|Concept.Round].\n\nYou can only use Wait once per [turn|Concept.Turn].\n\nUsing Wait causes your [turn order|Concept.Turn] in the next [round|Concept.Round] to be calculated with <::MSU.Text.colorizeMult(::Const.CharacterProperties.InitiativeAfterWaitMult)> less [Initiative|Concept.Initiative]."
        es = ""
    }
    // context: ::Reforged.NestedTooltips.::Reforged.QueueBucket.FirstWorldInit.push().::MSU.Table.merge().Perk.::MSU.Class.BasicTooltip()
    {
        en = "Perk"
        es = "Ventaja"
    }
    // context: ::Reforged.NestedTooltips.::Reforged.QueueBucket.FirstWorldInit.push().::MSU.Table.merge().Perk.::MSU.Class.BasicTooltip().::Reforged.Mod.Tooltips.parseString()
    {
        en = "As characters gain levels, they unlock perk points which can be spent to unlock powerful perks. Perks grant a character permanent bonuses or unlock new skills for use. The character's current [perk tier|Concept.PerkTier] increases by 1 each time a perk point is spent."
        es = ""
    }
    // context: ::Reforged.NestedTooltips.::Reforged.QueueBucket.FirstWorldInit.push().::MSU.Table.merge().StatusEffect.::MSU.Class.BasicTooltip()
    {
        en = "Status Effect"
        es = "Efecto de estado"
    }
    // context: ::Reforged.NestedTooltips.::Reforged.QueueBucket.FirstWorldInit.push().::MSU.Table.merge().StatusEffect.::MSU.Class.BasicTooltip().::Reforged.Mod.Tooltips.parseString()
    {
        en = "Status effects are positive or negative effects on a character, which are mostly temporary. A status effect can have various effects ranging from increasing/decreasing [attributes|Concept.CharacterAttribute] to unlocking new abilities."
        es = ""
    }
    // context: ::Reforged.NestedTooltips.::Reforged.QueueBucket.FirstWorldInit.push().::MSU.Table.merge().Injury.::MSU.Class.BasicTooltip()
    {
        en = "Injury"
        es = "Lesión"
    }
    // context: ::Reforged.NestedTooltips.::Reforged.QueueBucket.FirstWorldInit.push().::MSU.Table.merge().Injury.::MSU.Class.BasicTooltip().::Reforged.Mod.Tooltips.parseString()
    {
        en = "If sufficient damage is dealt to [Hitpoints|Concept.Hitpoints] during combat, characters can sustain an injury. Injuries are [status effects|Concept.StatusEffect] that confer various maluses.\n\nInjuries sustained during combat are [temporary|Concept.InjuryTemporary], and will heal over time. Such injuries can be treated at a Temple for faster healing.\n\nIf a character is killed during combat, they have a chance to be struck down instead of being killed and survive the battle with a [permanent injury|Concept.InjuryPermanent]"
        es = ""
    }
    // context: ::Reforged.NestedTooltips.::Reforged.QueueBucket.FirstWorldInit.push().::MSU.Table.merge().InjuryTemporary.::MSU.Class.BasicTooltip()
    {
        en = "Temporary Injury"
        es = "Lesión temporal"
    }
    // context: ::Reforged.NestedTooltips.::Reforged.QueueBucket.FirstWorldInit.push().::MSU.Table.merge().InjuryTemporary.::MSU.Class.BasicTooltip().::Reforged.Mod.Tooltips.parseString()
    {
        en = "Temporary injuries are received during combat when the damage to [Hitpoints|Concept.Hitpoints] received by a character exceeds the injury threshold. These injuries heal over time, but can be treated at a Temple for faster healing."
        es = ""
    }
    // context: ::Reforged.NestedTooltips.::Reforged.QueueBucket.FirstWorldInit.push().::MSU.Table.merge().InjuryPermanent.::MSU.Class.BasicTooltip()
    {
        en = "Permanent Injury"
        es = "Lesión permanente"
    }
    // context: ::Reforged.NestedTooltips.::Reforged.QueueBucket.FirstWorldInit.push().::MSU.Table.merge().InjuryPermanent.::MSU.Class.BasicTooltip().::Reforged.Mod.Tooltips.parseString()
    {
        en = "Permanent injuries are received when a character is 'struck down' during combat instead of being killed. These injuries, and the maluses they incur, are forever."
        es = ""
    }
    // context: ::Reforged.NestedTooltips.::Reforged.QueueBucket.FirstWorldInit.push().::MSU.Table.merge().InjuryThreshold.::MSU.Class.BasicTooltip()
    {
        en = "Injury Threshold"
        es = "Umbral de lesiones"
    }
    // context: ::Reforged.NestedTooltips.::Reforged.QueueBucket.FirstWorldInit.push().::MSU.Table.merge().InjuryThreshold.::MSU.Class.BasicTooltip().::Reforged.Mod.Tooltips.parseString()
    {
        // InjuryThreshold = ::MSU.Class.BasicTooltip("Injury Threshold", ::Reforged.Mod.Tooltips.parseString("If the damage received to [Hitpoints|Concept.Hitpoints] is at least " + ::MSU.Text.colorNegative(::Const.Combat.InjuryMinDamage) + " and is greater than a certain percentage of the maximum [Hitpoints|Concept.Hitpoints], the character receives an [injury|Concept.InjuryTemporary]. This percentage can be modified by certain [perks|Concept.Perk] or traits of both the attacker and the target.\n\nCertain [injuries|Concept.InjuryTemporary] require this percentage to be at least a certain value before they can be inflicted, with heavier [injuries|Concept.InjuryTemporary] requiring a higher percentage.\n\nFor example the threshold for [$ $|Skill+cut_arm_injury] is " + ::MSU.Text.colorNegative(getThresholdForInjury("injury/cut_arm_injury") + "%") + " and that of [$ $|Skill+split_hand_injury] is " + ::MSU.Text.colorNegative(getThresholdForInjury("injury/split_hand_injury") + "%") + ".")),
        mode = "pattern"
        en = "If the damage received to [Hitpoints|Concept.Hitpoints] is at least <::MSU.Text.colorNegative(::Const.Combat.InjuryMinDamage)> and is greater than a certain percentage of the maximum [Hitpoints|Concept.Hitpoints], the character receives an [injury|Concept.InjuryTemporary]. This percentage can be modified by certain [perks|Concept.Perk] or traits of both the attacker and the target.\n\nCertain [injuries|Concept.InjuryTemporary] require this percentage to be at least a certain value before they can be inflicted, with heavier [injuries|Concept.InjuryTemporary] requiring a higher percentage.\n\nFor example the threshold for [$ $|Skill+cut_arm_injury] is <::MSU.Text.colorNegative(getThresholdForInjury(injury/cut_arm_injury) + %)> and that of [$ $|Skill+split_hand_injury] is <::MSU.Text.colorNegative(getThresholdForInjury(injury/split_hand_injury) + %)>."
        es = ""
    }
    // context: ::Reforged.NestedTooltips.::Reforged.QueueBucket.FirstWorldInit.push().::MSU.Table.merge().Reach.::MSU.Class.CustomTooltip().ret.text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Reach is a depiction of how far a character\'s attacks can reach, making melee combat easier against targets with shorter reach.\n\n[Melee skill|Concept.MeleeSkill] is increased when attacking opponents with shorter reach, and reduced against opponents with longer reach. Reach has diminishing returns, starting at " + ::Reforged.Reach.BonusPerReach + " and dropping by 1 to a minimum of 1. It only applies when attacking a target adjacent to you or up to 2 tiles away with nothing between you and the target.\n\nAfter a successful hit, the target\'s [Reach Advantage|Concept.ReachAdvantage] is lost until the attacker waits or ends their turn.\n\nShields can negate some or all of the target\'s [Reach Advantage|Concept.ReachAdvantage]. Characters who are rooted have their Reach halved. Those without a melee attack have no Reach.")
        mode = "pattern"
        en = "Reach is a depiction of how far a character's attacks can reach, making melee combat easier against targets with shorter reach.\n\n[Melee skill|Concept.MeleeSkill] is increased when attacking opponents with shorter reach, and reduced against opponents with longer reach. Reach has diminishing returns, starting at <::Reforged.Reach.BonusPerReach> and dropping by 1 to a minimum of 1. It only applies when attacking a target adjacent to you or up to 2 tiles away with nothing between you and the target.\n\nAfter a successful hit, the target's [Reach Advantage|Concept.ReachAdvantage] is lost until the attacker waits or ends their turn.\n\nShields can negate some or all of the target's [Reach Advantage|Concept.ReachAdvantage]. Characters who are rooted have their Reach halved. Those without a melee attack have no Reach."
        es = ""
    }
    // context: ::Reforged.NestedTooltips.::Reforged.QueueBucket.FirstWorldInit.push().::MSU.Table.merge().ReachIgnoreOffensive.::MSU.Class.BasicTooltip()
    {
        en = "Offensive Reach Ignore"
        es = "Ignorar envergadura en ataque"
    }
    // context: ::Reforged.NestedTooltips.::Reforged.QueueBucket.FirstWorldInit.push().::MSU.Table.merge().ReachIgnoreOffensive.::MSU.Class.BasicTooltip().::Reforged.Mod.Tooltips.parseString()
    {
        en = "This represents the amount of [Reach Disadvantage|Concept.ReachDisadvantage] that a character can ignore when attacking a target with higher [Reach|Concept.Reach]."
        es = ""
    }
    // context: ::Reforged.NestedTooltips.::Reforged.QueueBucket.FirstWorldInit.push().::MSU.Table.merge().ReachIgnoreDefensive.::MSU.Class.BasicTooltip()
    {
        en = "Defensive Reach Ignore"
        es = "Ignorar envergadura en defensa"
    }
    // context: ::Reforged.NestedTooltips.::Reforged.QueueBucket.FirstWorldInit.push().::MSU.Table.merge().ReachIgnoreDefensive.::MSU.Class.BasicTooltip().::Reforged.Mod.Tooltips.parseString()
    {
        en = "This represents the amount of [Reach Disadvantage|Concept.ReachDisadvantage] that a character can ignore when defending against an attacker who has higher [Reach|Concept.Reach]."
        es = ""
    }
    // en = "Reach Advantage"
    // en base_es
    // context: ::Reforged.NestedTooltips.::Reforged.QueueBucket.FirstWorldInit.push().::MSU.Table.merge().ReachAdvantage.::MSU.Class.BasicTooltip().::Reforged.Mod.Tooltips.parseString()
    {
        en = "A character is considered to have Reach Advantage when their [Reach|Concept.Reach] is greater than that of the other character during an attack. The Reach Advantage in this case refers to the difference in the two characters' [Reach|Concept.Reach] values.\n\nIf a character has a shield equipped, the shield can help negate the Reach Advantage of an attacker, and with the [$ $|Perk+perk_duelist] perk, can also help negate that of a target."
        es = ""
    }
    // context: ::Reforged.NestedTooltips.::Reforged.QueueBucket.FirstWorldInit.push().::MSU.Table.merge().ReachDisadvantage.::MSU.Class.BasicTooltip()
    {
        en = "Reach Disadvantage"
        es = "Inferioridad de envergadura"
    }
    // context: ::Reforged.NestedTooltips.::Reforged.QueueBucket.FirstWorldInit.push().::MSU.Table.merge().ReachDisadvantage.::MSU.Class.BasicTooltip().::Reforged.Mod.Tooltips.parseString()
    {
        en = "A character is considered to have Reach Disadvantage when their [Reach|Concept.Reach] is lower than that of the other character during an attack. The Reach Disadvantage in this case refers to the difference in the two characters' [Reach|Concept.Reach] values."
        es = ""
    }
    // context: ::Reforged.NestedTooltips.::Reforged.QueueBucket.FirstWorldInit.push().::MSU.Table.merge().PerkTier.::MSU.Class.BasicTooltip()
    {
        en = "Perk Tier"
        es = "Nivel de ventaja"
    }
    // context: ::Reforged.NestedTooltips.::Reforged.QueueBucket.FirstWorldInit.push().::MSU.Table.merge().PerkTier.::MSU.Class.BasicTooltip().::Reforged.Mod.Tooltips.parseString()
    {
        en = "[Perks|Concept.Perk] are distributed in a character's perk tree across 7 rows which are known as tiers. A character must have spent at least as many perk points as the tier-1 to be able to access the perks on that tier."
        es = ""
    }
    // context: ::Reforged.NestedTooltips.::Reforged.QueueBucket.FirstWorldInit.push().::MSU.Table.merge().StackMultiplicatively.::MSU.Class.BasicTooltip()
    {
        en = "Stacking Multiplicatively"
        es = "Acumulación multiplicativa"
    }
    // context: ::Reforged.NestedTooltips.::Reforged.QueueBucket.FirstWorldInit.push().::MSU.Table.merge().StackMultiplicatively.::MSU.Class.BasicTooltip().::Reforged.Mod.Tooltips.parseString()
    {
        en = "Values can stack multiplicatively or [additively|Concept.StackAdditively]. Multiplicative stacking means that the values are multiplied.\n\nFor example, imagine a value of 100. Two skills that both increase this by 40% and stack multiplicatively increase the value by a total of 1.4 x 1.4 = 1.96 times, so it becomes 100 x 1.96 = 196. Two skills that reduce it by 40% and stack multiplicatively reduce it by (1.0 - 0.4) x (1.0 - 0.4) = 0.36 times, so it becomes 100 x 0.36 = 36.\n\nGenerally, [additive stacking|Concept.StackAdditively] is stronger when reducing a value or when the value is small and multiplicative stacking is stronger when increasing a value or when the value is large."
        es = ""
    }
    // context: ::Reforged.NestedTooltips.::Reforged.QueueBucket.FirstWorldInit.push().::MSU.Table.merge().StackAdditively.::MSU.Class.BasicTooltip()
    {
        en = "Stacking Additively"
        es = "Acumulación aditiva"
    }
    // context: ::Reforged.NestedTooltips.::Reforged.QueueBucket.FirstWorldInit.push().::MSU.Table.merge().StackAdditively.::MSU.Class.BasicTooltip().::Reforged.Mod.Tooltips.parseString()
    {
        en = "Values can stack [multiplicatively|Concept.StackMultiplicatively] or additively. Additive stacking means that the values are added.\n\nFor example, imagine a value of 100. Two skills that both increase this by 40% and stack additively increase the value by a total of 1.0 + 0.4 + 0.4 = 1.8 times, so it becomes 100 x 1.8 = 180. Two skills that reduce it by 40% and stack additively reduce it by 1.0 - 0.4 - 0.4 = 0.2 times, so it becomes 100 x 0.2 = 20.\n\nGenerally, additive stacking is stronger when reducing a value or when the value is small and [multiplicative stacking|Concept.StackMultiplicatively] is stronger when increasing a value or when the value is large."
        es = ""
    }
    // context: ::Reforged.NestedTooltips.::Reforged.QueueBucket.FirstWorldInit.push().::MSU.Table.merge().CharacterAttribute.::MSU.Class.BasicTooltip()
    {
        en = "Character Attribute"
        es = "Atributo"
    }
    // context: ::Reforged.NestedTooltips.::Reforged.QueueBucket.FirstWorldInit.push().::MSU.Table.merge().CharacterAttribute.::MSU.Class.BasicTooltip().::Reforged.Mod.Tooltips.parseString()
    {
        en = "Characters in Battle Brothers have various attributes that describe the character's skill and/or aptitude in certain areas. Attributes include: [Hitpoints|Concept.Hitpoints], [Fatigue|Concept.Fatigue], [Resolve|Concept.Bravery], [Initiative|Concept.Initiative] [Melee Skill|Concept.MeleeSkill], [Melee Defense|Concept.MeleeDefense], [Ranged Skill|Concept.RangeSkill] and [Ranged Defense|Concept.RangeDefense].\n\nAs characters gain [experience|Concept.Experience] and [level up|Concept.Level] they can increase their attributes and unlock [perks|Concept.Perk]."
        es = ""
    }
    // context: ::Reforged.NestedTooltips.::Reforged.QueueBucket.FirstWorldInit.push().::MSU.Table.merge().BaseAttribute.::MSU.Class.BasicTooltip()
    {
        en = "Base Attribute"
        es = "Atributo base"
    }
    // context: ::Reforged.NestedTooltips.::Reforged.QueueBucket.FirstWorldInit.push().::MSU.Table.merge().BaseAttribute.::MSU.Class.BasicTooltip().::Reforged.Mod.Tooltips.parseString()
    {
        en = "A character's [attributes|Concept.CharacterAttribute] can be modified by various means e.g. perks, traits, status effects, equipment etc. The Base value of the attribute is the one that is before any such modifications. See also: [Current Attribute|Concept.CurrentAttribute]."
        es = ""
    }
    // context: ::Reforged.NestedTooltips.::Reforged.QueueBucket.FirstWorldInit.push().::MSU.Table.merge().CurrentAttribute.::MSU.Class.BasicTooltip()
    {
        en = "Current Attribute"
        es = "Atributo actual"
    }
    // context: ::Reforged.NestedTooltips.::Reforged.QueueBucket.FirstWorldInit.push().::MSU.Table.merge().CurrentAttribute.::MSU.Class.BasicTooltip().::Reforged.Mod.Tooltips.parseString()
    {
        en = "A character's [attributes|Concept.CharacterAttribute] can be modified by various means e.g. perks, traits, status effects, equipment etc. The Current value of the attribute is the one that is after any such modifications. See also: [Base Attribute|Concept.BaseAttribute]."
        es = ""
    }
    // context: ::Reforged.NestedTooltips.::Reforged.QueueBucket.FirstWorldInit.push().::MSU.Table.merge().Surrounding.::MSU.Class.BasicTooltip()
    {
        en = "Surrounding"
        es = "Rodear"
    }
    // context: ::Reforged.NestedTooltips.::Reforged.QueueBucket.FirstWorldInit.push().::MSU.Table.merge().Surrounding.::MSU.Class.BasicTooltip().::Reforged.Mod.Tooltips.parseString()
    {
        en = "When a character is in the zone of control of multiple hostile characters, he is considered surrounded. Characters attacking a surrounded target in melee gain additional chance to hit. Several perks such as [$ $|Perk+perk_underdog], [$ $|Perk+perk_backstabber] and [$ $|Perk+perk_rf_long_reach] interact with the surrounding mechanic, reducing or increasing its effectiveness."
        es = ""
    }
    // context: ::Reforged.NestedTooltips.::Reforged.QueueBucket.FirstWorldInit.push().::MSU.Table.merge().FatigueRecovery.::MSU.Class.BasicTooltip()
    {
        en = "Fatigue Recovery"
        es = "Recuperación de Fatigaconcepto"
    }
    // context: ::Reforged.NestedTooltips.::Reforged.QueueBucket.FirstWorldInit.push().::MSU.Table.merge().FatigueRecovery.::MSU.Class.BasicTooltip().::Reforged.Mod.Tooltips.parseString()
    {
        en = "At the start of every turn the [Fatigue|Concept.Fatigue] of a character is reduced by a certain amount. This is known as Fatigue Recovery.\n\nBy default the Fatigue Recovery of player characters is 15, whereas enemies, depending on the enemy type, may have a much higher Fatigue Recovery.\n\nFatigue Recovery may be affected by [perks|Concept.Perk], [traits|Concept.Trait], [status effects|Concept.StatusEffect] and [injuries|Concept.Injury]."
        es = ""
    }
    // context: ::Reforged.NestedTooltips.::Reforged.QueueBucket.FirstWorldInit.push().::MSU.Table.merge().AOE.::MSU.Class.BasicTooltip()
    {
        en = "Area of Effect"
        es = "Área de efecto"
    }
    // context: ::Reforged.NestedTooltips.::Reforged.QueueBucket.FirstWorldInit.push().::MSU.Table.merge().AOE.::MSU.Class.BasicTooltip().::Reforged.Mod.Tooltips.parseString()
    {
        en = "Area of Effect (AOE) skills target multiple tiles with their effects instead of only a single tile."
        es = ""
    }
    // context: ::Reforged.NestedTooltips.::Reforged.QueueBucket.FirstWorldInit.push().::MSU.Table.merge().Fatality.::MSU.Class.BasicTooltip()
    {
        en = "Fatality"
        es = "Golpe fatal"
    }
    // context: ::Reforged.NestedTooltips.::Reforged.QueueBucket.FirstWorldInit.push().::MSU.Table.merge().Fatality.::MSU.Class.BasicTooltip().::Reforged.Mod.Tooltips.parseString()
    {
        en = "Fatalities are special forms of death which depict a certain gruesomeness beyond the ordinary. Fatalities include:\n- Decapitation - removing the target's head.\n- Disembowelment - opening up the target's belly to spill the guts.\n- Smashing - smashing the target's head into bits."
        es = ""
    }
    // context: ::Reforged.NestedTooltips.::Reforged.QueueBucket.FirstWorldInit.push().::MSU.Table.merge().Turn.::MSU.Class.BasicTooltip()
    {
        en = "Turn"
        es = "Turno"
    }
    // context: ::Reforged.NestedTooltips.::Reforged.QueueBucket.FirstWorldInit.push().::MSU.Table.merge().Turn.::MSU.Class.BasicTooltip().::Reforged.Mod.Tooltips.parseString()
    {
        en = "Combat in battle brothers is turn-based. Each combat consists of a series of [rounds|Concept.Round]. During a round, characters act in turns. A character's position in the turn order is determined by the character's [Initiative|Concept.Initiative] relative to other characters.\n\n[Effects|Concept.StatusEffect] that last a certain number of turns last until the character has started or ended their turn that many times, depending on whether the [effect|Concept.StatusEffect] expires at the start or end of the turn respectively."
        es = ""
    }
    // en = "Round"
    // en base_es
    // context: ::Reforged.NestedTooltips.::Reforged.QueueBucket.FirstWorldInit.push().::MSU.Table.merge().Round.::MSU.Class.BasicTooltip().::Reforged.Mod.Tooltips.parseString()
    {
        en = "Combat in battle brothers is turn-based. Each combat consists of a series of rounds. During a round, characters act in [turns|Concept.Turn]. A round ends when all characters have ended their [turns|Concept.Turn]."
        es = ""
    }
    // context: ::Reforged.NestedTooltips.::Reforged.QueueBucket.FirstWorldInit.push().::MSU.Table.merge().ZoneOfControl.::MSU.Class.BasicTooltip()
    {
        en = "Zone of Control"
        es = "Zona de Control"
    }
    // context: ::Reforged.NestedTooltips.::Reforged.QueueBucket.FirstWorldInit.push().::MSU.Table.merge().ZoneOfControl.::MSU.Class.BasicTooltip().::Reforged.Mod.Tooltips.parseString()
    {
        en = "Most melee characters exert Zone of Control on their surrounding tiles. Trying to move out of enemy Zone of Control will trigger one free attack from each controlling enemy until the first attack hit or every attack missed. A hit will cancel the movement."
        es = ""
    }
    // context: ::Reforged.NestedTooltips.::Reforged.QueueBucket.FirstWorldInit.push().::MSU.Table.merge().BagSlots.::MSU.Class.BasicTooltip()
    {
        en = "Bag Slots"
        es = "Huecos de bolsa"
    }
    // context: ::Reforged.NestedTooltips.::Reforged.QueueBucket.FirstWorldInit.push().::MSU.Table.merge().BagSlots.::MSU.Class.BasicTooltip().::Reforged.Mod.Tooltips.parseString()
    {
        // BagSlots = ::MSU.Class.BasicTooltip("Bag Slots", ::Reforged.Mod.Tooltips.parseString("Bag slots can be used to store additional weapons or utility items for use during combat. Every character has " + ::new("scripts/items/item_container").getUnlockedBagSlots() + " bag slots by default and can have a maximum of " + ::Const.ItemSlotSpaces[::Const.ItemSlot.Bag] + ".")),
        mode = "pattern"
        en = "Bag slots can be used to store additional weapons or utility items for use during combat. Every character has <::new(scripts/items/item_container).getUnlockedBagSlots()> bag slots by default and can have a maximum of <::Const.ItemSlotSpaces[::Const.ItemSlot.Bag]>."
        es = ""
    }
    // context: ::Reforged.NestedTooltips.::Reforged.QueueBucket.FirstWorldInit.push().::MSU.Table.merge().HybridWeapon.::MSU.Class.BasicTooltip()
    {
        en = "Hybrid Weapon"
        es = "Arma híbrida"
    }
    // context: ::Reforged.NestedTooltips.::Reforged.QueueBucket.FirstWorldInit.push().::MSU.Table.merge().HybridWeapon.::MSU.Class.BasicTooltip().::Reforged.Mod.Tooltips.parseString()
    {
        en = "Hybrid Weapons are weapons with two or more weapon types. Non-Hybrid Weapons have only one weapon type."
        es = ""
    }
    // context: ::Reforged.NestedTooltips.::Reforged.QueueBucket.FirstWorldInit.push().::MSU.Table.merge().Trait.::MSU.Class.BasicTooltip()
    {
        en = "Trait"
        es = "Rasgo"
    }
    // context: ::Reforged.NestedTooltips.::Reforged.QueueBucket.FirstWorldInit.push().::MSU.Table.merge().Trait.::MSU.Class.BasicTooltip().::Reforged.Mod.Tooltips.parseString()
    {
        en = "Characters can have several traits that are semi-permanent and represent aspects of their personality. Traits are different from [perks|Concept.Perk] and cannot be learned through [experience|Concept.Experience] or [level-ups|Concept.Level]. Traits can give various bonuses or maluses for example: [$ $|Skill+huge_trait] and [$ $|Skill+tiny_trait]."
        es = ""
    }
    // FILE: mod_reforged\msu_systems\tooltips.nut
    // context: ::Reforged.Mod.Tooltips.setTooltips().HireScreen.DescriptionContainer.::MSU.Class.CustomTooltip().states
    {
        en = "Switch to Perk Groups"
        es = ""
    }
    // context: ::Reforged.Mod.Tooltips.setTooltips().HireScreen.DescriptionContainer.::MSU.Class.CustomTooltip().states
    {
        en = "Switch to Perk Tree"
        es = ""
    }
    // context: ::Reforged.Mod.Tooltips.setTooltips().HireScreen.DescriptionContainer.::MSU.Class.CustomTooltip().states
    {
        en = "Switch to Description"
        es = ""
    }
    // context: ::Reforged.Mod.Tooltips.setTooltips().HireScreen.DescriptionContainer.::MSU.Class.CustomTooltip().text
    {
        en = "Click to switch"
        es = ""
    }
    // context: ::Reforged.Mod.Tooltips.setTooltips().Contract.FocusOnObjective.::MSU.Class.BasicTooltip()
    {
        en = "Click to focus"
        es = ""
    }
    // context: ::Reforged.Mod.Tooltips.setTooltips().Contract.FocusOnObjective.::MSU.Class.BasicTooltip()
    {
        en = "Click to focus on the objectives for this contract"
        es = ""
    }
    // context: ::Reforged.Mod.Tooltips.setTooltips().Contract.Tooltip.::MSU.Class.CustomTooltip().ret.push().text
    {
        en = "You can only have one contract active at a time"
        es = ""
    }
    // context: ::Reforged.Mod.Tooltips.setTooltips().Contract.Tooltip.::MSU.Class.CustomTooltip().ret.push().text
    {
        en = "Dismiss contract"
        es = ""
    }
    // context: ::Reforged.Mod.Tooltips.setTooltips().Tactical.Button.WaitTurnAllButton.::MSU.Class.CustomTooltip().text.format()
    {
        // text = format("Wait Round (%s)", ::MSU.System.Keybinds.KeybindsByMod["mod_reforged"]["Tactical_WaitRound"].getKeyCombinations())
        mode = "pattern"
        en = "Wait Round (<::MSU.System.Keybinds.KeybindsByMod[>mod_reforged<][>Tactical_WaitRound<].getKeyCombinations()>)"
        es = ""
    }
    // context: ::Reforged.Mod.Tooltips.setTooltips().Tactical.Button.WaitTurnAllButton.::MSU.Class.CustomTooltip().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Have all your characters use [Wait|Concept.Wait] on their [turn|Concept.Turn]."
        es = ""
    }
    // FILE: mod_reforged\ui\reforged_js_connection.nut
    // context: reforged_js_connection.::inherit().m.ID
    {
        en = "ReforgedJSConnection"
        es = ""
    }
    // FILE: scripts\!mods_preload\mod_reforged.nut
    // context: ::Reforged.Name
    {
        en = "Reforged Mod"
        es = "Reforged Mod"
    }
    // context: ::Reforged.DebugFlag.AI
    {
        en = "AI"
        es = ""
    }
    // context: ::Reforged.DebugFlag.AIAgentFixes
    {
        en = "AIAgentFixes"
        es = ""
    }
    // context: ::Reforged.HooksMod.queue().requireSettingValue._setting.lock().format()
    {
        // if (_setting.set(true)) _setting.lock(format("Required by %s (%s)", ::Reforged.Name, ::Reforged.ID));
        mode = "pattern"
        en = "Required by <::Reforged.Name> (<::Reforged.ID>)"
        es = ""
    }
    // context: ::Reforged.HooksMod.queue().requireSettingValue.::MSU.QueueErrors.add().format()
    {
        // else ::MSU.QueueErrors.add(format("%s (%s) requires the MSU setting \'%s\' to be \'%s\'", ::Reforged.Name, ::Reforged.ID, _setting.getID(), _value + ""));
        mode = "pattern"
        en = "<::Reforged.Name> (<::Reforged.ID>) requires the MSU setting '<_setting.getID()>' to be '<_value + >'"
        es = ""
    }
    // FILE: scripts\!mods_preload\mod_reforged_assets\mod_reforged_assets_registration.nut
    // context: ::Reforged.Assets.Name
    {
        en = "Reforged Mod Assets"
        es = "Reforged Mod Assets"
    }
    // FILE: scripts\ai\tactical\behaviors\ai_rf_cover_ally.nut
    // context: ai_rf_cover_ally.::inherit().onExecute.logString
    {
        // local logString = "* " + _entity.getName() + ": Using " + this.m.Skill.getName() + " to help " + this.m.TargetAlly.getName();
        mode = "pattern"
        en = "* <_entity.getName()>: Using <this.m.Skill.getName()> to help <this.m.TargetAlly.getName()>"
        es = ""
    }
    // context: ai_rf_cover_ally.::inherit().onExecute
    {
        // logString += " to go against " + this.m.TargetEnemy.getName() +  "!";
        mode = "pattern"
        en = " to go against <this.m.TargetEnemy.getName()>!"
        es = ""
    }
    // context: ai_rf_cover_ally.::inherit().onExecute
    {
        en = " get out of trouble!"
        es = ""
    }
    // FILE: scripts\ai\tactical\behaviors\ai_rf_passing_step.nut
    // context: ai_rf_passing_step.::inherit().onEvaluate.path.Reason
    {
        // path.Reason <- skill.getName() + " against " + target.getName() + " in " + tile.getDistanceTo(myTile) + " steps";
        mode = "pattern"
        en = "<skill.getName()> against <target.getName()> in <tile.getDistanceTo(myTile)> steps"
        es = ""
    }
    // context: ai_rf_passing_step.::inherit().onEvaluate.str
    {
        // local str = "Path " + i + ": ";
        mode = "pattern"
        en = "Path <i>: "
        es = ""
    }
    // context: ai_rf_passing_step.::inherit().onEvaluate
    {
        // str += "BasePath : " + paths.find(path.BasePath) + " | ";
        mode = "pattern"
        en = "BasePath : <paths.find(path.BasePath)> | "
        es = ""
    }
    // context: ai_rf_passing_step.::inherit().onEvaluate
    {
        en = "myTile, "
        es = ""
    }
    // FILE: scripts\crafting\blueprints\rf_grave_chill_bomb_blueprint.nut
    // en = "<name:str> (x<n:int>)"
    // en base_es
    // FILE: scripts\entity\tactical\enemies\rf_bandit_baron.nut
    // en = "randomtown"
    // FILE: scripts\entity\tactical\enemies\rf_banshee.nut
    // en = "head"
    // en base_es
    // en = "body"
    // en base_es
    // FILE: scripts\entity\tactical\enemies\rf_draugr.nut
    // en = "Corpse"
    // context: rf_draugr.::inherit().spawnTileDetail.spriteName.::String.replace()
    {
        // local spriteName = ::String.replace(sprite_beard.getBrush().Name, "zombie", "rf_draugr") + "_dead";
        mode = "pattern"
        en = "<::String.replace(sprite_beard.getBrush().Name, zombie, rf_draugr)>_dead"
        es = ""
    }
    // context: rf_draugr.::inherit().spawnTileDetail.spriteName.::String.replace()
    {
        // local spriteName = ::String.replace(sprite_beard_top.getBrush().Name, "zombie", "rf_draugr") + "_dead";
        mode = "pattern"
        en = "<::String.replace(sprite_beard_top.getBrush().Name, zombie, rf_draugr)>_dead"
        es = ""
    }
    // context: rf_draugr.::inherit().spawnTileDetail.spriteName.::String.replace()
    {
        // local spriteName = ::String.replace(sprite_hair.getBrush().Name, "zombie", "rf_draugr") + "_dead";
        mode = "pattern"
        en = "<::String.replace(sprite_hair.getBrush().Name, zombie, rf_draugr)>_dead"
        es = ""
    }
    // FILE: scripts\entity\tactical\enemies\rf_zombie_hero.nut
    // en = "Headless <name:str>"
    // en base_es
    // FILE: scripts\entity\tactical\enemies\rf_zombie_orc.nut
    // en = "A <actor:str>"
    // en base_es
    // context: rf_zombie_orc.::inherit().onActorKilled.isKindOf()
    {
        // if (!this.isKindOf(_actor, "player") && !this.isKindOf(_actor, "human"))
        mode = "pattern"
        en = "<!this.isKindOf(_actor, , , player)&&!this.isKindOf(_actor, , , human)>"
        es = ""
    }
    // FILE: scripts\entity\tactical\humans\rf_heralds_bodyguard.nut
    // context: rf_heralds_bodyguard.::inherit().onSpawned.weapon.addSkill().::Reforged.new().o.m.Name
    {
        en = "Guard's Repel"
        es = "Repeler del guardia"
    }
    // context: rf_heralds_bodyguard.::inherit().onSpawned.weapon.addSkill().::Reforged.new().o.getTooltip.ret.push().text.::MSU.Text.colorNegative()
    {
        // text = ::MSU.Text.colorNegative("This skill is only available to " + entityNamePlural + " using a " + weapon.getName())
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(This skill is only available to  + entityNamePlural +  using a  + weapon.getName())>"
        es = ""
    }
    // FILE: scripts\entity\tactical\objects\rf_barrows.nut
    // context: rf_barrows.::inherit().getName
    {
        en = "Barrow"
        es = ""
    }
    // en = "Presumably the last resting place of someone who died long ago."
    // en base_es
    // en = "Empty"
    // context: rf_barrows.::inherit().getTooltip.ret.push().text
    {
        // ret.push({ id = 10, type = "text", icon = "ui/icons/special.png", text = this.isSpent() ? "Empty" : "Contains a corpse" });
        en = "Contains a corpse"
        es = ""
    }
    // FILE: scripts\entity\tactical\objects\rf_barrows_horns.nut
    // context: rf_barrows_horns.::inherit().getName
    {
        en = "Large horns and bones"
        es = ""
    }
    // context: rf_barrows_horns.::inherit().getDescription
    {
        en = "The remains of large animals."
        es = ""
    }
    // FILE: scripts\entity\tactical\objects\rf_barrows_large.nut
    // context: rf_barrows_large.::inherit().getName
    {
        en = "Runestone"
        es = ""
    }
    // context: rf_barrows_large.::inherit().getDescription
    {
        en = "A large stone with runes carved into it."
        es = ""
    }
    // FILE: scripts\entity\world\locations\rf_bandit_fort_location.nut
    // context: rf_bandit_fort_location.getDescription
    {
        en = "A stone fortress where elite bandits train, plan their raids and revel in luxury from their plundered treasures."
        es = ""
    }
    // FILE: scripts\entity\world\locations\rf_draugr_crypt_location.nut
    // context: rf_draugr_crypt_location.::inherit().__guaranteeNamedItem.::isKindOf()
    {
        // if (::isKindOf(item, "item") && item.isItemType(::Const.Items.ItemType.Named))
        mode = "pattern"
        en = "<::isKindOf(item, , , item)&&item.isItemType(::Const.Items.ItemType.Named)>"
        es = ""
    }
    // FILE: scripts\events\events\location\rf_draugr_location_enter_event.nut
    // en = "As you approach..."
    // en base_es
    // en = "A"
    // en = "Prepare the attack."
    // en base_es
    // en = "Fall back for now."
    // en base_es
    // context: rf_draugr_location_enter_event.::inherit().create.m.Screens.push().start
    {
        en = "The land rises into low, rounded mounds of stone and frozen earth, each marked by crude standing slabs worn smooth by wind and time. The air here is unnaturally still, the cold sharper than it should be, and your men grow quiet without being told. Whatever was buried in these barrows was meant to stay undisturbed.\n\nThen you hear it. A chant, slow and measured, carried across the stones like a funeral dirge without end. At the center of the mounds stands a lone figure, unmoving, his voice grinding on as if he has never known fatigue. As the chant continues, the earth itself begins to answer, barrow after barrow cracking open as pale shapes claw their way free.\n\nWeapons are drawn as the dead rise, some little more than frozen thralls, others clad in ancient mail that still bears the marks of careful burial. Their voices rasp as they move, not quite speech, not quite breath, and the sound sets teeth on edge. The chanting does not falter, nor does the chanter acknowledge your presence.\n\n%randombrother% mutters that these graves were stocked with offerings. Coin, arms, perhaps relics meant to honor the dead, and that such places are rarely poor. You know he's right, but as the chant presses down on your thoughts and the dead gather in number, it's clear that any riches here will be paid for in blood."
        es = ""
    }
    // context: rf_draugr_location_enter_event.::inherit().create.m.Screens.push().start
    {
        en = "The barrows come into view like old scars upon the land, their stones stacked with care that speaks of reverence rather than haste. Frost clings to everything, and even the wind seems reluctant to pass through the place. Your men slow their pace, glancing from mound to mound, as though expecting something to rise at any moment.\n\nA voice answers their unease. It comes from among the stones, low and droning, repeating words worn thin by centuries of use. A solitary figure stands watch over the graves, his form stiff and rimed with ice, chanting without pause or inflection. With each verse, the ground trembles, and hands break through the soil, followed by helms, mail, and dead eyes that fix upon the living.\n\nThe risen Barrowkin move with purpose, drawn together by the chant, their presence pressing down on the spirit. No man feels the urge to shout or boast here. Only the need to brace, to endure. The chanter's voice binds them, steady and unyielding, as if this was always how the barrows were meant to answer intruders.\n\n%randombrother% whispers that these mounds must hold more than bones, that no people would guard empty graves for this long. You weigh the promise of buried wealth against the certainty that once blades are drawn, the chant will only grow louder, and the dead more numerous."
        es = ""
    }
    // context: rf_draugr_location_enter_event.::inherit().create.m.Screens.push().start
    {
        en = "The barrows give way to stonework as you approach the crypt, its entrance cut deep into the earth and sealed with slabs etched in symbols worn nearly smooth. This was no common grave. The air around it is colder still, heavy with the weight of time and remembrance, and your men fall quiet as if instinct demands it.\n\nFrom within comes the chant, steady and unbroken, echoing through stone corridors meant to carry it, rising and falling in a cadence that feels practiced beyond memory. The voice sends a dreadful chill down your spine, gnawing at any courage you thought you might have had. Momentarily, the ground around the crypt stirs, and the dead answer, rising from their cold slumber.\n\nThen you feel it: a presence deeper within. This place was built for one who mattered, a forgotten hero whose name once carried weight enough to warrant stone walls and sealed doors. %randombrother% mutters that men are not laid in crypts like this unless they earned it in blood and battle. If the stories are even half true, the place will be full of of arms and treasure worth killing for. The question is, are they worth dying for?"
        es = ""
    }
    // context: rf_draugr_location_enter_event.::inherit().create.m.Screens.push().start
    {
        en = "The crypt rises from the frost like a clenched fist of stone, its entrance marked by carvings of warriors long since stripped of name and meaning. Snow lies undisturbed before it, but the stillness feels forced, held in place by something watching from within. Your breath fogs as the cold deepens, seeping through mail and fur alike.\n\nA chant echoes from the dark beyond the doorway, its rhythm measured and patient, as if time itself bends around it. The voice carries through soil and stone as the earth answers. Barrowkin rise, clad in armor that speaks of deliberate honor rather than mass burial.\n\nSomewhere behind those walls, you sense a heavier tread waiting. This crypt was raised to hold a hero, a figure venerated enough to be sealed away with weapons and relics meant to follow them into whatever came after. The dead outside do not wander. They hold ground, as though guarding the moment yet to come.\n\n%randombrother% says this place reeks of old glory and old mistakes, and that crypts like these are never empty-handed. You know he's thinking of famed steel and grave-goods untouched by living hands, but first you'll have to silence the chant that keeps raising the dead."
        es = ""
    }
    // context: rf_draugr_location_enter_event.::inherit().create.m.Screens.push().start
    {
        en = "The fane is carved into the mountain itself, its stone face worked into pillars and lintels that once marked a hall of gathering. Wind howls through the entrance, carrying with it a chill that feels older than the snow beneath your boots. This place was not built to hide the dead, but to house them in state.\n\nWithin, a chant echoes from vaulted stone, deep and resonant, as though the mountain answers it in kind. A lone chanter stands at the threshold, his voice rising and falling in a cadence that feels ceremonial rather than watchful. At his call, the dead emerge, stepping forth from shadowed halls and sealed chambers.\n\nThese Barrowkin bear the marks of rank and lineage. Their armor is decorated, their weapons wrought with care, and they move with the certainty of those who were once followed into battle. The chant binds them together while pressing down on your men like the weight of an unseen crowd, smothering any spark of bravado before it can take hold.\n\n%randombrother% speaks low, naming this place a hall of ancestors, the kind raised for kings, champions, and those buried with their kin and their warbands alike. There will be riches here beyond counting, he says, but they were never meant for the living. To take them, you will have to break the rite that keeps the dead enthroned and face whatever champions wait deep within."
        es = ""
    }
    // context: rf_draugr_location_enter_event.::inherit().create.m.Screens.push().start
    {
        en = "The mountain's face has been shaped into something that resembles a hall rather than a tomb, its entrance wide and deliberate. Stone pillars rise like frozen sentinels, their carvings dulled by centuries of wind and ice. This is no ordinary burial hall, it is a place built to endure the grinding of time.\n\nA chant fills the fane, echoing from deep within, layered and heavy, as though repeated by voices long since stilled. The chanter stands unmoving, his vigil uninterrupted by your approach, and with every measured verse more of the dead take their places. They do not rise in disorder; they assemble.\n\nYou feel eyes upon you from the dark beyond the pillars. Somewhere in the depths lie those for whom this hall was raised. Kings, heroes of ages past, buried with their families, their guards, and the relics of their rule. The dead outside hold their ground, as if awaiting the moment their betters are called to rise.\n\n%randombrother% mutters that fanes like this are spoken of in old tales, where clans gathered to honor their rulers even after death. If the stories hold true, then famed arms and ancient wealth lie within, but so do the dead who were trusted to wield them forever."
        es = ""
    }
    // FILE: scripts\events\events\rf_oathtakers_take_oaths_in_regular_origins_event.nut
    // context: rf_oathtakers_take_oaths_in_regular_origins_event.::inherit().create.m.Title
    {
        en = "The Turning of the Oaths"
        es = ""
    }
    // context: rf_oathtakers_take_oaths_in_regular_origins_event.::inherit().create.m.Screens.push().start.Text
    {
        en = "[img]gfx/ui/events/event_183.png[/img]{You catch sight of %bro1% before dawn, moving at the far edge of the camp where the firelight dies and the mist hangs low. A lone figure, armored and still, standing as though waiting for a judgment only he can hear.\n\nHe kneels in the dirt with slow, deliberate care. There is no prayer. No whisper. Just the rasp of his gauntlet brushing the ground as he sets down a small token. An iron charm worn thin by constant handling. You've seen him touch it after skirmishes, as if checking whether it still held whatever weight he assigned it. Now he leaves it behind without hesitation, as though it has finally served its purpose.\n\nAfter a while he draws another object from a pouch at his belt. You cannot quite make it out in the dim light. A carved sliver of wood, perhaps, or a scrap of cloth knotted with twine. He ties it to his harness with a movement that is neither reverent nor careless. More like a soldier tightening a strap before battle, accepting whatever burden comes with it.\n\nWhen he finally stands, his face gives nothing away. But there is a subtle shift in his bearing, the kind that only reveals itself after you've marched many days beside a man. A new tension. A new quiet. A new resolve. The Oathtaker has shed his old vow and taken a new one. Whatever he decided in the cold dark will shape the battles ahead, for him and for you.}"
        es = ""
    }
    // context: rf_oathtakers_take_oaths_in_regular_origins_event.::inherit().create.m.Screens.push().start.Options[0].Text
    {
        en = "I will never understand him."
        es = ""
    }
    // context: rf_oathtakers_take_oaths_in_regular_origins_event.::inherit().create.m.Screens.push().start.Text
    {
        en = "[img]gfx/ui/events/event_183.png[/img]{You wake in the small hours to the low murmur of movement. Armor shifting, boots scuffing earth, the muted clatter of men who try not to wake the camp. The Oathtakers are awake... always earlier than any sane sellsword has reason to be.\n\nThey gather at the edge of the camp, forming a tight circle like men preparing for a punishment rather than a rite. Heads bowed. You've seen them do this before, and you've yet to decide whether it resembles a confession or a soldier's cold appraisal of his own kit. Perhaps with the Oathtakers there is no difference.\n\nAfter some time %bro1% draws out a token, an iron charm rubbed raw by sweat and time, and drops it to the dirt. %bro2% sets down a strip of cloth, crusted with the dried edge of blood, who knows whether his or another's. These are the remnants of whatever oaths they carried before. Burdens taken, tasks finished, vows broken or completed. Nothing about the way they abandon their relics tells you which.\n\nYou watch as %bro1% retrieves a different token from his person. Others carve new notches into their shields or tie lengths of cord around their wrists. %bro2% drives a nail through a piece of leather and fixes it to his harness, as though fastening a verdict to his own chest. Whatever meaning these gestures hold, it is not meant for you. You only understand that new promises have been taken.\n\nWhen the circle breaks, the men return to their places with a steadiness that borders on grim resolve. Their faces have the hollow calm of men who expect to bleed, and intend to do so with purpose. Whatever their symbols represent, they bear them with the certainty of men who believe the world itself bends around their choices.\n\nYou feel the weight of their ritual settling over the camp like the fog that crawls up from the low fields, quiet at first, then undeniable. The Oathtakers have shed old vows and taken new ones. Whatever they decided in the cold dark will shape the battles ahead, for them and for you.}"
        es = ""
    }
    // context: rf_oathtakers_take_oaths_in_regular_origins_event.::inherit().create.m.Screens.push().start.Options[0].Text
    {
        en = "I will never understand them."
        es = ""
    }
    // context: rf_oathtakers_take_oaths_in_regular_origins_event.::inherit().create.m.Screens.push().start.List.push().text.format()
    {
        // text = format("%s%s%s",
        //   bro.getName(),
        //   currentOath != null ? " completes " + currentOath.getName() + " and" : "",
        //   " takes " + newOath.getName())
        mode = "pattern"
        en = "<bro.getName()> completes <currentOath.getName()> and takes <newOath.getName()>"
        es = ""
    }
    // context: rf_oathtakers_take_oaths_in_regular_origins_event.::inherit().create.m.Screens.push().start.List.push().text.format()
    {
        // text = format("%s%s%s",
        //   bro.getName(),
        //   currentOath != null ? " completes " + currentOath.getName() + " and" : "",
        //   " takes " + newOath.getName())
        mode = "pattern"
        en = "<bro.getName()> takes <newOath.getName()>"
        es = ""
    }
    // en = "bro1"
    // context: rf_oathtakers_take_oaths_in_regular_origins_event.::inherit().onPrepareVariables._vars.push()
    {
        en = "bro2"
        es = ""
    }
    // FILE: scripts\events\events\scenario\rf_old_swordmaster_scenario_intro_event.nut
    // context: rf_old_swordmaster_scenario_intro_event.::inherit().create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_17.png[/img]The candle's flame wavered in the draft, casting long shadows against the rough-hewn walls of your cabin. This place, nestled on the edge of the wild forest, has been your sanctuary for decades. Here, you honed your craft, shaping your body into a weapon and your mind into a whetstone. The sword has been your sole companion. A silent partner in battles fought and victories claimed. Yet now, as the twilight of your life closes in, you find yourself not thinking of wars or triumphs, but of silence... the silence that will follow you when you are gone.\n\nIt's a peculiar thing, the passage of time. The strength in your arms, once unyielding, now falters. Your once-steady hands quiver, though the spirit within them still burns. And with every creak of these old bones, you feel the weight of a lifetime of knowledge that will vanish like morning mist if left unshared. The art of the sword is not merely a dance of steel; it is a philosophy, a discipline, a way of seeing the world. It is the rhythm of breath in chaos, the calm at the heart of the storm. It has shaped you, but what worth is it if it shapes no one else?\n\nThere must be someone out there. A seeker, a wanderer, perhaps even a fool. Someone worthy of this craft. You think back to the wonder and excitement you felt when you first took up the sword, the thrill of discovery in every lesson, and the awe of realizing how much there was to learn. That same spark must exist in someone now, someone who can take what you've spent a lifetime mastering and carry it forward, refining it, living it, teaching it.\n\nAnd so, you resolve to teach. Not to preserve your name, for names are fleeting, but to give this knowledge a life beyond your own. The way of the sword is not yours to keep; it is a river, flowing from one hand to the next. You will seek those who are willing to learn. The silence you shall leave behind will not be empty, but filled with the echoes of steel meeting steel, of wisdom passed from master to student.\n\nThe candle burns low, yet its light is enough to guide you. And as you rise, your sword resting against the wall like an old friend, you feel a strange sense of hope. Your life is no longer just your own; it is a bridge to those who will come after. Let them come. You will teach them all you know."
        es = ""
    }
    // context: rf_old_swordmaster_scenario_intro_event.::inherit().create.m.Screens.push().Options.Text
    {
        en = "It is time..."
        es = ""
    }
    // en = "B"
    // en = "Ok"
    // en base_es
    // context: rf_old_swordmaster_scenario_intro_event.::inherit().create.m.Screens.push().start._event.m.Title
    {
        en = "Origin Description"
        es = ""
    }
    // context: rf_old_swordmaster_scenario_intro_event.::inherit().create.m.Screens.push().start.Text
    {
        // this.Text = "%OOC%How this origin works:%OOC_OFF%\n- It\'s all about teaching your students. The game will end if you spend " + avatarEffect.m.DaysWithoutRecruitsMax + " days in total without at least " + (avatarEffect.m.NumRecruitsRequired - 1) + " other recruits.\n- Recruits gain the \'Swordmaster\'s Training\' effect which grants special bonuses when using swords and gets stronger with every level.\n- Recruits with access to the Sword perk group have a " + recruitEffect.m.FreePerkChancePerLevel + "% chance to gain a free sword perk upon leveling up.\n- Recruits who come with access to the Sword perk group lose all other weapon perk groups and gain access to the Swordmaster perk group with special perks related to swordfighting to allow for a variety of different specializations and fighting styles.\n- Cannot equip any weapon except swords, banner, or a ranged weapon.\n- Remember to check the tooltip of the \'Swordmaster\'s Training\' or \'Swordmaster\'s Finesse\' effects on your characters for important information regarding their bonuses (and penalties if applicable).\n- Limited to " + origin.m.BrothersMax + " total characters and maximum " + origin.m.BrothersMaxInCombat + " in battle.\n- The main character will get exhausted after every battle and will need a few days to get back in fighting shape. He will also get older over time and get various penalties.\n- Highly talented recruits can challenge swordmasters at settlements, and if successful, gain strong bonuses.\n- Character backgrounds highly proficient in melee combat are not recruitable.\n- The world tests your steel without restraint. Combat difficulty scales faster in this origin than usual, resulting in contracts being more deadly.\n- The Fountain of Youth (Grotesque Tree) location does not exist in this origin.\n- Named weapon drops from locations are more likely to be swords."
        mode = "pattern"
        en = "%OOC%How this origin works:%OOC_OFF%\n- It's all about teaching your students. The game will end if you spend <avatarEffect.m.DaysWithoutRecruitsMax> days in total without at least <avatarEffect.m.NumRecruitsRequired-1> other recruits.\n- Recruits gain the 'Swordmaster's Training' effect which grants special bonuses when using swords and gets stronger with every level.\n- Recruits with access to the Sword perk group have a <recruitEffect.m.FreePerkChancePerLevel>% chance to gain a free sword perk upon leveling up.\n- Recruits who come with access to the Sword perk group lose all other weapon perk groups and gain access to the Swordmaster perk group with special perks related to swordfighting to allow for a variety of different specializations and fighting styles.\n- Cannot equip any weapon except swords, banner, or a ranged weapon.\n- Remember to check the tooltip of the 'Swordmaster's Training' or 'Swordmaster's Finesse' effects on your characters for important information regarding their bonuses (and penalties if applicable).\n- Limited to <origin.m.BrothersMax> total characters and maximum <origin.m.BrothersMaxInCombat> in battle.\n- The main character will get exhausted after every battle and will need a few days to get back in fighting shape. He will also get older over time and get various penalties.\n- Highly talented recruits can challenge swordmasters at settlements, and if successful, gain strong bonuses.\n- Character backgrounds highly proficient in melee combat are not recruitable.\n- The world tests your steel without restraint. Combat difficulty scales faster in this origin than usual, resulting in contracts being more deadly.\n- The Fountain of Youth (Grotesque Tree) location does not exist in this origin.\n- Named weapon drops from locations are more likely to be swords."
        es = ""
    }
    // context: rf_old_swordmaster_scenario_intro_event.::inherit().onPrepare.m.Title
    {
        en = "The Last Lesson"
        es = ""
    }
    // en = "home"
    // FILE: scripts\events\events\scenario\rf_old_swordmaster_scenario_no_recruits_force_end_event.nut
    // context: rf_old_swordmaster_scenario_no_recruits_force_end_event.::inherit().create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_17.png[/img]Age seems to follow you like a constant spectre, watching and waiting with every step. You set out upon this journey %OOC%because%OOC_OFF% of such feelings, not wanting to waste the knowledge handed down to you by your own instructors. At night, though, you have found yourself without any novices to shape into warriors of the future. Scions of your new 'school' to carry on and gain renown for their masterful bladesmanship. What is this all for, if not to teach others..?\n\nRealizing your failures, you set aside your blade once more, turning about and heading back to your meager estate. Perhaps this was all a waste of time, a lesson in loneliness and foolhardy wanderlust. If only you had some students to guide, to carry on your legacy… alas, that has now passed you by. You will die a weak old man, and will take your knowledge to your grave."
        es = ""
    }
    // context: rf_old_swordmaster_scenario_no_recruits_force_end_event.::inherit().create.m.Screens.push().Options.Text
    {
        en = "Why did I even start... (End Campaign)"
        es = ""
    }
    // context: rf_old_swordmaster_scenario_no_recruits_force_end_event.::inherit().create.m.Screens.push().start.List.text
    {
        // text = _event.m.Swordmaster.getName() + " gives up on his dream to pass along his knowledge"
        mode = "pattern"
        en = "<_event.m.Swordmaster.getName()> gives up on his dream to pass along his knowledge"
        es = ""
    }
    // en = "Failure"
    // FILE: scripts\events\events\scenario\rf_old_swordmaster_scenario_old_age_event_1.nut
    // context: rf_old_swordmaster_scenario_old_age_event_1.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_17.png[/img]{%SPEECH_START%Strike! Defend! Counter-thrust! Expose your enemy so you may strike them down!%SPEECH_OFF%You bark commands towards your wards, their lively drills repeating until they perfectly master the combination. Your chest swells with pride as you see one of your wards, %randombrother%, perfectly executing a diagonal slash, before pulling back into his guard and knocking away the counter blow - pushing the attack upwards and sliding his blade across to press it right into his partner's chest. He repeats the motion several times, with several different partners, until he meets your gaze.%SPEECH_ON%Master! Perhaps you would allow me to test the combination upon you? I believe I have mastered it!%SPEECH_OFF%With a chuckle, you nod and step forward. Taking a federschwert from another student and bracing yourself into a proper position. Raising both arms above your head, you set yourself into a high guard. Bending your creaky knees and awaiting the attack patiently. After a brief wait, he strikes. Leading with his wooden blade, he attempts to drive his weapon into your chest with a lunge. In response, you quickly bring down your guard and smack the weapon aside, pushing forward and attempting a thrust of your own. %randombrother% manages to raise up his weapon and bat your feder into the air, leaving you vulnerable for a brief moment - much to your surprise as your back knee starts to buckle under your own weight!\n\nJust before the counter-strike lands, you manage to step off-line and knock the blow away with a quick, half crescent cut. Striking both the blade and your ward's exposed weapon hand with the blunt metal. Crossing your wrists over and following through quite cleanly. Immediately your lively ward steps back and laughs, slapping the strike area and proclaiming %SPEECH_START%Hit!%SPEECH_OFF%Breath labors to get into your lungs after this display. A hint of fatigue creeping into your arms despite such a simple motion. One you have practiced many times before without breaking a sweat. Attempting to disguise this fatigue, you gesture %randombrother% closer and sit upon a tree stump, instructing him on how to better defend against longsword swings.}"
        es = ""
    }
    // context: rf_old_swordmaster_scenario_old_age_event_1.create.m.Screens.push().Options.Text
    {
        en = "I've still got it!"
        es = ""
    }
    // context: rf_old_swordmaster_scenario_old_age_event_1.create.m.Screens.push().start.List.text
    {
        // text = _event.m.Swordmaster.getName() + " grows older"
        mode = "pattern"
        en = "<_event.m.Swordmaster.getName()> grows older"
        es = ""
    }
    // context: rf_old_swordmaster_scenario_old_age_event_1.create.m.Screens.push().start.List.text
    {
        // text = _event.m.Swordmaster.getName() + " loses the Juggernaut perk"
        mode = "pattern"
        en = "<_event.m.Swordmaster.getName()> loses the Juggernaut perk"
        es = ""
    }
    // context: rf_old_swordmaster_scenario_old_age_event_1.create.m.Screens.push().start.List.text
    {
        // text = _event.m.Swordmaster.getName() + " will get weaker and lose Fatigue, Hitpoints and Initiative over time"
        mode = "pattern"
        en = "<_event.m.Swordmaster.getName()> will get weaker and lose Fatigue, Hitpoints and Initiative over time"
        es = ""
    }
    // context: rf_old_swordmaster_scenario_old_age_event_1.onPrepare.m.Title
    {
        en = "A Simple Motion"
        es = ""
    }
    // FILE: scripts\events\events\scenario\rf_old_swordmaster_scenario_old_age_event_2.nut
    // context: rf_old_swordmaster_scenario_old_age_event_2.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_17.png[/img]{You wake up once more inside your humble tent to the bustle of your students preparing for the day. The scent of a freshly made stew of wild roots, game meat, and other dubiously sourced foodstuffs wafts across your numb nose. At first this seems like any other normal day, but that quickly changes as you rise from your bedroll. Laboring to rise to your feet, bright lights flash across your vision and dizziness takes hold of you as you wobble back and forth upon your normally deft and quick feet. This feeling fades as fast as it came, however, and you step out into the bright morning sunlight…\n\nSeveral of your students are already committed to the day. Stretching, lifting, running, and even training. Endless energy and stamina fill their bodies as they laugh and jest with one another. A sense of close comradery amongst them, together under your tutelage and leadership. %randombrother% looks at you and beams a smile forth, gesturing you closer to an iron pot precariously hung over a campfire.%SPEECH_ON%Master! Good morning to you! Come, sit with us!%SPEECH_OFF%With a small smile, you make your way over, as spry as ever, and sit down. Immersing yourself into the commotion and conversations of your students.%SPEECH_ON%It is good to see you up, some of us wondered if you would arise at all!%SPEECH_OFF%%randombrother2% jeers, nudging you playfully. You click your tongue, pausing midway through taking a bowl of food for yourself, and turn your head, cocking your brow.%SPEECH_ON%What do you mean?%SPEECH_OFF%He pauses and shrugs, choosing his words carefully.%SPEECH_ON%Well… You usually are up before us, is all. We worried you had perhaps fallen into a deep slumber.%SPEECH_OFF%He states hesitantly, squirming on the log he is sitting on.\n\nWith a scoff you shake your head.%SPEECH_ON%I'm not that damn old, watch your tongue. I am just as spry and lively as the rest of you lot. And don't you forget it!%SPEECH_OFF%You shake your fist and take a scoop of stew, dumping the slop into your wooden bowl and begin to eat silently. Deep down, you find yourself contemplating on the grim truth behind your student's lighthearted jest.}"
        es = ""
    }
    // context: rf_old_swordmaster_scenario_old_age_event_2.create.m.Screens.push().Options.Text
    {
        en = "Time takes its toll..."
        es = ""
    }
    // context: rf_old_swordmaster_scenario_old_age_event_2.create.m.Screens.push().start.List.text
    {
        // text = _event.m.Swordmaster.getName() + " loses the Reaper perk"
        mode = "pattern"
        en = "<_event.m.Swordmaster.getName()> loses the Reaper perk"
        es = ""
    }
    // context: rf_old_swordmaster_scenario_old_age_event_2.create.m.Screens.push().start.List.text
    {
        // text = _event.m.Swordmaster.getName() + " will continue to get weaker and lose Fatigue, Hitpoints and Initiative over time"
        mode = "pattern"
        en = "<_event.m.Swordmaster.getName()> will continue to get weaker and lose Fatigue, Hitpoints and Initiative over time"
        es = ""
    }
    // context: rf_old_swordmaster_scenario_old_age_event_2.onPrepare.m.Title
    {
        en = "A Lighthearted Jest"
        es = ""
    }
    // FILE: scripts\events\events\scenario\rf_old_swordmaster_scenario_old_age_event_3.nut
    // context: rf_old_swordmaster_scenario_old_age_event_3.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_17.png[/img]You sit upon a nearby boulder as your students partake in their daily tasks and rigorous training. Practicing the same motions, steps, and attacks over and over again. Metal upon metal of clashing blades sing through the air, such a wonderful melody causing a smile to form on your cracked lips. Such displays of skill, speed, and endurance! Such that could come close to matching your own…\n\nBut, not close enough! They have so much yet to learn! Pushing off of the rock, you approach %randombrother% and %randombrother2% in the midst of their spar. Watching their weapons twirl about and strike against one another in a display of defensive footwork, parrying, and precise strikes. As you draw closer, however, you notice a handful of mistakes. Poor footing, a limp wrist, and too much ground being given away with no recourse. With a raised hand you stop the spar, looking to %randombrother% and gesturing to take his weapon. %SPEECH_START%Come, give me that…%SPEECH_OFF%With a simple grasp you take the weapon, and his place.%SPEECH_ON%You give up too much ground without recourse. If you are too defensive, your enemy will simply pick you apart. Leaving you exposed and exhausted. Unless you have lungs of iron and a heart of steel, your opponent %OOC%will%OOC_OFF% outlast you. Watch, I shall defend and strike back at the same time!%SPEECH_OFF%You adjust your grip accordingly and lead with your right foot. Blade ready as you stare down your 'opponent'.%SPEECH_ON%Engarde!%SPEECH_OFF%You strike first with a quick lunging thrust, aiming to close the distance and get within reach. Your eyes tighten as the sudden pressure building on your back knee takes you by surprise, and a shock of pain rises up to your chest. The loss of momentum makes your attack easy to react to, and %randombrother2% knocks your blade into the air, taking a cautious step to the side. He brings up his weapon, raising it over his head, lifting his offhand close to his chest, attempting to strike down into yours. Such a blow would be easy to deflect... and so you try. However, your arms suddenly feel sluggish, and just as you try to block-\n\nHe strikes you.\n\nYour reflexes were too slow, and his wooden blade slides right under your guard and into your ribs. Pain wracks your body as a %OOC%CRACK!%OOC_OFF% emanates from your chest causing your breath to escape from your lungs as you stumble back. In an attempt to recover yourself, you brace your legs but find your knee quickly buckling once more. An old battle wound finally catching up with you, leaving the joint frail and unable to support your body. Finally, you collapse to the ground, writhing in pain as you flop about like a hooked fish.\n\nMinutes pass like hours before the pain subsides. Eventually, wind comes wheezing back into your lungs. And with the help of a few students, you rise back to your feet, groaning in pain. Giving a quick nod to %randombrother2%, you turn and stumble your way back to your tent with your arm around %randombrother%'s shoulders."
        es = ""
    }
    // context: rf_old_swordmaster_scenario_old_age_event_3.create.m.Screens.push().Options.Text
    {
        en = "How much longer do I have?"
        es = ""
    }
    // context: rf_old_swordmaster_scenario_old_age_event_3.create.m.Screens.push().start.List.text
    {
        // text = _event.m.Swordmaster.getName() + " loses the Precise perk"
        mode = "pattern"
        en = "<_event.m.Swordmaster.getName()> loses the Precise perk"
        es = ""
    }
    // context: rf_old_swordmaster_scenario_old_age_event_3.create.m.Screens.push().start.List.text
    {
        // text = _event.m.Swordmaster.getName() + " loses the Blade Dancer perk"
        mode = "pattern"
        en = "<_event.m.Swordmaster.getName()> loses the Blade Dancer perk"
        es = ""
    }
    // en = "<bro:str> suffers <injury:str>"
    // en base_es
    // context: rf_old_swordmaster_scenario_old_age_event_3.create.m.Screens.push().start.List.push().text
    {
        // text = _event.m.Swordmaster.getName() + " suffers Light Wounds"
        mode = "pattern"
        en = "<_event.m.Swordmaster.getName()> suffers Light Wounds"
        es = ""
    }
    // context: rf_old_swordmaster_scenario_old_age_event_3.onPrepare.m.Title
    {
        en = "Like a Fish"
        es = ""
    }
    // FILE: scripts\events\events\scenario\rf_old_swordmaster_scenario_old_age_event_4.nut
    // context: rf_old_swordmaster_scenario_old_age_event_4.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_17.png[/img]You slip away from the company in the early hours of dawn, while your students sleep, craving some time alone today. As you sit underneath the rising sun, lost in thought, many questions pass through your mind. Your prime has long passed you, yet here you remain. A sword in hand and sweat upon your brow as breath fills your lungs. Fighting in the midst of battle, slaying beast, man, and greenskin alike… Although, this has come at a cost. Old battle scars that were once a simple annoyance, now pulse harshly and send shocks of pain with every step you make. Every swing causing a soreness that haunts you to bed...\n\nSo many of your former comrades have already fallen, or retired peacefully. Last you heard, your sergeant from the wars, %randomname%, became knighted and was given quite a generous estate in the hinterlands of %randomtown%. His son is now taking care of the affairs in his old and infirm age. However, as you read through the letters of attempted correspondence, you find few responses. Most are of their next of kin, explaining that your old allies passed away due to disease, war, or murder. While others went completely missing, presumed dead of course.\n\nSparring partners cut down by mobs of brigands, your old instructor dying of plague, and even the young infatuation you woo'd so many years ago finding love and passing on. Surrounded by their many children and loving spouse. Age has appeared to hit many of them… including you. You're not the only one who has noticed this. A few of your students, %randombrother% and %randombrother2% in particular, eye you with worry as your body becomes more fragile. You walk less with a graceful, fencer's step and more of a withered limp. Your hand shakes slightly while using a utensil, finding it harder and harder to eat.\n\nAlthough your skill with the sword still surprises your students, your body becomes more and more incapable of sustaining itself with every passing day. At the end of each spar, you find it harder to bring breath back into your lungs, and find it near impossible to stand upright.\n\nAs you watch the sun set, you realize that you have spent your entire day contemplating about your life, and the life of all those whose paths crossed yours. The blood red hue of the sky, the sinking sun and the mourning sounds of stranded birds finding their way back home... You heave a cold sigh, as you start to walk back towards the camp. Back towards that sweet sound of metal clanging upon metal."
        es = ""
    }
    // context: rf_old_swordmaster_scenario_old_age_event_4.create.m.Screens.push().Options.Text
    {
        en = "What rises must one day set..."
        es = ""
    }
    // context: rf_old_swordmaster_scenario_old_age_event_4.onPrepare.m.Title
    {
        en = "Twilight"
        es = ""
    }
    // FILE: scripts\events\events\scenario\rf_old_swordmaster_scenario_student_local_duel_event.nut
    // context: rf_old_swordmaster_scenario_student_local_duel_event.::inherit().create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_50.png[/img]{Your student, %champion%, has seemed quite agitated as of late. His swings in training carry force far beyond a 'friendly' spar. Already he has shattered two wooden training blades, sending splinters flying and nearly injuring another student! Finally, you witness %champion% and %partner% in quite the furious spar. Feders clashing together and sending sparks flying! %champion% continues to batter %partner%'s defense, while his 'foe' can barely hold on. Just as %partner% drops his guard, %champion% rears up an overhead strike, aiming to smash down upon his skull!\n\nYou react just in time, thrusting your own blade forward and blocking the deadly swing! Immediately you grab his shoulder and pull him aside, demanding an explanation for his choleric wroth. %SPEECH_ON%I have heard of a swordmaster in %townname%, master. One of the best in the retinue of the local lord. I believe I am ready, I can best him and take his mantle! With your esteemed teachings and my skills, I can attain glory!%SPEECH_OFF%Passion oozes from his every word, and seeing your hesitation and grimace, he continues immediately.%SPEECH_ON%I have mastered the combinations, I- I have slain many in your name, master! Not a single student within your service can best me! How can some- some old wretch--%SPEECH_OFF%he pauses, staring at you and dipping his head. You raise your eyebrow.%SPEECH_ON%I mean no offense, master, but… I can take him. I promise you.%SPEECH_OFF%He is bursting full of energy and confidence in his skills… But as you know, you have had to face your own challengers - and there is only one way for these duels to end: in death. Such are the traditions... One misstep, one poor judgement, and your own student will be struck down in an instant. Is he truly ready for such a challenge?%SPEECH_ON%I am still hesitant…%SPEECH_OFF%You reply. A grimace still present on your withered and wrinkly face.%SPEECH_ON%Please. Give me this one chance. I do not wish to let your training go to waste! This is a chance for glory! Glory for all of us!%SPEECH_OFF%}"
        es = ""
    }
    // context: rf_old_swordmaster_scenario_student_local_duel_event.::inherit().create.m.Screens.push().start._event.m.Title
    {
        en = "Prodigal Ward"
        es = ""
    }
    // context: rf_old_swordmaster_scenario_student_local_duel_event.::inherit().create.m.Screens.push().start.Options.push().Text
    {
        en = "Go with my blessing, %champion%!"
        es = ""
    }
    // context: rf_old_swordmaster_scenario_student_local_duel_event.::inherit().create.m.Screens.push().start.Options.push().getResult
    {
        en = "N"
        es = ""
    }
    // context: rf_old_swordmaster_scenario_student_local_duel_event.::inherit().create.m.Screens.push().start.Options.push().Text
    {
        en = "You're not ready for this yet!"
        es = ""
    }
    // context: rf_old_swordmaster_scenario_student_local_duel_event.::inherit().create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_82.png[/img]{Disappointment spreads across %champion%'s face almost immediately. A solemn and somber expression as he stews upon your words for a few moments. Running his tongue over his teeth and dropping his head down.%SPEECH_ON%I… I understand, master. If you-%SPEECH_OFF%he pauses to sniffle.%SPEECH_ON%If you do not think I am ready. I cannot change your mind… I shall return to my duties, th… thank you.%SPEECH_OFF%He turns and begins to walk back to his daily tasks, shoulders dropped low and a deep frown upon his face. As unfortunate as it is, such a harsh truth strikes deep within the chest. Such a feeling is not foreign to you, of course, having had your share of let downs in your life, but, at least it is a fine lesson for all of your students. Not all battles can be won at once. Some skills must take time to mature. And in your wisdom, you don't think %champion% has matured -just- quite yet.\n\nA few unsure looks are shared between your students, but not one dares to question your decision.}"
        es = ""
    }
    // context: rf_old_swordmaster_scenario_student_local_duel_event.::inherit().create.m.Screens.push().start._event.m.Title
    {
        en = "Disappointment"
        es = ""
    }
    // context: rf_old_swordmaster_scenario_student_local_duel_event.::inherit().create.m.Screens.push().start._event.m.Champion.worsenMood()
    {
        en = "Prevented from taking part in a great duel"
        es = ""
    }
    // context: rf_old_swordmaster_scenario_student_local_duel_event.::inherit().create.m.Screens.push().start.Options.push().Text
    {
        en = "Patience bears sweet fruit... your time will come, %champion%!"
        es = ""
    }
    // context: rf_old_swordmaster_scenario_student_local_duel_event.::inherit().create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_64.png[/img]{%champion%/'s lip curls upwards into a disgusted snarl, his eyes narrowing. His right leg rising into the air, abruptly stomping down like a child throwing a tantrum rather than a distinguished student. He even clenches his fist and seems poised to go into a rage, a tear welling up in the corner of his eye. Just as you think he is about to scream, his mouth opens and %champion% speaks - a quiver in his voice, turning his chin towards the heavens.%SPEECH_ON%I… will prove you wrong. I shall not be insulted in such a way. By my own master, my own -idol- even! I shall go. I- I shall slay this wretched hasbeen! And show you I can do this!%SPEECH_OFF%He sniffles and turns before you can even form a response to such an audacious display of immaturity from one of your own students. He immediately storms off and begins to gather his things, grasping his blade and donning his armor with speed you've never seen before. Tightening his boot laces and rising back up, standing tall as he can.%SPEECH_ON%Follow me if you'd like, I care not. You will witness greatness! I shall fell this knave in a single stroke of my blade. Not because of what you have taught me, master, but because I have outgrown your limitations! Mark. My. Words.%SPEECH_OFF%Without another word, he storms out of the camp, in the direction of %townname%. Your students give wary glances towards you, mixed emotions amongst them as some murmur in surprise, balk at such brazen disrespect, or subtly make bets with one another on the outcome. In an attempt to salvage the situation, you point towards a couple of your students, ordering them to accompany %champion% and make sure he doesn't do anything stupid. They oblige immediately, turning and jogging after him.}"
        es = ""
    }
    // context: rf_old_swordmaster_scenario_student_local_duel_event.::inherit().create.m.Screens.push().start._event.m.Title
    {
        en = "Spurned Onwards"
        es = ""
    }
    // context: rf_old_swordmaster_scenario_student_local_duel_event.::inherit().create.m.Screens.push().start.Options.push().Text
    {
        en = "Good luck!"
        es = ""
    }
    // context: rf_old_swordmaster_scenario_student_local_duel_event.::inherit().create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_35.png[/img]{%champion%'s eyes sparkle with delight at your proclamation! He bows his head deeply and places a hand upon his chest. He speaks in a confident voice. %SPEECH_ON%I will not disappoint you, master. I shall return with my comrades, or atop their shoulders. This, I promise you. Bards will tell tales of us, as I swing my blade and slay this so-called 'swordmaster'!%SPEECH_OFF%He turns his head up and looks at %randombro% and %randombro2%.%SPEECH_ON%You! Come, come with me! We must go to %townname%! At once!%SPEECH_OFF%Hesitantly, the two prepare to go with %champion%, unease on their faces and a glance of concern towards you. Unexpectedly though, %partner% approaches %champion% and claps his arm around his shoulder, a smile on his face as the clasp turns into a hug.%SPEECH_ON%I believe in you, my friend. Bring back glory for all of us! I will be the first to pour your wine and listen to your tale of victory!%SPEECH_OFF%%champion% embraces %partner% and nods. Pulling away and beaming a smile towards him.%SPEECH_ON%I shall! Do not worry my friend. Very soon, we shall bask in this glory together!%SPEECH_OFF%}"
        es = ""
    }
    // context: rf_old_swordmaster_scenario_student_local_duel_event.::inherit().create.m.Screens.push().start._event.m.Title
    {
        en = "The duel!"
        es = "¡El duelo!"
    }
    // context: rf_old_swordmaster_scenario_student_local_duel_event.::inherit().create.m.Screens.push().start.Options[0].Text
    {
        en = "Prepare to die!"
        es = ""
    }
    // context: rf_old_swordmaster_scenario_student_local_duel_event.::inherit().create.m.Screens.push().start.Options[0].Text
    {
        // this.Options[0].Text = "Make me proud, " + _event.m.Champion.getName() + "!";
        mode = "pattern"
        en = "Make me proud, <_event.m.Champion.getName()>!"
        es = ""
    }
    // en = "Victory"
    // en base_es
    // context: rf_old_swordmaster_scenario_student_local_duel_event.::inherit().create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_26.png[/img]{Many hours pass since %champion% has departed, much to the dismay of both yourself and your fellow students. Three spots remain free at the campfire, along with cold bowls of stew and stale chunks of bread. An uneasy silence looms over the usually happy and energetic camp. Not a single student has settled in early for bed, nor has he taken the pot off to be stored for later, awaiting the return of his dear friends.\n\nOne of them already contemplating digging a grave for %champion%, resigned to the fate before news of the fight even returned. Another has sat next to the road, asking passing travelers for any news from %townname%. Finally, just as the sun almost dips below the horizon… three silhouettes emerge on the nearby hilltop.%SPEECH_ON%They return! They return! %champion% is victorious!%SPEECH_OFF%Quiet whispers and discussion turn into cheers as the trio approaches, a battle weary and proud %champion% leading them! His blade bloodied and hair matted with sweat, blood, and mud, but his face positively glowing from the glory of their victory. %champion% makes an immediate beeline for you, kneeling down and holding up a quite ornate and well balanced blade.%SPEECH_ON%The blade of the vanquished, master, I claimed it for you. I have slain my enemy, and have earned glory and renown in your name! Please… take it.%SPEECH_OFF%With a proud smile you take the blade and hold it in the air. Your students around you breaking into an overjoyed cheer!\n\n%champion% is lifted into the air and hoisted about, paraded about the camp and praised for such a fantastic and glorious return.\n\nThe young %champion% has truly shown that he is skilled and worthy enough to be called… a Swordmaster, elevating himself to a level -almost- equal to yours.}"
        es = ""
    }
    // context: rf_old_swordmaster_scenario_student_local_duel_event.::inherit().create.m.Screens.push().Options.Text
    {
        en = "I am proud of you, %champion%!"
        es = ""
    }
    // en = "After the battle..."
    // en base_es
    // context: rf_old_swordmaster_scenario_student_local_duel_event.::inherit().create.m.Screens.push().start._event.m.Champion.improveMood()
    {
        en = "Won a great duel"
        es = ""
    }
    // context: rf_old_swordmaster_scenario_student_local_duel_event.::inherit().create.m.Screens.push().start.bro.improveMood()
    {
        en = "The company's champion won an impressive duel"
        es = "La gran figura de la compañía ganó un duelo impresionante"
    }
    // en = "Defeat"
    // en base_es
    // context: rf_old_swordmaster_scenario_student_local_duel_event.::inherit().create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_124.png[/img]{Time ticks slowly as you, along with many of your anxious students, await %champion%'s return. A few of the students pace about, fidgeting and staring out towards the horizon, expecting to see a triumphant trio at any moment. Such a dereliction of duty brings you to slight unease, but you know it's most likely warranted given the circumstance. Even you stare out towards the horizon at times, looking for any sign of the return of your students, praying to the gods for good news and a victorious ward.\n\nA grave has already been dug behind %champion%'s tent, a grim reminder of what failure entails. You even caught a student digging through their personal belongings, and upon questioning declared that if he was dead he no longer needed them.\n\nAs the sun begins to set… two figures hefting a third atop a shield crest the hilltop. A wail of despair rises from %partner% as he spots them. Confusion engulfs the camp until the reality of the situation settles in… you can hardly believe it yourself.\n\nAs they walk into the camp, %champion% seems oddly at peace. A quick death, a single decisive blow that ended the fight. A fortunate way to die, at least. Not too much suffering in a single blade stroke. Something you are quite familiar with dispensing.\n\nHe's lowered into the grave quite unceremoniously, albeit with love and respect, and %randombro% approaches with a small prayer book, eyes glistening with tears. A few calming words are read out, his final rites given by one of his own friends… before he is buried. A wooden totem is driven into the ground with his name crudely carved into it. A much less noble resting place than someone so brave deserved.}"
        es = ""
    }
    // context: rf_old_swordmaster_scenario_student_local_duel_event.::inherit().create.m.Screens.push().start.Options.push().Text
    {
        // Text = "I need you to avenge us, " + bro.getName() + ".",
        mode = "pattern"
        en = "I need you to avenge us, <bro.getName()>."
        es = ""
    }
    // context: rf_old_swordmaster_scenario_student_local_duel_event.::inherit().create.m.Screens.push().start.Options.push().Text
    {
        en = "Farewell %champion%! You died too young!"
        es = ""
    }
    // context: rf_old_swordmaster_scenario_student_local_duel_event.::inherit().onUpdateScore.bro.getBackground().getID().find()
    {
        // if (bro.getCurrentProperties().getMeleeSkill() < 100 || bro.getCurrentProperties().getMeleeDefense() < 45 || bro.getBackground().getID().find("swordmaster") != null || !bro.getPerkTree().hasPerkGroup("pg.rf_swordmaster"))
        mode = "pattern"
        en = "<bro.getBackground().getID().find(swordmaster)!=null||!bro.getPerkTree().hasPerkGroup(pg.rf_swordmaster)>"
        es = ""
    }
    // context: rf_old_swordmaster_scenario_student_local_duel_event.::inherit().onPrepareVariables._vars.push()
    {
        en = "champion"
        es = ""
    }
    // context: rf_old_swordmaster_scenario_student_local_duel_event.::inherit().onPrepareVariables._vars.push()
    {
        en = "partner"
        es = ""
    }
    // context: rf_old_swordmaster_scenario_student_local_duel_event.::inherit().onPrepareVariables._vars.push()
    {
        en = "randombro"
        es = ""
    }
    // context: rf_old_swordmaster_scenario_student_local_duel_event.::inherit().onPrepareVariables._vars.push()
    {
        en = "randombro2"
        es = ""
    }
    // context: rf_old_swordmaster_scenario_student_local_duel_event.::inherit().onPrepareVariables._vars.push()
    {
        en = "enemyname"
        es = ""
    }
    // en = "townname"
    // context: rf_old_swordmaster_scenario_student_local_duel_event.::inherit().evolveChampion.newBackground.m.RawDescription
    {
        // newBackground.m.RawDescription = oldDesc + " Under your tutelage, %name% has grown into a true master of the sword, having proven his mettle by defeating the famous swordmaster, " + this.m.Flags.get("EnemyChampionName") + ", in single combat!";
        mode = "pattern"
        en = "<oldDesc> Under your tutelage, %name% has grown into a true master of the sword, having proven his mettle by defeating the famous swordmaster, <this.m.Flags.get(EnemyChampionName)>, in single combat!"
        es = ""
    }
    // context: rf_old_swordmaster_scenario_student_local_duel_event.::inherit().evolveChampion._screen.List.text
    {
        // text = this.m.Champion.getName() + " is now a " + this.m.Champion.getBackground().m.Name + "."
        mode = "pattern"
        en = "<this.m.Champion.getName()> is now a <this.m.Champion.getBackground().m.Name>."
        es = ""
    }
    // context: rf_old_swordmaster_scenario_student_local_duel_event.::inherit().evolveChampion._screen.List.text
    {
        // text = this.m.Champion.getName() + " gains all Sword group perks. Any perk points spent on Sword perks are refunded."
        mode = "pattern"
        en = "<this.m.Champion.getName()> gains all Sword group perks. Any perk points spent on Sword perks are refunded."
        es = ""
    }
    // en = "The company gained renown"
    // en base_es
    // en = "<actor:str> gains <v:val_tag> Melee Skill"
    // en base_es
    // en = "<actor:str> gains <v:val_tag> Melee Defense"
    // en base_es
    // en = "<actor:str> gains <v:val_tag> Fatigue"
    // en base_es
    // en = "<actor:str> gains <v:val_tag> Resolve"
    // en base_es
    // en = "<actor:str> gains <v:val_tag> Initiative"
    // en base_es
    // FILE: scripts\events\events\scenario\rf_random_solo_scenario_intro_event.nut
    // context: rf_random_solo_scenario_intro_event.::inherit().create.m.Title
    {
        en = "A New Dawn, A New Path"
        es = ""
    }
    // context: rf_random_solo_scenario_intro_event.::inherit().create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/rf_random_solo_intro.png[/img]The sun rises over the horizon, its light spilling across the muddy road beneath your boots. You've been walking for hours, maybe days, your mind heavy with thoughts of the life you've left behind. Whether you were a farmer, a soldier, a craftsman, or something else entirely, that life is gone now. The fields, the barracks, the workshop, they're all behind you. Ahead lies something uncertain, but it's yours to claim.\n\nYou pause, glancing down at the weapon at your side. It's not much but it's enough. You've heard the stories: mercenaries rising from nothing, carving out fortunes with steel and grit. You don't know if you believe them, but you're willing to find out. The world is harsh, and survival isn't guaranteed, but at least here, on this road, you have a chance to make your own way.\n\nThe sound of a passing cart breaks your thoughts. The driver eyes you warily before moving on. You don't blame him. You're just another stranger on the road, another soul trying to survive in a land torn by war and greed. But you know you're more than that. You have to be.\n\nYou think about what lies ahead. Coin, yes, but also something deeper. A purpose. A chance to build something that's yours. A company of your own, bound not by blood but by loyalty and shared struggle. It won't be easy, but nothing worth doing ever is.\n\nThe wind carries the faint scent of smoke and the distant clang of steel. Somewhere out there, battles are being fought, and fortunes are being made. You tighten your grip on your weapon and take a step forward. This is your path now. No turning back.\n\nThe road stretches ahead, endless and full of promise. You don't know where it will lead, but you know one thing: this is where your story begins. The past is behind you. The future is yours to seize."
        es = ""
    }
    // context: rf_random_solo_scenario_intro_event.::inherit().create.m.Screens.push().Options.Text
    {
        en = "I embrace the life of a mercenary."
        es = ""
    }
    // FILE: scripts\events\events\scenario\rf_random_trio_scenario_intro_event.nut
    // context: rf_random_trio_scenario_intro_event.::inherit().create.m.Title
    {
        en = "A Company of Three"
        es = ""
    }
    // context: rf_random_trio_scenario_intro_event.::inherit().create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_80.png[/img]The wind howls through the ruins of a nameless roadside inn, the embers of last night's fire still glowing faintly in the pit. The three of you sit in the morning chill, nursing sore bodies and weary minds. It wasn't long ago that you were strangers. Brought together by fate, circumstance, and perhaps a bit of bad luck.\n\nA few days prior, the roads had been safe enough, or so you thought. But whether it was bandits, beasts, or something worse, disaster struck. Maybe your caravan was ambushed, your lord betrayed, your farm burned, or your previous company torn apart. One way or another, you found yourselves alone in the world, desperate, and armed with little more than your wits and whatever steel you could scavenge.\n\nIt was necessity, not trust, that saw you standing back-to-back in the thick of it. But when the dust settled, you were still standing, and there was something to that.\n\nThe silence is broken as %bro1% lets out a long breath.%SPEECH_ON%Road's not gonna get any shorter staring at the fire.%SPEECH_OFF%He tightens the last strap on his armor. %bro2%, sharpening a blade, smirks.%SPEECH_ON%Not much of a road to begin with. Just a lot of dirt and a promise that the next town might be better than the last.%SPEECH_OFF%%bro3%, older or perhaps just wearier, gestures at the remains of the inn.%SPEECH_ON%Well, this place is proof that promises don't mean much. But coin does. We know how to fight, and there's always someone willing to pay.%SPEECH_OFF%It is a simple truth. No homes to return to, no masters left to serve. Just the three of you, a handful of weapons, and the open road. If there is a future, it must be carved with steel and bought with blood. A decision must be made.%SPEECH_ON%Then it's settled. We fight for coin, we fight for each other, and we make something of this mess.%SPEECH_OFF%There is no fanfare, no grand proclamation. Just three souls bound by fate, stepping onto the path of war. Whatever you were before no longer matters. From this day forward, you are mercenaries. Brothers in battle. And the world will come to know your name."
        es = ""
    }
    // context: rf_random_trio_scenario_intro_event.::inherit().create.m.Screens.push().Options.Text
    {
        en = "For coin and glory!"
        es = ""
    }
    // context: rf_random_trio_scenario_intro_event.::inherit().onPrepareVariables._vars.push()
    {
        // "bro" + (i+1),
        mode = "pattern"
        en = "bro<i + 1>"
        es = ""
    }
    // FILE: scripts\items\accessory\rf_dodge_potion_item.nut
    // context: rf_dodge_potion_item.::inherit().create.m.Name
    {
        en = "Phantom Draught"
        es = "Brebaje fantasma"
    }
    // context: rf_dodge_potion_item.::inherit().create.m.Description
    {
        en = "This concoction of the essence of an other-worldly spirit makes quick movements feel lighter, giving you exceptional reflexes and making it harder for your enemies to hit you. Lasts for the next battle."
        es = ""
    }
    // en = "Right-click or drag onto the currently selected character in order to drink. This item will be consumed in the process."
    // en base_es
    // en = "Overindulgence may lead to sickness"
    // en base_es
    // FILE: scripts\items\accessory\rf_warmth_potion_item.nut
    // context: rf_warmth_potion_item.::inherit().create.m.Name
    {
        en = "Fireblood Tonic"
        es = "Tónico de sangre de fuego"
    }
    // context: rf_warmth_potion_item.::inherit().create.m.Description
    {
        en = "A fiery concoction that scrubs the throat when swallowed but grants vigor unlike anything you've ever ingested. Lasts for the next battle."
        es = ""
    }
    // context: rf_warmth_potion_item.::inherit().getTooltip.ret.push().text
    {
        en = "Right-click or drag onto the currently selected character in order to drink. This item will be consumed in the process"
        es = ""
    }
    // FILE: scripts\items\armor\rf_breastplate.nut
    // context: rf_breastplate.::inherit().create.m.Name
    {
        en = "Breastplate"
        es = "Coraza"
    }
    // context: rf_breastplate.::inherit().create.m.Description
    {
        en = "A quality breastplate and fauld over a simple gambeson offering strong protection."
        es = ""
    }
    // FILE: scripts\items\armor\rf_breastplate_armor.nut
    // context: rf_breastplate_armor.::inherit().create.m.Name
    {
        en = "Breastplate Armor"
        es = "Armadura de coraza"
    }
    // context: rf_breastplate_armor.::inherit().create.m.Description
    {
        en = "A quality breastplate and fauld over mail and aketon offers excellent protection and coverage, if you have the crowns to afford it."
        es = ""
    }
    // FILE: scripts\items\armor\rf_breastplate_harness.nut
    // context: rf_breastplate_harness.::inherit().create.m.Name
    {
        en = "Breastplate Harness"
        es = "Arnés de coraza"
    }
    // context: rf_breastplate_harness.::inherit().create.m.Description
    {
        en = "An exquisite breastplate with fauld, spaulders, rerebraces, vambraces and ailette. Offers phenomenal protection for the wealthiest of warriors."
        es = ""
    }
    // FILE: scripts\items\armor\rf_brigandine_armor.nut
    // context: rf_brigandine_armor.::inherit().create.m.Name
    {
        en = "Brigandine Armor"
        es = "Brigantina"
    }
    // context: rf_brigandine_armor.::inherit().create.m.Description
    {
        en = "A cloth shirt with embedded, riveted and overlapping plates worn over a long mail shirt. It provides great protection with only moderate mobility loss."
        es = ""
    }
    // FILE: scripts\items\armor\rf_brigandine_harness.nut
    // context: rf_brigandine_harness.::inherit().create.m.Name
    {
        en = "Brigandine Harness"
        es = "Arnés de brigantina"
    }
    // context: rf_brigandine_harness.::inherit().create.m.Description
    {
        en = "A brigandine shirt over mail with spaulders and splinted vambraces providing excellent protection with only moderate mobility loss."
        es = ""
    }
    // FILE: scripts\items\armor\rf_brigandine_shirt.nut
    // context: rf_brigandine_shirt.::inherit().create.m.Name
    {
        en = "Brigandine Shirt"
        es = "Camisa de brigantina"
    }
    // context: rf_brigandine_shirt.::inherit().create.m.Description
    {
        en = "A cloth shirt with embedded, riveted and overlapping plates worn over linen and aketon. It provides good protection with minimal mobility loss."
        es = ""
    }
    // FILE: scripts\items\armor\rf_draugr\rf_draugr_crude_metal_armor.nut
    // context: rf_draugr_crude_metal_armor.::inherit().create.m.Name
    {
        en = "Barrowkin Crude Metal Armor"
        es = "Armadura de metal tosca de túmulo"
    }
    // FILE: scripts\items\armor\rf_draugr\rf_draugr_decorated_metal_armor.nut
    // context: rf_draugr_decorated_metal_armor.::inherit().create.m.Name
    {
        en = "Barrowkin Decorated Metal Armor"
        es = "Armadura de metal decorada de túmulo"
    }
    // FILE: scripts\items\armor\rf_draugr\rf_draugr_fur_mantle.nut
    // context: rf_draugr_fur_mantle.::inherit().create.m.Name
    {
        en = "Barrowkin Fur Mantle"
        es = "Manto de piel de túmulo"
    }
    // FILE: scripts\items\armor\rf_draugr\rf_draugr_hide_and_bones_shirt.nut
    // context: rf_draugr_hide_and_bones_shirt.::inherit().create.m.Name
    {
        en = "Barrowkin Hide and Bones Shirt"
        es = ""
    }
    // FILE: scripts\items\armor\rf_draugr\rf_draugr_horns_and_plate_armor.nut
    // context: rf_draugr_horns_and_plate_armor.::inherit().create.m.Name
    {
        en = "Barrowkin Horns and Plate Armor"
        es = ""
    }
    // FILE: scripts\items\armor\rf_draugr\rf_draugr_leather_and_bones_harness.nut
    // context: rf_draugr_leather_and_bones_harness.::inherit().create.m.Name
    {
        en = "Barrowkin Leather and Bones Harness"
        es = ""
    }
    // context: rf_draugr_leather_and_bones_harness.::inherit().create.m.Description
    {
        en = "Animal bones add some protection to this otherwise primitive leather armor."
        es = ""
    }
    // FILE: scripts\items\armor\rf_draugr\rf_draugr_leather_wraps.nut
    // context: rf_draugr_leather_wraps.::inherit().create.m.Name
    {
        en = "Barrowkin Leather Wraps"
        es = "Retazos de cuero de túmulo"
    }
    // FILE: scripts\items\armor\rf_draugr\rf_draugr_metal_armor.nut
    // context: rf_draugr_metal_armor.::inherit().create.m.Name
    {
        en = "Barrowkin Metal Armor"
        es = "Armadura de metal de túmulo"
    }
    // FILE: scripts\items\armor\rf_draugr\rf_draugr_pauldron_armor.nut
    // context: rf_draugr_pauldron_armor.::inherit().create.m.Name
    {
        en = "Barrowkin Pauldron"
        es = "Espaldar de túmulo"
    }
    // FILE: scripts\items\armor\rf_draugr\rf_draugr_pauldron_fur_armor.nut
    // context: rf_draugr_pauldron_fur_armor.::inherit().create.m.Name
    {
        en = "Barrowkin Pauldron with Fur"
        es = "Espaldar con piel de túmulo"
    }
    // FILE: scripts\items\armor\rf_draugr\rf_draugr_runic_metal_armor.nut
    // context: rf_draugr_runic_metal_armor.::inherit().create.m.Name
    {
        en = "Barrowkin Runic Metal Armor"
        es = "Armadura de metal rúnica de túmulo"
    }
    // context: rf_draugr_runic_metal_armor.::inherit().create.m.Description
    {
        en = "Thick, crude and rune-inscribed overlapping metal plates add some reasonable but weighty protection to this leather harness."
        es = ""
    }
    // FILE: scripts\items\armor\rf_draugr\rf_draugr_skull_and_bones_armor.nut
    // context: rf_draugr_skull_and_bones_armor.::inherit().create.m.Name
    {
        en = "Barrowkin Skull and Bones Armor"
        es = ""
    }
    // FILE: scripts\items\armor\rf_draugr\rf_draugr_skull_and_plate_armor.nut
    // context: rf_draugr_skull_and_plate_armor.::inherit().create.m.Name
    {
        en = "Barrowkin Skull and Plate Armor"
        es = ""
    }
    // FILE: scripts\items\armor\rf_draugr\rf_draugr_skull_mantle.nut
    // context: rf_draugr_skull_mantle.::inherit().create.m.Name
    {
        en = "Barrowkin Skull Mantle"
        es = "Manto de calaveras de túmulo"
    }
    // FILE: scripts\items\armor\rf_draugr\rf_draugr_skull_wraps.nut
    // context: rf_draugr_skull_wraps.::inherit().create.m.Name
    {
        en = "Barrowkin Skull Wraps"
        es = "Retazos con calaveras de túmulo"
    }
    // FILE: scripts\items\armor\rf_draugr\rf_draugr_white_bear_fur_mantle.nut
    // context: rf_draugr_white_bear_fur_mantle.::inherit().create.m.Name
    {
        en = "Barrowkin White Bear Fur Mantle"
        es = ""
    }
    // FILE: scripts\items\armor\rf_draugr\rf_draugr_wolf_fur_mantle.nut
    // context: rf_draugr_wolf_fur_mantle.::inherit().create.m.Name
    {
        en = "Barrowkin Wolf Fur Mantle"
        es = "Manto de piel de lobo de túmulo"
    }
    // FILE: scripts\items\armor\rf_foreign_plate_harness.nut
    // context: rf_foreign_plate_harness.::inherit().create.m.Name
    {
        en = "Foreign Plate Harness"
        es = "Arnés con placas extranjero"
    }
    // context: rf_foreign_plate_harness.::inherit().create.m.Description
    {
        en = "An exceptional plate harness from a foreign land, offering better mobility than local designs. Some of the most expensive armor crowns can buy."
        es = ""
    }
    // FILE: scripts\items\armor\rf_heavy_plate_harness.nut
    // context: rf_heavy_plate_harness.::inherit().create.m.Name
    {
        en = "Heavy Plate Harness"
        es = "Arnés con placas pesado"
    }
    // context: rf_heavy_plate_harness.::inherit().create.m.Description
    {
        en = "This heavy plate harness offers near-unbeatable protection with some loss of mobility. Some of the most expensive armor crowns can buy."
        es = ""
    }
    // FILE: scripts\items\armor\rf_kastenbrust_plate_harness.nut
    // context: rf_kastenbrust_plate_harness.::inherit().create.m.Name
    {
        en = "Kastenbrust Plate Harness"
        es = "Arnés con placas Kastenbrust"
    }
    // context: rf_kastenbrust_plate_harness.::inherit().create.m.Description
    {
        en = "A full set of plate armor with a box shaped cuirass over a mail hauberk. Some of the most expensive armor crowns can buy."
        es = ""
    }
    // FILE: scripts\items\armor\rf_reinforced_footman_armor.nut
    // context: rf_reinforced_footman_armor.::inherit().create.m.Name
    {
        en = "Reinforced Footman Armor"
        es = "Armadura de soldado a pie reforzada"
    }
    // context: rf_reinforced_footman_armor.::inherit().create.m.Description
    {
        en = "This heavy armor of mail and gambeson has been reinforced with scale plates and a plate spaulder."
        es = ""
    }
    // FILE: scripts\items\armor\rf_vampire_lord_armor.nut
    // context: rf_vampire_lord_armor.::inherit().create.m.Name
    {
        en = "Necrosavant Lord Chestpiece"
        es = "Peto del señor necrosavante"
    }
    // context: rf_vampire_lord_armor.::inherit().create.m.Description
    {
        en = "An adorned chestpiece worn by Necrosavant Lords. Provides some protection."
        es = ""
    }
    // FILE: scripts\items\armor_upgrades\rf_heraldic_cape_upgrade.nut
    // context: rf_heraldic_cape_upgrade.::inherit().create.m.Name
    {
        en = "Heraldic Cape"
        es = "Capa heráldica"
    }
    // context: rf_heraldic_cape_upgrade.::inherit().create.m.Description
    {
        en = "A flowing cape worn by esteemed noble guards to signify their status."
        es = ""
    }
    // context: rf_heraldic_cape_upgrade.::inherit().create.m.ArmorDescription
    {
        en = "A distinctive cape has been added to this armor, increasing its attractiveness and boosting the wearer's resolve."
        es = ""
    }
    // en = "<v:int_tag> Durability"
    // en base_es
    // en = "<v:int_tag> Resolve"
    // en base_es
    // en = "<v:int_tag> Maximum Fatigue"
    // en base_es
    // FILE: scripts\items\helmets\rf_closed_bascinet.nut
    // context: rf_closed_bascinet.::inherit().create.m.Name
    {
        en = "Closed Bascinet with Mail"
        es = "Bascinete cerrado con malla"
    }
    // context: rf_closed_bascinet.::inherit().create.m.Description
    {
        en = "A well-made closed bascinet offering excellent protection."
        es = ""
    }
    // FILE: scripts\items\helmets\rf_conical_billed_helmet.nut
    // context: rf_conical_billed_helmet.::inherit().create.m.Name
    {
        en = "Conical Billed Helmet"
        es = "Yelmo cónico con pico"
    }
    // context: rf_conical_billed_helmet.::inherit().create.m.Description
    {
        en = "A helmet of foreign styling, the billed visor covers more of the face with less overall metal."
        es = ""
    }
    // FILE: scripts\items\helmets\rf_draugr\rf_draugr_antler_headband.nut
    // context: rf_draugr_antler_headband.::inherit().create.m.Name
    {
        en = "Barrowkin Antler Headband"
        es = "Diadema de astas de túmulo"
    }
    // context: rf_draugr_antler_headband.::inherit().create.m.Description
    {
        en = "A rough leather headband decorated with antler points"
        es = ""
    }
    // FILE: scripts\items\helmets\rf_draugr\rf_draugr_antler_helmet.nut
    // context: rf_draugr_antler_helmet.::inherit().create.m.Name
    {
        en = "Barrowkin Antler Helmet"
        es = "Yelmo de astas de túmulo"
    }
    // context: rf_draugr_antler_helmet.::inherit().create.m.Description
    {
        en = "This well-crafted ancient helmet sports a pair of large antlers that would cut a frightening figure on a dark and stormy night."
        es = ""
    }
    // FILE: scripts\items\helmets\rf_draugr\rf_draugr_claw_headband.nut
    // context: rf_draugr_claw_headband.::inherit().create.m.Name
    {
        en = "Barrowkin Claw Headband"
        es = "Diadema de garras de túmulo"
    }
    // context: rf_draugr_claw_headband.::inherit().create.m.Description
    {
        en = "A rough leather headband decorated with bestial claws."
        es = ""
    }
    // FILE: scripts\items\helmets\rf_draugr\rf_draugr_decorated_nasal_helmet.nut
    // context: rf_draugr_decorated_nasal_helmet.::inherit().create.m.Name
    {
        en = "Barrowkin Decorated Nasal Helmet"
        es = "Yelmo nasal decorado de túmulo"
    }
    // context: rf_draugr_decorated_nasal_helmet.::inherit().create.m.Description
    {
        en = "This venerable helmet is of exquisite craftsmanship and is topped with an ornamental boar figure."
        es = ""
    }
    // FILE: scripts\items\helmets\rf_draugr\rf_draugr_dentated_headband.nut
    // context: rf_draugr_dentated_headband.::inherit().create.m.Name
    {
        en = "Barrowkin Dentated Headband"
        es = "Diadema dentada de túmulo"
    }
    // FILE: scripts\items\helmets\rf_draugr\rf_draugr_headband.nut
    // context: rf_draugr_headband.::inherit().create.m.Name
    {
        en = "Barrowkin Headband"
        es = "Diadema de túmulo"
    }
    // FILE: scripts\items\helmets\rf_draugr\rf_draugr_headwrap.nut
    // context: rf_draugr_headwrap.::inherit().create.m.Name
    {
        en = "Barrowkin Headwrap"
        es = "Turbante de túmulo"
    }
    // FILE: scripts\items\helmets\rf_draugr\rf_draugr_heavy_horned_helmet.nut
    // context: rf_draugr_heavy_horned_helmet.::inherit().create.m.Name
    {
        en = "Barrowkin Heavy Horned Helmet"
        es = "Yelmo con cuernos pesado de túmulo"
    }
    // FILE: scripts\items\helmets\rf_draugr\rf_draugr_horned_helmet.nut
    // context: rf_draugr_horned_helmet.::inherit().create.m.Name
    {
        en = "Barrowkin Horned Helmet"
        es = "Yelmo con cuernos de túmulo"
    }
    // FILE: scripts\items\helmets\rf_draugr\rf_draugr_light_horned_helmet.nut
    // context: rf_draugr_light_horned_helmet.::inherit().create.m.Name
    {
        en = "Barrowkin Light Horned Helmet"
        es = "Yelmo con cuernos ligero de túmulo"
    }
    // context: rf_draugr_light_horned_helmet.::inherit().create.m.Description
    {
        en = "A metal helmet with decorative horns blending reasonable ironwork with barbarous ornamentaion."
        es = ""
    }
    // FILE: scripts\items\helmets\rf_draugr\rf_draugr_ritual_headpiece.nut
    // context: rf_draugr_ritual_headpiece.::inherit().create.m.Name
    {
        en = "Barrowkin Ritual Headpiece"
        es = "Tocado ritual de túmulo"
    }
    // FILE: scripts\items\helmets\rf_draugr\rf_draugr_skull_headdress.nut
    // context: rf_draugr_skull_headdress.::inherit().create.m.Name
    {
        en = "Barrowkin Skull Headdress"
        es = "Tocado de calavera de túmulo"
    }
    // context: rf_draugr_skull_headdress.::inherit().create.m.Description
    {
        en = "A ram's skull built into a headdress, likely used by some spiritual leader."
        es = ""
    }
    // FILE: scripts\items\helmets\rf_draugr\rf_draugr_white_bear_headpiece.nut
    // context: rf_draugr_white_bear_headpiece.::inherit().create.m.Name
    {
        en = "Barrowkin White Bear Headpiece"
        es = "Cabeza de oso blanco de túmulo"
    }
    // FILE: scripts\items\helmets\rf_draugr\rf_draugr_wolf_headpiece.nut
    // context: rf_draugr_wolf_headpiece.::inherit().create.m.Name
    {
        en = "Barrowkin Wolf Headpiece"
        es = "Cabeza de lobo de túmulo"
    }
    // FILE: scripts\items\helmets\rf_great_helm.nut
    // context: rf_great_helm.::inherit().create.m.Name
    {
        en = "Great Helm"
        es = "Gran yelmo"
    }
    // context: rf_great_helm.::inherit().create.m.Description
    {
        en = "A heavy, fully enclosed helm that extremely hinders vision but makes up for it with unparalleled protection."
        es = ""
    }
    // FILE: scripts\items\helmets\rf_greatsword_helm.nut
    // context: rf_greatsword_helm.::inherit().create.m.Name
    {
        en = "Duelist's  Helmet"
        es = "Yelmo de duelista"
    }
    // en = "helmet"
    // FILE: scripts\items\helmets\rf_half_closed_sallet.nut
    // context: rf_half_closed_sallet.::inherit().create.m.Name
    {
        en = "Half Closed Sallet"
        es = "Celada semicerrada"
    }
    // context: rf_half_closed_sallet.::inherit().create.m.Description
    {
        en = "A finely crafted half-closed sallet. Provides excellent defense with some vision loss."
        es = ""
    }
    // FILE: scripts\items\helmets\rf_half_closed_sallet_with_bevor.nut
    // context: rf_half_closed_sallet_with_bevor.::inherit().create.m.Name
    {
        en = "Half Closed Sallet with Bevor"
        es = ""
    }
    // context: rf_half_closed_sallet_with_bevor.::inherit().create.m.Description
    {
        en = "A finely crafted half-closed sallet helmet paired with an equally finely crafted bevor. An expensive piece only seen on the most wealthy."
        es = ""
    }
    // FILE: scripts\items\helmets\rf_half_closed_sallet_with_mail.nut
    // context: rf_half_closed_sallet_with_mail.::inherit().create.m.Name
    {
        en = "Half Closed Sallet with Mail"
        es = ""
    }
    // context: rf_half_closed_sallet_with_mail.::inherit().create.m.Description
    {
        en = "A finely crafted half-closed sallet over a mail coif. Provides excellent protection."
        es = ""
    }
    // FILE: scripts\items\helmets\rf_hounskull_bascinet_with_mail.nut
    // context: rf_hounskull_bascinet_with_mail.::inherit().create.m.Name
    {
        en = "Hounskull Bascinet with Mail"
        es = "Bascinete de hocico de perro con malla"
    }
    // context: rf_hounskull_bascinet_with_mail.::inherit().create.m.Description
    {
        en = "This bascinet with hounskull visor provides phenomenal defense and coverage. Some of the best protection crowns can buy."
        es = ""
    }
    // FILE: scripts\items\helmets\rf_padded_conical_billed_helmet.nut
    // context: rf_padded_conical_billed_helmet.::inherit().create.m.Name
    {
        en = "Padded Conical Billed Helmet"
        es = "Yelmo cónico con pico acolchado"
    }
    // context: rf_padded_conical_billed_helmet.::inherit().create.m.Description
    {
        en = "A helmet of foreign styling over aketon padding, the billed visor covers more of the face with less overall metal."
        es = ""
    }
    // FILE: scripts\items\helmets\rf_padded_sallet_helmet.nut
    // context: rf_padded_sallet_helmet.::inherit().create.m.Name
    {
        en = "Padded Sallet Helmet"
        es = "Yelmo celada acolchado"
    }
    // context: rf_padded_sallet_helmet.::inherit().create.m.Description
    {
        en = "A well-made sallet helmet over aketon padding. Offers great protection without much weight."
        es = ""
    }
    // FILE: scripts\items\helmets\rf_padded_scale_helmet.nut
    // context: rf_padded_scale_helmet.::inherit().create.m.Name
    {
        en = "Padded Scale Helmet"
        es = "Yelmo de escamas acolchado"
    }
    // context: rf_padded_scale_helmet.::inherit().create.m.Description
    {
        en = "A helmet made of overlapping iron scales over an aketon cap. Provides mediocre protection when compared to the weight."
        es = ""
    }
    // FILE: scripts\items\helmets\rf_padded_skull_cap.nut
    // context: rf_padded_skull_cap.::inherit().create.m.Name
    {
        en = "Padded Skull Cap"
        es = "Casquete acolchado"
    }
    // context: rf_padded_skull_cap.::inherit().create.m.Description
    {
        en = "A skull cap over aketon padding that provides strong protection, albeit with lackluster coverage."
        es = ""
    }
    // FILE: scripts\items\helmets\rf_padded_skull_cap_with_rondels.nut
    // context: rf_padded_skull_cap_with_rondels.::inherit().create.m.Name
    {
        en = "Padded Skull Cap with Rondels"
        es = ""
    }
    // context: rf_padded_skull_cap_with_rondels.::inherit().create.m.Description
    {
        en = "A skull cap with rondels overlaying a padded aketon cap."
        es = ""
    }
    // FILE: scripts\items\helmets\rf_sallet_helmet.nut
    // en = "Sallet Helmet"
    // en base_es
    // context: rf_sallet_helmet.::inherit().create.m.Description
    {
        en = "A simple, well-made sallet helmet offering good protection."
        es = ""
    }
    // FILE: scripts\items\helmets\rf_sallet_helmet_with_bevor.nut
    // context: rf_sallet_helmet_with_bevor.::inherit().create.m.Name
    {
        en = "Sallet Helmet with Bevor"
        es = "Yelmo celada con babera"
    }
    // context: rf_sallet_helmet_with_bevor.::inherit().create.m.Description
    {
        en = "A well-made sallet helmet paired with a finely crafted bevor. An expensive piece offering excellent protection."
        es = ""
    }
    // FILE: scripts\items\helmets\rf_sallet_helmet_with_mail.nut
    // context: rf_sallet_helmet_with_mail.::inherit().create.m.Name
    {
        en = "Sallet Helmet with Mail"
        es = "Yelmo celada con malla"
    }
    // context: rf_sallet_helmet_with_mail.::inherit().create.m.Description
    {
        en = "A well-made sallet helmet over a mail coif. Provides great overall protection for any soldier."
        es = ""
    }
    // FILE: scripts\items\helmets\rf_scale_helmet.nut
    // context: rf_scale_helmet.::inherit().create.m.Name
    {
        en = "Scale Helmet"
        es = "Yelmo de escamas"
    }
    // context: rf_scale_helmet.::inherit().create.m.Description
    {
        en = "A helmet made of overlapping iron scales. Provides mediocre protection when compared to the weight."
        es = ""
    }
    // FILE: scripts\items\helmets\rf_skull_cap.nut
    // context: rf_skull_cap.::inherit().create.m.Name
    {
        en = "Skull Cap"
        es = "Casquete"
    }
    // context: rf_skull_cap.::inherit().create.m.Description
    {
        en = "A simple helmet made out of a single piece of iron that provides strong protection, albeit with lackluster coverage."
        es = ""
    }
    // FILE: scripts\items\helmets\rf_skull_cap_with_mail.nut
    // context: rf_skull_cap_with_mail.::inherit().create.m.Name
    {
        en = "Skull Cap with Mail"
        es = "Casquete con malla"
    }
    // context: rf_skull_cap_with_mail.::inherit().create.m.Description
    {
        en = "A skull cap over mail providing strong overall protection."
        es = ""
    }
    // FILE: scripts\items\helmets\rf_skull_cap_with_rondels.nut
    // context: rf_skull_cap_with_rondels.::inherit().create.m.Name
    {
        en = "Skull Cap with Rondels"
        es = "Casquete con rodelas"
    }
    // context: rf_skull_cap_with_rondels.::inherit().create.m.Description
    {
        en = "A skull cap with rondels to protect the sides of the head."
        es = ""
    }
    // FILE: scripts\items\helmets\rf_snubnose_bascinet_with_mail.nut
    // context: rf_snubnose_bascinet_with_mail.::inherit().create.m.Name
    {
        en = "Snubnose Bascinet with Mail"
        es = "Bascinete chato con malla"
    }
    // context: rf_snubnose_bascinet_with_mail.::inherit().create.m.Description
    {
        en = "This bascinet with snubnose visor provides phenomenal defense and coverage. Some of the best protection crowns can buy."
        es = ""
    }
    // FILE: scripts\items\helmets\rf_vampire_lord_helmet.nut
    // context: rf_vampire_lord_helmet.::inherit().create.m.Name
    {
        en = "Necrosavant Lord Crown"
        es = "Corona del señor necrosavante"
    }
    // context: rf_vampire_lord_helmet.::inherit().create.m.Description
    {
        en = "An ornamental crown worn by Necrosavant Lords."
        es = ""
    }
    // FILE: scripts\items\helmets\rf_visored_bascinet.nut
    // context: rf_visored_bascinet.::inherit().create.m.Name
    {
        en = "Visored Bascinet"
        es = "Bascinete con visor"
    }
    // context: rf_visored_bascinet.::inherit().create.m.Description
    {
        en = "A large bascinet with a hinged visor allowing for better breathing and vision outside of battle."
        es = ""
    }
    // FILE: scripts\items\loot\rf_geist_tear_item.nut
    // context: rf_geist_tear_item.::inherit().create.m.Name
    {
        en = "Geist Tear"
        es = "Lágrima de geist"
    }
    // context: rf_geist_tear_item.::inherit().create.m.Description
    {
        en = "When a geist leaves this plane, sometimes a gem is left behind. Wise men believe it is the ethereal essence of the spirit made manifest."
        es = ""
    }
    // FILE: scripts\items\loot\rf_hollenhund_bones_item.nut
    // context: rf_hollenhund_bones_item.::inherit().create.m.Name
    {
        en = "Hollenhund Bones"
        es = "Huesos de hollenhund"
    }
    // context: rf_hollenhund_bones_item.::inherit().create.m.Description
    {
        en = "You don't know how these bones become solid because the creature they came from definitely wasn't. They must contain some power from the realm of spirits."
        es = ""
    }
    // FILE: scripts\items\misc\anatomist\rf_anatomist_potion_item.nut
    // en = "Mutates the body, causing sickness"
    // en base_es
    // FILE: scripts\items\misc\anatomist\rf_banshee_potion_item.nut
    // context: rf_banshee_potion_item.::inherit().create.m.Name
    {
        en = "Potion of Serenity"
        es = "Poción de serenidad"
    }
    // context: rf_banshee_potion_item.::inherit().create.m.Description
    {
        // this.m.Description = "A thin, shimmering distillate refined from the spectral residue of " + entityName + ". The fluid is deceptively light, almost weightless in the hand, and carries a sharp stinging scent. Clinical trials indicate that the brew stabilizes the subject\'s humors, aligning their temperament toward a constant state of positivity. This ensures the drinker is not only more resilient against terror or grief, but also more likely to ascend into a state of inspired confidence. Subjects report a persistent, phantom ringing in their ears for a few days after ingestion that subsides with time but never really goes away.";
        mode = "pattern"
        en = "A thin, shimmering distillate refined from the spectral residue of <entityName>. The fluid is deceptively light, almost weightless in the hand, and carries a sharp stinging scent. Clinical trials indicate that the brew stabilizes the subject's humors, aligning their temperament toward a constant state of positivity. This ensures the drinker is not only more resilient against terror or grief, but also more likely to ascend into a state of inspired confidence. Subjects report a persistent, phantom ringing in their ears for a few days after ingestion that subsides with time but never really goes away."
        es = ""
    }
    // FILE: scripts\items\shields\rf_draugr\rf_draugr_round_shield.nut
    // context: rf_draugr_round_shield.create.m.Name
    {
        en = "Barrowkin Round Shield"
        es = "Escudo redondo de túmulo"
    }
    // context: rf_draugr_round_shield.create.m.Description
    {
        en = "An old round wooden shield, larger than most round shields."
        es = ""
    }
    // FILE: scripts\items\tools\rf_grave_chill_bomb_item.nut
    // context: rf_grave_chill_bomb_item.::inherit().create.m.Name
    {
        en = "Gravedust Pot"
        es = "Olla de polvo de tumba"
    }
    // context: rf_grave_chill_bomb_item.::inherit().create.m.Description
    {
        en = "A fragile pot filled with fine dust prepared by grinding the remnants of nightmarish creatures. The dust seems to have strong psychotic effects, with even a quick whiff triggering intense feelings of gloom and despair. Can be thrown at short ranges."
        es = ""
    }
    // en = "Worn in Offhand"
    // en base_es
    // en = "Is destroyed on use"
    // en base_es
    // FILE: scripts\items\weapons\greenskins\rf_orc_mace_2h.nut
    // context: rf_orc_mace_2h.::inherit().create.m.Name
    {
        en = "Skull Crusher"
        es = "Aplastacráneos"
    }
    // context: rf_orc_mace_2h.::inherit().create.m.Description
    {
        en = "A huge length of wood with a lot of metal scrap crudely nailed to its head. Too heavy to be used effectively by the average human."
        es = ""
    }
    // FILE: scripts\items\weapons\named\named_rf_battle_axe.nut
    // context: named_rf_battle_axe.::inherit().create.m.Description
    {
        en = "A master smith has ensured that this axe sings as it swings, with pristine finishing to match."
        es = ""
    }
    // FILE: scripts\items\weapons\named\named_rf_draugr_bardiche.nut
    // context: named_rf_draugr_bardiche.::inherit().create.m.Description
    {
        en = "This venerable axe features a large ornamented blade that is built for war and strikes with the weight of a weapon made to end fights quickly. Not unlike a modern bardiche in form and function."
        es = ""
    }
    // FILE: scripts\items\weapons\named\named_rf_draugr_greatsword.nut
    // context: named_rf_draugr_greatsword.::inherit().create.m.Description
    {
        en = "A long-bladed sword lined with runes from an ancient civilization that despite its age maintains a keen edge. Has a bone handle construction seemingly as much for ornamentation as function."
        es = ""
    }
    // FILE: scripts\items\weapons\named\named_rf_estoc.nut
    // context: named_rf_estoc.::inherit().create.m.Description
    {
        en = "A well-forged estoc requires length and strength while remaining light enough to be quick and nimble in the hand. This blade is one of the finest examples you have ever laid eyes on."
        es = ""
    }
    // FILE: scripts\items\weapons\named\named_rf_halberd.nut
    // context: named_rf_halberd.::inherit().create.m.Description
    {
        en = "This masterfully wrought halberd features a blade that is built for war and strikes with the weight of a weapon made to end fights quickly."
        es = ""
    }
    // FILE: scripts\items\weapons\named\named_rf_kriegsmesser.nut
    // context: named_rf_kriegsmesser.::inherit().create.m.Description
    {
        en = "An exceptionally crafted great cleaver, well-balanced and deadly. Capable of delivering deep cuts, while moving nimbly like a sword."
        es = ""
    }
    // FILE: scripts\items\weapons\named\named_rf_longsword.nut
    // context: named_rf_longsword.::inherit().create.m.Description
    {
        en = "This exquisite piece of craftsmanship has unrivaled quality. The blade sings as it swings through the air."
        es = ""
    }
    // FILE: scripts\items\weapons\named\named_rf_poleaxe.nut
    // context: named_rf_poleaxe.::inherit().create.m.Description
    {
        en = "This fine poleaxe is built for piercing mail and caving in helmets. It is the work of a mastersmith who knew the demands of battle."
        es = ""
    }
    // FILE: scripts\items\weapons\named\named_rf_poleflail.nut
    // context: named_rf_poleflail.::inherit().create.m.Description
    {
        en = "Impossible to confuse for the agricultural tool it is based upon, the beautiful craftmanship of a master weaponsmith is clear to see."
        es = ""
    }
    // FILE: scripts\items\weapons\named\named_rf_swordstaff.nut
    // context: named_rf_swordstaff.::inherit().create.m.Description
    {
        en = "A well-crafted Swordstaff, as beautiful as it is deadly. This masterpiece would make a welcome addition to any mercenary company."
        es = ""
    }
    // FILE: scripts\items\weapons\named\named_rf_voulge.nut
    // context: named_rf_voulge.::inherit().create.m.Description
    {
        en = "This masterfully wrought voulge features a blade that is built for war and strikes with the weight of a weapon made to end fights quickly."
        es = ""
    }
    // FILE: scripts\items\weapons\rf_battle_axe.nut
    // context: rf_battle_axe.::inherit().create.m.Name
    {
        en = "Battle Axe"
        es = "Hacha de batalla"
    }
    // context: rf_battle_axe.::inherit().create.m.Description
    {
        en = "A two-handed axe designed for versatile strikes."
        es = ""
    }
    // FILE: scripts\items\weapons\rf_draugr\rf_draugr_axe.nut
    // context: rf_draugr_axe.::inherit().create.m.Name
    {
        en = "Barrowkin Axe"
        es = "Hacha de túmulo"
    }
    // context: rf_draugr_axe.::inherit().create.m.Description
    {
        en = "A heavy and worn axe from an ancient civilization decorated with the claws of some beast."
        es = ""
    }
    // FILE: scripts\items\weapons\rf_draugr\rf_draugr_battle_axe.nut
    // context: rf_draugr_battle_axe.::inherit().create.m.Name
    {
        en = "Barrowkin Battle Axe"
        es = "Hacha de batalla de túmulo"
    }
    // context: rf_draugr_battle_axe.::inherit().create.m.Description
    {
        en = "This ornamented axe has a small head and long haft for quick and damaging blows. The metalwork is otherwise crude."
        es = ""
    }
    // FILE: scripts\items\weapons\rf_draugr\rf_draugr_cleaver.nut
    // context: rf_draugr_cleaver.::inherit().create.m.Name
    {
        en = "Barrowkin Cleaver"
        es = "Cuchilla de túmulo"
    }
    // context: rf_draugr_cleaver.::inherit().create.m.Description
    {
        en = "Ornamentation on this otherwise crude blade suggests a culture with reverence for that sort of thing."
        es = ""
    }
    // FILE: scripts\items\weapons\rf_draugr\rf_draugr_greataxe.nut
    // context: rf_draugr_greataxe.::inherit().create.m.Name
    {
        en = "Barrowkin Greataxe"
        es = "Gran hacha de túmulo"
    }
    // context: rf_draugr_greataxe.::inherit().create.m.Description
    {
        en = " An ancient axe made with crude metal and a massive head to devastate with every strike."
        es = ""
    }
    // FILE: scripts\items\weapons\rf_draugr\rf_draugr_shaman_staff.nut
    // context: rf_draugr_shaman_staff.::inherit().create.m.Name
    {
        en = "Barrow Seer's Staff"
        es = "Bastón del vidente del túmulo"
    }
    // context: rf_draugr_shaman_staff.::inherit().create.m.Description
    {
        en = "This highly ornamented, ram-skulled staff suggests a culture with strong ritualistic beliefs."
        es = ""
    }
    // FILE: scripts\items\weapons\rf_draugr\rf_draugr_sword.nut
    // context: rf_draugr_sword.::inherit().create.m.Name
    {
        en = "Ancestral Sword"
        es = "Espada ancestral"
    }
    // context: rf_draugr_sword.::inherit().create.m.Description
    {
        en = "An ancient and somewhat primitive one-handed sword decorated with animal teeth."
        es = ""
    }
    // FILE: scripts\items\weapons\rf_draugr\rf_draugr_voulge.nut
    // context: rf_draugr_voulge.::inherit().create.m.Name
    {
        en = "Barrowkin Long Blade"
        es = "Hoja larga de túmulo"
    }
    // context: rf_draugr_voulge.::inherit().create.m.Description
    {
        en = "A heavy chopping blade on the end of a long pole meant for hacking at a distance."
        es = ""
    }
    // FILE: scripts\items\weapons\rf_estoc.nut
    // context: rf_estoc.::inherit().create.m.Description
    {
        en = "A long two-handed thrusting blade perfect for lunging strikes."
        es = ""
    }
    // FILE: scripts\items\weapons\rf_great_khopesh.nut
    // context: rf_great_khopesh.::inherit().create.m.Name
    {
        en = "Great Khopesh"
        es = "Gran khopesh"
    }
    // context: rf_great_khopesh.::inherit().create.m.Description
    {
        en = "A long two-handed blade that can deal deep cuts and devastating blows."
        es = ""
    }
    // FILE: scripts\items\weapons\rf_greatsword.nut
    // en = "A long two-handed blade as good for crushing as for cutting."
    // en base_es
    // FILE: scripts\items\weapons\rf_halberd.nut
    // context: rf_halberd.::inherit().create.m.Name
    {
        en = "Halberd"
        es = "Alabarda"
    }
    // context: rf_halberd.::inherit().create.m.Description
    {
        en = "A long polearm with pike-like point and a blade for striking over some distance and a hammer to destroy armor."
        es = ""
    }
    // FILE: scripts\items\weapons\rf_kriegsmesser.nut
    // context: rf_kriegsmesser.::inherit().create.m.Description
    {
        en = "A great combat cleaver capable of delivering deep cuts, while moving nimbly like a sword."
        es = ""
    }
    // FILE: scripts\items\weapons\rf_poleaxe.nut
    // context: rf_poleaxe.::inherit().create.m.Name
    {
        en = "Poleaxe"
        es = "Hacha de armas"
    }
    // context: rf_poleaxe.::inherit().create.m.Description
    {
        en = "A versatile and formidable weapon with a long shaft, an axe head and a spear point making it an ideal choice for both close and long range melee combat."
        es = ""
    }
    // en = "Axe, Two-Handed"
    // en base_es
    // FILE: scripts\items\weapons\rf_poleflail.nut
    // context: rf_poleflail.::inherit().create.m.Name
    {
        en = "Poleflail"
        es = "Mayal de asta"
    }
    // context: rf_poleflail.::inherit().create.m.Description
    {
        en = "A farmer's implement adapted for war, this weapon allows quick attacks from a safe distance."
        es = ""
    }
    // FILE: scripts\items\weapons\rf_reinforced_wooden_poleflail.nut
    // context: rf_reinforced_wooden_poleflail.::inherit().create.m.Name
    {
        en = "Reinforced Wooden Poleflail"
        es = "Mayal de asta de madera reforzado"
    }
    // context: rf_reinforced_wooden_poleflail.::inherit().create.m.Description
    {
        en = "A long-handled farmer's implement reinforced to be sturdier in battle."
        es = ""
    }
    // FILE: scripts\items\weapons\rf_swordstaff.nut
    // context: rf_swordstaff.::inherit().create.m.Name
    {
        en = "Swordstaff"
        es = "Bastón de espada"
    }
    // context: rf_swordstaff.::inherit().create.m.Description
    {
        en = "A straight bladed pole weapon, the swordstaff allows for versatile fighting up close and personal or while maintaining distance."
        es = ""
    }
    // FILE: scripts\items\weapons\rf_two_handed_falchion.nut
    // context: rf_two_handed_falchion.::inherit().create.m.Name
    {
        en = "Two-Handed Falchion"
        es = "Bracamarte a dos manos"
    }
    // context: rf_two_handed_falchion.::inherit().create.m.Description
    {
        en = "A larger variant of the falchion that can deliver deep and deadly cuts."
        es = ""
    }
    // FILE: scripts\items\weapons\rf_voulge.nut
    // context: rf_voulge.::inherit().create.m.Description
    {
        en = "A long shaft with a large blade attached at the end for delivering deep wounds from a distance."
        es = ""
    }
    // FILE: scripts\mods\mod_reforged\perk_group_collections\pgc_rf_armor.nut
    // en = "Armor"
    // en base_es
    // FILE: scripts\mods\mod_reforged\perk_group_collections\pgc_rf_exclusive_1.nut
    // context: pgc_rf_exclusive_1.::inherit().create.m.Name
    {
        en = "Exclusive"
        es = "Exclusivo"
    }
    // FILE: scripts\mods\mod_reforged\perk_group_collections\pgc_rf_fighting_style.nut
    // context: pgc_rf_fighting_style.::inherit().create.m.Name
    {
        en = "Fighting Style"
        es = "Estilo de combate"
    }
    // FILE: scripts\mods\mod_reforged\perk_group_collections\pgc_rf_shared_1.nut
    // context: pgc_rf_shared_1.::inherit().create.m.Name
    {
        en = "Shared"
        es = "Compartido"
    }
    // FILE: scripts\mods\mod_reforged\perk_group_collections\pgc_rf_weapon.nut
    // context: pgc_rf_weapon.::inherit().create.m.Name
    {
        en = "Weapon"
        es = "Arma"
    }
    // FILE: scripts\mods\mod_reforged\perk_groups\pg_rf_agile.nut
    // context: pg_rf_agile.::inherit().create.m.Name
    {
        en = "Agile"
        es = "Agilidad"
    }
    // FILE: scripts\mods\mod_reforged\perk_groups\pg_rf_fast.nut
    // context: pg_rf_fast.::inherit().create.m.Name
    {
        en = "Fast"
        es = "Rápido"
    }
    // FILE: scripts\mods\mod_reforged\perk_groups\pg_rf_heavy_armor.nut
    // en = "Heavy Armor"
    // en base_es
    // FILE: scripts\mods\mod_reforged\perk_groups\pg_rf_knave.nut
    // context: pg_rf_knave.::inherit().create.m.Name
    {
        en = "Knave"
        es = "Bribón"
    }
    // FILE: scripts\mods\mod_reforged\perk_groups\pg_rf_laborer.nut
    // context: pg_rf_laborer.::inherit().create.m.Name
    {
        en = "Laborer"
        es = "Jornalero"
    }
    // FILE: scripts\mods\mod_reforged\perk_groups\pg_rf_light_armor.nut
    // en = "Light Armor"
    // en base_es
    // FILE: scripts\mods\mod_reforged\perk_groups\pg_rf_medium_armor.nut
    // en = "Medium Armor"
    // en base_es
    // FILE: scripts\mods\mod_reforged\perk_groups\pg_rf_pauper.nut
    // context: pg_rf_pauper.::inherit().create.m.Name
    {
        en = "Pauper"
        es = "Indigente"
    }
    // FILE: scripts\mods\mod_reforged\perk_groups\pg_rf_power.nut
    // context: pg_rf_power.::inherit().create.m.Name
    {
        en = "Powerful Strikes"
        es = "Golpes poderosos"
    }
    // FILE: scripts\mods\mod_reforged\perk_groups\pg_rf_raider.nut
    // en = "Raider"
    // en base_es
    // FILE: scripts\mods\mod_reforged\perk_groups\pg_rf_ranged.nut
    // context: pg_rf_ranged.::inherit().create.m.Name
    {
        en = "Ranged Combat"
        es = "Combate a distancia"
    }
    // FILE: scripts\mods\mod_reforged\perk_groups\pg_rf_soldier.nut
    // context: pg_rf_soldier.::inherit().create.m.Name
    {
        en = "Soldier"
        es = "Soldado"
    }
    // FILE: scripts\mods\mod_reforged\perk_groups\pg_rf_swift.nut
    // context: pg_rf_swift.::inherit().create.m.Name
    {
        en = "Swift Strikes"
        es = "Golpes rápidos"
    }
    // FILE: scripts\mods\mod_reforged\perk_groups\pg_rf_tactician.nut
    // context: pg_rf_tactician.::inherit().create.m.Name
    {
        en = "Tactician"
        es = "Táctico"
    }
    // FILE: scripts\mods\mod_reforged\perk_groups\pg_rf_throwing.nut
    // context: pg_rf_throwing.::inherit().create.m.Name
    {
        en = "Throwing"
        es = "Armas arrojadizas"
    }
    // FILE: scripts\mods\mod_reforged\perk_groups\pg_rf_tough.nut
    // en = "Tough"
    // en base_es
    // FILE: scripts\mods\mod_reforged\perk_groups\pg_rf_trained.nut
    // context: pg_rf_trained.::inherit().create.m.Name
    {
        en = "Trained"
        es = "Entrenado"
    }
    // FILE: scripts\mods\mod_reforged\perk_groups\pg_rf_trapper.nut
    // en = "Trapper"
    // en base_es
    // FILE: scripts\mods\mod_reforged\perk_groups\pg_rf_vicious.nut
    // context: pg_rf_vicious.::inherit().create.m.Name
    {
        en = "Vicious"
        es = "Feroz"
    }
    // FILE: scripts\mods\mod_reforged\perk_groups\pg_rf_vigorous.nut
    // context: pg_rf_vigorous.::inherit().create.m.Name
    {
        en = "Vigorous"
        es = "Vigoroso"
    }
    // FILE: scripts\mods\mod_reforged\perk_groups\pg_rf_wildling.nut
    // context: pg_rf_wildling.::inherit().create.m.Name
    {
        en = "Wildling"
        es = "Salvaje"
    }
    // FILE: scripts\mods\mod_reforged\perk_groups\special\pg_special_rf_back_to_basics.nut
    // context: pg_special_rf_back_to_basics.::inherit().create.m.Name
    {
        en = "Special Perks"
        es = "Ventajas especiales"
    }
    // FILE: scripts\mods\mod_reforged\perk_groups\special\pg_special_rf_leadership.nut
    // context: pg_special_rf_leadership.::inherit().create.m.Name
    {
        en = "Leadership"
        es = "Liderazgo"
    }
    // FILE: scripts\scenarios\world\rf_old_swordmaster_scenario.nut
    // context: rf_old_swordmaster_scenario.::inherit().create.m.Name
    {
        en = "Reforged - Old Swordmaster"
        es = "Reforged - Viejo maestro espadachín"
    }
    // context: rf_old_swordmaster_scenario.::inherit().create.m.Description
    {
        // this.m.Description = "[p=c][img]gfx/ui/events/event_17.png[/img][/p][p]You are a legendary swordmaster, eager to pass on your skills to others! " + ::MSU.Text.colorNegative("Read the text in the intro event for details on how this origin works!") +"\n\n[color=#bcad8c]Teacher:[/color] Upon leveling up, every recruit has a chance to gain a free Sword perk.\n[color=#bcad8c]Swords Only:[/color] Your company can only use swords but gain special bonuses when using them. Ranged Weapons and Banner are allowed.\n[color=#bcad8c]Handpicked:[/color] Limited to " + this.m.BrothersMax + " total characters and maximum " + this.m.BrothersMaxInCombat + " in battle.\n[color=#bcad8c]Young Blood:[/color] Highly proficient melee backgrounds are not available for hire.\n[color=#bcad8c]Hard Road:[/color] Difficulty surges early and work offered is harder than usual.\n[color=#bcad8c]Avatar:[/color] If your swordmaster dies, the campaign ends.[/p]";
        mode = "pattern"
        en = "[p=c][img]gfx/ui/events/event_17.png[/img][/p][p]You are a legendary swordmaster, eager to pass on your skills to others! <::MSU.Text.colorNegative(Read the text in the intro event for details on how this origin works!)>\n\n[color=#bcad8c]Teacher:[/color] Upon leveling up, every recruit has a chance to gain a free Sword perk.\n[color=#bcad8c]Swords Only:[/color] Your company can only use swords but gain special bonuses when using them. Ranged Weapons and Banner are allowed.\n[color=#bcad8c]Handpicked:[/color] Limited to <this.m.BrothersMax> total characters and maximum <this.m.BrothersMaxInCombat> in battle.\n[color=#bcad8c]Young Blood:[/color] Highly proficient melee backgrounds are not available for hire.\n[color=#bcad8c]Hard Road:[/color] Difficulty surges early and work offered is harder than usual.\n[color=#bcad8c]Avatar:[/color] If your swordmaster dies, the campaign ends.[/p]"
        es = ""
    }
    // context: rf_old_swordmaster_scenario.::inherit().MV_onWorldEntitySpawned.::isKindOf()
    {
        // if (::isKindOf(_entity, "location") && !_entity.isLocationType(::Const.World.LocationType.Unique))
        mode = "pattern"
        en = "<::isKindOf(_entity, , , location)&&!_entity.isLocationType(::Const.World.LocationType.Unique)>"
        es = ""
    }
    // FILE: scripts\scenarios\world\rf_random_solo.nut
    // context: rf_random_solo.create.m.Name
    {
        en = "Reforged - Random Solo"
        es = "Reforged - Solitario aleatorio"
    }
    // context: rf_random_solo.create.m.Description
    {
        en = "[p=c][img]gfx/ui/events/rf_random_solo_intro.png[/img][/p][p]A random start into the world.\n\n[color=#bcad8c]Random Start:[/color] Start with a single random character.\n[color=#bcad8c]Avatar:[/color] If your starting character dies, the campaign ends.\n[color=#bcad8c]Talented:[/color] Your starting character is level 4 and always has 3 stars in his talents.[/p]"
        es = ""
    }
    // context: rf_random_solo.onSpawnAssets.bro.improveMood()
    {
        en = "Founded a mercenary company"
        es = ""
    }
    // FILE: scripts\scenarios\world\rf_random_trio.nut
    // context: rf_random_trio.create.m.Name
    {
        en = "Reforged - Random Trio"
        es = "Reforged - Trío aleatorio"
    }
    // context: rf_random_trio.create.m.Description
    {
        en = "[p=c][img]gfx/ui/events/event_80.png[/img][/p][p]A random start into the world, without any particular advantages or disadvantages.\n\n[color=#bcad8c]Random Start:[/color] Start with a roster of 3 random brothers.\n[color=#bcad8c]Talented:[/color] Your starting characters are level 2 and always have 2 stars in their talents.[/p]"
        es = ""
    }
    // en = "Joined a mercenary company"
    // en base_es
    // FILE: scripts\skills\actives\rf_adjust_dented_armor_ally_skill.nut
    // context: rf_adjust_dented_armor_ally_skill.::inherit().create.m.Name
    {
        en = "Adjust Ally's Dented Armor"
        es = "Ajustar la armadura abollada de un aliado"
    }
    // context: rf_adjust_dented_armor_ally_skill.::inherit().create.m.Description
    {
        en = "Adjust an ally's dented armor."
        es = ""
    }
    // context: rf_adjust_dented_armor_ally_skill.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Removes the [$ $|Skill+rf_dented_armor_effect] effect"
        es = ""
    }
    // FILE: scripts\skills\actives\rf_adjust_dented_armor_skill.nut
    // context: rf_adjust_dented_armor_skill.::inherit().create.m.Name
    {
        en = "Adjust Dented Armor"
        es = "Ajustar armadura abollada"
    }
    // context: rf_adjust_dented_armor_skill.::inherit().create.m.Description
    {
        en = "Adjust your dented armor. While this is an exhausting and time consuming task, it may be worthwhile to regain your mobility."
        es = ""
    }
    // FILE: scripts\skills\actives\rf_ancestral_summons_skill.nut
    // context: rf_ancestral_summons_skill.create.m.Name
    {
        en = "Ancestral Summons"
        es = "Llamada ancestral"
    }
    // context: rf_ancestral_summons_skill.create.m.Description
    {
        en = "Call upon a buried Barrowkin to rise and join you in battle."
        es = ""
    }
    // context: rf_ancestral_summons_skill.getTooltip.ret.push().text
    {
        en = "Can target any barrows on the map"
        es = ""
    }
    // context: rf_ancestral_summons_skill.getTooltip.ret.push().text
    {
        en = "Cannot be used on the same barrow twice"
        es = ""
    }
    // context: rf_ancestral_summons_skill.onUse.::Tactical.EventLog.log()
    {
        // ::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(_user) + " uses " + this.getName());
        mode = "pattern"
        en = "<::Const.UI.getColorizedEntityName(_user)> uses <this.getName()>"
        es = ""
    }
    // FILE: scripts\skills\actives\rf_arrow_to_the_knee_skill.nut
    // context: rf_arrow_to_the_knee_skill.::inherit().create.m.Name
    {
        en = "Arrow to the Knee"
        es = "Flechazo en la rodilla"
    }
    // context: rf_arrow_to_the_knee_skill.::inherit().create.m.Description.::Reforged.Mod.Tooltips.parseString()
    {
        en = "A debilitating shot aimed at the knees of your target to cripple their ability to move and defend themselves. Can only be used against targets who can receive leg [injuries|Concept.InjuryTemporary]."
        es = ""
    }
    // context: rf_arrow_to_the_knee_skill.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Will apply [$ $|Skill+rf_arrow_to_the_knee_debuff_effect] effect to the target on a hit"
        es = ""
    }
    // FILE: scripts\skills\actives\rf_bearded_blade_skill.nut
    // context: rf_bearded_blade_skill.::inherit().create.m.Name
    {
        en = "Bearded Blade"
        es = "Hoja barbada"
    }
    // context: rf_bearded_blade_skill.::inherit().create.m.Description
    {
        en = "Prepare to use the bearded blade of your axe to disarm your opponent."
        es = ""
    }
    // context: rf_bearded_blade_skill.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Gain the [$ $|Skill+rf_bearded_blade_effect] effect that allows you to [disarm|Skill+disarmed_effect] your opponents"
        es = ""
    }
    // context: rf_bearded_blade_skill.::inherit().onUse.::Tactical.EventLog.log()
    {
        // ::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(_user) + " uses Bearded Blade");
        mode = "pattern"
        en = "<::Const.UI.getColorizedEntityName(_user)> uses Bearded Blade"
        es = ""
    }
    // FILE: scripts\skills\actives\rf_bestial_vigor_skill.nut
    // context: rf_bestial_vigor_skill.::inherit().create.m.Description
    {
        en = "Unleash your beastly vigor to shake off the effects of Fatigue and push your body beyond limits!"
        es = ""
    }
    // context: rf_bestial_vigor_skill.::inherit().getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Current [Fatigue|Concept.Fatigue] is reduced by " + ::MSU.Text.colorizePct(this.m.FatigueRecoveredFraction))
        mode = "pattern"
        en = "Current [Fatigue|Concept.Fatigue] is reduced by <::MSU.Text.colorizePct(this.m.FatigueRecoveredFraction)>"
        es = ""
    }
    // context: rf_bestial_vigor_skill.::inherit().getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Gain " + ::MSU.Text.colorizeValue(this.m.ActionPointsGained, {AddSign = true}) + " [Action Points|Concept.ActionPoints] for this [turn|Concept.Turn]")
        mode = "pattern"
        en = "Gain <::MSU.Text.colorizeValue(this.m.ActionPointsGained, {AddSign=true})> [Action Points|Concept.ActionPoints] for this [turn|Concept.Turn]"
        es = ""
    }
    // context: rf_bestial_vigor_skill.::inherit().getTooltip.ret.extend().text
    {
        // text = "Is only usable " + ::MSU.Text.colorNegative("once") + " per battle"
        mode = "pattern"
        en = "Is only usable <::MSU.Text.colorNegative(once)> per battle"
        es = ""
    }
    // FILE: scripts\skills\actives\rf_between_the_eyes_skill.nut
    // context: rf_between_the_eyes_skill.::inherit().create.m.Description
    {
        en = "Attempt to land your next attack right between your target's eyes."
        es = ""
    }
    // context: rf_between_the_eyes_skill.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Gain the " + ::Reforged.NestedTooltips.getNestedSkillName(effect) + " effect")
        mode = "pattern"
        en = "Gain the <::Reforged.NestedTooltips.getNestedSkillName(effect)> effect"
        es = ""
    }
    // FILE: scripts\skills\actives\rf_blitzkrieg_skill.nut
    // context: rf_blitzkrieg_skill.::inherit().create.m.Description
    {
        en = "Order your men to attack as fast as possible!"
        es = ""
    }
    // context: rf_blitzkrieg_skill.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("You and allies of your faction within " + ::MSU.Text.colorPositive("4") + " tiles who have at least " + ::MSU.Text.colorNegative("10") + " [Fatigue|Concept.Fatigue] remaining gain the [$ $|Skill+adrenaline_effect] effect and build " + ::MSU.Text.colorNegative("10") + " [Fatigue|Concept.Fatigue]")
        mode = "pattern"
        en = "You and allies of your faction within <::MSU.Text.colorPositive(4)> tiles who have at least <::MSU.Text.colorNegative(10)> [Fatigue|Concept.Fatigue] remaining gain the [$ $|Skill+adrenaline_effect] effect and build <::MSU.Text.colorNegative(10)> [Fatigue|Concept.Fatigue]"
        es = ""
    }
    // context: rf_blitzkrieg_skill.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Does not affect allies who are [fleeing|Concept.Morale], [$ $|Skill+stunned_effect], or [$ $|Skill+sleeping_effect]"
        es = ""
    }
    // context: rf_blitzkrieg_skill.::inherit().getTooltip.ret.push().text
    {
        en = "Cannot be used more than once per day (company-wide)"
        es = ""
    }
    // context: rf_blitzkrieg_skill.::inherit().getTooltip.ret.push().text.::MSU.Text.colorNegative()
    {
        // text = ::MSU.Text.colorNegative("Has already been used by the company this day")
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(Has already been used by the company this day)>"
        es = ""
    }
    // FILE: scripts\skills\actives\rf_cheap_trick_skill.nut
    // context: rf_cheap_trick_skill.::inherit().create.m.Description.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Deceive your enemies and strike with precision, sacrificing power for accuracy with your next attack this [turn|Concept.Turn]."
        es = ""
    }
    // context: rf_cheap_trick_skill.::inherit().getTooltip.ret.push().text
    {
        // text = "Gain " + ::MSU.Text.colorizeValue(this.m.HitChanceModifier, {AddSign = true, AddPercent = true}) + " chance to hit with your next attack"
        mode = "pattern"
        en = "Gain <::MSU.Text.colorizeValue(this.m.HitChanceModifier, {AddSign=true, AddPercent=true})> chance to hit with your next attack"
        es = ""
    }
    // context: rf_cheap_trick_skill.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Deal " + ::MSU.Text.colorizeMult(this.m.DamageRegularMult ) + " less damage with your next attack")
        mode = "pattern"
        en = "Deal <::MSU.Text.colorizeMult(this.m.DamageRegularMult)> less damage with your next attack"
        es = ""
    }
    // context: rf_cheap_trick_skill.::inherit().getTooltip.ret.push().text.::MSU.Text.colorNegative().::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::MSU.Text.colorNegative(::Reforged.Mod.Tooltips.parseString("Can only be used once per [turn|Concept.Turn]"))
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(::Reforged.Mod.Tooltips.parseString(Can only be used once per [turn|Concept.Turn]))>"
        es = ""
    }
    // FILE: scripts\skills\actives\rf_cleaving_split_skill.nut
    // context: rf_cleaving_split_skill.::inherit().create.m.Name
    {
        en = "Cleaving Split"
        es = "Dividir con cuchilla"
    }
    // en = "A wide-swinging overhead attack performed for maximum reach rather than force that can hit two tiles in a straight line."
    // en base_es
    // context: rf_cleaving_split_skill.::inherit().create.m.KilledString
    {
        en = "Cleaved in two"
        es = ""
    }
    // en = "Can hit up to 2 targets"
    // en base_es
    // context: rf_cleaving_split_skill.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Inflicts [$ $|Skill+bleeding_effect] when dealing at least " + ::MSU.Text.color(::Const.UI.Color.DamageValue, ::Const.Combat.MinDamageToApplyBleeding) + " damage to [Hitpoints|Concept.Hitpoints]")
        mode = "pattern"
        en = "Inflicts [$ $|Skill+bleeding_effect] when dealing at least <::MSU.Text.color(::Const.UI.Color.DamageValue, ::Const.Combat.MinDamageToApplyBleeding)> damage to [Hitpoints|Concept.Hitpoints]"
        es = ""
    }
    // FILE: scripts\skills\actives\rf_cleaving_swing_skill.nut
    // context: rf_cleaving_swing_skill.::inherit().create.m.Name
    {
        en = "Cleaving Swing"
        es = "Corte amplio con cuchilla"
    }
    // en = "Swinging the weapon in a wide arc that hits three adjacent tiles in counter-clockwise order. Be careful around your own men unless you want to relieve your payroll!"
    // en base_es
    // en = "Can hit up to 3 targets"
    // en base_es
    // FILE: scripts\skills\actives\rf_command_skill.nut
    // context: rf_command_skill.::inherit().create.m.Description
    {
        en = "Command an ally to act now!\nCannot be used on fleeing or stunned allies."
        es = ""
    }
    // context: rf_command_skill.::inherit().getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Move the target to the next position in the [turn|Concept.Turn] sequence"
        es = ""
    }
    // context: rf_command_skill.::inherit().getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("The target recovers " + ::MSU.Text.colorPositive(this.m.ActionPointsRecovered) + " [Action Point(s)|Concept.ActionPoints]")
        mode = "pattern"
        en = "The target recovers <::MSU.Text.colorPositive(this.m.ActionPointsRecovered)> [Action Point(s)|Concept.ActionPoints]"
        es = ""
    }
    // en = "Has a range of <v:int_tag> tiles"
    // en base_es
    // context: rf_command_skill.::inherit().onUse.logText
    {
        // local logText = ::Const.UI.getColorizedEntityName(_user) + " uses Command";
        mode = "pattern"
        en = "<::Const.UI.getColorizedEntityName(_user)> uses Command"
        es = ""
    }
    // context: rf_command_skill.::inherit().onUse
    {
        // logText += " on " + ::Const.UI.getColorizedEntityName(target);
        mode = "pattern"
        en = " on <::Const.UI.getColorizedEntityName(target)>"
        es = ""
    }
    // context: rf_command_skill.::inherit().onUse.::Tactical.EventLog.log()
    {
        // ::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(target) + " recovers " + ::MSU.Text.colorPositive(recoveredActionPoints) + " Action Point(s)");
        mode = "pattern"
        en = "<::Const.UI.getColorizedEntityName(target)> recovers <::MSU.Text.colorPositive(recoveredActionPoints)> Action Point(s)"
        es = ""
    }
    // FILE: scripts\skills\actives\rf_cover_ally_skill.nut
    // context: rf_cover_ally_skill.::inherit().create.m.Name
    {
        en = "Cover Ally"
        es = "Cubrir a un aliado"
    }
    // context: rf_cover_ally_skill.::inherit().create.m.Description.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Cover an adjacent ally, allowing them to move one tile ignoring [Zone of Control|Concept.ZoneOfControl] on their turn. Your Melee Skill, Melee Defense, Ranged Skill, and Ranged Defense will be reduced while providing cover, and if you get stunned or rooted or are no longer adjacent to the target, the cover will be lost."
        es = ""
    }
    // context: rf_cover_ally_skill.::inherit().getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("The target gains the [$ $|Skill+rf_move_under_cover_skill] skill which allows moving " + ::MSU.Text.colorPositive(1) + " tile ignoring [Zone of Control|Concept.ZoneOfControl]")
        mode = "pattern"
        en = "The target gains the [$ $|Skill+rf_move_under_cover_skill] skill which allows moving <::MSU.Text.colorPositive(1)> tile ignoring [Zone of Control|Concept.ZoneOfControl]"
        es = ""
    }
    // context: rf_cover_ally_skill.::inherit().getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Will put the target first in the next [round's|Concept.Round] [turn|Concept.Turn] while under your cover"
        es = ""
    }
    // context: rf_cover_ally_skill.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString().::MSU.Text.colorNegative()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorNegative("Cannot be used while [Rooted|Concept.Rooted]"))
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(Cannot be used while [Rooted|Concept.Rooted])>"
        es = ""
    }
    // context: rf_cover_ally_skill.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString().::MSU.Text.colorNegative()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorNegative("Cannot be used when already [$ $|Skill+rf_covering_ally_effect] to an ally"))
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(Cannot be used when already [$ $|Skill+rf_covering_ally_effect] to an ally)>"
        es = ""
    }
    // context: rf_cover_ally_skill.::inherit().onUse.::Tactical.EventLog.log()
    {
        // ::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(_user) + " provides cover to " + ::Const.UI.getColorizedEntityName(target));
        mode = "pattern"
        en = "<::Const.UI.getColorizedEntityName(_user)> provides cover to <::Const.UI.getColorizedEntityName(target)>"
        es = ""
    }
    // FILE: scripts\skills\actives\rf_deep_impact_skill.nut
    // context: rf_deep_impact_skill.::inherit().create.m.Description
    {
        en = "Hit them where it hurts the most."
        es = ""
    }
    // context: rf_deep_impact_skill.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Costs " + ::MSU.Text.colorizeValue(this.m.TwoHandedAPCostAdd, {AddSign = true, InvertColor = true}) + " [Action Points|Concept.ActionPoints] with two-handed hammers")
        mode = "pattern"
        en = "Costs <::MSU.Text.colorizeValue(this.m.TwoHandedAPCostAdd, {AddSign=true, InvertColor=true})> [Action Points|Concept.ActionPoints] with two-handed hammers"
        es = ""
    }
    // context: rf_deep_impact_skill.::inherit().getDeepImpactTooltip.text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Upon dealing damage to [Hitpoints|Concept.Hitpoints] inflicts the target with the [Deep Impact|Skill+rf_deep_impact_effect] effect"
        es = ""
    }
    // context: rf_deep_impact_skill.::inherit().convertSkill
    {
        en = "ID"
        es = ""
    }
    // en = "Name"
    // en base_es
    // context: rf_deep_impact_skill.::inherit().convertSkill
    {
        en = "Description"
        es = ""
    }
    // context: rf_deep_impact_skill.::inherit().convertSkill
    {
        en = "Overlay"
        es = ""
    }
    // context: rf_deep_impact_skill.::inherit().convertSkill
    {
        en = "AIBehaviorID"
        es = ""
    }
    // FILE: scripts\skills\actives\rf_dynamic_duo_select_partner_skill.nut
    // context: rf_dynamic_duo_select_partner_skill.::inherit().create.m.Name
    {
        en = "Select Partner"
        es = "Elegir compañero"
    }
    // context: rf_dynamic_duo_select_partner_skill.::inherit().create.m.Description.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Select a partner for your [$ $|Perk+perk_rf_dynamic_duo] perk."
        es = ""
    }
    // context: rf_dynamic_duo_select_partner_skill.::inherit().getTooltip.ret.push().text
    {
        en = "The selected character will remain your partner until one of you dies or leaves the company"
        es = ""
    }
    // context: rf_dynamic_duo_select_partner_skill.::inherit().getTooltip.ret.push().text
    {
        en = "Cannot select someone who is already part of a dynamic duo"
        es = ""
    }
    // FILE: scripts\skills\actives\rf_dynamic_duo_shuffle_skill.nut
    // context: rf_dynamic_duo_shuffle_skill.::inherit().create.m.Name
    {
        en = "Shuffle"
        es = "Intercambio"
    }
    // context: rf_dynamic_duo_shuffle_skill.::inherit().create.m.Description.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Once per turn, switch places with your partner, provided neither you nor your partner is [$ $|Skill+stunned_effect] or rooted."
        es = ""
    }
    // context: rf_dynamic_duo_shuffle_skill.::inherit().getCostString.ret
    {
        // local ret = "Costs " + (this.m.ActionPointCost == 0 ? "+0" : ::MSU.Text.colorizeValue(this.m.ActionPointCost, {AddSign = true, InvertColor = true})) + " [Action Point(s)|Concept.ActionPoints] and builds ";
        en = "Costs +0 [Action Point(s)|Concept.ActionPoints] and builds "
        es = ""
    }
    // context: rf_dynamic_duo_shuffle_skill.::inherit().getCostString.ret
    {
        // local ret = "Costs " + (this.m.ActionPointCost == 0 ? "+0" : ::MSU.Text.colorizeValue(this.m.ActionPointCost, {AddSign = true, InvertColor = true})) + " [Action Point(s)|Concept.ActionPoints] and builds ";
        mode = "pattern"
        en = "Costs <::MSU.Text.colorizeValue(this.m.ActionPointCost, {AddSign=true, InvertColor=true})> [Action Point(s)|Concept.ActionPoints] and builds "
        es = ""
    }
    // context: rf_dynamic_duo_shuffle_skill.::inherit().getCostString
    {
        // ret += (this.m.FatigueCost == 0 ? "+0" : ::MSU.Text.colorizeValue(this.m.FatigueCost, {AddSign = true, InvertColor = true})) + " [Fatigue|Concept.Fatigue] compared to the movement costs of the starting tile";
        en = "+0 [Fatigue|Concept.Fatigue] compared to the movement costs of the starting tile"
        es = ""
    }
    // context: rf_dynamic_duo_shuffle_skill.::inherit().getCostString
    {
        // ret += (this.m.FatigueCost == 0 ? "+0" : ::MSU.Text.colorizeValue(this.m.FatigueCost, {AddSign = true, InvertColor = true})) + " [Fatigue|Concept.Fatigue] compared to the movement costs of the starting tile";
        mode = "pattern"
        en = "<::MSU.Text.colorizeValue(this.m.FatigueCost, {AddSign=true, InvertColor=true})> [Fatigue|Concept.Fatigue] compared to the movement costs of the starting tile"
        es = ""
    }
    // context: rf_dynamic_duo_shuffle_skill.::inherit().getTooltip.ret.push().text.::MSU.Text.colorNegative()
    {
        // text = ::MSU.Text.colorNegative("Requires a partner")
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(Requires a partner)>"
        es = ""
    }
    // context: rf_dynamic_duo_shuffle_skill.::inherit().getTooltip.ret.push().text
    {
        // text = "Partner: " + partner.getName()
        mode = "pattern"
        en = "Partner: <partner.getName()>"
        es = ""
    }
    // context: rf_dynamic_duo_shuffle_skill.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Swap places with your partner and put them next in the [turn|Concept.Turn] order"
        es = ""
    }
    // context: rf_dynamic_duo_shuffle_skill.::inherit().getTooltip.ret.push().text.::MSU.Text.colorNegative()
    {
        // text = ::MSU.Text.colorNegative("Requires your partner to be present on the battlefield")
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(Requires your partner to be present on the battlefield)>"
        es = ""
    }
    // context: rf_dynamic_duo_shuffle_skill.::inherit().getTooltip.ret.push().text.::MSU.Text.colorNegative()
    {
        // text = ::MSU.Text.colorNegative("Requires your partner to be next to you")
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(Requires your partner to be next to you)>"
        es = ""
    }
    // context: rf_dynamic_duo_shuffle_skill.::inherit().getTooltip.ret.push().text.::MSU.Text.colorNegative()
    {
        // text = ::MSU.Text.colorNegative("Cannot be used while rooted")
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(Cannot be used while rooted)>"
        es = ""
    }
    // context: rf_dynamic_duo_shuffle_skill.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString().::MSU.Text.colorNegative()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorNegative("Cannot be used more than once per [turn|Concept.Turn]"))
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(Cannot be used more than once per [turn|Concept.Turn])>"
        es = ""
    }
    // FILE: scripts\skills\actives\rf_en_garde_toggle_skill.nut
    // context: rf_en_garde_toggle_skill.::inherit().create.m.Name
    {
        en = "Toggle En Garde"
        es = "Alternar En guardia"
    }
    // context: rf_en_garde_toggle_skill.::inherit().create.m.Description.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Toggle your [$ $|Perk+perk_rf_en_garde] perk to be enabled or disabled."
        es = ""
    }
    // context: rf_en_garde_toggle_skill.::inherit().getTooltip.ret.push().text
    {
        // text = "Currently " + (this.m.IsOn ? ::MSU.Text.colorPositive("enabled") : ::MSU.Text.colorNegative("disabled"))
        mode = "pattern"
        en = "Currently <::MSU.Text.colorPositive(enabled)>"
        es = ""
    }
    // context: rf_en_garde_toggle_skill.::inherit().getTooltip.ret.push().text
    {
        // text = "Currently " + (this.m.IsOn ? ::MSU.Text.colorPositive("enabled") : ::MSU.Text.colorNegative("disabled"))
        mode = "pattern"
        en = "Currently <::MSU.Text.colorNegative(disabled)>"
        es = ""
    }
    // FILE: scripts\skills\actives\rf_encourage_skill.nut
    // context: rf_encourage_skill.::inherit().create.m.Name
    {
        en = "Encourage"
        es = "Alentar"
    }
    // context: rf_encourage_skill.::inherit().create.m.Description.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Encourage an ally to raise their current [Morale|Concept.Morale]. Cannot be used on [fleeing|Concept.Morale] or [$ $|Skill+stunned_effect] allies."
        es = ""
    }
    // context: rf_encourage_skill.::inherit().getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString().format()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(format("Trigger a positive [Morale Check|Concept.Morale] for the target with a bonus of %s%s of your [Resolve|Concept.Bravery]", ::MSU.Text.colorizePct(this.m.EncourageBonusFraction), actualResolveBonus))
        mode = "pattern"
        en = "Trigger a positive [Morale Check|Concept.Morale] for the target with a bonus of <::MSU.Text.colorizePct(this.m.EncourageBonusFraction)><actualResolveBonus> of your [Resolve|Concept.Bravery]"
        es = ""
    }
    // context: rf_encourage_skill.::inherit().getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Can only be used on characters who are of your faction and whose [morale|Concept.Morale] is lower than yours per tile of distance they are away"
        es = ""
    }
    // context: rf_encourage_skill.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Can only be used once per [turn|Concept.Turn]"
        es = ""
    }
    // FILE: scripts\skills\actives\rf_ethereal_bite_skill.nut
    // context: rf_ethereal_bite_skill.::inherit().create.m.Name
    {
        en = "Ethereal Bite"
        es = "Mordisco etéreo"
    }
    // context: rf_ethereal_bite_skill.::inherit().create.m.Description
    {
        en = "Gnaw at your victims' flesh, ignoring any physical obstruction."
        es = ""
    }
    // en = "Mangled"
    // en base_es
    // context: rf_ethereal_bite_skill.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Targets hit are inflicted with [$ $|Skill+rf_grave_chill_effect]"
        es = ""
    }
    // FILE: scripts\skills\actives\rf_flaming_arrows_skill.nut
    // context: rf_flaming_arrows_skill.::inherit().create.m.Name
    {
        en = "Flaming Arrow"
        es = "Flecha en llamas"
    }
    // context: rf_flaming_arrows_skill.::inherit().create.m.Description
    {
        en = "An arrow with a flammable load which does additional fire damage and lights the target tile on fire, but is unwieldy to shoot."
        es = ""
    }
    // context: rf_flaming_arrows_skill.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Will trigger a negative [morale check|Concept.MoraleCheck] for the character hit and all adjacent enemies"
        es = ""
    }
    // context: rf_flaming_arrows_skill.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("If a target is hit, will light the tile on fire for " + ::MSU.Text.colorNegative(2) + " [rounds|Concept.Round]")
        mode = "pattern"
        en = "If a target is hit, will light the tile on fire for <::MSU.Text.colorNegative(2)> [rounds|Concept.Round]"
        es = ""
    }
    // FILE: scripts\skills\actives\rf_follow_up_skill.nut
    // context: rf_follow_up_skill.::inherit().create.m.Description
    {
        en = "Prepare to attack any target in your attack range who gets hit by an ally."
        es = ""
    }
    // context: rf_follow_up_skill.::inherit().getTooltip.ret.push().text
    {
        // text = "The damage dealt is reduced by " + ::MSU.Text.colorNegative("30%") + " and by an additional " + ::MSU.Text.colorNegative("10%") + " for every next attack up to a maximum of " + ::MSU.Text.colorNegative("90%")
        mode = "pattern"
        en = "The damage dealt is reduced by <::MSU.Text.colorNegative(30%)> and by an additional <::MSU.Text.colorNegative(10%)> for every next attack up to a maximum of <::MSU.Text.colorNegative(90%)>"
        es = ""
    }
    // context: rf_follow_up_skill.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString().::MSU.Text.colorNegative()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorNegative("Cannot be used while [engaged|Concept.ZoneOfControl] in melee"))
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(Cannot be used while [engaged|Concept.ZoneOfControl] in melee)>"
        es = ""
    }
    // context: rf_follow_up_skill.::inherit().getTooltip.ret.push().text.::MSU.Text.colorNegative()
    {
        // text = ::MSU.Text.colorNegative("Only usable with Two-Handed Melee weapons")
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(Only usable with Two-Handed Melee weapons)>"
        es = ""
    }
    // FILE: scripts\skills\actives\rf_gain_ground_skill.nut
    // context: rf_gain_ground_skill.::inherit().create.m.Name
    {
        en = "Gain Ground"
        es = "Ganar terreno"
    }
    // context: rf_gain_ground_skill.::inherit().create.m.Description.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Keep going! Immediately after killing an adjacent target you may move into their tile ignoring [Zone of Control|Concept.ZoneOfControl]."
        es = ""
    }
    // context: rf_gain_ground_skill.::inherit().getCostString.ret
    {
        // local ret = "Costs " + (this.m.ActionPointCost == 0 ? "+0" : ::MSU.Text.colorizeValue(this.m.ActionPointCost, {AddSign = true, InvertColor = true})) + " [Action Points|Concept.ActionPoints] and builds ";
        en = "Costs +0 [Action Points|Concept.ActionPoints] and builds "
        es = ""
    }
    // context: rf_gain_ground_skill.::inherit().getCostString.ret
    {
        // local ret = "Costs " + (this.m.ActionPointCost == 0 ? "+0" : ::MSU.Text.colorizeValue(this.m.ActionPointCost, {AddSign = true, InvertColor = true})) + " [Action Points|Concept.ActionPoints] and builds ";
        mode = "pattern"
        en = "Costs <::MSU.Text.colorizeValue(this.m.ActionPointCost, {AddSign=true, InvertColor=true})> [Action Points|Concept.ActionPoints] and builds "
        es = ""
    }
    // context: rf_gain_ground_skill.::inherit().getTooltip.ret.push().text.::MSU.Text.colorNegative()
    {
        // text = ::MSU.Text.colorNegative("Can only be used immediately after killing an adjacent target")
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(Can only be used immediately after killing an adjacent target)>"
        es = ""
    }
    // FILE: scripts\skills\actives\rf_gouge_skill.nut
    // en = "Gouge"
    // en base_es
    // context: rf_gouge_skill.::inherit().create.m.Description.::Reforged.Mod.Tooltips.parseString()
    {
        en = "A well-placed gouging attack that is likely to inflict debilitating [injuries|Concept.InjuryTemporary]."
        es = ""
    }
    // en = "Cut down"
    // en base_es
    // context: rf_gouge_skill.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Has a " + ::MSU.Text.colorizeMult(injuryThresholdMult) + " lower [threshold|Concept.InjuryThreshold] to inflict [injuries|Concept.InjuryTemporary]")
        mode = "pattern"
        en = "Has a <::MSU.Text.colorizeMult(injuryThresholdMult)> lower [threshold|Concept.InjuryThreshold] to inflict [injuries|Concept.InjuryTemporary]"
        es = ""
    }
    // context: rf_gouge_skill.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Inflicts " + ::MSU.Text.colorPositive(this.m.BleedStacks) + " stacks of [$ $|Skill+bleeding_effect] when dealing at least " + ::MSU.Text.colorNegative(::Const.Combat.MinDamageToApplyBleeding) + " damage to [Hitpoints|Concept.Hitpoints]")
        mode = "pattern"
        en = "Inflicts <::MSU.Text.colorPositive(this.m.BleedStacks)> stacks of [$ $|Skill+bleeding_effect] when dealing at least <::MSU.Text.colorNegative(::Const.Combat.MinDamageToApplyBleeding)> damage to [Hitpoints|Concept.Hitpoints]"
        es = ""
    }
    // en = "Has <v:val_tag> chance to hit targets directly adjacent because the weapon is too unwieldy"
    // en base_es
    // FILE: scripts\skills\actives\rf_great_cleave_skill.nut
    // context: rf_great_cleave_skill.::inherit().create.m.Name
    {
        en = "Great Cleave"
        es = "Gran tajo"
    }
    // FILE: scripts\skills\actives\rf_halberd_impale_skill.nut
    // context: rf_halberd_impale_skill.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Has " + ::MSU.Text.colorizePct(this.m.DamageArmorMultAdd, {AddSign = true}) + " [armor effectiveness|Concept.CrushingDamage]")
        mode = "pattern"
        en = "Has <::MSU.Text.colorizePct(this.m.DamageArmorMultAdd, {AddSign=true})> [armor effectiveness|Concept.CrushingDamage]"
        es = ""
    }
    // FILE: scripts\skills\actives\rf_halberd_sunder_skill.nut
    // context: rf_halberd_sunder_skill.::inherit().create.m.Name
    {
        en = "Sunder"
        es = "Hendir"
    }
    // FILE: scripts\skills\actives\rf_heavy_cleave_skill.nut
    // context: rf_heavy_cleave_skill.::inherit().create.m.Name
    {
        en = "Heavy Cleave"
        es = "Tajo pesado"
    }
    // context: rf_heavy_cleave_skill.::inherit().create.m.Description.::Reforged.Mod.Tooltips.parseString()
    {
        en = "A large overhead cleaving attack that can inflict [$ $|Skill+bleeding_effect] wounds if there is no armor absorbing the blow and if the target is able to bleed at all."
        es = ""
    }
    // context: rf_heavy_cleave_skill.::inherit().getTooltip.entry.text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Inflicts 2 stacks of [$ $|Skill+bleeding_effect]"
        es = ""
    }
    // FILE: scripts\skills\actives\rf_hew_skill.nut
    // context: rf_hew_skill.::inherit().create.m.Name
    {
        en = "Hew"
        es = "Hendir"
    }
    // context: rf_hew_skill.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString().format()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(format("Has %s [Reach|Concept.Reach]", ::MSU.Text.colorizeValue(this.m.ReachAdd, {AddSign = true})))
        mode = "pattern"
        en = "Has <::MSU.Text.colorizeValue(this.m.ReachAdd, {AddSign=true})> [Reach|Concept.Reach]"
        es = ""
    }
    // FILE: scripts\skills\actives\rf_hold_steady_skill.nut
    // context: rf_hold_steady_skill.::inherit().create.m.Description
    {
        en = "Order your men to hold their ground!"
        es = ""
    }
    // context: rf_hold_steady_skill.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("You and your allies within " + ::MSU.Text.colorPositive(this.m.AllyDistanceMax) + " tiles gain the [$ $|Skill+rf_hold_steady_effect] effect for 2 [rounds|Concept.Round]")
        mode = "pattern"
        en = "You and your allies within <::MSU.Text.colorPositive(this.m.AllyDistanceMax)> tiles gain the [$ $|Skill+rf_hold_steady_effect] effect for 2 [rounds|Concept.Round]"
        es = ""
    }
    // context: rf_hold_steady_skill.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Will not affect allies who are [fleeing|Concept.Morale], [$ $|Skill+stunned_effect], or [$ $|Skill+sleeping_effect]"
        es = ""
    }
    // context: rf_hold_steady_skill.::inherit().getTooltip.ret.push().text
    {
        en = "Cannot be used more than once per battle (company-wide)"
        es = ""
    }
    // context: rf_hold_steady_skill.::inherit().getTooltip.ret.push().text.::MSU.Text.colorNegative()
    {
        // text = ::MSU.Text.colorNegative("Has already been used by the company in this battle")
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(Has already been used by the company in this battle)>"
        es = ""
    }
    // FILE: scripts\skills\actives\rf_hook_shield_skill.nut
    // context: rf_hook_shield_skill.::inherit().create.m.Name
    {
        en = "Hook Shield"
        es = "Enganchar escudo"
    }
    // context: rf_hook_shield_skill.::inherit().create.m.Description
    {
        en = "An attack specifically aimed at hooking an opponent's shield. Can only be used against targets that carry a shield. If successful, will reduce the efficacy of the target's shield."
        es = ""
    }
    // context: rf_hook_shield_skill.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Removes [$ $|Skill+shieldwall_effect] from the target. Otherwise applies the [$ $|Skill+rf_hooked_shield_effect] effect"
        es = ""
    }
    // context: rf_hook_shield_skill.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Once per [turn|Concept.Turn], the second successful use against the same target refunds all of its [Action Point|Concept.ActionPoints] cost"
        es = ""
    }
    // context: rf_hook_shield_skill.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Ignores the bonus to [Melee Defense|Concept.MeleeDefense] granted by shields and [$ $|Skill+shieldwall_effect]"
        es = ""
    }
    // context: rf_hook_shield_skill.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Cannot be used against a target using [$ $|Skill+shieldwall_effect] adjacent to an ally using [$ $|Skill+shieldwall_effect]"
        es = ""
    }
    // context: rf_hook_shield_skill.::inherit().onUse.::Tactical.EventLog.log()
    {
        // ::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(_user) + " hooks " + ::Const.UI.getColorizedEntityName(targetEntity) + "\'s shield removing their " + shieldWall.m.Name);
        mode = "pattern"
        en = "<::Const.UI.getColorizedEntityName(_user)> hooks <::Const.UI.getColorizedEntityName(targetEntity)>'s shield removing their <shieldWall.m.Name>"
        es = ""
    }
    // context: rf_hook_shield_skill.::inherit().onUse.::Tactical.EventLog.log()
    {
        // ::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(_user) + " hooks " + ::Const.UI.getColorizedEntityName(targetEntity) + "\'s shield");
        mode = "pattern"
        en = "<::Const.UI.getColorizedEntityName(_user)> hooks <::Const.UI.getColorizedEntityName(targetEntity)>'s shield"
        es = ""
    }
    // context: rf_hook_shield_skill.::inherit().onGetHitFactors._tooltip.push().text
    {
        en = "Refund Action Points on hit"
        es = ""
    }
    // FILE: scripts\skills\actives\rf_line_breaker_onslaught_skill.nut
    // context: rf_line_breaker_onslaught_skill.::inherit().create.m.Name
    {
        en = "Line Breaker (Onslaught)"
        es = "Rompelíneas (Embestida)"
    }
    // FILE: scripts\skills\actives\rf_line_breaker_skill.nut
    // context: rf_line_breaker_skill.::inherit().create.m.Description
    {
        en = "Push through the ranks of your enemies by knocking back a target and taking its place, all in one action."
        es = ""
    }
    // FILE: scripts\skills\actives\rf_move_under_cover_skill.nut
    // context: rf_move_under_cover_skill.::inherit().create.m.Name
    {
        en = "Move Under Cover"
        es = "Avanzar a cubierto"
    }
    // context: rf_move_under_cover_skill.::inherit().create.m.Description.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Use the cover provided by a shield-bearing ally to move 1 tile ignoring [Zone of Control|Concept.ZoneOfControl] and without triggering free attacks."
        es = ""
    }
    // FILE: scripts\skills\actives\rf_net_pull_skill.nut
    // context: rf_net_pull_skill.::inherit().create.m.Name
    {
        en = "Net Pull"
        es = "Tirar de la red"
    }
    // context: rf_net_pull_skill.::inherit().create.m.Description
    {
        en = "Use your net to pull a target close and ensnare them."
        es = ""
    }
    // context: rf_net_pull_skill.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Has a " + ::MSU.Text.colorPositive("100%") + " chance to [trap in net|Skill+net_effect] and [stagger|Skill+staggered_effect] on a hit")
        mode = "pattern"
        en = "Has a <::MSU.Text.colorPositive(100%)> chance to [trap in net|Skill+net_effect] and [stagger|Skill+staggered_effect] on a hit"
        es = ""
    }
    // context: rf_net_pull_skill.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "The target will lose the [$ $|Skill+shieldwall_effect], [$ $|Skill+spearwall_effect] and [$ $|Skill+riposte_effect] effects"
        es = ""
    }
    // context: rf_net_pull_skill.::inherit().getTooltip.ret.push().text
    {
        en = "Will expend the currently held net"
        es = ""
    }
    // context: rf_net_pull_skill.::inherit().onUse.::Tactical.EventLog.log()
    {
        // ::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(_user) + " pulls and nets " + ::Const.UI.getColorizedEntityName(_targetTile.getEntity()));
        mode = "pattern"
        en = "<::Const.UI.getColorizedEntityName(_user)> pulls and nets <::Const.UI.getColorizedEntityName(_targetTile.getEntity())>"
        es = ""
    }
    // FILE: scripts\skills\actives\rf_onslaught_skill.nut
    // context: rf_onslaught_skill.::inherit().create.m.Description
    {
        en = "Order your men to push through the enemy lines!"
        es = ""
    }
    // context: rf_onslaught_skill.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("You and your allies within " + ::MSU.Text.colorPositive(this.m.AllyDistanceMax) + " tiles gain the [$ $|Skill+rf_onslaught_effect] effect for 2 [rounds|Concept.Round]")
        mode = "pattern"
        en = "You and your allies within <::MSU.Text.colorPositive(this.m.AllyDistanceMax)> tiles gain the [$ $|Skill+rf_onslaught_effect] effect for 2 [rounds|Concept.Round]"
        es = ""
    }
    // FILE: scripts\skills\actives\rf_passing_step_skill.nut
    // context: rf_passing_step_skill.::inherit().create.m.Description
    {
        en = "Move around your opponents combining skillful footwork with the flow of your weapon's swings."
        es = ""
    }
    // context: rf_passing_step_skill.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Move to an adjacent tile ignoring [Zone of Control|Concept.ZoneOfControl]"
        es = ""
    }
    // context: rf_passing_step_skill.::inherit().getTooltip.damageTypeString
    {
        // local damageTypeString = this.m.RequiredDamageType == null ? " an attack" : " a " + ::Const.Damage.getDamageTypeName(this.m.RequiredDamageType).tolower() + " attack";
        en = " an attack"
        es = ""
    }
    // context: rf_passing_step_skill.::inherit().getTooltip.damageTypeString
    {
        // local damageTypeString = this.m.RequiredDamageType == null ? " an attack" : " a " + ::Const.Damage.getDamageTypeName(this.m.RequiredDamageType).tolower() + " attack";
        mode = "pattern"
        en = " a <::Const.Damage.getDamageTypeName(this.m.RequiredDamageType).tolower()> attack"
        es = ""
    }
    // context: rf_passing_step_skill.::inherit().getTooltip.weaponTypeString.format()
    {
        // local weaponTypeString = this.m.RequiredWeaponType == null ? "" : format(" from a %s%s", this.m.RequireOffhandFree ? "double-gripped or two-handed" : "", " " + ::Const.Items.getWeaponTypeName(this.m.RequiredWeaponType).tolower());
        mode = "pattern"
        en = " from a double-gripped or two-handed <::Const.Items.getWeaponTypeName(this.m.RequiredWeaponType).tolower()>"
        es = ""
    }
    // context: rf_passing_step_skill.::inherit().getTooltip.weaponTypeString.format()
    {
        // local weaponTypeString = this.m.RequiredWeaponType == null ? "" : format(" from a %s%s", this.m.RequireOffhandFree ? "double-gripped or two-handed" : "", " " + ::Const.Items.getWeaponTypeName(this.m.RequiredWeaponType).tolower());
        mode = "pattern"
        en = " from a  <::Const.Items.getWeaponTypeName(this.m.RequiredWeaponType).tolower()>"
        es = ""
    }
    // context: rf_passing_step_skill.::inherit().getTooltip.ret.push().text.::MSU.Text.colorNegative().format()
    {
        // text = ::MSU.Text.colorNegative(format("Requires%s%s", damageTypeString, weaponTypeString))
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(RequiresdamageTypeStringweaponTypeString)>"
        es = ""
    }
    // context: rf_passing_step_skill.::inherit().getTooltip.ret.push().text.::MSU.Text.colorNegative()
    {
        // text = ::MSU.Text.colorNegative("Can only be used on an empty tile adjacent to an enemy")
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(Can only be used on an empty tile adjacent to an enemy)>"
        es = ""
    }
    // context: rf_passing_step_skill.::inherit().getTooltip.ret.push().text.::MSU.Text.colorNegative()
    {
        // text = ::MSU.Text.colorNegative("Can only be used immediately after a successful attack")
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(Can only be used immediately after a successful attack)>"
        es = ""
    }
    // FILE: scripts\skills\actives\rf_pocket_sand_skill.nut
    // context: rf_pocket_sand_skill.::inherit().create.m.Name
    {
        en = "Throw Pocket Sand"
        es = "Lanzar arena de bolsillo"
    }
    // context: rf_pocket_sand_skill.::inherit().getTooltip.ret.push().text
    {
        // text = "Remaining uses: " + ::MSU.Text.colorNegative("0")
        mode = "pattern"
        en = "Remaining uses: <::MSU.Text.colorNegative(0)>"
        es = ""
    }
    // context: rf_pocket_sand_skill.::inherit().getTooltip.ret.push().text
    {
        // text = "Remaining uses: " + ::MSU.Text.colorPositive(this.getRemainingUses())
        mode = "pattern"
        en = "Remaining uses: <::MSU.Text.colorPositive(this.getRemainingUses())>"
        es = ""
    }
    // context: rf_pocket_sand_skill.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "You have one use for each empty [bag slot|Concept.BagSlots] that you start the battle with"
        es = ""
    }
    // FILE: scripts\skills\actives\rf_pummel_skill.nut
    // en = "Pummel"
    // en base_es
    // context: rf_pummel_skill.::inherit().create.m.Description
    {
        en = "Use a heavy attack to knock back your target and take their place, all in one action."
        es = ""
    }
    // en = "Crushed"
    // en base_es
    // context: rf_pummel_skill.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "[Staggers|Skill+staggered_effect] the target on a hit"
        es = ""
    }
    // context: rf_pummel_skill.::inherit().getTooltip.ret.push().text.::MSU.Text.colorNegative()
    {
        // text = ::MSU.Text.colorNegative("Cannot be used while Rooted")
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(Cannot be used while Rooted)>"
        es = ""
    }
    // FILE: scripts\skills\actives\rf_sanguine_curse_skill.nut
    // context: rf_sanguine_curse_skill.::inherit().create.m.Name
    {
        en = "Sanguine Curse"
        es = "Maldición sanguínea"
    }
    // context: rf_sanguine_curse_skill.::inherit().create.m.Description.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Apply a curse that drains the target of their [Hitpoints|Concept.Hitpoints] and [Stamina|Concept.Fatigue]."
        es = ""
    }
    // context: rf_sanguine_curse_skill.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "The target is inflicted with [$ $|Skill+rf_sanguine_curse_effect]"
        es = ""
    }
    // context: rf_sanguine_curse_skill.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Only a single [$ $|Skill+rf_sanguine_curse_effect] can be active at any time"
        es = ""
    }
    // FILE: scripts\skills\actives\rf_schrat_small_root_skill.nut
    // en = "Root"
    // en base_es
    // context: rf_schrat_small_root_skill.::inherit().create.m.Description
    {
        en = "Envelop an enemy with your body and limbs to pin them in place."
        es = ""
    }
    // context: rf_schrat_small_root_skill.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Will apply the [$ $|Skill+rooted_effect] effect on the target"
        es = ""
    }
    // context: rf_schrat_small_root_skill.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "You will die upon using this skill"
        es = ""
    }
    // context: rf_schrat_small_root_skill.::inherit().onUse.::Tactical.EventLog.log()
    {
        // ::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(_user) + " has rooted " + ::Const.UI.getColorizedEntityName(targetEntity));
        mode = "pattern"
        en = "<::Const.UI.getColorizedEntityName(_user)> has rooted <::Const.UI.getColorizedEntityName(targetEntity)>"
        es = ""
    }
    // FILE: scripts\skills\actives\rf_shield_bash_skill.nut
    // en = "Shield Bash"
    // en base_es
    // context: rf_shield_bash_skill.::inherit().create.m.Description
    {
        en = "Bash your shield into your opponent to push them off balance and disorient them."
        es = ""
    }
    // context: rf_shield_bash_skill.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Will [daze|Skill+dazed_effect] the target on a hit"
        es = ""
    }
    // context: rf_shield_bash_skill.::inherit().onUse.::Tactical.EventLog.log()
    {
        // ::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(_user) + " has dazed " + ::Const.UI.getColorizedEntityName(targetEntity));
        mode = "pattern"
        en = "<::Const.UI.getColorizedEntityName(_user)> has dazed <::Const.UI.getColorizedEntityName(targetEntity)>"
        es = ""
    }
    // FILE: scripts\skills\actives\rf_sling_item_dummy_skill.nut
    // context: rf_sling_item_dummy_skill.::inherit().create.m.Name
    {
        en = "Sling Item"
        es = "Lanzar objeto con honda"
    }
    // context: rf_sling_item_dummy_skill.::inherit().create.m.Description
    {
        en = "Propel utility items from your bag, e.g. bombs, pots and flasks, using your sling."
        es = ""
    }
    // context: rf_sling_item_dummy_skill.::inherit().getTooltip.ret.push().text
    {
        en = "Has a range equal to the range of your equipped sling"
        es = ""
    }
    // FILE: scripts\skills\actives\rf_sprint_skill.nut
    // context: rf_sprint_skill.::inherit().create.m.Name
    {
        en = "Sprint"
        es = "Carrera"
    }
    // context: rf_sprint_skill.::inherit().create.m.Description
    {
        en = "Get to your destination as fast as possible!"
        es = ""
    }
    // context: rf_sprint_skill.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Gain the [$ $|Skill+rf_sprint_effect] effect"
        es = ""
    }
    // FILE: scripts\skills\actives\rf_sword_thrust_skill.nut
    // context: rf_sword_thrust_skill.::inherit().create.m.Name
    {
        en = "Sword Thrust"
        es = "Punzada de espada"
    }
    // context: rf_sword_thrust_skill.::inherit().create.m.Description
    {
        en = "A well placed thrust attack targeted at the gaps in the target's armor. Hard to hit, but can bypass the target's armor advantage."
        es = ""
    }
    // en = "Impaled"
    // en base_es
    // FILE: scripts\skills\actives\rf_swordmaster_active_abstract.nut
    // context: rf_swordmaster_active_abstract.::inherit().addEnabledTooltip._tooltip.push().text.::MSU.Text.colorNegative()
    {
        // text = ::MSU.Text.colorNegative("Requires a sword")
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(Requires a sword)>"
        es = ""
    }
    // FILE: scripts\skills\actives\rf_swordmaster_charge_skill.nut
    // context: rf_swordmaster_charge_skill.::inherit().create.m.Name
    {
        en = "Juggernaut Charge"
        es = "Carga arrolladora"
    }
    // context: rf_swordmaster_charge_skill.::inherit().create.m.Description
    {
        en = "Unleash the juggernaut! Rush towards your opponents - closing the gap quickly - and perform a devastating attack."
        es = ""
    }
    // context: rf_swordmaster_charge_skill.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Immediately gain the [$ $|Skill+indomitable_effect] effect"
        es = ""
    }
    // context: rf_swordmaster_charge_skill.::inherit().getTooltip.ret.push().text
    {
        // text = "Will move to the targeted tile and attack a random adjacent enemy dealing " + ::MSU.Text.colorPositive((this.m.DamageMultBonus * 100) + "%") + " more damage"
        mode = "pattern"
        en = "Will move to the targeted tile and attack a random adjacent enemy dealing <::MSU.Text.colorPositive(this.m.DamageMultBonus*100 + %)> more damage"
        es = ""
    }
    // context: rf_swordmaster_charge_skill.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Will [stagger|Skill+staggered_effect] all enemies adjacent to the target tile"
        es = ""
    }
    // context: rf_swordmaster_charge_skill.::inherit().getTooltip.ret.push().text.::MSU.Text.colorNegative()
    {
        // text = ::MSU.Text.colorNegative("Requires a two-handed non-fencing sword")
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(Requires a two-handed non-fencing sword)>"
        es = ""
    }
    // context: rf_swordmaster_charge_skill.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString().::MSU.Text.colorNegative()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorNegative("Not usable when [engaged|Concept.ZoneOfControl] in melee"))
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(Not usable when [engaged|Concept.ZoneOfControl] in melee)>"
        es = ""
    }
    // context: rf_swordmaster_charge_skill.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString().::MSU.Text.colorNegative()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorNegative("Cannot be used when rooted"))
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(Cannot be used when rooted)>"
        es = ""
    }
    // en = "<actor:str_tag> charges and is repelled"
    // en base_es
    // context: rf_swordmaster_charge_skill.::inherit().onTeleportDone.::Tactical.EventLog.log()
    {
        // ::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(_entity) + " charges and attacks " + ::Const.UI.getColorizedEntityName(victim) + " while staggering adjacent targets");
        mode = "pattern"
        en = "<::Const.UI.getColorizedEntityName(_entity)> charges and attacks <::Const.UI.getColorizedEntityName(victim)> while staggering adjacent targets"
        es = ""
    }
    // en = "<actor:str_tag> charges"
    // en base_es
    // FILE: scripts\skills\actives\rf_swordmaster_kick_skill.nut
    // context: rf_swordmaster_kick_skill.::inherit().create.m.Name
    {
        en = "Kick"
        es = "Patada"
    }
    // context: rf_swordmaster_kick_skill.::inherit().create.m.Description
    {
        en = "Kick an enemy, knocking them back and putting them off balance!"
        es = ""
    }
    // context: rf_swordmaster_kick_skill.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Will [stagger|Skill+staggered_effect] the target"
        es = ""
    }
    // context: rf_swordmaster_kick_skill.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Perform a free " + ::Reforged.NestedTooltips.getNestedSkillName(this.getContainer().getAttackOfOpportunity()) + " on the target")
        mode = "pattern"
        en = "Perform a free <::Reforged.NestedTooltips.getNestedSkillName(this.getContainer().getAttackOfOpportunity())> on the target"
        es = ""
    }
    // context: rf_swordmaster_kick_skill.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "If the attack is successful, the target is pushed back a tile and loses the [$ $|Skill+shieldwall_effect], [$ $|Skill+spearwall_effect] and [$ $|Skill+riposte_effect] effects"
        es = ""
    }
    // context: rf_swordmaster_kick_skill.::inherit().onUse.::Tactical.EventLog.log()
    {
        // ::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(_user) + " has kicked and staggered " + ::Const.UI.getColorizedEntityName(target));
        mode = "pattern"
        en = "<::Const.UI.getColorizedEntityName(_user)> has kicked and staggered <::Const.UI.getColorizedEntityName(target)>"
        es = ""
    }
    // FILE: scripts\skills\actives\rf_swordmaster_push_through_skill.nut
    // context: rf_swordmaster_push_through_skill.::inherit().create.m.Name
    {
        en = "Push Through"
        es = "Abrirse paso"
    }
    // context: rf_swordmaster_push_through_skill.::inherit().create.m.Description
    {
        en = "Use your muscle and grappling skills to knock back a target and take their place, all in one action."
        es = ""
    }
    // context: rf_swordmaster_push_through_skill.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "If the attack is successful, automatically use [$ $|Skill+line_breaker] for free on the target"
        es = ""
    }
    // context: rf_swordmaster_push_through_skill.::inherit().onUse.::Tactical.EventLog.log()
    {
        // ::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(_user) + " has pushed through and staggered " + ::Const.UI.getColorizedEntityName(target));
        mode = "pattern"
        en = "<::Const.UI.getColorizedEntityName(_user)> has pushed through and staggered <::Const.UI.getColorizedEntityName(target)>"
        es = ""
    }
    // FILE: scripts\skills\actives\rf_swordmaster_stance_abstract_skill.nut
    // context: rf_swordmaster_stance_abstract_skill.::inherit().getTooltip.ret.push().text
    {
        // text = "Currently Active: " + (this.m.IsOn ? ::MSU.Text.colorPositive("Yes") : ::MSU.Text.colorNegative("No"))
        mode = "pattern"
        en = "Currently Active: <::MSU.Text.colorPositive(Yes)>"
        es = ""
    }
    // context: rf_swordmaster_stance_abstract_skill.::inherit().getTooltip.ret.push().text
    {
        // text = "Currently Active: " + (this.m.IsOn ? ::MSU.Text.colorPositive("Yes") : ::MSU.Text.colorNegative("No"))
        mode = "pattern"
        en = "Currently Active: <::MSU.Text.colorNegative(No)>"
        es = ""
    }
    // FILE: scripts\skills\actives\rf_swordmaster_stance_half_swording_skill.nut
    // context: rf_swordmaster_stance_half_swording_skill.::inherit().create.m.Name
    {
        en = "Stance: Half Swording"
        es = "Postura: Media espada"
    }
    // context: rf_swordmaster_stance_half_swording_skill.::inherit().create.m.Description
    {
        en = "Switch to a half-sword grip to allow for precise piercing attacks through your target's armor."
        es = ""
    }
    // context: rf_swordmaster_stance_half_swording_skill.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString().::MSU.Text.colorNegative()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorNegative("Removes") + " all attack skills from the currently equipped sword and adds the [$ $|Skill+stab] and [$ $|Skill+puncture] skills. The Stab skill deals " + ::MSU.Text.colorNegative("50%") + " reduced damage")
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(Removes)> all attack skills from the currently equipped sword and adds the [$ $|Skill+stab] and [$ $|Skill+puncture] skills. The Stab skill deals <::MSU.Text.colorNegative(50%)> reduced damage"
        es = ""
    }
    // context: rf_swordmaster_stance_half_swording_skill.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Lose " + ::MSU.Text.colorNegative("half") + " of your weapon\'s [Reach|Concept.Reach]")
        mode = "pattern"
        en = "Lose <::MSU.Text.colorNegative(half)> of your weapon's [Reach|Concept.Reach]"
        es = ""
    }
    // context: rf_swordmaster_stance_half_swording_skill.::inherit().getTooltip.ret.push().text.::MSU.Text.colorNegative()
    {
        // text = ::MSU.Text.colorNegative("Requires a two-handed sword or a one-handed sword with the offhand free")
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(Requires a two-handed sword or a one-handed sword with the offhand free)>"
        es = ""
    }
    // FILE: scripts\skills\actives\rf_swordmaster_stance_meisterhau_skill.nut
    // context: rf_swordmaster_stance_meisterhau_skill.::inherit().create.m.Name
    {
        en = "Stance: Meisterhau"
        es = "Postura: Meisterhau"
    }
    // context: rf_swordmaster_stance_meisterhau_skill.::inherit().create.m.Description
    {
        en = "Readying yourself for the master strikes known as the Meisterhäu allows you to strike and defend at the same time."
        es = ""
    }
    // context: rf_swordmaster_stance_meisterhau_skill.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Triggering [$ $|Skill+perk_rf_en_garde] no longer requires any remaining [Fatigue|Concept.Fatigue]"
        es = ""
    }
    // context: rf_swordmaster_stance_meisterhau_skill.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Gain the [$ $|Skill+rf_swordmaster_kick_skill], [$ $|Skill+rf_swordmaster_tackle_skill] and [$ $|Skill+rf_swordmaster_push_through_skill] skills"
        es = ""
    }
    // FILE: scripts\skills\actives\rf_swordmaster_stance_reverse_grip_skill.nut
    // context: rf_swordmaster_stance_reverse_grip_skill.::inherit().create.m.Name
    {
        en = "Stance: Reverse Grip"
        es = "Postura: Agarre invertido"
    }
    // context: rf_swordmaster_stance_reverse_grip_skill.::inherit().create.m.Description
    {
        en = "Grab your sword in a reverse grip to use it like a mace."
        es = ""
    }
    // context: rf_swordmaster_stance_reverse_grip_skill.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString().::MSU.Text.colorNegative()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorNegative("Removes") + " all skills from the currently equipped sword and " + ::MSU.Text.colorPositive("adds") + " the [$ $|Skill+bash] and [$ $|Skill+knock_out] or the [$ $|Skill+cudgel_skill] and [$ $|Skill+strike_down_skill] skills for one-handed and two-handed swords respectively")
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(Removes)> all skills from the currently equipped sword and <::MSU.Text.colorPositive(adds)> the [$ $|Skill+bash] and [$ $|Skill+knock_out] or the [$ $|Skill+cudgel_skill] and [$ $|Skill+strike_down_skill] skills for one-handed and two-handed swords respectively"
        es = ""
    }
    // context: rf_swordmaster_stance_reverse_grip_skill.::inherit().getTooltip.skillsString
    {
        // local skillsString = this.getContainer().getActor().getMainhandItem().isItemType(::Const.Items.ItemType.TwoHanded) ? "[$ $|Skill+cudgel_skill] and [$ $|Skill+strike_down_skill]" : "[$ $|Skill+bash] and [$ $|Skill+knock_out]";
        en = "[$ $|Skill+cudgel_skill] and [$ $|Skill+strike_down_skill]"
        es = ""
    }
    // context: rf_swordmaster_stance_reverse_grip_skill.::inherit().getTooltip.skillsString
    {
        // local skillsString = this.getContainer().getActor().getMainhandItem().isItemType(::Const.Items.ItemType.TwoHanded) ? "[$ $|Skill+cudgel_skill] and [$ $|Skill+strike_down_skill]" : "[$ $|Skill+bash] and [$ $|Skill+knock_out]";
        en = "[$ $|Skill+bash] and [$ $|Skill+knock_out]"
        es = ""
    }
    // context: rf_swordmaster_stance_reverse_grip_skill.::inherit().getTooltip.ret.push().text.::MSU.Text.colorNegative()
    {
        // text = ::MSU.Text.colorNegative("Removes") + " all skills from the currently equipped sword and adds the " + ::Reforged.Mod.Tooltips.parseString(skillsString) + " skills"
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(Removes)> all skills from the currently equipped sword and adds the <::Reforged.Mod.Tooltips.parseString(skillsString)> skills"
        es = ""
    }
    // context: rf_swordmaster_stance_reverse_grip_skill.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Gain the [$ $|Perk+perk_rf_concussive_strikes] perk"
        es = ""
    }
    // context: rf_swordmaster_stance_reverse_grip_skill.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Lose " + ::MSU.Text.colorNegative("one-third") + " of your weapon\'s [Reach|Concept.Reach]")
        mode = "pattern"
        en = "Lose <::MSU.Text.colorNegative(one-third)> of your weapon's [Reach|Concept.Reach]"
        es = ""
    }
    // FILE: scripts\skills\actives\rf_swordmaster_tackle_skill.nut
    // context: rf_swordmaster_tackle_skill.::inherit().create.m.Name
    {
        en = "Tackle"
        es = "Placaje"
    }
    // context: rf_swordmaster_tackle_skill.::inherit().create.m.Description
    {
        en = "Tackle an enemy with sheer force and skill, switching places with them."
        es = ""
    }
    // context: rf_swordmaster_tackle_skill.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "If the attack is successful, [$ $|Skill+stunned_effect] and exchange positions with the target"
        es = ""
    }
    // context: rf_swordmaster_tackle_skill.::inherit().onUse.::Tactical.EventLog.log()
    {
        // ::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(_user) + " has tackled and stunned " + ::Const.UI.getColorizedEntityName(target));
        mode = "pattern"
        en = "<::Const.UI.getColorizedEntityName(_user)> has tackled and stunned <::Const.UI.getColorizedEntityName(target)>"
        es = ""
    }
    // FILE: scripts\skills\actives\rf_take_aim_skill.nut
    // context: rf_take_aim_skill.::inherit().create.m.Name
    {
        en = "Take Aim"
        es = "Apuntar"
    }
    // context: rf_take_aim_skill.::inherit().create.m.Description
    {
        en = "Put additional effort into getting a better aim to hit targets behind cover with a Crossbow or to reach farther targets with a Handgonne."
        es = ""
    }
    // context: rf_take_aim_skill.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Gain the [$ $|Skill+rf_take_aim_effect] effect"
        es = ""
    }
    // context: rf_take_aim_skill.::inherit().getTooltip.ret.push().text.::MSU.Text.colorNegative()
    {
        // text = ::MSU.Text.colorNegative("Requires a loaded weapon")
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(Requires a loaded weapon)>"
        es = ""
    }
    // FILE: scripts\skills\actives\rf_throw_grave_chill_bomb_skill.nut
    // context: rf_throw_grave_chill_bomb_skill.::inherit().create.m.Name
    {
        en = "Throw Gravedust Pot"
        es = "Lanzar olla de polvo de tumba"
    }
    // context: rf_throw_grave_chill_bomb_skill.::inherit().create.m.Description
    {
        en = "Throw a fragile pot filled with nefarious dust towards a target, where it will shatter and release its contents. The dust will affect any target who inhales it - friend and foe alike."
        es = ""
    }
    // context: rf_throw_grave_chill_bomb_skill.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Inflicts the target with [$ $|Skill+rf_grave_chill_effect]"
        es = ""
    }
    // en = "Has a <v:val_tag> chance to hit bystanders at the same or lower height level as well"
    // en base_es
    // context: rf_throw_grave_chill_bomb_skill.::inherit().getTooltip.ret.push().text
    {
        en = "Does not affect targets who are undead or immune to poison"
        es = ""
    }
    // FILE: scripts\skills\actives\rf_vampire_bite_skill.nut
    // en = "Bite"
    // en base_es
    // context: rf_vampire_bite_skill.::inherit().create.m.Description
    {
        en = "Use your fangs to bite into and feed on your target."
        es = ""
    }
    // en = "Bitten"
    // en base_es
    // context: rf_vampire_bite_skill.::inherit().getTooltip.ret.push().text
    {
        // text = "Has " + ::MSU.Text.colorizeValue(this.m.ChanceToHitHeadAdd, {AddSign = true}) + " chance to hit the head"
        mode = "pattern"
        en = "Has <::MSU.Text.colorizeValue(this.m.ChanceToHitHeadAdd, {AddSign=true})> chance to hit the head"
        es = ""
    }
    // FILE: scripts\skills\actives\rf_wail_skill.nut
    // context: rf_wail_skill.::inherit().create.m.Name
    {
        en = "Wail"
        es = "Gemido"
    }
    // context: rf_wail_skill.::inherit().create.m.Description
    {
        en = "Unleash your inner turmoil as an agonizing wail."
        es = ""
    }
    // context: rf_wail_skill.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString().format()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(format("Trigger a negative [morale check|Concept.Morale] for all enemies within %i tiles, with a stacking penalty of %s [Resolve|Concept.Bravery] for each tile the target is closer to you", this.getMaxRange(), ::MSU.Text.colorizeValue(this.m.MoraleCheckDifficultyPerTile, {AddSign = true})))
        mode = "pattern"
        en = "Trigger a negative [morale check|Concept.Morale] for all enemies within <this.getMaxRange()> tiles, with a stacking penalty of <::MSU.Text.colorizeValue(this.m.MoraleCheckDifficultyPerTile, {AddSign=true})> [Resolve|Concept.Bravery] for each tile the target is closer to you"
        es = ""
    }
    // context: rf_wail_skill.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString().format()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(format("Targets who lose [morale|Concept.Morale] due to this are afflicted with [Grieving Malaise|Skill+rf_grieving_malaise_effect]"))
        en = "Targets who lose [morale|Concept.Morale] due to this are afflicted with [Grieving Malaise|Skill+rf_grieving_malaise_effect]"
        es = ""
    }
    // FILE: scripts\skills\backgrounds\rf_old_swordmaster_background.nut
    // context: rf_old_swordmaster_background.::inherit().create.m.Name
    {
        en = "Old Swordmaster"
        es = "Viejo maestro espadachín"
    }
    // FILE: scripts\skills\backgrounds\rf_renowned_swordmaster_background.nut
    // context: rf_renowned_swordmaster_background.::inherit().create.m.Name
    {
        en = "Renowned Swordmaster"
        es = "Maestro espadachín renombrado"
    }
    // en = "the Legend"
    // en base_es
    // en = "the Master"
    // en base_es
    // FILE: scripts\skills\effects\return_favor_effect.nut
    // en = "Return Favor"
    // en base_es
    // context: return_favor_effect.::inherit().create.m.Description
    {
        en = "This character will return any missed melee attacks from adjacent attackers with a jolting bash."
        es = ""
    }
    // context: return_favor_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Any adjacent attacker who misses a melee attack against this character has a " + ::MSU.Text.colorPositive(this.m.StunChance + "%") + " chance to be [$ $|Skill+stunned_effect], " + ::MSU.Text.colorPositive(this.m.DazeChance + "%") + " chance to be [$ $|Skill+dazed_effect] and " + ::MSU.Text.colorPositive(this.m.StaggerChance + "%") + " chance to be [$ $|Skill+staggered_effect]")
        mode = "pattern"
        en = "Any adjacent attacker who misses a melee attack against this character has a <::MSU.Text.colorPositive(this.m.StunChance + %)> chance to be [$ $|Skill+stunned_effect], <::MSU.Text.colorPositive(this.m.DazeChance + %)> chance to be [$ $|Skill+dazed_effect] and <::MSU.Text.colorPositive(this.m.StaggerChance + %)> chance to be [$ $|Skill+staggered_effect]"
        es = ""
    }
    // context: return_favor_effect.::inherit().getTooltip.ret.push().text.::MSU.Text.colorNegative()
    {
        // text = ::MSU.Text.colorNegative("Requires being unarmed or armed with a melee weapon")
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(Requires being unarmed or armed with a melee weapon)>"
        es = ""
    }
    // context: return_favor_effect.::inherit().onMissed.::Tactical.EventLog.log()
    {
        // ::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(actor) + " has stunned " + ::Const.UI.getColorizedEntityName(_attacker) + " for one turn");
        mode = "pattern"
        en = "<::Const.UI.getColorizedEntityName(actor)> has stunned <::Const.UI.getColorizedEntityName(_attacker)> for one turn"
        es = ""
    }
    // context: return_favor_effect.::inherit().onMissed.::Tactical.EventLog.log()
    {
        // ::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(actor) + " has dazed " + ::Const.UI.getColorizedEntityName(_attacker) + " for one turn");
        mode = "pattern"
        en = "<::Const.UI.getColorizedEntityName(actor)> has dazed <::Const.UI.getColorizedEntityName(_attacker)> for one turn"
        es = ""
    }
    // context: return_favor_effect.::inherit().onMissed.::Tactical.EventLog.log()
    {
        // ::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(actor) + " has staggered " + ::Const.UI.getColorizedEntityName(_attacker) + " for one turn");
        mode = "pattern"
        en = "<::Const.UI.getColorizedEntityName(actor)> has staggered <::Const.UI.getColorizedEntityName(_attacker)> for one turn"
        es = ""
    }
    // FILE: scripts\skills\effects\rf_anatomist_potion_effect.nut
    // en = "Further mutations will cause a longer period of sickness"
    // en base_es
    // FILE: scripts\skills\effects\rf_arrow_to_the_knee_debuff_effect.nut
    // context: rf_arrow_to_the_knee_debuff_effect.::inherit().create.m.Name
    {
        en = "Took an Arrow to the Knee"
        es = ""
    }
    // context: rf_arrow_to_the_knee_debuff_effect.::inherit().create.m.Description
    {
        en = "This character used to move around freely like you, but then he took arrow to the knee."
        es = ""
    }
    // context: rf_arrow_to_the_knee_debuff_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorNegative(this.m.MovementAPCostAdditional) + " additional [Action Points|Concept.ActionPoints] per tile moved")
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(this.m.MovementAPCostAdditional)> additional [Action Points|Concept.ActionPoints] per tile moved"
        es = ""
    }
    // FILE: scripts\skills\effects\rf_banshee_potion_effect.nut
    // context: rf_banshee_potion_effect.::inherit().create.m.Name
    {
        en = "Serene Mind"
        es = "Mente serena"
    }
    // context: rf_banshee_potion_effect.::inherit().create.m.Description
    {
        en = "This character's humors are exceptionally stable allowing the mind to reflexively resist fear or grief while being highly attuned to positive emotions. Occasionally, they are observed tilting their head in a vacant trance captivated by a faint ringing in their skull."
        es = ""
    }
    // context: rf_banshee_potion_effect.::inherit().getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeValue(this.m.RerollMoraleChance, {AddSign = true, AddPercent = true}) + " chance to reroll failed [morale checks|Concept.Morale]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeValue(this.m.RerollMoraleChance, {AddSign=true, AddPercent=true})> chance to reroll failed [morale checks|Concept.Morale]"
        es = ""
    }
    // context: rf_banshee_potion_effect.::inherit().getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Counters all effects that prevent reaching Confident [morale|Concept.Morale]"
        es = ""
    }
    // context: rf_banshee_potion_effect.::inherit().getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Removes [$ $|Skill+dastard_trait] and [$ $|Skill+insecure_trait]"
        es = ""
    }
    // FILE: scripts\skills\effects\rf_barrow_chant_debuff_effect.nut
    // context: rf_barrow_chant_debuff_effect.::inherit().create.m.Name
    {
        en = "Affected by Barrow Chant"
        es = "Afectado por el canto del túmulo"
    }
    // context: rf_barrow_chant_debuff_effect.::inherit().create.m.Description
    {
        en = "This character's ears are ringing with a chant full of dread."
        es = ""
    }
    // context: rf_barrow_chant_debuff_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Cannot be [Confident|Concept.Morale]"
        es = ""
    }
    // context: rf_barrow_chant_debuff_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Deal " + ::MSU.Text.colorizeMultWithText(1.0 + this.m.DamageMultPerMoraleStateAdd) + " damage per [morale|Concept.Morale] state below Confident")
        mode = "pattern"
        en = "Deal <::MSU.Text.colorizeMultWithText(1.0 + this.m.DamageMultPerMoraleStateAdd)> damage per [morale|Concept.Morale] state below Confident"
        es = ""
    }
    // context: rf_barrow_chant_debuff_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Deal " + ::MSU.Text.colorizeMultWithText(damageMult) + " damage")
        mode = "pattern"
        en = "Deal <::MSU.Text.colorizeMultWithText(damageMult)> damage"
        es = ""
    }
    // FILE: scripts\skills\effects\rf_barrow_chant_effect.nut
    // context: rf_barrow_chant_effect.::inherit().create.m.Name
    {
        en = "Barrow Chant"
        es = "Canto del túmulo"
    }
    // context: rf_barrow_chant_effect.::inherit().create.m.Description
    {
        en = "A low dreadful chant that appeases the dead but drags at the spirit of the living, choking off any surge of confidence."
        es = ""
    }
    // context: rf_barrow_chant_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Enemies on the battlefield cannot be [Confident|Concept.Morale]"
        es = ""
    }
    // context: rf_barrow_chant_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Affected enemies deal " + ::MSU.Text.colorizeMultWithText(1.0 + debuff.m.DamageMultPerMoraleStateAdd) + " damage for each morale state below [Confident|Concept.Morale]")
        mode = "pattern"
        en = "Affected enemies deal <::MSU.Text.colorizeMultWithText(1.0 + debuff.m.DamageMultPerMoraleStateAdd)> damage for each morale state below [Confident|Concept.Morale]"
        es = ""
    }
    // context: rf_barrow_chant_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Upon your death each allied Barrowkin has an individual " + ::MSU.Text.colorizeValue(this.m.RestlessnessChance, {AddPercent = true}) + " chance to become [$ $|Skill+rf_draugr_restless_effect]")
        mode = "pattern"
        en = "Upon your death each allied Barrowkin has an individual <::MSU.Text.colorizeValue(this.m.RestlessnessChance, {AddPercent=true})> chance to become [$ $|Skill+rf_draugr_restless_effect]"
        es = ""
    }
    // FILE: scripts\skills\effects\rf_bearded_blade_effect.nut
    // context: rf_bearded_blade_effect.::inherit().create.m.Description
    {
        en = "This character is prepared to use the axe's bearded blade to disarm an opponent."
        es = ""
    }
    // context: rf_bearded_blade_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "The next attack has a chance equal to the hit chance to [disarm|Skill+disarmed_effect] the opponent"
        es = ""
    }
    // context: rf_bearded_blade_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Until your next [turn|Concept.Turn], every attack missed against you has a chance to [disarm|Skill+disarmed_effect] the attacker equal to the miss chance"
        es = ""
    }
    // context: rf_bearded_blade_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Will expire upon attacking or successfully [disarming|Skill+disarmed_effect] an opponent, or swapping your weapon"
        es = ""
    }
    // context: rf_bearded_blade_effect.::inherit().__disarmEntity.::Tactical.EventLog.log()
    {
        // ::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(this.getContainer().getActor()) + " has disarmed " + ::Const.UI.getColorizedEntityName(_entity) + " for " + effect.m.TurnsLeft + " turn(s)");
        mode = "pattern"
        en = "<::Const.UI.getColorizedEntityName(this.getContainer().getActor())> has disarmed <::Const.UI.getColorizedEntityName(_entity)> for <effect.m.TurnsLeft> turn(s)"
        es = ""
    }
    // FILE: scripts\skills\effects\rf_between_the_eyes_effect.nut
    // context: rf_between_the_eyes_effect.::inherit().create.m.Description
    {
        en = "This character is prepared to land his next attack right between the target's eyes."
        es = ""
    }
    // context: rf_between_the_eyes_effect.::inherit().getTooltip.chanceStr
    {
        // chanceStr = "chance equal to " + ::MSU.Text.colorizePct(this.m.MeleeSkillToHeadshotChancePct) + " of [Melee Skill|Concept.MeleeSkill]"
        mode = "pattern"
        en = "chance equal to <::MSU.Text.colorizePct(this.m.MeleeSkillToHeadshotChancePct)> of [Melee Skill|Concept.MeleeSkill]"
        es = ""
    }
    // context: rf_between_the_eyes_effect.::inherit().getTooltip.chanceStr
    {
        // chanceStr = ::MSU.Text.colorizeValue(this.getHeadshotChanceAdd(), {AddSign = true, AddPercent = true}) + " chance"
        mode = "pattern"
        en = "<::MSU.Text.colorizeValue(this.getHeadshotChanceAdd(), {AddSign=true, AddPercent=true})> chance"
        es = ""
    }
    // context: rf_between_the_eyes_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("The next melee attack has a " + chanceStr + " to hit the head and deals " + ::MSU.Text.colorizeMultWithText(this.m.HeadshotDamageMult) + " damage on a such a hit")
        mode = "pattern"
        en = "The next melee attack has a <chanceStr> to hit the head and deals <::MSU.Text.colorizeMultWithText(this.m.HeadshotDamageMult)> damage on a such a hit"
        es = ""
    }
    // context: rf_between_the_eyes_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Will expire upon [waiting|Concept.Wait] or ending your [turn|Concept.Turn]"
        es = ""
    }
    // FILE: scripts\skills\effects\rf_bone_platings_effect.nut
    // en = "Bone Plating"
    // en base_es
    // context: rf_bone_platings_effect.::inherit().create.m.Description
    {
        en = "Completely absorbs the next hit to the body which doesn't ignore armor"
        es = ""
    }
    // context: rf_bone_platings_effect.::inherit().onBeforeDamageReceived.::Tactical.EventLog.logEx()
    {
        // ::Tactical.EventLog.logEx("All damage was absorbed (" + this.getName() + ")");
        mode = "pattern"
        en = "All damage was absorbed (<this.getName()>)"
        es = ""
    }
    // FILE: scripts\skills\effects\rf_centurion_command_effect.nut
    // context: rf_centurion_command_effect.::inherit().create.m.Name
    {
        en = "Centurion Command"
        es = "Orden del centurión"
    }
    // context: rf_centurion_command_effect.::inherit().create.m.Description
    {
        en = "This character is in the presence of a Centurion."
        es = ""
    }
    // context: rf_centurion_command_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeValue(this.m.InitiativeBonus, {AddSign = true}) + " [Initiative|Concept.Initiative]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeValue(this.m.InitiativeBonus, {AddSign=true})> [Initiative|Concept.Initiative]"
        es = ""
    }
    // FILE: scripts\skills\effects\rf_cheap_trick_effect.nut
    // context: rf_cheap_trick_effect.::inherit().create.m.Description
    {
        en = "Perform a quick and deceptive move to catch opponents off-guard, allowing for a higher chance of landing a hit but at the cost of power."
        es = ""
    }
    // context: rf_cheap_trick_effect.::inherit().getTooltip.ret.push().text
    {
        // text = ::MSU.Text.colorizeValue(this.m.HitChanceModifier, {AddSign = true, AddPercent = true}) + " chance to hit with your next attack"
        mode = "pattern"
        en = "<::MSU.Text.colorizeValue(this.m.HitChanceModifier, {AddSign=true, AddPercent=true})> chance to hit with your next attack"
        es = ""
    }
    // context: rf_cheap_trick_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("The attack deals " + ::MSU.Text.colorizeMult(this.m.DamageRegularMult ) + " less damage")
        mode = "pattern"
        en = "The attack deals <::MSU.Text.colorizeMult(this.m.DamageRegularMult)> less damage"
        es = ""
    }
    // context: rf_cheap_trick_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Will expire upon using [Wait|Concept.Wait] or ending the [turn|Concept.Turn]"
        es = ""
    }
    // FILE: scripts\skills\effects\rf_commanded_effect.nut
    // context: rf_commanded_effect.::inherit().create.m.Name
    {
        en = "Commanded by an ally"
        es = "Bajo las órdenes de un aliado"
    }
    // FILE: scripts\skills\effects\rf_covered_by_ally_effect.nut
    // context: rf_covered_by_ally_effect.::inherit().create.m.Name
    {
        en = "Covered by Ally"
        es = "Cubierto por un aliado"
    }
    // context: rf_covered_by_ally_effect.::inherit().create.m.Description
    {
        en = "This character has received temporary cover from a shield-wielding ally, gaining protection from attacks of opportunity."
        es = ""
    }
    // FILE: scripts\skills\effects\rf_covering_ally_effect.nut
    // context: rf_covering_ally_effect.::inherit().create.m.Name
    {
        en = "Covering an Ally"
        es = "Cubriendo a un aliado"
    }
    // context: rf_covering_ally_effect.::inherit().create.m.Description.::Reforged.Mod.Tooltips.parseString()
    {
        en = "This character is using the shield to help an ally move ignoring [Zone of Control|Concept.ZoneOfControl]. This takes up significant effort, resulting in reduced combat effectiveness."
        es = ""
    }
    // context: rf_covering_ally_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeValue(this.m.SelfDefenseMalus, {AddSign = true}) + " [Melee Defense|Concept.MeleeDefense]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeValue(this.m.SelfDefenseMalus, {AddSign=true})> [Melee Defense|Concept.MeleeDefense]"
        es = ""
    }
    // context: rf_covering_ally_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeValue(this.m.SelfDefenseMalus, {AddSign = true}) + " [Ranged Defense|Concept.RangeDefense]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeValue(this.m.SelfDefenseMalus, {AddSign=true})> [Ranged Defense|Concept.RangeDefense]"
        es = ""
    }
    // context: rf_covering_ally_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeValue(this.m.SelfSkillMalus, {AddSign = true}) + " [Melee Skill|Concept.MeleeSkill]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeValue(this.m.SelfSkillMalus, {AddSign=true})> [Melee Skill|Concept.MeleeSkill]"
        es = ""
    }
    // context: rf_covering_ally_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeValue(this.m.SelfSkillMalus, {AddSign = true}) + " [Ranged Skill|Concept.RangeSkill]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeValue(this.m.SelfSkillMalus, {AddSign=true})> [Ranged Skill|Concept.RangeSkill]"
        es = ""
    }
    // context: rf_covering_ally_effect.::inherit().onRemoved.::Tactical.EventLog.log()
    {
        // ::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(this.getContainer().getActor()) + " is no longer providing cover to " + ::Const.UI.getColorizedEntityName(this.m.Ally));
        mode = "pattern"
        en = "<::Const.UI.getColorizedEntityName(this.getContainer().getActor())> is no longer providing cover to <::Const.UI.getColorizedEntityName(this.m.Ally)>"
        es = ""
    }
    // FILE: scripts\skills\effects\rf_decanus_command_effect.nut
    // context: rf_decanus_command_effect.::inherit().create.m.Name
    {
        en = "Decanus Command"
        es = "Orden del decano"
    }
    // context: rf_decanus_command_effect.::inherit().create.m.Description
    {
        en = "This character is in the presence of a Decanus."
        es = ""
    }
    // context: rf_decanus_command_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Can use [$ $|Skill+shieldwall] for no [Action Points|Concept.ActionPoints]"
        es = ""
    }
    // FILE: scripts\skills\effects\rf_deep_impact_effect.nut
    // context: rf_deep_impact_effect.::inherit().create.m.Description
    {
        en = "This character has received a very heavy blow, significantly reducing combat effectiveness."
        es = ""
    }
    // context: rf_deep_impact_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Damage dealt, [Melee Skill|Concept.MeleeSkill], [Melee Defense|Concept.MeleeDefense], [Ranged Skill|Concept.RangeSkill] and [Ranged Defense|Concept.RangeDefense] are reduced by a percentage equal to the ratio of the [Hitpoints|Concept.Hitpoints] damage received to current [Hitpoints,|Concept.Hitpoints] up to a maximum of " + ::MSU.Text.colorizeMult(this.m.MultMin))
        mode = "pattern"
        en = "Damage dealt, [Melee Skill|Concept.MeleeSkill], [Melee Defense|Concept.MeleeDefense], [Ranged Skill|Concept.RangeSkill] and [Ranged Defense|Concept.RangeDefense] are reduced by a percentage equal to the ratio of the [Hitpoints|Concept.Hitpoints] damage received to current [Hitpoints,|Concept.Hitpoints] up to a maximum of <::MSU.Text.colorizeMult(this.m.MultMin)>"
        es = ""
    }
    // en = "<ragestacks:val_tag> damage dealt"
    // en base_es
    // context: rf_deep_impact_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeMultWithText(this.m.SkillMult) + " [Melee Skill|Concept.MeleeSkill]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeMultWithText(this.m.SkillMult)> [Melee Skill|Concept.MeleeSkill]"
        es = ""
    }
    // context: rf_deep_impact_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeMultWithText(this.m.SkillMult) + " [Melee Defense|Concept.MeleeDefense]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeMultWithText(this.m.SkillMult)> [Melee Defense|Concept.MeleeDefense]"
        es = ""
    }
    // context: rf_deep_impact_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeMultWithText(this.m.SkillMult) + " [Ranged Skill|Concept.RangeSkill]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeMultWithText(this.m.SkillMult)> [Ranged Skill|Concept.RangeSkill]"
        es = ""
    }
    // context: rf_deep_impact_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeMultWithText(this.m.SkillMult) + " [Ranged Defense|Concept.RangeDefense]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeMultWithText(this.m.SkillMult)> [Ranged Defense|Concept.RangeDefense]"
        es = ""
    }
    // FILE: scripts\skills\effects\rf_dented_armor_effect.nut
    // context: rf_dented_armor_effect.::inherit().create.m.Name
    {
        en = "Dented Armor"
        es = "Armadura abollada"
    }
    // context: rf_dented_armor_effect.::inherit().create.m.Description
    {
        en = "This character's armor has been dented severely, restricting mobility."
        es = ""
    }
    // context: rf_dented_armor_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeMult(this.m.MeleeSkillMult) + " less [Melee Skill|Concept.MeleeSkill]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeMult(this.m.MeleeSkillMult)> less [Melee Skill|Concept.MeleeSkill]"
        es = ""
    }
    // context: rf_dented_armor_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeMult(this.m.RangedSkillMult) + " less [Ranged Skill|Concept.RangeSkill]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeMult(this.m.RangedSkillMult)> less [Ranged Skill|Concept.RangeSkill]"
        es = ""
    }
    // context: rf_dented_armor_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeMult(this.m.DamageTotalMult) + " less damage dealt")
        mode = "pattern"
        en = "<::MSU.Text.colorizeMult(this.m.DamageTotalMult)> less damage dealt"
        es = ""
    }
    // FILE: scripts\skills\effects\rf_dismantled_effect.nut
    // context: rf_dismantled_effect.::inherit().create.m.Name
    {
        en = "Dismantled Armor"
        es = "Armadura desmantelada"
    }
    // context: rf_dismantled_effect.::inherit().create.m.Description
    {
        en = "This character's armor is falling apart, causing increased damage to go through armor for the remainder of the combat."
        es = ""
    }
    // en = "<name:str> (x<n:int>)"
    // en base_es
    // context: rf_dismantled_effect.::inherit().getTooltip.ret.push().text
    {
        // text = ::MSU.Text.colorNegative((this.m.HeadHitCount * this.m.DamageIncrease) + "%") + " more damage received through Head Armor"
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(this.m.HeadHitCount*this.m.DamageIncrease + %)> more damage received through Head Armor"
        es = ""
    }
    // context: rf_dismantled_effect.::inherit().getTooltip.ret.push().text
    {
        // text = ::MSU.Text.colorNegative((this.m.BodyHitCount * this.m.DamageIncrease) + "%") + " more damage received through Body Armor"
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(this.m.BodyHitCount*this.m.DamageIncrease + %)> more damage received through Body Armor"
        es = ""
    }
    // FILE: scripts\skills\effects\rf_dodge_potion_effect.nut
    // context: rf_dodge_potion_effect.create.m.Description
    {
        en = "Thanks to a draught prepared with the essence of spirits, this character finds it easier to quickly move out of the way of incoming strikes."
        es = ""
    }
    // context: rf_dodge_potion_effect.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeValue(this.m.MeleeDefenseAdd, {AddSign = true}) + " [Melee Defense|Concept.MeleeDefense]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeValue(this.m.MeleeDefenseAdd, {AddSign=true})> [Melee Defense|Concept.MeleeDefense]"
        es = ""
    }
    // context: rf_dodge_potion_effect.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeValue(this.m.RangedDefenseAdd, {AddSign = true}) + " [Ranged Defense|Concept.RangeDefense]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeValue(this.m.RangedDefenseAdd, {AddSign=true})> [Ranged Defense|Concept.RangeDefense]"
        es = ""
    }
    // en = "Will be gone after 1 more battle"
    // en base_es
    // FILE: scripts\skills\effects\rf_draugr_restless_effect.nut
    // context: rf_draugr_restless_effect.::inherit().create.m.Name
    {
        en = "Restless"
        es = "Inquieto"
    }
    // context: rf_draugr_restless_effect.::inherit().create.m.Description
    {
        en = "This Barrowkin has become restless, moving faster and striking with relentless fury."
        es = ""
    }
    // context: rf_draugr_restless_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeMultWithText(mult) + " [Melee Skill|Concept.MeleeSkill]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeMultWithText(mult)> [Melee Skill|Concept.MeleeSkill]"
        es = ""
    }
    // context: rf_draugr_restless_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeMultWithText(mult) + " [Initiative|Concept.Initiative]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeMultWithText(mult)> [Initiative|Concept.Initiative]"
        es = ""
    }
    // context: rf_draugr_restless_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Gain [$ $|Perk+perk_overwhelm]"
        es = ""
    }
    // FILE: scripts\skills\effects\rf_encumbrance_effect.nut
    // context: rf_encumbrance_effect.::inherit().create.m.Name
    {
        en = "Encumbrance"
        es = "Sobrecarga"
    }
    // context: rf_encumbrance_effect.::inherit().create.m.Description
    {
        en = "This character's armor's weight is too much. Encumbrance has 4 levels and it increases when the total remaining Fatigue after gear is less than 50, 40, 30, 20. Only applies when the total penalty to Fatigue from head and body armor is at least -20."
        es = ""
    }
    // context: rf_encumbrance_effect.::inherit().getTooltip.ret.push().text
    {
        // text = "Current " + this.m.Name + " Level: " + ::MSU.Text.colorNegative(level)
        mode = "pattern"
        en = "Current <this.m.Name> Level: <::MSU.Text.colorNegative(level)>"
        es = ""
    }
    // context: rf_encumbrance_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorNegative("+" + fatigueBuildUp) + " [Fatigue|Concept.Fatigue] at the start of every [turn|Concept.Turn]")
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(+ + fatigueBuildUp)> [Fatigue|Concept.Fatigue] at the start of every [turn|Concept.Turn]"
        es = ""
    }
    // context: rf_encumbrance_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorNegative("+" + travelCost) + " [Fatigue|Concept.Fatigue] built per tile traveled")
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(+ + travelCost)> [Fatigue|Concept.Fatigue] built per tile traveled"
        es = ""
    }
    // FILE: scripts\skills\effects\rf_ethereal_shroud_effect.nut
    // context: rf_ethereal_shroud_effect.::inherit().create.m.Name
    {
        en = "Ethereal Shroud"
        es = "Mortaja etérea"
    }
    // context: rf_ethereal_shroud_effect.::inherit().create.m.Description
    {
        en = "A shroud of ethereal mist surrounds this character."
        es = ""
    }
    // context: rf_ethereal_shroud_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Melee attackers who inflict [Hitpoint|Concept.Hitpoints] damage to you are afflicted with [$ $|Skill+rf_numbness_effect]"
        es = ""
    }
    // FILE: scripts\skills\effects\rf_faction_banner_effect.nut
    // context: rf_faction_banner_effect.::inherit().create.m.Name
    {
        en = "For the realm!"
        es = "¡Por el reino!"
    }
    // context: rf_faction_banner_effect.::inherit().create.m.Description
    {
        en = "With their noble house's glorious battle standard nearby, this character feels compelled to push onward and spit danger in the face."
        es = ""
    }
    // context: rf_faction_banner_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Receive no [morale check|Concept.Morale] from dying allies as long as a faction member carries your banner and your faction outnumbers your enemies"
        es = ""
    }
    // FILE: scripts\skills\effects\rf_falcon_released_effect.nut
    // context: rf_falcon_released_effect.::inherit().create.m.Name
    {
        en = "Falcon Released"
        es = "Halcón liberado"
    }
    // context: rf_falcon_released_effect.::inherit().create.m.Description
    {
        en = "This character has gained a heightened understanding of the battlefield thanks to a friendly falcon."
        es = ""
    }
    // context: rf_falcon_released_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeValue(this.m.InitiativeModifier, {AddSign = true}) + " [Initiative|Concept.Initiative] until the start of the your [turn|Concept.Turn] in the next [round|Concept.Round]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeValue(this.m.InitiativeModifier, {AddSign=true})> [Initiative|Concept.Initiative] until the start of the your [turn|Concept.Turn] in the next [round|Concept.Round]"
        es = ""
    }
    // FILE: scripts\skills\effects\rf_follow_up_effect.nut
    // context: rf_follow_up_effect.::inherit().create.m.Description
    {
        en = "Every time an enemy gets hit in this character's attack range by an ally, this character perform a free non-lethal attack against that enemy with reduced damage."
        es = ""
    }
    // context: rf_follow_up_effect.::inherit().getTooltip.ret.push().text
    {
        // text = ::MSU.Text.colorNegative(this.getCurrentMalus() + "%") + " less damage inflicted"
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(this.getCurrentMalus() + %)> less damage inflicted"
        es = ""
    }
    // context: rf_follow_up_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString().::MSU.Text.colorNegative()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorNegative("Cannot follow up when [engaged|Concept.ZoneOfControl] in melee"))
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(Cannot follow up when [engaged|Concept.ZoneOfControl] in melee)>"
        es = ""
    }
    // context: rf_follow_up_effect.::inherit().proc.::Tactical.EventLog.log()
    {
        // ::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(user) + " is Following Up");
        mode = "pattern"
        en = "<::Const.UI.getColorizedEntityName(user)> is Following Up"
        es = ""
    }
    // context: rf_follow_up_effect.::inherit().proc.::logDebug()
    {
        // ::logDebug("[" + user.getName() + "] is Following Up with skill [" + attack.getName() + "] on target [" + _targetEntity.getName() + "]");
        mode = "pattern"
        en = "[<user.getName()>] is Following Up with skill [<attack.getName()>] on target [<_targetEntity.getName()>]"
        es = ""
    }
    // FILE: scripts\skills\effects\rf_from_all_sides_effect.nut
    // context: rf_from_all_sides_effect.::inherit().create.m.Description
    {
        en = "This character is receiving attacks which seem to be coming from all sides - very confusing!"
        es = ""
    }
    // context: rf_from_all_sides_effect.::inherit().getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorNegative("-" + malus) + " [Melee Defense|Concept.MeleeDefense]")
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(- + malus)> [Melee Defense|Concept.MeleeDefense]"
        es = ""
    }
    // context: rf_from_all_sides_effect.::inherit().getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorNegative("-" + malus) + " [Ranged Defense|Concept.RangeDefense]")
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(- + malus)> [Ranged Defense|Concept.RangeDefense]"
        es = ""
    }
    // FILE: scripts\skills\effects\rf_frostbound_effect.nut
    // context: rf_frostbound_effect.::inherit().create.m.Name
    {
        en = "Frostbound"
        es = "Escarchado"
    }
    // context: rf_frostbound_effect.::inherit().create.m.Description
    {
        en = "A deathly cold emanates from this character, sapping the living warmth from those who draw breath nearby."
        es = ""
    }
    // context: rf_frostbound_effect.::inherit().create.m.KilledString
    {
        en = "Frozen to death"
        es = ""
    }
    // context: rf_frostbound_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Characters ending their [turn|Concept.Turn] adjacent to you lose " + ::MSU.Text.colorizePct(this.m.HitpointsTransferPct, {InvertColor = true}) + " of their maximum [Hitpoints|Concept.Hitpoints] and you heal for double the amount")
        mode = "pattern"
        en = "Characters ending their [turn|Concept.Turn] adjacent to you lose <::MSU.Text.colorizePct(this.m.HitpointsTransferPct, {InvertColor=true})> of their maximum [Hitpoints|Concept.Hitpoints] and you heal for double the amount"
        es = ""
    }
    // context: rf_frostbound_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Characters starting their [turn|Concept.Turn] adjacent to you build " + ::MSU.Text.colorizeValue(this.m.FatigueAtTurnStart, {InvertColor = true}) + " [Fatigue|Concept.Fatigue]")
        mode = "pattern"
        en = "Characters starting their [turn|Concept.Turn] adjacent to you build <::MSU.Text.colorizeValue(this.m.FatigueAtTurnStart, {InvertColor=true})> [Fatigue|Concept.Fatigue]"
        es = ""
    }
    // en = "<actor:str_tag> heals for <hp:int> points"
    // en base_es
    // FILE: scripts\skills\effects\rf_grave_chill_effect.nut
    // context: rf_grave_chill_effect.::inherit().create.m.Name
    {
        en = "Grave Chill"
        es = "Frío sepulcral"
    }
    // context: rf_grave_chill_effect.::inherit().create.m.Description
    {
        en = "This character feels a chill running up their spine, making it very hard to take any physical action."
        es = ""
    }
    // context: rf_grave_chill_effect.::inherit().getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeMultWithText(mult) + " [Melee Defense|Concept.MeleeDefense]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeMultWithText(mult)> [Melee Defense|Concept.MeleeDefense]"
        es = ""
    }
    // context: rf_grave_chill_effect.::inherit().getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeMultWithText(mult) + " [Ranged Skill|Concept.RangeSkill]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeMultWithText(mult)> [Ranged Skill|Concept.RangeSkill]"
        es = ""
    }
    // context: rf_grave_chill_effect.::inherit().getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeMultWithText(mult) + " [Ranged Defense|Concept.RangeDefense]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeMultWithText(mult)> [Ranged Defense|Concept.RangeDefense]"
        es = ""
    }
    // context: rf_grave_chill_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeValue(moveAP, {AddSign = true, InvertColor = true}) + " [Action Points|Concept.ActionPoints] per tile moved")
        mode = "pattern"
        en = "<::MSU.Text.colorizeValue(moveAP, {AddSign=true, InvertColor=true})> [Action Points|Concept.ActionPoints] per tile moved"
        es = ""
    }
    // context: rf_grave_chill_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("This effect reduces in intensity with each passing [turn|Concept.Turn]. [Turns|Concept.Turn] remaining: " + this.m.TurnsLeft)
        mode = "pattern"
        en = "This effect reduces in intensity with each passing [turn|Concept.Turn]. [Turns|Concept.Turn] remaining: <this.m.TurnsLeft>"
        es = ""
    }
    // context: rf_grave_chill_effect.::inherit().onAdded.::Tactical.EventLog.log()
    {
        // ::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(actor) + " resists being chilled thanks to his unnatural physiology");
        mode = "pattern"
        en = "<::Const.UI.getColorizedEntityName(actor)> resists being chilled thanks to his unnatural physiology"
        es = ""
    }
    // FILE: scripts\skills\effects\rf_grieving_malaise_effect.nut
    // context: rf_grieving_malaise_effect.::inherit().create.m.Name
    {
        en = "Grieving Malaise"
        es = "Pesar doliente"
    }
    // context: rf_grieving_malaise_effect.::inherit().create.m.Description
    {
        en = "This character has been afflicted with feelings of deep-rooted agonizing grief."
        es = ""
    }
    // context: rf_grieving_malaise_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeMultWithText(initiativeMult) + " [Initiative|Concept.Initiative]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeMultWithText(initiativeMult)> [Initiative|Concept.Initiative]"
        es = ""
    }
    // context: rf_grieving_malaise_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Build " + ::MSU.Text.colorizeMultWithText(fatigueEffectMult, {InvertColor = true}) + " [Fatigue|Concept.Fatigue]")
        mode = "pattern"
        en = "Build <::MSU.Text.colorizeMultWithText(fatigueEffectMult, {InvertColor=true})> [Fatigue|Concept.Fatigue]"
        es = ""
    }
    // context: rf_grieving_malaise_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Has a chance to be removed at the start of every [turn|Concept.Turn] upon a successful [morale check|Concept.Morale]"
        es = ""
    }
    // FILE: scripts\skills\effects\rf_hold_steady_effect.nut
    // context: rf_hold_steady_effect.::inherit().create.m.Name
    {
        en = "Holding Steady"
        es = "Manteniéndose firme"
    }
    // context: rf_hold_steady_effect.::inherit().create.m.Description
    {
        en = "This character is holding his ground against the enemy's onslaught."
        es = ""
    }
    // context: rf_hold_steady_effect.::inherit().getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeValue(this.m.DefenseAdd, {AddSign = true}) + " [Melee Defense|Concept.MeleeDefense]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeValue(this.m.DefenseAdd, {AddSign=true})> [Melee Defense|Concept.MeleeDefense]"
        es = ""
    }
    // context: rf_hold_steady_effect.::inherit().getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeValue(this.m.DefenseAdd, {AddSign = true}) + " [Ranged Defense|Concept.RangeDefense]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeValue(this.m.DefenseAdd, {AddSign=true})> [Ranged Defense|Concept.RangeDefense]"
        es = ""
    }
    // context: rf_hold_steady_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeValue(this.m.BraveryAdd, {AddSign = true}) + " [Resolve|Concept.Bravery]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeValue(this.m.BraveryAdd, {AddSign=true})> [Resolve|Concept.Bravery]"
        es = ""
    }
    // context: rf_hold_steady_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Immune to being [$ $|Skill+stunned_effect], Knocked Back or Grabbed"
        es = ""
    }
    // context: rf_hold_steady_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Will expire in " + this.m.RoundsLeft + " [round(s)|Concept.Round]")
        mode = "pattern"
        en = "Will expire in <this.m.RoundsLeft> [round(s)|Concept.Round]"
        es = ""
    }
    // FILE: scripts\skills\effects\rf_hooked_shield_effect.nut
    // context: rf_hooked_shield_effect.::inherit().create.m.Name
    {
        en = "Hooked Shield"
        es = "Escudo enganchado"
    }
    // context: rf_hooked_shield_effect.::inherit().create.m.Description
    {
        en = "This character's shield has been hooked and pulled away, making it difficult to use the shield properly."
        es = ""
    }
    // context: rf_hooked_shield_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Reduces the [Melee Defense|Concept.MeleeDefense] and [Ranged Defense|Concept.RangeDefense] granted by shields by " + ::MSU.Text.colorNegative("75%"))
        mode = "pattern"
        en = "Reduces the [Melee Defense|Concept.MeleeDefense] and [Ranged Defense|Concept.RangeDefense] granted by shields by <::MSU.Text.colorNegative(75%)>"
        es = ""
    }
    // context: rf_hooked_shield_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeValue(-::Math.floor(shield.getMeleeDefenseBonus() * 0.75), {AddSign = true}) + " [Melee Defense|Concept.MeleeDefense] from equipped shield")
        mode = "pattern"
        en = "<::MSU.Text.colorizeValue(-::Math.floor(shield.getMeleeDefenseBonus()*0.75), {AddSign=true})> [Melee Defense|Concept.MeleeDefense] from equipped shield"
        es = ""
    }
    // context: rf_hooked_shield_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeValue(-::Math.floor(shield.getRangedDefenseBonus() * 0.75), {AddSign = true}) + " [Ranged Defense|Concept.RangeDefense] from equipped shield")
        mode = "pattern"
        en = "<::MSU.Text.colorizeValue(-::Math.floor(shield.getRangedDefenseBonus()*0.75), {AddSign=true})> [Ranged Defense|Concept.RangeDefense] from equipped shield"
        es = ""
    }
    // context: rf_hooked_shield_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Removes [$ $|Skill+riposte_effect] and disables [$ $|Perk+perk_rf_rebuke]"
        es = ""
    }
    // context: rf_hooked_shield_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Will expire upon using any skill or starting a new [turn|Concept.Turn]"
        es = ""
    }
    // FILE: scripts\skills\effects\rf_inspired_by_champion_effect.nut
    // context: rf_inspired_by_champion_effect.::inherit().create.m.Name
    {
        en = "Inspired by nearby Champion"
        es = "Inspirado por un campeón cercano"
    }
    // context: rf_inspired_by_champion_effect.::inherit().create.m.Description
    {
        en = "This character feels braver in the presence of a glorious champion."
        es = ""
    }
    // context: rf_inspired_by_champion_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorPositive("+" + this.m.Difference) + " [Resolve|Concept.Bravery]")
        mode = "pattern"
        en = "<::MSU.Text.colorPositive(+ + this.m.Difference)> [Resolve|Concept.Bravery]"
        es = ""
    }
    // FILE: scripts\skills\effects\rf_legatus_command_effect.nut
    // context: rf_legatus_command_effect.::inherit().create.m.Name
    {
        en = "Legatus Command"
        es = "Orden del legado"
    }
    // context: rf_legatus_command_effect.::inherit().create.m.Description
    {
        en = "This character is in the presence of a Legatus."
        es = ""
    }
    // context: rf_legatus_command_effect.::inherit().getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeMult(this.m.DamageMult) + " more [Damage|Concept.Hitpoints] dealt")
        mode = "pattern"
        en = "<::MSU.Text.colorizeMult(this.m.DamageMult)> more [Damage|Concept.Hitpoints] dealt"
        es = ""
    }
    // context: rf_legatus_command_effect.::inherit().getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeMult(this.m.DamageReceivedMult) + " less [Damage|Concept.Hitpoints] received")
        mode = "pattern"
        en = "<::MSU.Text.colorizeMult(this.m.DamageReceivedMult)> less [Damage|Concept.Hitpoints] received"
        es = ""
    }
    // context: rf_legatus_command_effect.::inherit().getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeValue(this.m.ResolveBonus, {AddSign = true}) + " [Resolve|Concept.Bravery]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeValue(this.m.ResolveBonus, {AddSign=true})> [Resolve|Concept.Bravery]"
        es = ""
    }
    // FILE: scripts\skills\effects\rf_mentors_presence_effect.nut
    // context: rf_mentors_presence_effect.::inherit().create.m.Name
    {
        en = "Mentor's Presence"
        es = "Presencia del mentor"
    }
    // context: rf_mentors_presence_effect.::inherit().create.m.Description
    {
        en = "This character is in the presence of his mentor."
        es = ""
    }
    // context: rf_mentors_presence_effect.::inherit().getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeValue(this.m.MeleeSkillAdd, {AddSign = true}) + " [Melee Skill|Concept.MeleeSkill]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeValue(this.m.MeleeSkillAdd, {AddSign=true})> [Melee Skill|Concept.MeleeSkill]"
        es = ""
    }
    // context: rf_mentors_presence_effect.::inherit().getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "At the start of every [turn|Concept.Turn] become [Confident|Concept.Morale]"
        es = ""
    }
    // context: rf_mentors_presence_effect.::inherit().getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Will lose " + ::MSU.Text.colorizeValue(this.m.MoraleStateOnMentorDeathAdd) + " levels of [morale|Concept.Morale] upon the mentor\'s death")
        mode = "pattern"
        en = "Will lose <::MSU.Text.colorizeValue(this.m.MoraleStateOnMentorDeathAdd)> levels of [morale|Concept.Morale] upon the mentor's death"
        es = ""
    }
    // context: rf_mentors_presence_effect.::inherit().onCombatStarted.actor.setName()
    {
        // actor.setName(mentor.getContainer().getActor().getName() + "\'s Squire");
        mode = "pattern"
        en = "<mentor.getContainer().getActor().getName()>'s Squire"
        es = ""
    }
    // FILE: scripts\skills\effects\rf_numbness_effect.nut
    // context: rf_numbness_effect.::inherit().create.m.Name
    {
        en = "Numbness"
        es = "Entumecimiento"
    }
    // context: rf_numbness_effect.::inherit().create.m.Description
    {
        en = "This character feels numb in the limbs."
        es = ""
    }
    // context: rf_numbness_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeMultWithText(this.m.DamageTotalMult) + " damage inflicted")
        mode = "pattern"
        en = "<::MSU.Text.colorizeMultWithText(this.m.DamageTotalMult)> damage inflicted"
        es = ""
    }
    // context: rf_numbness_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Will expire in " + this.m.TurnsLeft + " [turns|Concept.Turn]")
        mode = "pattern"
        en = "Will expire in <this.m.TurnsLeft> [turns|Concept.Turn]"
        es = ""
    }
    // context: rf_numbness_effect.::inherit().onAdded.::Tactical.EventLog.log()
    {
        // ::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(actor) + " resists being numbed thanks to " + warmth.getName());
        mode = "pattern"
        en = "<::Const.UI.getColorizedEntityName(actor)> resists being numbed thanks to <warmth.getName()>"
        es = ""
    }
    // context: rf_numbness_effect.::inherit().onAdded.::Tactical.EventLog.log()
    {
        // ::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(actor) + " resists being numbed thanks to his unnatural physiology");
        mode = "pattern"
        en = "<::Const.UI.getColorizedEntityName(actor)> resists being numbed thanks to his unnatural physiology"
        es = ""
    }
    // FILE: scripts\skills\effects\rf_old_swordmaster_scenario_avatar_effect.nut
    // context: rf_old_swordmaster_scenario_avatar_effect.::inherit().create.m.Name
    {
        en = "Swordmaster's Finesse"
        es = "Finura del maestro espadachín"
    }
    // context: rf_old_swordmaster_scenario_avatar_effect.::inherit().create.m.Description
    {
        en = "This character is a renowned swordmaster - literally the stuff of legends. This effect becomes stronger with each level. However, as time passes by, old age may cause some attributes to suffer."
        es = ""
    }
    // context: rf_old_swordmaster_scenario_avatar_effect.::inherit().getTooltip.ret.push().text.::MSU.Text.colorRed()
    {
        // text = ::MSU.Text.colorRed("Requires a Sword to be equipped")
        mode = "pattern"
        en = "<::MSU.Text.colorRed(Requires a Sword to be equipped)>"
        es = ""
    }
    // context: rf_old_swordmaster_scenario_avatar_effect.::inherit().getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeValue(skillBonus, {AddSign = true}) + " [Melee Skill|Concept.MeleeSkill]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeValue(skillBonus, {AddSign=true})> [Melee Skill|Concept.MeleeSkill]"
        es = ""
    }
    // context: rf_old_swordmaster_scenario_avatar_effect.::inherit().getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeValue(skillBonus, {AddSign = true}) + " [Melee Defense|Concept.MeleeDefense]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeValue(skillBonus, {AddSign=true})> [Melee Defense|Concept.MeleeDefense]"
        es = ""
    }
    // context: rf_old_swordmaster_scenario_avatar_effect.::inherit().getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeValue(skillBonus, {AddSign = true}) + " [Resolve|Concept.Bravery]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeValue(skillBonus, {AddSign=true})> [Resolve|Concept.Bravery]"
        es = ""
    }
    // context: rf_old_swordmaster_scenario_avatar_effect.::inherit().getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeValue(skillBonus, {AddSign = true, AddPercent = true}) + " damage ignores armor")
        mode = "pattern"
        en = "<::MSU.Text.colorizeValue(skillBonus, {AddSign=true, AddPercent=true})> damage ignores armor"
        es = ""
    }
    // context: rf_old_swordmaster_scenario_avatar_effect.::inherit().getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeValue(-skillMalus, {AddSign = true}) + " [Hitpoints|Concept.Hitpoints]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeValue(-skillMalus, {AddSign=true})> [Hitpoints|Concept.Hitpoints]"
        es = ""
    }
    // context: rf_old_swordmaster_scenario_avatar_effect.::inherit().getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeValue(-skillMalus, {AddSign = true}) + " [Maximum Fatigue|Concept.Fatigue]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeValue(-skillMalus, {AddSign=true})> [Maximum Fatigue|Concept.Fatigue]"
        es = ""
    }
    // context: rf_old_swordmaster_scenario_avatar_effect.::inherit().getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeValue(::Math.floor(-skillMalus * 1.5), {AddSign = true}) + " [Initiative|Concept.Initiative]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeValue(::Math.floor(-skillMalus*1.5), {AddSign=true})> [Initiative|Concept.Initiative]"
        es = ""
    }
    // context: rf_old_swordmaster_scenario_avatar_effect.::inherit().getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Build " + ::MSU.Text.colorizeMultWithText(1.0 + 2 * skillMalus * 0.01, {InvertColor = true}) + " [Fatigue|Concept.Fatigue]")
        mode = "pattern"
        en = "Build <::MSU.Text.colorizeMultWithText(1.0 + 2*skillMalus*0.01, {InvertColor=true})> [Fatigue|Concept.Fatigue]"
        es = ""
    }
    // context: rf_old_swordmaster_scenario_avatar_effect.::inherit().getTooltip.ret.push().text
    {
        // text = "The campaign will end if a total of " + ::MSU.Text.colorNegative(this.m.DaysWithoutRecruitsMax) + " days pass with fewer than " + ::MSU.Text.colorNegative(this.m.NumRecruitsRequired) + " recruits in your company. Currently " + ::MSU.Text.colorNegative(this.m.DaysWithoutRecruits) + " such days have passed"
        mode = "pattern"
        en = "The campaign will end if a total of <::MSU.Text.colorNegative(this.m.DaysWithoutRecruitsMax)> days pass with fewer than <::MSU.Text.colorNegative(this.m.NumRecruitsRequired)> recruits in your company. Currently <::MSU.Text.colorNegative(this.m.DaysWithoutRecruits)> such days have passed"
        es = ""
    }
    // FILE: scripts\skills\effects\rf_old_swordmaster_scenario_exhausted_effect.nut
    // en = "Exhausted"
    // en base_es
    // context: rf_old_swordmaster_scenario_exhausted_effect.::inherit().create.m.Description
    {
        en = "This character is exhausted after having participated in a battle."
        es = ""
    }
    // context: rf_old_swordmaster_scenario_exhausted_effect.::inherit().getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeMultWithText(exhaustionMult) + " [Melee Skill|Concept.MeleeSkill]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeMultWithText(exhaustionMult)> [Melee Skill|Concept.MeleeSkill]"
        es = ""
    }
    // context: rf_old_swordmaster_scenario_exhausted_effect.::inherit().getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeMultWithText(exhaustionMult) + " [Melee Defense|Concept.MeleeDefense]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeMultWithText(exhaustionMult)> [Melee Defense|Concept.MeleeDefense]"
        es = ""
    }
    // context: rf_old_swordmaster_scenario_exhausted_effect.::inherit().getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeMultWithText(exhaustionMult) + " [Ranged Skill|Concept.RangeSkill]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeMultWithText(exhaustionMult)> [Ranged Skill|Concept.RangeSkill]"
        es = ""
    }
    // context: rf_old_swordmaster_scenario_exhausted_effect.::inherit().getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeMultWithText(exhaustionMult) + " [Ranged Defense|Concept.RangeDefense]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeMultWithText(exhaustionMult)> [Ranged Defense|Concept.RangeDefense]"
        es = ""
    }
    // context: rf_old_swordmaster_scenario_exhausted_effect.::inherit().getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeMultWithText(exhaustionMult) + " [Maximum Fatigue|Concept.Fatigue]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeMultWithText(exhaustionMult)> [Maximum Fatigue|Concept.Fatigue]"
        es = ""
    }
    // context: rf_old_swordmaster_scenario_exhausted_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString().format()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(format("These effects only apply during battle. Will expire %s", daysRemaining == 0 ? "soon" : "in " + daysRemaining + " days"))
        en = "These effects only apply during battle. Will expire soon"
        es = ""
    }
    // context: rf_old_swordmaster_scenario_exhausted_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString().format()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(format("These effects only apply during battle. Will expire %s", daysRemaining == 0 ? "soon" : "in " + daysRemaining + " days"))
        mode = "pattern"
        en = "These effects only apply during battle. Will expire in <daysRemaining> days"
        es = ""
    }
    // FILE: scripts\skills\effects\rf_old_swordmaster_scenario_recruit_effect.nut
    // context: rf_old_swordmaster_scenario_recruit_effect.::inherit().create.m.Name
    {
        en = "Swordmaster's Training"
        es = "Entrenamiento del maestro espadachín"
    }
    // context: rf_old_swordmaster_scenario_recruit_effect.::inherit().create.m.Description
    {
        en = "This character is being trained by a highly accomplished swordmaster, and gains increased combat effectiveness when wielding a sword. This effect becomes stronger with each level."
        es = ""
    }
    // context: rf_old_swordmaster_scenario_recruit_effect.::inherit().getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeValue(skillBonus, {AddSign = true}) + " [Initiative|Concept.Initiative]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeValue(skillBonus, {AddSign=true})> [Initiative|Concept.Initiative]"
        es = ""
    }
    // context: rf_old_swordmaster_scenario_recruit_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString().format()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(format("Upon gaining a [level|Concept.Level], has a %s chance to learn a random [perk|Concept.Perk] from the Sword perk group. Will refund the [perk|Concept.Perk] points spent on already picked [perks|Concept.Perk].", ::MSU.Text.colorizeValue(this.getFreePerkChance(), {AddPercent = true})))
        mode = "pattern"
        en = "Upon gaining a [level|Concept.Level], has a <::MSU.Text.colorizeValue(this.getFreePerkChance(), {AddPercent=true})> chance to learn a random [perk|Concept.Perk] from the Sword perk group. Will refund the [perk|Concept.Perk] points spent on already picked [perks|Concept.Perk]."
        es = ""
    }
    // context: rf_old_swordmaster_scenario_recruit_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Free perks learned:\n" + freePerks)
        mode = "pattern"
        en = "Free perks learned:\n<freePerks>"
        es = ""
    }
    // FILE: scripts\skills\effects\rf_onslaught_effect.nut
    // context: rf_onslaught_effect.::inherit().create.m.Description
    {
        en = "This character is ready to push forward through the enemy's ranks."
        es = ""
    }
    // context: rf_onslaught_effect.::inherit().getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeValue(10, {AddSign = true}) + " [Melee Skill|Concept.MeleeSkill]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeValue(10, {AddSign=true})> [Melee Skill|Concept.MeleeSkill]"
        es = ""
    }
    // context: rf_onslaught_effect.::inherit().getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeValue(20, {AddSign = true}) + " [Initiative|Concept.Initiative]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeValue(20, {AddSign=true})> [Initiative|Concept.Initiative]"
        es = ""
    }
    // context: rf_onslaught_effect.::inherit().getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Gain one use of the [$ $|Skill+rf_line_breaker_onslaught_skill] skill"
        es = ""
    }
    // FILE: scripts\skills\effects\rf_rattled_effect.nut
    // context: rf_rattled_effect.::inherit().create.m.Name
    {
        en = "Rattled"
        es = "Zarandeado"
    }
    // context: rf_rattled_effect.::inherit().create.m.Description
    {
        en = "This character has been rattled to the bones making it harder to fight effectively."
        es = ""
    }
    // context: rf_rattled_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeValue(this.m.ReachModifier, {AddSign = true}) + " [Reach|Concept.Reach]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeValue(this.m.ReachModifier, {AddSign=true})> [Reach|Concept.Reach]"
        es = ""
    }
    // FILE: scripts\skills\effects\rf_retribution_effect.nut
    // context: rf_retribution_effect.::inherit().create.m.Description
    {
        en = "This character hits significantly harder after taking a hit from an enemy."
        es = ""
    }
    // context: rf_retribution_effect.::inherit().getTooltip.ret.push().text
    {
        // text = ::MSU.Text.colorPositive((this.m.BonusPerStack) + "%") + " more damage dealt"
        mode = "pattern"
        en = "<::MSU.Text.colorPositive(this.m.BonusPerStack + %)> more damage dealt"
        es = ""
    }
    // context: rf_retribution_effect.::inherit().getTooltip.ret.push().text
    {
        // text = ::MSU.Text.colorPositive((this.m.Stacks * this.m.BonusPerStack) + "%") + " more damage dealt"
        mode = "pattern"
        en = "<::MSU.Text.colorPositive(this.m.Stacks*this.m.BonusPerStack + %)> more damage dealt"
        es = ""
    }
    // context: rf_retribution_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Will expire upon performing an attack or ending the [turn|Concept.Turn]"
        es = ""
    }
    // FILE: scripts\skills\effects\rf_sanguine_curse_effect.nut
    // context: rf_sanguine_curse_effect.::inherit().create.m.Description
    {
        en = "This character has received a curse that drains their blood and stamina over time."
        es = ""
    }
    // context: rf_sanguine_curse_effect.::inherit().create.m.KilledString
    {
        en = "Drained"
        es = "Drenado"
    }
    // context: rf_sanguine_curse_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("At the end of the [turn|Concept.Turn], " + ::MSU.Text.colorNegative(this.m.Damage) + " [Hitpoints|Concept.Hitpoints] are transferred to " + (::MSU.isNull(this.m.Caster) ? " the caster" : this.m.Caster.getName()))
        mode = "pattern"
        en = "At the end of the [turn|Concept.Turn], <::MSU.Text.colorNegative(this.m.Damage)> [Hitpoints|Concept.Hitpoints] are transferred to  the caster"
        es = ""
    }
    // context: rf_sanguine_curse_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("At the end of the [turn|Concept.Turn], " + ::MSU.Text.colorNegative(this.m.Damage) + " [Hitpoints|Concept.Hitpoints] are transferred to " + (::MSU.isNull(this.m.Caster) ? " the caster" : this.m.Caster.getName()))
        mode = "pattern"
        en = "At the end of the [turn|Concept.Turn], <::MSU.Text.colorNegative(this.m.Damage)> [Hitpoints|Concept.Hitpoints] are transferred to <this.m.Caster.getName()>"
        es = ""
    }
    // context: rf_sanguine_curse_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeMult(this.m.StaminaMult) + " less [Maximum Fatigue|Concept.Fatigue]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeMult(this.m.StaminaMult)> less [Maximum Fatigue|Concept.Fatigue]"
        es = ""
    }
    // context: rf_sanguine_curse_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorNegative(this.m.FatigueRecoveryAdd) + " [Fatigue Recovery|Concept.FatigueRecovery]")
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(this.m.FatigueRecoveryAdd)> [Fatigue Recovery|Concept.FatigueRecovery]"
        es = ""
    }
    // FILE: scripts\skills\effects\rf_sapling_harvest_effect.nut
    // context: rf_sapling_harvest_effect.::inherit().create.m.Name
    {
        en = "Sapling Harvest"
        es = "Cosecha de retoños"
    }
    // context: rf_sapling_harvest_effect.::inherit().getDescription.::Reforged.Mod.Tooltips.parseString()
    {
        // return ::Reforged.Mod.Tooltips.parseString("Whenever this character receives " + ::MSU.Text.colorPositive((this.m.DamageThreshold * 100.0) + "%") + " or more damage to [Hitpoints|Concept.Hitpoints] from a single hit, spawn a Sapling on an adjacent tile, if possible.");
        mode = "pattern"
        en = "Whenever this character receives <::MSU.Text.colorPositive(this.m.DamageThreshold*100.0 + %)> or more damage to [Hitpoints|Concept.Hitpoints] from a single hit, spawn a Sapling on an adjacent tile, if possible."
        es = ""
    }
    // FILE: scripts\skills\effects\rf_sprint_effect.nut
    // context: rf_sprint_effect.::inherit().create.m.Name
    {
        en = "Sprinting"
        es = "A la carrera"
    }
    // context: rf_sprint_effect.::inherit().create.m.Description
    {
        en = "This character is running fast."
        es = ""
    }
    // context: rf_sprint_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorPositive(-1) + " [Action Points|Concept.ActionPoints] spent per tile traveled")
        mode = "pattern"
        en = "<::MSU.Text.colorPositive(-1)> [Action Points|Concept.ActionPoints] spent per tile traveled"
        es = ""
    }
    // context: rf_sprint_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeMultWithText(this.m.FatigueMult, {InvertColor = true}) + " [Fatigue|Concept.Fatigue] built per tile traveled")
        mode = "pattern"
        en = "<::MSU.Text.colorizeMultWithText(this.m.FatigueMult, {InvertColor=true})> [Fatigue|Concept.Fatigue] built per tile traveled"
        es = ""
    }
    // context: rf_sprint_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Will expire upon using any skill or [waiting|Concept.Wait] or ending the [turn|Concept.Turn]"
        es = ""
    }
    // FILE: scripts\skills\effects\rf_take_aim_effect.nut
    // context: rf_take_aim_effect.::inherit().create.m.Name
    {
        en = "Taking Aim"
        es = "Apuntando"
    }
    // context: rf_take_aim_effect.::inherit().create.m.Description
    {
        en = "This character is expending significant effort into taking a better aim."
        es = ""
    }
    // context: rf_take_aim_effect.::inherit().getTooltip.ret.push().text
    {
        en = "For the next ranged attack:"
        es = ""
    }
    // context: rf_take_aim_effect.::inherit().getTooltip.ret.push().text
    {
        en = "Crossbows ignore any hitchance penalty from obstacles, and the shot cannot go astray"
        es = ""
    }
    // context: rf_take_aim_effect.::inherit().getTooltip.ret.push().text
    {
        // text = "Handgonnes have their Maximum Range increased by " + ::MSU.Text.colorPositive(1) + " and if used at shorter range, have their area of effect increased by " + ::MSU.Text.colorPositive(1) + " instead"
        mode = "pattern"
        en = "Handgonnes have their Maximum Range increased by <::MSU.Text.colorPositive(1)> and if used at shorter range, have their area of effect increased by <::MSU.Text.colorPositive(1)> instead"
        es = ""
    }
    // context: rf_take_aim_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Will expire upon ending your [turn|Concept.Turn]"
        es = ""
    }
    // FILE: scripts\skills\effects\rf_trip_artist_effect.nut
    // context: rf_trip_artist_effect.::inherit().create.m.Description
    {
        en = "This character is a master of fighting while using nets in the offhand."
        es = ""
    }
    // context: rf_trip_artist_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "The first melee attack every [turn|Concept.Turn] against an adjacent target will apply the [$ $|Skill+staggered_effect] effect on a hit"
        es = ""
    }
    // context: rf_trip_artist_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("When wielding a weapon with a [Reach|Concept.Reach] of less than 4, " + ::MSU.Text.colorPositive("gain") + " the difference in [Reach|Concept.Reach] up to 4")
        mode = "pattern"
        en = "When wielding a weapon with a [Reach|Concept.Reach] of less than 4, <::MSU.Text.colorPositive(gain)> the difference in [Reach|Concept.Reach] up to 4"
        es = ""
    }
    // context: rf_trip_artist_effect.::inherit().getTooltip.ret.push().text
    {
        en = "Requires an equipped net"
        es = ""
    }
    // context: rf_trip_artist_effect.::inherit().getTooltip.ret.push().text.::MSU.Text.colorNegative()
    {
        // text = ::MSU.Text.colorNegative("Requires an equipped net")
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(Requires an equipped net)>"
        es = ""
    }
    // context: rf_trip_artist_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "The next melee attack against an adjacent target will apply the [$ $|Skill+staggered_effect] effect on a hit"
        es = ""
    }
    // context: rf_trip_artist_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeValue(4 - weapon.getReach(), {AddSign = true}) + " [Reach|Concept.Reach]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeValue(4-weapon.getReach(), {AddSign=true})> [Reach|Concept.Reach]"
        es = ""
    }
    // context: rf_trip_artist_effect.::inherit().onTargetHit.::Tactical.EventLog.log()
    {
        // ::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(this.getContainer().getActor()) + " has staggered " + ::Const.UI.getColorizedEntityName(_targetEntity));
        mode = "pattern"
        en = "<::Const.UI.getColorizedEntityName(this.getContainer().getActor())> has staggered <::Const.UI.getColorizedEntityName(_targetEntity)>"
        es = ""
    }
    // FILE: scripts\skills\effects\rf_unnerving_presence_effect.nut
    // context: rf_unnerving_presence_effect.::inherit().create.m.Name
    {
        en = "Unnerving Presence"
        es = "Presencia inquietante"
    }
    // context: rf_unnerving_presence_effect.::inherit().create.m.Description
    {
        en = "This character has an aura of intense dread around him that gnaws at the sanity of those who dare come close."
        es = ""
    }
    // context: rf_unnerving_presence_effect.::inherit().getTooltip.difficultyText.format()
    {
        // local difficultyText = this.m.Difficulty == 0 ? "" : format(" with %s [Resolve|Concept.Bravery]", ::MSU.Text.colorizeValue(this.m.Difficulty, {AddSign = true}));
        mode = "pattern"
        en = " with <::MSU.Text.colorizeValue(this.m.Difficulty, {AddSign=true})> [Resolve|Concept.Bravery]"
        es = ""
    }
    // context: rf_unnerving_presence_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString().format()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(format("Characters ending their [turn|Concept.Turn] adjacent to you receive a mental [morale check|Concept.Morale]%s", difficultyText))
        mode = "pattern"
        en = "Characters ending their [turn|Concept.Turn] adjacent to you receive a mental [morale check|Concept.Morale]<difficultyText>"
        es = ""
    }
    // FILE: scripts\skills\effects\rf_warmth_potion_effect.nut
    // context: rf_warmth_potion_effect.create.m.Description
    {
        en = "Energy radiates from the within this character thanks to having ingested a fiery concoction."
        es = ""
    }
    // context: rf_warmth_potion_effect.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeValue(this.m.ActionPointsAdd, {AddSign = true}) + " [Action Points|Concept.ActionPoints]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeValue(this.m.ActionPointsAdd, {AddSign=true})> [Action Points|Concept.ActionPoints]"
        es = ""
    }
    // context: rf_warmth_potion_effect.getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Immune to natural and unnatural cold effects like [$ $|Skill+chilled_effect] and [$ $|Skill+rf_numbness_effect]"
        es = ""
    }
    // FILE: scripts\skills\effects\rf_whimpering_veil_effect.nut
    // context: rf_whimpering_veil_effect.::inherit().create.m.Name
    {
        en = "Whimpering Veil"
        es = "Velo gimiente"
    }
    // context: rf_whimpering_veil_effect.::inherit().create.m.Description
    {
        en = "Mourn with me."
        es = ""
    }
    // context: rf_whimpering_veil_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Melee attackers suffering from [Grieving Malaise|Skill+rf_grieving_malaise_effect] must pass an additional [morale check|Concept.Morale]"
        es = ""
    }
    // context: rf_whimpering_veil_effect.::inherit().onDamageReceived.::Tactical.EventLog.logEx()
    {
        // ::Tactical.EventLog.logEx(::Const.UI.getColorizedEntityName(_attacker) + " fails to pierce " + ::Const.UI.getColorizedEntityName(actor) + "\'s " + this.getName());
        mode = "pattern"
        en = "<::Const.UI.getColorizedEntityName(_attacker)> fails to pierce <::Const.UI.getColorizedEntityName(actor)>'s <this.getName()>"
        es = ""
    }
    // context: rf_whimpering_veil_effect.::inherit().onGetHitFactorsAsTarget._tooltip.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::Reforged.NestedTooltips.getNestedSkillName(this) + " x" + numMoraleChecks)
        mode = "pattern"
        en = "<::Reforged.NestedTooltips.getNestedSkillName(this)> x<numMoraleChecks>"
        es = ""
    }
    // FILE: scripts\skills\effects\rf_worn_down_effect.nut
    // context: rf_worn_down_effect.::inherit().create.m.Name
    {
        en = "Worn Down"
        es = "Desgastado"
    }
    // context: rf_worn_down_effect.::inherit().create.m.Description
    {
        en = "This character is feeling worn down after receiving rather tiring attacks."
        es = ""
    }
    // context: rf_worn_down_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeMult(this.m.FatigueCostMult, {InvertColor = true}) + " more [Fatigue|Concept.Fatigue] built")
        mode = "pattern"
        en = "<::MSU.Text.colorizeMult(this.m.FatigueCostMult, {InvertColor=true})> more [Fatigue|Concept.Fatigue] built"
        es = ""
    }
    // context: rf_worn_down_effect.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeMult(this.m.InitiativeMult) + " less [Initiative|Concept.Initiative]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeMult(this.m.InitiativeMult)> less [Initiative|Concept.Initiative]"
        es = ""
    }
    // FILE: scripts\skills\injury\rf_black_eye_injury.nut
    // context: rf_black_eye_injury.::inherit().create.m.Name
    {
        en = "Black Eye"
        es = "Ojo morado"
    }
    // context: rf_black_eye_injury.::inherit().create.m.Description
    {
        en = "A powerful blow to the eye socket left the area bruised, swollen, and discolored."
        es = ""
    }
    // context: rf_black_eye_injury.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorNegative(this.m.VisionModifier) + " [Vision|Concept.SightDistance]")
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(this.m.VisionModifier)> [Vision|Concept.SightDistance]"
        es = ""
    }
    // FILE: scripts\skills\injury\rf_dislocated_jaw_injury.nut
    // context: rf_dislocated_jaw_injury.::inherit().create.m.Name
    {
        en = "Dislocated Jaw"
        es = "Mandíbula dislocada"
    }
    // context: rf_dislocated_jaw_injury.::inherit().create.m.Description
    {
        en = "A forceful impact to the jaw caused it to become dislocated, making it painful to breathe or communicate."
        es = ""
    }
    // context: rf_dislocated_jaw_injury.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeValue(this.m.FatigueRecoveryModifier, {AddSign = true}) + " [Fatigue Recovery|Concept.FatigueRecovery]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeValue(this.m.FatigueRecoveryModifier, {AddSign=true})> [Fatigue Recovery|Concept.FatigueRecovery]"
        es = ""
    }
    // context: rf_dislocated_jaw_injury.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeMult(this.m.BraveryMult) + " less [Resolve|Concept.Bravery] during skill use except attacks")
        mode = "pattern"
        en = "<::MSU.Text.colorizeMult(this.m.BraveryMult)> less [Resolve|Concept.Bravery] during skill use except attacks"
        es = ""
    }
    // FILE: scripts\skills\injury\rf_heat_stroke_injury.nut
    // context: rf_heat_stroke_injury.::inherit().create.m.Name
    {
        en = "Heat Stroke"
        es = "Golpe de calor"
    }
    // context: rf_heat_stroke_injury.::inherit().create.m.Description
    {
        en = "Being exposed to intense heat caused this character's body temperature to soar to dangerous levels."
        es = ""
    }
    // context: rf_heat_stroke_injury.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeMult(this.m.FatigueEffectMult, {InvertColor = true}) + " more [Fatigue|Concept.Fatigue] built")
        mode = "pattern"
        en = "<::MSU.Text.colorizeMult(this.m.FatigueEffectMult, {InvertColor=true})> more [Fatigue|Concept.Fatigue] built"
        es = ""
    }
    // FILE: scripts\skills\perks\perk_rf_angler.nut
    // context: perk_rf_angler.::inherit().onQueryTooltip._tooltip.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("When used at a distance of " + this.m.MaxDistanceForAPCostMult + " or fewer tiles the target must spend " + ::MSU.Text.colorizeMultWithText(this.m.BreakFreeAPCostMult) + " [Action Points|Concept.ActionPoints] to [$ $|Skill+break_free_skill]")
        mode = "pattern"
        en = "When used at a distance of <this.m.MaxDistanceForAPCostMult> or fewer tiles the target must spend <::MSU.Text.colorizeMultWithText(this.m.BreakFreeAPCostMult)> [Action Points|Concept.ActionPoints] to [$ $|Skill+break_free_skill]"
        es = ""
    }
    // FILE: scripts\skills\perks\perk_rf_battle_fervor.nut
    // context: perk_rf_battle_fervor.::inherit().create.m.Description
    {
        en = "This character will stop at nothing short of absolute victory."
        es = ""
    }
    // context: perk_rf_battle_fervor.::inherit().getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeMultWithText(mult) + " [Resolve|Concept.Bravery]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeMultWithText(mult)> [Resolve|Concept.Bravery]"
        es = ""
    }
    // context: perk_rf_battle_fervor.::inherit().getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Will expire upon losing [Confident|Concept.Morale] morale"
        es = ""
    }
    // context: perk_rf_battle_fervor.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Unless this character attacks, one stack will be lost upon ending this [turn|Concept.Turn]"
        es = ""
    }
    // FILE: scripts\skills\perks\perk_rf_bloodlust.nut
    // context: perk_rf_bloodlust.::inherit().create.m.Description
    {
        en = "This character gains increased vigor when inflicting fatalities."
        es = ""
    }
    // context: perk_rf_bloodlust.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeMult(mult) + " more [Resolve|Concept.Bravery]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeMult(mult)> more [Resolve|Concept.Bravery]"
        es = ""
    }
    // context: perk_rf_bloodlust.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeMult(mult) + " more [Initiative|Concept.Initiative]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeMult(mult)> more [Initiative|Concept.Initiative]"
        es = ""
    }
    // context: perk_rf_bloodlust.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeMult(mult) + " more [Fatigue recovered|Concept.FatigueRecovery] next [turn|Concept.Turn]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeMult(mult)> more [Fatigue recovered|Concept.FatigueRecovery] next [turn|Concept.Turn]"
        es = ""
    }
    // context: perk_rf_bloodlust.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("These effects are reduced by " + ::MSU.Text.colorNegative("-" + (this.m.MultPerStack * 100) + "%") + " every [turn|Concept.Turn] until another fatality")
        mode = "pattern"
        en = "These effects are reduced by <::MSU.Text.colorNegative(- + this.m.MultPerStack*100 + %)> every [turn|Concept.Turn] until another fatality"
        es = ""
    }
    // FILE: scripts\skills\perks\perk_rf_bulwark.nut
    // context: perk_rf_bulwark.::inherit().create.m.Description
    {
        en = "This character feels braver while wearing more durable armor!"
        es = ""
    }
    // context: perk_rf_bulwark.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorPositive("+" + bonus) + " [Resolve|Concept.Bravery] at [morale checks|Concept.Morale]")
        mode = "pattern"
        en = "<::MSU.Text.colorPositive(+ + bonus)> [Resolve|Concept.Bravery] at [morale checks|Concept.Morale]"
        es = ""
    }
    // context: perk_rf_bulwark.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Additional " + ::MSU.Text.colorPositive("+" + bonus) + " [Resolve|Concept.Bravery] at negative [morale checks|Concept.Morale]")
        mode = "pattern"
        en = "Additional <::MSU.Text.colorPositive(+ + bonus)> [Resolve|Concept.Bravery] at negative [morale checks|Concept.Morale]"
        es = ""
    }
    // context: perk_rf_bulwark.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Does nothing against mental attacks"
        es = ""
    }
    // FILE: scripts\skills\perks\perk_rf_combo.nut
    // context: perk_rf_combo.::inherit().create.m.Description
    {
        en = "The good old one-two!"
        es = ""
    }
    // context: perk_rf_combo.::inherit().getTooltip.minimumString
    {
        // local minimumString = this.m.ActionPointCostMin == 0 ? "" : " to a minimum of " + this.m.ActionPointCostMin;
        mode = "pattern"
        en = " to a minimum of <this.m.ActionPointCostMin>"
        es = ""
    }
    // context: perk_rf_combo.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString().format()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(format("Skills cost %s [Action Point(s)|Concept.ActionPoints]%s", ::MSU.Text.colorizeValue(this.m.ActionPointCostModifier, {InvertColor = true, AddSign = true}), minimumString))
        mode = "pattern"
        en = "Skills cost <::MSU.Text.colorizeValue(this.m.ActionPointCostModifier, {InvertColor=true, AddSign=true})> [Action Point(s)|Concept.ActionPoints]<minimumString>"
        es = ""
    }
    // context: perk_rf_combo.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Will expire upon using a non-free skill, [waiting|Concept.Wait] or ending your [turn|Concept.Turn]"
        es = ""
    }
    // FILE: scripts\skills\perks\perk_rf_concussive_strikes.nut
    // context: perk_rf_concussive_strikes.::inherit().onTargetHit.::Tactical.EventLog.log()
    {
        // ::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(actor) + " has stunned " + ::Const.UI.getColorizedEntityName(_targetEntity) + " for one turn");
        mode = "pattern"
        en = "<::Const.UI.getColorizedEntityName(actor)> has stunned <::Const.UI.getColorizedEntityName(_targetEntity)> for one turn"
        es = ""
    }
    // context: perk_rf_concussive_strikes.::inherit().onTargetHit.::Tactical.EventLog.log()
    {
        // ::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(actor) + " struck a blow that leaves " + ::Const.UI.getColorizedEntityName(_targetEntity) + " dazed for " + effect.m.TurnsLeft + " turns");
        mode = "pattern"
        en = "<::Const.UI.getColorizedEntityName(actor)> struck a blow that leaves <::Const.UI.getColorizedEntityName(_targetEntity)> dazed for <effect.m.TurnsLeft> turns"
        es = ""
    }
    // FILE: scripts\skills\perks\perk_rf_death_dealer.nut
    // context: perk_rf_death_dealer.::inherit().onQueryTooltip._tooltip.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Has " + ::MSU.Text.colorizeValue(10, {AddSign = true, AddPercent = true}) + " chance to hit due to " + ::Reforged.NestedTooltips.getNestedPerkName(this))
        mode = "pattern"
        en = "Has <::MSU.Text.colorizeValue(10, {AddSign=true, AddPercent=true})> chance to hit due to <::Reforged.NestedTooltips.getNestedPerkName(this)>"
        es = ""
    }
    // FILE: scripts\skills\perks\perk_rf_decisive.nut
    // context: perk_rf_decisive.::inherit().create.m.Description
    {
        en = "This character is capable of making quick and confident decisions without any hesitation."
        es = ""
    }
    // context: perk_rf_decisive.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeMultWithText(braveryMult) + " [Resolve|Concept.Bravery]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeMultWithText(braveryMult)> [Resolve|Concept.Bravery]"
        es = ""
    }
    // context: perk_rf_decisive.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Skills build up " + ::MSU.Text.colorizeMult(fatigueMult, {InvertColor = true}) + " less [Fatigue|Concept.Fatigue]")
        mode = "pattern"
        en = "Skills build up <::MSU.Text.colorizeMult(fatigueMult, {InvertColor=true})> less [Fatigue|Concept.Fatigue]"
        es = ""
    }
    // context: perk_rf_decisive.::inherit().getTooltip.ret.push().text
    {
        // text = "Deal " + ::MSU.Text.colorizeMult(damageMult) + " more damage"
        mode = "pattern"
        en = "Deal <::MSU.Text.colorizeMult(damageMult)> more damage"
        es = ""
    }
    // context: perk_rf_decisive.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "All stacks are lost when using [Wait|Concept.Wait]"
        es = ""
    }
    // FILE: scripts\skills\perks\perk_rf_deep_cuts.nut
    // context: perk_rf_deep_cuts.::inherit().create.m.Description
    {
        en = "This character is prepared to deal a particularly deep cut on the next attack against the same target."
        es = ""
    }
    // context: perk_rf_deep_cuts.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("The next " + ::MSU.Text.colorDamage("cutting") + " attack(s) this turn against " + ::MSU.Text.colorNegative(e.getName()) + " have a " + ::MSU.Text.colorizeMultWithText(this.m.ThresholdToInflictInjuryMult, {Text = ["higher", "lower"]}) + " [threshold|Concept.InjuryThreshold] to inflict [injuries|Concept.InjuryTemporary]")
        mode = "pattern"
        en = "The next <::MSU.Text.colorDamage(cutting)> attack(s) this turn against <::MSU.Text.colorNegative(e.getName())> have a <::MSU.Text.colorizeMultWithText(this.m.ThresholdToInflictInjuryMult, {Text=[higher, lower]})> [threshold|Concept.InjuryThreshold] to inflict [injuries|Concept.InjuryTemporary]"
        es = ""
    }
    // context: perk_rf_deep_cuts.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("These attacks also inflict [$ $|Skill+bleeding_effect] when dealing at least " + ::MSU.Text.colorDamage(::Const.Combat.MinDamageToApplyBleeding) + " damage to [Hitpoints|Concept.Hitpoints]")
        mode = "pattern"
        en = "These attacks also inflict [$ $|Skill+bleeding_effect] when dealing at least <::MSU.Text.colorDamage(::Const.Combat.MinDamageToApplyBleeding)> damage to [Hitpoints|Concept.Hitpoints]"
        es = ""
    }
    // context: perk_rf_deep_cuts.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString().::MSU.Text.colorNegative()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorNegative("Will expire upon attacking another target, moving, swapping an item, [waiting|Concept.Wait] or ending a [turn|Concept.Turn], or using any skill except a cutting attack"))
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(Will expire upon attacking another target, moving, swapping an item, [waiting|Concept.Wait] or ending a [turn|Concept.Turn], or using any skill except a cutting attack)>"
        es = ""
    }
    // FILE: scripts\skills\perks\perk_rf_double_strike.nut
    // context: perk_rf_double_strike.::inherit().create.m.Description
    {
        en = "Having just landed a hit, this character is ready to perform a powerful followup strike! The next attack will inflict more damage. If the attack misses, the effect is wasted."
        es = ""
    }
    // context: perk_rf_double_strike.::inherit().getTooltip.ret.push().text
    {
        // text = "Single target attacks deal " + ::MSU.Text.colorizeValue(this.m.DamageBonus, {AddSign = true, AddPercent = true}) + " more damage"
        mode = "pattern"
        en = "Single target attacks deal <::MSU.Text.colorizeValue(this.m.DamageBonus, {AddSign=true, AddPercent=true})> more damage"
        es = ""
    }
    // context: perk_rf_double_strike.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Will be lost upon moving, swapping an item, using any skill except a single-target attack, missing an attack, or [waiting|Concept.Wait] or ending the [turn|Concept.Turn]"
        es = ""
    }
    // FILE: scripts\skills\perks\perk_rf_dynamic_duo_abstract.nut
    // context: perk_rf_dynamic_duo_abstract.::inherit().create.m.Description
    {
        en = "Instead of fighting in a larger formation, this character has trained to fight as a duo and gains bonuses while there is only one nearby ally."
        es = ""
    }
    // context: perk_rf_dynamic_duo_abstract.::inherit().getTooltip.ret.push().text
    {
        // text = "Partner: " + this.m.PartnerSkill.getContainer().getActor().getName()
        mode = "pattern"
        en = "Partner: <this.m.PartnerSkill.getContainer().getActor().getName()>"
        es = ""
    }
    // context: perk_rf_dynamic_duo_abstract.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeValue(this.m.MeleeSkillModifier, {AddSign = true}) + " [Melee Skill|Concept.MeleeSkill] this [turn|Concept.Turn] against:"),
        mode = "pattern"
        en = "<::MSU.Text.colorizeValue(this.m.MeleeSkillModifier, {AddSign=true})> [Melee Skill|Concept.MeleeSkill] this [turn|Concept.Turn] against:"
        es = ""
    }
    // context: perk_rf_dynamic_duo_abstract.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeValue(this.m.MeleeDefenseModifier, {AddSign = true}) + " [Melee Defense|Concept.MeleeDefense] this [turn|Concept.Turn] against:"),
        mode = "pattern"
        en = "<::MSU.Text.colorizeValue(this.m.MeleeDefenseModifier, {AddSign=true})> [Melee Defense|Concept.MeleeDefense] this [turn|Concept.Turn] against:"
        es = ""
    }
    // FILE: scripts\skills\perks\perk_rf_en_garde.nut
    // context: perk_rf_en_garde.::inherit().isWeaponValid.::MSU.isKindOf()
    {
        // return _weapon.isItemType(::Const.Items.ItemType.RF_Southern) && ::MSU.isKindOf(_weapon, "weapon") && _weapon.isWeaponType(::Const.Items.WeaponType.Sword);
        mode = "pattern"
        en = "<::MSU.isKindOf(_weapon, , , weapon)&&_weapon.isWeaponType(::Const.Items.WeaponType.Sword)>"
        es = ""
    }
    // FILE: scripts\skills\perks\perk_rf_entrenched.nut
    // context: perk_rf_entrenched.::inherit().create.m.Description
    {
        en = "This character's confidence in combat is increased due to support from adjacent allies."
        es = ""
    }
    // context: perk_rf_entrenched.::inherit().getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorPositive("+" + bonus) + " [Ranged Skill|Concept.RangeSkill]")
        mode = "pattern"
        en = "<::MSU.Text.colorPositive(+ + bonus)> [Ranged Skill|Concept.RangeSkill]"
        es = ""
    }
    // context: perk_rf_entrenched.::inherit().getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorPositive("+" + bonus) + " [Ranged Defense|Concept.RangeDefense]")
        mode = "pattern"
        en = "<::MSU.Text.colorPositive(+ + bonus)> [Ranged Defense|Concept.RangeDefense]"
        es = ""
    }
    // context: perk_rf_entrenched.::inherit().getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorPositive("+" + bonus) + " [Resolve|Concept.Bravery]")
        mode = "pattern"
        en = "<::MSU.Text.colorPositive(+ + bonus)> [Resolve|Concept.Bravery]"
        es = ""
    }
    // FILE: scripts\skills\perks\perk_rf_exploit_opening.nut
    // context: perk_rf_exploit_opening.::inherit().create.m.Description
    {
        en = "This character is ready to exploit an opening in an attacker's stance who has missed an attack against this character."
        es = ""
    }
    // context: perk_rf_exploit_opening.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorNegative("+" + this.m.HitChanceIncrease) + " [Melee Skill|Concept.MeleeSkill] or ignore shield defense when attacking:")
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(+ + this.m.HitChanceIncrease)> [Melee Skill|Concept.MeleeSkill] or ignore shield defense when attacking:"
        es = ""
    }
    // context: perk_rf_exploit_opening.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Will expire upon your next attack or [waiting|Concept.Wait] or ending your [turn|Concept.Turn]"
        es = ""
    }
    // FILE: scripts\skills\perks\perk_rf_family_pride.nut
    // context: perk_rf_family_pride.::inherit().create.m.Description
    {
        en = "This character hails from a family who have no prejudice against pride."
        es = ""
    }
    // context: perk_rf_family_pride.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeMult(this.m.BraveryMult) + " more [Resolve|Concept.Bravery] against negative [morale checks|Concept.Morale]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeMult(this.m.BraveryMult)> more [Resolve|Concept.Bravery] against negative [morale checks|Concept.Morale]"
        es = ""
    }
    // FILE: scripts\skills\perks\perk_rf_fencer.nut
    // context: perk_rf_fencer.::inherit().onAfterUpdate.skill.m.Description
    {
        en = "A swift lunge towards a target up to 3 tiles away, followed by a precise thrusting attack to catch them unprepared. The faster you are, the more damage you do."
        es = ""
    }
    // FILE: scripts\skills\perks\perk_rf_feral_rage.nut
    // context: perk_rf_feral_rage.::inherit().create.m.Description
    {
        en = "The smell of blood and death sends you into an uncontrollable rage. Every taste of blood your weapon takes, every kill you make, and every hit you receive emboldens you and increases your lethality. Once in a rage, you must continuously feed it to keep it going."
        es = ""
    }
    // en = "<name:str> (x<n:int>)"
    // en base_es
    // context: perk_rf_feral_rage.::inherit().getTooltip.ret.extend().text
    {
        // text = ::MSU.Text.colorizeMult(1.0 + this.m.RageStacks * this.m.PerStackDamageMult) + " more melee damage"
        mode = "pattern"
        en = "<::MSU.Text.colorizeMult(1.0 + this.m.RageStacks*this.m.PerStackDamageMult)> more melee damage"
        es = ""
    }
    // context: perk_rf_feral_rage.::inherit().getTooltip.ret.extend().text
    {
        // text = ::MSU.Text.colorizeMult(::Math.maxf(this.m.MaxDamageReductionMult, 1.0 - this.m.RageStacks * this.m.PerStackDamageReductionMult), {InvertColor = true}) + " less damage received"
        mode = "pattern"
        en = "<::MSU.Text.colorizeMult(::Math.maxf(this.m.MaxDamageReductionMult, 1.0-this.m.RageStacks*this.m.PerStackDamageReductionMult), {InvertColor=true})> less damage received"
        es = ""
    }
    // context: perk_rf_feral_rage.::inherit().getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeValue(this.m.RageStacks * this.m.PerStackBraveryModifier, {AddSign = true}) + " [Resolve|Concept.Bravery]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeValue(this.m.RageStacks*this.m.PerStackBraveryModifier, {AddSign=true})> [Resolve|Concept.Bravery]"
        es = ""
    }
    // context: perk_rf_feral_rage.::inherit().getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeValue(this.m.RageStacks * this.m.PerStackInitiativeModifier, {AddSign = true}) + " [Initiative|Concept.Initiative]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeValue(this.m.RageStacks*this.m.PerStackInitiativeModifier, {AddSign=true})> [Initiative|Concept.Initiative]"
        es = ""
    }
    // context: perk_rf_feral_rage.::inherit().getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeValue(this.m.RageStacks * this.m.PerStackMeleeDefenseModifier, {AddSign = true}) + " [Melee Defense|Concept.MeleeDefense]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeValue(this.m.RageStacks*this.m.PerStackMeleeDefenseModifier, {AddSign=true})> [Melee Defense|Concept.MeleeDefense]"
        es = ""
    }
    // en = "<actor:str_tag> gains rage!"
    // en base_es
    // FILE: scripts\skills\perks\perk_rf_flail_spinner.nut
    // context: perk_rf_flail_spinner.::inherit().doSpinAttack.::logDebug().format()
    {
        // ::logDebug(format("[%s] is using skill [%s] on target [%s (%i)] due to %s", _user.getName(), _skill.getName(), _targetEntity.getName(), _targetEntity.getID(), this.m.Name));
        mode = "pattern"
        en = "[<_user.getName()>] is using skill [<_skill.getName()>] on target [<_targetEntity.getName()> (<_targetEntity.getID()>)] due to <this.m.Name>"
        es = ""
    }
    // context: perk_rf_flail_spinner.::inherit().doSpinAttack.::Tactical.EventLog.log()
    {
        // ::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(_user) + " is Spinning the Flail");
        mode = "pattern"
        en = "<::Const.UI.getColorizedEntityName(_user)> is Spinning the Flail"
        es = ""
    }
    // context: perk_rf_flail_spinner.::inherit().isSkillValid.::MSU.isKindOf()
    {
        // return !::MSU.isNull(weapon) && ::MSU.isKindOf(weapon, "weapon") && weapon.isWeaponType(::Const.Items.WeaponType.Flail);
        mode = "pattern"
        en = "<::MSU.isKindOf(weapon, , , weapon)&&weapon.isWeaponType(::Const.Items.WeaponType.Flail)>"
        es = ""
    }
    // FILE: scripts\skills\perks\perk_rf_fresh_and_furious.nut
    // context: perk_rf_fresh_and_furious.::inherit().create.m.Description
    {
        en = "This character is exceptionally fast when not fatigued."
        es = ""
    }
    // context: perk_rf_fresh_and_furious.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString().::MSU.Text.colorNegative()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorNegative("Disabled until this character uses [$ $|Skill+recover_skill]"))
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(Disabled until this character uses [$ $|Skill+recover_skill])>"
        es = ""
    }
    // context: perk_rf_fresh_and_furious.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("The next skill use will refund " + ::MSU.Text.colorizePct(this.m.ActionPointsRecoveredPct) + " of its [Action Point|Concept.ActionPoints] cost")
        mode = "pattern"
        en = "The next skill use will refund <::MSU.Text.colorizePct(this.m.ActionPointsRecoveredPct)> of its [Action Point|Concept.ActionPoints] cost"
        es = ""
    }
    // context: perk_rf_fresh_and_furious.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Does not expire when using skills that cost no [Action Points|Concept.ActionPoints] but will expire upon [waiting|Concept.Wait]"
        es = ""
    }
    // context: perk_rf_fresh_and_furious.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Becomes disabled when starting a turn with " + ::MSU.Text.colorizePct(this.m.FatigueThreshold, {InvertColor = true}) + " or more [Fatigue|Concept.Fatigue] built")
        mode = "pattern"
        en = "Becomes disabled when starting a turn with <::MSU.Text.colorizePct(this.m.FatigueThreshold, {InvertColor=true})> or more [Fatigue|Concept.Fatigue] built"
        es = ""
    }
    // context: perk_rf_fresh_and_furious.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString().format()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(format("Becomes disabled when starting a turn with %s (%s) or more [Fatigue|Concept.Fatigue] built", ::MSU.Text.colorizePct(this.m.FatigueThreshold, {InvertColor = true}), ::MSU.Text.colorNegative(::Math.round(this.m.FatigueThreshold * this.getContainer().getActor().getFatigueMax()))))
        mode = "pattern"
        en = "Becomes disabled when starting a turn with <::MSU.Text.colorizePct(this.m.FatigueThreshold, {InvertColor=true})> (<::MSU.Text.colorNegative(::Math.round(this.m.FatigueThreshold*this.getContainer().getActor().getFatigueMax()))>) or more [Fatigue|Concept.Fatigue] built"
        es = ""
    }
    // FILE: scripts\skills\perks\perk_rf_ghostlike.nut
    // context: perk_rf_ghostlike.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "The next movement will ignore [Zone of Control|Concept.ZoneOfControl]"
        es = ""
    }
    // context: perk_rf_ghostlike.::inherit().getTooltip.ret.push().text
    {
        // text = ::MSU.Text.colorizeMult(this.m.DamageTotalMult) + " more damage and " + ::MSU.Text.colorizePct(this.m.DirectDamageModifier, {AddSign = true}) + " damage ignoring armor against:",
        mode = "pattern"
        en = "<::MSU.Text.colorizeMult(this.m.DamageTotalMult)> more damage and <::MSU.Text.colorizePct(this.m.DirectDamageModifier, {AddSign=true})> damage ignoring armor against:"
        es = ""
    }
    // context: perk_rf_ghostlike.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "The damage bonus will be lost upon swapping an item or [waiting|Concept.Wait] or ending your [turn|Concept.Turn]"
        es = ""
    }
    // FILE: scripts\skills\perks\perk_rf_hybridization.nut
    // context: perk_rf_hybridization.::inherit().create.m.Description
    {
        en = "This character is skilled in both ranged and melee combat."
        es = ""
    }
    // context: perk_rf_hybridization.::inherit().getTooltip.ret.push().text
    {
        en = "Can switch to or from a throwing weapon for free"
        es = ""
    }
    // context: perk_rf_hybridization.::inherit().getTooltip.ret.push().text
    {
        en = "Will expire upon switching any item"
        es = ""
    }
    // context: perk_rf_hybridization.::inherit().onQueryTooltip._tooltip.push().text.::Reforged.Mod.Tooltips.parseString().format()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(format("Has %s chance to hit due to [%s|Perk+%s]", ::MSU.Text.colorizeValue(rangedBonus, {AddSign = true, AddPercent = true}), this.m.Name, this.ClassName))
        mode = "pattern"
        en = "Has <::MSU.Text.colorizeValue(rangedBonus, {AddSign=true, AddPercent=true})> chance to hit due to [<this.m.Name>|Perk+<this.ClassName>]"
        es = ""
    }
    // FILE: scripts\skills\perks\perk_rf_iron_sights.nut
    // context: perk_rf_iron_sights.::inherit().isSkillValid.::MSU.isKindOf()
    {
        // return ::MSU.isKindOf(weapon, "weapon") && (weapon.isWeaponType(::Const.Items.WeaponType.Crossbow) || weapon.isWeaponType(::Const.Items.WeaponType.Firearm));
        mode = "pattern"
        en = "<::MSU.isKindOf(weapon, , , weapon)&&weapon.isWeaponType(::Const.Items.WeaponType.Crossbow)||weapon.isWeaponType(::Const.Items.WeaponType.Firearm)>"
        es = ""
    }
    // FILE: scripts\skills\perks\perk_rf_king_of_all_weapons.nut
    // context: perk_rf_king_of_all_weapons.::inherit().create.m.Description
    {
        en = "This character is exceptionally skilled with the spear, which is known by many to be the king of all weapons."
        es = ""
    }
    // context: perk_rf_king_of_all_weapons.::inherit().onQueryTooltip._tooltip.push().text.::Reforged.Mod.Tooltips.parseString().format()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(format("Has %s chance to target the body part with the lower armor", ::MSU.Text.colorPositive(this.getChance() + "%")))
        mode = "pattern"
        en = "Has <::MSU.Text.colorPositive(this.getChance() + %)> chance to target the body part with the lower armor"
        es = ""
    }
    // FILE: scripts\skills\perks\perk_rf_man_of_steel.nut
    // context: perk_rf_man_of_steel.::inherit().create.m.Description
    {
        en = "Attacks against this character don't even cause a tickle."
        es = ""
    }
    // context: perk_rf_man_of_steel.::inherit().getTooltip.ret.push().text
    {
        // text = "Armor penetrating damage through Head Armor is reduced by " + ::MSU.Text.colorPositive(headBonus + "%")
        mode = "pattern"
        en = "Armor penetrating damage through Head Armor is reduced by <::MSU.Text.colorPositive(headBonus + %)>"
        es = ""
    }
    // context: perk_rf_man_of_steel.::inherit().getTooltip.ret.push().text.::MSU.Text.colorNegative()
    {
        // text = ::MSU.Text.colorNegative("This character\'s Head Armor is too damaged")
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(This character's Head Armor is too damaged)>"
        es = ""
    }
    // context: perk_rf_man_of_steel.::inherit().getTooltip.ret.push().text
    {
        // text = "Armor penetrating damage through Body Armor is reduced by " + ::MSU.Text.colorPositive(bodyBonus + "%")
        mode = "pattern"
        en = "Armor penetrating damage through Body Armor is reduced by <::MSU.Text.colorPositive(bodyBonus + %)>"
        es = ""
    }
    // context: perk_rf_man_of_steel.::inherit().getTooltip.ret.push().text.::MSU.Text.colorNegative()
    {
        // text = ::MSU.Text.colorNegative("This character\'s Body Armor is too damaged")
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(This character's Body Armor is too damaged)>"
        es = ""
    }
    // FILE: scripts\skills\perks\perk_rf_mauler.nut
    // context: perk_rf_mauler.::inherit().onQueryTooltip._tooltip.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Inflicts additional [$ $|Skill+bleeding_effect] due to " + ::Reforged.NestedTooltips.getNestedPerkName(this))
        mode = "pattern"
        en = "Inflicts additional [$ $|Skill+bleeding_effect] due to <::Reforged.NestedTooltips.getNestedPerkName(this)>"
        es = ""
    }
    // context: perk_rf_mauler.::inherit().isSkillValid.::MSU.isKindOf()
    {
        // return ::MSU.isKindOf(weapon, "weapon") && weapon.isWeaponType(this.m.RequiredWeaponType);
        mode = "pattern"
        en = "<::MSU.isKindOf(weapon, , , weapon)&&weapon.isWeaponType(this.m.RequiredWeaponType)>"
        es = ""
    }
    // FILE: scripts\skills\perks\perk_rf_offhand_training.nut
    // context: perk_rf_offhand_training.::inherit().create.m.Description
    {
        en = "This character is skilled in the use of offhand items such as tools and bucklers."
        es = ""
    }
    // context: perk_rf_offhand_training.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("The first use of any offhand item weighing less than " + ::MSU.Text.colorNegative(-this.m.StaminaModifierThreshold) + " this [turn|Concept.Turn] costs no [Action Points|Concept.ActionPoints]")
        mode = "pattern"
        en = "The first use of any offhand item weighing less than <::MSU.Text.colorNegative(-this.m.StaminaModifierThreshold)> this [turn|Concept.Turn] costs no [Action Points|Concept.ActionPoints]"
        es = ""
    }
    // FILE: scripts\skills\perks\perk_rf_opportunist.nut
    // context: perk_rf_opportunist.::inherit().create.m.Description
    {
        en = "This character wastes no opportunity to pull a weapon out of an enemy's corpse, only to launch it towards another!"
        es = ""
    }
    // context: perk_rf_opportunist.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString().format()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(format("The next %i %s attack(s) during this battle have their [Action Point|Concept.ActionPoints] costs %s. This effect expires in %s [turn(s)|Concept.Turn]", this.m.AttacksRemaining, weaponTypeName, ::MSU.Text.colorPositive("halved"), ::MSU.Text.colorNegative(this.m.TurnsRemaining)))
        mode = "pattern"
        en = "The next <this.m.AttacksRemaining> <weaponTypeName> attack(s) during this battle have their [Action Point|Concept.ActionPoints] costs <::MSU.Text.colorPositive(halved)>. This effect expires in <::MSU.Text.colorNegative(this.m.TurnsRemaining)> [turn(s)|Concept.Turn]"
        es = ""
    }
    // context: perk_rf_opportunist.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString().format()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(format("The next %s attack before [waiting|Concept.Wait] or ending the [turn|Concept.Turn] costs %s [Action Points|Concept.ActionPoints] and builds %s [Fatigue|Concept.Fatigue]", weaponTypeName, ::MSU.Text.colorPositive("no"), ::MSU.Text.colorizeMultWithText(this.m.FatigueCostMult, {InvertColor = true})))
        mode = "pattern"
        en = "The next <weaponTypeName> attack before [waiting|Concept.Wait] or ending the [turn|Concept.Turn] costs <::MSU.Text.colorPositive(no)> [Action Points|Concept.ActionPoints] and builds <::MSU.Text.colorizeMultWithText(this.m.FatigueCostMult, {InvertColor=true})> [Fatigue|Concept.Fatigue]"
        es = ""
    }
    // context: perk_rf_opportunist.::inherit().onQueryTileTooltip._tooltip.push().text
    {
        // text = "Can be used for " + ::MSU.Text.colorPositive(this.getName())
        mode = "pattern"
        en = "Can be used for <::MSU.Text.colorPositive(this.getName())>"
        es = ""
    }
    // FILE: scripts\skills\perks\perk_rf_pattern_recognition.nut
    // context: perk_rf_pattern_recognition.::inherit().create.m.Description
    {
        en = "This character is quick to understand the fighting style of opponents, getting better at fighting them as the combat draws on."
        es = ""
    }
    // context: perk_rf_pattern_recognition.::inherit().getTooltip.opponents.push().text
    {
        // text = ::MSU.Text.colorPositive("+" + this.getBonus(opponentID)) + " against " + ::Reforged.Mod.Tooltips.parseString(::Reforged.NestedTooltips.getNestedEntityName(opponent)),
        mode = "pattern"
        en = "<::MSU.Text.colorPositive(+ + this.getBonus(opponentID))> against <::Reforged.Mod.Tooltips.parseString(::Reforged.NestedTooltips.getNestedEntityName(opponent))>"
        es = ""
    }
    // context: perk_rf_pattern_recognition.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Increased [Melee Skill|Concept.MeleeSkill] and [Melee Defense|Concept.MeleeDefense]"
        es = ""
    }
    // FILE: scripts\skills\perks\perk_rf_phalanx.nut
    // context: perk_rf_phalanx.::inherit().create.m.Description
    {
        en = "This character is highly skilled in fighting in formation."
        es = ""
    }
    // context: perk_rf_phalanx.::inherit().getTooltip.damageTypeString
    {
        // local damageTypeString = requiredDamageType == null ? "attacking" : "attacking with a " + ::Const.Damage.getDamageTypeName(requiredDamageType).tolower() + " attack";
        en = "attacking"
        es = ""
    }
    // context: perk_rf_phalanx.::inherit().getTooltip.damageTypeString
    {
        // local damageTypeString = requiredDamageType == null ? "attacking" : "attacking with a " + ::Const.Damage.getDamageTypeName(requiredDamageType).tolower() + " attack";
        mode = "pattern"
        en = "attacking with a <::Const.Damage.getDamageTypeName(requiredDamageType).tolower()> attack"
        es = ""
    }
    // context: perk_rf_phalanx.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeValue(reachModifier, {AddSign = true}) + " [Reach|Concept.Reach] when defending or " + damageTypeString)
        mode = "pattern"
        en = "<::MSU.Text.colorizeValue(reachModifier, {AddSign=true})> [Reach|Concept.Reach] when defending or <damageTypeString>"
        es = ""
    }
    // context: perk_rf_phalanx.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Ignore the defense malus from being [surrounded|Concept.Surrounding] by up to " + ::MSU.Text.colorizeValue(surroundModifier) + " opponents")
        mode = "pattern"
        en = "Ignore the defense malus from being [surrounded|Concept.Surrounding] by up to <::MSU.Text.colorizeValue(surroundModifier)> opponents"
        es = ""
    }
    // context: perk_rf_phalanx.::inherit().isShieldValid._shield.getID().find()
    {
        // return _shield.getID().find("buckler") == null;
        mode = "pattern"
        en = "<_shield.getID().find(buckler)==null>"
        es = ""
    }
    // FILE: scripts\skills\perks\perk_rf_poise.nut
    // context: perk_rf_poise.::inherit().create.m.Description
    {
        en = "This character moves lithely, turning incoming attacks into somewhat glancing hits."
        es = ""
    }
    // context: perk_rf_poise.::inherit().getTooltip.ret.push().text.::MSU.Text.colorNegative()
    {
        // text = ::MSU.Text.colorNegative("This character\'s body and head armor are too heavy to gain any damage reduction from " + this.m.Name)
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(This character's body and head armor are too heavy to gain any damage reduction from  + this.m.Name)>"
        es = ""
    }
    // FILE: scripts\skills\perks\perk_rf_promised_potential.nut
    // context: perk_rf_promised_potential.::inherit().onUpdateLevel.actor.improveMood()
    {
        en = "Realized potential"
        es = ""
    }
    // context: perk_rf_promised_potential.::inherit().onUpdateLevel
    {
        // actor.getBackground().m.Description += " Once a dreg of society, with your help, " + actor.getNameOnly() + " has grown into a full-fledged mercenary.";
        mode = "pattern"
        en = " Once a dreg of society, with your help, <actor.getNameOnly()> has grown into a full-fledged mercenary."
        es = ""
    }
    // FILE: scripts\skills\perks\perk_rf_rebuke.nut
    // context: perk_rf_rebuke.::inherit().create.m.Description
    {
        en = "This character has a chance to return any missed melee attacks from adjacent attackers with a free attack."
        es = ""
    }
    // context: perk_rf_rebuke.::inherit().getTooltip.ret.push().text
    {
        // text = ::MSU.Text.colorizeValue(this.getChance(), {AddPercent = true}) + " chance to perform a free attack against characters who miss a melee attack against this character"
        mode = "pattern"
        en = "<::MSU.Text.colorizeValue(this.getChance(), {AddPercent=true})> chance to perform a free attack against characters who miss a melee attack against this character"
        es = ""
    }
    // context: perk_rf_rebuke.::inherit().getTooltip.ret.push().text
    {
        en = "The attack will build [Fatigue|Concept.Fatigue] unless you pass a [morale check|Concept.Morale]"
        es = ""
    }
    // context: perk_rf_rebuke.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString().::MSU.Text.colorNegative()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorNegative("Requires a melee attack that exerts [Zone of Control|Concept.ZoneOfControl]"))
        mode = "pattern"
        en = "<::MSU.Text.colorNegative(Requires a melee attack that exerts [Zone of Control|Concept.ZoneOfControl])>"
        es = ""
    }
    // FILE: scripts\skills\perks\perk_rf_retribution.nut
    // context: perk_rf_retribution.::inherit().create.m.Description
    {
        en = "This character hits significantly harder after taking a hit."
        es = ""
    }
    // FILE: scripts\skills\perks\perk_rf_rising_star.nut
    // context: perk_rf_rising_star.::inherit().create.m.Description
    {
        en = "This character is a destined for greatness."
        es = ""
    }
    // context: perk_rf_rising_star.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Will gain " + ::MSU.Text.colorPositive(this.m.PerkPointsToGain) + " [perk points|Concept.Perk] at [level|Concept.Level] " + (this.m.StartLevel + this.m.LevelsRequiredForPerk))
        mode = "pattern"
        en = "Will gain <::MSU.Text.colorPositive(this.m.PerkPointsToGain)> [perk points|Concept.Perk] at [level|Concept.Level] <this.m.StartLevel + this.m.LevelsRequiredForPerk>"
        es = ""
    }
    // FILE: scripts\skills\perks\perk_rf_sanguinary.nut
    // context: perk_rf_sanguinary.::inherit().create.m.Description
    {
        en = "Gruesome kills revitalize you!"
        es = ""
    }
    // context: perk_rf_sanguinary.::inherit().getTooltip.weaponString
    {
        // local weaponString = this.m.RequiredWeaponType == null ? "" : " from a " + ::Const.Items.getWeaponTypeName(this.m.RequiredWeaponType);
        mode = "pattern"
        en = " from a <::Const.Items.getWeaponTypeName(this.m.RequiredWeaponType)>"
        es = ""
    }
    // context: perk_rf_sanguinary.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString().format()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(format("The next %i%s attack(s) during your [turn|Concept.Turn]%s will recover %s [Action Points|Concept.ActionPoints] if they cause a fatality", this.m.UsesRemaining, attackString, weaponString, ::MSU.Text.colorPositive(this.m.RestoredActionPoints)))
        mode = "pattern"
        en = "The next <this.m.UsesRemaining><attackString> attack(s) during your [turn|Concept.Turn]<weaponString> will recover <::MSU.Text.colorPositive(this.m.RestoredActionPoints)> [Action Points|Concept.ActionPoints] if they cause a fatality"
        es = ""
    }
    // FILE: scripts\skills\perks\perk_rf_second_wind.nut
    // context: perk_rf_second_wind.::inherit().create.m.Description
    {
        en = "Upon waiting for a moment, this character will regain the strength for one more push."
        es = ""
    }
    // context: perk_rf_second_wind.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Will recover [Action Points|Concept.ActionPoints] upon [waiting|Concept.Wait] to end up with " + ::MSU.Text.colorPositive(this.m.ActionPointsTarget) + " total [Action Points|Concept.ActionPoints]")
        mode = "pattern"
        en = "Will recover [Action Points|Concept.ActionPoints] upon [waiting|Concept.Wait] to end up with <::MSU.Text.colorPositive(this.m.ActionPointsTarget)> total [Action Points|Concept.ActionPoints]"
        es = ""
    }
    // context: perk_rf_second_wind.::inherit().onWaitTurn.::Tactical.EventLog.log()
    {
        // ::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(actor) + " recovers " + ::MSU.Text.colorPositive(recoveredActionPoints) + " Action Point(s)");
        mode = "pattern"
        en = "<::Const.UI.getColorizedEntityName(actor)> recovers <::MSU.Text.colorPositive(recoveredActionPoints)> Action Point(s)"
        es = ""
    }
    // FILE: scripts\skills\perks\perk_rf_shield_sergeant.nut
    // context: perk_rf_shield_sergeant.::inherit().onCombatStarted.::Tactical.EventLog.log()
    {
        // ::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(ally) + " uses Shieldwall due to " + ::Const.UI.getColorizedEntityName(this.getContainer().getActor()) + "\'s " + this.getName() + " perk");
        mode = "pattern"
        en = "<::Const.UI.getColorizedEntityName(ally)> uses Shieldwall due to <::Const.UI.getColorizedEntityName(this.getContainer().getActor())>'s <this.getName()> perk"
        es = ""
    }
    // FILE: scripts\skills\perks\perk_rf_skirmisher.nut
    // context: perk_rf_skirmisher.::inherit().create.m.Description
    {
        en = "This character moves faster than most."
        es = ""
    }
    // context: perk_rf_skirmisher.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorPositive("+" + initBonus) + " [Initiative|Concept.Initiative]")
        mode = "pattern"
        en = "<::MSU.Text.colorPositive(+ + initBonus)> [Initiative|Concept.Initiative]"
        es = ""
    }
    // context: perk_rf_skirmisher.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("[Initiative|Concept.Initiative] loss due to built [Fatigue|Concept.Fatigue] is reduced by " + ::MSU.Text.colorPositive("50%"))
        mode = "pattern"
        en = "[Initiative|Concept.Initiative] loss due to built [Fatigue|Concept.Fatigue] is reduced by <::MSU.Text.colorPositive(50%)>"
        es = ""
    }
    // FILE: scripts\skills\perks\perk_rf_soul_link.nut
    // context: perk_rf_soul_link.::inherit().create.m.Description.::Reforged.Mod.Tooltips.parseString()
    {
        en = "This character has established a link with the souls of adjacent allies redirecting a portion of all incoming [Hitpoints|Concept.Hitpoints] damage."
        es = ""
    }
    // context: perk_rf_soul_link.::inherit().create.m.KilledString
    {
        en = "Died from Soul Link"
        es = ""
    }
    // context: perk_rf_soul_link.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorPositive((this.m.TransferedPart * 100) + "%") + " of damage received to [Hitpoints|Concept.Hitpoints] is redirected")
        mode = "pattern"
        en = "<::MSU.Text.colorPositive(this.m.TransferedPart*100 + %)> of damage received to [Hitpoints|Concept.Hitpoints] is redirected"
        es = ""
    }
    // FILE: scripts\skills\perks\perk_rf_steady_brace.nut
    // context: perk_rf_steady_brace.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Crossbows have " + ::MSU.Text.colorizeMult(1.0 + this.m.DamageDirectAddModifier, {AddSign = true}) + " armor penetration")
        mode = "pattern"
        en = "Crossbows have <::MSU.Text.colorizeMult(1.0 + this.m.DamageDirectAddModifier, {AddSign=true})> armor penetration"
        es = ""
    }
    // context: perk_rf_steady_brace.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Firearms have " + ::MSU.Text.colorizeValue(this.m.RangedSkillModifier, {AddSign = true, AddPercent = true}) + " chance to hit")
        mode = "pattern"
        en = "Firearms have <::MSU.Text.colorizeValue(this.m.RangedSkillModifier, {AddSign=true, AddPercent=true})> chance to hit"
        es = ""
    }
    // context: perk_rf_steady_brace.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Will expire upon moving or swapping any item"
        es = ""
    }
    // FILE: scripts\skills\perks\perk_rf_strength_in_numbers.nut
    // context: perk_rf_strength_in_numbers.::inherit().create.m.Description
    {
        en = "This character's martial prowess increases when fighting adjacent to allies."
        es = ""
    }
    // context: perk_rf_strength_in_numbers.::inherit().getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorPositive("+" + bonus) + " [Melee Skill|Concept.MeleeSkill]")
        mode = "pattern"
        en = "<::MSU.Text.colorPositive(+ + bonus)> [Melee Skill|Concept.MeleeSkill]"
        es = ""
    }
    // context: perk_rf_strength_in_numbers.::inherit().getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorPositive("+" + bonus) + " [Melee Defense|Concept.MeleeDefense]")
        mode = "pattern"
        en = "<::MSU.Text.colorPositive(+ + bonus)> [Melee Defense|Concept.MeleeDefense]"
        es = ""
    }
    // context: perk_rf_strength_in_numbers.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorPositive("+" + this.getResolveBonus()) + " [Resolve|Concept.Bravery]")
        mode = "pattern"
        en = "<::MSU.Text.colorPositive(+ + this.getResolveBonus())> [Resolve|Concept.Bravery]"
        es = ""
    }
    // FILE: scripts\skills\perks\perk_rf_survival_instinct.nut
    // context: perk_rf_survival_instinct.::inherit().create.m.Description
    {
        en = "This character's senses are heightened when faced with mortal danger."
        es = ""
    }
    // context: perk_rf_survival_instinct.::inherit().getName
    {
        // name += "(x" + this.m.HitStacks + " hits, x" + this.m.MissStacks + " misses)";
        mode = "pattern"
        en = "(x<this.m.HitStacks> hits, x<this.m.MissStacks> misses)"
        es = ""
    }
    // context: perk_rf_survival_instinct.::inherit().getName
    {
        // name += "(x" + this.m.HitStacks + " hits)";
        mode = "pattern"
        en = "(x<this.m.HitStacks> hits)"
        es = ""
    }
    // context: perk_rf_survival_instinct.::inherit().getName
    {
        // name += "(x" + this.m.MissStacks + " misses)";
        mode = "pattern"
        en = "(x<this.m.MissStacks> misses)"
        es = ""
    }
    // FILE: scripts\skills\perks\perk_rf_sweeping_strikes.nut
    // context: perk_rf_sweeping_strikes.::inherit().create.m.Description
    {
        en = "This character is swinging his weapon in large sweeping motions, making it harder to approach him."
        es = ""
    }
    // context: perk_rf_sweeping_strikes.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeValue(this.m.ReachBonus, {AddSign = true}) + " [Reach|Concept.Reach]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeValue(this.m.ReachBonus, {AddSign=true})> [Reach|Concept.Reach]"
        es = ""
    }
    // context: perk_rf_sweeping_strikes.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeValue(this.m.ReachBonus, {AddSign = true}) + " [Reach|Concept.Reach] against attacks from:")
        mode = "pattern"
        en = "<::MSU.Text.colorizeValue(this.m.ReachBonus, {AddSign=true})> [Reach|Concept.Reach] against attacks from:"
        es = ""
    }
    // FILE: scripts\skills\perks\perk_rf_swift_stabs.nut
    // context: perk_rf_swift_stabs.::inherit().create.m.Description
    {
        en = "This character has successfully found an opening in the target's armor and can quickly deliver several deadly stabs."
        es = ""
    }
    // context: perk_rf_swift_stabs.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString().format()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(format("[Action Point|Concept.ActionPoints] costs of%s%s attacks are %s by %s to a minimum of %i", damageTypeString, weaponTypeString, ::MSU.Text.colorizeValue(this.m.ActionPointCostModifier, {InvertColor = true, AddSign = true}), this.m.ActionPointCostMin))
        mode = "pattern"
        en = "<format([Action Point|Concept.ActionPoints] costs of%s%s attacks are %s by %s to a minimum of %i, damageTypeString, weaponTypeString, ::MSU.Text.colorizeValue(this.m.ActionPointCostModifier, {InvertColor=true, AddSign=true}), this.m.ActionPointCostMin)>"
        es = ""
    }
    // context: perk_rf_swift_stabs.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Will expire upon killing the target, switching targets, missing an attack, using any non-attack skill, swapping your weapon, or [waiting|Concept.Wait] or ending your [turn|Concept.Turn]"
        es = ""
    }
    // FILE: scripts\skills\perks\perk_rf_swordmaster_metzger.nut
    // context: perk_rf_swordmaster_metzger.::inherit().onQueryTooltip._tooltip.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Applies [$ $|Skill+bleeding_effect] due to " + ::Reforged.NestedTooltips.getNestedPerkName(this))
        mode = "pattern"
        en = "Applies [$ $|Skill+bleeding_effect] due to <::Reforged.NestedTooltips.getNestedPerkName(this)>"
        es = ""
    }
    // FILE: scripts\skills\perks\perk_rf_swordmaster_precise.nut
    // context: perk_rf_swordmaster_precise.::inherit().create.m.Description.::Reforged.Mod.Tooltips.parseString()
    {
        en = "This character is exceptionally precise with the sword, able to consistently strike at the most vulnerable parts. This effect becomes stronger with each [level|Concept.Level]."
        es = ""
    }
    // context: perk_rf_swordmaster_precise.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeValue(skillModifier, {AddSign = true}) + " [Melee Skill|Concept.MeleeSkill]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeValue(skillModifier, {AddSign=true})> [Melee Skill|Concept.MeleeSkill]"
        es = ""
    }
    // context: perk_rf_swordmaster_precise.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeValue(defenseModifier, {AddSign = true}) + " [Melee Defense|Concept.MeleeDefense]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeValue(defenseModifier, {AddSign=true})> [Melee Defense|Concept.MeleeDefense]"
        es = ""
    }
    // context: perk_rf_swordmaster_precise.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeMult(1.0 + this.getDirectDamageModifier(), {AddSign = true}) + " damage ignoring armor")
        mode = "pattern"
        en = "<::MSU.Text.colorizeMult(1.0 + this.getDirectDamageModifier(), {AddSign=true})> damage ignoring armor"
        es = ""
    }
    // FILE: scripts\skills\perks\perk_rf_tempo.nut
    // context: perk_rf_tempo.::inherit().create.m.Description
    {
        en = "This character is building upon the advantage of going first in the flow of battle."
        es = ""
    }
    // context: perk_rf_tempo.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeValue(initiativeBonus, {AddSign = true}) + " [Initiative|Concept.Initiative]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeValue(initiativeBonus, {AddSign=true})> [Initiative|Concept.Initiative]"
        es = ""
    }
    // context: perk_rf_tempo.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeValue(this.m.APBonusThisTurn, {AddSign = true}) + " [Action Point(s)|Concept.ActionPoints]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeValue(this.m.APBonusThisTurn, {AddSign=true})> [Action Point(s)|Concept.ActionPoints]"
        es = ""
    }
    // context: perk_rf_tempo.::inherit().getTooltip.startString
    {
        // local startString = this.m.RequiredWeaponType == null ? "Attacks" : ::Const.Items.getWeaponTypeName(this.m.RequiredWeaponType) + " attacks";
        en = "Attacks"
        es = ""
    }
    // context: perk_rf_tempo.::inherit().getTooltip.startString
    {
        // local startString = this.m.RequiredWeaponType == null ? "Attacks" : ::Const.Items.getWeaponTypeName(this.m.RequiredWeaponType) + " attacks";
        mode = "pattern"
        en = "<::Const.Items.getWeaponTypeName(this.m.RequiredWeaponType)> attacks"
        es = ""
    }
    // context: perk_rf_tempo.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(startString + " build up " + ::MSU.Text.colorizeMultWithText(this.m.FatBonusThisTurn, {InvertColor = true}) + " [Fatigue|Concept.Fatigue]")
        mode = "pattern"
        en = "<startString> build up <::MSU.Text.colorizeMultWithText(this.m.FatBonusThisTurn, {InvertColor=true})> [Fatigue|Concept.Fatigue]"
        es = ""
    }
    // context: perk_rf_tempo.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "The [Initiative|Concept.Initiative] bonus has been carried over from the previous [turn|Concept.Turn] and will expire after using a skill or upon [waiting|Concept.Wait] or ending this [turn|Concept.Turn]"
        es = ""
    }
    // context: perk_rf_tempo.::inherit().getTooltip.nextTurnBonus.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeValue(this.getAPModifier(), {AddSign = true}) + " [Action Points|Concept.ActionPoints]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeValue(this.getAPModifier(), {AddSign=true})> [Action Points|Concept.ActionPoints]"
        es = ""
    }
    // context: perk_rf_tempo.::inherit().getTooltip.nextTurnBonus.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(startString + " build up " + ::MSU.Text.colorizeMultWithText(this.getFatigueCostMultMult(), {InvertColor = true}) + " [Fatigue|Concept.Fatigue]")
        mode = "pattern"
        en = "<startString> build up <::MSU.Text.colorizeMultWithText(this.getFatigueCostMultMult(), {InvertColor=true})> [Fatigue|Concept.Fatigue]"
        es = ""
    }
    // context: perk_rf_tempo.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "In the next [turn|Concept.Turn]:"
        es = ""
    }
    // FILE: scripts\skills\perks\perk_rf_terrifying_visage.nut
    // en = "<actor:str_tag> is horrified"
    // en base_es
    // FILE: scripts\skills\perks\perk_rf_the_rush_of_battle.nut
    // context: perk_rf_the_rush_of_battle.::inherit().create.m.Description
    {
        en = "This character is in the thick of battle. The heart beats faster, pumping fresh blood through the veins."
        es = ""
    }
    // en = "<name:str> (x<n:int>)"
    // en base_es
    // context: perk_rf_the_rush_of_battle.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorPositive("+" + bonus) + " [Initiative|Concept.Initiative]")
        mode = "pattern"
        en = "<::MSU.Text.colorPositive(+ + bonus)> [Initiative|Concept.Initiative]"
        es = ""
    }
    // context: perk_rf_the_rush_of_battle.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Skills build up " + ::MSU.Text.colorPositive(bonus + "%") + " less [Fatigue|Concept.Fatigue]")
        mode = "pattern"
        en = "Skills build up <::MSU.Text.colorPositive(bonus + %)> less [Fatigue|Concept.Fatigue]"
        es = ""
    }
    // context: perk_rf_the_rush_of_battle.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Will lose " + ::MSU.Text.colorNegative(stacksToLose) + " stack(s) at the end of this [turn|Concept.Turn]")
        mode = "pattern"
        en = "Will lose <::MSU.Text.colorNegative(stacksToLose)> stack(s) at the end of this [turn|Concept.Turn]"
        es = ""
    }
    // FILE: scripts\skills\perks\perk_rf_trip_artist.nut
    // context: perk_rf_trip_artist.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "The next melee attack against an adjacent target will [stagger|Skill+staggered_effect] them"
        es = ""
    }
    // FILE: scripts\skills\perks\perk_rf_unstoppable.nut
    // context: perk_rf_unstoppable.::inherit().create.m.Description
    {
        en = "This character is like a boulder rolling down a hill. Unstoppable!"
        es = ""
    }
    // context: perk_rf_unstoppable.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeValue(this.getAPBonus(), {AddSign = true}) + " [Action Points|Concept.ActionPoints]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeValue(this.getAPBonus(), {AddSign=true})> [Action Points|Concept.ActionPoints]"
        es = ""
    }
    // context: perk_rf_unstoppable.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeValue(this.getInitiativeBonus(), {AddSign = true}) + " [Initiative|Concept.Initiative]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeValue(this.getInitiativeBonus(), {AddSign=true})> [Initiative|Concept.Initiative]"
        es = ""
    }
    // context: perk_rf_unstoppable.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Will expire upon using [Wait|Concept.Wait] or [$ $|Skill+recover_skill] or getting [$ $|Skill+stunned_effect], rooted, or [$ $|Skill+staggered_effect] or ending the [turn|Concept.Turn] with more than " + ::Math.floor(this.getContainer().getActor().getActionPointsMax() / 2) + " [Action Points|Concept.ActionPoints] remaining")
        mode = "pattern"
        en = "Will expire upon using [Wait|Concept.Wait] or [$ $|Skill+recover_skill] or getting [$ $|Skill+stunned_effect], rooted, or [$ $|Skill+staggered_effect] or ending the [turn|Concept.Turn] with more than <::Math.floor(this.getContainer().getActor().getActionPointsMax()/2)> [Action Points|Concept.ActionPoints] remaining"
        es = ""
    }
    // context: perk_rf_unstoppable.::inherit().onQueryTooltip._tooltip.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Will cause you to lose all stacks of " + ::Reforged.NestedTooltips.getNestedPerkName(this))
        mode = "pattern"
        en = "Will cause you to lose all stacks of <::Reforged.NestedTooltips.getNestedPerkName(this)>"
        es = ""
    }
    // FILE: scripts\skills\perks\perk_rf_vanquisher.nut
    // context: perk_rf_vanquisher.::inherit().create.m.Description
    {
        en = "Having just killed an opponent, this character is eager to take on another one!"
        es = ""
    }
    // context: perk_rf_vanquisher.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("The next skill used costs " + ::MSU.Text.colorPositive("half") + " [Action Points|Concept.ActionPoints]")
        mode = "pattern"
        en = "The next skill used costs <::MSU.Text.colorPositive(half)> [Action Points|Concept.ActionPoints]"
        es = ""
    }
    // context: perk_rf_vanquisher.::inherit().getTooltip.ret.push().text
    {
        en = "Will expire upon taking any action other than a skill usage"
        es = ""
    }
    // FILE: scripts\skills\perks\perk_rf_vengeful_spite.nut
    // context: perk_rf_vengeful_spite.::inherit().create.m.Description
    {
        en = "This character deals increasingly more damage as allies die nearby."
        es = ""
    }
    // context: perk_rf_vengeful_spite.::inherit().getTooltip.ret.push().text
    {
        // text = ::MSU.Text.colorPositive(this.getBonus() + "%") + " more damage dealt"
        mode = "pattern"
        en = "<::MSU.Text.colorPositive(this.getBonus() + %)> more damage dealt"
        es = ""
    }
    // FILE: scripts\skills\perks\perk_rf_vigilant.nut
    // context: perk_rf_vigilant.::inherit().create.m.Description.::Reforged.Mod.Tooltips.parseString()
    {
        en = "This character's eye is keen, his movements keener. Gain a portion of unspent [Action Points|Concept.ActionPoints] from the previous [turn|Concept.Turn]."
        es = ""
    }
    // context: perk_rf_vigilant.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeValue(this.m.CurrBonus, {AddSign = true}) + " [Action Points|Concept.ActionPoints]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeValue(this.m.CurrBonus, {AddSign=true})> [Action Points|Concept.ActionPoints]"
        es = ""
    }
    // FILE: scripts\skills\perks\perk_rf_vigorous_assault.nut
    // context: perk_rf_vigorous_assault.::inherit().create.m.Description
    {
        en = "The momentum of this character's movement lends to an easier and faster attack."
        es = ""
    }
    // context: perk_rf_vigorous_assault.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("The next attack costs " + ::MSU.Text.colorizeValue(actionPointCostModifier, {AddSign = true, InvertColor = true}) + " [Action Point(s)|Concept.ActionPoints]")
        mode = "pattern"
        en = "The next attack costs <::MSU.Text.colorizeValue(actionPointCostModifier, {AddSign=true, InvertColor=true})> [Action Point(s)|Concept.ActionPoints]"
        es = ""
    }
    // context: perk_rf_vigorous_assault.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("The next attack builds up " + ::MSU.Text.colorizeMultWithText(this.getFatigueCostMultMult(), {InvertColor = true}) + " [Fatigue|Concept.Fatigue]")
        mode = "pattern"
        en = "The next attack builds up <::MSU.Text.colorizeMultWithText(this.getFatigueCostMultMult(), {InvertColor=true})> [Fatigue|Concept.Fatigue]"
        es = ""
    }
    // context: perk_rf_vigorous_assault.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Will expire upon [waiting|Concept.Wait] or ending the [turn|Concept.Turn], using any skill, or swapping any item except to/from a throwing weapon"
        es = ""
    }
    // FILE: scripts\skills\perks\perk_rf_weapon_master.nut
    // context: perk_rf_weapon_master.::inherit().create.m.Description
    {
        en = "This character is skilled in the use of various weapons."
        es = ""
    }
    // FILE: scripts\skills\perks\perk_rf_whirling_death.nut
    // context: perk_rf_whirling_death.::inherit().create.m.Description
    {
        en = "This character's attacks are like a whirlwind, making it very dangerous to be near them."
        es = ""
    }
    // context: perk_rf_whirling_death.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeValue(this.m.Stacks, {AddSign = true}) + " [Reach|Concept.Reach]")
        mode = "pattern"
        en = "<::MSU.Text.colorizeValue(this.m.Stacks, {AddSign=true})> [Reach|Concept.Reach]"
        es = ""
    }
    // context: perk_rf_whirling_death.::inherit().getTooltip.ret.push().text
    {
        en = "Will expire upon swapping your weapon!"
        es = ""
    }
    // en = "<actor:str> has <name:str>"
    // en base_es
    // FILE: scripts\skills\racial\rf_draugr_racial.nut
    // context: rf_draugr_racial.::inherit().create.m.Description
    {
        en = "This character is a Barrowkin."
        es = ""
    }
    // context: rf_draugr_racial.::inherit().getTooltip.ret.push().text
    {
        // text = ::MSU.Text.colorizeMultWithText(this.m.DamageMult_Burning, {InvertColor = true}) + " burning damage received"
        mode = "pattern"
        en = "<::MSU.Text.colorizeMultWithText(this.m.DamageMult_Burning, {InvertColor=true})> burning damage received"
        es = ""
    }
    // context: rf_draugr_racial.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Receive " + ::MSU.Text.colorizePct(this.m.DamageReductionPerMoraleState) + " less melee damage per [morale|Concept.Morale] state the attacker is below Steady")
        mode = "pattern"
        en = "Receive <::MSU.Text.colorizePct(this.m.DamageReductionPerMoraleState)> less melee damage per [morale|Concept.Morale] state the attacker is below Steady"
        es = ""
    }
    // context: rf_draugr_racial.::inherit().getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Not affected by [Fatigue|Concept.Fatigue]"
        es = ""
    }
    // context: rf_draugr_racial.::inherit().getTooltip.ret.extend().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Immune to poison"
        es = ""
    }
    // FILE: scripts\skills\racial\rf_goblin_racial.nut
    // en = "Goblin"
    // en base_es
    // context: rf_goblin_racial.::inherit().create.m.Description
    {
        en = "This character is a goblin."
        es = ""
    }
    // context: rf_goblin_racial.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "The range of [$ $|Skill+throw_net] is increased by 1 up to a maximum of 3 tiles"
        es = ""
    }
    // FILE: scripts\skills\racial\rf_goblin_wolfrider_racial.nut
    // context: rf_goblin_wolfrider_racial.::inherit().create.m.Name
    {
        en = "Riding a Wolf"
        es = "Montando un lobo"
    }
    // context: rf_goblin_wolfrider_racial.::inherit().create.m.Description
    {
        en = "This character is riding a wolf, which makes using weapons a little harder than usual."
        es = ""
    }
    // context: rf_goblin_wolfrider_racial.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Weapon skills cost " + ::MSU.Text.colorNegative("+1") + " [Action Point|Concept.ActionPoints]")
        mode = "pattern"
        en = "Weapon skills cost <::MSU.Text.colorNegative(+1)> [Action Point|Concept.ActionPoints]"
        es = ""
    }
    // FILE: scripts\skills\racial\rf_orc_racial.nut
    // context: rf_orc_racial.::inherit().create.m.Name
    {
        en = "Orc"
        es = "orco"
    }
    // context: rf_orc_racial.::inherit().create.m.Description
    {
        en = "This character is an orc."
        es = ""
    }
    // context: rf_orc_racial.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("The [threshold|Concept.InjuryThreshold] to sustain [injuries|Concept.InjuryTemporary] on getting hit is increased by " + ::MSU.Text.colorPositive("25%"))
        mode = "pattern"
        en = "The [threshold|Concept.InjuryThreshold] to sustain [injuries|Concept.InjuryTemporary] on getting hit is increased by <::MSU.Text.colorPositive(25%)>"
        es = ""
    }
    // FILE: scripts\skills\racial\rf_zombie_racial.nut
    // en = "Wiederganger"
    // en base_es
    // context: rf_zombie_racial.::inherit().create.m.Description
    {
        en = "This character is a wiederganger."
        es = ""
    }
    // context: rf_zombie_racial.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Build no [Fatigue|Concept.Fatigue]"
        es = ""
    }
    // context: rf_zombie_racial.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Build up " + ::MSU.Text.colorizeMult(this.m.FatigueEffectMult, {InvertColor = true}) + " less [Fatigue|Concept.Fatigue]")
        mode = "pattern"
        en = "Build up <::MSU.Text.colorizeMult(this.m.FatigueEffectMult, {InvertColor=true})> less [Fatigue|Concept.Fatigue]"
        es = ""
    }
    // context: rf_zombie_racial.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Inflict " + ::MSU.Text.color(::Const.UI.Color.DamageValue, bonusFatiguePerHit) + " extra [Fatigue|Concept.Fatigue] on a hit")
        mode = "pattern"
        en = "Inflict <::MSU.Text.color(::Const.UI.Color.DamageValue, bonusFatiguePerHit)> extra [Fatigue|Concept.Fatigue] on a hit"
        es = ""
    }
    // context: rf_zombie_racial.::inherit().getTooltip.ret.push().text
    {
        en = "Humans killed by you will rise as Wiedergangers after some time"
        es = ""
    }
    // en = "Not affected by nighttime penalties"
    // en base_es
    // FILE: scripts\skills\special\rf_direct_damage_limiter.nut
    // context: rf_direct_damage_limiter.::inherit().onQueryTooltip.entry.text.find()
    {
        // if (entry.text.find("of which") != null && entry.text.find("can ignore armor") != null)
        mode = "pattern"
        en = "<entry.text.find(of which)!=null&&entry.text.find(can ignore armor)!=null>"
        es = ""
    }
    // context: rf_direct_damage_limiter.::inherit().onQueryTooltip
    {
        // entry.text += ", with a " + ::MSU.Text.colorPositive(this.m.FullArmorIgnoreChance + "%") + " chance of completely ignoring armor";
        mode = "pattern"
        en = ", with a <::MSU.Text.colorPositive(this.m.FullArmorIgnoreChance + %)> chance of completely ignoring armor"
        es = ""
    }
    // FILE: scripts\skills\special\rf_free_dagger_swap.nut
    // context: rf_free_dagger_swap.::inherit().getItemActionCost.::MSU.isKindOf()
    {
        // if (item != null && ::MSU.isKindOf(item, "weapon") && item.isWeaponType(::Const.Items.WeaponType.Dagger, true, true))
        mode = "pattern"
        en = "<::MSU.isKindOf(item, , , weapon)&&item.isWeaponType(::Const.Items.WeaponType.Dagger, true, true)>"
        es = ""
    }
    // FILE: scripts\skills\special\rf_inspiring_presence_buff_effect.nut
    // context: rf_inspiring_presence_buff_effect.::inherit().create.m.Name
    {
        en = "Feeling Inspired"
        es = "Inspirado"
    }
    // context: rf_inspiring_presence_buff_effect.::inherit().create.m.Description
    {
        en = "This character started the turn in the presence of a highly inspiring character!"
        es = ""
    }
    // en = "<turnsleft:val_tag> Action Points"
    // en base_es
    // FILE: scripts\skills\special\rf_naked.nut
    // context: rf_naked.::inherit().create.m.Name
    {
        en = "Naked"
        es = "Desnudo"
    }
    // context: rf_naked.::inherit().create.m.Description
    {
        en = "This character's private parts are fully exposed, making it a rather nervous situation to be in."
        es = ""
    }
    // context: rf_naked.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeMultWithText(this.m.BraveryMult) + " [Resolve|Concept.Bravery]" + (::Tactical.isActive() ? "" : " during battle"))
        mode = "pattern"
        en = "<::MSU.Text.colorizeMultWithText(this.m.BraveryMult)> [Resolve|Concept.Bravery]"
        es = ""
    }
    // context: rf_naked.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeMultWithText(this.m.BraveryMult) + " [Resolve|Concept.Bravery]" + (::Tactical.isActive() ? "" : " during battle"))
        mode = "pattern"
        en = "<::MSU.Text.colorizeMultWithText(this.m.BraveryMult)> [Resolve|Concept.Bravery] during battle"
        es = ""
    }
    // context: rf_naked.::inherit().getTooltip.ret.push().text
    {
        en = "The following backgrounds are unaffected: "
        es = ""
    }
    // context: rf_naked.::inherit().onQueryTooltip._tooltip.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Suffers no penalties from " + ::Reforged.NestedTooltips.getNestedSkillName(this))
        mode = "pattern"
        en = "Suffers no penalties from <::Reforged.NestedTooltips.getNestedSkillName(this)>"
        es = ""
    }
    // FILE: scripts\skills\special\rf_polearm_adjacency.nut
    // context: rf_polearm_adjacency.::inherit().create.m.Name
    {
        en = "Crowded"
        es = "Apretujado"
    }
    // context: rf_polearm_adjacency.::inherit().create.m.Description
    {
        en = "Long range melee weapons are harder to use in a crowded environment. When using such weapons, any melee attack with a base range of 2 or more tiles may have its hitchance reduced."
        es = ""
    }
    // context: rf_polearm_adjacency.::inherit().getTooltip.numIgnoreString
    {
        // local numIgnoreString = this.m.NumEnemiesToIgnore == 0 ? "" : " excluding " + this.m.NumEnemiesToIgnore + " enemies";
        mode = "pattern"
        en = " excluding <this.m.NumEnemiesToIgnore> enemies"
        es = ""
    }
    // context: rf_polearm_adjacency.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString().format()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(format("%s chance to hit per adjacent enemy with lower [Reach|Concept.Reach] than you%s", ::MSU.Text.colorizeValue(this.m.MeleeSkillModifierPerEnemy, {AddSign = true, AddPercent = true}), numIgnoreString))
        mode = "pattern"
        en = "<::MSU.Text.colorizeValue(this.m.MeleeSkillModifierPerEnemy, {AddSign=true, AddPercent=true})> chance to hit per adjacent enemy with lower [Reach|Concept.Reach] than you<numIgnoreString>"
        es = ""
    }
    // context: rf_polearm_adjacency.::inherit().getTooltip.numIgnoreString
    {
        // local numIgnoreString = this.m.NumAlliesToIgnore == 0 ? "" : " excluding " + this.m.NumAlliesToIgnore + " allies";
        mode = "pattern"
        en = " excluding <this.m.NumAlliesToIgnore> allies"
        es = ""
    }
    // context: rf_polearm_adjacency.::inherit().getTooltip.ret.push().text.::Reforged.Mod.Tooltips.parseString().format()
    {
        // text = ::Reforged.Mod.Tooltips.parseString(format("%s chance to hit per adjacent ally%s", ::MSU.Text.colorizeValue(this.m.MeleeSkillModifierPerAlly, {AddSign = true, AddPercent = true}), numIgnoreString))
        mode = "pattern"
        en = "<::MSU.Text.colorizeValue(this.m.MeleeSkillModifierPerAlly, {AddSign=true, AddPercent=true})> chance to hit per adjacent ally<numIgnoreString>"
        es = ""
    }
    // context: rf_polearm_adjacency.::inherit().onQueryTooltip._tooltip.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        // text = ::Reforged.Mod.Tooltips.parseString("Can be affected by " + ::Reforged.NestedTooltips.getNestedSkillName(this))
        mode = "pattern"
        en = "Can be affected by <::Reforged.NestedTooltips.getNestedSkillName(this)>"
        es = ""
    }
    // FILE: scripts\skills\special\rf_reach.nut
    // context: rf_reach.::inherit().getName
    {
        en = " (Irrelevant)"
        es = ""
    }
    // context: rf_reach.::inherit().getTooltip.ret.push().text
    {
        // text = "Current Reach: " + this.getContainer().getActor().getCurrentProperties().getReach()
        mode = "pattern"
        en = "Current Reach: <this.getContainer().getActor().getCurrentProperties().getReach()>"
        es = ""
    }
    // context: rf_reach.::inherit().onGetHitFactors._tooltip.push().text
    {
        // text = ::MSU.Text.colorizeValue(this.m.CurrBonus, {AddPercent = true}) + (this.m.CurrBonus > 0 ? " Reach Advantage" : " Reach Disadvantage")
        mode = "pattern"
        en = "<::MSU.Text.colorizeValue(this.m.CurrBonus, {AddPercent=true})> Reach Advantage"
        es = ""
    }
    // context: rf_reach.::inherit().onGetHitFactors._tooltip.push().text
    {
        // text = ::MSU.Text.colorizeValue(this.m.CurrBonus, {AddPercent = true}) + (this.m.CurrBonus > 0 ? " Reach Advantage" : " Reach Disadvantage")
        mode = "pattern"
        en = "<::MSU.Text.colorizeValue(this.m.CurrBonus, {AddPercent=true})> Reach Disadvantage"
        es = ""
    }
    // context: rf_reach.::inherit().onQueryTooltip._tooltip.push().text.::Reforged.Mod.Tooltips.parseString()
    {
        en = "Too big to be [netted|Skill+net_effect]"
        es = ""
    }
    // FILE: scripts\skills\special\rf_undead_injury_receiver.nut
    // context: rf_undead_injury_receiver.::inherit().onQueryTooltip.entry.text.::Reforged.Mod.Tooltips.parseString().format()
    {
        // entry.text = ::Reforged.Mod.Tooltips.parseString(format("%s [threshold|Concept.InjuryThreshold] to receive [injuries|Concept.InjuryTemporary]", ::MSU.Text.colorizeMultWithText(this.m.ThresholdToReceiveInjuryMult, {Text = ["higher", "lower"]})))
        mode = "pattern"
        en = "<::MSU.Text.colorizeMultWithText(this.m.ThresholdToReceiveInjuryMult, {Text=[higher, lower]})> [threshold|Concept.InjuryThreshold] to receive [injuries|Concept.InjuryTemporary]"
        es = ""
    }
    // FILE: (a mano) coletillas que Reforged pega a textos del base; Rosetta ve el texto compuesto
    // mod_reforged/hooks/scenarios/world/beast_hunters_scenario.nut: create() suma una línea a la descripción
    {
        en = "[p=c][img]gfx/ui/events/event_122.png[/img][/p][p]You and your men make your living by hunting down the many beasts that beset villages on the fringes of civilization. It's dangerous work, but it pays well enough, and there's always a bigger beast to slay and more crowns to earn.\n\n[color=#bcad8c]Beast Slayers:[/color] Start with three beast slayers and decent equipment, as well as some beast trophies.\n[color=#bcad8c]Expert Trackers:[/color] See tracks from further away.\n[color=#bcad8c]Expert Skinners:[/color] Each beast you slay has a 50% chance to drop an additional trophy.\n[color=#bcad8c]Prejudice:[/color] Most people don't trust your kind, so you get 10% worse prices.\n[color=#bcad8c]Brave Hunters:[/color] All recruits have access to the Fortified Mind perk.[/p]"
        es = "[p=c][img]gfx/ui/events/event_122.png[/img][/p][p]Con tus hombres te ganas la vida cazando bestias que acosan las aldeas al borde de la civilización. Es peligroso pero rentable, y no faltan bestias mayores que matar ni coronas que ganar.\n\n[color=#dda21f]Cazadores de bestias:[/color] Comienza con tres cazadores de bestias, equipo decente y algunos trofeos.\n[color=#dda21f]Rastreadores expertos:[/color] Ves huellas desde más lejos.\n[color=#dda21f]Desolladores expertos:[/color] Cada bestia que mates tiene un [color=#1e861e]50%[/color] de probabilidad de soltar un trofeo más.\n[color=#dda21f]Prejuicio:[/color] Casi nadie se fía de los tuyos, así que obtienes precios un [color=#a22424]10%[/color] peores.\n[color=#dda21f]Cazadores valientes:[/color] Todos los reclutas tienen acceso a la ventaja Mentalidad fuerte.[/p]"
    }
    // mod_reforged/hooks/scenarios/world/militia_scenario.nut: create() suma una línea a la descripción
    {
        en = "[p=c][img]gfx/ui/events/event_141.png[/img][/p][p]It started as a ragtag militia made up of anyone brave or desperate enough to volunteer for defending their homes, but has grown into a small army. An army that needs to be fed each day. Perhaps the militia's services could be rented out?\n\n[color=#bcad8c]Peasant Army:[/color] Start with a roster of 12 poorly equipped peasants.\n[color=#bcad8c]Human Wave[/color]: Take up to 16 men into battle at once, and have up to 25 in your roster.\n[color=#bcad8c]Dirty Peasants[/color]: Can never hire anyone that isn't a lowborn peasant.\n[color=#bcad8c]Militia:[/color] All recruits have access to the Militia perk group.[/p]"
        es = "[p=c][img]gfx/ui/events/event_141.png[/img][/p][p]Empezó como una milicia improvisada de cualquiera lo bastante valiente o desesperado para defender su hogar, pero ha crecido hasta ser un pequeño ejército. Un ejército que hay que alimentar cada día. ¿Y si se alquilaran los servicios de la milicia?\n\n[color=#dda21f]Ejército de campesinos:[/color] Comienza con una lista de 12 campesinos mal equipados.\n[color=#dda21f]Marea humana[/color]: Lleva hasta [color=#1e861e]16[/color] hombres a la batalla a la vez y ten hasta [color=#1e861e]25[/color] en tu lista.\n[color=#dda21f]Sucios plebeyos[/color]: Nunca podrás contratar a nadie que no sea un campesino o plebeyo.\n[color=#dda21f]Milicia:[/color] Todos los reclutas tienen acceso al grupo de ventajas Milicia.[/p]"
    }
    // mod_reforged/hooks/scenarios/world/raiders_scenario.nut: create() suma una línea a la descripción
    {
        en = "[p=c][img]gfx/ui/events/event_139.png[/img][/p][p]For all your adult life you've been raiding and pillaging in these lands. But with the local peasantry poor as mice, you may want to finally expand into the profitable field of mercenary work - that is, if your potential employers are willing to forgive your past transgressions.\n\n[color=#bcad8c]Warband:[/color] Start with three experienced barbarians.\n[color=#bcad8c]Pillagers:[/color] You have a higher chance to get any items from slain enemies as loot.\n[color=#bcad8c]Outlaws:[/color] Start with bad relations to most human factions.\n[color=#bcad8c]Adrenaline:[/color] All recruits have access to the Adrenaline perk.[/p]"
        es = "[p=c][img]gfx/ui/events/event_139.png[/img][/p][p]Llevas toda tu vida adulta saqueando estas tierras. Pero con los campesinos de aquí más pobres que las ratas, quizá quieras pasarte al lucrativo oficio de mercenario, si tus posibles empleadores están dispuestos a perdonar tus fechorías.\n\n[color=#dda21f]Banda de guerra:[/color] Comienza con tres bárbaros experimentados.\n[color=#dda21f]Pillaje:[/color] Es más probable que los enemigos abatidos dejen objetos como botín.\n[color=#dda21f]Forajidos:[/color] Comienzas con malas relaciones con la mayoría de las facciones humanas.\n[color=#dda21f]Adrenalina:[/color] Todos los reclutas tienen acceso a la ventaja Adrenalina.[/p]"
    }
    // mod_reforged/hooks/scenarios/world/rangers_scenario.nut: create() suma una línea a la descripción
    {
        en = "[p=c][img]gfx/ui/events/event_10.png[/img][/p][p]For years you've made a decent living by poaching in the local woods, evading your lord's men by being quick on your feet. But pickings have become slimmer and slimmer, and you're faced with a decision - how to make a living when all you know is how to use a bow?\n\n[color=#bcad8c]Hunters:[/color] Start with a group of three woodsmen.\n[color=#bcad8c]Expert Scouts:[/color] You move faster and can always get a scouting report for any enemies near you.\n[color=#bcad8c]Travel Light:[/color] You can carry fewer items in your company's inventory.\n[color=#bcad8c]Pathfinders:[/color] All recruits have access to the Pathfinder perk.[/p]"
        es = "[p=c][img]gfx/ui/events/event_10.png[/img][/p][p]Durante años te has ganado bien la vida cazando furtivamente, esquivando a los hombres de tu señor gracias a tus pies ligeros. Pero la caza escasea cada vez más y debes decidir: ¿cómo ganarte la vida si solo sabes usar un arco?\n\n[color=#dda21f]Cazadores:[/color] Comienza con tres guardabosques.\n[color=#dda21f]Exploradores expertos:[/color] Te mueves más rápido y siempre obtienes un informe de exploración de los enemigos cercanos.\n[color=#dda21f]Viaje ligero:[/color] Puedes llevar menos objetos en el inventario de tu compañía.\n[color=#dda21f]Rastreadores:[/color] Todos los reclutas tienen acceso a la ventaja Rastreador.[/p]"
    }
    // mod_reforged/hooks/items/armor_upgrades/direwolf_pelt_upgrade.nut: enlaces y coletilla sobre el texto vanilla
    {
        mode = "pattern"
        en = "Reduces the [Resolve|Concept.Bravery] of any opponent [engaged|Concept.ZoneOfControl] in melee by <v:int_tag> during [morale checks|Concept.Morale]"
        es = "Reduce la [Resolución|Concept.Bravery] de cualquier oponente [trabado|Concept.ZoneOfControl] en combate cuerpo a cuerpo en <v> durante las [pruebas de moral|Concept.Morale]"
    }
    // mod_reforged/hooks/skills/actives/fire_handgonne_skill.nut: coletilla sobre la última línea de getRangedTooltip
    {
        mode = "pattern"
        en = "Has a <v:val_tag> chance to hit bystanders at the same or lower height level as well. This chance is unaffected by objects or characters in the line of fire"
        es = "Tiene una probabilidad del <v> de golpear a adyacentes en el mismo nivel de altura o en uno inferior. Esta probabilidad no se ve afectada por objetos ni personajes en la línea de fuego"
    }
    // la misma, si la línea vanilla ya acaba en punto
    {
        mode = "pattern"
        en = "Has a <v:val_tag> chance to hit bystanders at the same or lower height level as well.. This chance is unaffected by objects or characters in the line of fire"
        es = "Tiene una probabilidad del <v> de golpear a adyacentes en el mismo nivel de altura o en uno inferior. Esta probabilidad no se ve afectada por objetos ni personajes en la línea de fuego"
    }
    // scripts/skills/special/rf_direct_damage_limiter.nut: coletilla sobre la línea de daño vanilla
    {
        mode = "pattern"
        en = "Inflicts <dmin:int_tag> - <dmax:int_tag> damage to hitpoints, of which <zero:int_tag> - <dimax:int_tag> can ignore armor, with a <c:val_tag> chance of completely ignoring armor"
        es = "Inflige <dmin> - <dmax> de daño a los puntos de vida, de los cuales <zero> - <dimax> pueden ignorar armadura, con una probabilidad del <c> de ignorarla por completo"
    }
    // la misma, sobre la variante vanilla que depende de las heridas
    {
        mode = "pattern"
        en = "Inflicts <dmin:val_tag> - <dmax:val_tag> damage depending on how wounded the target already is, of which <zmin:int_tag> - <zmax:val_tag> can ignore armor, with a <c:val_tag> chance of completely ignoring armor"
        es = "Inflige <dmin> - <dmax> de daño dependiendo de lo herido que esté el objetivo, del cual <zmin> - <zmax> puede ignorar armadura, con una probabilidad del <c> de ignorarla por completo"
    }
    // mod_reforged/hooks/entity/world/settlement.nut: entry.text += " and noticed" (la lista va debajo)
    {
        mode = "pattern"
        en = "You were there <when:str> and noticed"
        es = "Estuviste allí <when:t> y viste"
    }
]
::Rosetta.add(rosetta, pairs);
