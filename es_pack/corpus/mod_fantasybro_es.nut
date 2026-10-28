if (!("Rosetta" in getroottable())) return;
if (::Hooks.SQClass.ModVersion(::Rosetta.Version) < ::Hooks.SQClass.ModVersion("0.5.0")) return;

local rosetta = {
    mod = {id = "mod_fantasybro", version = "6.4"}
    author = "..."
    lang = "es"
}
local pairs = [
    // FILE: scripts\!mods_preload\!config\mod_xx_config.nut
    // en = "black"
    // en = "grey"
    // en = "brown"
    // en = "blonde"
    // en = "red"
    // context: gt.FantasySkillList
    {
        en = "sbq1_propaganda_skill"
        es = ""
    }
    // context: gt.FantasySkillList
    {
        en = "sbq2p_honest_skill"
        es = ""
    }
    // context: gt.FantasySkillList
    {
        en = "sbq3p_shieldf_skill"
        es = ""
    }
    // context: gt.FantasySkillList
    {
        en = "sbq4_dragonkick_skill"
        es = ""
    }
    // context: gt.FantasySkillList
    {
        en = "sbq5_wrath_skill"
        es = ""
    }
    // context: gt.FantasySkillList
    {
        en = "sbq6_bigfire_skill"
        es = ""
    }
    // context: gt.FantasySkillList
    {
        en = "sbq7_bug_skill"
        es = ""
    }
    // context: gt.FantasySkillList
    {
        en = "sbq8_uproot_skill"
        es = ""
    }
    // context: gt.FantasySkillList
    {
        en = "sbq9_domi_skill"
        es = ""
    }
    // context: gt.FantasySkillList
    {
        en = "sbq10p_bluff_skill"
        es = ""
    }
    // context: gt.FantasySkillList
    {
        en = "sbq11_poking_skill"
        es = ""
    }
    // context: gt.FantasySkillList
    {
        en = "sbq12_swipe_skill"
        es = ""
    }
    // context: gt.FantasySkillList
    {
        en = "sbq13p_rhythm_skill"
        es = ""
    }
    // context: gt.FantasySkillList
    {
        en = "sbq14p_dgambler_skill"
        es = ""
    }
    // context: gt.FantasySkillList
    {
        en = "sbq15p_frontliner_skill"
        es = ""
    }
    // context: gt.FantasySkillList
    {
        en = "sbq16p_bsage_skill"
        es = ""
    }
    // context: gt.FantasySkillList
    {
        en = "sbq17p_marksmanship_skill"
        es = ""
    }
    // context: gt.FantasySkillList
    {
        en = "sbq18_mend_skill"
        es = ""
    }
    // context: gt.FantasySkillList
    {
        en = "sbq19_sumvenomorph_skill"
        es = ""
    }
    // context: gt.FantasySkillList
    {
        en = "sbq20p_darkaura_skill"
        es = ""
    }
    // context: gt.FantasySkillList
    {
        en = "sbq21p_fortress_skill"
        es = ""
    }
    // context: gt.FantasySkillList
    {
        en = "sbq22_kiting_skill"
        es = ""
    }
    // context: gt.FantasySkillList
    {
        en = "sbq23_rebuild_skill"
        es = ""
    }
    // context: gt.FantasySkillList
    {
        en = "sbq24_spikeshower_skill"
        es = ""
    }
    // context: gt.FantasySkillList
    {
        en = "sbq25_battlescar_skill"
        es = ""
    }
    // context: gt.FantasySkillList
    {
        en = "sbq26p_rodelero_skill"
        es = ""
    }
    // context: gt.FantasySkillList
    {
        en = "sbq27_psteed_skill"
        es = ""
    }
    // context: gt.FantasySkillList
    {
        en = "sbq28p_vitality_skill"
        es = ""
    }
    // context: gt.FantasySkillList
    {
        en = "sbq29p_marathoner_skill"
        es = ""
    }
    // context: gt.FantasySpellbookact.skname
    {
        // local skname = "actives." + sk_type[i]
        mode = "pattern"
        en = "actives.<sk_type[i]>"
        es = ""
    }
    // FILE: scripts\!mods_preload\!config\mod_xx_string.nut
    // context: gt.Const.Strings.FT.SkillList
    {
        en = "[color=#93c445]1. Accidental Attack : [/color]Attack the target with melee weapon. Hit chance is reversed so the attack must miss to deal damage. (Melee Skill, Requirements: Melee Weapon)\n\n[color=#93c445]2. Acid Grenade : [/color]Throws an acid grenade at the target area, corroding armor and helmet. (Requirements: Crown)\n\n[color=#93c445]3. Backstab : [/color]Move behind the target to attack their head. Daze the target, even if it misses. (Melee Skill, Requirements: Dagger)\n\n[color=#93c445]4. Bear Trap : [/color]Place a bear trap on an empty tile.\n\n[color=#93c445]5. Berserker Charge : [/color]Charges to the target tile, attacking enemies around the landing tile. Damaged enemies are staggered. (Melee Skill)\n\n[color=#93c445]6. Black Magic Grenade : [/color]Throws a magic grenade that has a random negative effect on the target area. (Requirements: Crown)\n\n[color=#93c445]7. Blessing : [/color]Gives various beneficial effects to the target.\n\n[color=#93c445]8. Bloodletting Therapy : [/color]Heals an ally using bloodletting therapy. This skill can also be used on oneself.\n\n[color=#93c445]9. Blood Lust : [/color]Increases combat power with blood lust. This skill can also be used on oneself. When casting a skill, the caster loses HP.\n\n[color=#93c445]10. Bribe : [/color]Bribe the target enemy. The target who received the bribe has a chance to give up the battle. (Requirements: Crown)\n\n[color=#93c445]11. Cannon Barrage : [/color]After 3 turns, bombard the selected area. (Requirements: Crown)\n\n[color=#93c445]12. Brute Toss : [/color]Throws the target to the designated tile, dealing damage. (Takedown Skill)\n\n[color=#93c445]13. Battle Command : [/color]Command all allies to use Shield Wall, Spear Wall, and Riposte\n\n[color=#93c445]14. Concentration : [/color]Use all AP this turn. Gain beneficial buffs until the next turn.\n\n[color=#93c445]15. Perfect Aimed Throw : [/color]Deals powerful damage to an enemy located 3 tiles away. (Ranged Skill, Requirements: Javelin / Throwing Axe / Throwing Spear / Staff Sling / Spiked Bolas)\n\n[color=#93c445]16. Battle Cure : [/color]Removes various negative effects. (Requirements: Crown)\n\n[color=#93c445]17. Demonize : [/color]Gains great power through evil sorcery. But it could come with a terrible cost.\n\n[color=#93c445]18. Devastating Blow : [/color]Use a powerful strike with a melee weapon. It puts a lot of strain on the weapon. (Requirements: Melee Weapon)\n\n[color=#93c445]19. Drain Blood : [/color]Cast on a bleeding target to deal damage and restore the caster's fatigue. This effect is enhanced by stacks of bleeding on the target.\n\n[color=#93c445]20. Earthquake : [/color]Shakes the ground with magic, inflicting negative effects on targets in the area. Has no effect on caster himself.\n\n[color=#93c445]21. Electric Shock : [/color]Deal electrical damage to the target and stun.\n\n[color=#93c445]22. Feast : [/color]Feast on a corpse to regain health and reduce fatigue.\n\n[color=#93c445]23. Fire Ball : [/color]Casts a powerful fireball spell that explodes at the target location. Can hit many targets. (Ranged Skill)\n\n[color=#93c445]24. Hellfire Grenade : [/color]Throws a grenade that emits malicious magical flames, burning 7 tiles. (Requirements: Crown)\n\n[color=#93c445]25. Flame Wave : [/color]Burns and dazes multiple targets in a straight line. (Requirements: Crown)\n\n[color=#93c445]26. Fling Back : [/color]Throws the target behind the caster, dealing damage. (Melee, Takedown Skill)\n\n[color=#93c445]27. Force of Nature : [/color]Roots and damages the target with poisonous vines.\n\n[color=#93c445]28. Wicked Frenzy : [/color]Steals the power of your allies to strengthen yourself. This effect lasts until the end of the battle.\n\n[color=#93c445]29. Frost Blast : [/color]Casts a powerful cold spell. The area affected by the skill turns into a snow tile, and units located at that point become cold. (Ranged Skill)\n\n[color=#93c445]30. Gale Force : [/color]A strong wind knocks the target back and deals damage. (Ranged Skill)\n\n[color=#93c445]31. Great Awakening : [/color]Use all AP this turn to activate Great Awakening next turn.\n\n[color=#93c445]32. Headbutt : [/color]Deals damage to a single target. Always hit the head. (Melee Skill)\n\n[color=#93c445]33. Magical Healing : [/color]Restores a friendly target's health, armor and helmet.\n\n[color=#93c445]34. Camouflage : [/color]Creates a bush and hides at the current position. While hidden, deals 15% more damage and takes 15% less damage.\n\n[color=#93c445]35. Holy spear : [/color]Throws a holy spear filled with divine magic power at the enemy. Damage is increased if there are many friendly characters with this skill near the caster. (Ranged Skill) (This skill can be learned by multiple mercenaries.)\n\n[color=#93c445]36. Judo throw : [/color]Throws the target behind the caster, dealing damage. (Melee, Takedown Skill)\n\n[color=#93c445]37. Kick : [/color]Attacks the enemy with a kick. Duelist perks apply. Can hit the head. (Melee Skill)\n\n[color=#93c445]38. Line Breaker : [/color]Knock the target 1 tile back, dealing damage. The caster moves to the location where the target was originally. (Melee, Takedown Skill)\n\n[color=#93c445]39. Magical Lute Song : [/color]Sing a magical lute song to relieve the fatigue of allies. (Requirements: Lute)\n\n[color=#93c445]40. Thunderstorm : [/color]Inflicts ranged damage to enemies within 2 tiles around you. (Ranged Skill)\n\n[color=#93c445]41. Forced March : [/color]When not in melee combat, move 1 tile without using AP.\n\n[color=#93c445]42. Mark : [/color]Exposes the target's weaknesses and reduces melee and ranged defense.\n\n[color=#93c445]43. Miracle : [/color]Heal and lower fatigue nearby allies. No effect on self.\n\n[color=#93c445]44. Stealing : [/color]Steals random crowns and dazes the target.\n\n[color=#93c445]45. Multi Shot : [/color]Shoots arrows at up to 3 targets. (Ranged Skill, Requirements: Bow or Crossbow)\n\n[color=#93c445]46. Penetrating Shot : [/color]Penetrates the target with a powerful shot. Attacks up to 2 additional targets in a line behind the target. (Ranged Skill, Requirements: Bow or Crossbow)\n\n[color=#93c445]47. Surrounding Strike : [/color]Deals a powerful attack when at least 3 your allies are within 1 tile of the target. (Melee Skill, Requirements: Melee Weapon)\n\n[color=#93c445]48. Telekinetic Explosion : [/color]Inflicts 25 fatigue to targets in the target area and pushes them out of the center.\n\n[color=#93c445]49. Abyssal Grab : [/color]Pulls a distant enemy target towards you and binds it with tentacles.\n\n[color=#93c445]50. Purifying Flame : [/color]Cast a spell that exterminate undead in a wide area in front. Only affects enemy undead targets.\n\n[color=#93c445]51. Extreme Weather : [/color]Causes abnormal weather, reduces the melee skills, ranged skills, melee defense, and ranged defense of all enemies on the battlefield (Requirements: Crown)\n\n[color=#93c445]52. Courage Boost : [/color]Increases the target's morale to the maximum and decreases fatigue by 30. Can be used on allies.\n\n[color=#93c445]53. Boulder Throw : [/color]Throws a huge boulder at an enemy, dealing damage. Ranged damage type. Duelist perks apply. Can hit the head. (Ranged Skill)\n\n[color=#93c445]54. Throw Dirt : [/color]Throws dirt at the target, reducing attack power and initiative.\n\n[color=#93c445]55. Banshee Scream : [/color]Inflicts Expose Weakness on targets in a wide area in front.\n\n[color=#93c445]56. Shield Guard : [/color]Reduces damage received by the target by 99% this turn. The caster loses 25% of current shield durability. This skill can also be used on oneself.\n\n[color=#93c445]57. Shadow Walk : [/color]Ignore zone of control and teleports to the target tile.\n\n[color=#93c445]58. Shield Bash : [/color]Attack the target with a shield. Always 65% chance to hit.\n\n[color=#93c445]59. Shockwave : [/color]Create a shockwave with weapon to attack targets in a straight line. Can hit up to 5 targets in a straight line. (Melee Skillm, Requirements:Melee Weapon)\n\n[color=#93c445]60. Cursed Words : [/color]Reduces morale and dazes the target.\n\n[color=#93c445]61. Serpent Bind : [/color]Binds the caster and target to two giant serpents. If either the caster or the target becomes unbound, so will the other.\n\n[color=#93c445]62. Double Edge : [/color]Attack the target (25% chance), or attack self (25% chance), or both (50% chance). (Requirements: Melee Weapon)\n\n[color=#93c445]63. Storm Fury : [/color]Only attacks enemies within 1 tile. This skill always deals max damage. (Melee Skill, Requirements: Melee Weapon)\n\n[color=#93c445]64. Fury Strike : [/color]Uses 100 fury points to strike the target 3 times. (Melee Skill, Requirements: Unarmed / Cestus)\n\n[color=#93c445]65. Summon Fiend : [/color]Summons a powerful monster for a limited time.\n\n[color=#93c445]66-1. Raise Dead : [/color]Resurrects a corpse as a skeleton minion.\n[color=#93c445]66-2 Unholy Bless : [/color]Make one of your skeleton minion permanently stronger with unholy magic.\n\n[color=#93c445]67. Summon Spirit Wolf : [/color]Summon Spirit Wolf and send him charging into the enemy.\n\n[color=#93c445]68. Forced Swap : [/color]Switch positions with the enemy.\n\n[color=#93c445]69. Grappling : [/color]Inflict fatigue and disarm the target. (Takedown Skill)\n\n[color=#93c445]70. Tai Chi Weapon Form : [/color]Gain Riposte and Spearwall effects. Affected by Sword and Spear mastery. (Requirements: Melee Weapon)\n\n[color=#93c445]71. Silent Takedown : [/color]Put the enemy to sleep, inflict fatigue, and ensnare the target with a net to prevent movement. (Takedown Skill)\n\n[color=#93c445]72. Unleash the Rage : [/color]Releases inner rage, greatly increasing combat abilities.\n\n[color=#93c445]73. Unspeakable Ritual : [/color]Deals armor-ignoring damage equal to 50% of the target\\'s currently accumulated fatigue.\n\n[color=#93c445]74. Warcry : [/color]Let out a terrifying roar that negatively affects nearby enemies.\n\n[color=#93c445]75. Flood Bomb : [/color]Fills the 7 tiles containing the spot with a large amount of water, dealing damage and turning the terrain into a swamp. (Requirements: Crown)\n\n[color=#93c445]76. Whirlwind Attack : [/color]Only attacks enemies within 2 tile. (Melee Skill, Requirements: One-Handed Melee Weapon)\n\n[color=#93c445]77-1. Riding a Giant Wolf : [/color]Summon and ride a giant wolf.\n[color=#93c445]77-2. Bite : [/color]Bites the enemy\n\n[color=#93c445]78. Point Blank Shot : [/color]Attacks enemies with extremely powerful close-range fire. The powerful recoil can knock back targets and yourself.(Ranged Skill, Requirements: Handgonne / Hextech Rifle)\n\n[color=#93c445]79. Agile Killer (passive) : [/color]If you are faster than the target when attacking, you gain +9 melee and ranged skills. If you are faster than the attacker when attacked, you gain +9 melee and ranged defense.\n\n[color=#93c445]80. Transcendence (passive) : [/color]+2 All Stats. (This skill can be learned by multiple mercenaries.) (This skill can be learned multiple times.)\n\n[color=#93c445]81. Banner Lord (passive) : [/color]When you use the Battle Standard (banner item), you gain +20 Damage, +7 Melee Skill, +7 Melee Defense, +7 Ranged Defense\n\n[color=#93c445]82. Battle Trance (passive) : [/color]You become stronger after using a lot of fatigue.\n\n[color=#93c445]83. Vengeance (passive) : [/color]Once per turn, when this character successfully attacks or dodges, deals 5 damage. (This damage cannot kill the target)\n\n[color=#93c445]84. Mana Mastery (passive) : [/color]Gain bonus damage based on current Bravery.\n\n[color=#93c445]85. Challenger (passive) : [/color]+50% Damage when surrounded by 3 or more enemies.\n\n[color=#93c445]86. Adaptive Counter (passive) : [/color]Gain bonuses to Melee Skill and Ranged Skill based on Ranged Defense.\n\n[color=#93c445]87. Desolator (passive) : [/color]Increase AOE Damage with each following perk : #Crippling Strikes, #Executioner, #Fearsome\n\n[color=#93c445]88. Drunken Master (passive) : [/color]Increased combat skills when drunk.\n\n[color=#93c445]89. Goblin Weaponology (passive) : [/color]When using the Goblin named weapon: 50% chance to gain +100% Armor Penetration and +5 Melee Defense at the start of the turn (lasts 1 turn)\n\n[color=#93c445]90. Harden Skin (passive) : [/color]Beneficial effects can be achieved by not wearing armor, helmet.\n\n[color=#93c445]91. Head Collector (passive) : [/color]+15% Chance to hit head. On hitting the head, restores 10 Fatigue.\n\n[color=#93c445]92. Poor Man's Weapon (passive) : [/color]Gain beneficial effects when using a weak weapon.\n\n[color=#93c445]93. Kensei (passive) : [/color]Enhances the basic attack skill when using a sword.\n\n[color=#93c445]94. Last Stand (passive) : [/color]+100% damage increase when current morale status is Wavering or Breaking\n\n[color=#93c445]95. Lifestealer (passive) : [/color]When attacking, 30% damage lifesteal on hit\n\n[color=#93c445]96. Masochism (passive) : [/color]This character enjoys its own pain and becomes stronger as they take more damage.\n\n[color=#93c445]97. Oddball (passive) : [/color]+10% Damage per specific perk: #Resilient, #Steel brow, #Backstabber, #Anticipation, #Relentless, #Taunt, #Reach advantage, #Overwhelm, #Lone Wolf, #Head hunter\n\n[color=#93c445]98. Orc Weaponology (passive) : [/color]When using an Orc weapon or shield: +7 Fatigue Recovery per turn\n\n[color=#93c445]99. Outsider (passive) : [/color]With no ally within 2 tiles of distance, gain a +9 bonus to Melee Skill, Ranged Skill, Melee Defense, Ranged Defense, and Resolve.\n\n[color=#93c445]100. Warm-up (passive) : [/color]+5 All Stats. But unable to act for 1 turns at the start of battle.\n\n[color=#93c445]101. Prudence (passive) : [/color]+12 Melee Defense, When Fleeing state: 50% chance become Breaking state at start of turn, Additional Action Point per tile moved\n\n[color=#93c445]102. Rapid Reflexes (passive) : [/color]+20 initiative. -20% reduced damage taken.\n\n[color=#93c445]103. Self Care (passive) : [/color]Fully restores own hitpoints and gear durability after combat.\n\n[color=#93c445]104. Sharpshooter (passive) : [/color]Grants bonus damage per tile of distance to the target when using a Bow or Crossbow skill.\n\n[color=#93c445]105. Skull Surgery (passive) : [/color]On hitting the head, 10 Piercing Damage and Exposed Weakness (-10 Defense for 2 turns). Triggers only once per turn.\n\n[color=#93c445]106. Steel Thorn (passive) : [/color]+15 Melee Skill and Melee Defense when the you have the Spear Wall or Riposte buff\n\n[color=#93c445]107. Veteran (passive) : [/color]Melee and Ranged skills increase proportionally to the number of working days.\n\n[color=#93c445]108. Propaganda : [/color]Target an enemy or ally to gain distinct reputaion and renown effects (Active). Also, +50% Experience Gain (Passive).\n\n[color=#93c445]109. Honest Attacker (passive) : [/color]Damage increased by +30%. Head attack probability is reduced to 0%.\n\n[color=#93c445]110. Shield of Faith (passive) : [/color]When equipped with a Shield : +25 Max Fatigue +10 Bravery (This effect is doubled when it is a named or legendary shield)\n\n[color=#93c445]111. Dragon Tooth Kick : [/color]Jumps towards a target 2 tiles away and strikes with a powerful flying kick. When hit, the target is knocked back.\n\n[color=#93c445]112. Wrath of Davkul : [/color]Deals damage to all enemies. (Requirements: Crown)\n\n[color=#93c445]113. Armageddon : [/color]Damages all, including self. (Requirements: Crown)\n\n[color=#93c445]114. Swarm of Insects : [/color]Summons a swarm of insects to weaken the target.\n\n[color=#93c445]115. Uproot : [/color]Massive roots emerge from the ground, damaging two targets in a straight line and inflicting the Staggered status.\n\n[color=#93c445]116. Battle Domination : [/color]Enemies with specific states on the battlefield have their damage dealt reduced and damage received increased.\n\n[color=#93c445]117. Tactical Bluff (passive) : [/color]Takes reduced damage and gains bonus resolve for the first few turns.\n\n[color=#93c445]118. Poking : [/color]A quick attack, with a random hit chance penalty applied in each battle. (Melee skill, Requirements: One-Handed Dagger / One-Handed Sword / One-Handed Spear)\n\n[color=#93c445]119. Spirit Swipe : [/color]Inflicts bleeding on enemies in the selected area, ignoring bleed immunity.\n\n[color=#93c445]120. Combat Rhythm (passive) : [/color]Gain bonus damage every multiple of 3 turns.\n\n[color=#93c445]121. Deadly Gambler (passive) : [/color]+25% Damage. -10 Melee and Ranged Skill.\n\n[color=#93c445]122. Frontliner (passive) : [/color]+15% Damage when engaged in melee (in ZOC)\n\n[color=#93c445]123. Battle Sage (passive) : [/color]When Resolve is 50 or higher, Melee and Ranged Skills gain a bonus. (Max : 36)\n\n[color=#93c445]124. Marksmanship (passive) : [/color]+20% Ranged Damage\n\n[color=#93c445]125. Arcane Mend : [/color]Restores a friendly target's equipment\n\n[color=#93c445]126. Summon Venomorph : [/color]Summon the ranged creature, Venomorph.\n\n[color=#93c445]127. Dark Aura (passive) : [/color]At the start of every 2rd turn, targets within 1 tile of you lose 30 HP. (This effect cannot reduce HP below 1)\n\n[color=#93c445]128. Living Fortress (passive) : [/color]Bonus Melee and Ranged Defense per specific perk: #Resilient, #Anticipation, #Fortified mind, #Steel brow, #Shield expert, #Underdog, #Indomitable\n\n[color=#93c445]129. Kiting (passive) : [/color]If you are not engaged in melee (ZOC) after attacking, you can move 1 tile at no AP cost.\n\n[color=#93c445]130. Rebuild (passive) : [/color]Becoming highly vulnerable and unable to act for 2 turns. After this, restores hitpoints, helmet and armor durability to 50% of their maximum.\n\n[color=#93c445]131. Spike Shower : [/color]Attacks 4 tiles in a cone shape. (Melee Skill, Requirements: Spear, Polearm)\n\n[color=#93c445]132. Battle Scar : [/color]The designated target gains a bonus of +8% Damage per Temporary Injury and +25% Damage per Permanent Injury until the end of this combat. This skill can also be used on oneself.\n\n[color=#93c445]133. Rodelero (passive) : [/color]While a shield is equipped, grants +10% Damage. Also enables the Duelist perk (if learned).\n\n[color=#93c445]134. Riding a Phantom Steed : [/color]Summon and ride a phantom steed.\n\n[color=#93c445]135. Adaptive Vitality (passive) : [/color]Gain bonuses to Health and Max Fatigue based on Ranged Defense.\n\n[color=#93c445]136. Marathoner (passive) : [/color]Gain bonuses to Health and Max Fatigue based on Initiative."
        es = ""
    }
    // context: gt.Const.Strings.FT.FantasyTownName
    {
        en = "Fantasy Town"
        es = "Ciudad Fantasía"
    }
    // context: gt.Const.Strings.FT.PortalGateName
    {
        en = "Portal Gate"
        es = "Puerta del portal"
    }
    // context: gt.Const.Strings.FT.PortalGateText
    {
        en = "Mystic energies swirl within this portal, allowing instant travel to other towns."
        es = ""
    }
    // context: gt.Const.Strings.FT.ShopText
    {
        en = "Trades various items. New stock is brought in every few days. Equipment can be repaired here."
        es = ""
    }
    // context: gt.Const.Strings.FT.NoUse
    {
        // NoUse = "[color=" + this.Const.UI.Color.NegativeValue + "]Currently Unavailable[/color]"
        mode = "pattern"
        en = "[color=<this.Const.UI.Color.NegativeValue>]Currently Unavailable[/color]"
        es = ""
    }
    // context: gt.Const.Strings.FT.M1
    {
        en = "Demon Grunt"
        es = "Demonio raso"
    }
    // context: gt.Const.Strings.FT.M2
    {
        en = "Pretender"
        es = "Pretendiente"
    }
    // context: gt.Const.Strings.FT.M3
    {
        en = "Elder Alp"
        es = "Alp anciano"
    }
    // context: gt.Const.Strings.FT.M4
    {
        en = "Shadow Nightmare"
        es = "Pesadilla sombría"
    }
    // context: gt.Const.Strings.FT.M5
    {
        en = "Obsidian Guard"
        es = "Guardia de obsidiana"
    }
    // context: gt.Const.Strings.FT.M6
    {
        en = "Lich Lord"
        es = "Señor liche"
    }
    // context: gt.Const.Strings.FT.M7
    {
        en = "Wizard King"
        es = "Rey hechicero"
    }
    // context: gt.Const.Strings.FT.M8
    {
        en = "Tactician"
        es = "Táctico"
    }
    // context: gt.Const.Strings.FT.M9
    {
        en = "Barbarian High Elder"
        es = "Sumo anciano bárbaro"
    }
    // context: gt.Const.Strings.FT.M10
    {
        en = "Ahool"
        es = "Ahool"
    }
    // context: gt.Const.Strings.FT.M11
    {
        en = "Battle Master"
        es = "Maestro de batalla"
    }
    // context: gt.Const.Strings.FT.M12
    {
        en = "Killer Bear"
        es = "Oso asesino"
    }
    // context: gt.Const.Strings.FT.M13
    {
        en = "Werebeast"
        es = "Hombre bestia"
    }
    // context: gt.Const.Strings.FT.M14
    {
        en = "Black Swordsman"
        es = "Espadachín negro"
    }
    // context: gt.Const.Strings.FT.M15
    {
        en = "Black Dragon"
        es = "Dragón negro"
    }
    // context: gt.Const.Strings.FT.M16
    {
        en = "Black Orc"
        es = "Orco negro"
    }
    // context: gt.Const.Strings.FT.M17
    {
        en = "Blood Sucker"
        es = "Chupasangre"
    }
    // context: gt.Const.Strings.FT.M18
    {
        en = "Razor Boar"
        es = "Jabalí navaja"
    }
    // context: gt.Const.Strings.FT.M19
    {
        en = "-Mimic"
        es = "-Imitador"
    }
    // context: gt.Const.Strings.FT.M20
    {
        en = "Jormungandr"
        es = "Jörmungandr"
    }
    // context: gt.Const.Strings.FT.M21
    {
        en = "Prophet"
        es = "Profeta"
    }
    // context: gt.Const.Strings.FT.M22
    {
        en = "Tyrant Beetle"
        es = "Escarabajo tirano"
    }
    // context: gt.Const.Strings.FT.M23
    {
        en = "Cultist Champion"
        es = "Campeón cultista"
    }
    // context: gt.Const.Strings.FT.M24
    {
        en = "Cultist Zealot"
        es = "Zelote cultista"
    }
    // context: gt.Const.Strings.FT.M25
    {
        en = "Cultist Priestess"
        es = "Sacerdotisa cultista"
    }
    // context: gt.Const.Strings.FT.M26
    {
        en = "Faceless"
        es = "Sin rostro"
    }
    // context: gt.Const.Strings.FT.M27
    {
        en = "Abyssal Lord"
        es = "Señor abisal"
    }
    // context: gt.Const.Strings.FT.M28
    {
        en = "Demon Lord"
        es = "Señor demonio"
    }
    // context: gt.Const.Strings.FT.M29
    {
        en = "Red Dragon"
        es = "Dragón rojo"
    }
    // context: gt.Const.Strings.FT.M30
    {
        en = "Dullahan"
        es = "Dullahan"
    }
    // context: gt.Const.Strings.FT.M31
    {
        en = "Elf"
        es = "Elfo"
    }
    // context: gt.Const.Strings.FT.M32
    {
        en = "Elf Lord"
        es = "Señor elfo"
    }
    // context: gt.Const.Strings.FT.M33
    {
        en = "Elf Sentinel"
        es = "Centinela elfo"
    }
    // en = "Headtaker"
    // en base_es
    // context: gt.Const.Strings.FT.M35
    {
        en = "Fungal Zombie"
        es = "Zombi fúngico"
    }
    // context: gt.Const.Strings.FT.M36
    {
        en = "Fungal Giant"
        es = "Gigante fúngico"
    }
    // context: gt.Const.Strings.FT.M37
    {
        en = "Raksasa"
        es = "Raksasa"
    }
    // context: gt.Const.Strings.FT.M38
    {
        en = "Goblin Berserker"
        es = "Berserker goblin"
    }
    // context: gt.Const.Strings.FT.M39
    {
        en = "Goblin Overlord"
        es = "Señor supremo goblin"
    }
    // context: gt.Const.Strings.FT.M40
    {
        en = "Elite Goblin"
        es = "Goblin de élite"
    }
    // context: gt.Const.Strings.FT.M41
    {
        en = "Golem"
        es = "Gólem"
    }
    // context: gt.Const.Strings.FT.M42
    {
        en = "Guild Master"
        es = "Maestro del gremio"
    }
    // context: gt.Const.Strings.FT.M43
    {
        en = "Hell Ranger"
        es = "Guardabosques infernal"
    }
    // context: gt.Const.Strings.FT.M44
    {
        en = "Cavalry"
        es = "Caballería"
    }
    // context: gt.Const.Strings.FT.M45
    {
        en = "Heavy Cavalry"
        es = "Caballería pesada"
    }
    // context: gt.Const.Strings.FT.M46
    {
        en = "Eastern Marauder"
        es = "Merodeador oriental"
    }
    // context: gt.Const.Strings.FT.M47
    {
        en = "Dynasty Guard"
        es = "Guardia de la dinastía"
    }
    // context: gt.Const.Strings.FT.M48
    {
        en = "Hwarang"
        es = "Hwarang"
    }
    // context: gt.Const.Strings.FT.M49
    {
        en = "Lightning Jinn"
        es = "Djinn del rayo"
    }
    // context: gt.Const.Strings.FT.M50
    {
        en = "Fire Jinn"
        es = "Djinn de fuego"
    }
    // context: gt.Const.Strings.FT.M51
    {
        en = "Grand Knight"
        es = "Gran caballero"
    }
    // context: gt.Const.Strings.FT.M52
    {
        en = "Abyssal Tentacle"
        es = "Tentáculo abisal"
    }
    // context: gt.Const.Strings.FT.M53
    {
        en = "Tiger"
        es = "Tigre"
    }
    // en = "Lion"
    // en base_es
    // context: gt.Const.Strings.FT.M55
    {
        en = "Mage"
        es = "Mago"
    }
    // context: gt.Const.Strings.FT.M56
    {
        en = "Brain Leech"
        es = "Sanguijuela cerebral"
    }
    // context: gt.Const.Strings.FT.M57
    {
        en = "Ogre"
        es = "Ogro"
    }
    // context: gt.Const.Strings.FT.M58
    {
        en = "Orc Wild Hunter"
        es = "Cazador salvaje orco"
    }
    // context: gt.Const.Strings.FT.M59
    {
        en = "Orc Overlord"
        es = "Señor supremo orco"
    }
    // context: gt.Const.Strings.FT.M60
    {
        en = "Orc Destroyer"
        es = "Destructor orco"
    }
    // context: gt.Const.Strings.FT.M61
    {
        en = "Monk Fighter"
        es = "Monje luchador"
    }
    // context: gt.Const.Strings.FT.M62
    {
        en = "Slime"
        es = "Limo"
    }
    // context: gt.Const.Strings.FT.M63
    {
        en = "Giant Slime"
        es = "Limo gigante"
    }
    // context: gt.Const.Strings.FT.M64
    {
        en = "King Slime"
        es = "Rey limo"
    }
    // en = "Smasher"
    // en base_es
    // context: gt.Const.Strings.FT.M66
    {
        en = "Spiderkin Hatchling"
        es = "Cría arácnida"
    }
    // context: gt.Const.Strings.FT.M67
    {
        en = "Demon Spider"
        es = "Araña demoníaca"
    }
    // context: gt.Const.Strings.FT.M68
    {
        en = "Broodmother"
        es = "Madre de la nidada"
    }
    // context: gt.Const.Strings.FT.M69
    {
        en = "Spiderkin Warrior"
        es = "Guerrero arácnido"
    }
    // context: gt.Const.Strings.FT.M70
    {
        en = "Cryomancer"
        es = "Criomante"
    }
    // context: gt.Const.Strings.FT.M71
    {
        en = "Rogue"
        es = "Pícaro"
    }
    // context: gt.Const.Strings.FT.M72
    {
        en = "Giant Toad"
        es = "Sapo gigante"
    }
    // context: gt.Const.Strings.FT.M73
    {
        en = "Higher Vampire"
        es = "Vampiro superior"
    }
    // context: gt.Const.Strings.FT.M74
    {
        en = "Vampire Guard"
        es = "Guardia vampiro"
    }
    // context: gt.Const.Strings.FT.M75
    {
        en = "Wendigo"
        es = "Wendigo"
    }
    // context: gt.Const.Strings.FT.M76
    {
        en = "Frost Wolf"
        es = "Lobo de escarcha"
    }
    // context: gt.Const.Strings.FT.M77
    {
        en = "Witch Hunter"
        es = "Cazador de brujas"
    }
    // context: gt.Const.Strings.FT.M78
    {
        en = "Wokou Ronin"
        es = "Ronin wokou"
    }
    // context: gt.Const.Strings.FT.M79
    {
        en = "Wokou Samurai"
        es = "Samurái wokou"
    }
    // context: gt.Const.Strings.FT.M80
    {
        en = "Goblin Knight"
        es = "Caballero goblin"
    }
    // context: gt.Const.Strings.FT.M81
    {
        en = "Fiend"
        es = "Engendro"
    }
    // context: gt.Const.Strings.FT.M82
    {
        en = "Skeleton"
        es = "Esqueleto"
    }
    // context: gt.Const.Strings.FT.M83
    {
        en = "Unknown Knight"
        es = "Caballero desconocido"
    }
    // context: gt.Const.Strings.FT.M84
    {
        en = "Skull Wraith"
        es = "Espectro calavera"
    }
    // context: gt.Const.Strings.FT.M85
    {
        en = "Mastermind"
        es = "Mente maestra"
    }
    // context: gt.Const.Strings.FT.M86
    {
        en = "Minotauros"
        es = "Minotauro"
    }
    // context: gt.Const.Strings.FT.M87
    {
        en = "Carrion Worm"
        es = "Gusano carroñero"
    }
    // context: gt.Const.Strings.FT.M88
    {
        en = "Venomorph"
        es = "Venomorfo"
    }
    // context: gt.Const.Strings.FT.M89
    {
        en = "Basilisk"
        es = "Basilisco"
    }
    // context: gt.Const.Strings.FT.M90
    {
        en = "Amazon"
        es = "Amazona"
    }
    // context: gt.Const.Strings.FT.M91
    {
        en = "Jade Armored Amazon"
        es = "Amazona de armadura de jade"
    }
    // context: gt.Const.Strings.FT.M92
    {
        en = "Blade Mistress"
        es = "Maestra de la espada"
    }
    // context: gt.Const.Strings.FT.M93
    {
        en = "Northern Knight"
        es = "Caballero del norte"
    }
    // FILE: scripts\!mods_preload\mod_xxpreload.nut
    // context: ::mods_registerMod()
    {
        en = "Fantasy Brothers"
        es = ""
    }
    // context: tooltip_events.o.general_queryUIElementTooltipData.text
    {
        en = "Grand Bazaar"
        es = ""
    }
    // context: tooltip_events.o.general_queryUIElementTooltipData.text
    {
        en = "Adventurer's Guild"
        es = ""
    }
    // context: tooltip_events.o.general_queryUIElementTooltipData.text
    {
        en = "Provides a variety of services here."
        es = ""
    }
    // context: tooltip_events.o.general_queryUIElementTooltipData.text
    {
        en = "Mage Shop"
        es = ""
    }
    // context: asset_manager.o.setCampaignSettings.mot
    {
        en = "\"Deeper than Blood, Harder than Steel\""
        es = ""
    }
    // context: asset_manager.o.setCampaignSettings.mot
    {
        en = "\"One Will, Many Origins\""
        es = ""
    }
    // context: asset_manager.o.setCampaignSettings.mot
    {
        en = "\"Many Roots, One Tree\""
        es = ""
    }
    // context: asset_manager.o.setCampaignSettings.f.setDescription()
    {
        en = "A neutral large city with various races and abhuman coexist. This place, which is not ruled by Nobles, is a place where mysterious and dangerous people gather for their own purposes."
        es = ""
    }
    // context: asset_manager.o.setCampaignSettings.f.addPlayerRelation()
    {
        en = "Welcome"
        es = ""
    }
    // FILE: scripts\contracts\contracts\decisive_battle_b_contract.nut
    // en = "The Battle"
    // en base_es
    // en = "Offer"
    // en = "Move to the war camp and report to %commander%"
    // en base_es
    // en = "Assist the army in their battle against %feudfamily%"
    // en base_es
    // en = "Intro"
    // en = "Task"
    // en = "Took sides in the war"
    // en base_es
    // en = "Overview"
    // en base_es
    // en = "Running"
    // en = "Wait in the war camp until your services are called upon"
    // en base_es
    // en = "Intercept scouts of %feudfamily% last seen %direction% of the warcamp"
    // en base_es
    // en = "Let no one escape alive"
    // en base_es
    // en = "Scouts"
    // en base_es
    // en = "Return to the war camp"
    // en base_es
    // en = "Requisition supplies at %objective% to the %direction% of the warcamp"
    // en base_es
    // en = "Intercept supplies enroute from %supply_start% to %supply_dest%"
    // en base_es
    // en = "Follow the footprints and approach the deserters"
    // en base_es
    // en = "Either convince them to come back or kill them"
    // en base_es
    // en = "Deserters2"
    // en = "Win the battle for %noblehouse%"
    // en base_es
    // en = "Return"
    // en = "Return to <home:str> to claim your payment"
    // en base_es
    // context: decisive_battle_b_contract.createStates.m.States.push().update.Contract.setScreen()
    // en = "Success1"
    // identificador de pantalla
    // en = "Negotiations"
    // en base_es
    // en = "[img]gfx/ui/events/event_45.png[/img]\x7b%employer% welcomes you inside. He's wearing armor, though his commanders seem to be trying to talk him out of doing any actual fighting. The man welcomes you warmly nonetheless and quickly explains what he needs from you.%SPEECH_ON%We are about to conclude this silly war. My largest forces are organizing %direction% from here. I need you to go there and meet with %commander%. He will explain his uses for you. If you manage to help us swing the tides, then you will be paid handsomely, sellsword.%SPEECH_OFF% | You walk into %employer%'s room to see him feeding a %feudfamily% banner to some dogs. The mongrels tear at it with practiced viciousness. %employer% looks up at you.%SPEECH_ON%Ah, sellsword. Glad that you are finally here. I need you to go visit %commander% %direction% of here. We are beginning the final stages of this damned war and I believe men such as yourself can help quicken its end. I can't tell you what to expect other than that these wars usually end most spectacularly. Your pay, too, will be spectacular.%SPEECH_OFF% | You walk into %employer%'s room to find him surrounded by his generals. They're looking down at a map where a great number of opposing tokens are facing off. The nobleman looks at you.%SPEECH_ON%Ah, sellsword. I need you to go here.%SPEECH_OFF%He drops a stick on the map.%SPEECH_ON%And meet with %commander%. We are preparing to end this war once and for all and your help will be most crucial.%SPEECH_OFF%You nod, but linger. The man raises his eyebrows then a finger.%SPEECH_ON%Oh yes, your help will be paid for! Make no mistake about that.%SPEECH_OFF% | You cannot enter %employer%'s room. Instead, one of his commanders meets you outside with a map and a contract. He explains that a great battle is coming and that your help is needed. If you choose to accept, you'll go to %commander% %direction% of here and there await further instruction. | A guard outside %employer%'s room stops you from going in. He stares at the sigil you have of the %companyname% then speaks to you directly.%SPEECH_ON%I'm supposed to give you this.%SPEECH_OFF%He slaps a scroll into your chest. The instructions state that a war-ending battle is coming and, if you so choose to help, you are to report to %commander% at his camp for further instruction. You ask if you are to barter with the guard or with %employer%. The guard swallows hard and a bead of sweat runs down his cheek.%SPEECH_ON%If you must haggle, you are to try and haggle with me.%SPEECH_OFF% | %employer% greets you and takes you outside to his personal houndmaster. The dogs sit obediently as he walks down their line. He takes a hand across the tops of their heads, an easy, commandeering pet.%SPEECH_ON%%commander% is leading my men %direction% of here and he has reported to me that a large battle may be on the horizon.%SPEECH_OFF%The nobleman stops and turns to you.%SPEECH_ON%He thinks this could end the war with %feudfamily%. So I want you to go there and help out, anything to put an end to his horrid conflict.%SPEECH_OFF% | You meet with %employer% in a room full of generals. His commanders stare at you suspiciously, but the man invites you to a corner to talk personally.%SPEECH_ON%Don't mind them. Quickly now, I have an army being led by %commander% just %direction% of here. I need you to go and meet him for further instructions. My commanders believe a final battle may be soon upon us and we need all the help we can get. If this fight does indeed end this war, you'll be rewarded accordingly.%SPEECH_OFF% | A guard lets you into %employer%'s room and there you find the man surrounded by squabbling generals. They yell over one another, knocking over war tokens on a map, and making a mess of the arrangement that is battle planning. %employer% stands up and meets with you personally.%SPEECH_ON%Don't mind the noise. The men are on edge because it's quite possible that we are at the cusp of ending this damned war with %feudfamily%. %commander% and most of my army is resting %direction% of here. He has called for as many reinforcements as he can get, including mercenaries. If you go there and help put an end to this shite we call war, then you will be most rewarded, sellsword.%SPEECH_OFF% | %employer% takes you outside to some pig pens. There you find the swine chomping on a corpse. Nearby, a few goats munch a banner of %feudfamily%. %employer% turns to you with a grin.%SPEECH_ON%A spy, you understand how these things are. Anyway, %commander% has reported to me that he believes a final battle with %feudfamily% may be at hand. He has asked for all the help he can get and I plan on sending it. If you go there, meet with him, and do as he asks, you will be rewarded most handsomely.%SPEECH_OFF% | You meet with one of %employer%'s guards who takes you to the man personally. He's roosted in a small room that must be a sort of cubby away from the annoyances of the world. A candle flickers as he flips through a book. He speaks without looking at you.%SPEECH_ON%Hello, sellsword. My field commander, %commander%, has sent me a little bird that the armies of %feudfamily% may be coming together. He believes we have a chance at ending this war once and for all.%SPEECH_OFF%The nobleman licks his thumb and slowly turns a page. He continues.%SPEECH_ON%I want you to go and join him. Naturally, your pay will accommodate what you have to offer, which I suspect is quite a lot.%SPEECH_OFF% | One of %employer%'s guards takes you to the top of a tower where you find the nobleman himself. He looks to you.%SPEECH_ON%Nice view, no?%SPEECH_OFF%You glance around. The land stretches and people become small mites bounding across it. A little donkey-pulled cart rattles its way beneath the tower, entering %townname% for business. You shrug. %employer% nods.%SPEECH_ON%I figured you for one to enjoy sights such as these, but I suppose a man of business wouldn't have such thoughts on this mind when business is at hand. And, dear sellsword, business is at hand. One of my commander has reported that the armies of %feudfamily% are coming together. He thinks that it's possible we can end this war with them in a big, final battle. Understand?%SPEECH_OFF%You nod. He continues.%SPEECH_ON%If this goes according to plan, you'll be paid according to your services. I don't know if you have ever helped end a war before, sellsword, but many men would pay a king's ransom for such services.%SPEECH_OFF%\x7d"
    // en base_es
    // en = "A great battle, you say?"
    // en base_es
    // en = "Negotiation"
    // en = "\x7bI won't submit the %companyname% to another man's command. | I have to decline. | We're needed elsewhere.\x7d"
    // en base_es
    // en = "At the war camp..."
    // en base_es
    // en = "[img]gfx/ui/events/event_96.png[/img]\x7bYou arrive at the camp, which is more akin to a tent city, and find %commander%. He welcomes you into his tent which is more akin to a map city as he surveys where his army is, and where he thinks %feudfamily%'s army might be.%SPEECH_ON%Welcome, sellsword. You arrived just in time.%SPEECH_OFF% | %commander%'s war camp is filled with bored men. They're stirring stews or playing card games. The most exciting thing available is a battle between a beetle and a worm, a fight neither side seems particularly interested in. %commander% himself welcomes you and takes you inside his tent which is adorned with maps and other tools of planning. | You come into %commander%'s tent to find a less than enthused group of men. One calls out.%SPEECH_ON%You are not the wenches we asked for.%SPEECH_OFF%The soldiers laugh. %randombrother% barks back.%SPEECH_ON%Your mothers took care of us first.%SPEECH_OFF%Predictably, all sides begin drawing their weapons. %commander% himself intervened to stop an outright bloodletting battle from breaking out. He takes you to his tent.%SPEECH_ON%Glad you're here, although your men could be less of a nuisance if we are to win farkin' war.%SPEECH_OFF% | You come into %commander%'s camp to find the men partaking in a beetle race. They cheer on the beetles which, halfway down a track made of haystraw, turn on one another and start fighting. The soldiers' cheers get ever louder. %commander% finds you through the crowds and takes you to his tent.%SPEECH_ON%I am glad you are here, sellsword. I have something for you to do right now.%SPEECH_OFF% | Arriving at %commander%'s war camp, you find the men cheering on a barely dressed woman riding around on a donkey. The lady and the ass ride off into a tent which quickly swells with men. %randombrother% asks if he can go. You state that you're going too, so yes, of course. Just then, %commander% grabs you. He leads you to his command tent.%SPEECH_ON%Trust me, you don't want to see that.%SPEECH_OFF%You do not trust him. | %commander%'s war camp has turned the land into mud. They've cut down all the nearby trees, constructing in their place little poorly made hovels that slant wherever the mud gives. Tents go out as far as your eye can see. Fires brim along the way, like stars glowing along a white sky.\n\n You meet with %commander% in his tent which is full of maps and lieutenants awaiting orders. | The war camp is full of clinking and clanking. Blacksmiths work to repair equipment, cooks stew what horrid messes they suggest is food, and soldiers hammer in posts for their tents. You meet with %commander% in his tent. Stolen away from all that metal noise, it is instead replaced by the arguments of his lieutenants. He shakes his head.%SPEECH_ON%When a large battle draws nigh, the men get nervous. Do not mind their bickering.%SPEECH_OFF%\x7d"
    // en base_es
    // en = "What do you need the %companyname% to do?"
    // en base_es
    // en = "[img]gfx/ui/events/event_96.png[/img]\x7bYou return to the war camp and order your men to get some rest. Who knows what awaits you tomorrow. | Well, %commander%'s orders have been fulfilled, but there's surely to be more tomorrow. Get some rest while you can! | The war camp is just as you left it. You're not sure if that's good or bad. Tomorrow will bring more shite to take care of so you order the %companyname% to get some rest.\x7d"
    // en base_es
    // en = "Rest well, we'll soon be called upon again."
    // en base_es
    // en = "[img]gfx/ui/events/event_54.png[/img]%commander% explains the situation.%SPEECH_ON%\x7bOur scouts have located their scouts. Unfortunately, I did not arm my scouts for battle so they have requested help. The enemy is located %direction% of here. Kill them all and %feudfamily% will be left in the dark about our army's movements. | A few of my pathfinders have located some of %feudfamily%'s scouts just %direction% of here. They're rummaging around looking for the main army, but they won't find it because you'll be going out there to kill them all. Got it? | %feudfamily%'s scouts have been spotted %direction% from here. I need you to go and kill them all before they find us or report whatever they've learned in the past days. | In war, information is god. And I have recently acquired information that %feudfamily%'s scouts are on the prowl just %direction% of here. If I can learn things about them, and then destroy what they've learned about us, then we have acquired quite the advantage for the upcoming fights.\x7d%SPEECH_OFF%"
    // en base_es
    // en = "The company will head out immediately."
    // en base_es
    // en = "Professional soldiers in service to local lords."
    // en base_es
    // en = "After the battle..."
    // en base_es
    // en = "[img]gfx/ui/events/event_22.png[/img]\x7bUnfortunately, one or more of the scouts managed to slip out of the battle. Whatever information they had collected is now in the hands of %feudfamily%. | Damn it all! Some of the scouts managed to escape and no doubt make their way back to %feudfamily%.\x7d"
    // en base_es
    // en = "Damnit!"
    // en base_es
    // en = "[img]gfx/ui/events/event_22.png[/img]\x7bAll of the scouts have been slain. Whatever information they had died with them. This will be a great boon for the upcoming battle. | The scouts are dead and whatever they had learned is dead with them.\x7d"
    // en base_es
    // en = "Victory!"
    // en base_es
    // en = "[img]gfx/ui/events/event_96.png[/img]\x7b%commander% sighs and begins to talk.%SPEECH_ON%I don't mean to waste your talents, sellsword, but I need someone to go out and requisition food supplies for the army. We are running low on supplies and need all the help we can get.%SPEECH_OFF%Hey, if you're getting paid then it is no insult to you. | %commander% stuffs a dried leaf behind his lip and crosses his arms.%SPEECH_ON%Hell, I know you're here to fight. I know you're here to kill men and get paid well for doing it. But right now, my army needs to be fed and to get fed I need someone to go out there and get the food.%SPEECH_OFF%He goes to one of his maps and points down at it.%SPEECH_ON%I need you to visit these farmers and load up their food. They will be expecting you so there shouldn't be any problems. Consider this an easy day before the battle, yeah?%SPEECH_OFF% | %commander% points at a scroll laid across one of his maps. There are numbers down it, and the numbers are shrinking the lower they get down the page.%SPEECH_ON%We are running low on food supplies. We usually requisition stores by visiting the farmers %direction% of here. I need you to go down there and pick more up. They'll be expecting you there shouldn't be any problems.%SPEECH_OFF% | You look down at a plate with a dried loaf of bread on it. There's meat on the plate next to it, half-eaten, the rest taken to by the flies. A well-fed, healthy dog wags its tail in one of the corners. %commander% walks around to one of his maps.%SPEECH_ON%We're running very low on food stores. If my men go hungry, they won't fight, and if they won't fight then we lose!%SPEECH_OFF%You nod. The math checks out. He continues.%SPEECH_ON%We've been taking food from farmers %direction% of here for some time now. I need you to go there and do the same. One of my guards will get you a list of things to get. The farmers themselves will not oppose you. They know what happens if they do.%SPEECH_OFF% | You see a studious man in the corner of the tent. He's running a dried quill pen down a scroll, shaking his head all the while. Suddenly, he rises to his feet and hands the page to %commander%. The commander nods a few times then looks at you.%SPEECH_ON%This might seem beneath some mercenaries, but I need the %companyname% to visit the farms %direction% of here and 'requisition' the foods that they have. It will not be the first time our army has made requests of these farmers. The last time we went, they tried to resist but, well, lessons were learned. My scribe will write down everything we need. Think of it as a day shopping at the markets.%SPEECH_OFF%The commander grins wryly.\x7d"
    // en base_es
    // en = "The company will move out within the hour."
    // en base_es
    // en = "At the farm..."
    // en base_es
    // en = "[img]gfx/ui/events/event_72.png[/img]\x7bThe farmhouses draw near. A sea of crops stretches before you, the fields gliding wavelike as the winds soar through. %randombrother% runs his hand through a field of wheat. %randombrother2% slugs him in the shoulder.%SPEECH_ON%You wanna bring sawflies home with us? Get yer hand out of there.%SPEECH_OFF%The mercenary rubs his shoulder before slugging back.%SPEECH_ON%Fark you. My hand goes where it please, just ask yer mother.%SPEECH_OFF%The punches rapidly increase in volume and the idyllic scene breaks. | The farmhouses are in the distance. Fields of crops seesaw to a crisp wind, rustling like calm ocean waves. Farmhands chop through the fields with scythes, a crew of followers heaving the remains with pitchforks. Donkeys bring up the rear, drawing carts through the roughshod terrain. | The farms roll amongst the hills, the soil too good to let a bit of geography get in the way. Every field is flush with crops, and piping through them are the farmhands, scythes and pitchforks glinting as they rise and fall. In the distance, you see the owners of the farms standing together. They look mighty pissed, but rarely does anyone stay angry in front of the %companyname%.\x7d"
    // en base_es
    // en = "Let's get what we're here for."
    // en base_es
    // en = "Ambush"
    // en = "[img]gfx/ui/events/event_10.png[/img]\x7bAs you near the farmers, a shout comes from your sides and out jumps a group of well-armed men. This is an ambush! | Closing in on the farmhouses, the food-filled carts begin to trundle backwards. As they shuffle away, they slowly reveal a troop of well-armed men. The farmers quickly clear out. %randombrother% draws his weapon.%SPEECH_ON%This is an ambush!%SPEECH_OFF% | You draw in on the food carts. The farmers step aside as %randombrother% goes forward and throws the tarp off one of the wagons. There's nothing inside. Suddenly, an arrow slams against the wagon side with a wooden thwang. The farmers duck down and run off as well-armed men stream in from the sides. This is an ambush!\x7d"
    // en base_es
    // en = "To arms!"
    // en base_es
    // en = "[img]gfx/ui/events/event_43.png[/img]You get up to the farmers only for them to resist. Their leader crosses his arms and shakes his head.%SPEECH_ON%\x7bLook. My men have already loaded the carts. I'm willing to meet halfway here, you know? Because we got families to feed and debts to pay just like anybody else. How about you pay us %cost% crowns and we'll let all this go up to %commander%. | You're mercenaries, right? Then you'd understand the need for gold more than most. We're simple farmers, not money changers. All we ask for is a little compensation for our work. You give us %cost% crowns, and we'll give you the food. We're still taking a loss with that agreement, but I still think it's fair. | You come up here you're your gaudy outfit thinking you're just going to bully us into submission. %commander%'s already taken too much, I say, and it's about time he pays for his food just like everybody else! So here's the deal. I'll sell you the food for %cost% crowns. I think that is perfectly fair for what we have to offer.\x7d%SPEECH_OFF%"
    // en base_es
    // en = "You forget your place, farmer. You want us to take it by force?"
    // en base_es
    // en = "I understand. You shall have your %cost% crowns and we the supplies."
    // en base_es
    // en = "[img]gfx/ui/events/event_22.png[/img]The ambush is too strong! You take what men are still standing and beat a retreat. %commander%'s men will have to ration even more now and news of the %companyname%'s defeat here will no doubt spread."
    // en base_es
    // en = "Damn this!"
    // en base_es
    // en = "[img]gfx/ui/events/event_60.png[/img]\x7bThe farmers and their hired swords are put down. One of the farmhands, kicking backward with his guts hanging out, begs for mercy as you close in for the kill. You shake your head.%SPEECH_ON%You're all turned out, kid. This right here is mercy.%SPEECH_OFF%The blade slides easily through his throat. He gargles, but it's over very quickly. You order the men to collect the foodstuffs and prepare to return to %commander%. | The farmers and their hired ambush have been slain to a man. You order the men to gather the foodstuffs. %commander% and his men should be happy to see your return. | There's blood on some of the food, but a little water will rub that right out. %commander%'s men will appreciate your work here. | %randombrother% picks up a farmer that was playing dead and slashes him across the throat. The man gargles and wriggles free of the mercenary's grip. He jaunts over to one of the wagons, spewing blood all over the food. You call out.%SPEECH_ON%Goddammit, get him off there!%SPEECH_OFF%The farmer is quickly disposed of, but that shipment is no doubt ruined. You shake your head.%SPEECH_ON%Put a blanket on those ones. Maybe no one will notice.%SPEECH_OFF% | Getting the food required a little more work than you bargained for, but it's all in your hands now. You bestow ownership of the farmlands to a poor farmhand with woolsacks for shoes.%SPEECH_ON%Don't you forget what happened to your master here, because it sure as shit can happen to you to, got it?%SPEECH_OFF%The kid quickly nods. You order the %companyname% to prepare its return to %commander%.\x7d"
    // en base_es
    // en = "Fools."
    // en base_es
    // en = "[img]gfx/ui/events/event_55.png[/img]\x7bThe farmers greet you warmly.%SPEECH_ON%Lemme guess, %commander% sent y'all?%SPEECH_OFF%You nod. The farmer spits and nods back.%SPEECH_ON%Well alright. You'll have no trouble here. Men, help them get on the road.%SPEECH_OFF%Farmhands come out to help your men take the foodstuffs and prepare the journey home to %commander%. | You meet the leader of the farmers. He shakes your hand.%SPEECH_ON%%commander%'s little bird told me he'd sent mercenaries, but your outfit looks a step above any company I've ever seen. My boys'll help you load the carts so you can be on your way.%SPEECH_OFF% | The farmers begin loading the carts as you near. Their leader steps forward.%SPEECH_ON%I ain't happy about doing this, but I'm happier here in these fields than sitting in some war camp waitin' to die in a war I don't care about. My men will help you load the carts so you can be on yer way. When you see %commander%, put in a good for me, would ya? I'd like to keep farming.%SPEECH_OFF%\x7d"
    // en base_es
    // en = "I'm sure %noblehouse% will appreciate it."
    // en base_es
    // en = "[img]gfx/ui/events/event_43.png[/img]\x7bYou draw out your sword. The farmers step back and a clatter of pitchforks being grabbed rattles through their lines. Their leader spits and runs a sleeve across his mouth.%SPEECH_ON%Hell, you wanna take it there? Then we'll go there.%SPEECH_OFF% | You shake your head.%SPEECH_ON%No deal. Give up the foodstuffs or face our wrath.%SPEECH_OFF%The farmer swings a pitchfork from side to side. His men slowly begin picking up arms. He nods.%SPEECH_ON%We're farmers, asshole. Wrath chose us a long, long time ago.%SPEECH_OFF% | You did not come here to broker deals.%SPEECH_ON%There will be no compensation. %commander% sent us here to...%SPEECH_OFF%The farmer laughs and interrupts.%SPEECH_ON%The commander sent some lapdogs. Well I'll tell you what little doggie, let's see if your men are more bark than bite.%SPEECH_OFF%\x7d"
    // en base_es
    // en = "Let's make this quick."
    // en base_es
    // en = "[img]gfx/ui/events/event_55.png[/img]\x7bYou see no reason to shed the blood of some poor farmers just trying to live their lives. Handing over the crowns, you warn the farmer to be careful trying to cut deals like this.%SPEECH_ON%Not everyone is so kind as to try and broker with you.%SPEECH_OFF%The farmer turns his head, revealing a long scar the runs from scalp to shoulder.%SPEECH_ON%I know well enough. Thank you for your consideration, sellsword.%SPEECH_OFF% | You're only in the farmer-kill business if someone pays you to do just that. %commander% did not. You agree to the farmers' terms. Their leader shakes your hand.%SPEECH_ON%Thank you mercenary. It's rare to see a man willing to cede some ground. I took you for a brute, but clearly you are a man of much acumen.%SPEECH_OFF% | You did not come out all this way to slaughter some poor farmers. You agree to the man's terms. He thanks you for not coming out all this way to slaughter some poor farmers. %randombrother%, however, quietly states that he did not come all this way to... You loudly tell him to shut his mouth and start loading the carts.\x7d"
    // en base_es
    // en = "Let's hurry up and get back to the war camp."
    // en base_es
    // en = "You spend <v:str_tag> Crowns"
    // en base_es
    // en = "[img]gfx/ui/events/event_96.png[/img]\x7bThe morning sun leaks into your tent, running a beam right across your eyes to really rub it in that you've a new day to put up with. | You get up and put your boots on, slapping out some spiders that thought it the place to rest overnight. | Outside your tent, a rooster loudly lets everyone know what a real asshole of an animal it is. You begrudgingly get up. | You wake to yet another day. Great. | You slept like a dead man and wake like one, too. The sunlight slipping into the tent is too blinding to go back to bed and the flaps are too far to shut. To hell with it, you'll get up. | Morning. That inevitable hour where a thousand regrets arrive on the glowy limelight of a new day.\x7d\n\n A young boy stands outside your tent with a scroll. He unfurls and struggles to read it.%SPEECH_ON%\x7bYour... co-co-commander has re... rekeestered... uh, you'd just better go and see him yourself. | %commander% wi-wishes to see you, he... he says, wait, no horses do? What? Look I can't read. Just go see the commander. | Sir, this here paper tells me to tell you that, you... uh, you should... er, uh, go see the commander. There's a lot more, but we'd be here all day if I tried finish it. | So yeah, I can't actually read, but I think the commander wishes to see you. | Let's see, this letter... I know this letter... it's the letter 'I', and I think the rest of the sentence is a whole lot of I can't read a damn lick of this shite. Look, just go see the commander. I think that's what he wants.\x7d%SPEECH_OFF%"
    // en base_es
    // en = "Time to pay a visit to the commander..."
    // en base_es
    // context: decisive_battle_b_contract.createScreens.m.Screens.push().Options.getResult
    {
        en = "Deserters1"
        es = ""
    }
    // en = "[img]gfx/ui/events/event_96.png[/img]You meet with %commander% in his tent. He looks rather excited. A shrewd and shrouded little man stands by his side. The commander talks hurriedly.%SPEECH_ON%\x7bMy little bird here has reported that a shipment of equipment is heading toward %feudfamily%'s army. If we can intercept and destroy it, they won't be nearly as ready to fight in the future! | Hello, sellsword. My spies tell me that %feudfamily% has a much needed shipment of equipment heading toward their camp. I need you to go and destroy it. | Aren't spies the best? Look at this little man. He tells me, sir, %feudfamily% has a large shipment of goods coming in. Weapons, armor, food, so and so forth. Well I say, I've got just the man to take advantage of this news: you! Go and find this shipment and lay it to waste. | Battles are oft won before they ever take place, you know that, right? My little spy here tells me that %feudfamily% has a shipment of arms and armor coming in. If you can manage to take it out, then their army will be far less prepared for a fight on open ground. | Did you know I once won a battle without so much as raising a sword? I managed to intercept a shipment of goods which left my enemy wholly unready to fight, so they surrendered instead. My little spy here tells me that %feudfamily% has a similar shipment of equipment coming in. I'm sure it won't end the war, but if you could go and take it out that would be a huge boon. | Did you know that an army without equipment is hardly an army to begin with? %feudfamily%'s army is running low on supplies. In fact, the reason they haven't attacked yet is because they're waiting for more arms and armor to arrive! Well, my little spy here has spotted that shipment. And I want you to go and destroy it. | I've acquired a bit of most excellent news, sellsword. %feudfamily% is awaiting the arrival of arms and armor - and we know exactly where it's coming from. I just need you to go and do the obvious: destroy that shipment and cripple my enemy before he even knows what's hit him.\x7d%SPEECH_OFF%"
    // en base_es
    // en = "Supply Caravan"
    // en base_es
    // en = "A caravan with armed escorts transporting provisions, supplies and equipment between settlements."
    // en base_es
    // en = "Along the way..."
    // en base_es
    // en = "[img]gfx/ui/events/event_55.png[/img]\x7bYou failed to destroy the caravan. Obviously, all its goods have reached %feudfamily%'s army which will make the fighting much harder in the coming days. | The caravan was not destroyed. You can be most assured that %feudfamily%'s army will be near full-strength for the big battle ahead. | Well, shite. The caravan was not destroyed. Now, %feudfamily%'s army is going to be very well prepared for the battle ahead.\x7d"
    // en base_es
    // en = "We should head back to the camp..."
    // en base_es
    // en = "[img]gfx/ui/events/event_60.png[/img]\x7bYou had hoped to perhaps raid all that you could from the caravan, but the guards set fire to everything before it could be stolen away. Unfortunate, but all that matters is that %feudfamily%'s army did not get their hands on all this equipment. | You destroyed much of the caravan and that which you didn't the guards did themselves in an effort to keep the equipment out of enemy hands. %commander% will be most pleased by these results. | It was hard fought, but you managed to kill off the caravan guards. Unfortunately, the troop seems to have employed a scorched earth policy as they managed to raze every wagon before they could be captured. They knew better than to let all this equipment fall into enemy hands. %commander% will be more than happy nonetheless. | The caravan guards put up a good fight, all considered, but the %companyname% manages to slay them to a man. Or so you think: during the battle, one of the guards managed to slip away and employ a bit of scorched earth. Every wagon has been set alight. Obviously, if %feudfamily% could not get the equipment, then nobody could. Annoying, but smart. Nonetheless, %commander% and his men will appreciate the news. | The caravan has been put to waste. You had hoped to perhaps capture the wagons and take the equipment for yourself, but one of the guards managed to burn them all, no doubt to keep such gear out of enemy hands. Regardless, %feudfamily%'s army has most definitely been weakened.\x7d"
    // en base_es
    // en = "One less problem to deal with in the coming battle."
    // en base_es
    // en = "[img]gfx/ui/events/event_96.png[/img]\x7bYou enter %commander%'s tent just in time to watch a candle go flying by your face. Its wick sizzles into the mud as you watch a table follow after it, flipping over and over with all its maps going flying. A red-faced %commander% stands at the foot of the carnage, his hands on his hips, breathing heavy as he recollects himself. He explains himself.%SPEECH_ON%Deserters! They've deserted! On the eve of the most important battle of my life, I can't even keep my goddam men around. Look, I cannot have this army coming apart at the seams. I need you to go and find those deserters and bring them back to me. If they refuse to return, well, kill them all. One of the sentries said he saw them going %direction% of here. Now hurry up!%SPEECH_OFF% | Just as you are about to enter %commander%'s tent, a man comes flying out. %commander% rushes forth from the tent and slams him into the mud. He grabs him by the collars and picks him up like a ragdoll.%SPEECH_ON%Where did they go? I swear by the old gods I will have you begging for death if you do not answer me honestly!%SPEECH_OFF%The man cries out and points.%SPEECH_ON%%direction%! They went that way, I swear!%SPEECH_OFF%%commander% drops the man who is quickly dragged away by a pair of guards. The commander stands up straight and runs a hand through his hair.%SPEECH_ON%Sellsword, a few of my men thought it best to desert the camp. Find them. Bring them back. Got it?%SPEECH_OFF%You nod, but ask what if the men refuse. The commander shrugs.%SPEECH_ON%Slaughter them, of course.%SPEECH_OFF% | You enter %commander%'s tent to find him stepping away from a seated man. The commander has pliers in his hands and there's a white tooth clamped in between the prongs. You notice that the seated man is passed out, head lolling, blood dripping from his mouth. %commander% throws the pliers on his table and runs a reddened hand through his hair.%SPEECH_ON%A few of my men have deserted. I cannot risk this army coming undone, not at this hour, not when the battle is so close. My little friend here, when he was still speaking anyway, told me that his compatriots saw fit to run off %direction% of here. Go, sellsword, and bring those deserters back to me.%SPEECH_OFF%Before you go, you ask what to do if the deserters refuse to return. The commander glares at you.%SPEECH_ON%What do you think? Kill them all!%SPEECH_OFF% | You find %commander% brooding over his maps. His knuckles turn into his table, the legs groaning and wobbling. He looks up. His eyes flash, a quick glance of unbelievable anger.%SPEECH_ON%A few of my men saw fit to desert my army. The sentries tell me they saw them running %direction% of here. Go and bring them back.%SPEECH_OFF%You ask if he wants them alive. He nods.%SPEECH_ON%I want them back healthy as can be so I can better remind them what it means to abandon my army. Of course, if they absolutely refuse then I want them dead. That is also a good reminder to not abandon the army, wouldn't you agree?%SPEECH_OFF% | %commander%'s got one of his lieutenants tied to one of the tent poles. The commander's got a long stick in hand and uses it bash the lieutenant across the chest and legs. The man cries out, spinning himself around only for his back to be beaten. When the lieutenant spins back around, his purpled face is snorting into unconsciousness.\n\n %commander% throws the stick down and starts pulling splinters out of his fingers.%SPEECH_ON%Glad you came, sellsword. A few of my men have deserted and I need you to go and find them. Bring them back alive, kill them all if they refuse. This here friend of mine said that they ran %direction%. For his sake, I hope he's telling the truth.%SPEECH_OFF%You hope he's telling the truth, too.\x7d"
    // en base_es
    // en = "The company will head out within the hour."
    // en base_es
    // en = "Deserters"
    // en base_es
    // en = "As you approach..."
    // en base_es
    // en = "[img]gfx/ui/events/event_88.png[/img]\x7bYou come upon the deserters sitting around a smoldering campfire, one of them desperately kicking dust over the coals. He stops when he sees you. The rest of the deserters follow his gaze before springing to their feet.%SPEECH_ON%We ain't going back. You can tell %commander% to go to hell.%SPEECH_OFF% | The deserters are arguing amongst themselves when you crash their little runaway party. One of the men jumps back.%SPEECH_ON%%commander% sent you, didn't he? Well, you can tell him to go to hell.%SPEECH_OFF%Another man pumps his fist.%SPEECH_ON%Yeah, we ain't going back!%SPEECH_OFF%They're an unruly bunch, no doubt. | %randombrother% points out a group of men standing at a road sign. They're arguing too loudly amongst themselves to hear you approach. You give out a sharp whistle which simultaneously silences and spins the men around. One rears back.%SPEECH_ON%That rat commander sent mercenaries after us?%SPEECH_OFF%You nod and explain that they should come on back with you. Another deserter shakes his head.%SPEECH_ON%Go on back? How about you go on and get the hell out of here? We ain't going back so you go on and tell the commander just that.%SPEECH_OFF% | The deserters are found sharing food out of a wool sack. They pause at the sight of you and one elects to try and swallow his food whole. He chokes. The rest of the men don't move. The choker scrambles around for help, his face going purple. His legs scissor over the wool sack, kicking food everywhere. You nod.%SPEECH_ON%Help your man.%SPEECH_OFF%The deserters quickly run to the choking man and knock the food out of his throat. He gasps for air. You begin to explain what %commander% has asked of you, but one of the deserters interrupts.%SPEECH_ON%No. We are not going back. This war is a waste and we want no part of it.%SPEECH_OFF%\x7d"
    // en base_es
    // en = "Is this who you want to be? Cowards that won't defend their own lands?"
    // en base_es
    // en = "Your choice is simple. Fight for your lord, or die here."
    // en base_es
    // en = "Let's be honest what this is about. Here's %bribe% crowns if you return."
    // en base_es
    // en = "[img]gfx/ui/events/event_88.png[/img]\x7bYou take out a bag and put %bribe% crowns into it.%SPEECH_ON%I will personally pay you men to come back with me to the war camp. %commander% is furious with you, make no farkin' mistake about it, but he needs every man he can get. If you fight for him in this coming battle, I've no doubt he'll pardon this little error you have made.%SPEECH_OFF% | You offer the deserters %bribe% crowns. The men look at one another, then speak to you.%SPEECH_ON%And what good is money when the commander hangs us all?%SPEECH_OFF%You nod and answer.%SPEECH_ON%Good question, but %commander% is no fool. He needs all the men he can muster for the coming battle. Prove yourself in that battle and this little pity party you've thrown for yourselves will be forgotten.%SPEECH_OFF%\x7d\x7bThe deserters mull their options and eventually agree to come back with you. | The deserters huddle and come to some sort of agreement. Breaking the huddle, their leader steps forward.%SPEECH_ON%Despite some objections, we agree to come back with you to the war camp. I hope I do not come to regret this.%SPEECH_OFF% | After a short time debating on what to do, the deserters put it to a vote. It isn't unanimous, but they come to an agreement: they'll go back with you to %commander%. | The deserters argue about what to do next. Inevitably, it comes to a vote. Predictably, that vote is a tie. The men then agree to toss a crown: heads they go back to camp, tails they leave. Their leader flips the coin and all the men watch as it turns and glints. The coin lands heads. Every single one of them sighs upon seeing it, as if chance and fortune relieved them of an enormous responsibility beyond their own choosing.\x7d"
    // en base_es
    // en = "This should help us in the coming battle."
    // en base_es
    // en = "You spend <v:str_tag> Crowns"
    // en base_es
    // en = "[img]gfx/ui/events/event_88.png[/img]\x7b%bigdog% steps forward, wheeling a weapon around over his shoulder with ease. He nods.%SPEECH_ON%You're afraid of %commander%. I get that. You know him, you know his temperament, and what he's capable of. Question is...%SPEECH_OFF%The sellsword grins, the wily smile reflected in the sheen of his blade.%SPEECH_ON%Do you know me?%SPEECH_OFF% | The deserters look about ready to leave when %bigdog% whistles loudly.%SPEECH_ON%Hey you shits, my commander gave you an order.%SPEECH_OFF%One of the deserter scoffs.%SPEECH_ON%Yeah? He ain't our farkin' commander so you can take that order and cram it.%SPEECH_OFF%%bigdog% draws out a huge blade and plants it in the ground. He tents his hands atop the pommel.%SPEECH_ON%You're afraid of %commander% and that's alright. But you keep on being a little shit, my friend, and we'll see just which commander you should have really been afraid of.%SPEECH_OFF% | The deserters turn to leave. %bigdog% takes out a huge blade and clangs it against his armor. Slowly, the deserters turn around. %bigdog% smiles.%SPEECH_ON%Any one of you ever pissed your pants?%SPEECH_OFF%One of the deserters shakes his head.%SPEECH_ON%H-hey man, get the fark out of here with that talk.%SPEECH_OFF%%bigdog% snatches up his blade and points the tip of it at the deserter.%SPEECH_ON%Oh, you want me shut up? Keep speaking to me like that and there won't be anybody talking here real soon.%SPEECH_OFF%\x7d\x7bThe deserters mull their options and eventually agree to come back with you. | The deserters huddle and come to some sort of agreement. Breaking the huddle, their leader steps forward.%SPEECH_ON%Despite some objections, we agree to come back with you to the war camp. I hope I do not come to regret this.%SPEECH_OFF% | After a short time debating on what to do, the deserters put it to a vote. It isn't unanimous, but they come to an agreement: they'll go back with you to %commander%. | The deserters argue about what to do next. Inevitably, it comes to a vote. Predictably, that vote is a tie. The men then agree to toss a crown: heads they go back to camp, tails they leave. Their leader flips the coin and all the men watch as it turns and glints. The coin lands heads. Every single one of them sighs upon seeing it, as if chance and fortune relieved them of an enormous responsibility beyond their own choosing.\x7d"
    // en base_es
    // en = "You made the right decision."
    // en base_es
    // en = "[img]gfx/ui/events/event_88.png[/img]\x7bAs the deserters turn to leave, %motivator% steps forward and clears his throat.%SPEECH_ON%So, that's how it's going to be, huh? You're going to wiggle out of your responsibilities like a bunch of limp dicks? I know how you're feeling. I know you see no point in this war or risking your life for some stuck up nobleman who has no idea what you go through. That's fair. But you're gonna wake up years from now, bouncing your grandson on your knee, and he's going to ask you questions about when you fought in the war. And you are going to have to lie to that little boy.%SPEECH_OFF% | %motivator% puts his fingers to his lips and draws a sharp whistle. The deserters turn to him as he begins to speak.%SPEECH_ON%So that's it, huh? You're going to intentionally burden yourself with this? And what will you tell your little ones when the time comes, hm? That you were a no good deserter who left your comrades to die in your stead? And make no mistake, your absence will have men die who should not have. Your not being there will have effects beyond your measure!%SPEECH_OFF% | %motivator% calls out to the deserters.%SPEECH_ON%Alright, so you leave now. Throw down your banner and call it a campaign. And what happens when %feudfamily% wins, huh?%SPEECH_OFF%One of the deserters shrugs.%SPEECH_ON%They don't know me. I'm gonna go back to my family and farm.%SPEECH_OFF%Laughing, %motivator% shakes his head.%SPEECH_ON%Is that right? And what will you do when these foreign men come around your stead? When they see your wife? When they see your children? What, exactly, do you think this war is about? There won't be any home for you to go back to, you fool!%SPEECH_OFF%\x7d\x7bThe deserters mull their options and eventually agree to come back with you. | The deserters huddle and come to some sort of agreement. Breaking the huddle, their leader steps forward.%SPEECH_ON%Despite some objections, we agree to come back with you to the war camp. I hope I do not come to regret this.%SPEECH_OFF% | After a short time debating on what to do, the deserters put it to a vote. It isn't unanimous, but they come to an agreement: they'll go back with you to %commander%. | The deserters argue about what to do next. Inevitably, it comes to a vote. Predictably, that vote is a tie. The men then agree to toss a crown: heads they go back to camp, tails they leave. Their leader flips the coin and all the men watch as it turns and glints. The coin lands heads. Every single one of them sighs upon seeing it, as if chance and fortune relieved them of an enormous responsibility beyond their own choosing.\x7d"
    // en base_es
    // en = "[img]gfx/ui/events/event_88.png[/img]\x7b%bigdog% steps forward, wheeling a weapon around over his shoulder with ease. He nods.%SPEECH_ON%You're afraid of %commander%. I get that. You know him, you know his temperament, and what he's capable of. Question is...%SPEECH_OFF%The sellsword grins, the wily smile reflected in the sheen of his blade.%SPEECH_ON%Do you know me?%SPEECH_OFF% | The deserters look about ready to leave when %bigdog% whistles loudly.%SPEECH_ON%Hey you shits, my commander gave you an order.%SPEECH_OFF%One of the deserter scoffs.%SPEECH_ON%Yeah? He ain't our farkin' commander so you can take that order and cram it.%SPEECH_OFF%%bigdog% draws out a huge blade and plants it in the ground. He tents his hands atop the pommel.%SPEECH_ON%You're afraid of %commander% and that's alright. But you keep on being a little shit, my friend, and we'll see just which commander you should have really been afraid of.%SPEECH_OFF% | The deserters turn to leave. %bigdog% takes out a huge blade and clangs it against his armor. Slowly, the deserters turn around. %bigdog% smiles.%SPEECH_ON%Any one of you ever pissed your pants?%SPEECH_OFF%One of the deserters shakes his head.%SPEECH_ON%H-hey man, get the fark out of here with that talk.%SPEECH_OFF%%bigdog% snatches up his blade and points the tip of it at the deserter.%SPEECH_ON%Oh, you want me shut up? Keep speaking to me like that and there won't be anybody talking here real soon.%SPEECH_OFF%\x7d\x7bThe deserters cannot decide amongst themselves and put it to a vote. The choice to keep running carries the majority. Their leader informs you of this democratic result and bids you farewell. %commander% won't be happy, but you draw out your sword and tell the men there's only one other path for them to go. The leader turns around, unsheathing his blade and nodding.%SPEECH_ON%Alright, I figured you didn't come all this way just to hear us say goodbye. At arms, men.%SPEECH_OFF% | %commander% will hate it, but the deserters refuse to come back. They see no reason to jump back into the fray. You tell their leader good luck. He thanks you, but quickly falls silent as you draw out your weapon, the rest of the %companyname% following suit. The leader sighs.%SPEECH_ON%Yeah, I thought this is how it'd go.%SPEECH_OFF%You nod.%SPEECH_ON%Nothing personal. I don't care what you do, but this here is a matter of business and we have to see it to its conclusion.%SPEECH_OFF% | The deserters are unable to come to a decision so they turn to chance: their leader takes out a coin and flips it through the air. Heads they go back to camp, tails they keep on leaving. It lands tails. The deserters collectively breathe a sigh of relief. Their leader claps you on the shoulder.%SPEECH_ON%Fortune has decided our fates.%SPEECH_OFF%You nod and draw out your sword, the rest of the company following suit.%SPEECH_ON%You keep that in mind when we're killing the lot of you.%SPEECH_OFF%The leader smiles weakly as he draws his blade.%SPEECH_ON%It's quite alright. We'd rather die on freedom's doorstep than go back to that grind.%SPEECH_OFF% | The leader politely refuses to come back.%SPEECH_ON%We didn't choose this path lightly, sellsword. We're not coming back.%SPEECH_OFF%You order the %companyname% to draw out their weapons. The deserter's leader sighs, but nods understandingly.%SPEECH_ON%I suppose it is what it is. We talked of this, and we are prepared to die here, walking where we wish, than die out there on some dog's orders. This is all the world to us now.%SPEECH_OFF%Shrugging, you respond.%SPEECH_ON%Tis only business for us.%SPEECH_OFF%\x7d"
    // en base_es
    // en = "Let's get this over with..."
    // en base_es
    // en = "[img]gfx/ui/events/event_88.png[/img]\x7bAs the deserters turn to leave, %motivator% steps forward and clears his throat.%SPEECH_ON%So, that's how it's going to be, huh? You're going to wiggle out of your responsibilities like a bunch of limp dicks? I know how you're feeling. I know you see no point in this war or risking your life for some stuck up nobleman who has no idea what you go through. That's fair. But you're gonna wake up years from now, bouncing your grandson on your knee, and he's going to ask you questions about when you fought in the war. And you are going to have to lie to that little boy.%SPEECH_OFF% | %motivator% puts his fingers to his lips and draws a sharp whistle. The deserters turn to him as he begins to speak.%SPEECH_ON%So that's it, huh? You're going to intentionally burden yourself with this? And what will you tell your little ones when the time comes, hm? That you were a no good deserter who left your comrades to die in your stead? And make no mistake, your absence will have men die who should not have. Your not being there will have effects beyond your measure!%SPEECH_OFF% | %motivator% calls out to the deserters.%SPEECH_ON%Alright, so you leave now. Throw down your banner and call it a campaign. And what happens when %feudfamily% wins, huh?%SPEECH_OFF%One of the deserters shrugs.%SPEECH_ON%They don't know me. I'm gonna go back to my family and farm.%SPEECH_OFF%Laughing, %motivator% shakes his head.%SPEECH_ON%Is that right? And what will you do when these foreign men come around your stead? When they see your wife? When they see your children? What, exactly, do you think this war is about? There won't be any home for you to go back to, you fool!%SPEECH_OFF%\x7d\x7bThe deserters cannot decide amongst themselves and put it to a vote. The choice to keep running carries the majority. Their leader informs you of this democratic result and bids you farewell. %commander% won't be happy, but you draw out your sword and tell the men there's only one other path for them to go. The leader turns around, unsheathing his blade and nodding.%SPEECH_ON%Alright, I figured you didn't come all this way just to hear us say goodbye. At arms, men.%SPEECH_OFF% | %commander% will hate it, but the deserters refuse to come back. They see no reason to jump back into the fray. You tell their leader good luck. He thanks you, but quickly falls silent as you draw out your weapon, the rest of the %companyname% following suit. The leader sighs.%SPEECH_ON%Yeah, I thought this is how it'd go.%SPEECH_OFF%You nod.%SPEECH_ON%Nothing personal. I don't care what you do, but this here is a matter of business and we have to see it to its conclusion.%SPEECH_OFF% | The deserters are unable to come to a decision so they turn to chance: their leader takes out a coin and flips it through the air. Heads they go back to camp, tails they keep on leaving. It lands tails. The deserters collectively breathe a sigh of relief. Their leader claps you on the shoulder.%SPEECH_ON%Fortune has decided our fates.%SPEECH_OFF%You nod and draw out your sword, the rest of the company following suit.%SPEECH_ON%You keep that in mind when we're killing the lot of you.%SPEECH_OFF%The leader smiles weakly as he draws his blade.%SPEECH_ON%It's quite alright. We'd rather die on freedom's doorstep than go back to that grind.%SPEECH_OFF% | The leader politely refuses to come back.%SPEECH_ON%We didn't choose this path lightly, sellsword. We're not coming back.%SPEECH_OFF%You order the %companyname% to draw out their weapons. The deserter's leader sighs, but nods understandingly.%SPEECH_ON%I suppose it is what it is. We talked of this, and we are prepared to die here, walking where we wish, than die out there on some dog's orders. This is all the world to us now.%SPEECH_OFF%Shrugging, you respond.%SPEECH_ON%Tis only business for us.%SPEECH_OFF%\x7d"
    // en base_es
    // en = "[img]gfx/ui/events/event_22.png[/img]\x7b%randombrother% cleans his blade on the tabard of one of the corpses.%SPEECH_ON%Shame they went out that way. They could have lived. They had a choice.%SPEECH_OFF%You shrug and respond.%SPEECH_ON%They had death on all sides of them. They merely chose us as the executioner.%SPEECH_OFF% | The deserters are dead all around you. One is crawling along the ground, ever putting distance between himself and %commander%'s army. You crouch beside him, dagger in hand to finish the job. He laughs at you.%SPEECH_ON%No need to dirty the dirk, sellsword. Just give me time. That's all I g-got, augh.%SPEECH_OFF%A spurt of blood runs down his chin. His eyes narrow, staring straight, and he slowly sinks to the ground. You stand and tell the company to get ready to leave. | The last deserter is found leaning against a rock, his hands limp at his sides, both turned up like a beggar with plenty of business. There's blood running down his chest and legs and pooling about the ground. He stares at it.%SPEECH_ON%I'm alright, thanks for asking, sellsword.%SPEECH_OFF%You tell him you didn't say anything. He looks at you, genuinely confused.%SPEECH_ON%You didn't? Well then.%SPEECH_OFF%A moment later and he falls to a side, face frozen in that deadened way. | Some men fancy the hilarity of a doomed life. With all choices and freedom stripped from them, what else is there to do but laugh in the face of such cruel fate? Every deserter died with a look of absolute aplomb across their faces. | The last deserter alive is found staring at the sky. He pedals a hand in the air.%SPEECH_ON%Goddammit, I just wanna see one.%SPEECH_OFF%You ask what it is he wishes to see. He laughs, a hearty chuckle quickly interrupted by a surge of pain.%SPEECH_ON%A bird. Oh, there's one. It's so big, so beautiful.%SPEECH_OFF%He points and you look up. A vulture cycles overhead. When you look back down, the man is dead.\x7d"
    // en base_es
    // en = "Unfortunate, but it had to be done."
    // en base_es
    // en = "[img]gfx/ui/events/event_96.png[/img]\x7b%commander% informs you that tomorrow is the big day. You return to your tent for a good and earned rest. | You return to %commander% and inform him of the news. He is very subdued, his thoughts consumed with what is coming tomorrow: a large and decisive battle. The day over, you decide to turn in and wait for morning. | You report to %commander%, but he hardly even responds. He's practically living in his battle maps.%SPEECH_ON%I'll see you tomorrow, mercenary. Get a good night's rest because you'll be needing it.%SPEECH_OFF% | %commander% welcomes you into his tent, but seemingly ignores your reports. Instead, he is focused in on his maps and is continuing debates with his lieutenants on tomorrow's battle plans. You decide to turn in and get a good night's rest. | %commander% nods to your reports, but is otherwise not really paying any attention to you. A bunch of battle maps are laid out on a table and his eyes are focused in on those instead. You understand it: tomorrow's the big battle and he has better things to think about. You decide to turn in for the night.\x7d"
    // en base_es
    // en = "Rest well this night, for tomorrow battle awaits!"
    // en base_es
    // en = "[img]gfx/ui/events/event_78.png[/img]\x7b%commander% walks before an assembly of his soldiers. Some idle with weary faces, having not slept through the night. Others still shake with the jitters. Their commander calls to them.%SPEECH_ON%Are you afraid? Are you scared? That's fine. I'd be worried if you weren't.%SPEECH_OFF%Scattered laughter lifts the mood. He continues.%SPEECH_ON%But right now I'm asking you not to be scared for your own hide, but instead to be scared for the lives of your countrymen, your families! They are who we fight for this day! Let us worry about ourselves tomorrow, for today we will be men!%SPEECH_OFF%The laughter turns into roaring cheers. | %commander% has his men assembled before him. Footmen, archers, reserves, all standing in a stiff wind. The commander looks them up and down.%SPEECH_ON%I know what you're thinking, 'What am I doing fighting for this sorry git. If he's so noble, where's his high horse to stand on?'%SPEECH_OFF%The soldiers laugh, easing some tension. %commander% continues.%SPEECH_ON%Well, ugly sod or not, I like nothing better than a good fight. And that's where I'll be, men. I'll be in there with you, fighting until I can't, fighting until the very end, because that is what a fighter is supposed to do!%SPEECH_OFF%The soldiers raise their arms and cheer. Their commander turns around, sword raised.%SPEECH_ON%Now follow me, and we'll show %feudfamily% what it is to be men!%SPEECH_OFF% | %commander%'s motley army has come together for the big battle. Walking up and down the battle lines, the commander starts in on a speech.%SPEECH_ON%Some of y'all looked sapped of sleep. What are you, nervous? Me too! Didn't sleep a wink.%SPEECH_OFF%This loosens some of the men up. It is good to know you are not alone, whether in flesh or spirit. He continues.%SPEECH_ON%But I am awake for today, for this fight. I wouldn't miss it for the world. So rub that sleep from your eyes men, for today we show those %feudfamily% bastards they should have stayed in their beds!%SPEECH_OFF% | %commander% addresses his readying men. You don't listen to a word of it. Instead, you prepare your men for the coming fight. | You watch as %commander% goes to his men and peppers them with lines of inspiration. Many you've heard before. In fact, did these lines come from some scroll of old? A motivational speaker whose energy has been passed down through the generations? %randombrother% comes up to you chuckling.%SPEECH_ON%I know that commander speaks empty rhetoric, yet I feel compelled to do a pushup or two anyway.%SPEECH_OFF%Laughing, you tell the man to get in line with the rest of the company. He barbs back.%SPEECH_ON%Will there be a speech?%SPEECH_OFF%You push the man as he turns laughing. | %commander% walks up and down his battle lines. He comes to a boy who is shaking so hard his armor is rattling.%SPEECH_ON%You remind me of myself, kid, you know that? You think I haven't been where you are? Heh, take it easy, because someday you might be where I am.%SPEECH_OFF%The kid looks up with a new glint in his eye. He steadies himself and nods determinedly. The commander raises his voice, barking at his men to prepare for the battle of their lives. | %commander% goes about his men, yelling out that this battle is the most important event that they will ever experience in their lives. You're not so sure, but what is sure is that it will be the last thing many of them will ever experience. The cruelties of war don't make for the best of motivation, though, so you keep your mouth shut. | You tighten your boots as %commander% readies his men with a big, pompous speech about the grand importance of a war between the noble houses. It's very convincing. It has to be, if men with nothing to gain from fighting are going to be doing the dying. | %commander% comes to stand in front of his men. He's attired in spectacular battle garments, standing astride his men like a pearl among beach sands. He explains that they must win the battle, for losing it might just as well lose the entire war. He's saying anything to get the men invested, you think. You sure as shit wouldn't die for dainty nobility just because some honor-seeking commander divined it from political spirits. Then again, that attitude is why you're a mercenary to begin with. | War is a hell of a thing. How does one sell a man on it? %commander% does his best, pontificating on numerous subjects as he addresses his men. First, he states that it is the honorable thing to do. Then he states that they are many soldiers here, no doubt increasing the odds that some other schmuck will die instead of you. Health in numbers! Then he argues that losing this battle might mean losing their wives, their children, their country. This last number seems to work the best as the men roar with anger and energy. Through the now cheering crowd of soldiers, you can easily spot the cynics and sodomites. | %commander% addresses his men with a deep, strong tone.%SPEECH_ON%Ah, some of you are looking very giddy. Can't wait to slaughter %feudfamily%'s men, huh? I know that feeling.%SPEECH_OFF%A scattering of nervous laughter. The commander continues.%SPEECH_ON%Keep your families in mind, men, for they are surely depending upon us this day!%SPEECH_OFF%\x7d"
    // en base_es
    // en = "Onwards, brothers, there's a battle to be won!"
    // en base_es
    // en = "[img]gfx/ui/events/event_86.png[/img]\x7bDead bodies everywhere. The silhouette of %commander% atop the corpses, his armor glinting, a shiny encasement of a fleshen ruin. %employer% will no doubt be saddened by the loss of the battle here, but there is nothing more that can be done. | The battle is lost! %commander%'s men have been slain to a scattering of survivors and the commander himself has been struck down. Vultures are already cycling overhead and %feudfamily%'s men steadily work through the mounds of bodies to kill off any man pretending to be dead. You quickly gather the remnants of the %companyname% to retreat. %employer% will no doubt be horrified by the results here, but there's nothing that can be done now.\x7d"
    // en base_es
    // en = "Not every battle can be won..."
    // en base_es
    // en = "Lost an important battle"
    // en base_es
    // en = "[img]gfx/ui/events/event_87.png[/img]\x7bYou've triumphed! Well, you and %commander%'s men both. The battle has been won, that's what is most important. You step over the mounds of bodies to prepare a return to your employer. | Corpses in piles five deep. Vultures plucking morsels from the mounds. Wounded begging for help. Surely, to a stranger's eye, there does not appear to be any winner here. %commander%, however, comes over with a wide grin.%SPEECH_ON%\x7bGood work, sellsword! You should get on back to your employer and tell him what's happened here. | Well if it isn't the sellsword. Wasn't sure if you'd make it. You should get on back to your employer and tell him what happened here.\x7d%SPEECH_OFF% | A wounded man begs at your feet. You can't tell if he's one of %commander%'s or an enemy. Suddenly, a spearhead jets in and pierces the man through the head, leaving him permanently side-eyed. You look over to see the killer tenting his hands atop the spear with an accomplished look on his face. He points a finger.%SPEECH_ON%You're that sellsword, right? %commander% told me to tell you that you should head on back to your employer. That sound right to you?%SPEECH_OFF%You nod. A groan rises from the piles of corpses. The man picks his spear back up, catching it in his other hand.%SPEECH_ON%Whelp, back to it!%SPEECH_OFF% | The battle over, you find %commander% roaring and ripping off his armor and undershirt. He shows off his wounds, flexing so they open agape like seeping rinds of freshly cut fruit. He demands his men to do the same, turning each around so that he can see their back.%SPEECH_ON%You see, good warriors like us carry our wounds here, here, and here...%SPEECH_OFF%He points to every spot on the front of his body, and then he points to his back.%SPEECH_ON%But here, no man carries an injury here. Because we die going forward, not one step back! Isn't that right?%SPEECH_OFF%The men cheer, though some are woozy on their feet, blood trickling from their injuries. You ignore the theatrics and gather the men of the %companyname%. Your employer will surely be happy to hear of the results here and that's all you really care about. | %commander% greets you after the battle. He's drenched in blood as if he cut someone's head off and bathed beneath the spewing trunk. A white stroke of teeth glimmers when he smiles.%SPEECH_ON%Now that is what I call a fight.%SPEECH_OFF%You ask if he'd say the same had he lost. He laughs.%SPEECH_ON%Oh, the cynic are we? No, I had no intention of losing here and, if I did, I had no intention of being alive to witness my own defeat.%SPEECH_OFF%You nod and respond.%SPEECH_ON%Rare is the man who gets to still be around to see his greatest defeat. It was good fighting with you, commander, but I must return to your employer now.%SPEECH_OFF%The commander nods and then turns around, yelling for someone to fetch him a towel. | You find %commander% squatting over a wounded enemy soldier. He's running a dagger along the poor man's chest, back and forth, scraping it along the armor. The commander looks at you.%SPEECH_ON%What do you think, sellsword? Should I let him live?%SPEECH_OFF%The prisoner stares at you, he juts his head forward, blinking hard. You suppose this is a 'yes.' You shrug.%SPEECH_ON%That is not up to me. Look, it was good fighting with you, but I must return to your employer now.%SPEECH_OFF%%commander% nods.%SPEECH_ON%Be seeing you, then.%SPEECH_OFF%As you leave, the commander is still back there hunched beside his prisoner, the blade clinking as it goes back and forth, back and forth, back and forth. | You find %commander% punching a dagger into the side of a wounded man's chest. The felled enemy seizes to the pain, but he quickly fades thereafter, going limp in mere moments. A gush of blood follows the blade's retrieval as the commander wipes it on his pantleg.%SPEECH_ON%Right to the heart, quick and easy. What man could hope for better?%SPEECH_OFF%You nod and tell the commander that you are returning to your employer for your pay. | You watch as %commander% and a troop of soldiers bandy about the battlefield, killing any wounded enemies they discover. %randombrother% asks if we should report to the commander. You shake your head.%SPEECH_ON%No. We report to your employer. To hell with this place, let's go get paid.%SPEECH_OFF% | The battlefield is littered with the dead and those who wish they were. %commander%'s men go about collecting their wounded and killing any enemies they find. The commander himself claps you on the shoulder, a fleck of blood splattering your cheek.%SPEECH_ON%Good work, sellsword. I wasn't sure if your men would hold their end of the bargain, but you damn well did. Your employer should be very happy to see you, I believe.%SPEECH_OFF% | You go around gathering the men of the %companyname%. %commander% comes to you, wiping a cloth over a sword, blood washing off in thick gobs.%SPEECH_ON%Leaving so soon?%SPEECH_OFF%You nod.%SPEECH_ON%Your employer is the one who is paying us, so to him we go.%SPEECH_OFF%The commander sheathes his weapon and nods back.%SPEECH_ON%Makes sense. Good fightin' with you, sellsword. A shame I couldn't have you in my outfit. Guess you blokes gotta keep chasing that coin, huh?%SPEECH_OFF%\x7d"
    // en base_es
    // en = "<home:str> Company"
    // en base_es
    // en = "On your return..."
    // en base_es
    // en = "[img]gfx/ui/events/event_04.png[/img]\x7bYou find %employer% drunk as a skunk. He stares at you over the lip of a cup and speaks in the bowl of it before drinking.%SPEECH_ON%Ah hell, you're back.%SPEECH_OFF%The cup falls away as he swallows. You quickly report of your success. The man smiles although he's so drunk he almost looks confused.%SPEECH_ON%Then it is done. Victory is mine. That is what I wanted. I hope too many didn't die doing what I wanted.%SPEECH_OFF%He breaks into laughter. One of his guards hands you a satchel and ushers you out of the room. | %employer% welcomes you with a satchel of crowns.%SPEECH_ON%\x7bVictory is ours. Thank you, sellsword. | Hell of a job out there, sellsword. Victory belongs to us and we have, in part, you to thank for that. Your %reward_completion% crowns is right here. | What was it, %reward_completion% crowns? A small price to pay for defeating that army and bringing us one step closer to ending this war. | My little birds told me you did well out there, sellsword. Of course, they also tell me that the army of %feudfamily% is in retreat. What more could I ask for? Your %reward_completion% crowns, as promised.\x7d%SPEECH_OFF% | You find %employer% barking orders at his commanders. Seeing you, he quickly points your way.%SPEECH_ON%See this man right here? He's a man that gets things done. Guards! Hand him %reward_completion% crowns. If only I could pay you sorry dogs to do half as good of a job as him!%SPEECH_OFF% | %employer% is found in his garden telling jokes to a group of women. You break into their group, soaked in blood, covered in mud. The women gasp and step away. %employer% laughs.%SPEECH_ON%Ah, the sellsword returns! You're such a lady's man, mercenary. I wish I could offer one of these fine women to you, but I'm afraid their fathers would have your nuts if you even so much as touched one.%SPEECH_OFF%One of the ladies runs a hand along her bosom.%SPEECH_ON%He can touch me if he likes.%SPEECH_OFF%%employer% laughs again.%SPEECH_ON%Oh dear, haven't you already gotten enough men in trouble? Run along, ladies, and tell one of my guards to fetch a satchel of %reward_completion% crowns.%SPEECH_OFF% | You find %employer% trying to train his cat to shake.%SPEECH_ON%Look at this little bugger. He won't even meet my eyes! And when I feed him, he behaves as though it was expected of me. I could punt this little fark out that damn window if I wanted.%SPEECH_OFF%You respond.%SPEECH_ON%It'd land on its feet.%SPEECH_OFF%The nobleman nods.%SPEECH_ON%That's the damnedest part.%SPEECH_OFF%Your employer picks the resilient cat up and throws it out the window. He claps his hands before giving you a satchel of %reward_completion% crowns.%SPEECH_ON%Sorry if I seem preoccupied. You did well out there. %feudfamily%'s army in retreat and I couldn't possibly ask for more these days.%SPEECH_OFF% | You find %employer% having an impromptu trial for one of his commanders. You're not sure what it is over, but the commander's chin is high and defiant. When it's over, he's roughed up and taken outside. %employer% beckons you to him.%SPEECH_ON%\x7bThank you, mercenary. Victory is ours and I'm not sure that could have been the case without your help. Of course, your reward of %reward_completion% crowns, as agreed upon. | The man refused my orders, it is what it is. You, however, performed exemplarily! Your %reward_completion% crowns, as agreed upon. | That man would not fight for me. Said he wouldn't raise a sword against his half-brother who fights for the enemy. What a crock. You did well, sellsword. Your %reward_completion% crowns, as promised.\x7d%SPEECH_OFF% | You return to %employer% who is in the middle of a line of commanders.%SPEECH_ON%\x7bThank you, mercenary. Victory belongs to us now. Your %reward_completion% crowns, as agreed upon. | The war goes on, but the end is perhaps nigh because of you. With the enemy army in full retreat, we are one step closer to ending this damned thing once and for all. Your %reward_completion% crowns are crowns well-earned, sellsword.\x7d%SPEECH_OFF% | One of %employer%'s guards stops you from getting close. He carries a satchel of %reward_completion% crowns which are quickly handed over.%SPEECH_ON%My liege tells me that you did well in battle.%SPEECH_OFF%The guard looks around awkwardly.%SPEECH_ON%That... that was all I was supposed to say.%SPEECH_OFF% | %employer% welcomes you into his war room which has been emptied of his commanders.%SPEECH_ON%Good seeing you, sellsword. As I'm sure you're aware, the army of %feudfamily% is already in retreat. Who knows if we could have done it without you. %reward_completion% crowns just for you, as agreed upon.%SPEECH_OFF% | %employer% is feeding a tall, dumb looking bird. You've never seen a bird of that proportion before and so keep your distance. An amused nobleman talks as he lets the creature eat out of his hand.%SPEECH_ON%Nothing to fear here, sellsword. Just so you know, I already have word of your doings. The army of %feudfamily% is in retreat and so we're stepping ever closer to ending this damned war. That guard yonder, the one holding the satchel, has your %reward_completion% crowns.%SPEECH_OFF%The bird flaps its wings and squawks as you leave. | You find %employer% hanging out at a man-made pond. He's scooping up frogs with a gentle hand. The slimy critters squirm and jump away.%SPEECH_ON%Victory belongs to us. I'd say that is a job well done, sellsword. I gave you a huge opportunity and you really... jumped, on it.%SPEECH_OFF%You must have visibly cringed for the nobleman quickly gets to his feet, wiping his hands on his pants.%SPEECH_ON%Hell, that wasn't so bad, was it? Well, the guard yonder has your payment of %reward_completion% crowns.%SPEECH_OFF%\x7d"
    // en base_es
    // en = "Crowns well deserved."
    // en base_es
    // en = "Won an important battle"
    // en base_es
    // en = "You gain <v:val_tag> Crowns"
    // en base_es
    // en = "noblehouse"
    // en = "feudfamily"
    // en = "commander"
    // en = "objective"
    // en = "cost"
    // en = "bribe"
    // en = "bigdog"
    // en = "motivator"
    // en = "direction"
    // FILE: scripts\entity\tactical\enemies\xxmob_abomi.nut
    // en = "Corpse"
    // FILE: scripts\entity\tactical\enemies\xxmob_alps.nut
    // en = "head"
    // en base_es
    // en = "body"
    // en base_es
    // FILE: scripts\entity\tactical\enemies\xxmob_amazon.nut
    // context: xxmob_amazon.onInit.ssk.m.Name
    {
        en = "Irregular"
        es = "Irregular"
    }
    // FILE: scripts\entity\tactical\enemies\xxmob_arcane.nut
    // context: xxmob_arcane.onDeath.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(target) + " loses HP.");
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(target)> loses HP."
        es = ""
    }
    // FILE: scripts\entity\tactical\enemies\xxmob_archlich.nut
    // en = "A <actor:str>"
    // en base_es
    // context: xxmob_archlich.onTurnEnd.weapons
    {
        en = "pike"
        es = ""
    }
    // context: xxmob_archlich.onTurnEnd.weapons
    {
        en = "longaxe"
        es = ""
    }
    // context: xxmob_archlich.onTurnEnd.weapons
    {
        en = "scimitar"
        es = ""
    }
    // context: xxmob_archlich.onTurnEnd.weapons
    {
        en = "shamshir"
        es = ""
    }
    // FILE: scripts\entity\tactical\enemies\xxmob_basilisk_tail.nut
    // en = "<actor:str_tag>'s natural armor is hit for [b]<dmg:int>[/b] damage"
    // en base_es
    // en = "Suffered an injury"
    // en base_es
    // en = "<actor:str_tag>'s <part:str> is hit for [b]<dmg:int>[/b] damage and suffers <injury:str>!"
    // en base_es
    // en = "<actor:str_tag>'s <part:str> is hit for [b]<dmg:int>[/b] damage"
    // en base_es
    // FILE: scripts\entity\tactical\enemies\xxmob_bat.nut
    // context: xxmob_bat.onInit.ssk.m.Name
    {
        en = "Rend"
        es = "Desgarrar"
    }
    // en = "<actor:str_tag> feasts on a corpse"
    // en base_es
    // FILE: scripts\entity\tactical\enemies\xxmob_battlemaster.nut
    // context: xxmob_battlemaster.onInit.xrota.m.Name
    {
        en = "Enhanced Rotation"
        es = "Rotación mejorada"
    }
    // FILE: scripts\entity\tactical\enemies\xxmob_beast.nut
    // context: xxmob_beast.onInit.bh.m.Name
    {
        en = "Lore"
        es = "Saber"
    }
    // en = "Bite"
    // en base_es
    // FILE: scripts\entity\tactical\enemies\xxmob_blackorc.nut
    // en = "<actor:str_tag> gains rage!"
    // en base_es
    // FILE: scripts\entity\tactical\enemies\xxmob_clone.nut
    // en = "beard"
    // en = "hair"
    // context: xxmob_clone.onInit.curbro.hasSprite()
    {
        // if (curbro.hasSprite("surcoat") && curbro.getSprite("surcoat").HasBrush)
        mode = "pattern"
        en = "<curbro.hasSprite(surcoat)&&curbro.getSprite(surcoat).HasBrush>"
        es = ""
    }
    // context: xxmob_clone.onUpdateInjuryLayer.parts.sprite
    {
        en = "fakearmor"
        es = ""
    }
    // en = "surcoat"
    // context: xxmob_clone.onUpdateInjuryLayer.parts.sprite
    {
        en = "fakehelmet"
        es = ""
    }
    // FILE: scripts\entity\tactical\enemies\xxmob_diviner.nut
    // en = "miasma"
    // en = "Miasma lingers here, harmful to any living being"
    // en base_es
    // FILE: scripts\entity\tactical\enemies\xxmob_dullahan.nut
    // context: xxmob_dullahan.onTurnStart.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(this.actor) + " restored the broken shield");
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(this.actor)> restored the broken shield"
        es = ""
    }
    // FILE: scripts\entity\tactical\enemies\xxmob_elf.nut
    // context: xxmob_elf.onInit.setName()
    {
        en = "Sylvan Elf"
        es = ""
    }
    // FILE: scripts\entity\tactical\enemies\xxmob_finger.nut
    // context: xxmob_finger.create.m.Name
    {
        en = "Finger of Davkul"
        es = "Dedo de Davkul"
    }
    // FILE: scripts\entity\tactical\enemies\xxmob_goblin.nut
    // context: xxmob_goblin.onTurnStart.m.Name
    {
        // this.m.Name = this.m.Name + " (Rage)";
        mode = "pattern"
        en = "<this.m.Name> (Rage)"
        es = ""
    }
    // context: xxmob_goblin.onUpdateInjuryLayer.hasSprite()
    {
        en = "injuryb"
        es = ""
    }
    // FILE: scripts\entity\tactical\enemies\xxmob_hexe.nut
    // en = "A Hexe"
    // en base_es
    // en = "injury"
    // context: xxmob_hexe.onTurnEnd.spawn.setName()
    {
        en = "Summoned Skeleton"
        es = ""
    }
    // FILE: scripts\entity\tactical\enemies\xxmob_longbug.nut
    // context: xxmob_longbug.onTurnEnd.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(this.actor) + " recovers HP and powers up by feeding on part of the corpse.");
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(this.actor)> recovers HP and powers up by feeding on part of the corpse."
        es = ""
    }
    // FILE: scripts\entity\tactical\enemies\xxmob_ogre.nut
    // context: xxmob_ogre.onInit.bh.m.Name
    {
        en = "Overwhelming Strike"
        es = "Golpe abrumador"
    }
    // FILE: scripts\entity\tactical\enemies\xxmob_orchunter.nut
    // context: xxmob_orchunter.onTurnEnd.spawn.m.Name
    {
        // spawn.m.Name = spawn.m.Name + " (Tamed)";
        mode = "pattern"
        en = "<spawn.m.Name> (Tamed)"
        es = ""
    }
    // FILE: scripts\entity\tactical\enemies\xxmob_skeleton_lich.nut
    // context: xxmob_skeleton_lich.onDeath.w
    {
        en = "longsword"
        es = ""
    }
    // FILE: scripts\entity\tactical\enemies\xxmob_skull.nut
    // en = "glow"
    // en = "flames1"
    // context: xxmob_skull.onRender.moveSpriteOffset()
    {
        en = "flames2"
        es = ""
    }
    // FILE: scripts\entity\tactical\enemies\xxmob_wrider_wolf.nut
    // en = "wolf"
    // en = "helmet"
    // context: xxmob_wrider_wolf.spawnDeadWolf.corpse.CorpseName
    {
        en = "A Frenzied Dire Wolf"
        es = ""
    }
    // FILE: scripts\entity\tactical\enemies\xxsum_fiend.nut
    // context: xxsum_fiend.onInit.ssk.m.Name
    {
        en = "Smash"
        es = "Aplastar"
    }
    // FILE: scripts\entity\tactical\objects\xx_statue.nut
    // en = "top"
    // FILE: scripts\entity\world\locations\xxbanditcamp_location.nut
    // en = "A fortified wooden encampment used by outlaws to stash their loot, rest in between raids and play drinking games."
    // en base_es
    // FILE: scripts\entity\world\locations\xxblackdragontown_location.nut
    // context: xxblackdragontown_location.getDescription
    {
        en = "A malevolent entity is amassing an army here to annihilate humanity."
        es = ""
    }
    // context: xxblackdragontown_location.onSpawned.m.Name
    {
        en = "Black Dragon Nest"
        es = "Nido del dragón negro"
    }
    // FILE: scripts\entity\world\locations\xxblackstatuetown_location.nut
    // context: xxblackstatuetown_location.getDescription
    {
        en = "A huge statue made of black rock. It is said that a mysterious treasure is hidden."
        es = ""
    }
    // context: xxblackstatuetown_location.onSpawned.m.Name
    {
        en = "Black Rock Statue"
        es = "Estatua de roca negra"
    }
    // FILE: scripts\entity\world\locations\xxculttown_location.nut
    // context: xxculttown_location.getDescription
    {
        en = "A village occupied by the Davkul cultists."
        es = ""
    }
    // context: xxculttown_location.onSpawned.m.Name
    {
        en = "Cultist Hideout"
        es = "Escondite cultista"
    }
    // FILE: scripts\entity\world\locations\xxdarkstartown_location.nut
    // context: xxdarkstartown_location.getDescription
    {
        en = "Where the black star fell. Something from outer space is driving people crazy."
        es = ""
    }
    // context: xxdarkstartown_location.onSpawned.m.Name
    {
        en = "Dark Star"
        es = "Estrella oscura"
    }
    // FILE: scripts\entity\world\locations\xxdragontown_location.nut
    // context: xxdragontown_location.getDescription
    {
        en = "The nest of legendary creatures. This is a very dangerous place if the owner of the nest still exists."
        es = ""
    }
    // context: xxdragontown_location.onSpawned.m.Name
    {
        en = "Dragon Nest"
        es = "Nido de dragón"
    }
    // FILE: scripts\entity\world\locations\xxghoultown_location.nut
    // context: xxghoultown_location.getDescription
    {
        en = "Occupied by venomous beasts and feral monsters, this place is filled with a disgusting stench and oppressive gloom."
        es = ""
    }
    // context: xxghoultown_location.onSpawned.m.Name
    {
        en = "Feral Hive"
        es = "Colmena salvaje"
    }
    // FILE: scripts\entity\world\locations\xxinfidungeon_location.nut
    // context: xxinfidungeon_location.getDescription
    {
        en = "Twisted by evil rituals, this place is filled with malice."
        es = ""
    }
    // context: xxinfidungeon_location.onSpawned.m.Name
    {
        en = "Abyssal Pit"
        es = "Foso abisal"
    }
    // FILE: scripts\entity\world\locations\xxknighttown_location.nut
    // context: xxknighttown_location.getDescription
    {
        en = "Two great factions will wage a war here."
        es = ""
    }
    // context: xxknighttown_location.onSpawned.m.Name
    {
        en = "Great Battlefield"
        es = "Gran campo de batalla"
    }
    // FILE: scripts\entity\world\locations\xxmagetown_location.nut
    // context: xxmagetown_location.getDescription
    {
        en = "It is a mysterious tower where the wizard king resides."
        es = ""
    }
    // context: xxmagetown_location.onSpawned.m.Name
    {
        en = "Wizard Tower"
        es = "Torre del mago"
    }
    // FILE: scripts\entity\world\locations\xxogretown_location.nut
    // context: xxogretown_location.getDescription
    {
        en = "Den of a gigantic creature that has lived since the mythic age. A nightmare from a forgotten era."
        es = ""
    }
    // context: xxogretown_location.onSpawned.m.Name
    {
        en = "Ogre Den"
        es = "Guarida del ogro"
    }
    // FILE: scripts\entity\world\locations\xxruinedtown_location.nut
    // context: xxruinedtown_location.getDescription
    {
        en = "Something dangerous has taken over and ravaged the city. There are no survivors, so no one knows what happened here."
        es = ""
    }
    // context: xxruinedtown_location.onSpawned.m.Name
    {
        en = "Ruined Town"
        es = "Pueblo en ruinas"
    }
    // FILE: scripts\entity\world\locations\xxswordtown_location.nut
    // context: xxswordtown_location.getDescription
    {
        en = "This place can only be honored by those who have proven their worth."
        es = ""
    }
    // context: xxswordtown_location.onSpawned.m.Name
    {
        en = "Hall of Proof"
        es = "Sala de la prueba"
    }
    // FILE: scripts\entity\world\locations\xxthieftown_location.nut
    // context: xxthieftown_location.getDescription
    {
        en = "A city of exiles and rebels who rebelled against the nobility. The pure spirit of the uprising is gone and it is now a den of villains."
        es = ""
    }
    // context: xxthieftown_location.onSpawned.m.Name
    {
        en = "City of Thieves"
        es = "Ciudad de los ladrones"
    }
    // FILE: scripts\entity\world\locations\xxtreetown_location.nut
    // context: xxtreetown_location.getDescription
    {
        en = "Bigger than any castle, this tree is like a mythical being."
        es = ""
    }
    // context: xxtreetown_location.onSpawned.m.Name
    {
        en = "Tree of Life"
        es = "Árbol de la vida"
    }
    // FILE: scripts\entity\world\locations\xxwolftown_location.nut
    // context: xxwolftown_location.getDescription
    {
        en = "This is the den of dangerous beasts. Thousands of animal and human bones are warning us not to come here."
        es = ""
    }
    // context: xxwolftown_location.onSpawned.m.Name
    {
        en = "Wolves Den"
        es = "Guarida de lobos"
    }
    // FILE: scripts\entity\world\locations\xxztown_location.nut
    // context: xxztown_location.getDescription
    {
        en = "This is the place that the Adventurer's Guild requested for subjugation. Traces of portal magic being cast through a magic circle drawn on the floor have been discovered, and dangerous entities are lurking."
        es = ""
    }
    // context: xxztown_location.onSpawned.m.Name
    {
        en = "Bounty Ground"
        es = "Campo de recompensas"
    }
    // FILE: scripts\entity\world\settlements\buildings\xxarena_building.nut
    // context: xxarena_building.create.m.Description
    {
        en = "A place that provides various services necessary for adventure."
        es = ""
    }
    // FILE: scripts\entity\world\settlements\buildings\xxmage_building.nut
    // en = "shop"
    // FILE: scripts\entity\world\settlements\buildings\xxport_building.nut
    // context: xxport_building.getUITravelRoster.dest.ListName
    {
        // ListName = "Move to " + s.getName(),
        mode = "pattern"
        en = "Move to <s.getName()>"
        es = ""
    }
    // FILE: scripts\entity\world\settlements\xxfantasytown.nut
    // context: xxfantasytown.create.m.UIDescription
    {
        en = "A neutral large city with various races and abhuman coexist."
        es = ""
    }
    // en = "House <name:str>"
    // en base_es
    // context: xxfantasytown.updateRoster.vars
    {
        en = "nam"
        es = ""
    }
    // context: xxfantasytown.updateRoster.vars
    {
        en = "job"
        es = ""
    }
    // context: xxfantasytown.updateRoster.vars
    {
        en = "hom"
        es = ""
    }
    // context: xxfantasytown.updateRoster.vars
    {
        en = "nmy"
        es = ""
    }
    // context: xxfantasytown.updateRoster.oneG
    {
        en = "%nam% was a {seasoned | ordinary | poor | ambitious |  common |  diligent | callous | chill} %job% from %hom%."
        es = ""
    }
    // context: xxfantasytown.updateRoster.oneG
    {
        en = "Once famous in %hom%, %nam% now seeks to prove his worth on a much grander stage."
        es = ""
    }
    // context: xxfantasytown.updateRoster.oneG
    {
        en = "%nam% is a local %job% born and raised right here in Fantasy Town."
        es = ""
    }
    // context: xxfantasytown.updateRoster.oneG
    {
        en = "Used to finding opportunities in chaos rather than order, %nam% believes this company is the perfect place to thrive."
        es = ""
    }
    // context: xxfantasytown.updateRoster.oneG
    {
        en = "Unfazed by dirty work that others shun, %nam% thinks a little sacrifice is natural for the sake of efficiency."
        es = ""
    }
    // context: xxfantasytown.updateRoster.oneG
    {
        en = "Men like %nam%, rumored to have wicked hobbies, are perhaps the most suited for mercenary life."
        es = ""
    }
    // context: xxfantasytown.updateRoster.oneG
    {
        en = "Known for being quite a fighter, %nam% is a fierce and aggressive individual that most people tend to avoid."
        es = ""
    }
    // context: xxfantasytown.updateRoster.oneG
    {
        en = "Appearing in good spirits, %nam% idly chats away, maintaining a relaxed demeanor throughout."
        es = ""
    }
    // context: xxfantasytown.updateRoster.oneG
    {
        en = "Your eyes go to the serious appearance of %nam%, who applied to the mercenary company with an expression full of determination."
        es = ""
    }
    // context: xxfantasytown.updateRoster.oneG
    {
        en = "While examining the roughnecks who applied to the mercenary company, your gaze suddenly stops on %nam%."
        es = ""
    }
    // context: xxfantasytown.updateRoster.oneG
    {
        en = "Known as an odd one even among his own kind, %nam% watches you with an unreadable gaze."
        es = ""
    }
    // context: xxfantasytown.updateRoster.twoG
    {
        en = " He lost his loved ones to %nmy%. He has joined the company to prepare for his revenge."
        es = ""
    }
    // context: xxfantasytown.updateRoster.twoG
    {
        en = " He lost his livelihood to %nmy%. He now seeks a fresh start as a mercenary."
        es = ""
    }
    // context: xxfantasytown.updateRoster.twoG
    {
        en = " He was put on the hit list of %nmy%. The reason is that {he engaged in forbidden poaching. | he sneaked into the bedroom of a noblewoman. | he did not pay taxes for a long time. | he scammed them. | he harmed their family.}"
        es = ""
    }
    // context: xxfantasytown.updateRoster.twoG
    {
        en = " He will do anything as long as he is guaranteed {delicious food to fill his stomach | drink and whores | a warm bed to sleep in | crowns matching the danger}."
        es = ""
    }
    // context: xxfantasytown.updateRoster.twoG
    {
        en = " Seeking new thrills away from a dull life, %nam% has signed up with the mercenary company."
        es = ""
    }
    // context: xxfantasytown.updateRoster.twoG
    {
        en = " His past is shrouded in mystery. He simply waits for an employer while silently tending to his gear."
        es = ""
    }
    // context: xxfantasytown.updateRoster.twoG
    {
        en = " He lost everything when the flames of war swept across the continent. Yet, a firm resolve still shines in his eyes."
        es = ""
    }
    // context: xxfantasytown.updateRoster.twoG
    {
        en = " Finding pleasure in the act of killing, %nam% joined the company to make use of his deadly talents."
        es = ""
    }
    // context: xxfantasytown.updateRoster.twoG
    {
        en = " %nam% cares little for morality or justice. The fact that he can legally cut someone down is what drew him to this company."
        es = ""
    }
    // context: xxfantasytown.updateRoster.twoG
    {
        en = " Dreaming of a fortune, %nam% seems to have a plausible plan for his future."
        es = ""
    }
    // context: xxfantasytown.updateRoster.twoG
    {
        en = " A man of firm convictions, he took up the life of a sellsword to see his goals through."
        es = ""
    }
    // context: xxfantasytown.updateRoster.twoG
    {
        en = " Wandering through various towns, he has mastered his own unique ways of survival."
        es = ""
    }
    // FILE: scripts\events\events\fantasy_monster_encounter_10_event.nut
    // context: fantasy_monster_encounter_10_event.create.m.Title
    {
        en = "Sudden Events..."
        es = ""
    }
    // en = "A"
    // context: fantasy_monster_encounter_10_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_78.png[/img]{A man adorned in lavish attire and accompanied by armed men resembling bodyguards arrived at your mercenary company. Although there was a momentary air of tension, the man managed to calm his guards and proceeded to speak with a noble and dignified tone about the purpose of his visit. \n\nAccording to his words, he claimed to be a member of the royal family and expressed significant interest in our mercenary company, desiring to become a patron. However, as a condition, he stated that he wishes to gain diverse experiences through a mercenary's life and requested to be accepted as a member of our mercenary group.}"
        es = ""
    }
    // context: fantasy_monster_encounter_10_event.create.m.Screens.push().Options.Text
    {
        en = "Welcome to join, Your Highness."
        es = ""
    }
    // en = "B"
    // context: fantasy_monster_encounter_10_event.create.m.Screens.push().Options.Text
    {
        en = "I decline that proposal, Your Highness."
        es = ""
    }
    // en = "C"
    // context: fantasy_monster_encounter_10_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_78.png[/img]{When you granted him permission to join, a figure who appeared to be the head of his bodyguard stepped forward. He sternly warned you that he would keep an eye on you, and that he would not forgive you if you harmed the man, and then left with the others.}"
        es = ""
    }
    // context: fantasy_monster_encounter_10_event.create.m.Screens.push().Options.Text
    {
        en = "Mercenary life won't be easy, Your Highness."
        es = ""
    }
    // context: fantasy_monster_encounter_10_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_78.png[/img]{When you rejected the man's offer, his guards grew indignant and placed their hands on the handles of their weapons. But the man smiled brightly, stopped his bodyguards and said goodbye to you.%SPEECH_ON%Too bad. Actually, I wanted to make you guys my people. I hope we can meet again as friends, not as enemies, my mercenary friends.%SPEECH_OFF%}"
        es = ""
    }
    // context: fantasy_monster_encounter_10_event.create.m.Screens.push().Options.Text
    {
        en = "Farewell, Your Highness."
        es = ""
    }
    // FILE: scripts\events\events\fantasy_monster_encounter_11_event.nut
    // context: fantasy_monster_encounter_11_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_58.png[/img]{While the company is at rest, %hedgeknight1% requests a private meeting with you.%SPEECH_ON%Boss, may I have a moment of your time? During my days as an adventurer, I came across a rare and valuable item. I had originally planned to sell this item upon retirement, but since I'm enjoying my mercenary life, I believe it would be better to put it to good use within our mercenary group rather than selling it elsewhere. However, I should also receive something in return. How about increasing my wages by 2x? I believe it is a fair deal.%SPEECH_OFF%}"
        es = ""
    }
    // context: fantasy_monster_encounter_11_event.create.m.Screens.push().Options.Text
    {
        en = "Accept %hedgeknight1%'s offer"
        es = ""
    }
    // context: fantasy_monster_encounter_11_event.create.m.Screens.push().Options.getResult._event.m.HedgeKnight1.improveMood()
    {
        en = "The offer was accepted"
        es = ""
    }
    // context: fantasy_monster_encounter_11_event.create.m.Screens.push().Options.Text
    {
        en = "Reject %hedgeknight1%'s offer"
        es = ""
    }
    // context: fantasy_monster_encounter_11_event.create.m.Screens.push().Options.getResult._event.m.HedgeKnight1.worsenMood()
    {
        en = "The offer was denied"
        es = ""
    }
    // context: fantasy_monster_encounter_11_event.create.m.Screens.push().start.List.push().text
    {
        // text = "Proposed item: " + this.Const.Strings.getArticle(iitem.getName()) + iitem.getName()
        mode = "pattern"
        en = "Proposed item: <this.Const.Strings.getArticle(iitem.getName()) + iitem.getName()>"
        es = ""
    }
    // en = "hedgeknight1"
    // FILE: scripts\events\events\fantasy_monster_encounter_12_event.nut
    // context: fantasy_monster_encounter_12_event.m.Title1
    {
        en = "Warrior"
        es = "Guerrero"
    }
    // context: fantasy_monster_encounter_12_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_26.png[/img]{People with dangerous and unusual jobs, such as mercenaries and adventurers, often have their own pasts. While talking with the members during break time, You heard a story about one of the members' pasts. The story was interesting enough to listen to until the meal was ready, and thanks to it, you found out what had happened to him in the past. | While you were spending time chatting with one of the members, you happened to hear about a story from his past. He continued the story in a calm tone about what he did before becoming an adventurer and mercenary, and it was quite an interesting story. When the long story was over, he looked straight at you and spoke.%SPEECH_ON%It's been a long time since I had such a deep conversation with someone. Thanks for listening, Boss.%SPEECH_OFF%}"
        es = ""
    }
    // context: fantasy_monster_encounter_12_event.create.m.Screens.push().Options.Text
    {
        en = "It was an interesting story"
        es = ""
    }
    // context: fantasy_monster_encounter_12_event.create.m.Screens.push().start._event.m.HedgeKnight1.improveMood()
    {
        en = "Was feeling better"
        es = ""
    }
    // context: fantasy_monster_encounter_12_event.create.m.Screens.push().start.back_type
    {
        en = "Villager"
        es = ""
    }
    // context: fantasy_monster_encounter_12_event.create.m.Screens.push().start.back_type
    {
        en = "Underwear Thief"
        es = ""
    }
    // context: fantasy_monster_encounter_12_event.create.m.Screens.push().start.back_type
    {
        en = "Addicted Wanker"
        es = ""
    }
    // context: fantasy_monster_encounter_12_event.create.m.Screens.push().start.back_type
    {
        en = "Widow Hunter"
        es = ""
    }
    // context: fantasy_monster_encounter_12_event.create.m.Screens.push().start.back_type
    {
        en = "Goat Shagger"
        es = ""
    }
    // context: fantasy_monster_encounter_12_event.create.m.Screens.push().start.back_type
    {
        en = "Piss Taster"
        es = ""
    }
    // context: fantasy_monster_encounter_12_event.create.m.Screens.push().start.back_type
    {
        en = "Pox Collector"
        es = ""
    }
    // context: fantasy_monster_encounter_12_event.create.m.Screens.push().start.back_type
    {
        en = "Virgin Wizard"
        es = ""
    }
    // context: fantasy_monster_encounter_12_event.create.m.Screens.push().start.back_type
    {
        en = "Gambling Addict"
        es = ""
    }
    // context: fantasy_monster_encounter_12_event.create.m.Screens.push().start.back_type
    {
        en = "Son of Whore"
        es = ""
    }
    // context: fantasy_monster_encounter_12_event.create.m.Screens.push().start.back_type
    {
        en = "Runaway"
        es = ""
    }
    // context: fantasy_monster_encounter_12_event.create.m.Screens.push().start.back_type
    {
        en = "Inquisitor"
        es = ""
    }
    // context: fantasy_monster_encounter_12_event.create.m.Screens.push().start.back_type
    {
        en = "Orphan"
        es = ""
    }
    // context: fantasy_monster_encounter_12_event.create.m.Screens.push().start.back_type
    {
        en = "Criminal"
        es = ""
    }
    // en = "Avenger"
    // en base_es
    // context: fantasy_monster_encounter_12_event.create.m.Screens.push().start.back_type
    {
        en = "Fixer"
        es = ""
    }
    // context: fantasy_monster_encounter_12_event.create.m.Screens.push().start.back_type
    {
        en = "Craftsman"
        es = ""
    }
    // context: fantasy_monster_encounter_12_event.create.m.Screens.push().start.back_type
    {
        en = "Pirate"
        es = ""
    }
    // context: fantasy_monster_encounter_12_event.create.m.Screens.push().start.back_type
    {
        en = "Scumbag"
        es = ""
    }
    // context: fantasy_monster_encounter_12_event.create.m.Screens.push().start.back_type
    {
        en = "Cheater"
        es = ""
    }
    // context: fantasy_monster_encounter_12_event.create.m.Screens.push().start.back_type
    {
        en = "Proxy Duelist"
        es = ""
    }
    // context: fantasy_monster_encounter_12_event.create.m.Screens.push().start.back_type
    {
        en = "Outlaw Hero"
        es = ""
    }
    // context: fantasy_monster_encounter_12_event.create.m.Screens.push().start.back_type
    {
        en = "Lover"
        es = ""
    }
    // context: fantasy_monster_encounter_12_event.create.m.Screens.push().start.back_type
    {
        en = "Romanticist"
        es = ""
    }
    // context: fantasy_monster_encounter_12_event.create.m.Screens.push().start.back_type
    {
        en = "Adulterer"
        es = ""
    }
    // context: fantasy_monster_encounter_12_event.create.m.Screens.push().start.back_type
    {
        en = "Bodyguard"
        es = ""
    }
    // en = "Executioner"
    // en base_es
    // context: fantasy_monster_encounter_12_event.create.m.Screens.push().start.back_type
    {
        en = "Vigilante"
        es = ""
    }
    // context: fantasy_monster_encounter_12_event.create.m.Screens.push().start.back_type
    {
        en = "Daydreamer"
        es = ""
    }
    // context: fantasy_monster_encounter_12_event.create.m.Screens.push().start.back_type
    {
        en = "Dancer"
        es = ""
    }
    // context: fantasy_monster_encounter_12_event.create.m.Screens.push().start.back_type
    {
        en = "Singer"
        es = ""
    }
    // en = "Bastard"
    // en base_es
    // en = "Brawler"
    // en base_es
    // en = "Militia"
    // en base_es
    // en = "Squire"
    // en base_es
    // en = "Apprentice"
    // en base_es
    // en = "Retired Soldier"
    // en base_es
    // en = "Vagabond"
    // en base_es
    // en = "Refugee"
    // en base_es
    // en = "Miner"
    // en base_es
    // en = "Farmhand"
    // en base_es
    // en = "Fisherman"
    // en base_es
    // en = "Lumberjack"
    // en base_es
    // en = "Hunter"
    // en base_es
    // en = "Sellsword"
    // en base_es
    // context: fantasy_monster_encounter_12_event.create.m.Screens.push().start.List.push().text
    {
        // text = _event.m.HedgeKnight1.getName() + " was a " + _event.m.Title1
        mode = "pattern"
        en = "<_event.m.HedgeKnight1.getName()> was a <_event.m.Title1>"
        es = ""
    }
    // FILE: scripts\events\events\fantasy_monster_encounter_13_event.nut
    // context: fantasy_monster_encounter_13_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_39.png[/img]{The %companyname% stopped to take a short break. While building a campfire, setting up camp, and preparing meals, each member rests and spends personal time. You wonder what to do during your break.}"
        es = ""
    }
    // context: fantasy_monster_encounter_13_event.create.m.Screens.push().Options.Text
    {
        en = "Look at what other members are doing."
        es = ""
    }
    // context: fantasy_monster_encounter_13_event.create.m.Screens.push().Options.Text
    {
        en = "Rest alone."
        es = ""
    }
    // context: fantasy_monster_encounter_13_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_26.png[/img]{%SPEECH_ON%{That noble bastard? He was dressed in silk and begging for his life, so I gave him a special parting gift. I stripped his pants off and showed him my burning passion. I'll never forget the look on his high-born face as he was gasping like a beast under me before he croaked. | That old bitch looked noble enough on the outside, but she was as sweet and ripe as a melon on the inside. I sent that her straight to ecstasy in her bed. The next morning, she was literally begging for one more round while handing over her family jewels. It was a pathetic sight, I tell you. | Everyone avoided that bitch because of her nasty temper, but I was different. I handled her so rough all night that I showed her who her real master was. I turned her into a tame little mare. | Wizards are a bunch of untrustworthy freaks. Have you ever seen one of those cowards sleeping with a woman? People say they must stay virgins to keep their mystic powers, right? But I think differently. They probably kidnap mares every night to satisfy their filthy desires and suck out their life force. Just like those damn Necrosavants. You ask if I saw it with my own eyes? Well, have you seen a god with your own eyes before you pray to him? | What will I do after retirement? {I'll marry a decent woman with the gold I've saved, have some kids, and die in a bed like a commoner | I'll meet a real challenger on the battlefield and go out in a blaze of glory after a bloody fight | I'll give a massive blow to that captain over there who's watching us with that sour look on his face | I'll open a small tavern on the northern border and rip off drifters like us for their booze money | Maybe I'll join a nameless monastery, shave my head, and live out my days in peace without shedding blood? Just kidding, of course | Forget retirement, just do something about this shitty dinner first. What the hell is this? It smells like Unhold shit!} | Do you know what I found in the pocket of a goblin I killed last time? A necklace made of human fingers and some tuft of hair. Do those shits actually give gifts to each other? Damn, even those filthy monsters are playing at romance. | This dish is made with my mother's secret recipe. The men in my village loved it so much, they'd visit her late every single night. My father? Never seen the bastard. Probably some piece of shit who ditched his wife and kid. You say the food smells like fuckin' garbage? That's probably just because you haven't washed your filthy ass, fuck you! | What did the boss say when he first recruited us? A family like company? Right, we might have different mothers and fathers, but we're all brothers, aren't we? So when you bastards kick the bucket, I'll be taking your gear. What, you want my boots? Then try slitting my throat tonight. But watch out, I've got a nasty habit of thrashing in my sleep. I might just bite your fingers off first! | My life started going to shit because of gambling. I lost everything I ever earned in a single day. And now, I'm making coin by killing people with you miserable pricks. Then I'll probably take that money right back to the gambling den. What a goddamn life this is. | This booze tastes as foul as horse piss. But if it weren't for this, I'd have gone mad a long time ago. This is the only magic left that keeps our humanity intact. You ask if I've ever tasted horse piss? Well, I've tasted your mother's, and it's pretty damn close!}%SPEECH_OFF%%randombrother% was talking excitedly in front of the campfire, and the men were either laughing or jeering. You decided to stay with the boys until the meal was ready.}"
        es = ""
    }
    // context: fantasy_monster_encounter_13_event.create.m.Screens.push().Options.Text
    {
        en = "Ha, funny"
        es = ""
    }
    // context: fantasy_monster_encounter_13_event.create.m.Screens.push().start.bro.worsenMood()
    {
        en = "Was feeling worse"
        es = ""
    }
    // context: fantasy_monster_encounter_13_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_26.png[/img]{%hedgeknight1% is yelling and swearing. Perhaps there was a problem with the medicine I purchased from the merchant yesterday. The medicine certainly seems to be effective. However, it looked very different from the effect %hedgeknight1% boasted about yesterday. %hedgeknight1% had lost all the hair on his body and looked like an ugly Alp. The members burst out laughing when they saw %hedgeknight1%'s misfortune. If one person is unhappy and everyone is happy, that's it. | When you went to the place where the members were noisily gathered, you noticed %hedgeknight1% acting like an asshole again.%SPEECH_ON%Well guys, this time I'm absolutely certain I'll succeed, so make sure to bet on my success. Is everyone ready? Let's get started.%SPEECH_OFF%%hedgeknight1% immediately shouted, ignited several swords and started juggling them. But soon after, he lost his balance and dropped the flaming daggers, then began rolling around on the ground, screaming like a banshee. Fortunately, he did not die and brought great enjoyment to the audience. It was a fantastic performance. | It seems like the members are playing a drinking game. Boastful %hedgeknight1%, full of bravado, shouted.%SPEECH_ON%Hey guys, I've never been drunk in my entire life!%SPEECH_OFF%He drank hard liquor by the whole barrel then let out a thunderous roar and began emptying everything from his stomach. His resounding noise and appearance were reminiscent of a dragon. The members burst into laughter as they witnessed the Vomit Dragon.}"
        es = ""
    }
    // en = "<bro:str> suffers <injury:str>"
    // en base_es
    // FILE: scripts\events\events\fantasy_monster_encounter_14_event.nut
    // context: fantasy_monster_encounter_14_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_43.png[/img]{You heard rumors that the {village people | girls | women | children} in the town you previously visited were brutally murdered. Some people seem to believe that it was done by your mercenary group, an external force. Such misunderstandings and bad reputations are common for mercenary groups. You recalled a few members acting suspiciously but soon dismissed the thought.}"
        es = ""
    }
    // context: fantasy_monster_encounter_14_event.create.m.Screens.push().Options.Text
    {
        en = "%hedgeknight1% may have something to do with it, but that's none our business."
        es = ""
    }
    // context: fantasy_monster_encounter_14_event.create.m.Screens.push().Options.getResult.List.push().text
    {
        // text = _event.m.HedgeKnight1.getName() + "\'s melee skills, ranged skills, initiative and bravery +2."
        mode = "pattern"
        en = "<_event.m.HedgeKnight1.getName()>'s melee skills, ranged skills, initiative and bravery +2."
        es = ""
    }
    // en = "We march on."
    // en base_es
    // FILE: scripts\events\events\fantasy_monster_encounter_15_event.nut
    // context: fantasy_monster_encounter_15_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_92.png[/img]{While resting in a nearby village, %hedgeknight1% and several like-minded brothers performed for the villagers. Fortunately, the performance of these art-loving friends was well received by the village people. The villagers rewarded the great performance.}"
        es = ""
    }
    // context: fantasy_monster_encounter_15_event.create.m.Screens.push().Options.Text
    {
        en = "These guys have talent."
        es = ""
    }
    // context: fantasy_monster_encounter_15_event.create.m.Screens.push().start.List.push().text
    {
        // text = "You gain " + xxmoney + " crowns"
        mode = "pattern"
        en = "You gain <xxmoney> crowns"
        es = ""
    }
    // context: fantasy_monster_encounter_15_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_65.png[/img]{As the performance neared its crescendo, %hedgeknight1% became excited and shouted loudly to the crowd.%SPEECH_ON%Ladies and gentlemen, this is not the end. Highlight of today's performance! The most dangerous stunt in the world! To be, or not to be, that is the question!%SPEECH_OFF%}"
        es = ""
    }
    // context: fantasy_monster_encounter_15_event.create.m.Screens.push().Options.Text
    {
        en = "Sounds fun. Go ahead!"
        es = ""
    }
    // en = "D"
    // context: fantasy_monster_encounter_15_event.create.m.Screens.push().Options.Text
    {
        en = "Hey, stop being dangerous! It's an order!"
        es = ""
    }
    // context: fantasy_monster_encounter_15_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_85.png[/img]{%hedgeknight1%'s life-threatening performance began with people cheering. When the performance that made the audience very nervous ended successfully, thunderous cheers and applause erupted.}"
        es = ""
    }
    // context: fantasy_monster_encounter_15_event.create.m.Screens.push().Options.Text
    {
        en = "You're the best!"
        es = ""
    }
    // context: fantasy_monster_encounter_15_event.create.m.Screens.push().start.List.push().text
    {
        // text = _event.m.HedgeKnight1.getName() + "\'s all stats increased by +3"
        mode = "pattern"
        en = "<_event.m.HedgeKnight1.getName()>'s all stats increased by +3"
        es = ""
    }
    // context: fantasy_monster_encounter_15_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_12.png[/img]{%hedgeknight1%'s life-threatening performance began with people cheering. %hedgeknight1%'s close performance ended in disaster when he lost his balance and fell. People screamed in horror at the tragic ending of the performance.}"
        es = ""
    }
    // context: fantasy_monster_encounter_15_event.create.m.Screens.push().Options.Text
    {
        en = "No!"
        es = ""
    }
    // context: fantasy_monster_encounter_15_event.create.m.Screens.push().start.fallen.KilledBy
    {
        en = "Died recklessly"
        es = ""
    }
    // en = "<actor:str_tag> has died"
    // en base_es
    // FILE: scripts\events\events\fantasy_monster_encounter_16_event.nut
    // context: fantasy_monster_encounter_16_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_158.png[/img]{You come across a group of {refugees | mercenaries | militias | merchants | peasants | soldiers | people}. Both sides were tense for a moment, but soon confirmed that there was no hostility between them.%SPEECH_ON%{Hey, mercenaries. Is your income okay these days? Let's share a little about each of our lives. | Greetings. We come from the {east | west | north | south}. The {Barbarians | Orcs | Goblins | Bandits} have been raiding recently and we have been fleeing from their attacks. How have things been on your end? Any good news to share?}%SPEECH_OFF%You talked to them for a while, sharing information. After the conversation, they said they found your information useful and gave you some food.}"
        es = ""
    }
    // context: fantasy_monster_encounter_16_event.create.m.Screens.push().Options.Text
    {
        en = "Farewell"
        es = ""
    }
    // en = "You gain <item:str>"
    // en base_es
    // FILE: scripts\events\events\fantasy_monster_encounter_17_event.nut
    // context: fantasy_monster_encounter_17_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_43.png[/img]{A group of armed individuals has gathered. Upon discovering your mercenary band, they eye you with tense expressions. Judging by their meager armament and unsteady stances, they don't seem like seasoned bandits. A man who appears to be their representative steps forward and addresses you.%SPEECH_ON%We are those who have risen for justice and equality in this land. Since we have risen up against the greed and discrimination of the nobles, we hope that you will also share 1000 crowns in our cause. Should you refuse, we will judge you in accordance with our cause.%SPEECH_OFF%You could infer from the yellow flags they carried that they were recently formed peasant rebel forces. Known as bandits who seize the wealth of the rich and nobility to distribute it freely among the poor, they have gained significant popularity among the common folk. However, upon encountering them firsthand, things seemed quite different from the stories you had heard}"
        es = ""
    }
    // en = "Event"
    // en = "Victory"
    // en base_es
    // en = "Defeat"
    // en base_es
    // context: fantasy_monster_encounter_17_event.create.m.Screens.push().Options.Text
    {
        en = "I will accept your request"
        es = ""
    }
    // context: fantasy_monster_encounter_17_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_22.png[/img]{You emerged victorious in the battle. One dying rebel, amidst his last breaths, cursed that this wouldn't be the end and that his brethren would surely seek vengeance. %randombrother% put an end to his suffering.}"
        es = ""
    }
    // context: fantasy_monster_encounter_17_event.create.m.Screens.push().Options.Text
    {
        en = "You should have chosen your opponent more wisely"
        es = ""
    }
    // context: fantasy_monster_encounter_17_event.create.m.Screens.push().start.List.push().text
    {
        // text = "You gain " + xxmoney + " gold"
        mode = "pattern"
        en = "You gain <xxmoney> gold"
        es = ""
    }
    // context: fantasy_monster_encounter_17_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_88.png[/img]{You were defeated in battle and barely managed to escape with your life.}"
        es = ""
    }
    // en = "Damn it!"
    // en base_es
    // FILE: scripts\events\events\fantasy_monster_encounter_18_event.nut
    // context: fantasy_monster_encounter_18_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_05.png[/img]{A {man | woman} with a shabby appearance came to visit.%SPEECH_ON%Hello, mercenaries. Don't you need a girl? I will sell my daughter for a good price. My daughter is smart and will do anything you tell her. Anything.%SPEECH_OFF%}"
        es = ""
    }
    // context: fantasy_monster_encounter_18_event.create.m.Screens.push().Options.Text
    {
        en = "You're a pimp who sells your daughter. Get the hell out."
        es = ""
    }
    // context: fantasy_monster_encounter_18_event.create.m.Screens.push().Options.Text
    {
        en = "Cut off the neck."
        es = ""
    }
    // en = "B1"
    // context: fantasy_monster_encounter_18_event.create.m.Screens.push().Options.getResult
    {
        en = "B2"
        es = ""
    }
    // context: fantasy_monster_encounter_18_event.create.m.Screens.push().Options.Text
    {
        en = "Buy her for 10 crowns."
        es = ""
    }
    // context: fantasy_monster_encounter_18_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_05.png[/img]{You cut off the head of a scum who tried to sell their daughter. Leaving the crying girl behind, you signaled the team to start. Only time will reveal whether your actions will be her salvation or a source of resentment.}"
        es = ""
    }
    // context: fantasy_monster_encounter_18_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_05.png[/img]{You cut off the head of a scum who tried to sell his daughter. Even though her parents died before her eyes, she remained unfazed as you cleaned the bloody blade. As you turned your back and were about to leave, she asked you a favor.%SPEECH_ON%Please take me with you. Now I have nowhere to turn. I will do whatever you ask of me.%SPEECH_OFF%You turned around with a blank expression, but she followed you recklessly. You don't know what she's thinking, but it's okay to have at least one person to cook and do laundry.}"
        es = ""
    }
    // context: fantasy_monster_encounter_18_event.create.m.Screens.push().Options.Text
    {
        en = "You will have to learn how to cook, do laundry, and use a sword."
        es = ""
    }
    // context: fantasy_monster_encounter_18_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_05.png[/img]{You see the girl crying in despair over the fact that she was sold, and you tell her what to do from now on.}"
        es = ""
    }
    // FILE: scripts\events\events\fantasy_monster_encounter_19_event.nut
    // context: fantasy_monster_encounter_19_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_76.png[/img]{A man wearing a black hood appears in front of you. His face was invisible and he was like a shadow. Soon he spoke in a voice that seemed not of this world.%SPEECH_ON%Your reputation has reached its peak and this is your reward.%SPEECH_OFF%The man disappeared like smoke, leaving behind the medicine. This is truly strange.}"
        es = ""
    }
    // context: fantasy_monster_encounter_19_event.create.m.Screens.push().Options.Text
    {
        en = "What was that just now?"
        es = ""
    }
    // en = "You gain <item:str>"
    // en base_es
    // FILE: scripts\events\events\fantasy_monster_encounter_1_event.nut
    // context: fantasy_monster_encounter_1_event.create.m.Title
    {
        en = "Entering the city..."
        es = ""
    }
    // context: fantasy_monster_encounter_1_event.create.m.Screens.push().ID
    {
        en = "A1"
        es = ""
    }
    // context: fantasy_monster_encounter_1_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_31.png[/img]The landscape of a massive city unfolds before your eyes. Once nothing more than a small town on the outskirts, this place has now reborn into a metropolis where numerous races live together in harmony. On the streets, countless diverse non-human pedestrians walk freely, and shops sell rare magic tools and exotic armaments. Here, there are neither noble banners nor greedy tax collectors. This free city is a true land of opportunity.\n\nToday, the core of all economy and prosperity that drives this city is none other than portal magic. Through instability-opened portals, diverse beings from all kinds of worlds crossed over into this land, and among them, it is full of dangerous and hostile entities that refuse dialogue. Eliminating them and securing mysterious loot, that is the massive source of income for this city revolving around the Adventurer Guild and the secret to maintaining peace with the surrounding noble estates.\n\nThose who can fight well and aim for a fortune are flocking to the Adventurer Guild. You closely watch the guild's request board covered in countless bounty posters, marking the subjugation locations on the map that could make money, yet are not too dangerous and relatively close."
        es = ""
    }
    // context: fantasy_monster_encounter_1_event.create.m.Screens.push().Options.Text
    {
        en = "I smell money."
        es = ""
    }
    // en = "A2"
    // context: fantasy_monster_encounter_1_event.create.m.Screens.push().start.List.push().text
    {
        en = "3 Bounty Grounds have been revealed on the map. Clearing 2 of them unlocks special legendary locations with higher difficulty and rarer rewards."
        es = ""
    }
    // context: fantasy_monster_encounter_1_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_146.png[/img]Since portal magic was used, the landscape of this world has changed. It was a blessing, but also a curse. Although we became able to go anywhere using portal magic, conversely, beings from other worlds began crossing over into this place. Warriors who never dismount, blood-sucking vampires, man-eating ogres, toads larger than an adult male, fire-breathing dragons... beings from stories have appeared in reality.\n\nActivating the [color=#04c949]Fantasy Events[/color] provides a few additional events that will make your journey more interesting. This choice cannot be changed, so please decide carefully."
        es = ""
    }
    // context: fantasy_monster_encounter_1_event.create.m.Screens.push().Options.Text
    {
        en = "Interesting [color=#04c949](Enable Fantasy Events)[/color]"
        es = ""
    }
    // context: fantasy_monster_encounter_1_event.create.m.Screens.push().Options.getResult._event.m.Result
    {
        en = "The Fantasy Events is activated."
        es = ""
    }
    // context: fantasy_monster_encounter_1_event.create.m.Screens.push().Options.getResult
    {
        en = "A3"
        es = ""
    }
    // context: fantasy_monster_encounter_1_event.create.m.Screens.push().Options.Text
    {
        en = "Not interesting [color=#04c949](Disable Fantasy Events)[/color]"
        es = ""
    }
    // context: fantasy_monster_encounter_1_event.create.m.Screens.push().Options.getResult._event.m.Result
    {
        en = "The Fantasy Events is deactivated."
        es = ""
    }
    // context: fantasy_monster_encounter_1_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_01.png[/img]Visit 'Grand Bazaar', which is open day and night, to browse a variety of items. You can also entrust the repair of equipment damaged in battle. At 'Magic Shop', you can diversely customize your appearance using mysterious tools. If you want a dangerous and challenging way to earn money by risking your life, head to 'Adventurer's Guild' without hesitation. Now, it is time to explore the town in earnest."
        es = ""
    }
    // context: fantasy_monster_encounter_1_event.create.m.Screens.push().Options.Text
    {
        en = "Where to visit first?"
        es = ""
    }
    // FILE: scripts\events\events\fantasy_monster_encounter_20_event.nut
    // context: fantasy_monster_encounter_20_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_06.png[/img]{You and a few of your comrades were at a tavern in casual attire when you heard a {villager | vagabond | brawler | drunkard} at a nearby table mention the name of your mercenary group.%SPEECH_ON%%companyname%? What a {shit name | scum}? When it comes to real mercenary groups, it's gotta be %mname%!%SPEECH_OFF%You had no intention of reacting to such trivial gossip, but %hedgeknight1%, who is always quick to anger, couldn't hold back this time either.%SPEECH_ON%{Hey, if you keep flapping your damn mouth, you'll be begging for a fist to your face. Got it? | Keep yapping like that, and you'll find yourself face-first in the dirt. | Damn motherfucker, are you itching to get hit?}%SPEECH_OFF%In an instant, a fight broke out. Luckily, no one died and it didn't lead to any major problems, but you're fed up with these unexpected situations.}"
        es = ""
    }
    // context: fantasy_monster_encounter_20_event.create.m.Screens.push().Options.Text
    {
        en = "Damn it, just let me rest quietly."
        es = ""
    }
    // en = "<bro:str> suffers <injury:str>"
    // en base_es
    // context: fantasy_monster_encounter_20_event.onUpdateScore.mname.push()
    {
        en = "Devil Dogs"
        es = ""
    }
    // context: fantasy_monster_encounter_20_event.onUpdateScore.mname.push()
    {
        en = "War Pigs"
        es = ""
    }
    // context: fantasy_monster_encounter_20_event.onUpdateScore.mname.push()
    {
        en = "Blood Raven"
        es = ""
    }
    // context: fantasy_monster_encounter_20_event.onUpdateScore.mname.push()
    {
        en = "Band of the Falcon"
        es = ""
    }
    // context: fantasy_monster_encounter_20_event.onUpdateScore.mname.push()
    {
        en = "Steel Wolves"
        es = ""
    }
    // context: fantasy_monster_encounter_20_event.onUpdateScore.mname.push()
    {
        en = "Lion Company"
        es = ""
    }
    // context: fantasy_monster_encounter_20_event.onUpdateScore.mname.push()
    {
        en = "Chimera Squad"
        es = ""
    }
    // context: fantasy_monster_encounter_20_event.onUpdateScore.mname.push()
    {
        en = "Blood Union Pack"
        es = ""
    }
    // context: fantasy_monster_encounter_20_event.onUpdateScore.mname.push()
    {
        en = "Free Merchants Guild"
        es = ""
    }
    // context: fantasy_monster_encounter_20_event.onPrepareVariables._vars.push()
    {
        en = "mname"
        es = ""
    }
    // FILE: scripts\events\events\fantasy_monster_encounter_21_event.nut
    // context: fantasy_monster_encounter_21_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_05.png[/img]{%hedgeknight1% walks up to you.%SPEECH_ON%I have an important story to tell you, even though it's personal. I heard a rumor that my {sister | childhood friend} who was lost a long time ago is in this village. When we were young, a group of thieves came to our village and I think they kidnapped her and sold her here. I would appreciate it if you could help me find her.%SPEECH_OFF%}"
        es = ""
    }
    // context: fantasy_monster_encounter_21_event.create.m.Screens.push().Options.Text
    {
        en = "Sure. Let's find her together."
        es = ""
    }
    // context: fantasy_monster_encounter_21_event.create.m.Screens.push().Options.getResult
    {
        en = "Fight"
        es = ""
    }
    // context: fantasy_monster_encounter_21_event.create.m.Screens.push().Options.Text
    {
        en = "Don't be swayed by rumors"
        es = ""
    }
    // context: fantasy_monster_encounter_21_event.create.m.Screens.push().Options.getResult._event.m.HedgeKnight1.worsenMood()
    {
        en = "Disappointed with the recent decision."
        es = ""
    }
    // context: fantasy_monster_encounter_21_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_80.png[/img]{While investigating in the village, %hedgeknight1% ran towards you in a hurry.%SPEECH_ON%I found those sons of bitches. Their faces I can never forget even after all these years. They're still trafficking people and some of the women they kidnapped are being used as prostitutes here in this village. It's time to get revenge on those fucking bastards.%SPEECH_OFF%}"
        es = ""
    }
    // context: fantasy_monster_encounter_21_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_91.png[/img]{After a fierce battle, %hedgeknight1% interrogates one of the survivors, but it appears that the woman he was looking for has already passed away. %hedgeknight1% became enraged, killing all remaining survivors and freeing the women who had been forcibly brought here. This bloodshed in the village made people fearful. One of the liberated women wants to join a mercenary group, saying she has nowhere else to go.}"
        es = ""
    }
    // context: fantasy_monster_encounter_21_event.create.m.Screens.push().Options.Text
    {
        en = "Welcome. (Slot required)"
        es = ""
    }
    // context: fantasy_monster_encounter_21_event.create.m.Screens.push().Options.Text
    {
        en = "No need for strangers."
        es = ""
    }
    // context: fantasy_monster_encounter_21_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_88.png[/img]{Your party was defeated and managed to escape. This bloodshed in the village made people fearful.}"
        es = ""
    }
    // FILE: scripts\events\events\fantasy_monster_encounter_22_event.nut
    // context: fantasy_monster_encounter_22_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_31.png[/img]{You have lost your way in the village and stepped into a building at the end of a secluded alley. The place is filled with the sticky, pungent smell of sweat and the sounds of moaning. What you find is a group of masked, naked people tangled together, indulging in their secret pleasures.\n\nCould this be the very place the drunkards whispered about, where the high and mighty come to indulge in their secret vices? With a bitter smile, you are about to turn away when you notice a strange idol standing at the center of the gathering. The hideous and repulsive idol resembles no creature of this world. Simply looking at it sends a chill down your spine.\n\nSuddenly, one of the men notices your presence. He comes charging toward you, his grotesque member dangling as he shouts.%SPEECH_ON%You bastard! Who the hell are you? How did you get in here? What sewer did you crawl out of, you rat?%SPEECH_OFF%Before you can even offer an explanation, the mood turns hostile in an instant. One by one, the others begin drawing their weapons. It seems they have no intention of letting you leave alive. %SPEECH_ON%What the hell are these bastards, Boss? What's going on here?%SPEECH_OFF%You have never been so glad to hear %randombrother%'s voice.}"
        es = ""
    }
    // en = "Attack!"
    // en base_es
    // context: fantasy_monster_encounter_22_event.create.m.Screens.push().Options.getResult.setNaked._entity.setName()
    {
        en = "Naked Man"
        es = ""
    }
    // context: fantasy_monster_encounter_22_event.create.m.Screens.push().Options.getResult.setNaked._entity.setName()
    {
        en = "Naked Woman"
        es = ""
    }
    // context: fantasy_monster_encounter_22_event.create.m.Screens.push().Options.getResult.setNaked._entity.setName()
    {
        en = "Naked Noble Knight"
        es = ""
    }
    // context: fantasy_monster_encounter_22_event.create.m.Screens.push().Options.Text
    {
        en = "Run!"
        es = ""
    }
    // context: fantasy_monster_encounter_22_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_31.png[/img]{You have slain all of the Naked. After the battle, while searching the area, you discover that the hideous idol you saw earlier has mysteriously vanished without a trace. What on earth could have been going on here?}"
        es = ""
    }
    // context: fantasy_monster_encounter_22_event.create.m.Screens.push().Options.Text
    {
        en = "It was a strange place..."
        es = ""
    }
    // context: fantasy_monster_encounter_22_event.create.m.Screens.push().start.List.push().text
    {
        en = "You gain 200 crown"
        es = ""
    }
    // context: fantasy_monster_encounter_22_event.create.m.Screens.push().start.List.push().text
    {
        en = "A noble house has turned hostile against you."
        es = ""
    }
    // context: fantasy_monster_encounter_22_event.create.m.Screens.push().start.nobles.addPlayerRelation()
    {
        en = "You are considered traitors"
        es = ""
    }
    // context: fantasy_monster_encounter_22_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_31.png[/img]{You were defeated in battle and barely managed to escape with your life.}"
        es = ""
    }
    // FILE: scripts\events\events\fantasy_monster_encounter_2_event.nut
    // context: fantasy_monster_encounter_2_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_60.png[/img]A group of exoticly armed soldiers is approaching. With earth-colored skin and small eyes, these outsiders are different from the Southerners. They are probably warriors from the East across the great sea. The discovery of portal magic brought even them to our land. If we encounter them, we will surely engage in combat. We must prepare for battle, or flee."
        es = ""
    }
    // en = "Retreat!"
    // en base_es
    // context: fantasy_monster_encounter_2_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_112.png[/img]The fierce battle has ended. It's time to gather the loot."
        es = ""
    }
    // context: fantasy_monster_encounter_2_event.create.m.Screens.push().Options.Text
    {
        en = "Let's take what can be money!"
        es = ""
    }
    // context: fantasy_monster_encounter_2_event.create.m.Screens.push().start.List.push().text
    {
        en = "A hideout of exotic villains will now appear"
        es = ""
    }
    // context: fantasy_monster_encounter_2_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_88.png[/img]Defeated in battle. Barely escaped with only life."
        es = ""
    }
    // FILE: scripts\events\events\fantasy_monster_encounter_3_event.nut
    // context: fantasy_monster_encounter_3_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_22.png[/img]{A group of warriors are fighting against hordes of monsters to protect the people. The number of monsters was huge, but they were fighting among themselves, so the warriors could barely hold on. One of the people has spotted your mercenaries and calls for help.}"
        es = ""
    }
    // context: fantasy_monster_encounter_3_event.create.m.Screens.push().Options.Text
    {
        en = "No reason to take risk. Retreat!"
        es = ""
    }
    // context: fantasy_monster_encounter_3_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_04.png[/img]{After the battle was won, the survivors offered a substantial amount of gold as a token of gratitude.}"
        es = ""
    }
    // context: fantasy_monster_encounter_3_event.create.m.Screens.push().Options.Text
    {
        en = "It was worth it."
        es = ""
    }
    // context: fantasy_monster_encounter_3_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_88.png[/img]{Your party was defeated and managed to escape.}"
        es = ""
    }
    // FILE: scripts\events\events\fantasy_monster_encounter_4_event.nut
    // context: fantasy_monster_encounter_4_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_65.png[/img]{Entering the nearby town, it was crowded with excited crowds. The reason they gathered was because a legal murder festival was taking place while the town leaders and guards were watching. The festival was a Deathmatch in which one of the two armed men fought until death. Sometimes a festival is better to attend than to just watch. The reason, of course, is the prize money.\n\n[color=#999999]This battle cannot be retreated from once it begins.[/color]}"
        es = ""
    }
    // context: fantasy_monster_encounter_4_event.create.m.Screens.push().start.Options.push().Text
    {
        // Text = bro.getName() + " joins the Deathmatch",
        mode = "pattern"
        en = "<bro.getName()> joins the Deathmatch"
        es = ""
    }
    // context: fantasy_monster_encounter_4_event.create.m.Screens.push().start.Options.push().Text
    {
        en = "We do not participate"
        es = ""
    }
    // context: fantasy_monster_encounter_4_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_64.png[/img]{%chosen% finishes preparing for battle and enters the arena. The crowd laughs, chats and cheers. On the other side you see an armed tough guy. Probably one of the two will never see the sun rise tomorrow.}"
        es = ""
    }
    // en = "You can take him, %chosen%!"
    // en base_es
    // context: fantasy_monster_encounter_4_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_58.png[/img]{After %chosen%'s fatal attack, the man stumbles and falls. He is not breathing and motionless. %chosen% is quite alright, nodding smugly as he sheathes his weapon.%SPEECH_ON%No big deal. I didn't break a sweat killing this fucker.%SPEECH_OFF%You don't know if it's true or not, but one thing is for sure. That he won and received a prize.}"
        es = ""
    }
    // en = "You did well, %chosen%."
    // en base_es
    // context: fantasy_monster_encounter_4_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_12.png[/img]{You helplessly watched as the man cut %chosen%.}"
        es = ""
    }
    // context: fantasy_monster_encounter_4_event.create.m.Screens.push().start.bro.worsenMood()
    {
        en = "was furious at your poor decision"
        es = ""
    }
    // en = "chosen"
    // FILE: scripts\events\events\fantasy_monster_encounter_5_event.nut
    // context: fantasy_monster_encounter_5_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_174.png[/img]{Upon arrival at the nearby town, you encountered a wandering mage who was selling mysterious items. Mages are a rare presence in this world, so out of curiosity, you approached him to take a look at the goods he was selling.%SPEECH_ON%Greetings. I have brought with me a collection of rare and exotic items. Please, allow me to show them to you.%SPEECH_OFF%}"
        es = ""
    }
    // context: fantasy_monster_encounter_5_event.create.m.Screens.push().Options.Text
    {
        en = "Show me what you sell?"
        es = ""
    }
    // context: fantasy_monster_encounter_5_event.create.m.Screens.push().Options.getResult
    {
        en = "Fight2"
        es = ""
    }
    // context: fantasy_monster_encounter_5_event.create.m.Screens.push().Options.Text
    {
        en = "Not interesting"
        es = ""
    }
    // context: fantasy_monster_encounter_5_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_174.png[/img]{The mage takes out his items.%SPEECH_ON%These items are not easily found elsewhere%SPEECH_OFF%}"
        es = ""
    }
    // context: fantasy_monster_encounter_5_event.create.m.Screens.push().Options.Text
    {
        en = "Potion of Knowledge : 650 crowns"
        es = ""
    }
    // context: fantasy_monster_encounter_5_event.create.m.Screens.push().Options.Text
    {
        en = "Happy Powder : 300 crowns"
        es = ""
    }
    // context: fantasy_monster_encounter_5_event.create.m.Screens.push().Options.Text
    {
        en = "Night Owl Elixir : 250 crowns"
        es = ""
    }
    // context: fantasy_monster_encounter_5_event.create.m.Screens.push().Options.Text
    {
        en = "Second Wind Potion : 250 crowns"
        es = ""
    }
    // context: fantasy_monster_encounter_5_event.create.m.Screens.push().Options.Text
    {
        en = "See other items"
        es = ""
    }
    // context: fantasy_monster_encounter_5_event.create.m.Screens.push().Options.Text
    {
        en = "Lionheart Potion : 200 crowns"
        es = ""
    }
    // context: fantasy_monster_encounter_5_event.create.m.Screens.push().Options.Text
    {
        en = "Cat Potion : 250 crowns"
        es = ""
    }
    // context: fantasy_monster_encounter_5_event.create.m.Screens.push().Options.Text
    {
        en = "Iron Will Potion : 200 crowns"
        es = ""
    }
    // context: fantasy_monster_encounter_5_event.create.m.Screens.push().Options.Text
    {
        en = "Tamed Wolf : 500 crowns"
        es = ""
    }
    // context: fantasy_monster_encounter_5_event.create.m.Screens.push().Options.getResult
    {
        en = "B3"
        es = ""
    }
    // context: fantasy_monster_encounter_5_event.create.m.Screens.push().Options.Text
    {
        en = "Reinforced Throwing Net : 100 crowns"
        es = ""
    }
    // context: fantasy_monster_encounter_5_event.create.m.Screens.push().Options.Text
    {
        en = "Flask of Blessed Water : 300 crowns"
        es = ""
    }
    // context: fantasy_monster_encounter_5_event.create.m.Screens.push().Options.Text
    {
        en = "Acid Bottle : 300 crowns"
        es = ""
    }
    // context: fantasy_monster_encounter_5_event.create.m.Screens.push().Options.Text
    {
        en = "If you don't wanna die, drop everything you got and fuck off!"
        es = ""
    }
    // context: fantasy_monster_encounter_5_event.create.m.Screens.push().Options.getResult
    {
        en = "Fight1"
        es = ""
    }
    // context: fantasy_monster_encounter_5_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_174.png[/img]{You and the mage come to an agreement on the items. After you exchange coins and goods, you leave your seat for the next guests.}"
        es = ""
    }
    // context: fantasy_monster_encounter_5_event.create.m.Screens.push().Options.Text
    {
        en = "It was a good deal"
        es = ""
    }
    // en = "You gain <item:str>"
    // en base_es
    // en = "You spend <v:str_tag> Crowns"
    // en base_es
    // context: fantasy_monster_encounter_5_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_50.png[/img]{The mage's expression crumples at your intimidation.%SPEECH_ON%How dare you threaten the mage? You picked the wrong opponent!%SPEECH_OFF%When the mage casts a spell, a group of monsters are summoned and people run away screaming in surprise.}"
        es = ""
    }
    // context: fantasy_monster_encounter_5_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_50.png[/img]{The mage looked at your face carefully and his expression turned bad.%SPEECH_ON%Oh I know you! That's the person the mage guild was looking for with a bounty!%SPEECH_OFF%As the wizard cast his spell, his allies were instantly summoned.%SPEECH_ON%There is a bounty on their heads. Capture or Kill!%SPEECH_OFF%}"
        es = ""
    }
    // context: fantasy_monster_encounter_5_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_60.png[/img]{The fierce battle is over. You and your companions have scoured the area for valuables. After collecting all the valuables, the party decided to leave.}"
        es = ""
    }
    // context: fantasy_monster_encounter_5_event.create.m.Screens.push().Options.Text
    {
        en = "Let's take what can be money and leave this place"
        es = ""
    }
    // FILE: scripts\events\events\fantasy_monster_encounter_6_event.nut
    // context: fantasy_monster_encounter_6_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_115.png[/img]{Your mercenaries stumbled upon a small shack located in a secluded area. The interior of the shack was old and dusty, strewn with cobwebs and filled with stuffed specimens of various plants and animals. While exploring the house, you found a skeleton lying on the bed. It was probably the owner of the shack. Next to it lay an unknown bottle of medicine and a piece of paper that appeared to be a note written by him.%SPEECH_ON%I have dedicated my life to finding a way to transcend the feeble human body. Through dissecting and experimenting on various plants and animals, I have finally extracted the essence that could transform a human into a being beyond. However, the potion proved to be highly toxic for human use. If it is aged for several centuries, its toxicity will diminish. I hope someone will fulfill my lifelong aspiration and witness its effects.%SPEECH_OFF%You tried to disregard the absurd contents of the note, but one of your companions had already picked up the bottle of potion, ready to consume its contents.}"
        es = ""
    }
    // context: fantasy_monster_encounter_6_event.create.m.Screens.push().Options.Text
    {
        en = "Allow %chosen% to drink this potion"
        es = ""
    }
    // context: fantasy_monster_encounter_6_event.create.m.Screens.push().Options.Text
    {
        en = "Stop it, %chosen%!"
        es = ""
    }
    // context: fantasy_monster_encounter_6_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_115.png[/img]{%SPEECH_ON%Aww! I feel like my body is burning, save me!%SPEECH_OFF% %chosen% rolled in agony for a while, groaning, until he eventually lost consciousness. You thought he had died, but he was still breathing. After some time had passed, %chosen% regained consciousness. He claimed that something massive had changed in his body. You think he looks noticeably uglier now.}"
        es = ""
    }
    // context: fantasy_monster_encounter_6_event.create.m.Screens.push().Options.Text
    {
        en = "Thou art lucky to still be alive"
        es = ""
    }
    // context: fantasy_monster_encounter_6_event.create.m.Screens.push().start.List.push().text
    {
        // text = "A change has taken place in " + _event.m.Champion.getName() + "\'s body!"
        mode = "pattern"
        en = "A change has taken place in <_event.m.Champion.getName()>'s body!"
        es = ""
    }
    // context: fantasy_monster_encounter_6_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_115.png[/img]{You successfully managed to prevent %chosen% from drinking the potion, but it slipped from his hands and shattered on the floor. The spot where the potion fell emitted fumes as if it had been dissolved in hydrochloric acid, leaving a deeply corroded indentation.}"
        es = ""
    }
    // context: fantasy_monster_encounter_6_event.create.m.Screens.push().Options.Text
    {
        en = "You were inches away from death just now, idiot!"
        es = ""
    }
    // FILE: scripts\events\events\fantasy_monster_encounter_7_event.nut
    // context: fantasy_monster_encounter_7_event.create.m.Screens.push().Text
    {
        // Text = "[img]gfx/ui/events/event_05.png[/img]{You witness the intimate conversation between %swornbroa% and %swornbrob%, who have been comrades in arms for a long time. Contrary to their veteran mercenary image, they exchange affectionate words, accompanied by shy smiles and an elusive atmosphere. Curiosity about their secret conversation fills your mind, yet you find yourself pondering whether intruding upon their privacy would be the right course of action}",
        mode = "pattern"
        en = "[img]gfx/ui/events/event_05.png[/img]{You witness the intimate conversation between %swornbroa% and %swornbrob%, who have been comrades in arms for a long time. Contrary to their veteran mercenary image, they exchange affectionate words, accompanied by shy smiles and an elusive atmosphere. Curiosity about their secret conversation fills your mind, yet you find yourself pondering whether intruding upon their privacy would be the right course of action}"
        es = ""
    }
    // context: fantasy_monster_encounter_7_event.create.m.Screens.push().Options.Text
    {
        en = "Eavesdrop on their conversation."
        es = ""
    }
    // context: fantasy_monster_encounter_7_event.create.m.Screens.push().Options.Text
    {
        en = "Respect their privacy."
        es = ""
    }
    // context: fantasy_monster_encounter_7_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_172.png[/img]{%SPEECH_ON%We've been fightin' side by side for a damn long time, buddy. If it weren't for ya, I'd be pushin' up daisies in the cold earth by now. You're like my real family, no doubt 'bout it. When you're in danger, I'll put everything on the line to get you out.%SPEECH_OFF%The two shared a warm friendship and became sworn brothers.}"
        es = ""
    }
    // context: fantasy_monster_encounter_7_event.create.m.Screens.push().Options.Text
    {
        en = "It's really heating up in here, huh?"
        es = ""
    }
    // context: fantasy_monster_encounter_7_event.create.m.Screens.push().start._event.m.SwornBroA.improveMood()
    {
        en = "Has gained a sworn brother"
        es = ""
    }
    // context: fantasy_monster_encounter_7_event.create.m.Screens.push().start.List.push().text
    {
        // text = _event.m.SwornBroA.getName() + " has gained a sworn brother (+5 all stats)"
        mode = "pattern"
        en = "<_event.m.SwornBroA.getName()> has gained a sworn brother (+5 all stats)"
        es = ""
    }
    // context: fantasy_monster_encounter_7_event.create.m.Screens.push().start.List.push().text
    {
        // text = _event.m.SwornBroB.getName() + " has gained a sworn brother (+5 all stats)"
        mode = "pattern"
        en = "<_event.m.SwornBroB.getName()> has gained a sworn brother (+5 all stats)"
        es = ""
    }
    // context: fantasy_monster_encounter_7_event.create.m.Screens.push().start._event.m.SwornBroA.setTitle()
    {
        en = "the Sworn Brother"
        es = ""
    }
    // context: fantasy_monster_encounter_7_event.onPrepareVariables._vars.push()
    {
        en = "swornbroa"
        es = ""
    }
    // context: fantasy_monster_encounter_7_event.onPrepareVariables._vars.push()
    {
        en = "swornbrob"
        es = ""
    }
    // FILE: scripts\events\events\fantasy_monster_encounter_7b_event.nut
    // context: fantasy_monster_encounter_7b_event.create.m.Screens.push().Text
    {
        // Text = "[img]gfx/ui/events/event_64.png[/img]{%swornbroa% walks up to you.%SPEECH_ON%I\'m weary now, Boss. My sworn brother has also departed, and the life of a mercenary has grown distasteful. I shall retire henceforth. I\'ll leave my gear here, so do as thou wilt.%SPEECH_OFF%You wanted to dissuade him, but instead, you decided to respect his choice by requesting a handshake.}",
        mode = "pattern"
        en = "[img]gfx/ui/events/event_64.png[/img]{%swornbroa% walks up to you.%SPEECH_ON%I'm weary now, Boss. My sworn brother has also departed, and the life of a mercenary has grown distasteful. I shall retire henceforth. I'll leave my gear here, so do as thou wilt.%SPEECH_OFF%You wanted to dissuade him, but instead, you decided to respect his choice by requesting a handshake.}"
        es = ""
    }
    // en = "Farewell!"
    // en base_es
    // context: fantasy_monster_encounter_7b_event.create.m.Screens.push().start.List.push().text
    {
        // text = _event.m.SwornBroA.getName() + " leaves the " + this.World.Assets.getName()
        mode = "pattern"
        en = "<_event.m.SwornBroA.getName()> leaves the <this.World.Assets.getName()>"
        es = ""
    }
    // FILE: scripts\events\events\fantasy_monster_encounter_8_event.nut
    // context: fantasy_monster_encounter_8_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_80.png[/img]{When your mercenary group entered a nearby village, a girl came running to us, crying.%SPEECH_ON%Please help me, sir. I have been kidnapped. If they catch me again, I might die. Please save me!%SPEECH_OFF%Soon, a group of armed men come after her and confront you.%SPEECH_ON%{Hey, I don't know what you heard from that bitch, but it's all lies. We're doing business in town legally and that bitch is our property. Just go away! | Sir, don't be fooled by her lies! She is an evil witch. We are just doing our job at the request of the villagers. Please go away!}%SPEECH_OFF%The woman cried and shouted.%SPEECH_ON%Those evil bastards killed my family and burned my house. I'd rather commit suicide here than be dragged away by those bastards!%SPEECH_OFF%}"
        es = ""
    }
    // context: fantasy_monster_encounter_8_event.create.m.Screens.push().Options.Text
    {
        en = "Must save this woman. Prepare for battle!"
        es = ""
    }
    // context: fantasy_monster_encounter_8_event.create.m.Screens.push().Options.Text
    {
        en = "It's none of our business."
        es = ""
    }
    // context: fantasy_monster_encounter_8_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_91.png[/img]{After a fierce battle, all kidnappers were killed. This bloodshed in the village made people fearful. The rescued woman is grateful and wants to join %companyname%, saying she has nowhere else to go.}"
        es = ""
    }
    // FILE: scripts\events\events\fantasy_monster_encounter_9_event.nut
    // context: fantasy_monster_encounter_9_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_36.png[/img]{You halted your steps in front of a small but well-tended tomb. Judging by the flowers left by people, it seemed to be the grave of someone quite respected. On the gravestone, the following inscription was written.%SPEECH_ON%A nameless warrior, who sacrificed themselves to save many, rests here.%SPEECH_OFF%You recalled hearing about this tomb before. It was said to be the resting place of a valiant warrior who sacrificed his life fighting against evil to safeguard the lives of others. A sorcerer, who had been his companion, cast a spell on the tomb, ensuring that grave robbers couldn't recklessly disturb it.}"
        es = ""
    }
    // context: fantasy_monster_encounter_9_event.create.m.Screens.push().Options.Text
    {
        en = "Dig into the tomb in search of the item"
        es = ""
    }
    // context: fantasy_monster_encounter_9_event.create.m.Screens.push().Options.Text
    {
        en = "Leave the tomb undisturbed"
        es = ""
    }
    // context: fantasy_monster_encounter_9_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_12.png[/img]{At the end of digging through the tomb, you discovered the artifact once wielded by the warrior. However, as you unearthed it, a unsettling mist enveloped you. Could it be that there is truly a curse lingering within the tomb?}"
        es = ""
    }
    // context: fantasy_monster_encounter_9_event.create.m.Screens.push().Options.Text
    {
        en = "I have a bad feeling..."
        es = ""
    }
    // context: fantasy_monster_encounter_9_event.create.m.Screens.push().start.fallen.KilledBy
    {
        en = "Died suddenly"
        es = ""
    }
    // en = "<actor:str_tag> has died"
    // en base_es
    // en = "<bro:str> suffers <injury:str>"
    // en base_es
    // en = "You lose <item:str>"
    // en base_es
    // context: fantasy_monster_encounter_9_event.create.m.Screens.push().start.List.push().text
    {
        // text = "You lost " + rr + " gold"
        mode = "pattern"
        en = "You lost <rr> gold"
        es = ""
    }
    // FILE: scripts\events\events\scenario\xxcustom_hero_intro_event.nut
    // context: xxcustom_hero_intro_event.create.m.Screens.push().ID
    {
        en = "apage1"
        es = ""
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_62.png[/img]{The world is a dangerous place. Robbers and pillagers lay in ambush by the roads, wild beasts roam the dark forests and orc tribes are restless beyond the boundaries of civilization. There are rumors even of dark magic being at work, the dead rising from their graves and walking again. There is plenty of opportunity to earn good money, whether by taking on contracts you can find in the villages and cities all over the land, or by venturing out on your own to explore and raid. \n\n[color=#56e64c]Choose your avatar character[/color]}"
        es = ""
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.Text
    {
        en = "Adventurer + 1 Skill Book (Recommended)"
        es = ""
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.getResult
    {
        en = "GG"
        es = ""
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.Text
    {
        en = "Adventurer + 3 Skill Book + 1 Limit Break Potion"
        es = ""
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.Text
    {
        en = "12 Adventurer of the same race"
        es = ""
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.getResult
    {
        en = "bpage1"
        es = ""
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.Text
    {
        en = "Royalty + Royal Guard (S)"
        es = ""
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.Text
    {
        en = "[color=#04c949]Previous Page[/color]"
        es = ""
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.getResult
    {
        en = "apage4"
        es = ""
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.Text
    {
        en = "[color=#04c949]Next Page[/color]"
        es = ""
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.getResult
    {
        en = "apage2"
        es = ""
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().start._event.m.Title
    {
        en = "Page 1"
        es = ""
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.Text
    {
        en = "Crimson Knight (S)"
        es = ""
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.Text
    {
        en = "Hight Elf (S)"
        es = ""
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.Text
    {
        en = "Sky Warden (S)"
        es = ""
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.Text
    {
        en = "Demon Slayer (S)"
        es = ""
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.getResult
    {
        en = "apage3"
        es = ""
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().start._event.m.Title
    {
        en = "Page 2"
        es = ""
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.Text
    {
        en = "Holy Knight (S)"
        es = ""
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.Text
    {
        en = "Martial Master (S)"
        es = ""
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.Text
    {
        en = "Hedge Mage (S)"
        es = ""
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.Text
    {
        en = "Warlock (S)"
        es = ""
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().start._event.m.Title
    {
        en = "Page 3"
        es = ""
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.Text
    {
        en = "Test (cheat)"
        es = ""
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().start._event.m.Title
    {
        en = "Page 4"
        es = ""
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_74.png[/img]{Think carefully and act wisely to survive in this wild and dangerous world. Good luck. \n\n[color=#56e64c]The game is over when the avatar character dies.[/color]}"
        es = ""
    }
    // en = "Start"
    // context: xxcustom_hero_intro_event.create.m.Screens.push().start.xxlonexx.setTitle()
    {
        en = "Royal Guard"
        es = "Guardia real"
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().start.xxlonexx.getBackground().m.RawDescription
    {
        en = "As a seasoned and highly-trained Royal Guard, %name% has devoted his life to safeguarding the royal family, carrying out his duties with poise and unwavering loyalty."
        es = ""
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().start.xxlonexx.setTitle()
    {
        en = "Holy Knight"
        es = ""
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().start.xxlonexx.getBackground().m.RawDescription
    {
        en = "True to their sacred oath, %name% the Holy Knight charges forward with a noble purpose, ready to face any foe that threatens to snuff out the justice."
        es = ""
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().start.xxlonexx.setTitle()
    {
        en = "Martial Master"
        es = ""
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().start.xxlonexx.getBackground().m.RawDescription
    {
        en = "Having reached the pinnacle through relentless training, %name% stands as one who has forged body and mind into one, confronting all foes with unshakable resolve to prove their martial path."
        es = ""
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().start.xxlonexx.setTitle()
    {
        en = "Hedge Mage"
        es = ""
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().start.xxlonexx.getBackground().m.RawDescription
    {
        en = "Wandering without a fixed abode, %name% pursues the secrets of magic through endless inquiry, risking all in exchange for knowledge and power."
        es = ""
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().start.xxlonexx.setTitle()
    {
        en = "Warlock"
        es = "Brujo"
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().start.xxlonexx.getBackground().m.RawDescription
    {
        en = "Embracing forbidden forces to surpass mortal limits, %name% communes with beings beyond the veil, a dangerous presence capable of unsettling the very order of the world through sheer will"
        es = ""
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_78.png[/img]{The world is a dangerous place. Robbers and pillagers lay in ambush by the roads, wild beasts roam the dark forests and orc tribes are restless beyond the boundaries of civilization. There are rumors even of dark magic being at work, the dead rising from their graves and walking again. There is plenty of opportunity to earn good money, whether by taking on contracts you can find in the villages and cities all over the land, or by venturing out on your own to explore and raid. \n\n[color=#56e64c]Choose a background for your mercenaries[/color]}"
        es = ""
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.Text
    {
        en = "Beastkin"
        es = ""
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.getResult
    {
        en = "GX"
        es = ""
    }
    // en = "Goblin"
    // en base_es
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.Text
    {
        en = "Lizardman"
        es = "Hombre lagarto"
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.getResult
    {
        en = "bpage6"
        es = ""
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.getResult
    {
        en = "bpage2"
        es = ""
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().start._event.m.Title
    {
        en = "Page 1B"
        es = ""
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.Text
    {
        en = "Orc"
        es = "orco"
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.Text
    {
        en = "Ghoul"
        es = "Necrófago"
    }
    // en = "Vampire"
    // en base_es
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.getResult
    {
        en = "bpage3"
        es = ""
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().start._event.m.Title
    {
        en = "Page 2B"
        es = ""
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.Text
    {
        en = "Druid"
        es = "Druida"
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.Text
    {
        en = "Dark Elf"
        es = ""
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.Text
    {
        en = "Jotun"
        es = ""
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.Text
    {
        en = "Gray Clan"
        es = ""
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.getResult
    {
        en = "bpage4"
        es = ""
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().start._event.m.Title
    {
        en = "Page 3B"
        es = ""
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.Text
    {
        en = "Umbra"
        es = "Umbra"
    }
    // en = "Iron Mask"
    // en base_es
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.Text
    {
        en = "Wulin"
        es = ""
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.Text
    {
        en = "Dwarf"
        es = "Enano"
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.getResult
    {
        en = "bpage5"
        es = ""
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().start._event.m.Title
    {
        en = "Page 4B"
        es = ""
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.Text
    {
        en = "Human Male"
        es = ""
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.Text
    {
        en = "Human Female"
        es = ""
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.Text
    {
        en = "Crimson Elf Female"
        es = ""
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.Text
    {
        en = "Umbra Female"
        es = ""
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().start._event.m.Title
    {
        en = "Page 5B"
        es = ""
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.Text
    {
        en = "Elf Female"
        es = "Elfa"
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.Text
    {
        en = "Back to single avatar selection"
        es = ""
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().start._event.m.Title
    {
        en = "Page 6B"
        es = ""
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_74.png[/img]{Think carefully and act wisely to survive in this wild and dangerous world. Good luck. \n\n[color=#56e64c]The game ends when all 12 starting members die.[/color]}"
        es = ""
    }
    // FILE: scripts\events\events\xxbanditcamp_enter_event.nut
    // context: xxbanditcamp_enter_event.create.m.Title
    {
        en = "At the bandit hideout..."
        es = ""
    }
    // context: xxbanditcamp_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_54.png[/img]A sinister presence can be felt at the bandit hideout. It seems they have joined forces with exotic villains."
        es = ""
    }
    // context: xxbanditcamp_enter_event.create.m.Screens.push().start.List.push().text
    {
        en = "You gain 5000 crowns"
        es = ""
    }
    // context: xxbanditcamp_enter_event.create.m.Screens.push().Options.Text
    {
        en = "Shouldn't have come here..."
        es = ""
    }
    // FILE: scripts\events\events\xxblackdragontown_enter_event.nut
    // context: xxblackdragontown_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_50.png[/img]{A gigantic and violent creature, the Black Dragon is one of the most vicious creatures. He possesses high intelligence and boundless hostility towards humans, and has amassed an army of his own. Allied forces have rallied to thwart his world-destroying ambitions. Your mercenary group can engage in battle for the future of humanity and a promised reward worth more than that.}"
        es = ""
    }
    // context: xxblackdragontown_enter_event.create.m.Screens.push().Options.Text
    {
        en = "Prepare for Battle!"
        es = ""
    }
    // en = "Fall back!"
    // en base_es
    // context: xxblackdragontown_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_04.png[/img]{The evil beast that sought to destroy mankind is slain. The few surviving enemies flee, and a victory feast and rewards are prepared for the heroes. The party eats and drinks plenty of beer and food to wash away the fatigue of battle. After resting, you receive your rewards and set off on the next journey.}"
        es = ""
    }
    // context: xxblackdragontown_enter_event.create.m.Screens.push().start.bro.improveMood()
    {
        en = "Morale has risen."
        es = ""
    }
    // context: xxblackdragontown_enter_event.create.m.Screens.push().start.List.push().text
    {
        en = "You gain 30000 gold"
        es = ""
    }
    // context: xxblackdragontown_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_88.png[/img]{What the hell is this place? Seeing an escape opportunity, you decide to run away from this place.}"
        es = ""
    }
    // FILE: scripts\events\events\xxblackstatuetown_enter_event.nut
    // context: xxblackstatuetown_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_116.png[/img]{The black rock statue is modeled after a legendary figure from the ancient kingdom. The ancient kingdom possessed great technology and civilization, but it was destroyed for some unknown reason, and only this gigantic statue is the last remnant of its glorious past. Legend has it that mysterious treasures are buried here, but dangerous beings guard them. Now you have to choose. Will you take the risk and go on a treasure hunt, or will you just pass by the statue?}"
        es = ""
    }
    // context: xxblackstatuetown_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_116.png[/img]{Enemies standing in your way are no longer here. After finding all the useful items, you leave.}"
        es = ""
    }
    // context: xxblackstatuetown_enter_event.create.m.Screens.push().start.List.push().text
    {
        en = "You gain 10000 gold"
        es = ""
    }
    // FILE: scripts\events\events\xxculttown_enter_event.nut
    // context: xxculttown_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_111.png[/img]{This abandoned village is being taken over by maddened cultists. The cultists kidnap innocent victims here and sacrifice them to their god.}"
        es = ""
    }
    // context: xxculttown_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_111.png[/img]{The bloody battle is over. You and your companions have scoured the area for valuables. After collecting all the valuables, the party decided to leave.}"
        es = ""
    }
    // FILE: scripts\events\events\xxdarkstartown_enter_event.nut
    // context: xxdarkstartown_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_154.png[/img]{A long time ago, there was a great city with a brilliant civilization. It prospered for ages, but one day it was destroyed by a dark star that fell from the sky. This ruined place remained abandoned for a long time, and is now occupied by fanatics who worship the Dark Star.}"
        es = ""
    }
    // context: xxdarkstartown_enter_event.create.m.Screens.push().Options.getResult._event.registerToShowAfterCombat()
    {
        en = "VictoryA"
        es = ""
    }
    // context: xxdarkstartown_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_28.png[/img]The fierce battle is over, but it is too early to celebrate. This place still feels dangerous. A quick search must be finished to gather useful items and leave this place. What will be the focus of the search?\n\n[color=#56e64c]You can only recruit one Epic Hero per game.[/color]"
        es = ""
    }
    // context: xxdarkstartown_enter_event.create.m.Screens.push().Options.Text
    {
        en = "Survivor (Epic Hero Joins)"
        es = ""
    }
    // context: xxdarkstartown_enter_event.create.m.Screens.push().Options.getResult
    {
        en = "VictoryB"
        es = ""
    }
    // context: xxdarkstartown_enter_event.create.m.Screens.push().Options.getResult
    {
        en = "VictoryC"
        es = ""
    }
    // context: xxdarkstartown_enter_event.create.m.Screens.push().Options.Text
    {
        en = "Item"
        es = ""
    }
    // context: xxdarkstartown_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_28.png[/img]A survivor has been found during the search. Having survived this hellish place, they must be a seasoned warrior. Impressed by your heroic deeds, they wish to join your mercenary group."
        es = ""
    }
    // context: xxdarkstartown_enter_event.create.m.Screens.push().Options.Text
    {
        en = "Welcome."
        es = ""
    }
    // context: xxdarkstartown_enter_event.create.m.Screens.push().start.List.push().text
    {
        en = "A new brother joins the party"
        es = ""
    }
    // context: xxdarkstartown_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_154.png[/img]{You obtained useful items. Among them were rare objects you had neither seen nor heard of before. After securing enough loot, you prepare to leave.}"
        es = ""
    }
    // context: xxdarkstartown_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_88.png[/img]What the hell is this place? Seeing an escape opportunity, you decide to run away from this place."
        es = ""
    }
    // FILE: scripts\events\events\xxdragontown_enter_event.nut
    // context: xxdragontown_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_36.png[/img]{Deep scars and burns are visible on the earth. This place where there is no life form and only silence flows, it must be the dragon nest in the stories of the old men. People say the dragons went extinct a long time ago, but the heat is proof that the nest's owner stayed there until recently. Soon there was a sound like thunder from the sky, and a great shadow swallowed the earth. If the old tales of the old men are true, the owner of this nest will attack the invaders mercilessly.}"
        es = ""
    }
    // context: xxdragontown_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_04.png[/img]Useful items have been secured. Some rare objects are among them. After gathering enough loot, preparations for a quick departure are made."
        es = ""
    }
    // context: xxdragontown_enter_event.create.m.Screens.push().Options.Text
    {
        en = "Good."
        es = ""
    }
    // FILE: scripts\events\events\xxghoultown_enter_event.nut
    // context: xxghoultown_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_69.png[/img]{Occupied by venomous beasts and feral monsters, this place reeks of a disgusting stench and oppressive gloom. Drawn by the scent of fresh human flesh, a horde of monsters emerges from the darkness.}"
        es = ""
    }
    // context: xxghoultown_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_131.png[/img]{The fierce battle is over. You and your companions have scoured the area for valuables. After collecting all the valuables, the party decided to leave.}"
        es = ""
    }
    // context: xxghoultown_enter_event.create.m.Screens.push().start.List.push().text
    {
        en = "You gain 10000 crowns"
        es = ""
    }
    // FILE: scripts\events\events\xxinfidungeon_enter_event.nut
    // context: xxinfidungeon_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_132.png[/img]{This evil place is a disaster brought about by the endless desires of the wizards. Hallucinations materialize, and those who set foot here never return. It feels as though sinister beings are lurking.\n\n%SPEECH_START%Damn, only fools would be obsessed with treasure and come here!%SPEECH_OFF%%randombrother% grumbles. You nod and smile bitterly. Many adventurers and villains have come here in search of something valuable, only to meet their end. Now, you are searching the area to confirm the rumors.}"
        es = ""
    }
    // context: xxinfidungeon_enter_event.create.m.Screens.push().Options.Text
    {
        en = "Let's be careful and look around."
        es = ""
    }
    // context: xxinfidungeon_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_132.png[/img]{The fierce battle is over. You and your companions have scoured the area for valuables. After collecting all the valuables, the party decided to leave.}"
        es = ""
    }
    // context: xxinfidungeon_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_88.png[/img]{What the hell is this madness place? Seeing an escape opportunity, you decide to run away from this place.}"
        es = ""
    }
    // FILE: scripts\events\events\xxknighttown_enter_event.nut
    // context: xxknighttown_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_78.png[/img]{This region has fertile land and a merciful monarch, making the people happy. There were many enemies who were aiming for this fertile land, but the lord and the people overcame the ordeal with one heart. Unfortunately, the Order of the Griffin, called the strongest Knights on the continent, invaded this land. The lord and the people have asked you for help to defeat them. Are you ready to make your worst enemy for a little sympathy and valuable material rewards?}"
        es = ""
    }
    // context: xxknighttown_enter_event.create.m.Screens.push().Options.Text
    {
        en = "We will protect your people"
        es = ""
    }
    // context: xxknighttown_enter_event.create.m.Screens.push().Options.getResult
    {
        en = "AA"
        es = ""
    }
    // context: xxknighttown_enter_event.create.m.Screens.push().Options.Text
    {
        en = "Nonsense! We can't take this risk"
        es = ""
    }
    // context: xxknighttown_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_78.png[/img]{The lord and his people are very grateful for your courageous decision. Now is the time to prepare for the great battle. Do you want to go into battle with them? Or would you only go out with your troops?}"
        es = ""
    }
    // context: xxknighttown_enter_event.create.m.Screens.push().Options.Text
    {
        en = "Let's defeat the enemy together"
        es = ""
    }
    // context: xxknighttown_enter_event.create.m.Screens.push().Options.Text
    {
        en = "We have enough troops to defeat them. You and your men focus on defense."
        es = ""
    }
    // context: xxknighttown_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_87.png[/img]{You have triumphed against the greatest army in history. The lord and his people praise you for your deeds. This battle will be remembered forever. But what is more important to a mercenary is a reward worthy of it.}"
        es = ""
    }
    // context: xxknighttown_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_24.png[/img]{You have won the greatest army in history without any help. The lord and his people praise you for your deeds. This battle will be remembered forever. But what is more important to a mercenary is a reward worthy of it.}"
        es = ""
    }
    // context: xxknighttown_enter_event.create.m.Screens.push().Options.Text
    {
        en = "Received more rewards than promised."
        es = ""
    }
    // context: xxknighttown_enter_event.create.m.Screens.push().start.List.push().text
    {
        en = "You gain 15000 gold"
        es = ""
    }
    // FILE: scripts\events\events\xxmagetown_enter_event.nut
    // context: xxmagetown_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_108.png[/img]{A mystical aura wafted around the gigantic wizard tower. As your party approached the tower, in an instant, a blue mist filled the surroundings. As the mist cleared, an old man in a fancy robe appeared with a group of troops. The old man opened his mouth with a solemn voice.%SPEECH_ON%I am the master of the tower and the ruler of this area. No army can set foot on my tower. Mercenaries, leave my tower now!%SPEECH_OFF%Fighting an army of wizard is a risky move, but there will be something very rare in the tower. You have to make a choice.}"
        es = ""
    }
    // context: xxmagetown_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_56.png[/img]The fierce battle has ended. It's time to gather the loot."
        es = ""
    }
    // context: xxmagetown_enter_event.create.m.Screens.push().start.bro.improveMood()
    {
        en = "Morale has risen"
        es = ""
    }
    // FILE: scripts\events\events\xxogretown_enter_event.nut
    // context: xxogretown_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_123.png[/img]{A stench of death and fear fills the air. A gigantic evil alive since the mythic age rules over this place. A being filled with unimaginable malice and hunger will show no mercy to anyone who dares to trespass on its domain.}"
        es = ""
    }
    // FILE: scripts\events\events\xxruinedtown_enter_event.nut
    // context: xxruinedtown_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_71.png[/img]{This town has been destroyed, reduced to ashes. Every single survivor has either fled or been slaughtered. The Guild has placed a massive bounty on this location. As you step deeper into the wreckage, whatever butchered this place is now turning its gaze toward you. It is none other than...}"
        es = ""
    }
    // context: xxruinedtown_enter_event.create.m.Screens.push().start.Options[0].Text
    {
        en = "Bandits!"
        es = ""
    }
    // context: xxruinedtown_enter_event.create.m.Screens.push().start.Options[0].Text
    {
        en = "Undead!"
        es = ""
    }
    // context: xxruinedtown_enter_event.create.m.Screens.push().start.Options[0].Text
    {
        en = "Orcs!"
        es = ""
    }
    // context: xxruinedtown_enter_event.create.m.Screens.push().start.Options[0].Text
    {
        en = "Infected!"
        es = ""
    }
    // context: xxruinedtown_enter_event.create.m.Screens.push().start.Options[0].Text
    {
        en = "Demons!"
        es = ""
    }
    // context: xxruinedtown_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_68.png[/img]{The bloody battle is over. It would be best to collect the useful items and leave this place.}"
        es = ""
    }
    // context: xxruinedtown_enter_event.create.m.Screens.push().Options.Text
    {
        en = "It's done"
        es = ""
    }
    // en = "You gain <item:str>"
    // en base_es
    // context: xxruinedtown_enter_event.create.m.Screens.push().start.List.push().text
    {
        // text = "You gain " + money + " crowns"
        mode = "pattern"
        en = "You gain <money> crowns"
        es = ""
    }
    // context: xxruinedtown_enter_event.create.m.Screens.push().start.List.push().text
    {
        en = "The Guild has placed a bounty on another location."
        es = ""
    }
    // FILE: scripts\events\events\xxswordtown_enter_event.nut
    // context: xxswordtown_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_20.png[/img]{You have reached the Hall of Proving, a swordsmanship academy that has produced many legendary swordmasters. Those who graduate from the Hall of Proving usually follow the path of the sword throughout their lives and prove their worth as warriors. The secret books kept in the battlefield of proof are treasures that any warrior would covet. If you want to enter this place, you can only do so if your outstanding skills are recognized through a confrontation with the sword masters guarding this place.}"
        es = ""
    }
    // context: xxswordtown_enter_event.create.m.Screens.push().Options.getResult.setDisciple._entity.setName()
    {
        en = "Sword Disciple"
        es = ""
    }
    // context: xxswordtown_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_68.png[/img]{Your mercenary group has defeated numerous Sword Masters and earned the right to enter this place. You gather useful items from the secret book and prepare to leave this place.}"
        es = ""
    }
    // context: xxswordtown_enter_event.create.m.Screens.push().Options.Text
    {
        en = "We will use these well."
        es = ""
    }
    // FILE: scripts\events\events\xxthieftown_enter_event.nut
    // context: xxthieftown_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_31.png[/img]{At one time the city was a symbol and hope for the people who rose up against the oppression of the nobility. However, its innocence has disappeared and it is now a fortress for villains.}"
        es = ""
    }
    // context: xxthieftown_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_68.png[/img]{The bloody battle is over. You and your companions have scoured the town for valuables. After collecting all the valuables, your party decided to leave this place.}"
        es = ""
    }
    // context: xxthieftown_enter_event.create.m.Screens.push().Options.Text
    {
        en = "We will use these well. Rest in peace."
        es = ""
    }
    // FILE: scripts\events\events\xxtreetown_enter_event.nut
    // context: xxtreetown_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_44.png[/img]{A huge and majestic old tree that looks like something out of a story stands before you. As you approach the tree, a voice whispers in the wind, warning you.%SPEECH_ON%Stop, human! Don't come any closer!%SPEECH_OFF%A group of warriors is aiming their bows at you. They have beautiful features with long ears and a grace not found in orcs or goblins. They are elves.%SPEECH_ON%Humans are not welcome in this forest. Go back and never set foot here again.%SPEECH_OFF%You must choose. Will you fight them or retreat?}"
        es = ""
    }
    // context: xxtreetown_enter_event.create.m.Screens.push().Options.Text
    {
        en = "Everyone, retreat!"
        es = ""
    }
    // context: xxtreetown_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_10.png[/img]{The forest is stained with blood and nothing stands in your way anymore. You gather useful things from the odd tree and prepare to leave.}"
        es = ""
    }
    // context: xxtreetown_enter_event.create.m.Screens.push().start.List.push().text
    {
        en = "You gain 5000 gold"
        es = ""
    }
    // FILE: scripts\events\events\xxwolftown_enter_event.nut
    // context: xxwolftown_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_118.png[/img]{This huge cave is home to savage beasts. Only fearless fools roam here and become fresh food for the beasts. It is very brave or foolish to step into this place.}"
        es = ""
    }
    // context: xxwolftown_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_56.png[/img]{You take a deep breath and look around you. The beasts that have long been a nuisance to the area will no longer cause problems.}"
        es = ""
    }
    // FILE: scripts\events\events\xxztown_enter_event.nut
    // context: xxztown_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_118.png[/img]Portal magic is a useful but unstable technology. Magic cast without thorough calculation ends up summoning uncontrollable monsters, often creating a dangerous situation like this place. Quite a bit of time has already passed and the portal itself has naturally vanished, but the monsters are still trampling this land. Of course, to mercenaries like you, this crisis is just a lucrative bonanza. You will resolve this situation and obtain a rightful reward from the Adventurer's Guild."
        es = ""
    }
    // context: xxztown_enter_event.create.m.Screens.push().Options.Text
    {
        en = "Enemies! Prepare for battle!"
        es = ""
    }
    // context: xxztown_enter_event.create.m.Screens.push().start.List.push().text
    {
        en = "Now, special legendary locations that provide high difficulty and rare rewards appear on the map."
        es = ""
    }
    // context: xxztown_enter_event.spawnTowns.spawnHelper()
    {
        en = "Ogre4"
        es = ""
    }
    // context: xxztown_enter_event.spawnTowns.spawnHelper()
    {
        en = "Sword5"
        es = ""
    }
    // context: xxztown_enter_event.spawnTowns.spawnHelper()
    {
        en = "Ruined6"
        es = ""
    }
    // context: xxztown_enter_event.spawnTowns.spawnHelper()
    {
        en = "Thief7"
        es = ""
    }
    // context: xxztown_enter_event.spawnTowns.spawnHelper()
    {
        en = "Ghoul8"
        es = ""
    }
    // context: xxztown_enter_event.spawnTowns.spawnHelper()
    {
        en = "Red Dragon9"
        es = ""
    }
    // context: xxztown_enter_event.spawnTowns.spawnHelper()
    {
        en = "Wolf10"
        es = ""
    }
    // context: xxztown_enter_event.spawnTowns.spawnHelper()
    {
        en = "Mage11"
        es = ""
    }
    // context: xxztown_enter_event.spawnTowns.spawnHelper()
    {
        en = "Cult12"
        es = ""
    }
    // context: xxztown_enter_event.spawnTowns.spawnHelper()
    {
        en = "Knight13"
        es = ""
    }
    // context: xxztown_enter_event.spawnTowns.spawnHelper()
    {
        en = "Infinite14"
        es = ""
    }
    // context: xxztown_enter_event.spawnTowns.spawnHelper()
    {
        en = "Black Dragon15"
        es = ""
    }
    // context: xxztown_enter_event.spawnTowns.spawnHelper()
    {
        en = "Black Rock16"
        es = ""
    }
    // context: xxztown_enter_event.spawnTowns.spawnHelper()
    {
        en = "Dark Star17"
        es = ""
    }
    // FILE: scripts\events\events\xxzzarena_event.nut
    // context: xxzzarena_event.addStatusList._screen.List.push().text
    {
        // text = "You have [color=#e6b71e]" + this.World.Assets.getMoney() + "[/color] crowns"
        mode = "pattern"
        en = "You have [color=#e6b71e]<this.World.Assets.getMoney()>[/color] crowns"
        es = ""
    }
    // context: xxzzarena_event.addStatusList._screen.List.push().text
    {
        // text = "You have [color=#bea8ff]" + _event.m.ChaosPoint + "[/color] chaos crystals"
        mode = "pattern"
        en = "You have [color=#bea8ff]<_event.m.ChaosPoint>[/color] chaos crystals"
        es = ""
    }
    // context: xxzzarena_event.addStatusList._screen.List.push().text
    {
        // text = "You have [color=#a6e7ff]" + _event.m.DivinePoint + "[/color] divine crystals"
        mode = "pattern"
        en = "You have [color=#a6e7ff]<_event.m.DivinePoint>[/color] divine crystals"
        es = ""
    }
    // context: xxzzarena_event.addStatusList._screen.List.push().text
    {
        // text = "You have [color=#abf2a7]" + _event.m.TimePoint + "[/color] daily action point"
        mode = "pattern"
        en = "You have [color=#abf2a7]<_event.m.TimePoint>[/color] daily action point"
        es = ""
    }
    // context: xxzzarena_event.create.m.Title
    {
        en = "In the guild"
        es = ""
    }
    // context: xxzzarena_event.create.m.Screens.push().ID
    {
        en = "Start1"
        es = ""
    }
    // context: xxzzarena_event.create.m.Screens.push().Text
    {
        en = "[color=#56e64c]Adventure Portal[/color]: Engage in battles of hard difficulty to earn special rewards.\n([color=#d11313]Requirements[/color]: 500 Crowns)\n\n[color=#56e64c]Chaos Portal[/color]: Engage in battles of extreme difficulty to earn Chaos Crystals.\n([color=#d11313]Requirements[/color]: Chaos Potion, or 3000 Crowns)\n\n[color=#56e64c]Chaos Shop[/color]: Use Chaos Crystals to get special items.\n\n[color=#56e64c]Hard Labor[/color]: Struggle to earn your crowns.\n([color=#d11313]Requirements[/color]: 60 daily action point)"
        es = ""
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.Text
    {
        en = "Adventure Portal"
        es = ""
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.getResult
    {
        en = "Battle1"
        es = ""
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.getResult
    {
        en = "Getout"
        es = ""
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.Text
    {
        en = "Chaos Portal"
        es = ""
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.getResult
    {
        en = "Start1B"
        es = ""
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.Text
    {
        en = "Chaos Shop"
        es = ""
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.Text
    {
        en = "Hard Labor"
        es = ""
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.Text
    {
        en = "Next Page"
        es = ""
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.getResult
    {
        en = "Start2"
        es = ""
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.Text
    {
        en = "Exit"
        es = ""
    }
    // context: xxzzarena_event.create.m.Screens.push().Text
    {
        en = "[color=#56e64c]Betting on the Fighter[/color]: You are betting crowns on one of two fighters. The higher the payout, the lower the chance of winning.\n([color=#d11313]Requirements[/color]: 100 Crowns + 40 daily action point)\n\n[color=#56e64c]Divine Shop[/color]: Purchase Divine Crystals, or use them to buy special items."
        es = ""
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.Text
    {
        en = "Betting on the Fighter"
        es = ""
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.Text
    {
        en = "Divine Shop"
        es = ""
    }
    // context: xxzzarena_event.create.m.Screens.push().Text
    {
        en = "How would you like to pay the admission fee?"
        es = ""
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.Text
    {
        en = "Chaos Potion"
        es = ""
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.getResult
    {
        en = "Battle2"
        es = ""
    }
    // context: xxzzarena_event.create.m.Screens.push().start.Options.push().Text
    {
        // Text =  rr + " Crowns",
        mode = "pattern"
        en = "<rr> Crowns"
        es = ""
    }
    // context: xxzzarena_event.create.m.Screens.push().Text
    {
        en = "You can use Chaos Crystals to purchase special items."
        es = ""
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.Text
    {
        en = "1000 Crowns (30)"
        es = ""
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.Text
    {
        en = "Enhancement Scroll (100)"
        es = ""
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.Text
    {
        en = "Rare Consumables (150)"
        es = ""
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.Text
    {
        en = "Named Item (100)"
        es = ""
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.Text
    {
        en = "Promising Mercenary (350)"
        es = ""
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.getResult
    {
        en = "NewbroA"
        es = ""
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.Text
    {
        en = "An audience with the Grand Finale (999)"
        es = ""
    }
    // context: xxzzarena_event.create.m.Screens.push().Text
    {
        en = "Purchasing Divine Crystals costs 5000 Crowns. The drop rates are as follows:\n\n50% chance to get 1–100\n50% chance to get 1\n\nAlso you can use Divine Crystals to purchase special items."
        es = ""
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.Text
    {
        en = "Buy Divine Crystal"
        es = ""
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.Text
    {
        en = "Buy Special Item"
        es = ""
    }
    // context: xxzzarena_event.create.m.Screens.push().Text
    {
        en = "You can use Divine Crystals to purchase special items."
        es = ""
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.Text
    {
        en = "Mystery Box (20)"
        es = ""
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.Text
    {
        en = "Epic Skill BooK (600)"
        es = ""
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.Text
    {
        en = "Panacea Waterskin (350)"
        es = ""
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.Text
    {
        en = "Limit Break Potion (1000)"
        es = ""
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.Text
    {
        en = "Mysterious Jug (1500)"
        es = ""
    }
    // context: xxzzarena_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_112.png[/img]{You select a sealed box containing an item and pay the price.%SPEECH_ON%Well, here it is.%SPEECH_OFF%}"
        es = ""
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.Text
    {
        en = "Thanks"
        es = ""
    }
    // context: xxzzarena_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_74.png[/img]{The Adventurers' Guild is bustling with those seeking new challenges. By paying a commission fee, they can open a path to dangerous conflict zones through portal magic. There, adventurers will face powerful enemies. Triumph in battle and claim special rewards.}"
        es = ""
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.Text
    {
        en = "It's time to work."
        es = ""
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.Text
    {
        en = "Not ready yet."
        es = ""
    }
    // context: xxzzarena_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_22.png[/img]{With the battle drawing to a close, a few enemies beg for mercy. %randombrother% looks to you for what to do next. | The battle is over, but some surviving enemies await your mercy.}"
        es = ""
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.Text
    {
        en = "Kill them all."
        es = ""
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.Text
    {
        en = "Chase them away."
        es = ""
    }
    // context: xxzzarena_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_62.png[/img]{After the battle ended, %companyname% collected the rewards and returned to the village.}"
        es = ""
    }
    // context: xxzzarena_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_88.png[/img]{%companyname% was defeated in the battle, and the surviving members barely fled.}"
        es = ""
    }
    // context: xxzzarena_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_89.png[/img]{The Chaos Portal leads to conflict zones inhabited by even more dangerous and hostile entities. In this place, phenomena occur that defy the laws and logic of our world, making every moment a perilous one. However, victory in battle here will reward you with rare and highly valuable treasures.}"
        es = ""
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.getResult._event.registerToShowAfterCombat()
    {
        en = "Victory2"
        es = ""
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.getResult._event.registerToShowAfterCombat()
    {
        en = "Defeat2"
        es = ""
    }
    // context: xxzzarena_event.create.m.Screens.push().start._event.m.Title
    {
        // _event.m.Title = "Chaos Portal : Level " + (aaaxx + 0) + "";
        mode = "pattern"
        en = "Chaos Portal : Level <aaaxx + 0 + >"
        es = ""
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.Text
    {
        en = "Decrease difficulty"
        es = ""
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.Text
    {
        en = "Maintain difficulty"
        es = ""
    }
    // context: xxzzarena_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_132.png[/img]{A fierce struggle has ended in victory. Secure the loot and prepare to leave this area.\n\n[color=#56e64c]Choose the difficulty for the next battle in the Chaos Portal[/color]}"
        es = ""
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.Text
    {
        en = "Increase difficulty + Green vial"
        es = ""
    }
    // context: xxzzarena_event.create.m.Screens.push().start.List.push().text
    {
        // text = "You gain " + rr + " Chaos Crystals (currently " + _event.m.ChaosPoint + ")."
        mode = "pattern"
        en = "You gain <rr> Chaos Crystals (currently <_event.m.ChaosPoint>)."
        es = ""
    }
    // context: xxzzarena_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_133.png[/img]{A mercenary with a special talent hopes to join your mercenary group.}"
        es = ""
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.Text
    {
        en = "Invite (Slot required)"
        es = ""
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.Text
    {
        en = "Decline (Gain 5000 Crwons)"
        es = ""
    }
    // context: xxzzarena_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_50.png[/img]{Every story must come to an end. And now, it is time to place the final period. All the battles fought, the sacrifices made, and the moments of choice you've faced have led to this single moment. Only those who are truly prepared have the right to face this grand finale. Now, the most majestic, legendary, and greatest finale is about to unfold. Are you ready? Now, everything moves toward its end.\n\n[color=#999999]This battle cannot be retreated from once it begins.[/color]}"
        es = ""
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.Text
    {
        en = "For the most glorious battle!"
        es = ""
    }
    // context: xxzzarena_event.create.m.Screens.push().start._event.m.Title
    {
        en = "An audience with the Grand Finale"
        es = ""
    }
    // context: xxzzarena_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_28.png[/img]{You did it. You overcame the greatest trials and have finally arrived at this moment. Battling through the storm of fate and navigating the flames of hardship, you have now reached the pinnacle. Now, it is time to face what lies beyond.}"
        es = ""
    }
    // en = "The %companyname% needs their commander!"
    // en base_es
    // en = "It's time to retire from mercenary life. (End Campaign)"
    // en base_es
    // context: xxzzarena_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_72.png[/img]{The town was large and prosperous, but there was always a lack of hands for dirty, hard work. Members of %companyname% helped out at a nearby {farm | pig farm | stable | cowshed | brothel | guild }. Someone grumbled irritably.%SPEECH_ON%{I didn't become a mercenary to do this damn thing... | I want to stop doing this fucking shit and do some mercenary work! | Damn, give me some real work instead of this! | This is no work for a mercenary!}%SPEECH_OFF%}"
        es = ""
    }
    // en = "That's enough."
    // en base_es
    // context: xxzzarena_event.create.m.Screens.push().start.List.push().text
    {
        // text = "Earned [color=#56e64c]" + gmoney + "[/color]crowns"
        mode = "pattern"
        en = "Earned [color=#56e64c]<gmoney>[/color]crowns"
        es = ""
    }
    // context: xxzzarena_event.create.m.Screens.push().start.bro.worsenMood()
    {
        en = "was disappointed"
        es = ""
    }
    // en = "<bro:str> is exhausted"
    // en base_es
    // context: xxzzarena_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_62.png[/img]{Who would you like to bet on?}"
        es = ""
    }
    // context: xxzzarena_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_62.png[/img]{Victory! You won 100 Crowns.}"
        es = ""
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.Text
    {
        en = "Yes!"
        es = ""
    }
    // context: xxzzarena_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_62.png[/img]{Defeat... You lost 100 Crowns.}"
        es = ""
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.Text
    {
        en = "No..."
        es = ""
    }
    // context: xxzzarena_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_70.png[/img]{Request denied. Please review the requirements.}"
        es = ""
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.Text
    {
        en = "{Feel like shit | What? | Damn! | What a joke}"
        es = ""
    }
    // FILE: scripts\events\events\xxzzchangepotion_event.nut
    // context: xxzzchangepotion_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_63.png[/img]{Choose your new look}"
        es = ""
    }
    // context: xxzzchangepotion_event.create.m.Screens.push().Options.getResult
    {
        en = "apage6"
        es = ""
    }
    // context: xxzzchangepotion_event.create.m.Screens.push().Options.getResult
    {
        en = "apage5"
        es = ""
    }
    // context: xxzzchangepotion_event.create.m.Screens.push().start._event.m.Title
    {
        en = "Page 5"
        es = ""
    }
    // en = "Random"
    // en base_es
    // context: xxzzchangepotion_event.create.m.Screens.push().start._event.m.Title
    {
        en = "Page 6"
        es = ""
    }
    // context: xxzzchangepotion_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_74.png[/img]{Your look has changed.}"
        es = ""
    }
    // en = "Good"
    // en base_es
    // FILE: scripts\events\events\xxzzchaospotion_event.nut
    // context: xxzzchaospotion_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_82.png[/img]{Select the stats %hedgeknight1% will gain.}"
        es = ""
    }
    // context: xxzzchaospotion_event.create.m.Screens.push().Options.Text
    {
        en = "%lsk1name%"
        es = ""
    }
    // context: xxzzchaospotion_event.create.m.Screens.push().Options.Text
    {
        en = "%lsk2name%"
        es = ""
    }
    // context: xxzzchaospotion_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_74.png[/img]{The potion effect appears on %hedgeknight1%}"
        es = ""
    }
    // context: xxzzchaospotion_event.create.m.Screens.push().start.sk_type
    {
        en = "+1 Hitpoints"
        es = ""
    }
    // context: xxzzchaospotion_event.create.m.Screens.push().start.sk_type
    {
        en = "+1 Stamina (Fatigue)"
        es = ""
    }
    // context: xxzzchaospotion_event.create.m.Screens.push().start.sk_type
    {
        en = "+1 Bravery"
        es = ""
    }
    // context: xxzzchaospotion_event.create.m.Screens.push().start.sk_type
    {
        en = "+1 Initiative"
        es = ""
    }
    // context: xxzzchaospotion_event.create.m.Screens.push().start.sk_type
    {
        en = "+1 Melee Skill"
        es = ""
    }
    // context: xxzzchaospotion_event.create.m.Screens.push().start.sk_type
    {
        en = "+1 Ranged Skill"
        es = ""
    }
    // context: xxzzchaospotion_event.create.m.Screens.push().start.sk_type
    {
        en = "+1 Melee Defense"
        es = ""
    }
    // context: xxzzchaospotion_event.create.m.Screens.push().start.sk_type
    {
        en = "+1 Ranged Defense"
        es = ""
    }
    // context: xxzzchaospotion_event.create.m.Screens.push().start.sk_type
    {
        en = "+1% Melee Damage"
        es = ""
    }
    // context: xxzzchaospotion_event.create.m.Screens.push().start.sk_type
    {
        en = "+1% Ranged Damage"
        es = ""
    }
    // context: xxzzchaospotion_event.create.m.Screens.push().start.sk_type
    {
        en = "+1% Damage (51% chance to gain)"
        es = ""
    }
    // context: xxzzchaospotion_event.create.m.Screens.push().start.sk_type
    {
        en = "+1% Armor Damage"
        es = ""
    }
    // context: xxzzchaospotion_event.create.m.Screens.push().start.sk_type
    {
        en = "+1% Armor Ignoring Damage (51% chance to gain)"
        es = ""
    }
    // context: xxzzchaospotion_event.create.m.Screens.push().start.sk_type
    {
        en = "+2% Damage on a hit to the head"
        es = ""
    }
    // context: xxzzchaospotion_event.create.m.Screens.push().start.sk_type
    {
        en = "+1% Chance to hit the head  (51% chance to gain)"
        es = ""
    }
    // context: xxzzchaospotion_event.create.m.Screens.push().start.sk_type
    {
        en = "+2% Experience Gain"
        es = ""
    }
    // context: xxzzchaospotion_event.create.m.Screens.push().start.gtxt
    {
        en = "Failed!"
        es = ""
    }
    // context: xxzzchaospotion_event.onPrepareVariables.rr._vars.push()
    {
        en = "lsk1name"
        es = ""
    }
    // context: xxzzchaospotion_event.onPrepareVariables.rr._vars.push()
    {
        en = "lsk2name"
        es = ""
    }
    // FILE: scripts\events\events\xxzzskillbook2_event.nut
    // context: xxzzskillbook2_event.create.screen.ID
    {
        // ID = "apage" + currentPage,
        mode = "pattern"
        en = "apage<currentPage>"
        es = ""
    }
    // context: xxzzskillbook2_event.create.screen.Text
    {
        en = "Select the skill you want."
        es = ""
    }
    // context: xxzzskillbook2_event.create.screen.start._event.m.Title
    {
        // _event.m.Title = "Page " + currentPage + " / " + totalPages;
        mode = "pattern"
        en = "Page <currentPage> / <totalPages>"
        es = ""
    }
    // context: xxzzskillbook2_event.create.screen.Options.push().Text
    {
        en = "[color=#5ca3ed]View Skill Description[/color]"
        es = ""
    }
    // context: xxzzskillbook2_event.create.screen.Options.push().getResult
    {
        en = "viewskill"
        es = ""
    }
    // context: xxzzskillbook2_event.create.screen.Options.push().Text
    {
        en = "[color=#f55951]Random Skill[/color]"
        es = ""
    }
    // context: xxzzskillbook2_event.create.screen.Options.push().Text
    {
        en = "[color=#3fcc69]Previous Page[/color]"
        es = ""
    }
    // context: xxzzskillbook2_event.create.screen.Options.push().getResult
    {
        // function getResult(_event) { return "apage" + prevPage; }
        mode = "pattern"
        en = "apage<prevPage>"
        es = ""
    }
    // context: xxzzskillbook2_event.create.screen.Options.push().Text
    {
        en = "[color=#3fcc69]Next Page[/color]"
        es = ""
    }
    // context: xxzzskillbook2_event.create.screen.Options.push().getResult
    {
        // function getResult(_event) { return "apage" + nextPage; }
        mode = "pattern"
        en = "apage<nextPage>"
        es = ""
    }
    // context: xxzzskillbook2_event.create.m.Screens.push().Options.Text
    {
        en = "Back"
        es = ""
    }
    // context: xxzzskillbook2_event.create.m.Screens.push().start.item.m.Name
    {
        // item.m.Name = "[color=#e61c1c]Skill Scroll:[/color]\n" + skName;
        mode = "pattern"
        en = "[color=#e61c1c]Skill Scroll:[/color]\n<skName>"
        es = ""
    }
    // FILE: scripts\events\events\xxzzskillbook_event.nut
    // context: xxzzskillbook_event.create.m.Screens.push().start.item.m.Name
    {
        // item.m.Name = "[color=#fdc33e]Skill Scroll:[/color]\n" + skName;
        mode = "pattern"
        en = "[color=#fdc33e]Skill Scroll:[/color]\n<skName>"
        es = ""
    }
    // FILE: scripts\events\events\xxzzskillbookz_event.nut
    // context: xxzzskillbookz_event.create.m.Screens.push().start.actor.getSkills().hasSkill()
    {
        // if (actor.getSkills().hasSkill("actives." + sk_type))
        mode = "pattern"
        en = "actives.<sk_type>"
        es = ""
    }
    // context: xxzzskillbookz_event.create.m.Screens.push().start.Text
    {
        // this.Text = "[color=#f55951]" + ownerName + "[/color] already has [color=#3fcc69]" + skName + "[/color] skill.\n\nWould you like to replace it with [color=#3fcc69]" + sk_path.getName() + "[/color]? If you decline, no skill will be learned, and the scroll will be wasted.";
        mode = "pattern"
        en = "[color=#f55951]<ownerName>[/color] already has [color=#3fcc69]<skName>[/color] skill.\n\nWould you like to replace it with [color=#3fcc69]<sk_path.getName()>[/color]? If you decline, no skill will be learned, and the scroll will be wasted."
        es = ""
    }
    // context: xxzzskillbookz_event.create.m.Screens.push().start.Options.push().Text
    {
        en = "Learn"
        es = ""
    }
    // en = "Cancel"
    // en base_es
    // context: xxzzskillbookz_event.create.m.Screens.push().start.Text
    {
        // this.Text = "%hedgeknight1% learned a new skill.\n\n[color=#3fcc69]" + sk_path.getName() + "[/color]";
        mode = "pattern"
        en = "%hedgeknight1% learned a new skill.\n\n[color=#3fcc69]<sk_path.getName()>[/color]"
        es = ""
    }
    // FILE: scripts\events\events\xxzzuscroll_event.nut
    // context: xxzzuscroll_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_137.png[/img]Select equipment to enhance"
        es = ""
    }
    // context: xxzzuscroll_event.create.m.Screens.push().Options.Text
    {
        en = "Weapon"
        es = "Arma"
    }
    // en = "Armor"
    // en base_es
    // en = "Helmet"
    // en base_es
    // FILE: scripts\factions\fantasy_faction.nut
    // context: fantasy_faction.onUpdateRoster.character.setTitle()
    {
        en = "the Great Adventurer"
        es = ""
    }
    // FILE: scripts\items\accessory\xx_potion_nice.nut
    // context: xx_potion_nice.create.m.Name
    {
        en = "Phoenix Potion"
        es = "Poción de fénix"
    }
    // context: xx_potion_nice.create.m.Description
    {
        en = "Fully restores health and the durability of currently equipped items for yourself or an ally during combat."
        es = ""
    }
    // FILE: scripts\items\accessory\xxbloodring.nut
    // context: xxbloodring.create.m.Name
    {
        en = "Blood Ring"
        es = "Anillo de sangre"
    }
    // context: xxbloodring.create.m.Description
    {
        en = "Imbued with the power of the Necrosavant, this ring makes the wearer thirst for blood."
        es = ""
    }
    // context: xxbloodring.create.m.Sprite
    {
        en = "xxsilvertrophy"
        es = ""
    }
    // en = "image"
    // context: xxbloodring.getTooltip.result.push().text
    {
        en = "When attacking a bleeding target: +15% Damage, +5 Melee Skill, +5 Ranged Skill, 30% Lifesteal on Hit"
        es = ""
    }
    // FILE: scripts\items\accessory\xxdefring.nut
    // context: xxdefring.create.m.Name
    {
        en = "Ring of Protection"
        es = "Anillo de protección"
    }
    // context: xxdefring.create.m.Description
    {
        en = "A ring with magical protection. Detects hostile behavior and alerts the wearer to avoid it."
        es = ""
    }
    // context: xxdefring.getTooltip.result.push().text
    {
        en = "The total durability of armor and helmet is 350 or less: +9 Melee defense during battle, 15% Reduced damage taken to armor"
        es = ""
    }
    // context: xxdefring.getTooltip.result.push().text
    {
        en = "The total durability of armor and helmet exceeds 350: +9 Melee defense during battle"
        es = ""
    }
    // context: xxdefring.getTooltip.result.push().text
    {
        // text = "[color=" + this.Const.UI.Color.NegativeValue + "]WARNING:[/color] If you have learned Nimble perk or Battle forged perk, this will not work."
        mode = "pattern"
        en = "[color=<this.Const.UI.Color.NegativeValue>]WARNING:[/color] If you have learned Nimble perk or Battle forged perk, this will not work."
        es = ""
    }
    // FILE: scripts\items\accessory\xxgoldtrophy.nut
    // context: xxgoldtrophy.create.m.Name
    {
        en = "Conqueror's Sash"
        es = "Faja del conquistador"
    }
    // context: xxgoldtrophy.create.m.Description
    {
        en = "A sash worn by the great one."
        es = ""
    }
    // context: xxgoldtrophy.create.m.Sprite
    {
        en = "xxgoldtrophy"
        es = ""
    }
    // en = "<v:val_tag> Experience Gain"
    // en base_es
    // context: xxgoldtrophy.getTooltip.result.push().text
    {
        // text = "[color=" + this.Const.UI.Color.PositiveValue + "]+7[/color] All Stats"
        mode = "pattern"
        en = "[color=<this.Const.UI.Color.PositiveValue>]+7[/color] All Stats"
        es = ""
    }
    // FILE: scripts\items\accessory\xxsilvertrophy.nut
    // context: xxsilvertrophy.create.m.Name
    {
        en = "Guardian Necklace"
        es = "Collar del guardián"
    }
    // context: xxsilvertrophy.create.m.Description
    {
        en = "Said to be worn by guardians of ancient times, this necklace symbolizes a strong will to protect their people."
        es = ""
    }
    // context: xxsilvertrophy.getTooltip.result.push().text
    {
        en = "My attacks do not damage allies. When ranged attacking, obstacles are ignored if there are allies around the target. (some skills do not apply)"
        es = ""
    }
    // FILE: scripts\items\ammo\legendary\xxuquiver.nut
    // context: xxuquiver.create.m.Name
    {
        en = "Nightshade Quiver"
        es = "Carcaj de belladona"
    }
    // context: xxuquiver.create.m.Description
    {
        en = "This mysterious projectile quiver is imbued with elven magic. It acts as arrows, bolts, and gunpowder depending on the ranged weapon."
        es = ""
    }
    // context: xxuquiver.getTooltip.result.push().text
    {
        // text = "Contains [color=" + this.Const.UI.Color.PositiveValue + "]" + this.m.Ammo + "[/color] projectiles"
        mode = "pattern"
        en = "Contains [color=<this.Const.UI.Color.PositiveValue>]<this.m.Ammo>[/color] projectiles"
        es = ""
    }
    // en = "<open:tag>Is empty and useless<close:tag>"
    // en base_es
    // en = "<v:val_tag> Ranged Skill"
    // en base_es
    // context: xxuquiver.getTooltip.result.push().text
    {
        en = "Inflicts 10 Pain Damage when these projectiles are used on Undead. (Inflicts damage that ignores armor but does not kill)"
        es = ""
    }
    // FILE: scripts\items\armor\xxdress.nut
    // context: xxdress.create.m.Name
    {
        en = "Dress"
        es = "Vestido"
    }
    // context: xxdress.create.m.Description
    {
        en = "Women's clothing. Fashionable but offering little in protection."
        es = ""
    }
    // FILE: scripts\items\armor\xxmonkrobe.nut
    // context: xxmonkrobe.create.m.Name
    {
        en = "Kasaya"
        es = "Kasaya"
    }
    // context: xxmonkrobe.create.m.Description
    {
        en = "Clothing worn by Eastern Meditators"
        es = ""
    }
    // FILE: scripts\items\armor\xxsamuraiarmor.nut
    // context: xxsamuraiarmor.create.m.Name
    {
        en = "Samurai Armor"
        es = "Armadura de samurái"
    }
    // context: xxsamuraiarmor.create.m.Description
    {
        en = "heavy armor that protects the body"
        es = ""
    }
    // FILE: scripts\items\armor\xxsc_armor_out.nut
    // context: xxsc_armor_out.create.m.NameList
    {
        en = "Paragon"
        es = ""
    }
    // context: xxsc_armor_out.create.m.NameList
    {
        en = "Ancestor"
        es = ""
    }
    // en = "Immortal"
    // en base_es
    // context: xxsc_armor_out.create.m.NameList
    {
        en = "Giant"
        es = "Gigantesco"
    }
    // context: xxsc_armor_out.create.m.NameList
    {
        en = "Yeti"
        es = ""
    }
    // context: xxsc_armor_out.create.m.NameList
    {
        en = "Buddy"
        es = ""
    }
    // en = "Bastion"
    // en base_es
    // en = "Defender"
    // en base_es
    // en = "Keeper"
    // en base_es
    // en = "Conqueror"
    // en base_es
    // context: xxsc_armor_out.create.m.NameList
    {
        en = "Dominator"
        es = ""
    }
    // en = "Warden"
    // en base_es
    // en = "Guardian"
    // en base_es
    // en = "Protector"
    // en base_es
    // context: xxsc_armor_out.create.m.NameList
    {
        en = "Overseer"
        es = ""
    }
    // context: xxsc_armor_out.create.m.NameList
    {
        en = "Overlord"
        es = ""
    }
    // context: xxsc_armor_out.create.m.NameList
    {
        en = "Sage"
        es = ""
    }
    // context: xxsc_armor_out.create.m.NameList
    {
        en = "Tyrant"
        es = ""
    }
    // context: xxsc_armor_out.create.m.NameList
    {
        en = "Elder"
        es = ""
    }
    // en = "Invincible"
    // en base_es
    // context: xxsc_armor_out.create.m.NameList
    {
        en = "Unbeatable"
        es = ""
    }
    // context: xxsc_armor_out.create.m.NameList
    {
        en = "Preserver"
        es = "Preservador"
    }
    // context: xxsc_armor_out.create.m.NameList
    {
        en = "Saver"
        es = ""
    }
    // context: xxsc_armor_out.create.m.Description
    {
        en = "The outward appearance of this item is but a magically woven illusion. its true value is decided only by the whims of fate."
        es = ""
    }
    // FILE: scripts\items\armor\xxsteelarmor.nut
    // context: xxsteelarmor.create.m.Description
    {
        en = "It is a masterpiece forged from the finest steel by the most outstanding craftsmen."
        es = ""
    }
    // context: xxsteelarmor.create.m.NameList
    {
        en = "Grand Amor"
        es = ""
    }
    // context: xxsteelarmor.create.m.NameList
    {
        en = "Grand Plate Amor"
        es = ""
    }
    // context: xxsteelarmor.create.m.NameList
    {
        en = "Grand Steel Amor"
        es = ""
    }
    // FILE: scripts\items\armor\xxtransmog_armor_out.nut
    // context: xxtransmog_armor_out.create.m.Name
    {
        en = "Trasmog Armor"
        es = "Armadura de transfiguración"
    }
    // context: xxtransmog_armor_out.create.m.Description
    {
        en = "Shape change has been applied."
        es = ""
    }
    // FILE: scripts\items\armor\xxtransmog_armor_out_davkul.nut
    // en = "Aspect of Davkul"
    // en base_es
    // en = "A grisly aspect of Davkul, an ancient power not from this world, and the last remnants of %sacrifice% from whose body it has been fashioned. It shall never break, but instead keep regrowing its scarred skin on the spot."
    // en base_es
    // en = "Regenerates itself by <v:int_tag> points of durability each turn."
    // en base_es
    // FILE: scripts\items\armor\xxtransmog_armor_out_emperors.nut
    // en = "The Emperor's Armor"
    // en base_es
    // en = "A shining armor once worn by the emperor of an age long past, made from the most wondrous of materials, imbued with mystical energies. Light reflects easily off the polished armor, turning the wearer into a shimmering figure of light during the day."
    // en base_es
    // en = "Reflects <v:val_tag> of damage taken in melee back to the attacker"
    // en base_es
    // FILE: scripts\items\armor\xxtransmog_armor_out_ijirok.nut
    // en = "Armor of the Ijirok"
    // en base_es
    // en = "Once a barbarian armor broken in battle, this piece has been bathed in the blood of the legendary Ijirok. Powers beyond your understanding mended it whole again, and will likewise mend any wounds of the wearer as well."
    // en base_es
    // context: xxtransmog_armor_out_ijirok.getTooltip.result.push().text
    {
        // text = "Heals [color=" + this.Const.UI.Color.PositiveValue + "]10[/color] hitpoints of the wearer each turn"
        mode = "pattern"
        en = "Heals [color=<this.Const.UI.Color.PositiveValue>]10[/color] hitpoints of the wearer each turn"
        es = ""
    }
    // en = "<actor:str_tag> heals for <hp:int> points"
    // en base_es
    // FILE: scripts\items\armor\xxtransmog_armor_out_lindwurm.nut
    // en = "Lindwurm Scales"
    // en base_es
    // en = "The sturdy scales of a fierce Lindwurm sewn together ontop a heavy chainmail. Not only is it a trophy to a great hunter, but it also deflects the fiercest of blows, and the shimmering scales remain untouched by any corroding Lindwurm blood."
    // en base_es
    // en = "Unaffected by acidic Lindwurm blood"
    // en base_es
    // FILE: scripts\items\armor\xxwokoulightarmor.nut
    // context: xxwokoulightarmor.create.m.Name
    {
        en = "Wokou Light Armor"
        es = "Armadura ligera wokou"
    }
    // context: xxwokoulightarmor.create.m.Description
    {
        en = "Light armor that protects the body"
        es = ""
    }
    // FILE: scripts\items\armor_upgrades\xxcape_upgrade.nut
    // context: xxcape_upgrade.create.m.Name
    {
        en = "Warrior Cape"
        es = "Capa de guerrero"
    }
    // context: xxcape_upgrade.create.m.Description
    {
        en = "A fine decorative cape worn over armor. Adds a sense of pride, flair, and some additional protection."
        es = ""
    }
    // context: xxcape_upgrade.create.m.ArmorDescription
    {
        en = "A cape has been attached to this armor for additional protection."
        es = ""
    }
    // en = "<v:int_tag> Durability"
    // en base_es
    // FILE: scripts\items\helmets\named\xxdragonhat.nut
    // context: xxdragonhat.create.m.Name
    {
        en = "the Red Dragon Helmet"
        es = ""
    }
    // context: xxdragonhat.create.m.Description
    {
        en = "A helmet decorated with a model of a red dragon."
        es = ""
    }
    // FILE: scripts\items\helmets\named\xxinvisiblehat.nut
    // context: xxinvisiblehat.create.m.Name
    {
        en = "the Invisible Hood"
        es = ""
    }
    // context: xxinvisiblehat.create.m.Description
    {
        en = "It is a transparent material hood made by ancient magic."
        es = ""
    }
    // FILE: scripts\items\helmets\xxhat_hairband.nut
    // context: xxhat_hairband.create.m.Name
    {
        en = "Headband"
        es = "Diadema"
    }
    // en = "A thick piece of cloth wrapped around the head."
    // en base_es
    // FILE: scripts\items\helmets\xxhat_hunshat.nut
    // context: xxhat_hunshat.create.m.Name
    {
        en = "Eatern Nomad Hat"
        es = "Sombrero de nómada oriental"
    }
    // context: xxhat_hunshat.create.m.Description
    {
        en = "Light equipment to protect the head."
        es = ""
    }
    // FILE: scripts\items\helmets\xxhat_hunshelm.nut
    // context: xxhat_hunshelm.create.m.Name
    {
        en = "Eastern Helm"
        es = "Yelmo oriental"
    }
    // context: xxhat_hunshelm.create.m.Description
    {
        en = "Equipment to protect the head."
        es = ""
    }
    // FILE: scripts\items\helmets\xxhat_hwaranghat.nut
    // context: xxhat_hwaranghat.create.m.Name
    {
        en = "Hwarang Helmet"
        es = "Yelmo hwarangobjeto"
    }
    // context: xxhat_hwaranghat.create.m.Description
    {
        en = "Ornate helmet with feathers on both sides."
        es = ""
    }
    // FILE: scripts\items\helmets\xxhat_kasa.nut
    // context: xxhat_kasa.create.m.Name
    {
        en = "Kasa"
        es = "Kasa"
    }
    // context: xxhat_kasa.create.m.Description
    {
        en = "It is an armor that protects the head from rain and arrows."
        es = ""
    }
    // FILE: scripts\items\helmets\xxhat_samurai.nut
    // context: xxhat_samurai.create.m.Name
    {
        en = "Samurai Helm"
        es = "Yelmo de samurái"
    }
    // context: xxhat_samurai.create.m.Description
    {
        en = "A fancy helmet to protect the head."
        es = ""
    }
    // FILE: scripts\items\helmets\xxknighthelm.nut
    // context: xxknighthelm.create.m.Name
    {
        en = "Knight Helm"
        es = "Yelmo de caballero"
    }
    // FILE: scripts\items\helmets\xxtransmog_helmet_out.nut
    // context: xxtransmog_helmet_out.create.m.Name
    {
        en = "Trasmog Helmet"
        es = "Casco de transfiguración"
    }
    // FILE: scripts\items\helmets\xxtransmog_helmet_out_davkul.nut
    // en = "Glimpse of Davkul"
    // en base_es
    // en = "The Glimpse of Davkul is a gift bestowed upon man by ancient and dark powers, a helmet merged with human skin and bones through the most unspeakable of rituals. A glimpse of a future where man shall become one with creations from a realm beyond. It shall never break, but instead keep regrowing its scarred skin on the spot."
    // en base_es
    // FILE: scripts\items\helmets\xxtransmog_helmet_out_emperor.nut
    // en = "The Emperor's Countenance"
    // en base_es
    // en = "A golden helmet and facemask, showing the visage of an emperor from an age long past, imbued with mystical energies. When you hold it into the light, it almost looks as if the face were moving and making expressions of disgust."
    // en base_es
    // FILE: scripts\items\helmets\xxtransmog_helmet_out_fangshire.nut
    // en = "The Fangshire"
    // en base_es
    // en = "The Fangshire is a northern tiger's skull that nestles the faces of men deeply and darkly behind two ferocious fangs. Originally worn by Bjarund the Beastman, a fierce northern raider, it instilled fear into the hearts of his enemies as he went on bloody raids and burned down many a village along the coastline. When Bjarund was finally slain, Fangshire was taken as a trophy and went further south. Rumors proclaim that its wearer's eyes glow a sharpened yellow, allowing them to see through the very night."
    // en base_es
    // en = "Allows the wearer to see at night and negates any penalties due to nighttime."
    // en base_es
    // FILE: scripts\items\helmets\xxtransmog_helmet_out_ijirok.nut
    // en = "Helmet of the Ijirok"
    // en base_es
    // en = "Once a barbarian helmet broken in battle, this piece has been bathed in the blood of the legendary Ijirok. Powers beyond your understanding mended it whole again, and will likewise mend any wounds of the wearer as well."
    // en base_es
    // FILE: scripts\items\helmets\xxtransmog_helmet_out_lindwurm.nut
    // en = "Lindwurm Mask"
    // en base_es
    // en = "This helmet must have once belonged to a daring and skilled hunter for it is covered in the scales of a dreaded Lindwurm. Not only do the scales deflect blows and hits, but they also remain unscathed by the acidic Lindwurm blood."
    // en base_es
    // FILE: scripts\items\misc\xx11_lvlpotion.nut
    // context: xx11_lvlpotion.create.m.Name
    {
        en = "Potion of Transcendence"
        es = "Poción de trascendencia"
    }
    // context: xx11_lvlpotion.create.m.Description
    {
        en = "Raises the user to level 11. If already level 11 or higher, raise by 1 level."
        es = ""
    }
    // context: xx11_lvlpotion.getTooltip.result.push().text
    {
        en = "Use by right-clicking or dragging on the currently selected character slot. This item will be consumed in the process."
        es = ""
    }
    // FILE: scripts\items\misc\xxchangepotion.nut
    // context: xxchangepotion.create.m.Name
    {
        en = "Appearance Change Potion"
        es = "Poción de cambio de aspecto"
    }
    // context: xxchangepotion.create.m.Description
    {
        en = "Change your appearance and take the form of another race. It matters little whether this change is real or merely an illusion."
        es = ""
    }
    // FILE: scripts\items\misc\xxchaospotion.nut
    // context: xxchaospotion.create.m.Description
    {
        en = "Anyone who drinks this liquid permanently gains one of two stats."
        es = ""
    }
    // FILE: scripts\items\misc\xxlimitpotion.nut
    // context: xxlimitpotion.create.m.Name
    {
        en = "Limit Break Potion"
        es = "Poción de rebasar límites"
    }
    // context: xxlimitpotion.create.m.Description
    {
        en = "Max number of skills that can be learned through skill books becomes 3."
        es = ""
    }
    // FILE: scripts\items\misc\xxmysteriouspotion.nut
    // context: xxmysteriouspotion.create.m.Name
    {
        en = "Mysterious Potion"
        es = "Poción misteriosa"
    }
    // context: xxmysteriouspotion.create.m.Description
    {
        en = "Gain all stats +5 permanently."
        es = ""
    }
    // FILE: scripts\items\misc\xxnakedpotion.nut
    // context: xxnakedpotion.create.m.Name
    {
        en = "Naked Potion"
        es = "Poción de desnudez"
    }
    // context: xxnakedpotion.create.m.Description
    {
        // this.m.Description = "Increases the user\'s max Hitpoints by 150. The user can no longer wear helmets or armor.\n\n[color=" + this.Const.UI.Color.NegativeValue + "]Warning : Any helmet and armor currently equipped will be lost.[/color]";
        mode = "pattern"
        en = "Increases the user's max Hitpoints by 150. The user can no longer wear helmets or armor.\n\n[color=<this.Const.UI.Color.NegativeValue>]Warning : Any helmet and armor currently equipped will be lost.[/color]"
        es = ""
    }
    // FILE: scripts\items\misc\xxpotion_of_oblivion.nut
    // context: xxpotion_of_oblivion.create.m.Name
    {
        en = "Lesser Potion of Oblivion"
        es = "Poción del Olvido menor"
    }
    // context: xxpotion_of_oblivion.create.m.Description
    {
        en = "Anybody who drinks this is said to be able to relive his life, changing the decisions he made along the way. (The Gifted perk does not refund perk points.)"
        es = ""
    }
    // FILE: scripts\items\misc\xxrecallstone.nut
    // context: xxrecallstone.create.m.Name
    {
        en = "Recall Stone"
        es = "Piedra de retorno"
    }
    // context: xxrecallstone.create.m.Description
    {
        en = "Instantly teleports you to the Portal Gate upon use. Cannot be used during escort or delivery contracts, or while on the town screen."
        es = ""
    }
    // FILE: scripts\items\misc\xxreforged.nut
    // context: xxreforged.create.m.Name
    {
        en = "Reforged Stone"
        es = "Piedra de reforja"
    }
    // context: xxreforged.create.m.Description
    {
        // this.m.Description = "If a standard weapon you currently have equipped is on the following list, this stone upgrades it to a Named Item and enhances its stats.\n\n[color=" + this.Const.UI.Color.PositiveValue + "]Upgradable Weapon List : [/color]Goedendag, Fire Lance, Throwing Spear, Staff Sling, Nomad Sling, Spiked Bolas, Spiked Impaler, Notched Blade, Lute, Obsidian Dagger, Reproach of the Old Gods, Censer of the Diviner, Main Weapons of Fantasy Town";
        mode = "pattern"
        en = "If a standard weapon you currently have equipped is on the following list, this stone upgrades it to a Named Item and enhances its stats.\n\n[color=<this.Const.UI.Color.PositiveValue>]Upgradable Weapon List : [/color]Goedendag, Fire Lance, Throwing Spear, Staff Sling, Nomad Sling, Spiked Bolas, Spiked Impaler, Notched Blade, Lute, Obsidian Dagger, Reproach of the Old Gods, Censer of the Diviner, Main Weapons of Fantasy Town"
        es = ""
    }
    // FILE: scripts\items\misc\xxreputation.nut
    // context: xxreputation.create.m.Name
    {
        en = "Potion of Reputation"
        es = "Poción de reputación"
    }
    // context: xxreputation.create.m.Description
    {
        en = "When your reputation was 'Dreaded' : All stats +15 in night battles \n\nWhen your reputation was 'Saintly' : All stats +7 in day battles"
        es = ""
    }
    // FILE: scripts\items\misc\xxsbook.nut
    // context: xxsbook.create.m.Name
    {
        en = "Skill Book"
        es = "Libro de habilidades"
    }
    // context: xxsbook.create.m.Description
    {
        en = "Creates a skill scroll to learn a special skill. Provides 8-12 random choices."
        es = ""
    }
    // FILE: scripts\items\misc\xxsbook_se.nut
    // context: xxsbook_se.create.m.Name
    {
        en = "Epic Skill Book"
        es = "Libro de habilidades épico"
    }
    // context: xxsbook_se.create.m.Description
    {
        en = "Creates a skill scroll to learn a special skill. Provides all choices. Scrolls created from this item do not incur a wage increase penalty."
        es = ""
    }
    // FILE: scripts\items\misc\xxsbook_z.nut
    // context: xxsbook_z.create.m.Name
    {
        en = "Skill Scroll"
        es = "Pergamino de habilidad"
    }
    // context: xxsbook_z.getTooltip.result.push().text
    {
        en = "Contains a special skill. Right-click to learn it. You can learn a maximum of 2 special skills. Exceeding this limit will reset your learned skills. Using this item increases daily wage by 10 or costs an additional 1,000 Crowns. (Unavailable for special mercenaries.)"
        es = ""
    }
    // context: xxsbook_z.getTooltip.result.push().text
    {
        en = "Contains a special skill. Right-click to learn it. You can learn a maximum of 2 special skills. Exceeding this limit will reset your learned skills. (Unavailable for special mercenaries.)"
        es = ""
    }
    // FILE: scripts\items\misc\xxsc_armor.nut
    // context: xxsc_armor.create.m.Name
    {
        en = "Gambling Item (Armor)"
        es = "Objeto de azar (armadura)"
    }
    // context: xxsc_armor.create.m.Description
    {
        en = "Copy the armor shape of the selected target, making it a random option armor. If the target doesn't have armor, create an invisible robe."
        es = ""
    }
    // context: xxsc_armor.getTooltip.result.push().text
    {
        // text = "Item option: [color=" + this.Const.UI.Color.PositiveValue + "](100 ~ 400 Durability), (-40 ~ -10 Max Fatigue)[/color]"
        mode = "pattern"
        en = "Item option: [color=<this.Const.UI.Color.PositiveValue>](100 ~ 400 Durability), (-40 ~ -10 Max Fatigue)[/color]"
        es = ""
    }
    // FILE: scripts\items\misc\xxsc_helmet.nut
    // context: xxsc_helmet.create.m.Name
    {
        en = "Gambling Item (Helmet)"
        es = "Objeto de azar (casco)"
    }
    // context: xxsc_helmet.create.m.Description
    {
        en = "Copy the helmet shape of the selected target, making it a random option helmet. If the target doesn't have helmet, create an invisible hat."
        es = ""
    }
    // context: xxsc_helmet.getTooltip.result.push().text
    {
        // text = "Item option: [color=" + this.Const.UI.Color.PositiveValue + "](100 ~ 400 Durability), (-20 ~ -5 Max Fatigue), (-3 ~ 0 Vision)[/color]"
        mode = "pattern"
        en = "Item option: [color=<this.Const.UI.Color.PositiveValue>](100 ~ 400 Durability), (-20 ~ -5 Max Fatigue), (-3 ~ 0 Vision)[/color]"
        es = ""
    }
    // FILE: scripts\items\misc\xxtransmog_armor.nut
    // context: xxtransmog_armor.m.StoredName
    {
        en = "Nude Robe"
        es = ""
    }
    // context: xxtransmog_armor.create.m.Name
    {
        en = "Transmog Kit (Armor)"
        es = "Kit de transfiguración (armadura)"
    }
    // context: xxtransmog_armor.create.m.Description
    {
        en = "Used to save the appearance of the equipped armor. Saves a transparent appearance if the armor slot is empty."
        es = ""
    }
    // context: xxtransmog_armor.getName
    {
        // return this.m.Name + (this.m.IsUsed ? " (Saved)" : "");
        mode = "pattern"
        en = "<this.m.Name> (Saved)"
        es = ""
    }
    // context: xxtransmog_armor.getDescription.desc
    {
        // local desc = "Saved Appearance: [color=#116a2c]" + this.m.StoredName + "[/color]\n";
        mode = "pattern"
        en = "Saved Appearance: [color=#116a2c]<this.m.StoredName>[/color]\n"
        es = ""
    }
    // context: xxtransmog_armor.getDescription
    {
        en = "Using this on any armor will consume it to forge a new piece with the saved look.\n\n"
        es = ""
    }
    // context: xxtransmog_armor.getDescription
    {
        en = "[color=#1e8a1e]Special abilities maintained for:[/color] Davkul, Emperor, Ijirok, and Lindwurm Armor"
        es = ""
    }
    // FILE: scripts\items\misc\xxtransmog_helmet.nut
    // context: xxtransmog_helmet.m.StoredName
    {
        en = "Nude Hood"
        es = ""
    }
    // context: xxtransmog_helmet.create.m.Name
    {
        en = "Transmog Kit (Helmet)"
        es = "Kit de transfiguración (casco)"
    }
    // context: xxtransmog_helmet.create.m.Description
    {
        en = "Used to save the appearance of the equipped helmet. Saves a transparent appearance if the helmet slot is empty."
        es = ""
    }
    // context: xxtransmog_helmet.getDescription
    {
        en = "Using this on any helmet will consume it to forge a new piece with the saved look.\n\n"
        es = ""
    }
    // context: xxtransmog_helmet.getDescription
    {
        en = "[color=#1e8a1e]Special abilities maintained for:[/color] Fangshire, Davakul, Emperor, Ijirok, and Lindwurm Helmet"
        es = ""
    }
    // FILE: scripts\items\misc\xxuscroll.nut
    // context: xxuscroll.create.m.Name
    {
        en = "Enhancement Scroll"
        es = "Pergamino de mejora"
    }
    // context: xxuscroll.create.m.Description
    {
        en = "Enhances the currently equipped named item. For weapons, it increases damage by 5–10% of its current value. For armor and helmets, it increases durability by 1–10% of its current value. The enhancement has a 70% chance of success. If it fails, there is a 7% chance that the item will be destroyed. Only [color=#a13600]Named Weapons, Armor and Helmets[/color] can be enhanced."
        es = ""
    }
    // FILE: scripts\items\shields\named\xxmob_shield_elemental.nut
    // context: xxmob_shield_elemental.create.m.Name
    {
        en = "Dullahan Shield"
        es = "Escudo de dullahan"
    }
    // context: xxmob_shield_elemental.onShieldHit.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(_attacker) + " is dazed by the Dullahan Shield");
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(_attacker)> is dazed by the Dullahan Shield"
        es = ""
    }
    // FILE: scripts\items\shields\named\xxmob_shield_golem.nut
    // context: xxmob_shield_golem.create.m.Name
    {
        en = "Golem Shield"
        es = "Escudo de gólem"
    }
    // FILE: scripts\items\shields\xxbigbird_shield.nut
    // context: xxbigbird_shield.create.m.Name
    {
        en = "Divine Beast Lumina"
        es = "Bestia divina Lumina"
    }
    // context: xxbigbird_shield.create.m.Description
    {
        en = "A legendary beast of the mythical age. It provides high mobility and combat power and is even sturdy.\n\n+15 Melee skill\nMovement costs 1 less AP\nCauses no fatigue from movement\n100% chance to be saved on death"
        es = ""
    }
    // context: xxbigbird_shield.onBeforeDamageReceived.Tactical.EventLog.logEx()
    {
        // this.Tactical.EventLog.logEx(this.Const.UI.getColorizedEntityName(actor) + "\'s " + this.getName() + " is hit for [b]" + this.Math.floor(damage) + "[/b] damage and has been struck down!");
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(actor)>'s <this.getName()> is hit for [b]<this.Math.floor(damage)>[/b] damage and has been struck down!"
        es = ""
    }
    // en = "<actor:str_tag>'s <part:str> is hit for [b]<dmg:int>[/b] damage"
    // en base_es
    // en = "background"
    // en = "quiver"
    // en = "armor"
    // en = "shaft"
    // en = "accessory"
    // en = "dirt"
    // FILE: scripts\items\shields\xxheavyhorse_shield.nut
    // context: xxheavyhorse_shield.create.m.Name
    {
        en = "Armored War Horse"
        es = "Caballo de guerra acorazado"
    }
    // context: xxheavyhorse_shield.create.m.Description
    {
        en = "A warhorse in heavy armor. It provides high mobility and combat power and is even sturdy.\n\n+10 Melee skill\nMovement costs 1 less AP\nCauses no fatigue from movement\n-10 Ranged defense\n65% chance to be saved on death"
        es = ""
    }
    // FILE: scripts\items\shields\xxhorse_shield.nut
    // context: xxhorse_shield.create.m.Name
    {
        en = "War Horse"
        es = "Caballo de guerra"
    }
    // context: xxhorse_shield.create.m.Description
    {
        en = "Horses raised for combat purposes. It provides high mobility and combat power.\n\n+5 Melee skill\nMovement costs 1 less AP\nCauses no fatigue from movement\n-10 Ranged defense\n65% chance to be saved on death"
        es = ""
    }
    // FILE: scripts\items\shields\xxmantlet_shield.nut
    // context: xxmantlet_shield.create.m.Name
    {
        en = "Mantlet"
        es = "Mantelete"
    }
    // context: xxmantlet_shield.create.m.Description
    {
        // this.m.Description = "A large mobile shield that protects multiple allies from ranged attacks.\n\n-50% Attack Damage\nMovement costs 1 more AP\nAllies within 1 tile gain +25 Ranged Defense (excluding summoned units)\n\n[color=" + this.Const.UI.Color.NegativeValue + "]This item cannot be placed in the bag. During combat, it cannot be swapped until destroyed.[/color]";
        mode = "pattern"
        en = "A large mobile shield that protects multiple allies from ranged attacks.\n\n-50% Attack Damage\nMovement costs 1 more AP\nAllies within 1 tile gain +25 Ranged Defense (excluding summoned units)\n\n[color=<this.Const.UI.Color.NegativeValue>]This item cannot be placed in the bag. During combat, it cannot be swapped until destroyed.[/color]"
        es = ""
    }
    // FILE: scripts\items\shields\xxwarboar_shield.nut
    // context: xxwarboar_shield.create.m.Name
    {
        en = "Warboar"
        es = "Jabalí de guerra"
    }
    // context: xxwarboar_shield.create.m.Description
    {
        en = "A wild beast tamed for war. It provides high mobility and combat power and is even sturdy.\nMovement costs 1 less AP\nCauses no fatigue from movement\n75% chance to be saved on death"
        es = ""
    }
    // FILE: scripts\items\weapons\named\uq_firelance.nut
    // context: uq_firelance.create.m.Name
    {
        en = "Fire Lance (Named)"
        es = "Lanza de fuego (de renombre)"
    }
    // context: uq_firelance.create.m.Description
    {
        en = "A spear of southern design with an explosive charge that will spew fire over two tiles when ignited."
        es = ""
    }
    // FILE: scripts\items\weapons\named\uq_goblin_crossbow.nut
    // context: uq_goblin_crossbow.create.m.Name
    {
        en = "Spiked Impaler (Named)"
        es = "Empalador puntiagudo (de renombre)"
    }
    // en = "A large and heavy crossbow with menacing spikes in front. More like a minitature ballista, it shoots stakes with enough force to knock back a target hit."
    // en base_es
    // en = "Crossbow, Two-Handed"
    // en base_es
    // en = "<open:tag>Must be reloaded before firing again<close:tag>"
    // en base_es
    // FILE: scripts\items\weapons\named\uq_goblin_notched_blade.nut
    // context: uq_goblin_notched_blade.create.m.Name
    {
        en = "Notched Blade (Named)"
        es = "Hoja mellada (de renombre)"
    }
    // en = "A long curved knife with a one sided blade used for slashing, hacking and stabbing at weak spots."
    // en base_es
    // FILE: scripts\items\weapons\named\uq_goblin_spiked_balls.nut
    // context: uq_goblin_spiked_balls.create.m.Name
    {
        en = "Bundle of Spiked Bolas (Named)"
        es = ""
    }
    // en = "Small and heavy iron balls with metal spikes to be hurled at a target."
    // en base_es
    // en = "Throwing Weapon, One-Handed"
    // en base_es
    // FILE: scripts\items\weapons\named\uq_goedendag.nut
    // context: uq_goedendag.create.m.Name
    {
        en = "Goedendag (Named)"
        es = "Goedendag (de renombre)"
    }
    // en = "A metal-reinforced club with a spike at the top. Can be used to thrust at the enemy, or pummel them into submission."
    // en base_es
    // FILE: scripts\items\weapons\named\uq_lightbringer_sword.nut
    // context: uq_lightbringer_sword.create.m.Name
    {
        en = "Reproach of the Old Gods (Named)"
        es = ""
    }
    // en = "The crepuscular sword bends purples and oranges until it seemingly carries twilight itself in its fuller. Held to the touch, one cannot tell if they are being burned or chilled. Magic or well-crafted, whatever the weapon is it vibrates as though it were fighting off power immense and you need only swing it to find the steel's true charge."
    // en base_es
    // en = "Sword, One-Handed"
    // en base_es
    // en = "Inflicts an additional <v:int_tag> - <v2:int_tag> damage that ignores armor to up to three targets"
    // en base_es
    // FILE: scripts\items\weapons\named\uq_lute.nut
    // context: uq_lute.create.m.Name
    {
        en = "Lute (Named)"
        es = "Laúd (de renombre)"
    }
    // en = "A musical instrument that, if in the right hands, is capable of producing pleasant sounds with its vibrating strings."
    // en base_es
    // context: uq_lute.create.m.Categories
    {
        en = "Musical Instrument, Mace, Two-Handed"
        es = ""
    }
    // FILE: scripts\items\weapons\named\uq_miasma_flail.nut
    // context: uq_miasma_flail.create.m.Name
    {
        en = "Censer of the Diviner (Named)"
        es = ""
    }
    // en = "A heavy censer, repurposed into a vicious flail-head, on a long handle. You know not what incense the Grand Diviner used to fuel his mad visions, but it burns like poison and the weapon produces it from some unknown, inexorable source."
    // en base_es
    // en = "Flail, Two-Handed"
    // en base_es
    // FILE: scripts\items\weapons\named\uq_nomad_sling.nut
    // context: uq_nomad_sling.create.m.Name
    {
        en = "Nomad Sling (Named)"
        es = "Honda nómada (de renombre)"
    }
    // en = "A leather sling on a metal-reinforced staff, used to hurl stones at the enemy. With stones abundant everywhere, it will never run out of ammunition."
    // en base_es
    // en = "Throwing Weapon, Two-Handed"
    // en base_es
    // FILE: scripts\items\weapons\named\uq_obsidian_dagger.nut
    // context: uq_obsidian_dagger.create.m.Name
    {
        en = "Obsidian Dagger (Named)"
        es = "Daga de obsidiana (de renombre)"
    }
    // en = "A hermit witch gave you this stone dagger after tempering it with your blood. Reflections in its glass seem to move on their own, but this is clearly a trick of the eye. Very curiously, however, blood never seems to dry if it rests upon the obsidian."
    // en base_es
    // en = "Dagger, One-Handed"
    // en base_es
    // en = "Resurrects any human killed with it as a Wiederganger fighting for you"
    // en base_es
    // context: uq_obsidian_dagger.onDamageDealt.isKindOf()
    {
        // if (!this.isKindOf(_target, "player") && !this.isKindOf(_target, "human"))
        mode = "pattern"
        en = "<!this.isKindOf(_target, , , player)&&!this.isKindOf(_target, , , human)>"
        es = ""
    }
    // FILE: scripts\items\weapons\named\uq_staff_sling.nut
    // context: uq_staff_sling.create.m.Name
    {
        en = "Staff Sling (Named)"
        es = "Fustíbalo (de renombre)"
    }
    // en = "A leather sling on a staff, used to hurl stones at the enemy. With stones abundant everywhere, it will never run out of ammunition."
    // en base_es
    // FILE: scripts\items\weapons\named\uq_throwing_spear.nut
    // context: uq_throwing_spear.create.m.Name
    {
        en = "Impaled Throwing Spear (Named)"
        es = "Lanza arrojadiza empaladora (de renombre)"
    }
    // context: uq_throwing_spear.create.m.Description
    {
        en = "Lighter than a common spear, but heavier than a javelin, this weapon is intended to be thrown over short distances."
        es = ""
    }
    // en = "Throw Spear"
    // en base_es
    // context: uq_throwing_spear.onEquip.qq.m.Description
    {
        en = "Hurl a spear at a target. Ignores the opponent's shield. Can not be used while engaged in melee."
        es = ""
    }
    // en = "Impaled"
    // en base_es
    // FILE: scripts\items\weapons\named\uq_xxarcanespear.nut
    // context: uq_xxarcanespear.create.m.Name
    {
        en = "Arcane Staff (Named)"
        es = "Bastón arcano (de renombre)"
    }
    // context: uq_xxarcanespear.create.m.Description
    {
        en = "A ranged weapon of mass destruction that easily destroys armor. It has very low durability and wears down quickly."
        es = ""
    }
    // context: uq_xxarcanespear.create.m.Categories
    {
        en = "Weapon, Two-Handed"
        es = ""
    }
    // FILE: scripts\items\weapons\named\uq_xxbamboospear.nut
    // context: uq_xxbamboospear.create.m.Name
    {
        en = "Bamboo Spear (Named)"
        es = "Lanza de bambú (de renombre)"
    }
    // context: uq_xxbamboospear.create.m.Description
    {
        en = "A simple weapon made of bamboo. Crude but useful."
        es = ""
    }
    // en = "Spear, Two-Handed"
    // en base_es
    // en = "<v:val_tag> Melee Skill"
    // en base_es
    // en = "<v:val_tag> Experience Gain"
    // en base_es
    // FILE: scripts\items\weapons\named\uq_xxcestus.nut
    // context: uq_xxcestus.create.m.Name
    {
        en = "Cestus (Named)"
        es = "Cesto (de renombre)"
    }
    // context: uq_xxcestus.create.m.Description
    {
        en = "Combat gloves designed to protect boxer's hands."
        es = ""
    }
    // context: uq_xxcestus.getTooltip.ret.push().text
    {
        en = "+1% Chance to hit head per level"
        es = ""
    }
    // context: uq_xxcestus.getTooltip.ret.push().text
    {
        en = "If you do not have the Quick Hands perk: +20 Initiative, +5 Melee Defense"
        es = ""
    }
    // FILE: scripts\items\weapons\named\uq_xxdragonsw.nut
    // context: uq_xxdragonsw.create.m.Name
    {
        en = "Dragon Slayer (Named)"
        es = "Matadragones (de renombre)"
    }
    // context: uq_xxdragonsw.create.m.Description
    {
        en = "It was too big to be called a sword. Massive, thick, heavy, and far too rough. Indeed, it was a heap of raw iron."
        es = ""
    }
    // en = "Sword, Two-Handed"
    // en base_es
    // context: uq_xxdragonsw.getTooltip.ret.push().text
    {
        en = "+30 Damage at night"
        es = ""
    }
    // FILE: scripts\items\weapons\named\uq_xxheavylance.nut
    // context: uq_xxheavylance.create.m.Name
    {
        en = "Heavy Lance (Named)"
        es = "Lanzón pesado (de renombre)"
    }
    // context: uq_xxheavylance.create.m.Description
    {
        en = "A huge cone-shaped spear. A good weapon for cavalry in heavy armor."
        es = ""
    }
    // context: uq_xxheavylance.getTooltip.ret.push().text
    {
        en = "When the total durability of armor and helmet is 500 or more : +50% Increase armor damage"
        es = ""
    }
    // FILE: scripts\items\weapons\named\uq_xxkatar.nut
    // context: uq_xxkatar.create.m.Name
    {
        en = "Katar (Named)"
        es = "Katar (de renombre)"
    }
    // context: uq_xxkatar.create.m.Description
    {
        en = "Unusual swords that grips like a fist in each hand."
        es = ""
    }
    // en = "Dagger, Two-Handed"
    // en base_es
    // FILE: scripts\items\weapons\named\uq_xxkusarigama.nut
    // context: uq_xxkusarigama.create.m.Name
    {
        en = "Kusarigama (Named)"
        es = "Kusarigama (de renombre)"
    }
    // context: uq_xxkusarigama.create.m.Description
    {
        en = "It is a weapon for self-defense that has been modified from agricultural equipment. It is difficult to handle, but very powerful when used by professionals."
        es = ""
    }
    // context: uq_xxkusarigama.getTooltip.ret.push().text
    {
        en = "On Hit: 15% chance to strong bleeding (250 Damage, 2 Turn, Ignore bleeding immunity)"
        es = ""
    }
    // en = "<v:val_tag> Experience Gain"
    // en base_es
    // FILE: scripts\items\weapons\named\uq_xxmagicstaff.nut
    // context: uq_xxmagicstaff.create.m.Name
    {
        en = "Magic Staff (Named)"
        es = "Bastón mágico (de renombre)"
    }
    // context: uq_xxmagicstaff.create.m.Description
    {
        en = "A wooden staff imbued with mysterious power. It is even more powerful if used by those with magical powers."
        es = ""
    }
    // en = "Mace, Two-Handed"
    // en base_es
    // context: uq_xxmagicstaff.getTooltip.ret.push().text
    {
        en = "Current resolve is 80 or more: Max damage increases by 50% of current resolve (max : +100)"
        es = ""
    }
    // FILE: scripts\items\weapons\named\uq_xxmeteor.nut
    // context: uq_xxmeteor.create.m.Name
    {
        en = "Meteor Hammer (Named)"
        es = "Martillo meteoro (de renombre)"
    }
    // context: uq_xxmeteor.create.m.Description
    {
        en = "A weapon with iron balls at the ends of both ropes. This weapon has a long range."
        es = ""
    }
    // FILE: scripts\items\weapons\named\uq_xxmstaff.nut
    // context: uq_xxmstaff.create.m.Name
    {
        en = "Hextech Staff (Named)"
        es = "Bastón hextech (de renombre)"
    }
    // context: uq_xxmstaff.create.m.Description
    {
        en = "A highly accurate ranged weapon. It exposes the target's weaknesses."
        es = ""
    }
    // FILE: scripts\items\weapons\named\uq_xxnodachi.nut
    // context: uq_xxnodachi.create.m.Name
    {
        en = "Nodachi (Named)"
        es = "Nodachi (de renombre)"
    }
    // context: uq_xxnodachi.create.m.Description
    {
        en = "This is an exotic two handed sword with a very long blade. Only skilled warriors can use it properly."
        es = ""
    }
    // context: uq_xxnodachi.getTooltip.ret.push().text
    {
        // text = "[color=" + this.Const.UI.Color.PositiveValue + "]+2.5[/color] Damage per level (max : +50)"
        mode = "pattern"
        en = "[color=<this.Const.UI.Color.PositiveValue>]+2.5[/color] Damage per level (max : +50)"
        es = ""
    }
    // context: uq_xxnodachi.getTooltip.ret.push().text
    {
        // text = "[color=" + this.Const.UI.Color.NegativeValue + "]-30%[/color] Melee, Ranged Defense"
        mode = "pattern"
        en = "[color=<this.Const.UI.Color.NegativeValue>]-30%[/color] Melee, Ranged Defense"
        es = ""
    }
    // FILE: scripts\items\weapons\named\uq_xxrifle.nut
    // context: uq_xxrifle.create.m.Name
    {
        en = "Hextech Rifle (Named)"
        es = "Rifle hextech (de renombre)"
    }
    // context: uq_xxrifle.create.m.Description
    {
        en = "Advanced long range weapon that uses gunpowder. This weapon is the pinnacle of advanced technology, and few currently know how to make it."
        es = ""
    }
    // FILE: scripts\items\weapons\named\uq_xxringblade.nut
    // context: uq_xxringblade.create.m.Name
    {
        en = "Ring Blade (Named)"
        es = "Hoja anular (de renombre)"
    }
    // context: uq_xxringblade.create.m.Description
    {
        en = "An ancient weapon with a ring-shaped blade. It has the mysterious ability to return to the person who threw it, making it a more lethal weapon when used by a warrior trained in both close combat and long-distance combat."
        es = ""
    }
    // FILE: scripts\items\weapons\named\uq_xxruneblade.nut
    // context: uq_xxruneblade.create.m.Name
    {
        en = "Rune Glaive (Named)"
        es = "Guja rúnica (de renombre)"
    }
    // context: uq_xxruneblade.create.m.Description
    {
        en = "A weapon with a blade engraved with runic magic."
        es = ""
    }
    // en = "Cleaver, Two-Handed"
    // en base_es
    // context: uq_xxruneblade.getTooltip.ret.push().text
    {
        en = "Max Damage Bonus : Ranged Defense x 1 (max : +100)"
        es = ""
    }
    // FILE: scripts\items\weapons\named\uq_xxshuriken.nut
    // context: uq_xxshuriken.create.m.Name
    {
        en = "Shuriken (Named)"
        es = "Shuriken (de renombre)"
    }
    // context: uq_xxshuriken.create.m.Description
    {
        en = "Shuriken is a throwing weapon used by the warriors of the East. The damage to armor is weak, but it is very light and can be thrown multiple times."
        es = ""
    }
    // context: uq_xxshuriken.getTooltip.ret.push().text
    {
        en = "When the left hand is empty: When hitting, inflicts an 'Overwhelming' debuff on the target."
        es = ""
    }
    // FILE: scripts\items\weapons\named\xx_mob_fakeweapon15.nut
    // context: xx_mob_fakeweapon15.create.m.Name
    {
        en = "X Fake Weapon"
        es = "X Arma falsa"
    }
    // context: xx_mob_fakeweapon15.create.m.Description
    {
        en = "Only Monster"
        es = ""
    }
    // FILE: scripts\items\weapons\named\xx_mob_goblinpike.nut
    // context: xx_mob_goblinpike.create.m.Name
    {
        en = "X Goblin Lance"
        es = "X Lanzón goblin"
    }
    // FILE: scripts\items\weapons\named\xx_mob_hunsbow.nut
    // context: xx_mob_hunsbow.create.m.Name
    {
        en = "X Eastern Nomad Bow"
        es = "X Arco nómada oriental"
    }
    // FILE: scripts\items\weapons\named\xx_mob_hunspike.nut
    // context: xx_mob_hunspike.create.m.Name
    {
        en = "X Eastern Pike"
        es = "X Pica oriental"
    }
    // FILE: scripts\items\weapons\named\xx_mob_katana.nut
    // context: xx_mob_katana.create.m.Name
    {
        en = "X Katana"
        es = "X Katana"
    }
    // FILE: scripts\items\weapons\named\xx_mob_katar.nut
    // context: xx_mob_katar.create.m.Name
    {
        en = "X Rogue Katar"
        es = "X Katar de pícaro"
    }
    // FILE: scripts\items\weapons\named\xx_mob_magicstaff.nut
    // context: xx_mob_magicstaff.create.m.Name
    {
        en = "X Mage Staff"
        es = "X Bastón de mago"
    }
    // FILE: scripts\items\weapons\named\xx_mob_orcbow.nut
    // context: xx_mob_orcbow.create.m.Name
    {
        en = "X Orc Longbow"
        es = "X Arco largo orco"
    }
    // FILE: scripts\items\weapons\named\xx_mob_ringblade_a.nut
    // context: xx_mob_ringblade_a.create.m.Name
    {
        en = "X Ring Blade A"
        es = "X Hoja anular A"
    }
    // FILE: scripts\items\weapons\named\xx_mob_ringblade_b.nut
    // context: xx_mob_ringblade_b.create.m.Name
    {
        en = "X Ring Blade B"
        es = "X Hoja anular B"
    }
    // FILE: scripts\items\weapons\named\xx_mob_scythe.nut
    // context: xx_mob_scythe.create.m.Name
    {
        en = "X Scythe"
        es = "X Guadaña"
    }
    // FILE: scripts\items\weapons\named\xx_mob_skullhammer.nut
    // context: xx_mob_skullhammer.create.m.Name
    {
        en = "X Cultist Skull Hammer"
        es = "X Martillo de calavera cultista"
    }
    // FILE: scripts\items\weapons\named\xxcrosslance.nut
    // context: xxcrosslance.create.m.Name
    {
        en = "Cross Spear"
        es = "Lanza cruzada"
    }
    // context: xxcrosslance.create.m.Description
    {
        en = "The weapon of the legendary hero who fought alone against a thousand enemies for the people. Imbued with the soul of a hero, this weapon contains mystical powers."
        es = ""
    }
    // context: xxcrosslance.getTooltip.ret.push().text
    {
        en = "Spear, Polearm mastery effect: +10 Max damage"
        es = ""
    }
    // context: xxcrosslance.getTooltip.ret.push().text
    {
        en = "+10 Melee Defense, +10 Resolve"
        es = ""
    }
    // FILE: scripts\items\weapons\named\xxorc_axe_two_handed.nut
    // context: xxorc_axe_two_handed.create.m.Name
    {
        en = "Ogre Slayer"
        es = "Matador de ogros"
    }
    // context: xxorc_axe_two_handed.create.m.Description
    {
        en = "A brutally massive, crude, and malevolent forged weapon of iron. Too heavy to be used effectively by the average human."
        es = ""
    }
    // en = "Axe, Two-Handed"
    // en base_es
    // FILE: scripts\items\weapons\named\xxorc_flail_two_handed.nut
    // context: xxorc_flail_two_handed.create.m.Name
    {
        en = "Overlord's Human Crusher"
        es = "Aplastahumanos del señor supremo"
    }
    // context: xxorc_flail_two_handed.create.m.Description
    {
        en = "A weapon that brutally crushed thousands of human heads. This weapon contain the grudges of the dead."
        es = ""
    }
    // context: xxorc_flail_two_handed.getTooltip.ret.push().text
    {
        en = "Reduces the Resolve of any opponent engaged in melee by -10"
        es = ""
    }
    // FILE: scripts\items\weapons\named\xxscythe.nut
    // context: xxscythe.create.m.Name
    {
        en = "Death's Scythe"
        es = "Guadaña de la muerte"
    }
    // context: xxscythe.create.m.Description
    {
        en = "A magical weapon of the ancients, this scythe is known for harvesting life."
        es = ""
    }
    // en = "Polearm, Two-Handed"
    // en base_es
    // context: xxscythe.getTooltip.ret.push().text
    {
        en = "When killing enemy: -10 fatigue, +20 healing HP, +20 repair armor"
        es = ""
    }
    // FILE: scripts\items\weapons\xxarcanespear.nut
    // context: xxarcanespear.create.m.Name
    {
        en = "Arcane Staff"
        es = "Bastón arcano"
    }
    // FILE: scripts\items\weapons\xxbamboospear.nut
    // context: xxbamboospear.create.m.Name
    {
        en = "Bamboo Spear"
        es = "Lanza de bambú"
    }
    // FILE: scripts\items\weapons\xxcestus.nut
    // context: xxcestus.create.m.Name
    {
        en = "Cestus"
        es = "Cesto"
    }
    // FILE: scripts\items\weapons\xxdeadbook.nut
    // context: xxdeadbook.create.m.Name
    {
        en = "Book of the Dead"
        es = "Libro de los muertos"
    }
    // context: xxdeadbook.create.m.Description
    {
        en = "A book that contains all the knowledge about death."
        es = ""
    }
    // en = "Maximum Fatigue <mod:val_tag>"
    // en base_es
    // context: xxdeadbook.getTooltip.ret.push().text
    {
        en = "When using a Dagger : +20% Melee damage, +50 Melee skill. \n\nIf the dagger is an Obsidian Dagger : +10 Melee and Ranged defense."
        es = ""
    }
    // FILE: scripts\items\weapons\xxdragonsw.nut
    // context: xxdragonsw.create.m.Name
    {
        en = "Dragon Slayer"
        es = "Matadragones"
    }
    // FILE: scripts\items\weapons\xxheavylance.nut
    // context: xxheavylance.create.m.Name
    {
        en = "Heavy Lance"
        es = "Lanzón pesado"
    }
    // context: xxheavylance.getTooltip.ret.push().text
    {
        en = "No double grip bonus"
        es = ""
    }
    // FILE: scripts\items\weapons\xxkatar.nut
    // context: xxkatar.create.m.Name
    {
        en = "Katar"
        es = "Katar"
    }
    // FILE: scripts\items\weapons\xxkusarigama.nut
    // context: xxkusarigama.create.m.Name
    {
        en = "Kusarigama"
        es = "Kusarigama"
    }
    // FILE: scripts\items\weapons\xxlefts.nut
    // context: xxlefts.create.m.Name
    {
        en = "Dual-Wield Weapon"
        es = "Arma doble"
    }
    // context: xxlefts.create.m.Description
    {
        en = "A sub-item for dual wielding. Requires a main weapon."
        es = ""
    }
    // en = "<v:val_tag> Melee Damage"
    // en base_es
    // en = "<v:val_tag> Melee Defense"
    // en base_es
    // context: xxlefts.getTooltip.ret.push().text
    {
        en = "Special skill added when equipping a one-handed melee weapon in the main hand (with some exceptions)"
        es = ""
    }
    // FILE: scripts\items\weapons\xxmagicstaff.nut
    // context: xxmagicstaff.create.m.Name
    {
        en = "Magic Staff"
        es = "Bastón mágico"
    }
    // FILE: scripts\items\weapons\xxmeteor.nut
    // context: xxmeteor.create.m.Name
    {
        en = "Meteor Hammer"
        es = "Martillo meteoro"
    }
    // FILE: scripts\items\weapons\xxmstaff.nut
    // context: xxmstaff.create.m.Name
    {
        en = "Hextech Staff"
        es = "Bastón hextech"
    }
    // FILE: scripts\items\weapons\xxnodachi.nut
    // context: xxnodachi.create.m.Name
    {
        en = "Nodachi"
        es = "Nodachi"
    }
    // FILE: scripts\items\weapons\xxrifle.nut
    // context: xxrifle.create.m.Name
    {
        en = "Hextech Rifle"
        es = "Rifle hextech"
    }
    // FILE: scripts\items\weapons\xxringblade.nut
    // context: xxringblade.create.m.Name
    {
        en = "Ring Blade"
        es = "Hoja anular"
    }
    // FILE: scripts\items\weapons\xxruneblade.nut
    // context: xxruneblade.create.m.Name
    {
        en = "Rune Glaive"
        es = "Guja rúnica"
    }
    // FILE: scripts\items\weapons\xxshuriken.nut
    // context: xxshuriken.create.m.Name
    {
        en = "Shuriken"
        es = "Shuriken"
    }
    // FILE: scripts\items\weapons\xxtorch.nut
    // context: xxtorch.create.m.Name
    {
        en = "Torch"
        es = "Antorcha"
    }
    // context: xxtorch.create.m.Description
    {
        en = "Effective at night. Can be thrown to set a target tile on fire."
        es = ""
    }
    // en = "Worn in Offhand"
    // en base_es
    // context: xxtorch.getTooltip.result.push().text
    {
        en = "Active: Throws the torch to ignite the target area. (Success Chance: 71%, Range: 2 tiles, Consumed on use.)"
        es = ""
    }
    // context: xxtorch.getTooltip.result.push().text
    {
        en = "Passive (Night only): Melee and Ranged Skill +10. Melee and Ranged Defense -15. Night penalties are removed."
        es = ""
    }
    // FILE: scripts\mapgen\templates\tactical\tiles\swampx1.nut
    // context: swampx1.onFirstPass.tile.spawnDetail()
    {
        en = "xxbluewater"
        es = ""
    }
    // FILE: scripts\scenarios\world\xxcustom_hero_scenario.nut
    // context: xxcustom_hero_scenario.create.m.Name
    {
        en = "Fantasy Scenario"
        es = "Origen de fantasía"
    }
    // context: xxcustom_hero_scenario.create.m.Description
    {
        en = "[p=c][img]gfx/ui/events/event_116.png[/img][/p][p]Choose your avatar and write your own story.\n\n[color=#bcad8c]Avatar : [/color]If your avatar dies, the campaign ends.[/p]"
        es = ""
    }
    // FILE: scripts\skills\actives\ai_blackdragon_skill.nut
    // context: ai_blackdragon_skill.create.m.Name
    {
        en = "Black Dragon Attack"
        es = "Ataque del dragón negro"
    }
    // FILE: scripts\skills\actives\ai_blackdragonbreath_skill.nut
    // context: ai_blackdragonbreath_skill.create.m.Name
    {
        en = "Poison Breath"
        es = "Aliento venenoso"
    }
    // context: ai_blackdragonbreath_skill.onApply.p.Type
    {
        en = "poison cloud"
        es = ""
    }
    // context: ai_blackdragonbreath_skill.onApply.p.Tooltip
    {
        en = "poison cloud here, harmful to any living being"
        es = ""
    }
    // FILE: scripts\skills\actives\ai_boar_passive.nut
    // context: ai_boar_passive.create.m.Name
    {
        en = "Boar Passive"
        es = "Pasiva de jabalí"
    }
    // FILE: scripts\skills\actives\ai_charge_mino.nut
    // context: ai_charge_mino.create.m.Name
    {
        en = "Horned Charge"
        es = "Carga con cuernos"
    }
    // en = "<actor:str_tag> charges and is repelled"
    // en base_es
    // en = "<actor:str_tag> charges and stuns <victim:str_tag>"
    // en base_es
    // en = "<actor:str_tag> charges"
    // en base_es
    // FILE: scripts\skills\actives\ai_damaged_move.nut
    // context: ai_damaged_move.create.m.Name
    {
        en = "Runaway Steed"
        es = "Montura desbocada"
    }
    // FILE: scripts\skills\actives\ai_damaged_passive.nut
    // en = "Rage"
    // en base_es
    // FILE: scripts\skills\actives\ai_damaged_teleport.nut
    // en = "Teleport"
    // FILE: scripts\skills\actives\ai_deathwind_skill.nut
    // context: ai_deathwind_skill.create.m.Name
    {
        en = "Death Wind"
        es = "Viento de muerte"
    }
    // context: ai_deathwind_skill.create.m.KilledString
    {
        en = "Shredded"
        es = ""
    }
    // context: ai_deathwind_skill.onUse.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(_user) + " casts death wind");
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(_user)> casts death wind"
        es = ""
    }
    // FILE: scripts\skills\actives\ai_dragonbreath_skill.nut
    // context: ai_dragonbreath_skill.create.m.Name
    {
        en = "Dragon Breath"
        es = "Aliento de dragón"
    }
    // en = "fire"
    // context: ai_dragonbreath_skill.onApply.p.Tooltip
    {
        en = "fire rages here, melting armor and flesh alike"
        es = ""
    }
    // FILE: scripts\skills\actives\ai_dragontail_skill.nut
    // context: ai_dragontail_skill.create.m.Name
    {
        en = "Dragon Tail Slam"
        es = "Golpe de cola de dragón"
    }
    // en = "Crushed"
    // en base_es
    // FILE: scripts\skills\actives\ai_earthmove.nut
    // context: ai_earthmove.create.m.Name
    {
        en = "Instant Move"
        es = "Movimiento instantáneo"
    }
    // en = "<actor:str_tag> uses Darkflight"
    // en base_es
    // FILE: scripts\skills\actives\ai_horsecharge.nut
    // context: ai_horsecharge.create.m.Name
    {
        en = "Forceful Rush"
        es = "Embestida violenta"
    }
    // context: ai_horsecharge.onUse.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(_user) + " moved " + this.Const.UI.getColorizedEntityName(target));
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(_user)> moved <this.Const.UI.getColorizedEntityName(target)>"
        es = ""
    }
    // context: ai_horsecharge.onUse.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(_user) + " has staggered " + this.Const.UI.getColorizedEntityName(target) + " for one turn");
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(_user)> has staggered <this.Const.UI.getColorizedEntityName(target)> for one turn"
        es = ""
    }
    // FILE: scripts\skills\actives\ai_horsejump.nut
    // en = "Charge"
    // FILE: scripts\skills\actives\ai_jinn_skill.nut
    // context: ai_jinn_skill.create.m.Name
    {
        en = "Elemental Attack"
        es = "Ataque elemental"
    }
    // FILE: scripts\skills\actives\ai_lightning_skill.nut
    // context: ai_lightning_skill.create.m.Name
    {
        en = "Supreme Blast"
        es = "Explosión suprema"
    }
    // FILE: scripts\skills\actives\ai_magicspear.nut
    // context: ai_magicspear.create.m.Name
    {
        en = "Arcane Bolt"
        es = "Proyectil arcano"
    }
    // FILE: scripts\skills\actives\ai_meleeshoot.nut
    // en = "Attack"
    // FILE: scripts\skills\actives\ai_mob_scythe_skill.nut
    // context: ai_mob_scythe_skill.create.m.Name
    {
        en = "Special Attack"
        es = "Ataque especial"
    }
    // context: ai_mob_scythe_skill.create.m.Description
    {
        en = "aa"
        es = ""
    }
    // FILE: scripts\skills\actives\ai_poison_passive.nut
    // en = "Poison"
    // en base_es
    // en = "TODO"
    // en = "<actor:str_tag> is poisoned"
    // en base_es
    // FILE: scripts\skills\actives\ai_poisonbleed_passive.nut
    // context: ai_poisonbleed_passive.create.m.Name
    {
        en = "Bleeding Poison"
        es = "Veneno sangrante"
    }
    // FILE: scripts\skills\actives\ai_psv_northknight.nut
    // context: ai_psv_northknight.onTargetHit.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(_targetEntity) + " is dazed");
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(_targetEntity)> is dazed"
        es = ""
    }
    // context: ai_psv_northknight.onTargetHit.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(_targetEntity) + " is stunned");
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(_targetEntity)> is stunned"
        es = ""
    }
    // FILE: scripts\skills\actives\ai_psv_spiderdemon.nut
    // context: ai_psv_spiderdemon.create.m.Name
    {
        en = "Spider Attack"
        es = "Ataque de araña"
    }
    // FILE: scripts\skills\actives\ai_punch.nut
    // context: ai_punch.onUse.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(_user) + " has stunned " + this.Const.UI.getColorizedEntityName(target) + " for one turn");
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(_user)> has stunned <this.Const.UI.getColorizedEntityName(target)> for one turn"
        es = ""
    }
    // FILE: scripts\skills\actives\ai_punch_alp.nut
    // context: ai_punch_alp.create.m.Name
    {
        en = "True Nightmare"
        es = "Verdadera pesadilla"
    }
    // en = "<actor:str_tag> is horrified"
    // en base_es
    // context: ai_punch_alp.onUse.p.Type
    {
        en = "alpfog"
        es = ""
    }
    // context: ai_punch_alp.onUse.p.Tooltip
    {
        en = "Nightmare fog lingers here, harmful to any living being"
        es = ""
    }
    // FILE: scripts\skills\actives\ai_punch_amazon.nut
    // en = "Shield Bash"
    // en base_es
    // en = "Thrust"
    // en base_es
    // FILE: scripts\skills\actives\ai_punch_barbarian_elder.nut
    // context: ai_punch_barbarian_elder.create.m.Name
    {
        en = "Barbarian Savage Magic"
        es = "Magia salvaje bárbara"
    }
    // context: ai_punch_barbarian_elder.onUse.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(aa) + " is hexed by savage magic");
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(aa)> is hexed by savage magic"
        es = ""
    }
    // FILE: scripts\skills\actives\ai_punch_basilisk.nut
    // context: ai_punch_basilisk.create.m.Name
    {
        en = "Basilisk Attack"
        es = "Ataque de basilisco"
    }
    // context: ai_punch_basilisk.onUse.m.Name
    {
        en = "Breath"
        es = "Aliento"
    }
    // FILE: scripts\skills\actives\ai_punch_beetle.nut
    // context: ai_punch_beetle.create.m.Name
    {
        en = "Cross Slice"
        es = "Tajo cruzado"
    }
    // FILE: scripts\skills\actives\ai_punch_golem.nut
    // context: ai_punch_golem.create.m.Name
    {
        en = "Golem Attack"
        es = "Ataque de gólem"
    }
    // FILE: scripts\skills\actives\ai_punch_sandlich.nut
    // context: ai_punch_sandlich.create.m.Name
    {
        en = "Spell"
        es = "Hechizo"
    }
    // en = "Electrocuted"
    // en base_es
    // en = "<actor:str_tag> withers"
    // en base_es
    // en = "<actor:str_tag> summons lightning"
    // en base_es
    // FILE: scripts\skills\actives\ai_punch_subzero.nut
    // context: ai_punch_subzero.create.m.Name
    {
        en = "Frost Blast"
        es = "Ráfaga de escarcha"
    }
    // FILE: scripts\skills\actives\ai_punch_swing.nut
    // en = "Sweeping Strike"
    // en base_es
    // context: ai_punch_swing.onBeforeTargetHit.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(_targetEntity) + " was stunned for " + stm + " turn.");
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(_targetEntity)> was stunned for <stm> turn."
        es = ""
    }
    // FILE: scripts\skills\actives\ai_punch_toad.nut
    // context: ai_punch_toad.create.m.Name
    {
        en = "Toad Attack"
        es = "Ataque de sapo"
    }
    // en = "<user:str_tag> devours <entity:str_tag>"
    // en base_es
    // FILE: scripts\skills\actives\ai_raise_undead.nut
    // en = "Raise Undead"
    // en base_es
    // context: ai_raise_undead.spawnUndead.w
    {
        en = "pitchfork"
        es = ""
    }
    // context: ai_raise_undead.spawnUndead.w
    {
        en = "warfork"
        es = ""
    }
    // context: ai_raise_undead.spawnUndead.w
    {
        en = "spetum"
        es = ""
    }
    // en = "shortsword"
    // en = "<actor:str_tag> uses Raise Undead"
    // en base_es
    // FILE: scripts\skills\actives\ai_revive.nut
    // context: ai_revive.create.m.Name
    {
        // this.m.Name = "Resurrection (" + this.m.Lifetime + " Times)";
        mode = "pattern"
        en = "Resurrection (<this.m.Lifetime> Times)"
        es = ""
    }
    // context: ai_revive.create.m.Description
    {
        en = "This character can respawn from death's door and fully recover."
        es = ""
    }
    // FILE: scripts\skills\actives\ai_roc_skill.nut
    // en = "Flight"
    // en base_es
    // context: ai_roc_skill.create.m.Description
    {
        en = "For this turn, movement costs 1 less AP, causes no fatigue from movement, and ignores zones of control."
        es = ""
    }
    // context: ai_roc_skill.getTooltip.ret.text
    {
        // text = "Cooldown: 11 turn \nCooldown left: [color=#8f1e1e]" + this.Math.max(0, (this.m.Cooldown - this.m.Skillcool)) + "[/color] turn"
        mode = "pattern"
        en = "Cooldown: 11 turn \nCooldown left: [color=#8f1e1e]<this.Math.max(0, this.m.Cooldown-this.m.Skillcool)>[/color] turn"
        es = ""
    }
    // context: ai_roc_skill.getTooltip.ret.push().text
    {
        // text = "[color=" + this.Const.UI.Color.NegativeValue + "]Already in flight.[/color]"
        mode = "pattern"
        en = "[color=<this.Const.UI.Color.NegativeValue>]Already in flight.[/color]"
        es = ""
    }
    // FILE: scripts\skills\actives\sb2_sumskel_skill.nut
    // context: sb2_sumskel_skill.create.m.Name
    {
        en = "66. Unholy Bless"
        es = ""
    }
    // context: sb2_sumskel_skill.create.m.Description
    {
        en = "Make one of your skeleton minion permanently stronger with unholy magic. \n[color=#8f1e1e]Requirements:[/color] Can only be used against friendly summoned skeleton."
        es = ""
    }
    // context: sb2_sumskel_skill.getTooltip.ret.push().text
    {
        en = "Add +10 Hit chance, Bonus HP based on the caster's resolve, Action point become 9"
        es = ""
    }
    // context: sb2_sumskel_skill.getTooltip.ret.push().text
    {
        // text = "Can be used [color=#8f1e1e]" + this.m.Skillcharge + "[/color] more times in this battle."
        mode = "pattern"
        en = "Can be used [color=#8f1e1e]<this.m.Skillcharge>[/color] more times in this battle."
        es = ""
    }
    // context: sb2_sumskel_skill.onUse.actor.setName()
    {
        en = "Draugr"
        es = ""
    }
    // FILE: scripts\skills\actives\sb2_wolfride_skill.nut
    // context: sb2_wolfride_skill.create.m.Name
    {
        en = "77. Bite"
        es = ""
    }
    // context: sb2_wolfride_skill.create.m.Description
    {
        en = "Bites the enemy (Melee Skill)"
        es = ""
    }
    // en = "Mangled"
    // en base_es
    // context: sb2_wolfride_skill.getTooltip.ret.push().text
    {
        en = "Cooldown : 1 turn"
        es = ""
    }
    // FILE: scripts\skills\actives\sb_acciattack_skill.nut
    // context: sb_acciattack_skill.create.m.Name
    {
        en = "1. Accidental Attack"
        es = ""
    }
    // context: sb_acciattack_skill.create.m.Description
    {
        en = "Attack the target with melee weapon. Hit chance is reversed so the attack must miss to deal damage. (Melee Skill)\n[color=#8f1e1e]Requirements:[/color] Melee Weapon"
        es = ""
    }
    // context: sb_acciattack_skill.getTooltip.ret.push().text
    {
        // text = "Two-Handed Melee Weapon: [color=" + this.Const.UI.Color.PositiveValue + "]130%[/color] Damage,\nOne-Handed Melee Weapon: [color=" + this.Const.UI.Color.PositiveValue + "]190%[/color] Damage"
        mode = "pattern"
        en = "Two-Handed Melee Weapon: [color=<this.Const.UI.Color.PositiveValue>]130%[/color] Damage,\nOne-Handed Melee Weapon: [color=<this.Const.UI.Color.PositiveValue>]190%[/color] Damage"
        es = ""
    }
    // FILE: scripts\skills\actives\sb_acidbomb_skill.nut
    // context: sb_acidbomb_skill.create.m.Name
    {
        en = "2. Acid Grenade"
        es = ""
    }
    // context: sb_acidbomb_skill.create.m.Description
    {
        en = "Throws an acid grenade at the target area, corroding armor and helmet. \n[color=#8f1e1e]Requirements:[/color] 199 Crowns"
        es = ""
    }
    // en = "Has a range of <v:int_tag> tiles"
    // en base_es
    // context: sb_acidbomb_skill.getTooltip.ret.push().text
    {
        // text = "Damage: [color=" + this.Const.UI.Color.PositiveValue + "]30~90[/color]"
        mode = "pattern"
        en = "Damage: [color=<this.Const.UI.Color.PositiveValue>]30~90[/color]"
        es = ""
    }
    // context: sb_acidbomb_skill.getTooltip.ret.push().text
    {
        // text = "Cooldown : 8 turn \nCooldown left: [color=#8f1e1e]" + this.Math.max(0, (this.m.Cooldown - this.m.Skillcool)) + "[/color] turn"
        mode = "pattern"
        en = "Cooldown : 8 turn \nCooldown left: [color=#8f1e1e]<this.Math.max(0, this.m.Cooldown-this.m.Skillcool)>[/color] turn"
        es = ""
    }
    // context: sb_acidbomb_skill.getTooltip.ret.push().text
    {
        // text = "Own [color=#e6b71e]" + this.World.Assets.getMoney() + "[/color] crowns"
        mode = "pattern"
        en = "Own [color=#e6b71e]<this.World.Assets.getMoney()>[/color] crowns"
        es = ""
    }
    // FILE: scripts\skills\actives\sb_backstab_skill.nut
    // context: sb_backstab_skill.create.m.Name
    {
        en = "3. Backstab"
        es = ""
    }
    // context: sb_backstab_skill.create.m.Description
    {
        en = "Move behind the target to attack their head. Daze the target, even if it misses. (Melee Skill)\n[color=#8f1e1e]Requirements:[/color] Dagger"
        es = ""
    }
    // context: sb_backstab_skill.getTooltip.ret.push().text
    {
        en = "Has +10% chance to hit"
        es = ""
    }
    // context: sb_backstab_skill.getTooltip.ret.push().text
    {
        en = "+1 Bonus damage per round (Max at 51 rounds)"
        es = ""
    }
    // context: sb_backstab_skill.onKnockedDown.Time.scheduleEvent().Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(_tag.Target) + " dazed");
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(_tag.Target)> dazed"
        es = ""
    }
    // FILE: scripts\skills\actives\sb_beartrap_skill.nut
    // context: sb_beartrap_skill.create.m.Name
    {
        en = "4. Bear Trap"
        es = ""
    }
    // context: sb_beartrap_skill.create.m.Description
    {
        en = "Place a bear trap on an empty tile. The target who steps on the trap takes 70-90 armor-ignoring damage and is stunned. This damage permanently cripples enemies instead of killing them"
        es = ""
    }
    // context: sb_beartrap_skill.getTooltip.ret.push().text
    {
        // text = "Cooldown : 3 turn \nCooldown left: [color=#8f1e1e]" + this.Math.max(0, (this.m.Cooldown - this.m.Skillcool)) + "[/color] turn"
        mode = "pattern"
        en = "Cooldown : 3 turn \nCooldown left: [color=#8f1e1e]<this.Math.max(0, this.m.Cooldown-this.m.Skillcool)>[/color] turn"
        es = ""
    }
    // context: sb_beartrap_skill.onUse.p.Type
    {
        en = "Beartrap"
        es = ""
    }
    // context: sb_beartrap_skill.onUse.p.Tooltip
    {
        en = "Bear Trap is here, grants damage and stun effect."
        es = ""
    }
    // context: sb_beartrap_skill.onApplyMagicFire.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(_entity) + " loses HP.");
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(_entity)> loses HP."
        es = ""
    }
    // FILE: scripts\skills\actives\sb_bkcharge_skill.nut
    // context: sb_bkcharge_skill.create.m.Name
    {
        en = "5. Berserker Charge"
        es = ""
    }
    // context: sb_bkcharge_skill.create.m.Description
    {
        en = "Charges to the target tile, attacking enemies around the landing tile. Damaged enemies are staggered. (Melee Skill)"
        es = ""
    }
    // context: sb_bkcharge_skill.getTooltip.ret.push().text
    {
        en = "Relentless, Lone Wolf (perk) : +20 Damage"
        es = ""
    }
    // context: sb_bkcharge_skill.getTooltip.ret.push().text
    {
        // text = "Cooldown : 6 turn \nCooldown left: [color=#8f1e1e]" + this.Math.max(0, (this.m.Cooldown - this.m.Skillcool)) + "[/color] turn"
        mode = "pattern"
        en = "Cooldown : 6 turn \nCooldown left: [color=#8f1e1e]<this.Math.max(0, this.m.Cooldown-this.m.Skillcool)>[/color] turn"
        es = ""
    }
    // en = "<open:tag>Can not be used because this character is engaged in melee<close:tag>"
    // en base_es
    // FILE: scripts\skills\actives\sb_blackbomb_skill.nut
    // context: sb_blackbomb_skill.create.m.Name
    {
        en = "6. Black Magic Grenade"
        es = ""
    }
    // context: sb_blackbomb_skill.create.m.Description
    {
        en = "Throws a magic grenade that has a random negative effect on the target area. \n[color=#8f1e1e]Requirements:[/color] 199 Crowns"
        es = ""
    }
    // context: sb_blackbomb_skill.getTooltip.ret.push().text
    {
        en = "AOE Random Debuff"
        es = ""
    }
    // context: sb_blackbomb_skill.onApply.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(tg) + " loses HP.");
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(tg)> loses HP."
        es = ""
    }
    // FILE: scripts\skills\actives\sb_blessing_skill.nut
    // context: sb_blessing_skill.create.m.Name
    {
        en = "7. Blessing"
        es = ""
    }
    // context: sb_blessing_skill.create.m.Description
    {
        en = "Gives various beneficial effects to the target"
        es = ""
    }
    // context: sb_blessing_skill.getTooltip.ret.push().text
    {
        en = "+2 AP, 30% Less damage taken next, +30% Next attack damage. (If multiple targets are hit, only the first one will receive increased damage. If the attack misses, the effect is wasted)"
        es = ""
    }
    // context: sb_blessing_skill.getTooltip.ret.push().text
    {
        // text = "Cooldown: 5 turn \nCooldown left: [color=#8f1e1e]" + this.Math.max(0, (this.m.Cooldown - this.m.Skillcool)) + "[/color] turn"
        mode = "pattern"
        en = "Cooldown: 5 turn \nCooldown left: [color=#8f1e1e]<this.Math.max(0, this.m.Cooldown-this.m.Skillcool)>[/color] turn"
        es = ""
    }
    // FILE: scripts\skills\actives\sb_bloodletting_skill.nut
    // context: sb_bloodletting_skill.create.m.Name
    {
        en = "8. Bloodletting Therapy"
        es = ""
    }
    // context: sb_bloodletting_skill.create.m.Description
    {
        en = "Heals an ally using bloodletting therapy. This skill can also be used on oneself."
        es = ""
    }
    // context: sb_bloodletting_skill.getTooltip.ret.push().text
    {
        // text = "Restore [color=" + this.Const.UI.Color.PositiveValue + "]0~50[/color] health"
        mode = "pattern"
        en = "Restore [color=<this.Const.UI.Color.PositiveValue>]0~50[/color] health"
        es = ""
    }
    // context: sb_bloodletting_skill.getTooltip.ret.push().text
    {
        en = "Removes Poison / Drunk / Hangover effects. Gain a random damage Bleed effect."
        es = ""
    }
    // FILE: scripts\skills\actives\sb_bloodlust_skill.nut
    // context: sb_bloodlust_skill.create.m.Name
    {
        en = "9. Blood Lust"
        es = ""
    }
    // context: sb_bloodlust_skill.create.m.Description
    {
        // this.m.Description = "Increases combat power with blood lust. This skill can also be used on oneself. When casting a skill, the caster loses [color=" + this.Const.UI.Color.NegativeValue + "]10[/color] Health.";
        mode = "pattern"
        en = "Increases combat power with blood lust. This skill can also be used on oneself. When casting a skill, the caster loses [color=<this.Const.UI.Color.NegativeValue>]10[/color] Health."
        es = ""
    }
    // context: sb_bloodlust_skill.getTooltip.ret.text
    {
        // text = "[color=" + this.Const.UI.Color.PositiveValue + "]+20%[/color] Melee damage, [color=" + this.Const.UI.Color.PositiveValue + "]+5[/color] Melee skill"
        mode = "pattern"
        en = "[color=<this.Const.UI.Color.PositiveValue>]+20%[/color] Melee damage, [color=<this.Const.UI.Color.PositiveValue>]+5[/color] Melee skill"
        es = ""
    }
    // context: sb_bloodlust_skill.getTooltip.ret.text
    {
        en = "Lasts for 1 turns"
        es = ""
    }
    // context: sb_bloodlust_skill.getTooltip.ret.text
    {
        en = "Can only be used once per turn."
        es = ""
    }
    // FILE: scripts\skills\actives\sb_bribe_skill.nut
    // context: sb_bribe_skill.create.m.Name
    {
        en = "10. Bribe"
        es = ""
    }
    // context: sb_bribe_skill.create.m.Description
    {
        en = "Bribe the target enemy. Bribed target receives flee state, stun for 3 turns.\n[color=#8f1e1e]Requirements:[/color] 149 Crowns"
        es = ""
    }
    // context: sb_bribe_skill.getTooltip.ret.push().text
    {
        en = "[color=#135213]70%[/color] chance of success (The success rate decreases if the target's bravery is high)"
        es = ""
    }
    // context: sb_bribe_skill.onUse.Tactical.EventLog.logEx()
    {
        // this.Tactical.EventLog.logEx(this.Const.UI.getColorizedEntityName(target) + " A is bribed");
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(target)> A is bribed"
        es = ""
    }
    // context: sb_bribe_skill.onUse.Tactical.EventLog.logEx()
    {
        // this.Tactical.EventLog.logEx(this.Const.UI.getColorizedEntityName(target) + " A is not bribed");
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(target)> A is not bribed"
        es = ""
    }
    // FILE: scripts\skills\actives\sb_cannon_skill.nut
    // context: sb_cannon_skill.create.m.Name
    {
        en = "11. Cannon Barrage"
        es = ""
    }
    // context: sb_cannon_skill.create.m.Description
    {
        en = "After 3 turns, bombard the selected area. \n[color=#8f1e1e]Requirements:[/color] 199 Crowns"
        es = ""
    }
    // context: sb_cannon_skill.getTooltip.ret.push().text
    {
        // text = "Damage: [color=" + this.Const.UI.Color.PositiveValue + "]70 ~ 150[/color] (200% damage to armor)"
        mode = "pattern"
        en = "Damage: [color=<this.Const.UI.Color.PositiveValue>]70 ~ 150[/color] (200% damage to armor)"
        es = ""
    }
    // context: sb_cannon_skill.getTooltip.ret.push().text
    {
        // text = "Cooldown : 7 turn \nCooldown left: [color=#8f1e1e]" + this.Math.max(0, (this.m.Cooldown - this.m.Skillcool)) + "[/color] turn"
        mode = "pattern"
        en = "Cooldown : 7 turn \nCooldown left: [color=#8f1e1e]<this.Math.max(0, this.m.Cooldown-this.m.Skillcool)>[/color] turn"
        es = ""
    }
    // FILE: scripts\skills\actives\sb_chokentoss_skill.nut
    // context: sb_chokentoss_skill.create.m.Name
    {
        en = "12. Brute Toss"
        es = ""
    }
    // context: sb_chokentoss_skill.create.m.Description
    {
        en = "Throws the target to the designated tile, dealing damage. Always a 77% chance of success. Removes shieldwall / spearwall / riposte. (Takedown Skill)"
        es = ""
    }
    // context: sb_chokentoss_skill.getTooltip.ret.push().text
    {
        // text = "Has a range of " + this.getMaxRange() + " tiles (After Level 10 : Increased Max Range)"
        mode = "pattern"
        en = "Has a range of <this.getMaxRange()> tiles (After Level 10 : Increased Max Range)"
        es = ""
    }
    // context: sb_chokentoss_skill.getTooltip.ret.push().text
    {
        en = "Base Damage 30~150 (150% damage to armor, Max damage increases with the number of Takedown skills)"
        es = ""
    }
    // context: sb_chokentoss_skill.getTooltip.ret.push().text
    {
        // text = "[color=" + this.Const.UI.Color.NegativeValue + "]WARNING:[/color] This skill is removed at the end of the turn or when waiting."
        mode = "pattern"
        en = "[color=<this.Const.UI.Color.NegativeValue>]WARNING:[/color] This skill is removed at the end of the turn or when waiting."
        es = ""
    }
    // context: sb_chokentoss_skill.onUse.Tactical.EventLog.logEx()
    {
        // this.Tactical.EventLog.logEx(this.Const.UI.getColorizedEntityName(_user) + " uses " + this.getName() + " on " + this.Const.UI.getColorizedEntityName(target) + ", but misses");
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(_user)> uses <this.getName()> on <this.Const.UI.getColorizedEntityName(target)>, but misses"
        es = ""
    }
    // context: sb_chokentoss_skill.onUse.Tactical.EventLog.logEx()
    {
        // this.Tactical.EventLog.logEx(this.Const.UI.getColorizedEntityName(_user) + " uses " + this.getName() + " on " + this.Const.UI.getColorizedEntityName(target));
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(_user)> uses <this.getName()> on <this.Const.UI.getColorizedEntityName(target)>"
        es = ""
    }
    // context: sb_chokentoss_skill.onUse.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(_user) + " threw " + this.Const.UI.getColorizedEntityName(target));
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(_user)> threw <this.Const.UI.getColorizedEntityName(target)>"
        es = ""
    }
    // FILE: scripts\skills\actives\sb_command_skill.nut
    // context: sb_command_skill.create.m.Name
    {
        en = "13. Battle Command"
        es = ""
    }
    // context: sb_command_skill.create.m.Description
    {
        en = "Give tactical orders to all allies to prepare for enemy attacks."
        es = ""
    }
    // context: sb_command_skill.getTooltip.ret.push().text
    {
        en = "Command all allies to use Shield Wall, Spear Wall, and Riposte"
        es = ""
    }
    // FILE: scripts\skills\actives\sb_concent_skill.nut
    // context: sb_concent_skill.create.m.Name
    {
        en = "14. Concentration"
        es = ""
    }
    // context: sb_concent_skill.create.m.Description
    {
        en = "Use all AP this turn. Gain beneficial buffs until the next turn."
        es = ""
    }
    // context: sb_concent_skill.getTooltip.ret.push().text
    {
        en = "+50% Damage. +20 Melee skill. +20 Ranged skill. -50% Skill fatigue cost. Removed fatigue penalty from enemy attacks."
        es = ""
    }
    // context: sb_concent_skill.getTooltip.ret.push().text
    {
        // text = "Cooldown: 4 turn \nCooldown left: [color=#8f1e1e]" + this.Math.max(0, (this.m.Cooldown - this.m.Skillcool)) + "[/color] turn"
        mode = "pattern"
        en = "Cooldown: 4 turn \nCooldown left: [color=#8f1e1e]<this.Math.max(0, this.m.Cooldown-this.m.Skillcool)>[/color] turn"
        es = ""
    }
    // FILE: scripts\skills\actives\sb_cqcthrowing_skill.nut
    // context: sb_cqcthrowing_skill.create.m.Name
    {
        en = "15. Perfect Aimed Throw"
        es = ""
    }
    // context: sb_cqcthrowing_skill.create.m.Description
    {
        en = "Deals powerful damage to an enemy located 3 tiles away. (Ranged Skill)\n[color=#8f1e1e]Requirements:[/color] Javelin / Throwing Axe / Throwing Spear / Staff Sling / Spiked Bolas"
        es = ""
    }
    // context: sb_cqcthrowing_skill.getTooltip.ret.push().text
    {
        en = "Throwing Mastery : +20% Hit Chance"
        es = ""
    }
    // context: sb_cqcthrowing_skill.getTooltip.ret.push().text
    {
        // text = "Has [color=#135213]" + ammo + "[/color] throwing weapons left"
        mode = "pattern"
        en = "Has [color=#135213]<ammo>[/color] throwing weapons left"
        es = ""
    }
    // context: sb_cqcthrowing_skill.getTooltip.ret.push().text
    {
        en = "[color=#8f1e1e]No throwing weapons left[/color]"
        es = ""
    }
    // FILE: scripts\skills\actives\sb_cure_skill.nut
    // context: sb_cure_skill.create.m.Name
    {
        en = "16. Battle Cure"
        es = ""
    }
    // context: sb_cure_skill.create.m.Description
    {
        en = "Removes various negative effects inflicted in battle. \n[color=#8f1e1e]Requirements:[/color] 99 Crowns"
        es = ""
    }
    // context: sb_cure_skill.getTooltip.ret.push().text
    {
        en = "Bandages and Antidote in bag : Using both items. Heal 50 HP. Reduce 50 fatigue. Removes Semi/Temporary Injuries. Immunity to Poison and Bleeding for 3~5 turns"
        es = ""
    }
    // context: sb_cure_skill.onUse.Tactical.EventLog.logEx()
    {
        // this.Tactical.EventLog.logEx(this.Const.UI.getColorizedEntityName(_user) + " uses " + this.getName() + " on " + this.Const.UI.getColorizedEntityName(_targetTile.getEntity()));
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(_user)> uses <this.getName()> on <this.Const.UI.getColorizedEntityName(_targetTile.getEntity())>"
        es = ""
    }
    // FILE: scripts\skills\actives\sb_demon_skill.nut
    // context: sb_demon_skill.create.m.Name
    {
        en = "17. Demonize"
        es = ""
    }
    // context: sb_demon_skill.create.m.Description
    {
        en = "Gains great power through evil sorcery. But it could come with a terrible cost."
        es = ""
    }
    // context: sb_demon_skill.getTooltip.ret.push().text
    {
        en = "+100 HP. +50% damage. Reaches full condition. The armor and helm drop, remaining durability forms living armor."
        es = ""
    }
    // context: sb_demon_skill.getTooltip.ret.push().text
    {
        en = "When you have Unspeakable Ritual(73) skill : Further increases the damage of this skill."
        es = ""
    }
    // context: sb_demon_skill.getTooltip.ret.push().text
    {
        // text = "This skill is used by selecting self as a target. [color=" + this.Const.UI.Color.NegativeValue + "]Terrible things can happen to this character after a battle[/color]"
        mode = "pattern"
        en = "This skill is used by selecting self as a target. [color=<this.Const.UI.Color.NegativeValue>]Terrible things can happen to this character after a battle[/color]"
        es = ""
    }
    // FILE: scripts\skills\actives\sb_devablow_skill.nut
    // context: sb_devablow_skill.create.m.Name
    {
        en = "18. Devastating Blow"
        es = ""
    }
    // context: sb_devablow_skill.create.m.Description
    {
        en = "Use a powerful strike with a melee weapon. It puts a lot of strain on the weapon. (Melee Skill)\n[color=#8f1e1e]Requirements:[/color] Melee Weapon"
        es = ""
    }
    // context: sb_devablow_skill.getTooltip.ret.push().text
    {
        // text = "Two-Handed Melee Weapon: [color=" + this.Const.UI.Color.PositiveValue + "]200%[/color] Damage, \nOne-Handed Melee Weapon: [color=" + this.Const.UI.Color.PositiveValue + "]300%[/color] Damage"
        mode = "pattern"
        en = "Two-Handed Melee Weapon: [color=<this.Const.UI.Color.PositiveValue>]200%[/color] Damage, \nOne-Handed Melee Weapon: [color=<this.Const.UI.Color.PositiveValue>]300%[/color] Damage"
        es = ""
    }
    // context: sb_devablow_skill.getTooltip.ret.push().text
    {
        en = "50% chance to disarm the target on hit."
        es = ""
    }
    // context: sb_devablow_skill.getTooltip.ret.push().text
    {
        // text = "[color=" + this.Const.UI.Color.NegativeValue + "]WARNING:[/color] Uses 30% of max weapon durability. Cannot be used if current durability is 10 or less."
        mode = "pattern"
        en = "[color=<this.Const.UI.Color.NegativeValue>]WARNING:[/color] Uses 30% of max weapon durability. Cannot be used if current durability is 10 or less."
        es = ""
    }
    // context: sb_devablow_skill.onUse.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(_user) + " has disarmed " + this.Const.UI.getColorizedEntityName(target) + " for one turn");
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(_user)> has disarmed <this.Const.UI.getColorizedEntityName(target)> for one turn"
        es = ""
    }
    // FILE: scripts\skills\actives\sb_drainblood_skill.nut
    // context: sb_drainblood_skill.create.m.Name
    {
        en = "19. Drain Blood"
        es = ""
    }
    // context: sb_drainblood_skill.create.m.Description
    {
        en = "Cast on a bleeding target to deal damage and restore the caster's fatigue. This effect is enhanced by stacks of bleeding on the target."
        es = ""
    }
    // context: sb_drainblood_skill.getTooltip.ret.push().text
    {
        en = "Inflicts 30 damage per stack of bleeding and restores 15 fatigue to the caster"
        es = ""
    }
    // context: sb_drainblood_skill.getTooltip.ret.push().text
    {
        // text = "Cooldown: 2 turn \nCooldown left: [color=#8f1e1e]" + this.Math.max(0, (this.m.Cooldown - this.m.Skillcool)) + "[/color] turn"
        mode = "pattern"
        en = "Cooldown: 2 turn \nCooldown left: [color=#8f1e1e]<this.Math.max(0, this.m.Cooldown-this.m.Skillcool)>[/color] turn"
        es = ""
    }
    // FILE: scripts\skills\actives\sb_earthquake_skill.nut
    // context: sb_earthquake_skill.create.m.Name
    {
        en = "20. Earthquake"
        es = ""
    }
    // context: sb_earthquake_skill.create.m.Description
    {
        en = "Shakes the ground with magic, inflicting negative effects on targets in the area. Has no effect on caster himself."
        es = ""
    }
    // context: sb_earthquake_skill.getTooltip.ret.push().text
    {
        en = "Negative effects: Staggered (-50% initiative), Expose Weakness (-10 defense, 2 turn), Morale Check (50% chance)"
        es = ""
    }
    // context: sb_earthquake_skill.getTooltip.ret.push().text
    {
        // text = "Cooldown: 7 turn \nCooldown left: [color=#8f1e1e]" + this.Math.max(0, (this.m.Cooldown - this.m.Skillcool)) + "[/color] turn"
        mode = "pattern"
        en = "Cooldown: 7 turn \nCooldown left: [color=#8f1e1e]<this.Math.max(0, this.m.Cooldown-this.m.Skillcool)>[/color] turn"
        es = ""
    }
    // FILE: scripts\skills\actives\sb_electric_skill.nut
    // context: sb_electric_skill.create.m.Name
    {
        en = "21. Electric Shock"
        es = ""
    }
    // context: sb_electric_skill.create.m.Description
    {
        en = "Deal electrical damage to the target and stun for 1 turn"
        es = ""
    }
    // context: sb_electric_skill.getTooltip.ret.push().text
    {
        en = "Targets with soaked or similar debuffs take 300% more damage."
        es = ""
    }
    // FILE: scripts\skills\actives\sb_feast_skill.nut
    // context: sb_feast_skill.create.m.Name
    {
        en = "22. Feast"
        es = ""
    }
    // context: sb_feast_skill.create.m.Description
    {
        en = "Feast on a corpse to regain health and reduce fatigue."
        es = ""
    }
    // context: sb_feast_skill.getTooltip.text
    {
        en = "Restore 25 Health and 25 Fatigue. Removes all temporary injuries"
        es = ""
    }
    // context: sb_feast_skill.getTooltip.text
    {
        en = "Can be used when there is a corpse on the caster's tile."
        es = ""
    }
    // FILE: scripts\skills\actives\sb_fireball_skill.nut
    // context: sb_fireball_skill.create.m.Name
    {
        en = "23. Fire Ball"
        es = ""
    }
    // context: sb_fireball_skill.create.m.Description
    {
        en = "Casts a powerful fireball spell that explodes at the target location. Can hit many targets. (Ranged Skill)"
        es = ""
    }
    // context: sb_fireball_skill.getTooltip.ret.push().text
    {
        en = "+9% Hit chance, Ignores obstacles, Can hit up to 4 targets, +2 Max damage per level"
        es = ""
    }
    // FILE: scripts\skills\actives\sb_firebomb_skill.nut
    // context: sb_firebomb_skill.create.m.Name
    {
        en = "24. Hellfire Grenade"
        es = ""
    }
    // context: sb_firebomb_skill.create.m.Description
    {
        en = "Throws a grenade that emits malicious magical flames, burning 7 tiles over 3 rounds. Burns away existing tile effects like Smoke or Miasma. This fire is stronger than normal flame, lasts longer, ignore fire immunity and burns all enemies and allies at the target location regardless. Anyone ending their turn inside the burning area will catch fire and take damage - friend and foe alike. \n[color=#8f1e1e]Requirements:[/color] 199 Crowns"
        es = ""
    }
    // context: sb_firebomb_skill.getTooltip.ret.push().text
    {
        en = "20~30 Damage per turn to both health and armor. (This damage permanently cripples enemies instead of killing them)"
        es = ""
    }
    // context: sb_firebomb_skill.onApply.p.Type
    {
        en = "Hellfire"
        es = ""
    }
    // context: sb_firebomb_skill.onApply.p.Tooltip
    {
        en = "Hellfire rages here, melting armor and flesh alike"
        es = ""
    }
    // FILE: scripts\skills\actives\sb_flamewave_skill.nut
    // context: sb_flamewave_skill.create.m.Name
    {
        en = "25. Flame Wave"
        es = ""
    }
    // context: sb_flamewave_skill.create.m.Description
    {
        en = "Burns and dazes multiple targets in a straight line. Can hit up to 5 targets. \n[color=#8f1e1e]Requirements:[/color] 199 Crowns"
        es = ""
    }
    // context: sb_flamewave_skill.applyEffectToTarget.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(_target) + " is dazed");
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(_target)> is dazed"
        es = ""
    }
    // FILE: scripts\skills\actives\sb_flingback_skill.nut
    // context: sb_flingback_skill.create.m.Name
    {
        en = "26. Fling Back"
        es = ""
    }
    // context: sb_flingback_skill.create.m.Description
    {
        en = "Throws the target behind the caster, dealing damage. The caster moves to the location where the target was originally. On hit, staggers the target and removes shieldwall / spearwall / riposte. (Melee, Takedown Skill)"
        es = ""
    }
    // context: sb_flingback_skill.getTooltip.ret.push().text
    {
        en = "+15% Additional hit chance, Max damage increases with the number of Takedown skills"
        es = ""
    }
    // context: sb_flingback_skill.getTooltip.ret.push().text
    {
        // text = "Cooldown: 3 turn \nCooldown left: [color=#8f1e1e]" + this.Math.max(0, (this.m.Cooldown - this.m.Skillcool)) + "[/color] turn"
        mode = "pattern"
        en = "Cooldown: 3 turn \nCooldown left: [color=#8f1e1e]<this.Math.max(0, this.m.Cooldown-this.m.Skillcool)>[/color] turn"
        es = ""
    }
    // FILE: scripts\skills\actives\sb_fonature_skill.nut
    // context: sb_fonature_skill.create.m.Name
    {
        en = "27. Force of Nature"
        es = ""
    }
    // context: sb_fonature_skill.create.m.Description
    {
        en = "Roots and damages the target with poisonous vines."
        es = ""
    }
    // FILE: scripts\skills\actives\sb_frenzy_skill.nut
    // context: sb_frenzy_skill.create.m.Name
    {
        en = "28. Wicked Frenzy"
        es = ""
    }
    // context: sb_frenzy_skill.create.m.Description
    {
        en = "Steals the power of your allies to strengthen yourself. This effect lasts until the end of the battle."
        es = ""
    }
    // context: sb_frenzy_skill.getTooltip.ret.push().text
    {
        en = "[color=#8f1e1e]Target ally[/color] : -50% to all stats. The morale status becomes 'Breaking'."
        es = ""
    }
    // context: sb_frenzy_skill.getTooltip.ret.push().text
    {
        en = "[color=#135213]Self[/color] : +15% to all stats. +30% Damage when attacking enemies within 1 tile."
        es = ""
    }
    // FILE: scripts\skills\actives\sb_frostblast_skill.nut
    // context: sb_frostblast_skill.create.m.Name
    {
        en = "29. Frost Blast"
        es = ""
    }
    // context: sb_frostblast_skill.create.m.Description
    {
        en = "Casts a powerful cold spell. The area affected by the skill turns into a snow tile, and units located at that point become cold. (Ranged Skill)"
        es = ""
    }
    // context: sb_frostblast_skill.getTooltip.ret.push().text
    {
        en = "+20% Hit chance, Ignores obstacles, Can hit up to 7 targets"
        es = ""
    }
    // context: sb_frostblast_skill.getTooltip.ret.push().text
    {
        en = "The targets become soaked and Chilled, taking damage based on the hit chance"
        es = ""
    }
    // context: sb_frostblast_skill.applyEffectToTargets.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(target) + " is soaked.");
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(target)> is soaked."
        es = ""
    }
    // FILE: scripts\skills\actives\sb_gale_skill.nut
    // context: sb_gale_skill.create.m.Name
    {
        en = "30. Gale Force"
        es = ""
    }
    // context: sb_gale_skill.create.m.Description
    {
        en = "A strong wind knocks the target back by 1–3 tiles and deals armor-ignoring damage. On hit, staggers the target and removes shieldwall / spearwall / riposte. (Ranged Skill)"
        es = ""
    }
    // context: sb_gale_skill.getTooltip.ret.push().text
    {
        en = "+11% Additional hit chance. Ignores obstacles and only attacks selected target."
        es = ""
    }
    // context: sb_gale_skill.getTooltip.ret.push().text
    {
        en = "Bullseye, Anticipation, Reach advantage, Taunt (perk) : +10 Damage"
        es = ""
    }
    // context: sb_gale_skill.onTargetHit.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(_targetEntity) + " was knocked back");
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(_targetEntity)> was knocked back"
        es = ""
    }
    // FILE: scripts\skills\actives\sb_great_skill.nut
    // context: sb_great_skill.create.m.Name
    {
        en = "31. Great Awakening"
        es = ""
    }
    // context: sb_great_skill.create.m.Description
    {
        en = "Use all AP this turn to activate Great Awakening next turn. While active, deal ranged skill damage to nearby enemies and halve skill AP costs. Once the effect ends, you cannot take action for 1 turn."
        es = ""
    }
    // context: sb_great_skill.getTooltip.ret.push().text
    {
        en = "Lone Wolf (perk) : Each perk increases the usage limit and range of this skill by +1."
        es = ""
    }
    // context: sb_great_skill.getTooltip.ret.push().text
    {
        // text = "Can be used [color=#8f1e1e]" + rr + "[/color] more times in this battle."
        mode = "pattern"
        en = "Can be used [color=#8f1e1e]<rr>[/color] more times in this battle."
        es = ""
    }
    // FILE: scripts\skills\actives\sb_headbutt_skill.nut
    // context: sb_headbutt_skill.create.m.Name
    {
        en = "32. Headbutt"
        es = ""
    }
    // context: sb_headbutt_skill.create.m.Description
    {
        en = "Deals damage to a single target. Always hit the head. (Melee Skill)"
        es = ""
    }
    // context: sb_headbutt_skill.getTooltip.ret.push().text
    {
        en = "Steel brow, Head hunter (perk) : +30 Damage"
        es = ""
    }
    // FILE: scripts\skills\actives\sb_heal_skill.nut
    // context: sb_heal_skill.create.m.Name
    {
        en = "33. Magical Healing"
        es = ""
    }
    // context: sb_heal_skill.create.m.Description
    {
        en = "Restores a friendly target's health, armor, and helmet."
        es = ""
    }
    // context: sb_heal_skill.getTooltip.ret.push().text
    {
        // text = "Restore [color=" + this.Const.UI.Color.PositiveValue + "]50 + (Caster\'s resolve x 0.5)[/color] health"
        mode = "pattern"
        en = "Restore [color=<this.Const.UI.Color.PositiveValue>]50 + (Caster's resolve x 0.5)[/color] health"
        es = ""
    }
    // context: sb_heal_skill.getTooltip.ret.push().text
    {
        // text = "Restore [color=" + this.Const.UI.Color.PositiveValue + "]80 + (Caster\'s resolve x 0.5)[/color] armor and helmet"
        mode = "pattern"
        en = "Restore [color=<this.Const.UI.Color.PositiveValue>]80 + (Caster's resolve x 0.5)[/color] armor and helmet"
        es = ""
    }
    // FILE: scripts\skills\actives\sb_hide_skill.nut
    // context: sb_hide_skill.create.m.Name
    {
        en = "34. Camouflage"
        es = ""
    }
    // context: sb_hide_skill.create.m.Description
    {
        en = "Creates a bush and hides at the current position. While hidden, deals 15% more damage and takes 15% less damage."
        es = ""
    }
    // FILE: scripts\skills\actives\sb_holyspear_skill.nut
    // context: sb_holyspear_skill.create.m.Name
    {
        en = "35. Holy Spear"
        es = ""
    }
    // context: sb_holyspear_skill.create.m.Description
    {
        en = "Throws a holy spear filled with divine magic power at the enemy. Damage is increased if there are many friendly characters with this skill near the caster. (Ranged Skill) (This skill can be learned by multiple mercenaries.)"
        es = ""
    }
    // context: sb_holyspear_skill.getTooltip.ret.push().text
    {
        en = "+20% Additional hit chance, -10% Hit chance per distance tile, Ignores obstacles and only attacks selected target."
        es = ""
    }
    // context: sb_holyspear_skill.getTooltip.ret.push().text
    {
        en = "Damage increases by +50 for each ally who has this skill within 3 tiles around the caster. (max +200)"
        es = ""
    }
    // FILE: scripts\skills\actives\sb_judo_skill.nut
    // context: sb_judo_skill.create.m.Name
    {
        en = "36. Judo Throw"
        es = ""
    }
    // context: sb_judo_skill.create.m.Description
    {
        en = "Throws the target behind the caster, dealing damage. Always 65% chance to hit. On hit, staggers the target and removes shieldwall / spearwall / riposte. (Melee, Takedown Skill)"
        es = ""
    }
    // context: sb_judo_skill.getTooltip.ret.push().text
    {
        en = "Max damage increases with the number of Takedown skills"
        es = ""
    }
    // FILE: scripts\skills\actives\sb_kick_skill.nut
    // context: sb_kick_skill.create.m.Name
    {
        en = "37. Kick"
        es = ""
    }
    // context: sb_kick_skill.create.m.Description
    {
        en = "Attacks the enemy with a kick. Duelist perks apply. Can hit the head. (Melee Skill)"
        es = ""
    }
    // context: sb_kick_skill.getTooltip.ret.push().text
    {
        en = "Relentless, Lone Wolf (perk) : +20 Max Damage"
        es = ""
    }
    // context: sb_kick_skill.getTooltip.ret.push().text
    {
        // text = "Cooldown: 1 turn \nCooldown left: [color=#8f1e1e]" + this.Math.max(0, (this.m.Cooldown - this.m.Skillcool)) + "[/color] turn"
        mode = "pattern"
        en = "Cooldown: 1 turn \nCooldown left: [color=#8f1e1e]<this.Math.max(0, this.m.Cooldown-this.m.Skillcool)>[/color] turn"
        es = ""
    }
    // FILE: scripts\skills\actives\sb_linebreaker_skill.nut
    // context: sb_linebreaker_skill.create.m.Name
    {
        en = "38. Line Breaker"
        es = ""
    }
    // context: sb_linebreaker_skill.create.m.Description
    {
        en = "Knock the target 1 tile back, dealing damage. The caster moves to the location where the target was originally. On hit, staggers the target and removes shieldwall / spearwall / riposte. (Melee, Takedown Skill)"
        es = ""
    }
    // context: sb_linebreaker_skill.onUse.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(_user) + " \'s skill didn\'t hit " + this.Const.UI.getColorizedEntityName(target));
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(_user)> 's skill didn't hit <this.Const.UI.getColorizedEntityName(target)>"
        es = ""
    }
    // FILE: scripts\skills\actives\sb_lute_skill.nut
    // context: sb_lute_skill.create.m.Name
    {
        en = "39. Magical Lute Song"
        es = ""
    }
    // context: sb_lute_skill.create.m.Description
    {
        en = "Sing a magical lute song to relieve the fatigue of allies. \n[color=#8f1e1e]Requirements:[/color] Lute"
        es = ""
    }
    // context: sb_lute_skill.getTooltip.ret.push().text
    {
        en = "Nearby allies within 3 tiles: -10 fatigue. (50% increased effectiveness if the caster is a 'Minstrel')"
        es = ""
    }
    // FILE: scripts\skills\actives\sb_manaforce_skill.nut
    // context: sb_manaforce_skill.create.m.Name
    {
        en = "40. Thunderstorm"
        es = ""
    }
    // context: sb_manaforce_skill.create.m.Description
    {
        en = "Inflicts ranged damage to enemies within 2 tiles around you. (Ranged Skill)"
        es = ""
    }
    // context: sb_manaforce_skill.getTooltip.ret.push().text
    {
        en = "+20% Hit chance, Ignores obstacles"
        es = ""
    }
    // context: sb_manaforce_skill.getTooltip.ret.push().text
    {
        en = "Targets with soaked or similar debuffs take 50% more damage."
        es = ""
    }
    // FILE: scripts\skills\actives\sb_march_skill.nut
    // context: sb_march_skill.create.m.Name
    {
        en = "41. Forced March"
        es = ""
    }
    // context: sb_march_skill.create.m.Description
    {
        en = "When not in melee combat, move 1 tile without using AP."
        es = ""
    }
    // FILE: scripts\skills\actives\sb_mark_skill.nut
    // context: sb_mark_skill.create.m.Name
    {
        en = "42. Mark"
        es = ""
    }
    // context: sb_mark_skill.create.m.Description
    {
        en = "Inflicts Expose Weakness on the target. Reduces Melee and Ranged Defense by 20 for 3 turns."
        es = ""
    }
    // context: sb_mark_skill.getTooltip.ret.push().text
    {
        en = "+10 Defense reduction per specific perk: #Resilient, #Steel brow, #Backstabber, #Anticipation, #Relentless, #Taunt, #Reach advantage, #Overwhelm, #Lone Wolf, #Head hunter"
        es = ""
    }
    // FILE: scripts\skills\actives\sb_miracle_skill.nut
    // context: sb_miracle_skill.create.m.Name
    {
        en = "43. Miracle"
        es = ""
    }
    // context: sb_miracle_skill.create.m.Description
    {
        en = "Heal and lower fatigue nearby allies. No effect on self"
        es = ""
    }
    // context: sb_miracle_skill.getTooltip.ret.push().text
    {
        en = "This skill affects allies within 2 tiles."
        es = ""
    }
    // context: sb_miracle_skill.getTooltip.ret.push().text
    {
        // text = "Restore [color=" + this.Const.UI.Color.PositiveValue + "]20[/color] health and reduce fatigue"
        mode = "pattern"
        en = "Restore [color=<this.Const.UI.Color.PositiveValue>]20[/color] health and reduce fatigue"
        es = ""
    }
    // context: sb_miracle_skill.getTooltip.ret.push().text
    {
        en = "Usable 1x per battle"
        es = ""
    }
    // FILE: scripts\skills\actives\sb_moneysteal_skill.nut
    // context: sb_moneysteal_skill.create.m.Name
    {
        en = "44. Stealing"
        es = ""
    }
    // context: sb_moneysteal_skill.create.m.Description
    {
        en = "Steals random crowns and dazes the target."
        es = ""
    }
    // context: sb_moneysteal_skill.onUse.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(_user) + " stole " + rr + " crowns");
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(_user)> stole <rr> crowns"
        es = ""
    }
    // context: sb_moneysteal_skill.onUse.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(target) + " is dazed");
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(target)> is dazed"
        es = ""
    }
    // FILE: scripts\skills\actives\sb_multishot_skill.nut
    // context: sb_multishot_skill.create.m.Name
    {
        en = "45. Multi Shot"
        es = ""
    }
    // context: sb_multishot_skill.create.m.Description
    {
        en = "Shoots arrows at up to 3 targets. (Ranged Skill)\n[color=#8f1e1e]Requirements:[/color] Bow or Crossbow"
        es = ""
    }
    // en = "Shot"
    // en base_es
    // context: sb_multishot_skill.getTooltip.ret.push().text
    {
        en = "Has +5% chance to hit, and -3% per tile of distance"
        es = ""
    }
    // context: sb_multishot_skill.getTooltip.ret.push().text
    {
        en = "+10% Damage. -4 AP cost when using a bow"
        es = ""
    }
    // FILE: scripts\skills\actives\sb_penshot_skill.nut
    // context: sb_penshot_skill.create.m.Name
    {
        en = "46. Penetrating Shot"
        es = ""
    }
    // context: sb_penshot_skill.create.m.Description
    {
        en = "Penetrates the target with a powerful shot. Attacks up to 2 additional targets in a line behind the target. (Ranged Skill)\n[color=#8f1e1e]Requirements:[/color] Bow or Crossbow"
        es = ""
    }
    // context: sb_penshot_skill.getTooltip.ret.push().text
    {
        en = "+10% Damage. 5 Bleeding damage (2 turns). -4 AP cost when using a bow"
        es = ""
    }
    // FILE: scripts\skills\actives\sb_pincer_skill.nut
    // context: sb_pincer_skill.create.m.Name
    {
        en = "47. Surrounding Strike"
        es = ""
    }
    // context: sb_pincer_skill.create.m.Description
    {
        en = "Deals a powerful attack when at least 3 your allies are within 1 tile of the target.  (Melee Skill)\n[color=#8f1e1e]Requirements:[/color] Melee Weapon"
        es = ""
    }
    // en = "Has <v:val_tag> chance to hit"
    // en base_es
    // FILE: scripts\skills\actives\sb_pull2_skill.nut
    // context: sb_pull2_skill.create.m.Name
    {
        en = "49. Abyssal Grab"
        es = ""
    }
    // context: sb_pull2_skill.create.m.Description
    {
        en = "Pulls a distant enemy target towards you and binds it with tentacles."
        es = ""
    }
    // context: sb_pull2_skill.getTooltip.ret.push().text
    {
        en = "Effect on target: Unable to move. Removes shieldwall / spearwall / riposte. -50% Melee and Ranged Defense. -70% Hit chance against enemies. Takes 10 ~ 15 damage per turn. (This damage permanently cripples enemies instead of killing them)"
        es = ""
    }
    // FILE: scripts\skills\actives\sb_pull_skill.nut
    // context: sb_pull_skill.create.m.Name
    {
        en = "48. Telekinetic Explosion"
        es = ""
    }
    // context: sb_pull_skill.create.m.Description
    {
        en = "Inflicts 33 fatigue to targets in the target area and pushes them out of the center. Staggers the targets and removes shieldwall / spearwall / riposte."
        es = ""
    }
    // FILE: scripts\skills\actives\sb_puri_skill.nut
    // context: sb_puri_skill.create.m.Name
    {
        en = "50. Purifying Flame"
        es = ""
    }
    // context: sb_puri_skill.create.m.Description
    {
        en = "Cast a spell that exterminate undead in a wide area in front. Only affects enemy undead targets."
        es = ""
    }
    // context: sb_puri_skill.getTooltip.ret.push().text
    {
        en = "-9 Permanently reduce melee and ranged defense (100% chance)"
        es = ""
    }
    // context: sb_puri_skill.getTooltip.ret.push().text
    {
        en = "20~60 Armor ignoring damage (65% chance)"
        es = ""
    }
    // FILE: scripts\skills\actives\sb_rain_skill.nut
    // context: sb_rain_skill.create.m.Name
    {
        en = "51. Extreme Weather"
        es = ""
    }
    // context: sb_rain_skill.create.m.Description
    {
        en = "Causes abnormal weather, reduces the melee skills, ranged skills, melee defense, and ranged defense of all enemies on the battlefield by -5. \n[color=#8f1e1e]Requirements:[/color] 199 Crowns"
        es = ""
    }
    // FILE: scripts\skills\actives\sb_revel_skill.nut
    // context: sb_revel_skill.create.m.Name
    {
        en = "52. Courage Boost"
        es = ""
    }
    // context: sb_revel_skill.create.m.Description
    {
        en = "Increases the target's morale to the maximum and decreases fatigue by 30. Can be used on allies."
        es = ""
    }
    // context: sb_revel_skill.getTooltip.ret.push().text
    {
        en = "Taunt, Fortified Mind, Rally The Troops (perk) : Each perk increases the usage limit and range of this skill by +1."
        es = ""
    }
    // FILE: scripts\skills\actives\sb_rock_skill.nut
    // context: sb_rock_skill.create.m.Name
    {
        en = "53. Boulder Throw"
        es = ""
    }
    // context: sb_rock_skill.create.m.Description
    {
        en = "Throws a huge boulder at an enemy, dealing damage. Ranged damage type. Duelist perks apply. Can hit the head. (Ranged Skill)"
        es = ""
    }
    // context: sb_rock_skill.getTooltip.ret.push().text
    {
        en = "Hit chance is determined by the higher of the melee and ranged skills. -4% per tile of distance"
        es = ""
    }
    // context: sb_rock_skill.getTooltip.ret.push().text
    {
        en = "Targets with a shield will always be hit. (10~50 damage to shields)"
        es = ""
    }
    // en = "<user:str_tag> has destroyed <entity:str_tag>'s shield"
    // en base_es
    // en = "<actor:str_tag>'s shield is hit for [b]<dmg:int>[/b] damage"
    // en base_es
    // FILE: scripts\skills\actives\sb_sand_skill.nut
    // context: sb_sand_skill.create.m.Name
    {
        en = "54. Throw Dirt"
        es = ""
    }
    // context: sb_sand_skill.create.m.Description
    {
        en = "Throws dirt at the target, reducing attack power and initiative."
        es = ""
    }
    // context: sb_sand_skill.getTooltip.ret.push().text
    {
        en = "On Hit (71% chance): Target gains Distracted effect (-35% Damage, -35% Initiative, 1 Turn)"
        es = ""
    }
    // context: sb_sand_skill.getTooltip.ret.push().text
    {
        en = "Backstabber (perk) : This skill always succeeds."
        es = ""
    }
    // en = "<user:str_tag> throws dirt in <entity:str_tag>'s face to distract them"
    // en base_es
    // FILE: scripts\skills\actives\sb_scream_skill.nut
    // context: sb_scream_skill.create.m.Name
    {
        en = "55. Banshee Scream"
        es = ""
    }
    // context: sb_scream_skill.create.m.Description
    {
        en = "Inflicts Expose Weakness on targets in a wide area in front. Reduces Melee and Ranged Defense by 10 for 2 turns."
        es = ""
    }
    // context: sb_scream_skill.getTooltip.ret.push().text
    {
        en = "If the target's Melee or Ranged Defense is below 0 : 111 Piercing Damage, Horrified debuff"
        es = ""
    }
    // FILE: scripts\skills\actives\sb_sguard_skill.nut
    // context: sb_sguard_skill.create.m.Name
    {
        en = "56. Shield Guard"
        es = ""
    }
    // context: sb_sguard_skill.create.m.Description
    {
        en = "Reduces damage received by the target by 99% this turn. The caster loses 25% of current shield durability. This skill can also be used on oneself.\n[color=#8f1e1e]Requirements:[/color] Shield"
        es = ""
    }
    // context: sb_sguard_skill.getTooltip.ret.push().text
    {
        en = "Cannot be used if the shield's durability is 5 or less"
        es = ""
    }
    // FILE: scripts\skills\actives\sb_shadowwalk_skill.nut
    // context: sb_shadowwalk_skill.create.m.Name
    {
        en = "57. Shadow Walk"
        es = ""
    }
    // context: sb_shadowwalk_skill.create.m.Description
    {
        en = "Ignore zone of control and teleports to the target tile."
        es = ""
    }
    // context: sb_shadowwalk_skill.getTooltip.ret.push().text
    {
        // text = "Reach Advantage (perk) : Increases the range of this skill by +2. (Current range " + this.getMaxRange() + " tiles)"
        mode = "pattern"
        en = "Reach Advantage (perk) : Increases the range of this skill by +2. (Current range <this.getMaxRange()> tiles)"
        es = ""
    }
    // context: sb_shadowwalk_skill.getTooltip.ret.push().text
    {
        // text = "Cooldown: 6 turn \nCooldown left: [color=#8f1e1e]" + this.Math.max(0, (this.m.Cooldown - this.m.Skillcool)) + "[/color] turn"
        mode = "pattern"
        en = "Cooldown: 6 turn \nCooldown left: [color=#8f1e1e]<this.Math.max(0, this.m.Cooldown-this.m.Skillcool)>[/color] turn"
        es = ""
    }
    // FILE: scripts\skills\actives\sb_shieldbash_skill.nut
    // context: sb_shieldbash_skill.create.m.Name
    {
        en = "58. Shield Bash"
        es = ""
    }
    // context: sb_shieldbash_skill.create.m.Description
    {
        en = "Attack the target with a shield. \n[color=#8f1e1e]Requirements:[/color] Shield"
        es = ""
    }
    // context: sb_shieldbash_skill.getTooltip.ret.push().text
    {
        en = "Attack hit chance is always fixed at 65%"
        es = ""
    }
    // context: sb_shieldbash_skill.getTooltip.ret.push().text
    {
        // text = "Damage: [color=" + this.Const.UI.Color.PositiveValue + "]50% Max HP + 30[/color]"
        mode = "pattern"
        en = "Damage: [color=<this.Const.UI.Color.PositiveValue>]50% Max HP + 30[/color]"
        es = ""
    }
    // context: sb_shieldbash_skill.getTooltip.ret.push().text
    {
        en = "Removes Shieldwall, Spearwall and Riposte (100% chance to trigger)"
        es = ""
    }
    // FILE: scripts\skills\actives\sb_shockwave_skill.nut
    // context: sb_shockwave_skill.create.m.Name
    {
        en = "59. Shockwave"
        es = ""
    }
    // context: sb_shockwave_skill.create.m.Description
    {
        en = "Create a shockwave with weapon to attack targets in a straight line. Can hit up to 5 targets in a straight line. (Melee Skill)\n[color=#8f1e1e]Requirements:[/color] Melee Weapon"
        es = ""
    }
    // context: sb_shockwave_skill.getTooltip.ret.push().text
    {
        // text = "Two-Handed Melee Weapon: [color=" + this.Const.UI.Color.PositiveValue + "]110%[/color] Damage, \nOne-Handed Melee Weapon: [color=" + this.Const.UI.Color.PositiveValue + "]120%[/color] Damage"
        mode = "pattern"
        en = "Two-Handed Melee Weapon: [color=<this.Const.UI.Color.PositiveValue>]110%[/color] Damage, \nOne-Handed Melee Weapon: [color=<this.Const.UI.Color.PositiveValue>]120%[/color] Damage"
        es = ""
    }
    // FILE: scripts\skills\actives\sb_slander_skill.nut
    // context: sb_slander_skill.create.m.Name
    {
        en = "60. Cursed Words"
        es = ""
    }
    // context: sb_slander_skill.create.m.Description
    {
        en = "Reduces morale and dazes the target."
        es = ""
    }
    // FILE: scripts\skills\actives\sb_snake_skill.nut
    // context: sb_snake_skill.create.m.Name
    {
        en = "61. Serpent Bind"
        es = ""
    }
    // context: sb_snake_skill.create.m.Description
    {
        en = "Binds the caster and target to two giant serpents. If either the caster or the target becomes unbound, so will the other."
        es = ""
    }
    // FILE: scripts\skills\actives\sb_snow_skill.nut
    // context: sb_snow_skill.create.m.Name
    {
        en = "62. Double Edge"
        es = ""
    }
    // context: sb_snow_skill.create.m.Description
    {
        en = "Attack the target (25% chance), or attack self (25% chance), or both (50% chance). 100% chance to hit. \n[color=#8f1e1e]Requirements:[/color] Melee Weapon"
        es = ""
    }
    // context: sb_snow_skill.getTooltip.ret.push().text
    {
        en = "Resilient (perk) : This skill reduces damage by -70% when hitting self."
        es = ""
    }
    // context: sb_snow_skill.getTooltip.ret.push().text
    {
        // text = "Two-Handed Melee Weapon: [color=" + this.Const.UI.Color.PositiveValue + "]90%[/color] Damage,\nOne-Handed Melee Weapon: [color=" + this.Const.UI.Color.PositiveValue + "]140%[/color] Damage"
        mode = "pattern"
        en = "Two-Handed Melee Weapon: [color=<this.Const.UI.Color.PositiveValue>]90%[/color] Damage,\nOne-Handed Melee Weapon: [color=<this.Const.UI.Color.PositiveValue>]140%[/color] Damage"
        es = ""
    }
    // FILE: scripts\skills\actives\sb_stormfury_skill.nut
    // context: sb_stormfury_skill.create.m.Name
    {
        en = "63. Storm Fury"
        es = ""
    }
    // context: sb_stormfury_skill.create.m.Description
    {
        en = "Only attacks enemies within 1 tile. This skill always deals max damage. (Melee Skill)\n[color=#8f1e1e]Requirements:[/color] Melee Weapon"
        es = ""
    }
    // context: sb_stormfury_skill.getTooltip.ret.push().text
    {
        // text = "Two-Handed Melee Weapon: [color=" + this.Const.UI.Color.PositiveValue + "]110%[/color] Damage, \nOne-Handed Melee Weapon: [color=" + this.Const.UI.Color.PositiveValue + "]100%[/color] Damage"
        mode = "pattern"
        en = "Two-Handed Melee Weapon: [color=<this.Const.UI.Color.PositiveValue>]110%[/color] Damage, \nOne-Handed Melee Weapon: [color=<this.Const.UI.Color.PositiveValue>]100%[/color] Damage"
        es = ""
    }
    // FILE: scripts\skills\actives\sb_strike_skill.nut
    // context: sb_strike_skill.create.m.Name
    {
        en = "64. Fury Strike"
        es = ""
    }
    // context: sb_strike_skill.create.m.Description
    {
        en = "Uses 100 fury points to strike the target 3 times. (Melee Skill)\n[color=#8f1e1e]Requirements:[/color] Unarmed / Cestus"
        es = ""
    }
    // context: sb_strike_skill.getTooltip.ret.push().text
    {
        en = "[color=#135213]Passive:[/color] : Increased damage for Unarmed and Cestus. Extra damage if the Off-Hand, Head, and Body slots are empty."
        es = ""
    }
    // context: sb_strike_skill.getTooltip.ret.push().text
    {
        // text = "You gain fury points with Unarmed or Cestus attacks. (Currently [color=#8f1e1e]" + this.m.Skilltime + "[/color] points)"
        mode = "pattern"
        en = "You gain fury points with Unarmed or Cestus attacks. (Currently [color=#8f1e1e]<this.m.Skilltime>[/color] points)"
        es = ""
    }
    // FILE: scripts\skills\actives\sb_sumfiend_skill.nut
    // context: sb_sumfiend_skill.create.m.Name
    {
        en = "65. Summon Fiend"
        es = ""
    }
    // context: sb_sumfiend_skill.create.m.Description
    {
        en = "Summons a powerful monster for a limited time."
        es = ""
    }
    // context: sb_sumfiend_skill.getTooltip.ret.text
    {
        // text = "Cooldown : 8 turn (The summoned creature lasts for 8 turns) \nCooldown left: [color=#8f1e1e]" + this.Math.max(0, (this.m.Cooldown - this.m.Skillcool)) + "[/color] turn"
        mode = "pattern"
        en = "Cooldown : 8 turn (The summoned creature lasts for 8 turns) \nCooldown left: [color=#8f1e1e]<this.Math.max(0, this.m.Cooldown-this.m.Skillcool)>[/color] turn"
        es = ""
    }
    // context: sb_sumfiend_skill.getTooltip.ret.text
    {
        en = "When caster level is 10 or higher: +10 Damage, +10 Melee skill, +200 Health"
        es = ""
    }
    // context: sb_sumfiend_skill.onUse.entity.setName()
    {
        en = "Abyssal Fiend"
        es = ""
    }
    // FILE: scripts\skills\actives\sb_sumskel_skill.nut
    // context: sb_sumskel_skill.create.m.Name
    {
        en = "66. Raise Dead"
        es = ""
    }
    // context: sb_sumskel_skill.create.m.Description
    {
        en = "Resurrects a corpse as a skeleton minion. \n[color=#8f1e1e]Requirements:[/color] There must be a corpse at the target location."
        es = ""
    }
    // FILE: scripts\skills\actives\sb_sumwolf_skill.nut
    // context: sb_sumwolf_skill.create.m.Name
    {
        en = "67. Summon Spirit Wolf"
        es = ""
    }
    // context: sb_sumwolf_skill.create.m.Description
    {
        en = "Summon Spirit Wolf and send him charging into the enemy."
        es = ""
    }
    // context: sb_sumwolf_skill.getTooltip.ret.text
    {
        en = "When caster level is 10 or higher: +100% Damage, +10 Melee skill, +100 HP"
        es = ""
    }
    // context: sb_sumwolf_skill.onUse.entity.setName()
    {
        en = "Ancient Spirit Wolf"
        es = ""
    }
    // context: sb_sumwolf_skill.onUse.entity.setName()
    {
        en = "Spirit Wolf"
        es = ""
    }
    // FILE: scripts\skills\actives\sb_swap_skill.nut
    // context: sb_swap_skill.create.m.Name
    {
        en = "68. Forced Swap"
        es = ""
    }
    // context: sb_swap_skill.create.m.Description
    {
        en = "Switch positions with the enemy. Inflicts 15 fatigue. Attract the enemy's attention when using this skill. To use this skill, both you and the target must be free to move."
        es = ""
    }
    // context: sb_swap_skill.getTooltip.ret.push().text
    {
        // text = "Reach Advantage (perk) : Increases the range of this skill by +1. (Current range " + this.getMaxRange() + " tiles)"
        mode = "pattern"
        en = "Reach Advantage (perk) : Increases the range of this skill by +1. (Current range <this.getMaxRange()> tiles)"
        es = ""
    }
    // context: sb_swap_skill.getTooltip.ret.push().text
    {
        // text = "cooldown : 1 turn \nCooldown left: [color=#8f1e1e]" + this.Math.max(0, (this.m.Cooldown - this.m.Skillcool)) + "[/color] turn"
        mode = "pattern"
        en = "cooldown : 1 turn \nCooldown left: [color=#8f1e1e]<this.Math.max(0, this.m.Cooldown-this.m.Skillcool)>[/color] turn"
        es = ""
    }
    // en = "<open:tag>Can not be used while rooted<close:tag>"
    // en base_es
    // FILE: scripts\skills\actives\sb_sweep_skill.nut
    // context: sb_sweep_skill.create.m.Name
    {
        en = "69. Grappling"
        es = ""
    }
    // context: sb_sweep_skill.create.m.Description
    {
        en = "71% chance to inflict fatigue and disarm the target. (Takedown Skill)"
        es = ""
    }
    // context: sb_sweep_skill.getTooltip.ret.push().text
    {
        en = "Fatigue inflicted on the target increases with the number of Takedown skills. (Base 25)"
        es = ""
    }
    // FILE: scripts\skills\actives\sb_taichi_skill.nut
    // context: sb_taichi_skill.create.m.Name
    {
        en = "70. Tai Chi Weapon Form"
        es = ""
    }
    // context: sb_taichi_skill.create.m.Description
    {
        en = "Gain Riposte and Spearwall effects. Affected by Sword and Spear mastery. \n[color=#8f1e1e]Requirements:[/color] Melee Weapon"
        es = ""
    }
    // context: sb_taichi_skill.getTooltip.ret.push().text
    {
        en = "Anticipation (perk) : This skill reduces AP by -2."
        es = ""
    }
    // en = "<actor:str_tag> uses Riposte"
    // en base_es
    // en = "<actor:str_tag> uses Spearwall"
    // en base_es
    // FILE: scripts\skills\actives\sb_tieup_skill.nut
    // context: sb_tieup_skill.create.m.Name
    {
        en = "71. Silent Takedown"
        es = ""
    }
    // context: sb_tieup_skill.create.m.Description
    {
        en = "Put the enemy to sleep, inflict fatigue, and ensnare the target with a net to prevent movement. The net becomes more difficult for the target to break free from based on your current level. (Takedown Skill)"
        es = ""
    }
    // context: sb_tieup_skill.getTooltip.ret.push().text
    {
        en = "Fatigue inflicted on the target increases with the number of Takedown skills. (Base 6)"
        es = ""
    }
    // en = "<actor:str_tag> falls to sleep"
    // en base_es
    // FILE: scripts\skills\actives\sb_unlrage_skill.nut
    // context: sb_unlrage_skill.create.m.Name
    {
        en = "72. Unleash the Rage"
        es = ""
    }
    // context: sb_unlrage_skill.create.m.Description
    {
        en = "Releases inner rage, greatly increasing combat abilities."
        es = ""
    }
    // context: sb_unlrage_skill.getTooltip.ret.text
    {
        en = "+30% Damage, 30% Less damage taken"
        es = ""
    }
    // context: sb_unlrage_skill.getTooltip.ret.text
    {
        en = "Lasts for 3 turns"
        es = ""
    }
    // FILE: scripts\skills\actives\sb_warcrime_skill.nut
    // context: sb_warcrime_skill.create.m.Name
    {
        en = "73. Unspeakable Ritual"
        es = ""
    }
    // context: sb_warcrime_skill.create.m.Description
    {
        en = "Deals armor-ignoring damage equal to 50% of the target's currently accumulated fatigue. Can only be used against targets that have accumulated 30 or more fatigue. (Max damage: 500)"
        es = ""
    }
    // FILE: scripts\skills\actives\sb_warcry_skill.nut
    // context: sb_warcry_skill.create.m.Name
    {
        en = "74. Warcry"
        es = ""
    }
    // context: sb_warcry_skill.create.m.Description
    {
        en = "Let out a terrifying roar that negatively affects nearby enemies."
        es = ""
    }
    // context: sb_warcry_skill.getTooltip.ret.push().text
    {
        en = "Enemies within 2 tiles have their damage taken permanently increased by 20% and may have their morale reduced. This effect can stack. On enemies with exposed weaknesses, the effect is increased by 2.5 times."
        es = ""
    }
    // FILE: scripts\skills\actives\sb_waterbomb_skill.nut
    // context: sb_waterbomb_skill.create.m.Name
    {
        en = "75. Flood Bomb"
        es = ""
    }
    // context: sb_waterbomb_skill.create.m.Description
    {
        en = "Fills the 7 tiles containing the spot with a large amount of water, dealing damage and turning the terrain into a swamp. \n[color=#8f1e1e]Requirements:[/color] 199 Crowns"
        es = ""
    }
    // context: sb_waterbomb_skill.getTooltip.ret.push().text
    {
        en = "Soaks the targets and deals 10~70 Armor ignoring damage. (This damage permanently cripples enemies instead of killing them)"
        es = ""
    }
    // context: sb_waterbomb_skill.onUse.Time.scheduleEvent().Time.scheduleEvent().Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(target) + " is soaked and loses HP.");
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(target)> is soaked and loses HP."
        es = ""
    }
    // FILE: scripts\skills\actives\sb_whirlwind_skill.nut
    // context: sb_whirlwind_skill.create.m.Name
    {
        en = "76. Whirlwind Attack"
        es = ""
    }
    // context: sb_whirlwind_skill.create.m.Description
    {
        en = "Only attacks enemies within 2 tile. (Melee Skill)\n[color=#8f1e1e]Requirements:[/color] One-Handed Melee Weapon"
        es = ""
    }
    // context: sb_whirlwind_skill.getTooltip.ret.push().text
    {
        // text = "Damage: [color=" + this.Const.UI.Color.PositiveValue + "]110% current weapon damage[/color]"
        mode = "pattern"
        en = "Damage: [color=<this.Const.UI.Color.PositiveValue>]110% current weapon damage[/color]"
        es = ""
    }
    // FILE: scripts\skills\actives\sb_wolfride_skill.nut
    // context: sb_wolfride_skill.create.m.Name
    {
        en = "77. Riding a Giant Wolf"
        es = ""
    }
    // context: sb_wolfride_skill.create.m.Description
    {
        en = "Summon and ride a giant wolf."
        es = ""
    }
    // context: sb_wolfride_skill.getTooltip.ret.text
    {
        en = "Add a Bite skill, Movement costs 1 less AP, Causes no fatigue from movement, -7 Melee and Ranged Defense"
        es = ""
    }
    // context: sb_wolfride_skill.getTooltip.ret.text
    {
        en = "Lasts for 4 turns"
        es = ""
    }
    // FILE: scripts\skills\actives\sb_zeroshot_skill.nut
    // context: sb_zeroshot_skill.create.m.Name
    {
        en = "78. Point Blank Shot"
        es = ""
    }
    // context: sb_zeroshot_skill.create.m.Description
    {
        en = "Attacks enemies with extremely powerful close-range fire. The powerful recoil can knock back targets and yourself. Learning crossbow and firearms mastery reduces fatigue when using it. (Ranged Skill)\n[color=#8f1e1e]Requirements:[/color] Handgonne / Hextech Rifle"
        es = ""
    }
    // context: sb_zeroshot_skill.getTooltip.ret.push().text
    {
        en = "+35% Additional hit chance"
        es = ""
    }
    // context: sb_zeroshot_skill.getTooltip.ret.push().text
    {
        en = "+50% Damage"
        es = ""
    }
    // en = "Has <ammo:val_tag> shots left"
    // en base_es
    // en = "<open:tag>Needs a non-empty powder bag equipped<close:tag>"
    // en base_es
    // en = "<user:str_tag> has knocked back <target:str_tag>"
    // en base_es
    // FILE: scripts\skills\actives\sbp_agile_skill.nut
    // context: sbp_agile_skill.create.m.Name
    {
        en = "79. Agile Killer (passive)"
        es = ""
    }
    // context: sbp_agile_skill.create.m.Description
    {
        en = "If you are faster than the target when attacking, you gain +9 melee and ranged skills. If you are faster than the attacker when attacked, you gain +9 melee and ranged defense."
        es = ""
    }
    // FILE: scripts\skills\actives\sbp_allrounder_skill.nut
    // context: sbp_allrounder_skill.create.m.Name
    {
        en = "80. Transcendence"
        es = ""
    }
    // context: sbp_allrounder_skill.create.m.Description
    {
        en = "+2 All Stats. (This skill can be learned by multiple mercenaries.) (This skill can be learned multiple times.)"
        es = ""
    }
    // FILE: scripts\skills\actives\sbp_banner_skill.nut
    // context: sbp_banner_skill.create.m.Name
    {
        en = "81. Banner Lord (passive)"
        es = ""
    }
    // context: sbp_banner_skill.create.m.Description
    {
        en = "When you use the Battle Standard (banner item), you gain +20 Damage, +7 Melee Skill, +7 Melee Defense, +7 Ranged Defense"
        es = ""
    }
    // FILE: scripts\skills\actives\sbp_battletrance_skill.nut
    // context: sbp_battletrance_skill.create.m.Name
    {
        en = "82. Battle Trance (passive)"
        es = ""
    }
    // context: sbp_battletrance_skill.create.m.Description
    {
        en = "You become stronger after using a lot of fatigue."
        es = ""
    }
    // context: sbp_battletrance_skill.getTooltip.ret.push().text
    {
        en = "When the currently used fatigue is 80% or more of the total fatigue: +8 Melee Defense, +8 Ranged Defense"
        es = ""
    }
    // context: sbp_battletrance_skill.getTooltip.ret.push().text
    {
        en = "When remaining fatigue is 25 or less more: +8 Melee Skill, +8 Ranged Skill"
        es = ""
    }
    // FILE: scripts\skills\actives\sbp_beater_skill.nut
    // context: sbp_beater_skill.create.m.Name
    {
        en = "83. Vengeance (passive)"
        es = ""
    }
    // context: sbp_beater_skill.create.m.Description
    {
        en = "Once per turn, when this character successfully attacks or dodges, deals 5 damage. (This damage cannot kill the target)"
        es = ""
    }
    // context: sbp_beater_skill.onMissed.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(_attacker) + " takes 5 damage");
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(_attacker)> takes 5 damage"
        es = ""
    }
    // context: sbp_beater_skill.onTargetHit.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(_targetEntity) + " takes 5 damage");
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(_targetEntity)> takes 5 damage"
        es = ""
    }
    // FILE: scripts\skills\actives\sbp_challenger_skill.nut
    // context: sbp_challenger_skill.create.m.Name
    {
        en = "85. Challenger (passive)"
        es = ""
    }
    // context: sbp_challenger_skill.create.m.Description
    {
        en = "+50% Damage when surrounded by 3 or more enemies."
        es = ""
    }
    // FILE: scripts\skills\actives\sbp_counter_skill.nut
    // context: sbp_counter_skill.create.m.Name
    {
        en = "86. Adaptive Counter (passive)"
        es = ""
    }
    // context: sbp_counter_skill.create.m.Description
    {
        en = "Gain bonuses to Melee Skill and Ranged Skill equal to 0.6 for every point of Ranged Defense. (Max : 60)"
        es = ""
    }
    // FILE: scripts\skills\actives\sbp_desolator_skill.nut
    // context: sbp_desolator_skill.create.m.Name
    {
        en = "87. Desolator (passive)"
        es = ""
    }
    // context: sbp_desolator_skill.create.m.Description
    {
        en = "+20% AOE Damage with each following perk: \n#Crippling Strikes, #Executioner, #Fearsome"
        es = ""
    }
    // FILE: scripts\skills\actives\sbp_drunk_skill.nut
    // context: sbp_drunk_skill.create.m.Name
    {
        en = "88. Drunken Master (passive)"
        es = ""
    }
    // context: sbp_drunk_skill.create.m.Description
    {
        en = "Increased combat skills when drunk."
        es = ""
    }
    // context: sbp_drunk_skill.getTooltip.ret.push().text
    {
        en = "At the start of combat: If you do not have a weapon equipped, you will be Drunk."
        es = ""
    }
    // context: sbp_drunk_skill.getTooltip.ret.push().text
    {
        en = "When Drunk or Hangover : +55% Damage. 55% Less damage taken."
        es = ""
    }
    // FILE: scripts\skills\actives\sbp_goblin_skill.nut
    // context: sbp_goblin_skill.create.m.Name
    {
        en = "89. Goblin Weaponology (passive)"
        es = ""
    }
    // context: sbp_goblin_skill.create.m.Description
    {
        en = "When using the Goblin's named weapon: 50% chance to gain +100% Armor Penetration and +5 Melee Defense at the start of the turn (lasts 1 turn)"
        es = ""
    }
    // FILE: scripts\skills\actives\sbp_hardenskin_skill.nut
    // context: sbp_hardenskin_skill.create.m.Name
    {
        en = "90. Harden Skin (passive)"
        es = ""
    }
    // context: sbp_hardenskin_skill.create.m.Description
    {
        en = "By training the body to the extreme, one can become so invincible that even armor is not necessary"
        es = ""
    }
    // context: sbp_hardenskin_skill.getTooltip.ret.push().text
    {
        en = "When the head slot is empty: +12 Melee Skill, +12 Ranged Skill, +12 Melee Defense"
        es = ""
    }
    // context: sbp_hardenskin_skill.getTooltip.ret.push().text
    {
        en = "When the body slot is empty: +120 HP"
        es = ""
    }
    // context: sbp_hardenskin_skill.getTooltip.ret.push().text
    {
        en = "When the head and body slots are empty: No morale check triggered upon losing hitpoints"
        es = ""
    }
    // FILE: scripts\skills\actives\sbp_headcollector_skill.nut
    // context: sbp_headcollector_skill.create.m.Name
    {
        en = "91. Head Collector (passive)"
        es = ""
    }
    // context: sbp_headcollector_skill.create.m.Description
    {
        en = "+15% Chance to hit head. On hitting the head, restores 10 Fatigue."
        es = ""
    }
    // context: sbp_headcollector_skill.getTooltip.ret.push().text
    {
        en = "When you have Skull Surgery(105) skill : +10% Melee Damage."
        es = ""
    }
    // FILE: scripts\skills\actives\sbp_hunting_skill.nut
    // context: sbp_hunting_skill.create.m.Name
    {
        en = "92. Poor Man's Weapon (passive)"
        es = ""
    }
    // context: sbp_hunting_skill.create.m.Description
    {
        en = "Weapons priced at 900 crowns or below: +10 Melee and Ranged Skills. 50% chance to gain +10–200% Random Damage Bonus at the start of each turn."
        es = ""
    }
    // FILE: scripts\skills\actives\sbp_kensei_skill.nut
    // context: sbp_kensei_skill.create.m.Name
    {
        en = "93. Kensei (passive)"
        es = ""
    }
    // context: sbp_kensei_skill.create.m.Description
    {
        en = "Enhances the basic attack skill when using a sword. +20% Damage, +10% Armor Piercing."
        es = ""
    }
    // FILE: scripts\skills\actives\sbp_laststand_skill.nut
    // context: sbp_laststand_skill.create.m.Name
    {
        en = "94. Last Stand (passive)"
        es = ""
    }
    // context: sbp_laststand_skill.create.m.Description
    {
        en = "+70% damage increase when current morale status is 'Wavering' or 'Breaking'"
        es = ""
    }
    // FILE: scripts\skills\actives\sbp_lifestealer_skill.nut
    // context: sbp_lifestealer_skill.create.m.Name
    {
        en = "95. Lifestealer (passive)"
        es = ""
    }
    // context: sbp_lifestealer_skill.create.m.Description
    {
        en = "When attacking, 30% damage lifesteal on hit"
        es = ""
    }
    // FILE: scripts\skills\actives\sbp_manamt_skill.nut
    // context: sbp_manamt_skill.create.m.Name
    {
        en = "84. Mana Mastery (passive)"
        es = ""
    }
    // context: sbp_manamt_skill.create.m.Description
    {
        en = "Gain +0.8% Damage for every point of current Bravery above 50. (Max: +40%)"
        es = ""
    }
    // FILE: scripts\skills\actives\sbp_maso_skill.nut
    // context: sbp_maso_skill.create.m.Name
    {
        en = "96. Masochism (passive)"
        es = ""
    }
    // context: sbp_maso_skill.create.m.Description
    {
        en = "This character enjoys its own pain and becomes stronger as they take more damage."
        es = ""
    }
    // context: sbp_maso_skill.getTooltip.ret.push().text
    {
        en = "Your damage increases by up to 140% in proportion to your lost health"
        es = ""
    }
    // context: sbp_maso_skill.getTooltip.ret.push().text
    {
        en = "When you are bleeding: +5 Melee and Ranged skill"
        es = ""
    }
    // context: sbp_maso_skill.getTooltip.ret.push().text
    {
        en = "When your background is 'Flagellant': +5 Melee and Ranged skill"
        es = ""
    }
    // FILE: scripts\skills\actives\sbp_oddball_skill.nut
    // context: sbp_oddball_skill.create.m.Name
    {
        en = "97. Oddball (passive)"
        es = ""
    }
    // context: sbp_oddball_skill.create.m.Description
    {
        en = "+10% Damage per specific perk: \n#Resilient, #Steel brow, #Backstabber, #Anticipation, #Relentless, #Taunt, #Reach advantage, #Overwhelm, #Lone Wolf, #Head hunter"
        es = ""
    }
    // FILE: scripts\skills\actives\sbp_orc_skill.nut
    // context: sbp_orc_skill.create.m.Name
    {
        en = "98. Orc Weaponology (passive)"
        es = ""
    }
    // context: sbp_orc_skill.create.m.Description
    {
        en = "When using an Orc's weapon or shield: +8 Fatigue Recovery per turn"
        es = ""
    }
    // FILE: scripts\skills\actives\sbp_outsider_skill.nut
    // context: sbp_outsider_skill.create.m.Name
    {
        en = "99. Outsider (passive)"
        es = ""
    }
    // context: sbp_outsider_skill.create.m.Description
    {
        en = "With no ally within 2 tiles of distance, gain a +9 bonus to Melee Skill, Ranged Skill, Melee Defense, Ranged Defense, and Resolve."
        es = ""
    }
    // FILE: scripts\skills\actives\sbp_overwarmup_skill.nut
    // context: sbp_overwarmup_skill.create.m.Name
    {
        en = "100. Warm-up (passive)"
        es = ""
    }
    // context: sbp_overwarmup_skill.create.m.Description
    {
        en = "+5 All Stats. But unable to act for 1 turns at the start of battle."
        es = ""
    }
    // context: sbp_overwarmup_skill.getTooltip.ret.text
    {
        en = "Anticipation (perk) : Adds +5 to this skill's stat bonus."
        es = ""
    }
    // FILE: scripts\skills\actives\sbp_prudence_skill.nut
    // context: sbp_prudence_skill.create.m.Name
    {
        en = "101. Prudence (passive)"
        es = ""
    }
    // context: sbp_prudence_skill.create.m.Description
    {
        en = "This character decides every action carefully and remains cool-headed."
        es = ""
    }
    // context: sbp_prudence_skill.getTooltip.ret.push().text
    {
        en = "[color=#135213]+12[/color] Melee Defense"
        es = ""
    }
    // context: sbp_prudence_skill.getTooltip.ret.push().text
    {
        en = "When [color=#8f1e1e]Fleeing[/color] state: [color=#135213]71%[/color] chance become [color=#135213]Breaking[/color] state at start of turn"
        es = ""
    }
    // context: sbp_prudence_skill.getTooltip.ret.push().text
    {
        en = "[color=#8f1e1e]+1[/color] Additional Action Point per tile moved"
        es = ""
    }
    // FILE: scripts\skills\actives\sbp_rapid_skill.nut
    // context: sbp_rapid_skill.create.m.Name
    {
        en = "102. Rapid Reflexes (passive)"
        es = ""
    }
    // context: sbp_rapid_skill.create.m.Description
    {
        en = "+20 initiative. 20% Less damage taken"
        es = ""
    }
    // FILE: scripts\skills\actives\sbp_selfcare_skill.nut
    // context: sbp_selfcare_skill.create.m.Name
    {
        en = "103. Self Care (passive)"
        es = ""
    }
    // context: sbp_selfcare_skill.create.m.Description
    {
        en = "Fully restores own hitpoints and gear durability after combat."
        es = ""
    }
    // FILE: scripts\skills\actives\sbp_sharpshooter_skill.nut
    // context: sbp_sharpshooter_skill.create.m.Name
    {
        en = "104. Sharpshooter (passive)"
        es = ""
    }
    // context: sbp_sharpshooter_skill.create.m.Description
    {
        en = "+5 Damage per tile of distance to the target when using a Bow or Crossbow skill. Bullseye (perk) enhances this damage."
        es = ""
    }
    // FILE: scripts\skills\actives\sbp_skullsurgery_skill.nut
    // context: sbp_skullsurgery_skill.create.m.Name
    {
        en = "105. Skull Surgery (passive)"
        es = ""
    }
    // context: sbp_skullsurgery_skill.create.m.Description
    {
        en = "On hitting the head, 10 Piercing Damage and Exposed Weakness (-10 Defense for 2 turns). Triggers only once per turn."
        es = ""
    }
    // FILE: scripts\skills\actives\sbp_spear_skill.nut
    // context: sbp_spear_skill.create.m.Name
    {
        en = "106. Steel Thorn (passive)"
        es = ""
    }
    // context: sbp_spear_skill.create.m.Description
    {
        en = "+15 Melee Skill and Defense when the you have the 'Spear Wall' or 'Riposte' buff"
        es = ""
    }
    // FILE: scripts\skills\actives\sbp_veteran_skill.nut
    // context: sbp_veteran_skill.create.m.Name
    {
        en = "107. Veteran (passive)"
        es = ""
    }
    // context: sbp_veteran_skill.create.m.Description
    {
        en = "Melee and Ranged Skill increase by +1 for every 6 working days. (Max bonus 20)"
        es = ""
    }
    // context: sbp_veteran_skill.getTooltip.ret.push().text
    {
        // text = "Total working day: " + hire + " Day \nBonus: " + rr
        mode = "pattern"
        en = "Total working day: <hire> Day \nBonus: <rr>"
        es = ""
    }
    // FILE: scripts\skills\actives\sbq10p_bluff_skill.nut
    // context: sbq10p_bluff_skill.create.m.Name
    {
        en = "117. Tactical Bluff (passive)"
        es = ""
    }
    // context: sbq10p_bluff_skill.create.m.Description
    {
        en = "30% Less damage taken and +30 Resolve for the first 5 turns."
        es = ""
    }
    // FILE: scripts\skills\actives\sbq11_poking_skill.nut
    // context: sbq11_poking_skill.create.m.Name
    {
        en = "118. Poking"
        es = ""
    }
    // context: sbq11_poking_skill.create.m.Description
    {
        en = "A quick attack, with a random hit chance penalty applied in each battle. (Melee skill)\n[color=#8f1e1e]Requirements:[/color] One-Handed Dagger / One-Handed Sword / One-Handed Spear"
        es = ""
    }
    // en = "Stabbed"
    // en base_es
    // context: sbq11_poking_skill.getTooltip.ret.push().text
    {
        // text = "-" + this.m.Poke + "% Hit chance penalty"
        mode = "pattern"
        en = "-<this.m.Poke>% Hit chance penalty"
        es = ""
    }
    // FILE: scripts\skills\actives\sbq12_swipe_skill.nut
    // context: sbq12_swipe_skill.create.m.Name
    {
        en = "119. Spirit Swipe"
        es = ""
    }
    // context: sbq12_swipe_skill.create.m.Description
    {
        en = "Inflicts bleeding on enemies in the selected area, ignoring bleed immunity."
        es = ""
    }
    // context: sbq12_swipe_skill.getTooltip.ret.push().text
    {
        en = "Inflicts 10 bleeding damage per turn for 2 turns."
        es = ""
    }
    // FILE: scripts\skills\actives\sbq13p_rhythm_skill.nut
    // context: sbq13p_rhythm_skill.create.m.Name
    {
        en = "120. Combat Rhythm (passive)"
        es = ""
    }
    // context: sbq13p_rhythm_skill.create.m.Description
    {
        en = "Gain +35% damage every multiple of 3 turns."
        es = ""
    }
    // FILE: scripts\skills\actives\sbq14p_dgambler_skill.nut
    // context: sbq14p_dgambler_skill.create.m.Name
    {
        en = "121. Deadly Gambler (passive)"
        es = ""
    }
    // context: sbq14p_dgambler_skill.create.m.Description
    {
        en = "+25% Damage. -10 Melee and Ranged Skill."
        es = ""
    }
    // FILE: scripts\skills\actives\sbq15p_frontliner_skill.nut
    // context: sbq15p_frontliner_skill.create.m.Name
    {
        en = "122. Frontliner (passive)"
        es = ""
    }
    // context: sbq15p_frontliner_skill.create.m.Description
    {
        en = "+15% Damage when engaged in melee (in ZOC)"
        es = ""
    }
    // FILE: scripts\skills\actives\sbq16p_bsage_skill.nut
    // context: sbq16p_bsage_skill.create.m.Name
    {
        en = "123. Battle Sage (passive)"
        es = ""
    }
    // context: sbq16p_bsage_skill.create.m.Description
    {
        en = "When Resolve is 50 or higher, Melee and Ranged Skills gain a bonus. (Max : 36)"
        es = ""
    }
    // FILE: scripts\skills\actives\sbq17p_marksmanship_skill.nut
    // context: sbq17p_marksmanship_skill.create.m.Name
    {
        en = "124. Marksmanship (passive)"
        es = ""
    }
    // context: sbq17p_marksmanship_skill.create.m.Description
    {
        en = "+20% Ranged Damage"
        es = ""
    }
    // FILE: scripts\skills\actives\sbq18_mend_skill.nut
    // context: sbq18_mend_skill.create.m.Name
    {
        en = "125. Arcane Mend"
        es = ""
    }
    // context: sbq18_mend_skill.create.m.Description
    {
        en = "Restores a friendly target's equp"
        es = ""
    }
    // context: sbq18_mend_skill.getTooltip.ret.push().text
    {
        en = "Restores 150 Armor, 150 Helmet, 10 Weapon, and 10 Shield durability "
        es = ""
    }
    // FILE: scripts\skills\actives\sbq19_sumvenomorph_skill.nut
    // context: sbq19_sumvenomorph_skill.create.m.Name
    {
        en = "126. Summon Venomorph"
        es = ""
    }
    // context: sbq19_sumvenomorph_skill.create.m.Description
    {
        en = "Summon the ranged creature, Venomorph. Its attacks inflict Poisoned."
        es = ""
    }
    // context: sbq19_sumvenomorph_skill.getTooltip.ret.text
    {
        en = "When caster level is 10 or higher: +10 Damage, Inflict bleed, Gains a bonus to Hit Chance based on the summoner's Ranged Skill."
        es = ""
    }
    // context: sbq19_sumvenomorph_skill.onUse.entity.setName()
    {
        // entity.setName("Frenzied " + entity.getName());
        mode = "pattern"
        en = "Frenzied <entity.getName()>"
        es = ""
    }
    // FILE: scripts\skills\actives\sbq1_propaganda_skill.nut
    // context: sbq1_propaganda_skill.create.m.Name
    {
        en = "108. Propaganda"
        es = ""
    }
    // context: sbq1_propaganda_skill.create.m.Description
    {
        en = "Target an enemy or ally to gain distinct reputaion and renown effects (Active). Also, +50% Experience Gain (Passive)."
        es = ""
    }
    // context: sbq1_propaganda_skill.getTooltip.ret.push().text
    {
        en = "When used on yourself or an ally : +1~2 Reputation, +5 Renown"
        es = ""
    }
    // context: sbq1_propaganda_skill.getTooltip.ret.push().text
    {
        en = "When used on an enemy : -1~2 Reputation, +5 Renown"
        es = ""
    }
    // context: sbq1_propaganda_skill.getTooltip.ret.push().text
    {
        en = "Propaganda can be used once per battle, and recharges only after winning a battle. High reputation represents Good, and low reputation represents Evil."
        es = ""
    }
    // FILE: scripts\skills\actives\sbq20p_darkaura_skill.nut
    // context: sbq20p_darkaura_skill.create.m.Name
    {
        en = "127. Dark Aura (passive)"
        es = ""
    }
    // context: sbq20p_darkaura_skill.create.m.Description
    {
        en = "At the start of every 2rd turn, targets within 1 tile of you lose 30 HP. (This effect cannot reduce HP below 1)"
        es = ""
    }
    // FILE: scripts\skills\actives\sbq21p_fortress_skill.nut
    // context: sbq21p_fortress_skill.create.m.Name
    {
        en = "128. Living Fortress (passive)"
        es = ""
    }
    // context: sbq21p_fortress_skill.create.m.Description
    {
        en = "Bonus Melee and Ranged Defense per specific perk: \n+4 Bonus: #Resilient, #Anticipation \n+3 Bonus: #Fortified mind, #Steel brow \n+2 Bonus: #Shield expert, #Underdog, #Indomitable"
        es = ""
    }
    // FILE: scripts\skills\actives\sbq22_kiting_skill.nut
    // context: sbq22_kiting_skill.create.m.Name
    {
        en = "129. Kiting"
        es = ""
    }
    // context: sbq22_kiting_skill.create.m.Description
    {
        en = "If you are not engaged in melee (ZOC) after attacking, you can move 1 tile at no AP cost."
        es = ""
    }
    // FILE: scripts\skills\actives\sbq23_rebuild_skill.nut
    // context: sbq23_rebuild_skill.create.m.Name
    {
        en = "130. Rebuild"
        es = ""
    }
    // context: sbq23_rebuild_skill.create.m.Description
    {
        en = "Becoming highly vulnerable and unable to act for 2 turns. After this, restores hitpoints, helmet and armor durability to 50% of their maximum."
        es = ""
    }
    // FILE: scripts\skills\actives\sbq24_spikeshower_skill.nut
    // context: sbq24_spikeshower_skill.create.m.Name
    {
        en = "131. Spike Shower"
        es = ""
    }
    // context: sbq24_spikeshower_skill.create.m.Description
    {
        en = "Attacks 4 tiles in a cone shape. (Melee Skill)\n[color=#8f1e1e]Requirements:[/color] Spear, Polearm"
        es = ""
    }
    // context: sbq24_spikeshower_skill.getTooltip.ret.push().text
    {
        // text = "Damage: [color=" + this.Const.UI.Color.PositiveValue + "]80% current weapon damage[/color]"
        mode = "pattern"
        en = "Damage: [color=<this.Const.UI.Color.PositiveValue>]80% current weapon damage[/color]"
        es = ""
    }
    // FILE: scripts\skills\actives\sbq25_battlescar_skill.nut
    // context: sbq25_battlescar_skill.create.m.Name
    {
        en = "132. Battle Scar"
        es = ""
    }
    // context: sbq25_battlescar_skill.create.m.Description
    {
        en = "The designated target gains a bonus of +8% Damage per Temporary Injury and +25% Damage per Permanent Injury until the end of this combat. This skill can also be used on oneself."
        es = ""
    }
    // FILE: scripts\skills\actives\sbq26p_rodelero_skill.nut
    // context: sbq26p_rodelero_skill.create.m.Name
    {
        en = "133. Rodelero (passive)"
        es = ""
    }
    // context: sbq26p_rodelero_skill.create.m.Description
    {
        en = "While a shield is equipped, grants +10% Damage. Also enables the Duelist perk (if learned)."
        es = ""
    }
    // FILE: scripts\skills\actives\sbq27_psteed_skill.nut
    // context: sbq27_psteed_skill.create.m.Name
    {
        en = "134. Riding a Phantom Steed"
        es = ""
    }
    // context: sbq27_psteed_skill.create.m.Description
    {
        en = "Summon and ride a phantom steed."
        es = ""
    }
    // context: sbq27_psteed_skill.getTooltip.ret.text
    {
        en = "Movement costs 1 less AP, Causes no fatigue from movement, -10 Melee and Ranged Defense"
        es = ""
    }
    // context: sbq27_psteed_skill.getTooltip.ret.text
    {
        en = "Lasts for 5 turns"
        es = ""
    }
    // context: sbq27_psteed_skill.getTooltip.ret.text
    {
        // text = "Cooldown : 5 turn \nCooldown left: [color=#8f1e1e]" + this.Math.max(0, (this.m.Cooldown - this.m.Skillcool)) + "[/color] turn"
        mode = "pattern"
        en = "Cooldown : 5 turn \nCooldown left: [color=#8f1e1e]<this.Math.max(0, this.m.Cooldown-this.m.Skillcool)>[/color] turn"
        es = ""
    }
    // FILE: scripts\skills\actives\sbq28p_vitality_skill.nut
    // context: sbq28p_vitality_skill.create.m.Name
    {
        en = "135. Adaptive Vitality (passive)"
        es = ""
    }
    // context: sbq28p_vitality_skill.create.m.Description
    {
        en = "Gain bonuses to Health and Max Fatigue equal to 0.6 for every point of Ranged Defense. (Max : 60)"
        es = ""
    }
    // FILE: scripts\skills\actives\sbq29p_marathoner_skill.nut
    // context: sbq29p_marathoner_skill.create.m.Name
    {
        en = "136. Marathoner (passive)"
        es = ""
    }
    // context: sbq29p_marathoner_skill.create.m.Description
    {
        en = "Gain bonuses to Health and Max Fatigue equal to 0.6 for every point of Initiative above 110. (Max : 60)"
        es = ""
    }
    // FILE: scripts\skills\actives\sbq2p_honest_skill.nut
    // context: sbq2p_honest_skill.create.m.Name
    {
        en = "109. Honest Attacker (passive)"
        es = ""
    }
    // context: sbq2p_honest_skill.create.m.Description
    {
        en = "Damage increased by +30%. Head attack probability is reduced to 0%."
        es = ""
    }
    // FILE: scripts\skills\actives\sbq3p_shieldf_skill.nut
    // context: sbq3p_shieldf_skill.create.m.Name
    {
        en = "110. Shield of Faith (passive)"
        es = ""
    }
    // context: sbq3p_shieldf_skill.create.m.Description
    {
        en = "When equipped with a Shield : +25 Max Fatigue +10 Bravery (This effect is doubled when it is a named or legendary shield)"
        es = ""
    }
    // FILE: scripts\skills\actives\sbq4_dragonkick_skill.nut
    // context: sbq4_dragonkick_skill.create.m.Name
    {
        en = "111. Dragon Tooth Kick"
        es = ""
    }
    // context: sbq4_dragonkick_skill.create.m.Description
    {
        en = "Jumps towards a target 2 tiles away and strikes with a powerful flying kick. When hit, the target is knocked back."
        es = ""
    }
    // context: sbq4_dragonkick_skill.getTooltip.ret.push().text
    {
        en = "When you have Kick(37) skill : This skill will be strengthened"
        es = ""
    }
    // en = "Moves the user next to the target, ignoring Zone of Control"
    // en base_es
    // context: sbq4_dragonkick_skill.onUpdate.m.Name
    {
        en = "111. 화룡각"
        es = ""
    }
    // context: sbq4_dragonkick_skill.onUpdate.m.Name
    {
        en = "111. 용아각"
        es = ""
    }
    // en = "<actor:str_tag> lunges and is repelled"
    // en base_es
    // FILE: scripts\skills\actives\sbq5_wrath_skill.nut
    // context: sbq5_wrath_skill.create.m.Name
    {
        en = "112. Wrath of Davkul"
        es = ""
    }
    // context: sbq5_wrath_skill.create.m.Description
    {
        en = "Apply the Pain effect to all enemies on the next turn. After casting the skill, you will be unable to act for 2 turns. This skill can only be used while engaged in melee with an enemy. \n[color=#8f1e1e]Requirements:[/color] 299 Crowns"
        es = ""
    }
    // context: sbq5_wrath_skill.getTooltip.ret.push().text
    {
        en = "Pain: Lose 10-50 health at the start of its next turn. This effect is classified as bleeding, but does not cause death."
        es = ""
    }
    // context: sbq5_wrath_skill.getTooltip.ret.push().text
    {
        // text = "[color=" + this.Const.UI.Color.NegativeValue + "]This skill can only be used while engaged in melee.[/color]"
        mode = "pattern"
        en = "[color=<this.Const.UI.Color.NegativeValue>]This skill can only be used while engaged in melee.[/color]"
        es = ""
    }
    // context: sbq5_wrath_skill.onTurnStart.effect.m.Name
    {
        // effect.m.Name = "Pain (" + dmg + " Damage)";
        mode = "pattern"
        en = "Pain (<dmg> Damage)"
        es = ""
    }
    // context: sbq5_wrath_skill.onTurnStart.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(actor) + " successfully casts the spell and activates its effect.");
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(actor)> successfully casts the spell and activates its effect."
        es = ""
    }
    // FILE: scripts\skills\actives\sbq6_bigfire_skill.nut
    // context: sbq6_bigfire_skill.create.m.Name
    {
        en = "113. Armageddon"
        es = ""
    }
    // context: sbq6_bigfire_skill.create.m.Description
    {
        en = "Damages all, including self (66% chance to hit). After casting the skill, you will be unable to act for 2 turns. This skill can only be used while engaged in melee.\n[color=#8f1e1e]Requirements:[/color] 299 Crowns"
        es = ""
    }
    // context: sbq6_bigfire_skill.getTooltip.ret.push().text
    {
        // text = "Damage: [color=" + this.Const.UI.Color.PositiveValue + "]20 ~ 50[/color] (150% damage to armor)"
        mode = "pattern"
        en = "Damage: [color=<this.Const.UI.Color.PositiveValue>]20 ~ 50[/color] (150% damage to armor)"
        es = ""
    }
    // context: sbq6_bigfire_skill.getTooltip.ret.push().text
    {
        en = "Resilient (perk) : +50% Damage with this skill and takes no damage"
        es = ""
    }
    // context: sbq6_bigfire_skill.getTooltip.ret.push().text
    {
        // text = "Can be used [color=#8f1e1e]" + this.m.Skillcharge + "[/color] more times in this battle"
        mode = "pattern"
        en = "Can be used [color=#8f1e1e]<this.m.Skillcharge>[/color] more times in this battle"
        es = ""
    }
    // FILE: scripts\skills\actives\sbq7_bug_skill.nut
    // context: sbq7_bug_skill.create.m.Name
    {
        en = "114. Swarm of Insects"
        es = ""
    }
    // context: sbq7_bug_skill.create.m.Description
    {
        en = "Summons a swarm of insects to weaken the target."
        es = ""
    }
    // context: sbq7_bug_skill.getTooltip.ret.push().text
    {
        en = "Target has -50% to Melee Skill, Ranged Skill, Melee Defense, Ranged Defense, and Initiative for 3 turns"
        es = ""
    }
    // FILE: scripts\skills\actives\sbq8_uproot_skill.nut
    // context: sbq8_uproot_skill.create.m.Name
    {
        en = "115. Uproot"
        es = ""
    }
    // context: sbq8_uproot_skill.create.m.Description
    {
        en = "Massive roots emerge from the ground, damaging three targets in a straight line and inflicting the Staggered status."
        es = ""
    }
    // en = "uproot"
    // context: sbq8_uproot_skill.applyEffectToTarget.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(_user) + " has staggered " + this.Const.UI.getColorizedEntityName(_target) + " for one turn");
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(_user)> has staggered <this.Const.UI.getColorizedEntityName(_target)> for one turn"
        es = ""
    }
    // FILE: scripts\skills\actives\sbq9_domi_skill.nut
    // context: sbq9_domi_skill.create.m.Name
    {
        en = "116. Battle Domination"
        es = ""
    }
    // context: sbq9_domi_skill.create.m.Description
    {
        en = "Applies a negative effect to enemies with specific states on the battlefield, reducing damage dealt by 30% and increasing damage received by 30%."
        es = ""
    }
    // context: sbq9_domi_skill.getTooltip.ret.push().text
    {
        en = "Targets enemies in the following states: Staggered, Distracted, Expose Weakness, Spent fatigue greater than 50%"
        es = ""
    }
    // FILE: scripts\skills\actives\xxitem_arcanespearaa_skill.nut
    // context: xxitem_arcanespearaa_skill.create.m.Name
    {
        en = "Arcane Bolts"
        es = "Proyectiles arcanos"
    }
    // context: xxitem_arcanespearaa_skill.create.m.Description
    {
        en = "Fires multiple projectiles filled with arcane energy to attack enemies at a target location. Projectiles can be blocked by obstacles."
        es = ""
    }
    // context: xxitem_arcanespearaa_skill.getTooltip.ret.push().text
    {
        en = "Has 5% chance to hit, and -1% per tile of distance"
        es = ""
    }
    // context: xxitem_arcanespearaa_skill.getTooltip.ret.push().text
    {
        en = "Attacks 5 times against random targets in the area. Can attack multiple times on one target"
        es = ""
    }
    // FILE: scripts\skills\actives\xxitem_cestusaa_skill.nut
    // context: xxitem_cestusaa_skill.create.m.Name
    {
        en = "Improved Unarmed Strike"
        es = "Golpe sin armas mejorado"
    }
    // context: xxitem_cestusaa_skill.create.m.Description
    {
        en = "Attack the enemy with a powerful unarmed attack."
        es = ""
    }
    // en = "Pummeled to death"
    // en base_es
    // context: xxitem_cestusaa_skill.getTooltip.ret.extend().text
    {
        en = "When attacking the head : Daze, Stun"
        es = ""
    }
    // en = "<user:str_tag> struck a hit that leaves <targetentity:str_tag> dazed"
    // en base_es
    // context: xxitem_cestusaa_skill.onTargetHit.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(user) + " has stunned " + this.Const.UI.getColorizedEntityName(_targetEntity) + " for one turn");
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(user)> has stunned <this.Const.UI.getColorizedEntityName(_targetEntity)> for one turn"
        es = ""
    }
    // FILE: scripts\skills\actives\xxitem_deadbookaa_skill.nut
    // context: xxitem_deadbookaa_skill.create.m.Name
    {
        en = "Death Ritual"
        es = "Ritual de muerte"
    }
    // context: xxitem_deadbookaa_skill.create.m.Description
    {
        en = "Perform a death ritual that instantly kill the target."
        es = ""
    }
    // context: xxitem_deadbookaa_skill.getTooltip.ret.push().text
    {
        en = "Instantly kill when used against a target with less than 100 health"
        es = ""
    }
    // context: xxitem_deadbookaa_skill.getTooltip.ret.push().text
    {
        // text = "You can use [color=" + this.Const.UI.Color.PositiveValue + "]1[/color] time per battle"
        mode = "pattern"
        en = "You can use [color=<this.Const.UI.Color.PositiveValue>]1[/color] time per battle"
        es = ""
    }
    // FILE: scripts\skills\actives\xxitem_dragonswaa_skill.nut
    // context: xxitem_dragonswaa_skill.create.m.Name
    {
        en = "Dragon Slash"
        es = "Tajo de dragón"
    }
    // context: xxitem_dragonswaa_skill.create.m.Description
    {
        en = "Attack the target with a merciless slash."
        es = ""
    }
    // FILE: scripts\skills\actives\xxitem_dragonswbb_skill.nut
    // context: xxitem_dragonswbb_skill.create.m.Name
    {
        en = "Cull the Swarm"
        es = "Diezmar el enjambre"
    }
    // context: xxitem_dragonswbb_skill.create.m.Description
    {
        en = "Swing the weapon in a wide arc that hits three adjacent tiles in counter-clockwise order. A target hit may be knocked back."
        es = ""
    }
    // en = "Has <mod:val_tag> chance to hit"
    // en base_es
    // en = "Has <v:val_tag> chance to hit"
    // en base_es
    // en = "Has a <v:val_tag> chance to knock back on a hit"
    // en base_es
    // en = "<user:str_tag> has knocked back <target:str_tag>"
    // en base_es
    // FILE: scripts\skills\actives\xxitem_heavylanceaa_skill.nut
    // context: xxitem_heavylanceaa_skill.create.m.Name
    {
        en = "Lance Thrust"
        es = "Estocada de lanzón"
    }
    // context: xxitem_heavylanceaa_skill.create.m.Description
    {
        en = "A powerful thrust attack."
        es = ""
    }
    // context: xxitem_heavylanceaa_skill.getTooltip.ret.push().text
    {
        en = "+30 Damage, +5% Chance to Hit"
        es = ""
    }
    // FILE: scripts\skills\actives\xxitem_heavylancebb_skill.nut
    // context: xxitem_heavylancebb_skill.create.m.Name
    {
        en = "Lance Charge"
        es = "Carga con lanzón"
    }
    // context: xxitem_heavylancebb_skill.create.m.Description
    {
        en = "Charges a target and deals damage. This skill is enhanced while mounted."
        es = ""
    }
    // context: xxitem_heavylancebb_skill.getTooltip.ret.push().text
    {
        en = "+60 Damage"
        es = ""
    }
    // FILE: scripts\skills\actives\xxitem_horseaa_skill.nut
    // context: xxitem_horseaa_skill.create.m.Name
    {
        en = "Turning Movement"
        es = "Movimiento de giro"
    }
    // context: xxitem_horseaa_skill.create.m.Description
    {
        en = "Without provoking free attacks, move out of a Zone of Control."
        es = ""
    }
    // context: xxitem_horseaa_skill.getTooltip.ret.push().text
    {
        en = "Cooldown: 1 turn"
        es = ""
    }
    // en = "<open:tag>Can only be used when in an opponent's Zone of Control<close:tag>"
    // en base_es
    // FILE: scripts\skills\actives\xxitem_kataraa_skill.nut
    // context: xxitem_kataraa_skill.create.m.Name
    {
        en = "Stab and Slash"
        es = "Estocada y tajo"
    }
    // context: xxitem_kataraa_skill.create.m.Description
    {
        en = "Quick and fast stab and slash. Attack twice."
        es = ""
    }
    // context: xxitem_kataraa_skill.getTooltip.ret.push().text
    {
        en = "When hitting the head: 15 Piercing damage"
        es = ""
    }
    // context: xxitem_kataraa_skill.getTooltip.ret.push().text
    {
        en = "Dagger mastery effect: +8% hit chance, -8 skill fatigue"
        es = ""
    }
    // FILE: scripts\skills\actives\xxitem_katarbb_skill.nut
    // en = "Riposte"
    // en base_es
    // en = "Prepare to immediately counter-attack any opponent that attempts to attack in melee and misses."
    // en base_es
    // context: xxitem_katarbb_skill.getTooltip.ret.push().text
    {
        en = "+30% Damage on Riposte"
        es = ""
    }
    // context: xxitem_katarbb_skill.getTooltip.ret.push().text
    {
        en = "Dagger mastery effect: +20% Hit Chance on Riposte, -8 skill fatigue"
        es = ""
    }
    // FILE: scripts\skills\actives\xxitem_leftsaa_skill.nut
    // context: xxitem_leftsaa_skill.create.m.Name
    {
        en = "Dual Attack"
        es = "Ataque doble"
    }
    // context: xxitem_leftsaa_skill.create.m.Description
    {
        en = "Attacks twice with the main weapon.\n[color=#8f1e1e]Requirements:[/color] One-handed melee weapon (some weapons excluded)"
        es = ""
    }
    // en = "Cut down"
    // en base_es
    // context: xxitem_leftsaa_skill.getTooltip.ret.push().text
    {
        // text = "[color=" + this.Const.UI.Color.NegativeValue + "]-5%[/color] Hit Chance"
        mode = "pattern"
        en = "[color=<this.Const.UI.Color.NegativeValue>]-5%[/color] Hit Chance"
        es = ""
    }
    // FILE: scripts\skills\actives\xxitem_magicstaffaa_skill.nut
    // context: xxitem_magicstaffaa_skill.create.m.Name
    {
        en = "Arcane Bash"
        es = "Golpe arcano"
    }
    // context: xxitem_magicstaffaa_skill.create.m.Description
    {
        en = "An arcane force attack that inflicts additional fatigue with every hit."
        es = ""
    }
    // en = "Inflicts <fatiguereceivedperhit:val_tag> extra fatigue"
    // en base_es
    // FILE: scripts\skills\actives\xxitem_mantlet_skill.nut
    // context: xxitem_mantlet_skill.create.m.Name
    {
        en = "Discard Mantlet"
        es = "Soltar el mantelete"
    }
    // context: xxitem_mantlet_skill.create.m.Description
    {
        en = "Casting this skill on yourself discards your currently equipped mantlet."
        es = ""
    }
    // FILE: scripts\skills\actives\xxitem_meteoraa_skill.nut
    // context: xxitem_meteoraa_skill.create.m.Name
    {
        en = "Meteor Whip"
        es = "Látigo meteoro"
    }
    // context: xxitem_meteoraa_skill.create.m.Description
    {
        en = "Strikes the enemy with an iron ball attached to a rope. Hitting the head has an additional effect."
        es = ""
    }
    // en = "Smashed"
    // en base_es
    // context: xxitem_meteoraa_skill.getTooltip.ret.push().text
    {
        en = "When hitting the head: 30 Piercing Damage, Daze"
        es = ""
    }
    // FILE: scripts\skills\actives\xxitem_mstaffaa_skill.nut
    // context: xxitem_mstaffaa_skill.create.m.Name
    {
        en = "Energy Blast"
        es = "Explosión de energía"
    }
    // context: xxitem_mstaffaa_skill.create.m.Description
    {
        en = "Fires magical energy at the target. The target hit has their weaknesses exposed, reducing their melee and ranged defense by 10 for 3 turns."
        es = ""
    }
    // context: xxitem_mstaffaa_skill.getTooltip.ret.push().text
    {
        en = "+25% Additional hit chance, -1% Hit chance per distance tile, Ignores obstacles and only attacks selected target."
        es = ""
    }
    // FILE: scripts\skills\actives\xxitem_potion_nice.nut
    // context: xxitem_potion_nice.create.m.Name
    {
        en = "Use Phoenix Potion"
        es = "Usar poción de fénix"
    }
    // context: xxitem_potion_nice.onUse.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(actor) + " drinks phoenix potion");
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(actor)> drinks phoenix potion"
        es = ""
    }
    // FILE: scripts\skills\actives\xxitem_reputation_skill.nut
    // context: xxitem_reputation_skill.getDescription
    {
        en = "When your reputation was 'Dreaded' : All stats +15 in night battles"
        es = ""
    }
    // context: xxitem_reputation_skill.getDescription
    {
        en = "When your reputation was 'Saintly' : All stats +7 in day battles"
        es = ""
    }
    // FILE: scripts\skills\actives\xxitem_rifleaa_skill.nut
    // context: xxitem_rifleaa_skill.create.m.Name
    {
        en = "Shoot"
        es = "Disparar"
    }
    // context: xxitem_rifleaa_skill.create.m.Description
    {
        en = "Shoot enemy from a distance."
        es = ""
    }
    // context: xxitem_rifleaa_skill.getTooltip.ret.push().text
    {
        en = "Has +10% chance to hit, and -2% per tile of distance.If the distance to the target is less than 3 tiles, the hit chance is greatly reduced."
        es = ""
    }
    // context: xxitem_rifleaa_skill.getTooltip.ret.push().text
    {
        en = "When hitting the head: 77 Piercing damage"
        es = ""
    }
    // FILE: scripts\skills\actives\xxitem_ringbladeaa_skill.nut
    // context: xxitem_ringbladeaa_skill.create.m.Name
    {
        en = "Blade Cutting"
        es = "Corte de hoja"
    }
    // en = "A swift slashing attack dealing average damage."
    // en base_es
    // context: xxitem_ringbladeaa_skill.getTooltip.ret.push().text
    {
        en = "When ranged skill is over 80 : Max damage increases by 40% of ranged skill (max : +60)"
        es = ""
    }
    // FILE: scripts\skills\actives\xxitem_ringbladebb_skill.nut
    // context: xxitem_ringbladebb_skill.create.m.Name
    {
        en = "Throw Blade"
        es = "Arrojar hoja"
    }
    // context: xxitem_ringbladebb_skill.create.m.Description
    {
        en = "Throws a blade, dealing damage to the target."
        es = ""
    }
    // context: xxitem_ringbladebb_skill.getTooltip.ret.push().text
    {
        en = "Has +5% chance to hit, and -10% per tile of distance"
        es = ""
    }
    // context: xxitem_ringbladebb_skill.getTooltip.ret.push().text
    {
        en = "When melee skill is over 80 : Max damage increases by 40% of melee skill (max : +60)"
        es = ""
    }
    // FILE: scripts\skills\actives\xxitem_shurikenaa_skill.nut
    // context: xxitem_shurikenaa_skill.create.m.Name
    {
        en = "Throw Shuriken"
        es = "Arrojar shuriken"
    }
    // context: xxitem_shurikenaa_skill.create.m.Description
    {
        en = "Hurl an shuriken at a target. Can not be used while engaged in melee."
        es = ""
    }
    // context: xxitem_shurikenaa_skill.getTooltip.ret.push().text
    {
        // text = "Has " + (20 + this.m.AdditionalAccuracy) + "% chance to hit, and " + (-10 + this.m.AdditionalHitChance) + "% per tile of distance"
        mode = "pattern"
        en = "Has <20 + this.m.AdditionalAccuracy>% chance to hit, and <-10 + this.m.AdditionalHitChance>% per tile of distance"
        es = ""
    }
    // context: xxitem_shurikenaa_skill.getTooltip.ret.push().text
    {
        // text = "Has [color=" + this.Const.UI.Color.PositiveValue + "]" + ammo + "[/color] shuriken left"
        mode = "pattern"
        en = "Has [color=<this.Const.UI.Color.PositiveValue>]<ammo>[/color] shuriken left"
        es = ""
    }
    // context: xxitem_shurikenaa_skill.getTooltip.ret.push().text
    {
        // text = "[color=" + this.Const.UI.Color.NegativeValue + "]No shuriken left[/color]"
        mode = "pattern"
        en = "[color=<this.Const.UI.Color.NegativeValue>]No shuriken left[/color]"
        es = ""
    }
    // FILE: scripts\skills\actives\xxitem_torch_skill.nut
    // context: xxitem_torch_skill.create.m.Name
    {
        en = "Throw Torch"
        es = "Arrojar antorcha"
    }
    // context: xxitem_torch_skill.create.m.Description
    {
        en = "Throws a torch at the target location. Has a 71% chance to set the area ablaze. Anyone ending their turn inside the burning area will catch fire and take damage - friend and foe alike."
        es = ""
    }
    // context: xxitem_torch_skill.getTooltip.ret.push().text
    {
        en = "Ablaze for 2 rounds. Water and snow cannot burn. Burns away existing tile effects like Smoke or Miasma."
        es = ""
    }
    // en = "Fire rages here, melting armor and flesh alike"
    // en base_es
    // FILE: scripts\skills\actives\xxitem_xxnakedpotion_skill.nut
    // context: xxitem_xxnakedpotion_skill.create.m.Name
    {
        en = "Nudist"
        es = "Nudista"
    }
    // context: xxitem_xxnakedpotion_skill.create.m.Description
    {
        en = "Cannot wear helmet or armor."
        es = ""
    }
    // FILE: scripts\skills\actives\xxitem_xxuquiveraa_skill.nut
    // context: xxitem_xxuquiveraa_skill.onUpdate.mm.m.Name
    {
        en = "Nightshade Quiver (Powder)"
        es = "Carcaj de belladona (pólvora)"
    }
    // context: xxitem_xxuquiveraa_skill.onUpdate.mm.m.Name
    {
        en = "Nightshade Quiver (Bolts)"
        es = "Carcaj de belladona (virotes)"
    }
    // context: xxitem_xxuquiveraa_skill.onUpdate.mm.m.Name
    {
        en = "Nightshade Quiver (Arrows)"
        es = "Carcaj de belladona (flechas)"
    }
    // FILE: scripts\skills\actives\xxzzchaospotion_skill.nut
    // context: xxzzchaospotion_skill.getTooltip.s0
    {
        // local s0 = "+" + ax.getAsInt("qzhp") + " Hitpoints\n";
        mode = "pattern"
        en = "+<ax.getAsInt(qzhp)> Hitpoints\n"
        es = ""
    }
    // context: xxzzchaospotion_skill.getTooltip.s1
    {
        // local s1 = "+" + ax.getAsInt("qzst") + " Stamina (Fatigue)\n";
        mode = "pattern"
        en = "+<ax.getAsInt(qzst)> Stamina (Fatigue)\n"
        es = ""
    }
    // context: xxzzchaospotion_skill.getTooltip.s2
    {
        // local s2 = "+" + ax.getAsInt("qzbr") + " Bravery\n";
        mode = "pattern"
        en = "+<ax.getAsInt(qzbr)> Bravery\n"
        es = ""
    }
    // context: xxzzchaospotion_skill.getTooltip.s3
    {
        // local s3 = "+" + ax.getAsInt("qzin") + " Initiative\n";
        mode = "pattern"
        en = "+<ax.getAsInt(qzin)> Initiative\n"
        es = ""
    }
    // context: xxzzchaospotion_skill.getTooltip.s4
    {
        // local s4 = "+" + ax.getAsInt("qzms") + " Melee Skill\n";
        mode = "pattern"
        en = "+<ax.getAsInt(qzms)> Melee Skill\n"
        es = ""
    }
    // context: xxzzchaospotion_skill.getTooltip.s5
    {
        // local s5 = "+" + ax.getAsInt("qzrs") + " Ranged Skill\n";
        mode = "pattern"
        en = "+<ax.getAsInt(qzrs)> Ranged Skill\n"
        es = ""
    }
    // context: xxzzchaospotion_skill.getTooltip.s6
    {
        // local s6 = "+" + ax.getAsInt("qzmd") + " Melee Defense\n";
        mode = "pattern"
        en = "+<ax.getAsInt(qzmd)> Melee Defense\n"
        es = ""
    }
    // context: xxzzchaospotion_skill.getTooltip.s7
    {
        // local s7 = "+" + ax.getAsInt("qzrd") + " Ranged Defense\n";
        mode = "pattern"
        en = "+<ax.getAsInt(qzrd)> Ranged Defense\n"
        es = ""
    }
    // context: xxzzchaospotion_skill.getTooltip.s8
    {
        // local s8 = "+" + ax.getAsInt("xxcp8") + "% Melee Damage\n";
        mode = "pattern"
        en = "+<ax.getAsInt(xxcp8)>% Melee Damage\n"
        es = ""
    }
    // context: xxzzchaospotion_skill.getTooltip.s9
    {
        // local s9 = "+" + ax.getAsInt("xxcp9") + "% Ranged Damage\n";
        mode = "pattern"
        en = "+<ax.getAsInt(xxcp9)>% Ranged Damage\n"
        es = ""
    }
    // context: xxzzchaospotion_skill.getTooltip.s10
    {
        // local s10 = "+" + ax.getAsInt("xxcp10") + "% Damage\n";
        mode = "pattern"
        en = "+<ax.getAsInt(xxcp10)>% Damage\n"
        es = ""
    }
    // context: xxzzchaospotion_skill.getTooltip.s11
    {
        // local s11 = "+" + ax.getAsInt("xxcp11") + "% Armor Damage\n";
        mode = "pattern"
        en = "+<ax.getAsInt(xxcp11)>% Armor Damage\n"
        es = ""
    }
    // context: xxzzchaospotion_skill.getTooltip.s12
    {
        // local s12 = "+" + ax.getAsInt("xxcp12") + "% Armor Ignoring Damage\n";
        mode = "pattern"
        en = "+<ax.getAsInt(xxcp12)>% Armor Ignoring Damage\n"
        es = ""
    }
    // context: xxzzchaospotion_skill.getTooltip.s13
    {
        // local s13 = "+" + ax.getAsInt("xxcp13") * 2 + "% Damage on a hit to the head\n";
        mode = "pattern"
        en = "+<ax.getAsInt(xxcp13)*2>% Damage on a hit to the head\n"
        es = ""
    }
    // context: xxzzchaospotion_skill.getTooltip.s14
    {
        // local s14 = "+" + ax.getAsInt("xxcp14") + "% Chance to hit the head\n";
        mode = "pattern"
        en = "+<ax.getAsInt(xxcp14)>% Chance to hit the head\n"
        es = ""
    }
    // context: xxzzchaospotion_skill.getTooltip.s15
    {
        // local s15 = "+" + ax.getAsInt("xxcp15") * 2 + "% Experience Gain\n";
        mode = "pattern"
        en = "+<ax.getAsInt(xxcp15)*2>% Experience Gain\n"
        es = ""
    }
    // context: xxzzchaospotion_skill.getTooltip.text
    {
        en = "Stat Bonus"
        es = ""
    }
    // FILE: scripts\skills\actives\xxzzlimitpotion_skill.nut
    // context: xxzzlimitpotion_skill.create.m.Description
    {
        en = "The max number of skills this character can learn through skill books is 3."
        es = ""
    }
    // FILE: scripts\skills\backgrounds\xxhero_background.nut
    // context: xxhero_background.create.m.Name
    {
        en = "Adventurer"
        es = "Aventurero"
    }
    // context: xxhero_background.create.m.BackgroundDescription
    {
        en = "Adventurers are composed of various races and are skilled warriors who take risks and undertake challenges for honor, beliefs, financial gain, or the thrill of adventure itself."
        es = ""
    }
    // context: xxhero_background.create.m.GoodEnding
    {
        en = "%name% retired from %companyname%. After retirement, {Wanting a quiet life, %name% settled in a small village, bought land, built a house, and lived a normal but happy life as hoped. | %name% returned to the life of an adventurer, slaying monsters, finding treasure, and discovering mysterious places, and was remembered as a great adventurer. | %name% gathered like-minded individuals to form a mercenary group, became the leader, earned the respect, and made a name in the world. | %name% became a great teacher to rookie adventurers, built up a reputation, and was eventually elected as the Master of the Adventurer's Guild.}"
        es = ""
    }
    // context: xxhero_background.create.m.BadEnding
    {
        en = "%name% retired from %companyname%. {Since then, no one has heard any news about %name% | %name% is believed to have died shortly thereafter from injuries sustained in battle | %name% returned as an adventurer, but is said to have died a miserable death, having done nothing of note.}"
        es = ""
    }
    // context: xxhero_background.onBuildDescription
    {
        en = "{Adventurers come from all walks of life, seasoned warriors who brave danger and challenge for honor, conviction, gold, or the mere thrill of adventure itself. %fullname% is one such wanderer. | %fullname% has devoted his entire life to seeking legendary treasures and mythical beings in pursuit of wealth and renown. | From delving into deep dungeons to slaying foul beasts, %fullname% is a veteran adventurer who has seen it all. | Rejecting the safety of stone walls, %fullname% has roamed dark ruins and monster infested wastes relying only on his skill and cold steel.} {%name% has cheated death many times while exploring countless ruins, and he is now ready to carve out a new tale within your company. | Having faced all manner of strange entities in dark dungeons, the combat experience of %name% will be a great boon against any threat your company may face. | %name% will follow you to the ends of the world as long as the coin is sufficient, yet his eyes betray an ambition that goes far beyond a mere contract. | For %name%, the life of a mercenary is not so different from that of an adventurer. He knows exactly what must be done on the field of battle.}"
        es = ""
    }
    // FILE: scripts\skills\backgrounds\xxherocrimson_background.nut
    // context: xxherocrimson_background.create.m.Name
    {
        en = "Crimson Knight"
        es = "Caballero carmesí"
    }
    // context: xxherocrimson_background.create.m.BackgroundDescription
    {
        // this.m.BackgroundDescription = "Not much is known about his past, but his combat skills are undoubtedly outstanding. [color=" + this.Const.UI.Color.NegativeValue + "](Warning: This character cannot use skill books.)[/color]";
        mode = "pattern"
        en = "Not much is known about his past, but his combat skills are undoubtedly outstanding. [color=<this.Const.UI.Color.NegativeValue>](Warning: This character cannot use skill books.)[/color]"
        es = ""
    }
    // context: xxherocrimson_background.create.m.GoodEnding
    {
        en = "%name% retired from %companyname%. After retirement, he continued his life as a mercenary and adventurer, gaining fame for his many exploits, and his stories became legendary and passed down to future generations."
        es = ""
    }
    // context: xxherocrimson_background.create.m.BadEnding
    {
        en = "%name% retired from %companyname%. Since then, no one has heard any news about %name%"
        es = ""
    }
    // context: xxherocrimson_background.getTooltip.text
    {
        // text = "[color=" + this.Const.UI.Color.PositiveValue + "]+1[/color] Action point"
        mode = "pattern"
        en = "[color=<this.Const.UI.Color.PositiveValue>]+1[/color] Action point"
        es = ""
    }
    // en = "<v:val_tag> Damage"
    // en base_es
    // context: xxherocrimson_background.getTooltip.text
    {
        // text = "[color=" + this.Const.UI.Color.PositiveValue + "]+10%[/color] Chance to hit head"
        mode = "pattern"
        en = "[color=<this.Const.UI.Color.PositiveValue>]+10%[/color] Chance to hit head"
        es = ""
    }
    // context: xxherocrimson_background.getTooltip.text
    {
        // text = "[color=" + this.Const.UI.Color.PositiveValue + "]+10%[/color] Armor piercing damage"
        mode = "pattern"
        en = "[color=<this.Const.UI.Color.PositiveValue>]+10%[/color] Armor piercing damage"
        es = ""
    }
    // context: xxherocrimson_background.getTooltip.text
    {
        // text = "[color=" + this.Const.UI.Color.PositiveValue + "]+10%[/color] Armor Damage"
        mode = "pattern"
        en = "[color=<this.Const.UI.Color.PositiveValue>]+10%[/color] Armor Damage"
        es = ""
    }
    // context: xxherocrimson_background.onBuildDescription
    {
        // return "%name% is a reticent man who doesn\'t talk much about himself. His past is unknown, but his combat skills are reliable. [color=" + this.Const.UI.Color.NegativeValue + "](Warning: This character cannot use skill books.)[/color]";
        mode = "pattern"
        en = "%name% is a reticent man who doesn't talk much about himself. His past is unknown, but his combat skills are reliable. [color=<this.Const.UI.Color.NegativeValue>](Warning: This character cannot use skill books.)[/color]"
        es = ""
    }
    // FILE: scripts\skills\backgrounds\xxherodslayer_background.nut
    // context: xxherodslayer_background.create.m.Name
    {
        en = "Demon Slayer"
        es = "Cazademonios"
    }
    // context: xxherodslayer_background.create.m.BackgroundDescription
    {
        // this.m.BackgroundDescription = "To stand against the threats to humanity, Demon Slayers are those who have chosen the path of the half-demon through ancient magic. [color=" + this.Const.UI.Color.NegativeValue + "](Warning: This character cannot use skill books.)[/color]";
        mode = "pattern"
        en = "To stand against the threats to humanity, Demon Slayers are those who have chosen the path of the half-demon through ancient magic. [color=<this.Const.UI.Color.NegativeValue>](Warning: This character cannot use skill books.)[/color]"
        es = ""
    }
    // context: xxherodslayer_background.getTooltip.text
    {
        en = "[color=#135213]+20%[/color] Damage"
        es = ""
    }
    // context: xxherodslayer_background.getTooltip.text
    {
        en = "[color=#135213]+2[/color] Vision"
        es = ""
    }
    // context: xxherodslayer_background.getTooltip.text
    {
        en = "[color=#135213]+5[/color] Fatigue regeneration per turn"
        es = ""
    }
    // context: xxherodslayer_background.getTooltip.text
    {
        en = "When killing enemy : [color=#135213]2[/color] AP recovery"
        es = ""
    }
    // context: xxherodslayer_background.onBuildDescription
    {
        // return "To stand against the threats to humanity, %name% has chosen the path of the half-demon through ancient magic. [color=" + this.Const.UI.Color.NegativeValue + "](Warning: This character cannot use skill books.)[/color]";
        mode = "pattern"
        en = "To stand against the threats to humanity, %name% has chosen the path of the half-demon through ancient magic. [color=<this.Const.UI.Color.NegativeValue>](Warning: This character cannot use skill books.)[/color]"
        es = ""
    }
    // FILE: scripts\skills\backgrounds\xxherohighelf_background.nut
    // context: xxherohighelf_background.create.m.Name
    {
        en = "High Elf"
        es = "Alto elfo"
    }
    // context: xxherohighelf_background.create.m.BackgroundDescription
    {
        // this.m.BackgroundDescription = "High Elves are the oldest and purest bloodline of ancient elf races. [color=" + this.Const.UI.Color.NegativeValue + "](Warning: This character cannot use skill books.)[/color]";
        mode = "pattern"
        en = "High Elves are the oldest and purest bloodline of ancient elf races. [color=<this.Const.UI.Color.NegativeValue>](Warning: This character cannot use skill books.)[/color]"
        es = ""
    }
    // context: xxherohighelf_background.create.m.GoodEnding
    {
        en = "%name% retired from %companyname%. After retirement, she continued her life as a mercenary and adventurer, gaining fame for her many exploits, and her story has become legendary and passed down through generations."
        es = ""
    }
    // context: xxherohighelf_background.onBuildDescription
    {
        // return "%name% is a High Elf, belonging to the oldest and purest bloodline of the ancient elf races. [color=" + this.Const.UI.Color.NegativeValue + "](Warning: This character cannot use skill books.)[/color]";
        mode = "pattern"
        en = "%name% is a High Elf, belonging to the oldest and purest bloodline of the ancient elf races. [color=<this.Const.UI.Color.NegativeValue>](Warning: This character cannot use skill books.)[/color]"
        es = ""
    }
    // FILE: scripts\skills\backgrounds\xxheroroc_background.nut
    // context: xxheroroc_background.create.m.Name
    {
        en = "Sky Warden"
        es = "Guardián del cielo"
    }
    // context: xxheroroc_background.create.m.BackgroundDescription
    {
        // this.m.BackgroundDescription = "Sky Warden is a strong and wise warrior from a forgotten, ancient Avian race. [color=" + this.Const.UI.Color.NegativeValue + "](Warning: This character cannot use skill books.)[/color]";
        mode = "pattern"
        en = "Sky Warden is a strong and wise warrior from a forgotten, ancient Avian race. [color=<this.Const.UI.Color.NegativeValue>](Warning: This character cannot use skill books.)[/color]"
        es = ""
    }
    // context: xxheroroc_background.onBuildDescription
    {
        // return "%name% is a strong and wise warrior from a forgotten, ancient Avian race. [color=" + this.Const.UI.Color.NegativeValue + "](Warning: This character cannot use skill books.)[/color]";
        mode = "pattern"
        en = "%name% is a strong and wise warrior from a forgotten, ancient Avian race. [color=<this.Const.UI.Color.NegativeValue>](Warning: This character cannot use skill books.)[/color]"
        es = ""
    }
    // FILE: scripts\skills\backgrounds\xxheroroyal_background.nut
    // context: xxheroroyal_background.create.m.Name
    {
        en = "Royalty"
        es = "Realeza"
    }
    // context: xxheroroyal_background.create.m.BackgroundDescription
    {
        // this.m.BackgroundDescription = "People with royal blood usually have high status and great authority. Some royalty sometimes become mercenaries for their own ambition or pleasure. [color=" + this.Const.UI.Color.NegativeValue + "](Warning: This character cannot use skill books.)[/color]";
        mode = "pattern"
        en = "People with royal blood usually have high status and great authority. Some royalty sometimes become mercenaries for their own ambition or pleasure. [color=<this.Const.UI.Color.NegativeValue>](Warning: This character cannot use skill books.)[/color]"
        es = ""
    }
    // context: xxheroroyal_background.create.m.GoodEnding
    {
        en = "%name% started the succession war by gathering his soldiers based on his experience and mercenary skills acquired from the %companyname%. He eventually seized his goal of the throne by battling and persuading against the great nobles."
        es = ""
    }
    // context: xxheroroyal_background.create.m.BadEnding
    {
        en = "%name% retired from %companyname%. After retiring, he lost his life to an assassin sent by another royal family."
        es = ""
    }
    // context: xxheroroyal_background.getTooltip.text
    {
        // text = "Add [color=" + this.Const.UI.Color.PositiveValue + "]300[/color] crowns when winning a battle"
        mode = "pattern"
        en = "Add [color=<this.Const.UI.Color.PositiveValue>]300[/color] crowns when winning a battle"
        es = ""
    }
    // context: xxheroroyal_background.getTooltip.text
    {
        // text = "Get [color=" + this.Const.UI.Color.PositiveValue + "]20[/color] crowns when killing humans"
        mode = "pattern"
        en = "Get [color=<this.Const.UI.Color.PositiveValue>]20[/color] crowns when killing humans"
        es = ""
    }
    // context: xxheroroyal_background.getTooltip.text
    {
        en = "[color=#8f1e1e]Handicap:[/color] Ranged skills are always 0. Attacking a target at a distance of 2 tiles or more will always miss"
        es = ""
    }
    // context: xxheroroyal_background.getTooltip.text
    {
        en = "[color=#8f1e1e]When this character dies:[/color] Player will lose 10,000 crowns as a penalty and their reputation with a random noble house will decrease"
        es = ""
    }
    // context: xxheroroyal_background.onBuildDescription
    {
        // return "%name% is a member of the royal family, descended from a noble bloodline. [color=" + this.Const.UI.Color.NegativeValue + "](Warning: This character cannot use skill books.)[/color]";
        mode = "pattern"
        en = "%name% is a member of the royal family, descended from a noble bloodline. [color=<this.Const.UI.Color.NegativeValue>](Warning: This character cannot use skill books.)[/color]"
        es = ""
    }
    // FILE: scripts\skills\backgrounds\xxi_female_background.nut
    // context: xxi_female_background.create.m.Name
    {
        en = "Female Villager"
        es = "Aldeana"
    }
    // context: xxi_female_background.create.m.BackgroundDescription
    {
        en = "Stepping into the life of a mercenary as a woman is no simple feat. The battlefield knows no gender, and it is a place that bares its most cruel edges to those it deems weak."
        es = ""
    }
    // context: xxi_female_background.create.m.GoodEnding
    {
        en = "%name% retired from %companyname%. After retirement, she settled in a small town. It is said that there she returned to the life of an ordinary woman and lived happily."
        es = ""
    }
    // context: xxi_female_background.onBuildDescription
    {
        en = "{Stepping into the life of a mercenary as a woman is no simple feat. The battlefield knows no gender, and it is a place that bares its most cruel edges to those it deems weak. | The battlefield was never a place meant for an ordinary woman, yet the harshness of the world has forced them to wear heavy chainmail instead of soft garments. | Leaving behind the quiet life of a village for the front lines, the steps of a woman are heavy yet firm. For one who abandoned a peaceful life, all that remains is a struggle for survival that she must prove through her own strength alone.} {%name% has already thrown the dice with her life as the stake. Will she become a formidable warrior, or meet a wretched end amidst the mockery of her enemies? | %name% can no longer remain a fragile being waiting for the protection of others. She must face enemies who seek her life by day, and she must remain wary even of her own comrades and their greedy glares by night. | %name% knows well that this path may lead only to a grave. However, her eyes hold a will for survival that is far more powerful than any fear. | There is no place for %name% to return to now. The only way to silence those who mock her is to prove her worth on the field of battle.}"
        es = ""
    }
    // FILE: scripts\skills\effects\ai_anti_effect.nut
    // context: ai_anti_effect.create.m.Name
    {
        en = "Immune to Poison and Bleeding"
        es = ""
    }
    // context: ai_anti_effect.getDescription
    {
        // return "This character is immune to any kind of poison and bleeding for another [color=" + this.Const.UI.Color.NegativeValue + "]" + this.m.TurnsLeft + "[/color] turn(s).";
        mode = "pattern"
        en = "This character is immune to any kind of poison and bleeding for another [color=<this.Const.UI.Color.NegativeValue>]<this.m.TurnsLeft>[/color] turn(s)."
        es = ""
    }
    // FILE: scripts\skills\effects\ai_ddebuff_effect.nut
    // context: ai_ddebuff_effect.create.m.Name
    {
        en = "Infinite and Endless Debuff"
        es = "Penalización infinita e interminable"
    }
    // context: ai_ddebuff_effect.create.m.Description
    {
        en = "This character takes more damage from enemies and has a reduced chance to hit and dodge."
        es = ""
    }
    // en = "<name:str> (x<n:int>)"
    // en base_es
    // context: ai_ddebuff_effect.getTooltip.text
    {
        // text = "[color=" + this.Const.UI.Color.NegativeValue + "]-" + this.m.Count * 1 + "[/color] Melee and Ranged Skill"
        mode = "pattern"
        en = "[color=<this.Const.UI.Color.NegativeValue>]-<this.m.Count*1>[/color] Melee and Ranged Skill"
        es = ""
    }
    // context: ai_ddebuff_effect.getTooltip.text
    {
        // text = "[color=" + this.Const.UI.Color.NegativeValue + "]-" + this.m.Count * 1 + "[/color] Melee and Ranged Defense"
        mode = "pattern"
        en = "[color=<this.Const.UI.Color.NegativeValue>]-<this.m.Count*1>[/color] Melee and Ranged Defense"
        es = ""
    }
    // context: ai_ddebuff_effect.getTooltip.text
    {
        // text = "[color=" + this.Const.UI.Color.NegativeValue + "]" + this.m.Count * 0.01 * 100 + "%[/color] More Damage Taken"
        mode = "pattern"
        en = "[color=<this.Const.UI.Color.NegativeValue>]<this.m.Count*0.01*100>%[/color] More Damage Taken"
        es = ""
    }
    // FILE: scripts\skills\effects\ai_mantlet_effect.nut
    // context: ai_mantlet_effect.create.m.Name
    {
        en = "Inside the Mantlet"
        es = "Tras el mantelete"
    }
    // en = "<v:val_tag> Ranged Defense"
    // en base_es
    // FILE: scripts\skills\effects\ai_minderking_effect.nut
    // context: ai_minderking_effect.create.m.Name
    {
        en = "Parasitized"
        es = "Parasitado"
    }
    // FILE: scripts\skills\effects\ai_mortalwound_effect.nut
    // context: ai_mortalwound_effect.create.m.Name
    {
        en = "Mortal Wound"
        es = "Herida mortal"
    }
    // context: ai_mortalwound_effect.create.m.Description
    {
        en = "This character is mortally wounded"
        es = ""
    }
    // context: ai_mortalwound_effect.getTooltip.text
    {
        // text = "[color=" + this.Const.UI.Color.NegativeValue + "]-99%[/color] All stats except health. Unable to act"
        mode = "pattern"
        en = "[color=<this.Const.UI.Color.NegativeValue>]-99%[/color] All stats except health. Unable to act"
        es = ""
    }
    // FILE: scripts\skills\effects\ai_ogre_effect.nut
    // context: ai_ogre_effect.create.m.Name
    {
        // this.m.Name = "Ogre Disease (" + this.m.Damage + " Stack)";
        mode = "pattern"
        en = "Ogre Disease (<this.m.Damage> Stack)"
        es = ""
    }
    // context: ai_ogre_effect.create.m.KilledString
    {
        en = "Died from ogre disease"
        es = ""
    }
    // context: ai_ogre_effect.getDescription
    {
        // return "This character loses [color=" + this.Const.UI.Color.NegativeValue + "]" + this.m.Damage + "[/color] hitpoints at the end of each turn. This effect will disappear at the end of the turn if there are no Ogre within 3 tiles nearby.";
        mode = "pattern"
        en = "This character loses [color=<this.Const.UI.Color.NegativeValue>]<this.m.Damage>[/color] hitpoints at the end of each turn. This effect will disappear at the end of the turn if there are no Ogre within 3 tiles nearby."
        es = ""
    }
    // FILE: scripts\skills\effects\ai_pain_effect.nut
    // context: ai_pain_effect.create.m.Name
    {
        en = "Pain"
        es = "Dolor"
    }
    // context: ai_pain_effect.getDescription
    {
        // return "This character will lose [color=" + this.Const.UI.Color.NegativeValue + "]" + this.m.Damage + "[/color] hitpoints at the start of next turn. This effect is classified as bleeding, but does not cause death.";
        mode = "pattern"
        en = "This character will lose [color=<this.Const.UI.Color.NegativeValue>]<this.m.Damage>[/color] hitpoints at the start of next turn. This effect is classified as bleeding, but does not cause death."
        es = ""
    }
    // context: ai_pain_effect.onNewRound.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(actor) + " lost " + dmg + " health due to the pain effect.");
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(actor)> lost <dmg> health due to the pain effect."
        es = ""
    }
    // context: ai_pain_effect.onNewRound.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(actor) + " lost " + dmg + " health due to the pain effect. (Resistance effects have been applied)");
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(actor)> lost <dmg> health due to the pain effect. (Resistance effects have been applied)"
        es = ""
    }
    // FILE: scripts\skills\effects\ai_poison_effect.nut
    // en = "Poisoned"
    // en base_es
    // en = "Died from poison"
    // en base_es
    // en = "This character has a vicious poison running through his veins and will lose <damage:val_tag> hitpoints each turn for <turnsleft:val_tag> more turn(s)."
    // en base_es
    // FILE: scripts\skills\effects\ai_riposte_effect.nut
    // context: ai_riposte_effect.create.m.Name
    {
        en = "Advanced Riposte"
        es = "Contraataque avanzado"
    }
    // context: ai_riposte_effect.getDescription
    {
        en = "Ripostes upon dodging a melee attack. Will still riposte once even if hit."
        es = ""
    }
    // FILE: scripts\skills\effects\ai_riposte_katar_effect.nut
    // context: ai_riposte_katar_effect.getDescription
    {
        en = "This character is prepared to immediately counter-attack on any failed attempt to attack him in melee. Bonus damage on Riposte."
        es = ""
    }
    // FILE: scripts\skills\effects\ai_selfkill_effect.nut
    // context: ai_selfkill_effect.create.m.Name
    {
        en = "Limited Life"
        es = "Vida limitada"
    }
    // context: ai_selfkill_effect.getName
    {
        // return "Limited Life (" + this.m.TurnsLeft + " turn)";
        mode = "pattern"
        en = "Limited Life (<this.m.TurnsLeft> turn)"
        es = ""
    }
    // context: ai_selfkill_effect.getDescription
    {
        // return "This character dies after [color=" + this.Const.UI.Color.NegativeValue + "]" + this.m.TurnsLeft + "[/color] turn(s).";
        mode = "pattern"
        en = "This character dies after [color=<this.Const.UI.Color.NegativeValue>]<this.m.TurnsLeft>[/color] turn(s)."
        es = ""
    }
    // FILE: scripts\skills\effects\ai_soaked_effect.nut
    // context: ai_soaked_effect.create.m.Name
    {
        en = "Soaked"
        es = "Empapado"
    }
    // context: ai_soaked_effect.getDescription
    {
        // return "This character is soaked. It will last for [color=" + this.Const.UI.Color.NegativeValue + "]" + this.m.TurnsLeft + "[/color] more turn(s).";
        mode = "pattern"
        en = "This character is soaked. It will last for [color=<this.Const.UI.Color.NegativeValue>]<this.m.TurnsLeft>[/color] more turn(s)."
        es = ""
    }
    // en = "<v:int_tag> Initiative"
    // en base_es
    // en = "<actor:str_tag> regained his focus thanks to his unnatural physiology"
    // en base_es
    // FILE: scripts\skills\effects\ai_spearwall_effect.nut
    // en = "Spearwall"
    // en base_es
    // en = "Having readied the spear, this character gains an automatic free attack on any opponent trying to enter into his Zone of Control."
    // en base_es
    // FILE: scripts\skills\effects\ai_stun_effect.nut
    // context: ai_stun_effect.create.m.Name
    {
        en = "Unable To Act"
        es = "Incapaz de actuar"
    }
    // context: ai_stun_effect.getDescription
    {
        // return "This character cannot act for [color=" + this.Const.UI.Color.NegativeValue + "]" + this.m.TurnsLeft + "[/color] turn(s).";
        mode = "pattern"
        en = "This character cannot act for [color=<this.Const.UI.Color.NegativeValue>]<this.m.TurnsLeft>[/color] turn(s)."
        es = ""
    }
    // FILE: scripts\skills\effects\ai_weak_effect.nut
    // context: ai_weak_effect.create.m.Name
    {
        // this.m.Name = "Expose Weakness (" + this.m.Count + " Stack)";
        mode = "pattern"
        en = "Expose Weakness (<this.m.Count> Stack)"
        es = ""
    }
    // context: ai_weak_effect.getDescription
    {
        // return "This character has reduced melee and ranged defense for [color=" + this.Const.UI.Color.NegativeValue + "]" + this.m.TurnsLeft + "[/color] turn(s).";
        mode = "pattern"
        en = "This character has reduced melee and ranged defense for [color=<this.Const.UI.Color.NegativeValue>]<this.m.TurnsLeft>[/color] turn(s)."
        es = ""
    }
    // context: ai_weak_effect.getTooltip.text
    {
        // text = "[color=" + this.Const.UI.Color.NegativeValue + "]-" + this.Math.maxf(1, 1 * this.m.Count) + "[/color] Melee and Ranged Defense"
        mode = "pattern"
        en = "[color=<this.Const.UI.Color.NegativeValue>]-<this.Math.maxf(1, 1*this.m.Count)>[/color] Melee and Ranged Defense"
        es = ""
    }
    // FILE: scripts\skills\effects\sb_blessing_effect_a.nut
    // context: sb_blessing_effect_a.create.m.Name
    {
        en = "Blessing"
        es = "Bendición"
    }
    // context: sb_blessing_effect_a.create.m.Description
    {
        // this.m.Description = "The next attack will inflict [color=" + this.Const.UI.Color.PositiveValue + "]+30%[/color] damage to a single target. If multiple targets are hit, only the first one will receive increased damage. If the attack misses, the effect is wasted.";
        mode = "pattern"
        en = "The next attack will inflict [color=<this.Const.UI.Color.PositiveValue>]+30%[/color] damage to a single target. If multiple targets are hit, only the first one will receive increased damage. If the attack misses, the effect is wasted."
        es = ""
    }
    // FILE: scripts\skills\effects\sb_blessing_effect_b.nut
    // context: sb_blessing_effect_b.create.m.Description
    {
        // this.m.Description = "Take [color=" + this.Const.UI.Color.PositiveValue + "]30%[/color] less damage next time.";
        mode = "pattern"
        en = "Take [color=<this.Const.UI.Color.PositiveValue>]30%[/color] less damage next time."
        es = ""
    }
    // FILE: scripts\skills\effects\sb_bloodlust_effect.nut
    // context: sb_bloodlust_effect.create.m.Name
    {
        en = "Blood Lust"
        es = "Sed de sangre"
    }
    // FILE: scripts\skills\effects\sb_concent_effect.nut
    // context: sb_concent_effect.create.m.Name
    {
        en = "Concentration"
        es = "Concentración"
    }
    // FILE: scripts\skills\effects\sb_demon_effect.nut
    // context: sb_demon_effect.create.m.Name
    {
        en = "Demonized"
        es = "Demonizado"
    }
    // context: sb_demon_effect.create.m.Description
    {
        en = "This character demonizes himself with an evil sorcery and gains great abilities. But terrible things can happen to this character after a battle."
        es = ""
    }
    // FILE: scripts\skills\effects\sb_frenzy_caster_effect.nut
    // context: sb_frenzy_caster_effect.create.m.Name
    {
        en = "Wicked Frenzy (Caster)"
        es = "Frenesí perverso (lanzador)"
    }
    // context: sb_frenzy_caster_effect.create.m.Description
    {
        en = "+15% to all stats. +30% Damage when attacking enemies within 1 tile. This effect lasts until the end of the battle."
        es = ""
    }
    // FILE: scripts\skills\effects\sb_frenzy_target_effect.nut
    // context: sb_frenzy_target_effect.create.m.Name
    {
        en = "Wicked Frenzy (Target)"
        es = "Frenesí perverso (objetivo)"
    }
    // context: sb_frenzy_target_effect.create.m.Description
    {
        en = "-50% to all stats. This effect lasts until the end of the battle."
        es = ""
    }
    // FILE: scripts\skills\effects\sb_frostblast_effect.nut
    // context: sb_frostblast_effect.create.m.Name
    {
        en = "Chilled (Frost Blast)"
        es = "Enfriado (Ráfaga de escarcha)"
    }
    // en = "This character has been chilled to the bone by cold. With their limbs frozen stiff, it takes a great deal of effort to move in a coordinated fashion. The effect will slowly wear off over <turnsleft:val_tag> more turn(s)."
    // en base_es
    // en = "<turnsleft:val_tag> Action Points"
    // en base_es
    // en = "<v:int_tag> Initiative"
    // en base_es
    // FILE: scripts\skills\effects\sb_great_effect.nut
    // context: sb_great_effect.create.m.Name
    {
        en = "Great Awakening"
        es = "Gran despertar"
    }
    // context: sb_great_effect.create.m.Description
    {
        en = "Skill AP cost reduced by half. Once the effect ends, you cannot take action for 1 turn."
        es = ""
    }
    // FILE: scripts\skills\effects\sb_rain_effect.nut
    // context: sb_rain_effect.create.m.Name
    {
        en = "In Extreme Weather"
        es = "Con tiempo extremo"
    }
    // context: sb_rain_effect.create.m.Description
    {
        en = "-5 Melee skills, Ranged skills, Melee defense, and Ranged defense"
        es = ""
    }
    // FILE: scripts\skills\effects\sb_sguard_effect.nut
    // context: sb_sguard_effect.create.m.Name
    {
        en = "Shield Guard"
        es = "Guardia de escudo"
    }
    // context: sb_sguard_effect.create.m.Description
    {
        en = "This character is under the shield guard effect."
        es = ""
    }
    // context: sb_sguard_effect.getTooltip.text
    {
        en = "99% Less damage taken"
        es = ""
    }
    // FILE: scripts\skills\effects\sb_snake_caster_effect.nut
    // context: sb_snake_caster_effect.create.m.Name
    {
        en = "Entangled (Caster)"
        es = "Enredado (lanzador)"
    }
    // context: sb_snake_caster_effect.create.m.Description
    {
        en = "This character is entangled in a giant serpent."
        es = ""
    }
    // en = "<open:tag>Unable to move<close:tag>"
    // en base_es
    // en = "<open:tag>Unable to use skills<close:tag>"
    // en base_es
    // FILE: scripts\skills\effects\sb_snake_target_effect.nut
    // en = "Entangled"
    // en base_es
    // context: sb_snake_target_effect.create.m.Description
    {
        // this.m.Description = "This character is entangled. Each turn, loss of [color=" + this.Const.UI.Color.NegativeValue + "]10 ~ 15[/color] hitpoints. (This damage permanently cripples enemies instead of killing them)";
        mode = "pattern"
        en = "This character is entangled. Each turn, loss of [color=<this.Const.UI.Color.NegativeValue>]10 ~ 15[/color] hitpoints. (This damage permanently cripples enemies instead of killing them)"
        es = ""
    }
    // context: sb_snake_target_effect.getTooltip.text
    {
        // text = "[color=" + this.Const.UI.Color.NegativeValue + "]-50%[/color] Melee and Ranged Defense"
        mode = "pattern"
        en = "[color=<this.Const.UI.Color.NegativeValue>]-50%[/color] Melee and Ranged Defense"
        es = ""
    }
    // context: sb_snake_target_effect.getTooltip.text
    {
        // text = "[color=" + this.Const.UI.Color.NegativeValue + "]When attacking an enemy, hit chance decreases by -70%[/color]"
        mode = "pattern"
        en = "[color=<this.Const.UI.Color.NegativeValue>]When attacking an enemy, hit chance decreases by -70%[/color]"
        es = ""
    }
    // FILE: scripts\skills\effects\sb_unlrage_effect.nut
    // context: sb_unlrage_effect.create.m.Name
    {
        en = "Unleash the Rage"
        es = "Desatar la furia"
    }
    // FILE: scripts\skills\effects\sbq23_rebuild_effect.nut
    // context: sbq23_rebuild_effect.create.m.Name
    {
        en = "Rebuilding"
        es = "Reconstrucción"
    }
    // context: sbq23_rebuild_effect.getDescription
    {
        // return "This character is heavily weakened in melee and ranged defense. Cannot act for [color=" + this.Const.UI.Color.NegativeValue + "]" + this.m.TurnsLeft + "[/color] turn(s).";
        mode = "pattern"
        en = "This character is heavily weakened in melee and ranged defense. Cannot act for [color=<this.Const.UI.Color.NegativeValue>]<this.m.TurnsLeft>[/color] turn(s)."
        es = ""
    }
    // FILE: scripts\skills\effects\sbq25_battlescar_effect.nut
    // context: sbq25_battlescar_effect.create.m.Name
    {
        en = "Battle Scar"
        es = "Cicatriz de batalla"
    }
    // context: sbq25_battlescar_effect.create.m.Description
    {
        en = "Gains a bonus of +8% Damage per Temporary Injury and +25% Damage per Permanent Injury until the end of this combat."
        es = ""
    }
    // FILE: scripts\skills\effects\sbq27_psteed_effect.nut
    // context: sbq27_psteed_effect.onRemoved.actor.hasSprite()
    {
        en = "psteed"
        es = ""
    }
    // FILE: scripts\skills\effects\sbq8_domi_effect.nut
    // context: sbq8_domi_effect.create.m.Name
    {
        en = "Entrapped"
        es = "Atrapado"
    }
    // context: sbq8_domi_effect.create.m.Description
    {
        en = "Reduces damage dealt by 30% and increases damage received by 30%."
        es = ""
    }
    // FILE: scripts\events\events\fantasy_monster_encounter_18_event.nut
    // en = "A"
    // en = "B1"
    // en = "C"
    // FILE: scripts\events\events\scenario\xxcustom_hero_intro_event.nut
    // en = "Start"
    // FILE: scripts\items\accessory\xxdefring.nut
    // context: xxdefring.create.m.Name
    {
        en = "Ring of Protection (Disabled)"
        es = "Anillo de protección (desactivado)"
    }
    // context: xxdefring.create.m.Description
    {
        en = "This item does not work in Legend, Reforged Mod."
        es = ""
    }
    // FILE: scripts\items\armor_upgrades\xxcape_upgrade.nut
    // context: xxcape_upgrade.create.m.Name
    {
        en = "Warrior Cape (Disabled)"
        es = "Capa de guerrero (desactivada)"
    }
    // context: xxcape_upgrade.create.m.Description
    {
        en = "This item does not work in Legend Mod."
        es = ""
    }
    // FILE: scripts\items\misc\xxsc_armor.nut
    // context: xxsc_armor.create.m.Name
    {
        en = "Gambling Item (Disabled)"
        es = "Objeto de azar (desactivado)"
    }
    // FILE: scripts\items\misc\xxtransmog_armor.nut
    // context: xxtransmog_armor.create.m.Name
    {
        en = "Transmog Kit (Disabled)"
        es = "Kit de transfiguración (desactivado)"
    }
    // FILE: scripts\items\weapons\xxlefts.nut
    // context: xxlefts.create.m.Name
    {
        en = "Left Handed Sword (Disabled)"
        es = "Espada de mano izquierda (desactivada)"
    }
    // FILE: scripts\items\weapons\xxkatar.nut
    // context: xxkatar.create.m.Name
    {
        en = "Katar (Reforged Mod)"
        es = "Katar (mod Reforged)"
    }
    // FILE: scripts\items\weapons\xxringblade.nut
    // context: xxringblade.create.m.Name
    {
        en = "Ring Blade (Reforged Mod)"
        es = "Hoja anular (mod Reforged)"
    }
    // context: xxringblade.create.m.Categories
    {
        en = "Weapon, One-Handed"
        es = ""
    }
]
::Rosetta.add(rosetta, pairs);
