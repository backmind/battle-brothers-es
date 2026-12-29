if (!("Rosetta" in getroottable())) return;
if (::Hooks.SQClass.ModVersion(::Rosetta.Version) < ::Hooks.SQClass.ModVersion("0.5.0")) return;

local rosetta = {
    mod = {id = "mod_fantasybro", version = "7.2b"}
    author = "..."
    lang = "es"
}
local pairs = [
    // FILE: scripts\!mods_preload\!config\mod_xx_config.nut
    // en = "Corpse"
    // en = "black"
    // en = "grey"
    // en = "brown"
    // en = "blonde"
    // en = "red"
    // context: gt.FantasySkillList
    // en = "sbq1_propaganda_skill"  // identificador de habilidad
    // context: gt.FantasySkillList
    // en = "sbq2p_honest_skill"  // identificador de habilidad
    // context: gt.FantasySkillList
    // en = "sbq3p_shieldf_skill"  // identificador de habilidad
    // context: gt.FantasySkillList
    // en = "sbq4_dragonkick_skill"  // identificador de habilidad
    // context: gt.FantasySkillList
    // en = "sbq5_wrath_skill"  // identificador de habilidad
    // context: gt.FantasySkillList
    // en = "sbq6_bigfire_skill"  // identificador de habilidad
    // context: gt.FantasySkillList
    // en = "sbq7_bug_skill"  // identificador de habilidad
    // context: gt.FantasySkillList
    // en = "sbq8_uproot_skill"  // identificador de habilidad
    // context: gt.FantasySkillList
    // en = "sbq9_domi_skill"  // identificador de habilidad
    // context: gt.FantasySkillList
    // en = "sbq10p_bluff_skill"  // identificador de habilidad
    // context: gt.FantasySkillList
    // en = "sbq11_poking_skill"  // identificador de habilidad
    // context: gt.FantasySkillList
    // en = "sbq12_swipe_skill"  // identificador de habilidad
    // context: gt.FantasySkillList
    // en = "sbq13p_rhythm_skill"  // identificador de habilidad
    // context: gt.FantasySkillList
    // en = "sbq14p_dgambler_skill"  // identificador de habilidad
    // context: gt.FantasySkillList
    // en = "sbq15p_frontliner_skill"  // identificador de habilidad
    // context: gt.FantasySkillList
    // en = "sbq16p_bsage_skill"  // identificador de habilidad
    // context: gt.FantasySkillList
    // en = "sbq17p_marksmanship_skill"  // identificador de habilidad
    // context: gt.FantasySkillList
    // en = "sbq18_mend_skill"  // identificador de habilidad
    // context: gt.FantasySkillList
    // en = "sbq19_sumvenomorph_skill"  // identificador de habilidad
    // context: gt.FantasySkillList
    // en = "sbq20p_darkaura_skill"  // identificador de habilidad
    // context: gt.FantasySkillList
    // en = "sbq21p_fortress_skill"  // identificador de habilidad
    // context: gt.FantasySkillList
    // en = "sbq22_kiting_skill"  // identificador de habilidad
    // context: gt.FantasySkillList
    // en = "sbq23_rebuild_skill"  // identificador de habilidad
    // context: gt.FantasySkillList
    // en = "sbq24_spikeshower_skill"  // identificador de habilidad
    // context: gt.FantasySkillList
    // en = "sbq25_battlescar_skill"  // identificador de habilidad
    // context: gt.FantasySkillList
    // en = "sbq26p_rodelero_skill"  // identificador de habilidad
    // context: gt.FantasySkillList
    // en = "sbq27_psteed_skill"  // identificador de habilidad
    // context: gt.FantasySkillList
    // en = "sbq28p_vitality_skill"  // identificador de habilidad
    // context: gt.FantasySkillList
    // en = "sbq29p_marathoner_skill"  // identificador de habilidad
    // context: gt.FantasySkillList
    // en = "sbq30_chainnet_skill"  // identificador de habilidad
    // context: gt.FantasySpellbookact.skname
    // en = "actives.<sk_type[i]>"  // identificador de habilidad construido en código
    // FILE: scripts\!mods_preload\!config\mod_xx_string.nut
    // context: gt.Const.Strings.FT.SkillList
    {
        en = "[color=#93c445]1. Accidental Attack : [/color]Attack the target with melee weapon. Hit chance is reversed so the attack must miss to deal damage. (Melee Skill, Requirements: Melee Weapon)\n\n[color=#93c445]2. Acid Grenade : [/color]Throws an acid grenade at the target area, corroding armor and helmet. (Requirements: Crown)\n\n[color=#93c445]3. Backstab : [/color]Move behind the target to attack their head. Daze the target, even if it misses. (Melee Skill, Requirements: Dagger)\n\n[color=#93c445]4. Bear Trap : [/color]Place a bear trap on an empty tile.\n\n[color=#93c445]5. Berserker Charge : [/color]Charges to the target tile, attacking enemies around the landing tile. Damaged enemies are staggered. (Melee Skill)\n\n[color=#93c445]6. Black Magic Grenade : [/color]Throws a magic grenade that has a random negative effect on the target area. (Requirements: Crown)\n\n[color=#93c445]7. Blessing : [/color]Gives various beneficial effects to the target.\n\n[color=#93c445]8. Bloodletting Therapy : [/color]Heals an ally using bloodletting therapy. This skill can also be used on oneself.\n\n[color=#93c445]9. Blood Lust : [/color]Increases combat power with blood lust. This skill can also be used on oneself. When casting a skill, the caster loses HP.\n\n[color=#93c445]10. Bribe : [/color]Bribe the target enemy. The target who received the bribe has a chance to give up the battle. (Requirements: Crown)\n\n[color=#93c445]11. Cannon Barrage : [/color]After 3 turns, bombard the selected area. (Requirements: Crown)\n\n[color=#93c445]12. Brute Toss : [/color]Throws the target to the designated tile, dealing damage. (Takedown Skill)\n\n[color=#93c445]13. Battle Command : [/color]Command all allies to use Shield Wall, Spear Wall, and Riposte\n\n[color=#93c445]14. Concentration : [/color]Use all AP this turn. Gain beneficial buffs until the next turn.\n\n[color=#93c445]15. Perfect Aimed Throw : [/color]Deals powerful damage to an enemy located 3 tiles away. (Ranged Skill, Requirements: Javelin / Throwing Axe / Throwing Spear / Staff Sling / Spiked Bolas)\n\n[color=#93c445]16. Battle Cure : [/color]Removes various negative effects. (Requirements: Crown)\n\n[color=#93c445]17. Demonize : [/color]Gains great power through evil sorcery. But it could come with a terrible cost.\n\n[color=#93c445]18. Devastating Blow : [/color]Use a powerful strike with a melee weapon. It puts a lot of strain on the weapon. (Requirements: Melee Weapon)\n\n[color=#93c445]19. Drain Blood : [/color]Cast on a bleeding target to deal damage and restore the caster's fatigue. This effect is enhanced by stacks of bleeding on the target.\n\n[color=#93c445]20. Earthquake : [/color]Shakes the ground with magic, inflicting negative effects on targets in the area. Has no effect on caster himself.\n\n[color=#93c445]21. Electric Shock : [/color]Deal electrical damage to the target and stun.\n\n[color=#93c445]22. Feast : [/color]Feast on a corpse to regain health and reduce fatigue.\n\n[color=#93c445]23. Fire Ball : [/color]Casts a powerful fireball spell that explodes at the target location. Can hit many targets. (Ranged Skill)\n\n[color=#93c445]24. Hellfire Grenade : [/color]Throws a grenade that emits malicious magical flames, burning 7 tiles. (Requirements: Crown)\n\n[color=#93c445]25. Flame Wave : [/color]Burns and dazes multiple targets in a straight line. (Requirements: Crown)\n\n[color=#93c445]26. Fling Back : [/color]Throws the target behind the caster, dealing damage. (Melee, Takedown Skill)\n\n[color=#93c445]27. Force of Nature : [/color]Roots and damages the target with poisonous vines.\n\n[color=#93c445]28. Wicked Frenzy : [/color]Steals the power of your allies to strengthen yourself. This effect lasts until the end of the battle.\n\n[color=#93c445]29. Frost Blast : [/color]Casts a powerful cold spell. The area affected by the skill turns into a snow tile, and units located at that point become cold. (Ranged Skill)\n\n[color=#93c445]30. Gale Force : [/color]A strong wind knocks the target back and deals damage. (Ranged Skill)\n\n[color=#93c445]31. Great Awakening : [/color]Use all AP this turn to activate Great Awakening next turn.\n\n[color=#93c445]32. Headbutt : [/color]Deals damage to a single target. Always hit the head. (Melee Skill)\n\n[color=#93c445]33. Magical Healing : [/color]Restores a friendly target's health, armor and helmet.\n\n[color=#93c445]34. Camouflage : [/color]Creates a bush and hides at the current position. While hidden, deals 15% more damage and takes 15% less damage.\n\n[color=#93c445]35. Holy spear : [/color]Throws a holy spear filled with divine magic power at the enemy. Damage is increased if there are many friendly characters with this skill near the caster. (Ranged Skill) (This skill can be learned by multiple mercenaries.)\n\n[color=#93c445]36. Judo throw : [/color]Throws the target behind the caster, dealing damage. (Melee, Takedown Skill)\n\n[color=#93c445]37. Kick : [/color]Attacks the enemy with a kick. Duelist perks apply. Can hit the head. (Melee Skill)\n\n[color=#93c445]38. Line Breaker : [/color]Knock the target 1 tile back, dealing damage. The caster moves to the location where the target was originally. (Melee, Takedown Skill)\n\n[color=#93c445]39. Magical Song : [/color]Sing a magical song to relieve the fatigue of allies.\n\n[color=#93c445]40. Thunderstorm : [/color]Inflicts ranged damage to enemies within 2 tiles around you. (Ranged Skill)\n\n[color=#93c445]41. Forced March : [/color]When not in melee combat, move 1 tile without using AP.\n\n[color=#93c445]42. Mark : [/color]Exposes the target's weaknesses and reduces melee and ranged defense.\n\n[color=#93c445]43. Miracle : [/color]Heal and lower fatigue nearby allies. No effect on self.\n\n[color=#93c445]44. Stealing : [/color]Steals random crowns and dazes the target.\n\n[color=#93c445]45. Multi Shot : [/color]Shoots arrows at up to 3 targets. (Ranged Skill, Requirements: Bow or Crossbow)\n\n[color=#93c445]46. Penetrating Shot : [/color]Penetrates the target with a powerful shot. Attacks up to 2 additional targets in a line behind the target. (Ranged Skill, Requirements: Bow or Crossbow)\n\n[color=#93c445]47. Surrounding Strike : [/color]Deals a powerful attack when at least 3 your allies are within 1 tile of the target. (Melee Skill, Requirements: Melee Weapon)\n\n[color=#93c445]48. Telekinetic Explosion : [/color]Inflicts 25 fatigue to targets in the target area and pushes them out of the center.\n\n[color=#93c445]49. Abyssal Grab : [/color]Pulls a distant enemy target towards you and binds it with tentacles.\n\n[color=#93c445]50. Purifying Flame : [/color]Cast a spell that exterminate undead in a wide area in front. Only affects enemy undead targets.\n\n[color=#93c445]51. Extreme Weather : [/color]Causes abnormal weather, reduces the melee skills, ranged skills, melee defense, and ranged defense of all enemies on the battlefield (Requirements: Crown)\n\n[color=#93c445]52. Courage Boost : [/color]Increases the target's morale to the maximum and decreases fatigue by 30. Can be used on allies.\n\n[color=#93c445]53. Boulder Throw : [/color]Throws a huge boulder at an enemy, dealing damage. Ranged damage type. Duelist perks apply. Can hit the head. (Ranged Skill)\n\n[color=#93c445]54. Throw Dirt : [/color]Throws dirt at the target, reducing attack power and initiative.\n\n[color=#93c445]55. Banshee Scream : [/color]Inflicts Expose Weakness on targets in a wide area in front.\n\n[color=#93c445]56. Shield Guard : [/color]Reduces damage received by the target by 99% this turn. The caster loses 20% of current shield durability. This skill can also be used on oneself. (Requirements: Shield)\n\n[color=#93c445]57. Shadow Walk : [/color]Ignore zone of control and teleports to the target tile.\n\n[color=#93c445]58. Shield Bash : [/color]Attack the target with a shield. Always 68% chance to hit. (Requirements: Shield)\n\n[color=#93c445]59. Shockwave : [/color]Create a shockwave with weapon to attack targets in a straight line. Can hit up to 5 targets in a straight line. (Melee Skillm, Requirements:Melee Weapon)\n\n[color=#93c445]60. Cursed Words : [/color]Reduces morale and dazes the target.\n\n[color=#93c445]61. Serpent Bind : [/color]Binds the caster and target to two giant serpents. If either the caster or the target becomes unbound, so will the other.\n\n[color=#93c445]62. Double Edge : [/color]Attack the target (25% chance), or attack self (25% chance), or both (50% chance). (Requirements: Melee Weapon)\n\n[color=#93c445]63. Storm Fury : [/color]Only attacks enemies within 1 tile. This skill always deals max damage. (Melee Skill, Requirements: Melee Weapon)\n\n[color=#93c445]64. Fury Strike : [/color]Uses 100 fury points to strike the target 3 times. (Melee Skill, Requirements: Unarmed / Cestus)\n\n[color=#93c445]65. Summon Fiend : [/color]Summons a powerful monster for a limited time.\n\n[color=#93c445]66-1. Raise Dead : [/color]Resurrects a corpse as a skeleton minion.\n[color=#93c445]66-2 Unholy Bless : [/color]Make one of your skeleton minion permanently stronger with unholy magic.\n\n[color=#93c445]67. Summon Spirit Wolf : [/color]Summon Spirit Wolf and send him charging into the enemy.\n\n[color=#93c445]68. Forced Swap : [/color]Switch positions with the target.\n\n[color=#93c445]69. Grappling : [/color]Inflict fatigue and disarm the target. (Takedown Skill)\n\n[color=#93c445]70. Tai Chi Weapon Form : [/color]Gain Riposte and Spearwall effects. Affected by Sword and Spear mastery. (Requirements: Melee Weapon)\n\n[color=#93c445]71. Silent Takedown : [/color]Put the enemy to sleep, inflict fatigue, and ensnare the target with a net to prevent movement. (Takedown Skill)\n\n[color=#93c445]72. Unleash the Rage : [/color]Releases inner rage, greatly increasing combat abilities.\n\n[color=#93c445]73. Unspeakable Ritual : [/color]Deals armor-ignoring damage equal to 50% of the target\\'s currently accumulated fatigue.\n\n[color=#93c445]74. Warcry : [/color]Let out a terrifying roar that negatively affects nearby enemies.\n\n[color=#93c445]75. Flood Bomb : [/color]Fills the 7 tiles containing the spot with a large amount of water, dealing damage and turning the terrain into a swamp. (Requirements: Crown)\n\n[color=#93c445]76. Whirlwind Attack : [/color]Only attacks enemies within 2 tile. (Melee Skill, Requirements: One-Handed Melee Weapon)\n\n[color=#93c445]77-1. Riding a Giant Wolf : [/color]Summon and ride a giant wolf.\n[color=#93c445]77-2. Bite : [/color]Bites the enemy\n\n[color=#93c445]78. Point Blank Shot : [/color]Attacks enemies with extremely powerful close-range fire. The powerful recoil can knock back targets and yourself.(Ranged Skill, Requirements: Handgonne / Hextech Rifle)\n\n[color=#93c445]79. Agile Killer (passive) : [/color]If you are faster than the target when attacking, you gain a bonus to melee and ranged skills. If you are faster than the attacker when attacked, you gain a bonus to melee and ranged defense.\n\n[color=#93c445]80. Transcendence (passive) : [/color]+2 All Stats. (This skill can be learned by multiple mercenaries.) (This skill can be learned multiple times.)\n\n[color=#93c445]81. Banner Lord (passive) : [/color]When equipped with the Battle Standard (banner): +20 Damage, +5 All Stats.\n\n[color=#93c445]82. Battle Trance (passive) : [/color]You become stronger after using a lot of fatigue.\n\n[color=#93c445]83. Vengeance (passive) : [/color]Once per turn, deals non-lethal damage when this character successfully attacks or dodges.\n\n[color=#93c445]84. Mana Mastery (passive) : [/color]Gain bonus damage based on current Bravery.\n\n[color=#93c445]85. Challenger (passive) : [/color]+50% Damage, +5 Melee Skills, +5 Ranged Skills when surrounded by 3 or more enemies.\n\n[color=#93c445]86. Adaptive Counter (passive) : [/color]Gain bonuses to Melee Skill and Ranged Skill based on Ranged Defense.\n\n[color=#93c445]87. Desolator (passive) : [/color]Increase AOE Damage with each following perk : #Crippling Strikes, #Executioner, #Fearsome\n\n[color=#93c445]88. Drunken Master (passive) : [/color]Increased combat skills when drunk.\n\n[color=#93c445]89. Goblin Weaponology (passive) : [/color]When using the Goblin named weapon: 55% chance to gain +100% Armor Penetration and +10 Melee Defense at the start of the turn (lasts 1 turn)\n\n[color=#93c445]90. Harden Skin (passive) : [/color]Beneficial effects can be achieved by not wearing armor, helmet.\n\n[color=#93c445]91. Head Collector (passive) : [/color]+15% Chance to hit head. On hitting the head, restores 10 Fatigue.\n\n[color=#93c445]92. Poor Man's Weapon (passive) : [/color]Gain beneficial effects when using a weak weapon.\n\n[color=#93c445]93. Kensei (passive) : [/color]Enhances the basic attack skill when using a sword. The Swordmaster(background) provides additional benefits.\n\n[color=#93c445]94. Last Stand (passive) : [/color]+100% damage increase when current morale status is Wavering or Breaking\n\n[color=#93c445]95. Lifestealer (passive) : [/color]When attacking, 30% damage lifesteal on hit\n\n[color=#93c445]96. Masochism (passive) : [/color]This character enjoys its own pain and becomes stronger as they take more damage.\n\n[color=#93c445]97. Oddball (passive) : [/color]+10% Damage per specific perk: #Resilient, #Steel brow, #Backstabber, #Anticipation, #Relentless, #Taunt, #Reach advantage, #Overwhelm, #Lone Wolf, #Head hunter\n\n[color=#93c445]98. Orc Weaponology (passive) : [/color]When using an Orc weapon or shield: +9 Fatigue Recovery per turn\n\n[color=#93c445]99. Outsider (passive) : [/color]With no ally within 2 tiles of distance, gain a +9 bonus to Melee Skill, Ranged Skill, Melee Defense, Ranged Defense, and Resolve.\n\n[color=#93c445]100. Warm-up (passive) : [/color]+5 All Stats. But unable to act for 1 turns at the start of battle.\n\n[color=#93c445]101. Prudence (passive) : [/color]+12 Melee Defense. +12 Ranged Defense. When Fleeing state: 75% chance become Breaking state at start of turn. Additional Action Point per tile moved.\n\n[color=#93c445]102. Rapid Reflexes (passive) : [/color]+20 initiative. -20% reduced damage taken.\n\n[color=#93c445]103. Self Care (passive) : [/color]Fully restores own hitpoints and gear durability after winning a battle. Removes semi/temporary injuries. Has a 5% chance to remove permanent injuries and all other negative effects.\n\n[color=#93c445]104. Sharpshooter (passive) : [/color]Grants bonus damage per tile of distance to the target when using a Bow or Crossbow skill.\n\n[color=#93c445]105. Skull Surgery (passive) : [/color]On hitting the head, 10 Piercing Damage and Exposed Weakness (-10 Defense for 2 turns). Triggers only once per turn.\n\n[color=#93c445]106. Steel Thorn (passive) : [/color]Grants bonus Melee Damage, Melee Skill, and Melee Defense when you have the Spear Wall or Riposte buff.\n\n[color=#93c445]107. Veteran (passive) : [/color]Melee and Ranged skills increase proportionally to the number of working days.\n\n[color=#93c445]108. Propaganda : [/color]Target an enemy or ally to gain distinct reputaion and renown effects (Active). Also, +50% Experience Gain (Passive).\n\n[color=#93c445]109. Honest Attacker (passive) : [/color]Damage increased by +30%. Head attack probability is reduced to 0%.\n\n[color=#93c445]110. Shield of Faith (passive) : [/color]When equipped with a Shield : +25 Max Fatigue +10 Bravery (This effect is doubled when it is a named or legendary shield)\n\n[color=#93c445]111. Dragon Tooth Kick : [/color]Jumps towards a target 2 tiles away and strikes with a powerful flying kick. When hit, the target is knocked back.\n\n[color=#93c445]112. Wrath of Davkul : [/color]Deals damage to all enemies. (Requirements: Crown)\n\n[color=#93c445]113. Armageddon : [/color]Damages all, including self. (Requirements: Crown)\n\n[color=#93c445]114. Swarm of Insects : [/color]Summons a swarm of insects to weaken the target.\n\n[color=#93c445]115. Uproot : [/color]Massive roots emerge from the ground, damaging only enemies in a straight line and inflicting the Staggered status.\n\n[color=#93c445]116. Battle Domination Aura : [/color]While active, consumes 3 Fatigue at the start of a new round to grant a buff to all allies within 2 tiles for this round, increasing all their stats by +3.\n\n[color=#93c445]117. Tactical Bluff (passive) : [/color]Takes reduced damage and gains bonus resolve for the first few turns.\n\n[color=#93c445]118. Poking : [/color]A quick attack, with a random hit chance penalty applied in each battle. (Melee skill, Requirements: One-Handed Dagger / One-Handed Sword / One-Handed Spear)\n\n[color=#93c445]119. Spirit Swipe : [/color]Inflicts bleeding on enemies in the selected area, ignoring bleed immunity.\n\n[color=#93c445]120. Combat Rhythm (passive) : [/color]Deal +50% damage every 3rd turn.\n\n[color=#93c445]121. Deadly Gambler (passive) : [/color]+25% Damage. -7 Melee and Ranged Skill.\n\n[color=#93c445]122. Frontliner (passive) : [/color]+15% Damage when engaged in melee (in ZOC)\n\n[color=#93c445]123. Battle Sage (passive) : [/color]When Resolve is 50 or higher, Melee and Ranged Skills gain a bonus. (Max : 36)\n\n[color=#93c445]124. Marksmanship (passive) : [/color]+20% Ranged Damage\n\n[color=#93c445]125. Arcane Mend : [/color]Restores a friendly target's equipment\n\n[color=#93c445]126. Summon Venomorph : [/color]Summon the ranged creature, Venomorph.\n\n[color=#93c445]127. Dark Aura (passive) : [/color]At the start of every 2rd turn, targets within 1 tile of you lose 35 HP. (This effect cannot reduce HP below 1)\n\n[color=#93c445]128. Living Fortress (passive) : [/color]Bonus Melee and Ranged Defense per specific perk: #Resilient, #Anticipation, #Fortified mind, #Steel brow, #Shield expert, #Underdog, #Indomitable\n\n[color=#93c445]129. Kiting (passive) : [/color]If you are not engaged in melee (ZOC) after attacking, you can move 1 tile at no AP cost.\n\n[color=#93c445]130. Rebuild (passive) : [/color]Restores your hitpoints, helmet and armor durability to 50% of their maximum.\n\n[color=#93c445]131. Spike Shower : [/color]Attacks 4 tiles in a cone shape. (Melee Skill, Requirements: Spear, Polearm)\n\n[color=#93c445]132. Battle Scar : [/color]The designated target gains a bonus of +8% Damage per Temporary Injury and +25% Damage per Permanent Injury until the end of this combat. This skill can also be used on oneself.\n\n[color=#93c445]133. Rodelero (passive) : [/color]While a shield is equipped, grants +10% Damage. Also enables the Duelist perk (if learned).\n\n[color=#93c445]134. Riding a Phantom Steed : [/color]Summon and ride a phantom steed.\n\n[color=#93c445]135. Adaptive Vitality (passive) : [/color]Gain bonuses to Health and Max Fatigue based on Ranged Defense.\n\n[color=#93c445]136. Marathoner (passive) : [/color]Gain bonuses to Health and Max Fatigue based on Initiative.\n\n[color=#93c445]137. Chain Net (passive) : [/color]Throw a net that chains between nearby enemies, entangling up to three targets. (Requirements:  Throwing Net)"
        es = "[color=#93c445]1. Ataque accidental: [/color]Ataca al objetivo con un arma cuerpo a cuerpo. La probabilidad de acertar se invierte, así que el ataque tiene que fallar para hacer daño. (Habilidad cuerpo a cuerpo, Requisitos: arma cuerpo a cuerpo)\n\n[color=#93c445]2. Granada de ácido: [/color]Lanza a la zona objetivo una granada de ácido que corroe la armadura y el casco. (Requisitos: coronas)\n\n[color=#93c445]3. Puñalada por la espalda: [/color]Se coloca detrás del objetivo para atacarle a la cabeza. Atonta al objetivo aunque falle. (Habilidad cuerpo a cuerpo, Requisitos: daga)\n\n[color=#93c445]4. Cepo: [/color]Coloca un cepo para osos en una casilla vacía.\n\n[color=#93c445]5. Carga berserker: [/color]Carga hasta la casilla objetivo y ataca a los enemigos alrededor de la casilla de llegada. Los enemigos dañados quedan tambaleantes. (Habilidad cuerpo a cuerpo)\n\n[color=#93c445]6. Granada de magia negra: [/color]Lanza una granada mágica con un efecto negativo aleatorio sobre la zona objetivo. (Requisitos: coronas)\n\n[color=#93c445]7. Bendición: [/color]Otorga varios efectos beneficiosos al objetivo.\n\n[color=#93c445]8. Terapia de sangría: [/color]Cura a un aliado mediante una sangría. Esta habilidad también puede usarse sobre uno mismo.\n\n[color=#93c445]9. Sed de sangre: [/color]Aumenta el poder de combate con sed de sangre. Esta habilidad también puede usarse sobre uno mismo. Al lanzarla, el lanzador pierde puntos de vida.\n\n[color=#93c445]10. Soborno: [/color]Soborna al enemigo objetivo. El objetivo sobornado tiene una probabilidad de abandonar la batalla. (Requisitos: coronas)\n\n[color=#93c445]11. Andanada de cañón: [/color]Tras 3 turnos, bombardea la zona seleccionada. (Requisitos: coronas)\n\n[color=#93c445]12. Lanzamiento brutal: [/color]Lanza al objetivo a la casilla designada, causándole daño. (Habilidad de derribo)\n\n[color=#93c445]13. Orden de batalla: [/color]Ordena a todos los aliados usar Muro de escudos, Muro de lanzas y Contraataque\n\n[color=#93c445]14. Concentración: [/color]Gasta todos los PA de este turno. Obtiene mejoras beneficiosas hasta el turno siguiente.\n\n[color=#93c445]15. Lanzamiento perfecto: [/color]Causa un daño enorme a un enemigo situado a 3 casillas. (Habilidad a distancia, Requisitos: Jabalina / Hacha arrojadiza / Lanza arrojadiza / Fustíbalo / Bolas con pinchos)\n\n[color=#93c445]16. Cura de batalla: [/color]Elimina varios efectos negativos. (Requisitos: coronas)\n\n[color=#93c445]17. Demonización: [/color]Obtiene un gran poder mediante hechicería maligna. Pero puede tener un precio terrible.\n\n[color=#93c445]18. Golpe devastador: [/color]Asesta un golpe poderoso con un arma cuerpo a cuerpo. Castiga mucho el arma. (Requisitos: arma cuerpo a cuerpo)\n\n[color=#93c445]19. Drenar sangre: [/color]Se lanza sobre un objetivo que sangra para causarle daño y recuperar fatiga del lanzador. El efecto se potencia con cada acumulación de sangrado del objetivo.\n\n[color=#93c445]20. Terremoto: [/color]Sacude el suelo con magia e inflige efectos negativos a los objetivos de la zona. No afecta al propio lanzador.\n\n[color=#93c445]21. Descarga eléctrica: [/color]Causa daño eléctrico al objetivo y lo aturde.\n\n[color=#93c445]22. Festín: [/color]Se da un festín con un cadáver para recuperar vida y reducir la fatiga.\n\n[color=#93c445]23. Bola de fuego: [/color]Lanza un poderoso hechizo de bola de fuego que explota en la posición objetivo. Puede alcanzar a muchos objetivos. (Habilidad a distancia)\n\n[color=#93c445]24. Granada infernal: [/color]Lanza una granada que desprende llamas mágicas malignas y quema 7 casillas. (Requisitos: coronas)\n\n[color=#93c445]25. Ola de llamas: [/color]Quema y atonta a varios objetivos en línea recta. (Requisitos: coronas)\n\n[color=#93c445]26. Arrojar hacia atrás: [/color]Lanza al objetivo detrás del lanzador, causándole daño. (Cuerpo a cuerpo, Habilidad de derribo)\n\n[color=#93c445]27. Fuerza de la naturaleza: [/color]Enraíza y daña al objetivo con enredaderas venenosas.\n\n[color=#93c445]28. Frenesí perverso: [/color]Roba el poder de tus aliados para fortalecerte. El efecto dura hasta el final de la batalla.\n\n[color=#93c445]29. Ráfaga de escarcha: [/color]Lanza un poderoso hechizo de frío. La zona afectada se convierte en casilla de nieve y las unidades que estén en ella quedan enfriadas. (Habilidad a distancia)\n\n[color=#93c445]30. Vendaval: [/color]Un viento fuerte empuja hacia atrás al objetivo y le causa daño. (Habilidad a distancia)\n\n[color=#93c445]31. Gran despertar: [/color]Gasta todos los PA de este turno para activar Gran despertar el turno siguiente.\n\n[color=#93c445]32. Cabezazo: [/color]Causa daño a un solo objetivo. Siempre acierta en la cabeza. (Habilidad cuerpo a cuerpo)\n\n[color=#93c445]33. Curación mágica: [/color]Restaura la vida, la armadura y el casco de un objetivo aliado.\n\n[color=#93c445]34. Camuflaje: [/color]Crea un arbusto y se esconde en la posición actual. Mientras está oculto, causa un 15% más de daño y recibe un 15% menos.\n\n[color=#93c445]35. Lanza sagrada: [/color]Arroja al enemigo una lanza sagrada cargada de poder mágico divino. El daño aumenta si hay muchos personajes aliados con esta habilidad cerca del lanzador. (Habilidad a distancia) (Esta habilidad puede aprenderla más de un mercenario.)\n\n[color=#93c445]36. Lanzamiento de judo: [/color]Lanza al objetivo detrás del lanzador, causándole daño. (Cuerpo a cuerpo, Habilidad de derribo)\n\n[color=#93c445]37. Patada: [/color]Ataca al enemigo con una patada. Se aplica la ventaja Duelista. Puede acertar en la cabeza. (Habilidad cuerpo a cuerpo)\n\n[color=#93c445]38. Rompelíneas: [/color]Empuja al objetivo 1 casilla hacia atrás, causándole daño. El lanzador se mueve a la posición original del objetivo. (Cuerpo a cuerpo, Habilidad de derribo)\n\n[color=#93c445]39. Canción mágica: [/color]Entona una canción mágica para aliviar la fatiga de los aliados.\n\n[color=#93c445]40. Tormenta eléctrica: [/color]Inflige daño a distancia a los enemigos situados a 2 casillas o menos de ti. (Habilidad a distancia)\n\n[color=#93c445]41. Marcha forzada: [/color]Cuando no está trabado en cuerpo a cuerpo, se mueve 1 casilla sin gastar PA.\n\n[color=#93c445]42. Marcar: [/color]Expone las debilidades del objetivo y reduce su defensa cuerpo a cuerpo y a distancia.\n\n[color=#93c445]43. Milagro: [/color]Cura y reduce la fatiga de los aliados cercanos. No afecta a uno mismo.\n\n[color=#93c445]44. Robo: [/color]Roba una cantidad aleatoria de coronas y atonta al objetivo.\n\n[color=#93c445]45. Disparo múltiple: [/color]Dispara flechas a hasta 3 objetivos. (Habilidad a distancia, Requisitos: arco o ballesta)\n\n[color=#93c445]46. Disparo penetrante: [/color]Atraviesa al objetivo con un disparo poderoso. Ataca hasta a 2 objetivos más en línea detrás del objetivo. (Habilidad a distancia, Requisitos: arco o ballesta)\n\n[color=#93c445]47. Golpe envolvente: [/color]Asesta un ataque poderoso cuando al menos 3 de tus aliados están a 1 casilla del objetivo. (Habilidad cuerpo a cuerpo, Requisitos: arma cuerpo a cuerpo)\n\n[color=#93c445]48. Explosión telecinética: [/color]Inflige 25 de fatiga a los objetivos de la zona y los empuja fuera del centro.\n\n[color=#93c445]49. Agarre abisal: [/color]Atrae hacia ti a un enemigo lejano y lo inmoviliza con tentáculos.\n\n[color=#93c445]50. Llama purificadora: [/color]Lanza un hechizo que extermina a los no muertos en una zona amplia al frente. Solo afecta a objetivos no muertos enemigos.\n\n[color=#93c445]51. Clima extremo: [/color]Provoca un clima anómalo que reduce la habilidad cuerpo a cuerpo, la habilidad a distancia, la defensa cuerpo a cuerpo y la defensa a distancia de todos los enemigos del campo de batalla (Requisitos: coronas)\n\n[color=#93c445]52. Inyección de valor: [/color]Sube la moral del objetivo al máximo y reduce su fatiga en 30. Puede usarse sobre aliados.\n\n[color=#93c445]53. Lanzar peñasco: [/color]Lanza un peñasco enorme a un enemigo, causándole daño. Daño de tipo a distancia. Se aplica la ventaja Duelista. Puede acertar en la cabeza. (Habilidad a distancia)\n\n[color=#93c445]54. Lanzar tierra: [/color]Lanza tierra al objetivo, reduciendo su poder de ataque y su iniciativa.\n\n[color=#93c445]55. Grito de banshee: [/color]Inflige Debilidad expuesta a los objetivos de una zona amplia al frente.\n\n[color=#93c445]56. Guardia de escudo: [/color]Reduce un 99% el daño que recibe el objetivo este turno. El lanzador pierde el 20% de la durabilidad actual de su escudo. Esta habilidad también puede usarse sobre uno mismo. (Requisitos: escudo)\n\n[color=#93c445]57. Paso sombrío: [/color]Ignora la zona de control y se teletransporta a la casilla objetivo.\n\n[color=#93c445]58. Golpe de escudo: [/color]Ataca al objetivo con el escudo. Siempre tiene un 68% de probabilidad de acertar. (Requisitos: escudo)\n\n[color=#93c445]59. Onda expansiva: [/color]Crea con el arma una onda expansiva que ataca a los objetivos en línea recta. Puede alcanzar hasta a 5 objetivos en línea recta. (Habilidad cuerpo a cuerpo, Requisitos: arma cuerpo a cuerpo)\n\n[color=#93c445]60. Palabras malditas: [/color]Reduce la moral del objetivo y lo atonta.\n\n[color=#93c445]61. Atadura de serpiente: [/color]Ata al lanzador y al objetivo a dos serpientes gigantes. Si uno de los dos se libera, el otro también.\n\n[color=#93c445]62. Doble filo: [/color]Ataca al objetivo (25% de probabilidad), se ataca a sí mismo (25% de probabilidad) o ambas cosas (50% de probabilidad). (Requisitos: arma cuerpo a cuerpo)\n\n[color=#93c445]63. Furia de tormenta: [/color]Solo ataca a enemigos a 1 casilla. Esta habilidad siempre causa el daño máximo. (Habilidad cuerpo a cuerpo, Requisitos: arma cuerpo a cuerpo)\n\n[color=#93c445]64. Golpe de furia: [/color]Gasta 100 puntos de furia para golpear al objetivo 3 veces. (Habilidad cuerpo a cuerpo, Requisitos: Sin armas / Cesto)\n\n[color=#93c445]65. Invocar engendro: [/color]Invoca a un monstruo poderoso durante un tiempo limitado.\n\n[color=#93c445]66-1. Alzar a los muertos: [/color]Resucita un cadáver como esbirro esquelético.\n[color=#93c445]66-2 Bendición impía: [/color]Fortalece de forma permanente a uno de tus esbirros esqueléticos con magia impía.\n\n[color=#93c445]67. Invocar lobo espiritual: [/color]Invoca a un lobo espiritual y lo lanza a la carga contra el enemigo.\n\n[color=#93c445]68. Intercambio forzado: [/color]Intercambia posiciones con el objetivo.\n\n[color=#93c445]69. Agarre: [/color]Inflige fatiga al objetivo y lo desarma. (Habilidad de derribo)\n\n[color=#93c445]70. Forma de arma de taichí:[/color]Obtiene los efectos de Contraataque y Muro de lanzas. Se beneficia del dominio de la espada y de la lanza. (Requisitos: arma cuerpo a cuerpo)\n\n[color=#93c445]71. Derribo silencioso: [/color]Duerme al enemigo, le inflige fatiga y lo atrapa con una red para impedir que se mueva. (Habilidad de derribo)\n\n[color=#93c445]72. Desatar la furia: [/color]Libera la furia interior, aumentando mucho las capacidades de combate.\n\n[color=#93c445]73. Ritual innombrable: [/color]Causa un daño que ignora la armadura igual al 50% de la fatiga que el objetivo tiene acumulada en ese momento.\n\n[color=#93c445]74. Grito de guerra: [/color]Suelta un rugido aterrador que afecta negativamente a los enemigos cercanos.\n\n[color=#93c445]75. Bomba de inundación: [/color]Llena de agua el punto y las casillas que lo rodean (7 en total), causando daño y convirtiendo el terreno en pantano. (Requisitos: coronas)\n\n[color=#93c445]76. Ataque torbellino: [/color]Solo ataca a enemigos a 2 casillas o menos. (Habilidad cuerpo a cuerpo, Requisitos: arma cuerpo a cuerpo de una mano)\n\n[color=#93c445]77-1. Montar un lobo gigante: [/color]Invoca y monta un lobo gigante.\n[color=#93c445]77-2. Mordisco: [/color]Muerde al enemigo\n\n[color=#93c445]78. Disparo a quemarropa: [/color]Ataca al enemigo con un disparo a corta distancia extremadamente poderoso. El fuerte retroceso puede empujar hacia atrás tanto al objetivo como a ti. (Habilidad a distancia, Requisitos: Cañón de mano / Rifle hextech)\n\n[color=#93c445]79. Asesino ágil (pasiva): [/color]Si eres más rápido que el objetivo al atacar, obtienes una bonificación a Habilidad cuerpo a cuerpo y a distancia. Si eres más rápido que el atacante al ser atacado, obtienes una bonificación a Defensa cuerpo a cuerpo y a distancia.\n\n[color=#93c445]80. Trascendencia (pasiva): [/color]+2 a todos los atributos. (Esta habilidad puede aprenderla más de un mercenario.) (Esta habilidad puede aprenderse varias veces.)\n\n[color=#93c445]81. Señor del estandarte (pasiva): [/color]Con el Estandarte de Batalla (estandarte) equipado: +20 de daño y +5 a todos los atributos.\n\n[color=#93c445]82. Trance de batalla (pasiva): [/color]Te vuelves más fuerte tras gastar mucha fatiga.\n\n[color=#93c445]83. Venganza (pasiva): [/color]Una vez por turno, cuando este personaje ataca con éxito o esquiva, causa daño no letal.\n\n[color=#93c445]84. Maestría de maná (pasiva): [/color]Obtiene daño adicional en función de la Resolución actual.\n\n[color=#93c445]85. Retador (pasiva): [/color]+50% de daño, +5 de Habilidad cuerpo a cuerpo y +5 de Habilidad a distancia cuando te rodean 3 o más enemigos.\n\n[color=#93c445]86. Contra adaptativa (pasiva): [/color]Obtiene bonificaciones a Habilidad cuerpo a cuerpo y Habilidad a distancia en función de la Defensa a distancia.\n\n[color=#93c445]87. Desolador (pasiva): [/color]Aumenta el daño en área con cada una de estas ventajas: #Golpes paralizantes, #Verdugo, #Temible\n\n[color=#93c445]88. Maestro borracho (pasiva): [/color]Mejores habilidades de combate cuando está borracho.\n\n[color=#93c445]89. Armamento goblin (pasiva): [/color]Al usar un arma goblin de renombre: 55% de probabilidad de obtener +100% de penetración de armadura y +10 de Defensa cuerpo a cuerpo al inicio del turno (dura 1 turno)\n\n[color=#93c445]90. Piel endurecida (pasiva): [/color]Se obtienen efectos beneficiosos por no llevar armadura ni casco.\n\n[color=#93c445]91. Coleccionista de cabezas (pasiva): [/color]+15% de probabilidad de acertar en la cabeza. Al acertar en la cabeza, recupera 10 de fatiga.\n\n[color=#93c445]92. Arma de pobre (pasiva): [/color]Obtiene efectos beneficiosos al usar un arma débil.\n\n[color=#93c445]93. Kensei (pasiva): [/color]Mejora la habilidad de ataque básico al usar una espada. El trasfondo Maestro espadachín otorga beneficios adicionales.\n\n[color=#93c445]94. Última resistencia (pasiva): [/color]+100% de daño cuando el estado de moral actual es «Vacilante» o «Viniéndose abajo»\n\n[color=#93c445]95. Robavidas (pasiva): [/color]Al atacar, roba vida equivalente al 30% del daño en cada acierto\n\n[color=#93c445]96. Masoquismo (pasiva): [/color]Este personaje disfruta con su propio dolor y se vuelve más fuerte cuanto más daño recibe.\n\n[color=#93c445]97. Bicho raro (pasiva): [/color]+10% de daño por cada una de estas ventajas: #Resiliente, #Cabeza dura, #Oportunista, #Anticipación, #Implacable, #Provocar, #Ventaja del alcance, #Abrumar, #Lobo solitario, #Cazador de cabezas\n\n[color=#93c445]98. Armamento orco (pasiva): [/color]Al usar un arma o escudo orco: +9 de recuperación de fatiga por turno\n\n[color=#93c445]99. Forastero (pasiva): [/color]Sin ningún aliado a 2 casillas o menos, obtiene +9 a Habilidad cuerpo a cuerpo, Habilidad a distancia, Defensa cuerpo a cuerpo, Defensa a distancia y Resolución.\n\n[color=#93c445]100. Calentamiento (pasiva): [/color]+5 a todos los atributos. Pero no puede actuar durante 1 turno al inicio de la batalla.\n\n[color=#93c445]101. Prudencia (pasiva): [/color]+12 de Defensa cuerpo a cuerpo. +12 de Defensa a distancia. En estado «Huyendo»: 75% de probabilidad de pasar a «Viniéndose abajo» al inicio del turno. Un Punto de acción adicional por casilla recorrida.\n\n[color=#93c445]102. Reflejos rápidos (pasiva): [/color]+20 de Iniciativa. -20% de daño recibido.\n\n[color=#93c445]103. Autocuidado (pasiva): [/color]Restaura por completo sus propios puntos de vida y la durabilidad de su equipo tras ganar una batalla. Elimina las lesiones temporales y semipermanentes. Tiene un 5% de probabilidad de eliminar las lesiones permanentes y todos los demás efectos negativos.\n\n[color=#93c445]104. Tirador experto (pasiva): [/color]Otorga daño adicional por cada casilla de distancia al objetivo al usar una habilidad de arco o ballesta.\n\n[color=#93c445]105. Cirugía craneal (pasiva): [/color]Al acertar en la cabeza, 10 de daño perforante y Debilidad expuesta (-10 de Defensa durante 2 turnos). Solo se activa una vez por turno.\n\n[color=#93c445]106. Espina de acero (pasiva): [/color]Otorga bonificaciones al daño cuerpo a cuerpo, la Habilidad cuerpo a cuerpo y la Defensa cuerpo a cuerpo mientras tengas el efecto de Muro de lanzas o Contraataque.\n\n[color=#93c445]107. Veterano (pasiva): [/color]La Habilidad cuerpo a cuerpo y a distancia aumentan en proporción a los días de servicio.\n\n[color=#93c445]108. Propaganda: [/color]Elige a un enemigo o aliado para obtener distintos efectos de reputación y renombre (activa). Además, +50% de experiencia ganada (pasiva).\n\n[color=#93c445]109. Atacante honesto (pasiva): [/color]Daño aumentado un +30%. La probabilidad de golpear la cabeza se reduce al 0%.\n\n[color=#93c445]110. Escudo de fe (pasiva): [/color]Con un escudo equipado: +25 de Fatiga máxima y +10 de Resolución (El efecto se duplica si el escudo es de renombre o legendario)\n\n[color=#93c445]111. Patada de diente de dragón: [/color]Salta hacia un objetivo a 2 casillas y golpea con una poderosa patada voladora. Si acierta, el objetivo sale despedido hacia atrás.\n\n[color=#93c445]112. Ira de Davkul: [/color]Causa daño a todos los enemigos. (Requisitos: coronas)\n\n[color=#93c445]113. Armagedón: [/color]Daña a todos, incluido uno mismo. (Requisitos: coronas)\n\n[color=#93c445]114. Enjambre de insectos: [/color]Invoca un enjambre de insectos para debilitar al objetivo.\n\n[color=#93c445]115. Desarraigo: [/color]Enormes raíces brotan del suelo, dañando solo a los enemigos en línea recta y dejándolos tambaleantes.\n\n[color=#93c445]116. Aura de dominio de la batalla: [/color]Mientras está activa, consume 3 de Fatiga al inicio de cada ronda para otorgar durante esa ronda una mejora a todos los aliados a 2 casillas o menos: +3 a todos sus atributos.\n\n[color=#93c445]117. Farol táctico (pasiva): [/color]Recibe menos daño y obtiene Resolución adicional durante los primeros turnos.\n\n[color=#93c445]118. Pinchazo: [/color]Un ataque rápido con una penalización aleatoria a la probabilidad de acertar en cada batalla. (Habilidad cuerpo a cuerpo, Requisitos: daga de una mano / espada de una mano / lanza de una mano)\n\n[color=#93c445]119. Zarpazo espiritual: [/color]Inflige sangrado a los enemigos de la zona seleccionada, ignorando la inmunidad al sangrado.\n\n[color=#93c445]120. Ritmo de combate (pasiva): [/color]Causa +50% de daño en cada turno múltiplo de 3.\n\n[color=#93c445]121. Jugador letal (pasiva): [/color]+25% de daño. -7 de Habilidad cuerpo a cuerpo y a distancia.\n\n[color=#93c445]122. Primera línea (pasiva): [/color]+15% de daño cuando está trabado en cuerpo a cuerpo (en zona de control)\n\n[color=#93c445]123. Sabio de batalla (pasiva): [/color]Con Resolución de 50 o más, la Habilidad cuerpo a cuerpo y a distancia reciben una bonificación. (Máx.: 36)\n\n[color=#93c445]124. Puntería (pasiva): [/color]+20% de daño a distancia\n\n[color=#93c445]125. Reparación arcana: [/color]Restaura el equipo de un objetivo aliado\n\n[color=#93c445]126. Invocar venomorfo: [/color]Invoca a un venomorfo, una criatura de ataque a distancia.\n\n[color=#93c445]127. Aura oscura (pasiva): [/color]Cada dos turnos, al inicio del turno, los objetivos a 1 casilla de ti pierden 35 puntos de vida. (Este efecto no puede reducir la vida por debajo de 1)\n\n[color=#93c445]128. Fortaleza viviente (pasiva): [/color]Bonificación a Defensa cuerpo a cuerpo y a distancia por cada una de estas ventajas: #Resiliente, #Anticipación, #Mentalidad fuerte, #Cabeza dura, #Experto en escudos, #Desvalido, #Indomable\n\n[color=#93c445]129. Hostigamiento (pasiva): [/color]Si tras atacar no estás trabado en cuerpo a cuerpo (zona de control), puedes moverte 1 casilla sin coste de PA.\n\n[color=#93c445]130. Reconstrucción (pasiva): [/color]Restaura tus puntos de vida y la durabilidad del casco y la armadura al 50% de su máximo.\n\n[color=#93c445]131. Lluvia de púas: [/color]Ataca 4 casillas en forma de cono. (Habilidad cuerpo a cuerpo, Requisitos: lanza, arma de asta)\n\n[color=#93c445]132. Cicatriz de batalla: [/color]El objetivo designado obtiene +8% de daño por cada lesión temporal y +25% de daño por cada lesión permanente hasta el final del combate. Esta habilidad también puede usarse sobre uno mismo.\n\n[color=#93c445]133. Rodelero (pasiva): [/color]Con un escudo equipado, otorga +10% de daño. Además, activa la ventaja Duelista (si se ha aprendido).\n\n[color=#93c445]134. Montar un corcel fantasma: [/color]Invoca y monta un corcel fantasma.\n\n[color=#93c445]135. Vitalidad adaptativa (pasiva): [/color]Obtiene bonificaciones a vida y Fatiga máxima en función de la Defensa a distancia.\n\n[color=#93c445]136. Maratonista (pasiva): [/color]Obtiene bonificaciones a vida y Fatiga máxima en función de la Iniciativa.\n\n[color=#93c445]137. Red en cadena (pasiva): [/color]Lanza una red que se encadena entre enemigos cercanos y atrapa hasta a tres objetivos. (Requisitos: Red arrojadiza)"
    }
    // context: gt.Const.Strings.FT.SkillList
    {
        en = "[color=#93c445]1. Accidental Attack : [/color]Attack the target with melee weapon. Hit chance is reversed so the attack must miss to deal damage. (Melee Skill, Requirements: Melee Weapon)\n\n[color=#93c445]2. Acid Grenade : [/color]Throws an acid grenade at the target area, corroding armor and helmet. (Requirements: Crown)\n\n[color=#93c445]3. Backstab : [/color]Move behind the target to attack their head. Daze the target, even if it misses. (Melee Skill, Requirements: Dagger)\n\n[color=#93c445]4. Bear Trap : [/color]Place a bear trap on an empty tile.\n\n[color=#93c445]5. Berserker Charge : [/color]Charges to the target tile, attacking enemies around the landing tile. Damaged enemies are staggered. (Melee Skill)\n\n[color=#93c445]6. Black Magic Grenade : [/color]Throws a magic grenade that has a random negative effect on the target area. (Requirements: Crown)\n\n[color=#93c445]7. Blessing : [/color]Gives various beneficial effects to the target.\n\n[color=#93c445]8. Bloodletting Therapy : [/color]Heals an ally using bloodletting therapy. This skill can also be used on oneself.\n\n[color=#93c445]9. Blood Lust : [/color]Increases combat power with blood lust. This skill can also be used on oneself. When casting a skill, the caster loses HP.\n\n[color=#93c445]10. Bribe : [/color]Bribe the target enemy. The target who received the bribe has a chance to give up the battle. (Requirements: Crown)\n\n[color=#93c445]11. Cannon Barrage : [/color]After 3 turns, bombard the selected area. (Requirements: Crown)\n\n[color=#93c445]12. Brute Toss : [/color]Throws the target to the designated tile, dealing damage. (Takedown Skill)\n\n[color=#93c445]13. Battle Command : [/color]Command all allies to use Shield Wall, Spear Wall, and Riposte\n\n[color=#93c445]14. Concentration : [/color]Use all AP this turn. Gain beneficial buffs until the next turn.\n\n[color=#93c445]15. Perfect Aimed Throw : [/color]Deals powerful damage to an enemy located 3 tiles away. (Ranged Skill, Requirements: Javelin / Throwing Axe / Throwing Spear / Staff Sling / Spiked Bolas)\n\n[color=#93c445]16. Battle Cure : [/color]Removes various negative effects. (Requirements: Crown)\n\n[color=#93c445]17. Demonize : [/color]Gains great power through evil sorcery. But it could come with a terrible cost.\n\n[color=#93c445]18. Devastating Blow : [/color]Use a powerful strike with a melee weapon. It puts a lot of strain on the weapon. (Requirements: Melee Weapon)\n\n[color=#93c445]19. Drain Blood : [/color]Cast on a bleeding target to deal damage and restore the caster's fatigue. This effect is enhanced by stacks of bleeding on the target.\n\n[color=#93c445]20. Earthquake : [/color]Shakes the ground with magic, inflicting negative effects on targets in the area. Has no effect on caster himself.\n\n[color=#93c445]21. Electric Shock : [/color]Deal electrical damage to the target and stun.\n\n[color=#93c445]22. Feast : [/color]Feast on a corpse to regain health and reduce fatigue.\n\n[color=#93c445]23. Fire Ball : [/color]Casts a powerful fireball spell that explodes at the target location. Can hit many targets. (Ranged Skill)\n\n[color=#93c445]24. Hellfire Grenade : [/color]Throws a grenade that emits malicious magical flames, burning 7 tiles. (Requirements: Crown)\n\n[color=#93c445]25. Flame Wave : [/color]Burns and dazes multiple targets in a straight line. (Requirements: Crown)\n\n[color=#93c445]26. Fling Back : [/color]Throws the target behind the caster, dealing damage. (Melee, Takedown Skill)\n\n[color=#93c445]27. Force of Nature : [/color]Roots and damages the target with poisonous vines.\n\n[color=#93c445]28. Wicked Frenzy : [/color]Steals the power of your allies to strengthen yourself. This effect lasts until the end of the battle.\n\n[color=#93c445]29. Frost Blast : [/color]Casts a powerful cold spell. The area affected by the skill turns into a snow tile, and units located at that point become cold. (Ranged Skill)\n\n[color=#93c445]30. Gale Force : [/color]A strong wind knocks the target back and deals damage. (Ranged Skill)\n\n[color=#93c445]31. Great Awakening : [/color]Use all AP this turn to activate Great Awakening next turn.\n\n[color=#93c445]32. Headbutt : [/color]Deals damage to a single target. Always hit the head. (Melee Skill)\n\n[color=#93c445]33. Magical Healing : [/color]Restores a friendly target's health, armor and helmet.\n\n[color=#93c445]34. Camouflage : [/color]Creates a bush and hides at the current position. While hidden, deals 15% more damage and takes 15% less damage.\n\n[color=#93c445]35. Holy spear : [/color]Throws a holy spear filled with divine magic power at the enemy. Damage is increased if there are many friendly characters with this skill near the caster. (Ranged Skill) (This skill can be learned by multiple mercenaries.)\n\n[color=#93c445]36. Judo throw : [/color]Throws the target behind the caster, dealing damage. (Melee, Takedown Skill)\n\n[color=#93c445]37. Kick : [/color]Attacks the enemy with a kick. Duelist perks apply. Can hit the head. (Melee Skill)\n\n[color=#93c445]38. Line Breaker : [/color]Knock the target 1 tile back, dealing damage. The caster moves to the location where the target was originally. (Melee, Takedown Skill)\n\n[color=#93c445]39. Magical Lute Song : [/color]Sing a magical lute song to relieve the fatigue of allies. (Requirements: Lute)\n\n[color=#93c445]40. Thunderstorm : [/color]Inflicts ranged damage to enemies within 2 tiles around you. (Ranged Skill)\n\n[color=#93c445]41. Forced March : [/color]When not in melee combat, move 1 tile without using AP.\n\n[color=#93c445]42. Mark : [/color]Exposes the target's weaknesses and reduces melee and ranged defense.\n\n[color=#93c445]43. Miracle : [/color]Heal and lower fatigue nearby allies. No effect on self.\n\n[color=#93c445]44. Stealing : [/color]Steals random crowns and dazes the target.\n\n[color=#93c445]45. Multi Shot : [/color]Shoots arrows at up to 3 targets. (Ranged Skill, Requirements: Bow or Crossbow)\n\n[color=#93c445]46. Penetrating Shot : [/color]Penetrates the target with a powerful shot. Attacks up to 2 additional targets in a line behind the target. (Ranged Skill, Requirements: Bow or Crossbow)\n\n[color=#93c445]47. Surrounding Strike : [/color]Deals a powerful attack when at least 3 your allies are within 1 tile of the target. (Melee Skill, Requirements: Melee Weapon)\n\n[color=#93c445]48. Telekinetic Explosion : [/color]Inflicts 25 fatigue to targets in the target area and pushes them out of the center.\n\n[color=#93c445]49. Abyssal Grab : [/color]Pulls a distant enemy target towards you and binds it with tentacles.\n\n[color=#93c445]50. Purifying Flame : [/color]Cast a spell that exterminate undead in a wide area in front. Only affects enemy undead targets.\n\n[color=#93c445]51. Extreme Weather : [/color]Causes abnormal weather, reduces the melee skills, ranged skills, melee defense, and ranged defense of all enemies on the battlefield (Requirements: Crown)\n\n[color=#93c445]52. Courage Boost : [/color]Increases the target's morale to the maximum and decreases fatigue by 30. Can be used on allies.\n\n[color=#93c445]53. Boulder Throw : [/color]Throws a huge boulder at an enemy, dealing damage. Ranged damage type. Duelist perks apply. Can hit the head. (Ranged Skill)\n\n[color=#93c445]54. Throw Dirt : [/color]Throws dirt at the target, reducing attack power and initiative.\n\n[color=#93c445]55. Banshee Scream : [/color]Inflicts Expose Weakness on targets in a wide area in front.\n\n[color=#93c445]56. Shield Guard : [/color]Reduces damage received by the target by 99% this turn. The caster loses 25% of current shield durability. This skill can also be used on oneself.\n\n[color=#93c445]57. Shadow Walk : [/color]Ignore zone of control and teleports to the target tile.\n\n[color=#93c445]58. Shield Bash : [/color]Attack the target with a shield. Always 65% chance to hit.\n\n[color=#93c445]59. Shockwave : [/color]Create a shockwave with weapon to attack targets in a straight line. Can hit up to 5 targets in a straight line. (Melee Skillm, Requirements:Melee Weapon)\n\n[color=#93c445]60. Cursed Words : [/color]Reduces morale and dazes the target.\n\n[color=#93c445]61. Serpent Bind : [/color]Binds the caster and target to two giant serpents. If either the caster or the target becomes unbound, so will the other.\n\n[color=#93c445]62. Double Edge : [/color]Attack the target (25% chance), or attack self (25% chance), or both (50% chance). (Requirements: Melee Weapon)\n\n[color=#93c445]63. Storm Fury : [/color]Only attacks enemies within 1 tile. This skill always deals max damage. (Melee Skill, Requirements: Melee Weapon)\n\n[color=#93c445]64. Fury Strike : [/color]Uses 100 fury points to strike the target 3 times. (Melee Skill, Requirements: Unarmed / Cestus)\n\n[color=#93c445]65. Summon Fiend : [/color]Summons a powerful monster for a limited time.\n\n[color=#93c445]66-1. Raise Dead : [/color]Resurrects a corpse as a skeleton minion.\n[color=#93c445]66-2 Unholy Bless : [/color]Make one of your skeleton minion permanently stronger with unholy magic.\n\n[color=#93c445]67. Summon Spirit Wolf : [/color]Summon Spirit Wolf and send him charging into the enemy.\n\n[color=#93c445]68. Forced Swap : [/color]Switch positions with the enemy.\n\n[color=#93c445]69. Grappling : [/color]Inflict fatigue and disarm the target. (Takedown Skill)\n\n[color=#93c445]70. Tai Chi Weapon Form : [/color]Gain Riposte and Spearwall effects. Affected by Sword and Spear mastery. (Requirements: Melee Weapon)\n\n[color=#93c445]71. Silent Takedown : [/color]Put the enemy to sleep, inflict fatigue, and ensnare the target with a net to prevent movement. (Takedown Skill)\n\n[color=#93c445]72. Unleash the Rage : [/color]Releases inner rage, greatly increasing combat abilities.\n\n[color=#93c445]73. Unspeakable Ritual : [/color]Deals armor-ignoring damage equal to 50% of the target\\'s currently accumulated fatigue.\n\n[color=#93c445]74. Warcry : [/color]Let out a terrifying roar that negatively affects nearby enemies.\n\n[color=#93c445]75. Flood Bomb : [/color]Fills the 7 tiles containing the spot with a large amount of water, dealing damage and turning the terrain into a swamp. (Requirements: Crown)\n\n[color=#93c445]76. Whirlwind Attack : [/color]Only attacks enemies within 2 tile. (Melee Skill, Requirements: One-Handed Melee Weapon)\n\n[color=#93c445]77-1. Riding a Giant Wolf : [/color]Summon and ride a giant wolf.\n[color=#93c445]77-2. Bite : [/color]Bites the enemy\n\n[color=#93c445]78. Point Blank Shot : [/color]Attacks enemies with extremely powerful close-range fire. The powerful recoil can knock back targets and yourself.(Ranged Skill, Requirements: Handgonne / Hextech Rifle)\n\n[color=#93c445]79. Agile Killer (passive) : [/color]If you are faster than the target when attacking, you gain +9 melee and ranged skills. If you are faster than the attacker when attacked, you gain +9 melee and ranged defense.\n\n[color=#93c445]80. Transcendence (passive) : [/color]+2 All Stats. (This skill can be learned by multiple mercenaries.) (This skill can be learned multiple times.)\n\n[color=#93c445]81. Banner Lord (passive) : [/color]When you use the Battle Standard (banner item), you gain +20 Damage, +7 Melee Skill, +7 Melee Defense, +7 Ranged Defense\n\n[color=#93c445]82. Battle Trance (passive) : [/color]You become stronger after using a lot of fatigue.\n\n[color=#93c445]83. Vengeance (passive) : [/color]Once per turn, when this character successfully attacks or dodges, deals 5 damage. (This damage cannot kill the target)\n\n[color=#93c445]84. Mana Mastery (passive) : [/color]Gain bonus damage based on current Bravery.\n\n[color=#93c445]85. Challenger (passive) : [/color]+50% Damage when surrounded by 3 or more enemies.\n\n[color=#93c445]86. Adaptive Counter (passive) : [/color]Gain bonuses to Melee Skill and Ranged Skill based on Ranged Defense.\n\n[color=#93c445]87. Desolator (passive) : [/color]Increase AOE Damage with each following perk : #Crippling Strikes, #Executioner, #Fearsome\n\n[color=#93c445]88. Drunken Master (passive) : [/color]Increased combat skills when drunk.\n\n[color=#93c445]89. Goblin Weaponology (passive) : [/color]When using the Goblin named weapon: 50% chance to gain +100% Armor Penetration and +5 Melee Defense at the start of the turn (lasts 1 turn)\n\n[color=#93c445]90. Harden Skin (passive) : [/color]Beneficial effects can be achieved by not wearing armor, helmet.\n\n[color=#93c445]91. Head Collector (passive) : [/color]+15% Chance to hit head. On hitting the head, restores 10 Fatigue.\n\n[color=#93c445]92. Poor Man's Weapon (passive) : [/color]Gain beneficial effects when using a weak weapon.\n\n[color=#93c445]93. Kensei (passive) : [/color]Enhances the basic attack skill when using a sword.\n\n[color=#93c445]94. Last Stand (passive) : [/color]+100% damage increase when current morale status is Wavering or Breaking\n\n[color=#93c445]95. Lifestealer (passive) : [/color]When attacking, 30% damage lifesteal on hit\n\n[color=#93c445]96. Masochism (passive) : [/color]This character enjoys its own pain and becomes stronger as they take more damage.\n\n[color=#93c445]97. Oddball (passive) : [/color]+10% Damage per specific perk: #Resilient, #Steel brow, #Backstabber, #Anticipation, #Relentless, #Taunt, #Reach advantage, #Overwhelm, #Lone Wolf, #Head hunter\n\n[color=#93c445]98. Orc Weaponology (passive) : [/color]When using an Orc weapon or shield: +7 Fatigue Recovery per turn\n\n[color=#93c445]99. Outsider (passive) : [/color]With no ally within 2 tiles of distance, gain a +9 bonus to Melee Skill, Ranged Skill, Melee Defense, Ranged Defense, and Resolve.\n\n[color=#93c445]100. Warm-up (passive) : [/color]+5 All Stats. But unable to act for 1 turns at the start of battle.\n\n[color=#93c445]101. Prudence (passive) : [/color]+12 Melee Defense, When Fleeing state: 50% chance become Breaking state at start of turn, Additional Action Point per tile moved\n\n[color=#93c445]102. Rapid Reflexes (passive) : [/color]+20 initiative. -20% reduced damage taken.\n\n[color=#93c445]103. Self Care (passive) : [/color]Fully restores own hitpoints and gear durability after combat.\n\n[color=#93c445]104. Sharpshooter (passive) : [/color]Grants bonus damage per tile of distance to the target when using a Bow or Crossbow skill.\n\n[color=#93c445]105. Skull Surgery (passive) : [/color]On hitting the head, 10 Piercing Damage and Exposed Weakness (-10 Defense for 2 turns). Triggers only once per turn.\n\n[color=#93c445]106. Steel Thorn (passive) : [/color]+15 Melee Skill and Melee Defense when the you have the Spear Wall or Riposte buff\n\n[color=#93c445]107. Veteran (passive) : [/color]Melee and Ranged skills increase proportionally to the number of working days.\n\n[color=#93c445]108. Propaganda : [/color]Target an enemy or ally to gain distinct reputaion and renown effects (Active). Also, +50% Experience Gain (Passive).\n\n[color=#93c445]109. Honest Attacker (passive) : [/color]Damage increased by +30%. Head attack probability is reduced to 0%.\n\n[color=#93c445]110. Shield of Faith (passive) : [/color]When equipped with a Shield : +25 Max Fatigue +10 Bravery (This effect is doubled when it is a named or legendary shield)\n\n[color=#93c445]111. Dragon Tooth Kick : [/color]Jumps towards a target 2 tiles away and strikes with a powerful flying kick. When hit, the target is knocked back.\n\n[color=#93c445]112. Wrath of Davkul : [/color]Deals damage to all enemies. (Requirements: Crown)\n\n[color=#93c445]113. Armageddon : [/color]Damages all, including self. (Requirements: Crown)\n\n[color=#93c445]114. Swarm of Insects : [/color]Summons a swarm of insects to weaken the target.\n\n[color=#93c445]115. Uproot : [/color]Massive roots emerge from the ground, damaging two targets in a straight line and inflicting the Staggered status.\n\n[color=#93c445]116. Battle Domination : [/color]Enemies with specific states on the battlefield have their damage dealt reduced and damage received increased.\n\n[color=#93c445]117. Tactical Bluff (passive) : [/color]Takes reduced damage and gains bonus resolve for the first few turns.\n\n[color=#93c445]118. Poking : [/color]A quick attack, with a random hit chance penalty applied in each battle. (Melee skill, Requirements: One-Handed Dagger / One-Handed Sword / One-Handed Spear)\n\n[color=#93c445]119. Spirit Swipe : [/color]Inflicts bleeding on enemies in the selected area, ignoring bleed immunity.\n\n[color=#93c445]120. Combat Rhythm (passive) : [/color]Gain bonus damage every multiple of 3 turns.\n\n[color=#93c445]121. Deadly Gambler (passive) : [/color]+25% Damage. -10 Melee and Ranged Skill.\n\n[color=#93c445]122. Frontliner (passive) : [/color]+15% Damage when engaged in melee (in ZOC)\n\n[color=#93c445]123. Battle Sage (passive) : [/color]When Resolve is 50 or higher, Melee and Ranged Skills gain a bonus. (Max : 36)\n\n[color=#93c445]124. Marksmanship (passive) : [/color]+20% Ranged Damage\n\n[color=#93c445]125. Arcane Mend : [/color]Restores a friendly target's equipment\n\n[color=#93c445]126. Summon Venomorph : [/color]Summon the ranged creature, Venomorph.\n\n[color=#93c445]127. Dark Aura (passive) : [/color]At the start of every 2rd turn, targets within 1 tile of you lose 30 HP. (This effect cannot reduce HP below 1)\n\n[color=#93c445]128. Living Fortress (passive) : [/color]Bonus Melee and Ranged Defense per specific perk: #Resilient, #Anticipation, #Fortified mind, #Steel brow, #Shield expert, #Underdog, #Indomitable\n\n[color=#93c445]129. Kiting (passive) : [/color]If you are not engaged in melee (ZOC) after attacking, you can move 1 tile at no AP cost.\n\n[color=#93c445]130. Rebuild (passive) : [/color]Becoming highly vulnerable and unable to act for 2 turns. After this, restores hitpoints, helmet and armor durability to 50% of their maximum.\n\n[color=#93c445]131. Spike Shower : [/color]Attacks 4 tiles in a cone shape. (Melee Skill, Requirements: Spear, Polearm)\n\n[color=#93c445]132. Battle Scar : [/color]The designated target gains a bonus of +8% Damage per Temporary Injury and +25% Damage per Permanent Injury until the end of this combat. This skill can also be used on oneself.\n\n[color=#93c445]133. Rodelero (passive) : [/color]While a shield is equipped, grants +10% Damage. Also enables the Duelist perk (if learned).\n\n[color=#93c445]134. Riding a Phantom Steed : [/color]Summon and ride a phantom steed.\n\n[color=#93c445]135. Adaptive Vitality (passive) : [/color]Gain bonuses to Health and Max Fatigue based on Ranged Defense.\n\n[color=#93c445]136. Marathoner (passive) : [/color]Gain bonuses to Health and Max Fatigue based on Initiative."
        es = "[color=#93c445]1. Ataque accidental: [/color]Ataca al objetivo con un arma cuerpo a cuerpo. La probabilidad de acertar se invierte, así que el ataque tiene que fallar para hacer daño. (Habilidad cuerpo a cuerpo, Requisitos: arma cuerpo a cuerpo)\n\n[color=#93c445]2. Granada de ácido: [/color]Lanza a la zona objetivo una granada de ácido que corroe la armadura y el casco. (Requisitos: coronas)\n\n[color=#93c445]3. Puñalada por la espalda: [/color]Se coloca detrás del objetivo para atacarle a la cabeza. Atonta al objetivo aunque falle. (Habilidad cuerpo a cuerpo, Requisitos: daga)\n\n[color=#93c445]4. Cepo para osos: [/color]Coloca un cepo para osos en una casilla vacía.\n\n[color=#93c445]5. Carga berserker: [/color]Carga hasta la casilla objetivo y ataca a los enemigos alrededor de la casilla de llegada. Los enemigos dañados quedan tambaleantes. (Habilidad cuerpo a cuerpo)\n\n[color=#93c445]6. Granada de magia negra: [/color]Lanza una granada mágica con un efecto negativo aleatorio sobre la zona objetivo. (Requisitos: coronas)\n\n[color=#93c445]7. Bendición: [/color]Otorga varios efectos beneficiosos al objetivo.\n\n[color=#93c445]8. Terapia de sangría: [/color]Cura a un aliado mediante una sangría. Esta habilidad también puede usarse sobre uno mismo.\n\n[color=#93c445]9. Sed de sangre: [/color]Aumenta el poder de combate con sed de sangre. Esta habilidad también puede usarse sobre uno mismo. Al lanzarla, el lanzador pierde puntos de vida.\n\n[color=#93c445]10. Soborno: [/color]Soborna al enemigo objetivo. El objetivo sobornado tiene una probabilidad de abandonar la batalla. (Requisitos: coronas)\n\n[color=#93c445]11. Andanada de cañón: [/color]Tras 3 turnos, bombardea la zona seleccionada. (Requisitos: coronas)\n\n[color=#93c445]12. Lanzamiento brutal: [/color]Lanza al objetivo a la casilla designada, causándole daño. (Habilidad de derribo)\n\n[color=#93c445]13. Orden de batalla: [/color]Ordena a todos los aliados usar Muro de escudos, Muro de lanzas y Contraataque\n\n[color=#93c445]14. Concentración: [/color]Gasta todos los PA de este turno. Obtiene mejoras beneficiosas hasta el turno siguiente.\n\n[color=#93c445]15. Lanzamiento certero: [/color]Causa un daño enorme a un enemigo situado a 3 casillas. (Habilidad a distancia, Requisitos: Jabalina / Hacha arrojadiza / Lanza arrojadiza / Fustíbalo / Bolas con pinchos)\n\n[color=#93c445]16. Cura de batalla: [/color]Elimina varios efectos negativos. (Requisitos: coronas)\n\n[color=#93c445]17. Demonizar: [/color]Obtiene un gran poder mediante hechicería maligna. Pero puede tener un precio terrible.\n\n[color=#93c445]18. Golpe devastador: [/color]Asesta un golpe poderoso con un arma cuerpo a cuerpo. Castiga mucho el arma. (Requisitos: arma cuerpo a cuerpo)\n\n[color=#93c445]19. Drenar sangre: [/color]Se lanza sobre un objetivo que sangra para causarle daño y recuperar fatiga del lanzador. El efecto se potencia con cada acumulación de sangrado del objetivo.\n\n[color=#93c445]20. Terremoto: [/color]Sacude el suelo con magia e inflige efectos negativos a los objetivos de la zona. No afecta al propio lanzador.\n\n[color=#93c445]21. Descarga eléctrica: [/color]Causa daño eléctrico al objetivo y lo aturde.\n\n[color=#93c445]22. Festín: [/color]Se da un festín con un cadáver para recuperar vida y reducir la fatiga.\n\n[color=#93c445]23. Bola de fuego: [/color]Lanza un poderoso hechizo de bola de fuego que explota en la posición objetivo. Puede alcanzar a muchos objetivos. (Habilidad a distancia)\n\n[color=#93c445]24. Granada de fuego infernal: [/color]Lanza una granada que desprende llamas mágicas malignas y quema 7 casillas. (Requisitos: coronas)\n\n[color=#93c445]25. Ola de llamas: [/color]Quema y atonta a varios objetivos en línea recta. (Requisitos: coronas)\n\n[color=#93c445]26. Arrojar hacia atrás: [/color]Lanza al objetivo detrás del lanzador, causándole daño. (Cuerpo a cuerpo, Habilidad de derribo)\n\n[color=#93c445]27. Fuerza de la naturaleza: [/color]Enraíza y daña al objetivo con enredaderas venenosas.\n\n[color=#93c445]28. Frenesí perverso: [/color]Roba el poder de tus aliados para fortalecerte. El efecto dura hasta el final de la batalla.\n\n[color=#93c445]29. Ráfaga de escarcha: [/color]Lanza un poderoso hechizo de frío. La zona afectada se convierte en casilla de nieve y las unidades que estén en ella quedan enfriadas. (Habilidad a distancia)\n\n[color=#93c445]30. Vendaval: [/color]Un viento fuerte empuja hacia atrás al objetivo y le causa daño. (Habilidad a distancia)\n\n[color=#93c445]31. Gran despertar: [/color]Gasta todos los PA de este turno para activar Gran despertar el turno siguiente.\n\n[color=#93c445]32. Cabezazo: [/color]Causa daño a un solo objetivo. Siempre acierta en la cabeza. (Habilidad cuerpo a cuerpo)\n\n[color=#93c445]33. Curación mágica: [/color]Restaura la vida, la armadura y el casco de un objetivo aliado.\n\n[color=#93c445]34. Camuflaje: [/color]Crea un arbusto y se esconde en la posición actual. Mientras está oculto, causa un 15% más de daño y recibe un 15% menos.\n\n[color=#93c445]35. Lanza sagrada: [/color]Arroja al enemigo una lanza sagrada cargada de poder mágico divino. El daño aumenta si hay muchos personajes aliados con esta habilidad cerca del lanzador. (Habilidad a distancia) (Esta habilidad puede aprenderla más de un mercenario.)\n\n[color=#93c445]36. Lanzamiento de judo: [/color]Lanza al objetivo detrás del lanzador, causándole daño. (Cuerpo a cuerpo, Habilidad de derribo)\n\n[color=#93c445]37. Patada: [/color]Ataca al enemigo con una patada. Se aplica la ventaja Duelista. Puede acertar en la cabeza. (Habilidad cuerpo a cuerpo)\n\n[color=#93c445]38. Rompelíneas: [/color]Empuja al objetivo 1 casilla hacia atrás, causándole daño. El lanzador se mueve a la posición original del objetivo. (Cuerpo a cuerpo, Habilidad de derribo)\n\n[color=#93c445]39. Canción mágica de laúd: [/color]Entona una canción mágica con el laúd para aliviar la fatiga de los aliados. (Requisitos: laúd)\n\n[color=#93c445]40. Tormenta eléctrica: [/color]Inflige daño a distancia a los enemigos situados a 2 casillas o menos de ti. (Habilidad a distancia)\n\n[color=#93c445]41. Marcha forzada: [/color]Cuando no está trabado en cuerpo a cuerpo, se mueve 1 casilla sin gastar PA.\n\n[color=#93c445]42. Marcar: [/color]Expone las debilidades del objetivo y reduce su defensa cuerpo a cuerpo y a distancia.\n\n[color=#93c445]43. Milagro: [/color]Cura y reduce la fatiga de los aliados cercanos. No afecta a uno mismo.\n\n[color=#93c445]44. Robo: [/color]Roba una cantidad aleatoria de coronas y atonta al objetivo.\n\n[color=#93c445]45. Disparo múltiple: [/color]Dispara flechas a hasta 3 objetivos. (Habilidad a distancia, Requisitos: arco o ballesta)\n\n[color=#93c445]46. Disparo penetrante: [/color]Atraviesa al objetivo con un disparo poderoso. Ataca hasta a 2 objetivos más en línea detrás del objetivo. (Habilidad a distancia, Requisitos: arco o ballesta)\n\n[color=#93c445]47. Golpe de cerco: [/color]Asesta un ataque poderoso cuando al menos 3 de tus aliados están a 1 casilla del objetivo. (Habilidad cuerpo a cuerpo, Requisitos: arma cuerpo a cuerpo)\n\n[color=#93c445]48. Explosión telequinética: [/color]Inflige 25 de fatiga a los objetivos de la zona y los empuja fuera del centro.\n\n[color=#93c445]49. Agarre abisal: [/color]Atrae hacia ti a un enemigo lejano y lo inmoviliza con tentáculos.\n\n[color=#93c445]50. Llama purificadora: [/color]Lanza un hechizo que extermina a los no muertos en una zona amplia al frente. Solo afecta a objetivos no muertos enemigos.\n\n[color=#93c445]51. Clima extremo: [/color]Provoca un clima anómalo que reduce la habilidad cuerpo a cuerpo, la habilidad a distancia, la defensa cuerpo a cuerpo y la defensa a distancia de todos los enemigos del campo de batalla (Requisitos: coronas)\n\n[color=#93c445]52. Inyección de coraje: [/color]Sube la moral del objetivo al máximo y reduce su fatiga en 30. Puede usarse sobre aliados.\n\n[color=#93c445]53. Lanzamiento de roca: [/color]Lanza una roca enorme a un enemigo, causándole daño. Daño de tipo a distancia. Se aplica la ventaja Duelista. Puede acertar en la cabeza. (Habilidad a distancia)\n\n[color=#93c445]54. Lanzar tierra: [/color]Lanza tierra al objetivo, reduciendo su poder de ataque y su iniciativa.\n\n[color=#93c445]55. Grito de banshee: [/color]Inflige Debilidad expuesta a los objetivos de una zona amplia al frente.\n\n[color=#93c445]56. Guardia de escudo: [/color]Reduce un 99% el daño que recibe el objetivo este turno. El lanzador pierde el 25% de la durabilidad actual de su escudo. Esta habilidad también puede usarse sobre uno mismo.\n\n[color=#93c445]57. Paso de las sombras: [/color]Ignora la zona de control y se teletransporta a la casilla objetivo.\n\n[color=#93c445]58. Golpe de escudo: [/color]Ataca al objetivo con el escudo. Siempre tiene un 65% de probabilidad de acertar.\n\n[color=#93c445]59. Onda de choque: [/color]Crea con el arma una onda de choque que ataca a los objetivos en línea recta. Puede alcanzar hasta a 5 objetivos en línea recta. (Habilidad cuerpo a cuerpo, Requisitos: arma cuerpo a cuerpo)\n\n[color=#93c445]60. Palabras malditas: [/color]Reduce la moral del objetivo y lo atonta.\n\n[color=#93c445]61. Atadura de serpientes: [/color]Ata al lanzador y al objetivo a dos serpientes gigantes. Si uno de los dos se libera, el otro también.\n\n[color=#93c445]62. Doble filo: [/color]Ataca al objetivo (25% de probabilidad), se ataca a sí mismo (25% de probabilidad) o ambas cosas (50% de probabilidad). (Requisitos: arma cuerpo a cuerpo)\n\n[color=#93c445]63. Furia de la tormenta: [/color]Solo ataca a enemigos a 1 casilla. Esta habilidad siempre causa el daño máximo. (Habilidad cuerpo a cuerpo, Requisitos: arma cuerpo a cuerpo)\n\n[color=#93c445]64. Golpe de furia: [/color]Gasta 100 puntos de furia para golpear al objetivo 3 veces. (Habilidad cuerpo a cuerpo, Requisitos: Sin armas / Cesto)\n\n[color=#93c445]65. Invocar engendro: [/color]Invoca a un monstruo poderoso durante un tiempo limitado.\n\n[color=#93c445]66-1. Alzar a los muertos: [/color]Resucita un cadáver como esbirro esquelético.\n[color=#93c445]66-2 Bendición impía: [/color]Fortalece de forma permanente a uno de tus esbirros esqueléticos con magia impía.\n\n[color=#93c445]67. Invocar lobo espiritual: [/color]Invoca a un lobo espiritual y lo lanza a la carga contra el enemigo.\n\n[color=#93c445]68. Intercambio forzado: [/color]Intercambia posiciones con el enemigo.\n\n[color=#93c445]69. Forcejeo: [/color]Inflige fatiga al objetivo y lo desarma. (Habilidad de derribo)\n\n[color=#93c445]70. Forma de arma de taichí: [/color]Obtiene los efectos de Contraataque y Muro de lanzas. Se beneficia del dominio de la espada y de la lanza. (Requisitos: arma cuerpo a cuerpo)\n\n[color=#93c445]71. Derribo silencioso: [/color]Duerme al enemigo, le inflige fatiga y lo atrapa con una red para impedir que se mueva. (Habilidad de derribo)\n\n[color=#93c445]72. Desatar la furia: [/color]Libera la furia interior, aumentando mucho las capacidades de combate.\n\n[color=#93c445]73. Ritual innombrable: [/color]Causa un daño que ignora la armadura igual al 50% de la fatiga que el objetivo tiene acumulada en ese momento.\n\n[color=#93c445]74. Grito de guerra: [/color]Suelta un rugido aterrador que afecta negativamente a los enemigos cercanos.\n\n[color=#93c445]75. Bomba de inundación: [/color]Llena de agua el punto y las casillas que lo rodean (7 en total), causando daño y convirtiendo el terreno en pantano. (Requisitos: coronas)\n\n[color=#93c445]76. Ataque torbellino: [/color]Solo ataca a enemigos a 2 casillas o menos. (Habilidad cuerpo a cuerpo, Requisitos: arma cuerpo a cuerpo de una mano)\n\n[color=#93c445]77-1. Montar un lobo gigante: [/color]Invoca y monta un lobo gigante.\n[color=#93c445]77-2. Mordisco: [/color]Muerde al enemigo\n\n[color=#93c445]78. Disparo a quemarropa: [/color]Ataca al enemigo con un disparo a corta distancia extremadamente poderoso. El fuerte retroceso puede empujar hacia atrás tanto al objetivo como a ti. (Habilidad a distancia, Requisitos: Cañón de mano / Rifle hextech)\n\n[color=#93c445]79. Asesino ágil (pasiva): [/color]Si eres más rápido que el objetivo al atacar, obtienes +9 a Habilidad cuerpo a cuerpo y a distancia. Si eres más rápido que el atacante al ser atacado, obtienes +9 a Defensa cuerpo a cuerpo y a distancia.\n\n[color=#93c445]80. Trascendencia (pasiva): [/color]+2 a todos los atributos. (Esta habilidad puede aprenderla más de un mercenario.) (Esta habilidad puede aprenderse varias veces.)\n\n[color=#93c445]81. Señor del estandarte (pasiva): [/color]Al usar el Estandarte de batalla (objeto de estandarte), obtienes +20 de daño, +7 de Habilidad cuerpo a cuerpo, +7 de Defensa cuerpo a cuerpo y +7 de Defensa a distancia\n\n[color=#93c445]82. Trance de batalla (pasiva): [/color]Te vuelves más fuerte tras gastar mucha fatiga.\n\n[color=#93c445]83. Venganza (pasiva): [/color]Una vez por turno, cuando este personaje ataca con éxito o esquiva, causa 5 de daño. (Este daño no puede matar al objetivo)\n\n[color=#93c445]84. Maestría de maná (pasiva): [/color]Obtiene daño adicional en función de la Resolución actual.\n\n[color=#93c445]85. Retador (pasiva): [/color]+50% de daño cuando te rodean 3 o más enemigos.\n\n[color=#93c445]86. Contra adaptativa (pasiva): [/color]Obtiene bonificaciones a Habilidad cuerpo a cuerpo y Habilidad a distancia en función de la Defensa a distancia.\n\n[color=#93c445]87. Desolador (pasiva): [/color]Aumenta el daño en área con cada una de estas ventajas: #Golpes paralizantes, #Verdugo, #Temible\n\n[color=#93c445]88. Maestro borracho (pasiva): [/color]Mejores habilidades de combate cuando está borracho.\n\n[color=#93c445]89. Armamento goblin (pasiva): [/color]Al usar un arma goblin de renombre: 50% de probabilidad de obtener +100% de penetración de armadura y +5 de Defensa cuerpo a cuerpo al inicio del turno (dura 1 turno)\n\n[color=#93c445]90. Piel endurecida (pasiva): [/color]Se obtienen efectos beneficiosos por no llevar armadura ni casco.\n\n[color=#93c445]91. Coleccionista de cabezas (pasiva): [/color]+15% de probabilidad de acertar en la cabeza. Al acertar en la cabeza, recupera 10 de fatiga.\n\n[color=#93c445]92. Arma de pobre (pasiva): [/color]Obtiene efectos beneficiosos al usar un arma débil.\n\n[color=#93c445]93. Kensei (pasiva): [/color]Mejora la habilidad de ataque básico al usar una espada.\n\n[color=#93c445]94. Última resistencia (pasiva): [/color]+100% de daño cuando el estado de moral actual es «Vacilante» o «Viniéndose abajo»\n\n[color=#93c445]95. Robavidas (pasiva): [/color]Al atacar, roba vida equivalente al 30% del daño en cada acierto\n\n[color=#93c445]96. Masoquismo (pasiva): [/color]Este personaje disfruta con su propio dolor y se vuelve más fuerte cuanto más daño recibe.\n\n[color=#93c445]97. Bicho raro (pasiva): [/color]+10% de daño por cada una de estas ventajas: #Resiliente, #Cabeza dura, #Oportunista, #Anticipación, #Implacable, #Provocar, #Ventaja del alcance, #Abrumar, #Lobo solitario, #Cazador de cabezas\n\n[color=#93c445]98. Armamento orco (pasiva): [/color]Al usar un arma o escudo orco: +7 de recuperación de fatiga por turno\n\n[color=#93c445]99. Forastero (pasiva): [/color]Sin ningún aliado a 2 casillas o menos, obtiene +9 a Habilidad cuerpo a cuerpo, Habilidad a distancia, Defensa cuerpo a cuerpo, Defensa a distancia y Resolución.\n\n[color=#93c445]100. Calentamiento (pasiva): [/color]+5 a todos los atributos. Pero no puede actuar durante 1 turno al inicio de la batalla.\n\n[color=#93c445]101. Prudencia (pasiva): [/color]+12 de Defensa cuerpo a cuerpo. En estado Huyendo: 50% de probabilidad de pasar a «Viniéndose abajo» al inicio del turno, y un Punto de acción adicional por casilla recorrida\n\n[color=#93c445]102. Reflejos rápidos (pasiva): [/color]+20 de Iniciativa. -20% de daño recibido.\n\n[color=#93c445]103. Autocuidado (pasiva): [/color]Restaura por completo sus propios puntos de vida y la durabilidad de su equipo tras el combate.\n\n[color=#93c445]104. Tirador certero (pasiva): [/color]Otorga daño adicional por cada casilla de distancia al objetivo al usar una habilidad de arco o ballesta.\n\n[color=#93c445]105. Cirugía craneal (pasiva): [/color]Al acertar en la cabeza, 10 de daño perforante y Debilidad expuesta (-10 de Defensa durante 2 turnos). Solo se activa una vez por turno.\n\n[color=#93c445]106. Espina de acero (pasiva): [/color]+15 de Habilidad cuerpo a cuerpo y Defensa cuerpo a cuerpo mientras tengas el efecto de Muro de lanzas o Contraataque\n\n[color=#93c445]107. Veterano (pasiva): [/color]La Habilidad cuerpo a cuerpo y a distancia aumentan en proporción a los días de servicio.\n\n[color=#93c445]108. Propaganda: [/color]Elige a un enemigo o aliado para obtener distintos efectos de reputación y renombre (activa). Además, +50% de experiencia ganada (pasiva).\n\n[color=#93c445]109. Atacante honesto (pasiva): [/color]Daño aumentado un +30%. La probabilidad de golpear la cabeza se reduce al 0%.\n\n[color=#93c445]110. Escudo de fe (pasiva): [/color]Con un escudo equipado: +25 de Fatiga máxima y +10 de Resolución (El efecto se duplica si el escudo es de renombre o legendario)\n\n[color=#93c445]111. Patada diente de dragón: [/color]Salta hacia un objetivo a 2 casillas y golpea con una poderosa patada voladora. Si acierta, el objetivo sale despedido hacia atrás.\n\n[color=#93c445]112. Ira de Davkul: [/color]Causa daño a todos los enemigos. (Requisitos: coronas)\n\n[color=#93c445]113. Armagedón: [/color]Daña a todos, incluido uno mismo. (Requisitos: coronas)\n\n[color=#93c445]114. Enjambre de insectos: [/color]Invoca un enjambre de insectos para debilitar al objetivo.\n\n[color=#93c445]115. Desarraigar: [/color]Enormes raíces brotan del suelo, dañando a dos objetivos en línea recta y dejándolos tambaleantes.\n\n[color=#93c445]116. Dominio de la batalla: [/color]Los enemigos del campo de batalla con ciertos estados causan menos daño y reciben más.\n\n[color=#93c445]117. Farol táctico (pasiva): [/color]Recibe menos daño y obtiene Resolución adicional durante los primeros turnos.\n\n[color=#93c445]118. Pinchazo: [/color]Un ataque rápido con una penalización aleatoria a la probabilidad de acertar en cada batalla. (Habilidad cuerpo a cuerpo, Requisitos: daga de una mano / espada de una mano / lanza de una mano)\n\n[color=#93c445]119. Zarpazo espiritual: [/color]Inflige sangrado a los enemigos de la zona seleccionada, ignorando la inmunidad al sangrado.\n\n[color=#93c445]120. Ritmo de combate (pasiva): [/color]Obtiene daño adicional en cada turno múltiplo de 3.\n\n[color=#93c445]121. Jugador mortal (pasiva): [/color]+25% de daño. -10 de Habilidad cuerpo a cuerpo y a distancia.\n\n[color=#93c445]122. Primera línea (pasiva): [/color]+15% de daño cuando está trabado en cuerpo a cuerpo (en zona de control)\n\n[color=#93c445]123. Sabio de la batalla (pasiva): [/color]Con Resolución de 50 o más, la Habilidad cuerpo a cuerpo y a distancia reciben una bonificación. (Máx.: 36)\n\n[color=#93c445]124. Puntería (pasiva): [/color]+20% de daño a distancia\n\n[color=#93c445]125. Reparación arcana: [/color]Restaura el equipo de un objetivo aliado\n\n[color=#93c445]126. Invocar venomorfo: [/color]Invoca a un venomorfo, una criatura de ataque a distancia.\n\n[color=#93c445]127. Aura oscura (pasiva): [/color]Cada dos turnos, al inicio del turno, los objetivos a 1 casilla de ti pierden 30 puntos de vida. (Este efecto no puede reducir la vida por debajo de 1)\n\n[color=#93c445]128. Fortaleza viviente (pasiva): [/color]Bonificación a Defensa cuerpo a cuerpo y a distancia por cada una de estas ventajas: #Resiliente, #Anticipación, #Mentalidad fuerte, #Cabeza dura, #Experto en escudos, #Desvalido, #Indomable\n\n[color=#93c445]129. Hostigamiento (pasiva): [/color]Si tras atacar no estás trabado en cuerpo a cuerpo (zona de control), puedes moverte 1 casilla sin coste de PA.\n\n[color=#93c445]130. Reconstrucción (pasiva): [/color]Queda muy vulnerable y sin poder actuar durante 2 turnos. Después, restaura los puntos de vida y la durabilidad del casco y la armadura al 50% de su máximo.\n\n[color=#93c445]131. Lluvia de púas: [/color]Ataca 4 casillas en forma de cono. (Habilidad cuerpo a cuerpo, Requisitos: lanza, arma de asta)\n\n[color=#93c445]132. Cicatriz de batalla: [/color]El objetivo designado obtiene +8% de daño por cada lesión temporal y +25% de daño por cada lesión permanente hasta el final del combate. Esta habilidad también puede usarse sobre uno mismo.\n\n[color=#93c445]133. Rodelero (pasiva): [/color]Con un escudo equipado, otorga +10% de daño. Además, activa la ventaja Duelista (si se ha aprendido).\n\n[color=#93c445]134. Montar un corcel fantasma: [/color]Invoca y monta un corcel fantasma.\n\n[color=#93c445]135. Vitalidad adaptativa (pasiva): [/color]Obtiene bonificaciones a vida y Fatiga máxima en función de la Defensa a distancia.\n\n[color=#93c445]136. Maratonista (pasiva): [/color]Obtiene bonificaciones a vida y Fatiga máxima en función de la Iniciativa."
    }
    // context: gt.Const.Strings.FT.FantasyTownName
    {
        en = "Fantasy Town"
        es = "Ciudad Fantasía"
    }
    // context: gt.Const.Strings.FT.PortalGateName
    {
        en = "Portal Gate"
        es = "Portal"
    }
    // context: gt.Const.Strings.FT.PortalGateText
    {
        en = "Mystic energies swirl within this portal, allowing instant travel to other towns."
        es = "Energías místicas se arremolinan en este portal y permiten viajar al instante a otros pueblos."
    }
    // context: gt.Const.Strings.FT.ShopText
    {
        en = "Trades various items. New stock is brought in every few days. Equipment can be repaired here."
        es = "Comercia con objetos variados. Cada pocos días llegan existencias nuevas. Aquí se puede reparar el equipo."
    }
    // context: gt.Const.Strings.FT.NoUse
    {
        // NoUse = "[color=" + this.Const.UI.Color.NegativeValue + "]Currently Unavailable[/color]"
        mode = "pattern"
        en = "[color=<color:str>]Currently Unavailable[/color]"
        es = "[color=<color>]No disponible por ahora[/color]"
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
    // context: gt.Const.Strings.FT.M94
    {
        en = "Tentacle"
        es = "Tentáculo"
    }
    // context: gt.Const.Strings.FT.M95
    {
        en = "Healer"
        es = "Sanador"
    }
    // context: gt.Const.Strings.FT.M96
    {
        en = "Sylvan Elf"
        es = "Elfo silvano"
    }
    // FILE: scripts\!mods_preload\mod_xxpreload.nut
    // context: ::mods_registerMod()
    {
        en = "Fantasy Brothers"
        es = "Fantasy Brothers"
    }
    // context: tooltip_events.o.general_queryUIElementTooltipData.text
    {
        en = "Grand Bazaar"
        es = "Gran Bazar"
    }
    // context: tooltip_events.o.general_queryUIElementTooltipData.text
    {
        en = "Adventurer's Guild"
        es = "Gremio de Aventureros"
    }
    // context: tooltip_events.o.general_queryUIElementTooltipData.text
    {
        en = "Provides a variety of services here."
        es = "Aquí se ofrecen servicios variados."
    }
    // context: tooltip_events.o.general_queryUIElementTooltipData.text
    {
        en = "Mage Shop"
        es = "Tienda del mago"
    }
    // context: asset_manager.o.setCampaignSettings.mot
    {
        en = "\"Deeper than Blood, Harder than Steel\""
        es = "«Más hondo que la sangre, más duro que el acero»"
    }
    // context: asset_manager.o.setCampaignSettings.mot
    {
        en = "\"One Will, Many Origins\""
        es = "«Una voluntad, muchos orígenes»"
    }
    // context: asset_manager.o.setCampaignSettings.mot
    {
        en = "\"Many Roots, One Tree\""
        es = "«Muchas raíces, un solo árbol»"
    }
    // context: asset_manager.o.setCampaignSettings.f.setDescription()
    {
        en = "A neutral large city with various races and abhuman coexist. This place, which is not ruled by Nobles, is a place where mysterious and dangerous people gather for their own purposes."
        es = "Una gran ciudad neutral donde conviven razas diversas y seres no humanos. No la gobierna ningún noble, y en ella se reúnen gentes misteriosas y peligrosas con sus propios fines."
    }
    // context: asset_manager.o.setCampaignSettings.f.addPlayerRelation()
    {
        en = "Welcome"
        es = "Bienvenida"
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
    // en = "Deserters1"  // identificador de pantalla devuelto por getResult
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
        en = "<name:str> loses HP."
        es = "<name> pierde puntos de vida."
    }
    // FILE: scripts\entity\tactical\enemies\xxmob_archlich.nut
    // en = "A <actor:str>"
    // en base_es
    // context: xxmob_archlich.onTurnEnd.wps
    // en = "pike"  // identificador de arma
    // context: xxmob_archlich.onTurnEnd.wps
    // en = "longaxe"  // identificador de arma
    // context: xxmob_archlich.onTurnEnd.wps
    // en = "scimitar"  // identificador de arma
    // context: xxmob_archlich.onTurnEnd.wps
    // en = "shamshir"  // identificador de arma
    // FILE: scripts\entity\tactical\enemies\xxmob_bandit.nut
    // context: xxmob_bandit.onInit.ssk.m.Name
    {
        en = "Named"
        es = "De renombre"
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
        es = "Rugido"
    }
    // en = "Bite"
    // en base_es
    // FILE: scripts\entity\tactical\enemies\xxmob_blackorc.nut
    // en = "<actor:str_tag> gains rage!"
    // en base_es
    // FILE: scripts\entity\tactical\enemies\xxmob_bloodsucker.nut
    // en = "Flight"
    // en base_es
    // FILE: scripts\entity\tactical\enemies\xxmob_clone.nut
    // en = "body"
    // en base_es
    // en = "head"
    // en base_es
    // en = "beard"
    // en = "hair"
    // context: xxmob_clone.onUpdateInjuryLayer.parts.sprite
    // en = "fakearmor"  // nombre de sprite
    // en = "surcoat"
    // context: xxmob_clone.onUpdateInjuryLayer.parts.sprite
    // en = "fakehelmet"  // nombre de sprite
    // context: xxmob_clone.onInit.m.Name (a mano: el extractor no ve dos variables pegadas)
    {
        // this.m.Name = curbro.m.Name + this.Const.Strings.FT.M19;
        mode = "pattern"
        en = "<name:str>-Mimic"
        es = "<name>-Imitador"
    }
    // FILE: scripts\entity\tactical\enemies\xxmob_cultqueen.nut
    // context: xxmob_cultqueen.onTurnStart.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log("An unspeakable force shrouds " + this.Const.UI.getColorizedEntityName(actor));
        mode = "pattern"
        en = "An unspeakable force shrouds <name:str>"
        es = "Una fuerza innombrable envuelve a <name>"
    }
    // FILE: scripts\entity\tactical\enemies\xxmob_ddancer.nut
    // en = "Slash"
    // en base_es
    // FILE: scripts\entity\tactical\enemies\xxmob_demon.nut
    // context: xxmob_demon.onInit.bh.m.Name
    {
        en = "Demon Attack"
        es = "Ataque demoníaco"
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
        en = "<name:str> restored the broken shield"
        es = "<name> ha restaurado el escudo roto"
    }
    // FILE: scripts\entity\tactical\enemies\xxmob_finger.nut
    // context: xxmob_finger.create.m.Name
    {
        en = "Finger of Davkul"
        es = "Dedo de Davkul"
    }
    // FILE: scripts\entity\tactical\enemies\xxmob_ghoul.nut
    // context: xxmob_ghoul.onInit.bh.m.Name
    {
        en = "Overwhelming Strike"
        es = "Golpe abrumador"
    }
    // FILE: scripts\entity\tactical\enemies\xxmob_goblin.nut
    // context: xxmob_goblin.onTurnStart.m.Name
    {
        // this.m.Name = this.m.Name + " (Rage)";
        mode = "pattern"
        en = "<name:str> (Rage)"
        es = "<name:t> (furia)"
    }
    // context: xxmob_goblin.onUpdateInjuryLayer.removeSprite()
    // en = "injuryb"  // nombre de sprite
    // FILE: scripts\entity\tactical\enemies\xxmob_hexe.nut
    // en = "A Hexe"
    // en base_es
    // context: xxmob_hexe.onTurnEnd.spawn.setName()
    {
        en = "Summoned Skeleton"
        es = "Esqueleto invocado"
    }
    // FILE: scripts\entity\tactical\enemies\xxmob_longbug.nut
    // context: xxmob_longbug.onTurnEnd.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(this.actor) + " recovers HP and powers up by feeding on part of the corpse.");
        mode = "pattern"
        en = "<name:str> recovers HP and powers up by feeding on part of the corpse."
        es = "<name> recupera puntos de vida y se fortalece alimentándose de parte del cadáver."
    }
    // FILE: scripts\entity\tactical\enemies\xxmob_orchunter.nut
    // context: xxmob_orchunter.onTurnEnd.spawn.m.Name
    {
        // spawn.m.Name = spawn.m.Name + " (Tamed)";
        mode = "pattern"
        en = "<name:str> (Tamed)"
        es = "<name:t> (domado)"
    }
    // FILE: scripts\entity\tactical\enemies\xxmob_rogue.nut
    // context: xxmob_rogue.onInit.skilla.m.Name
    {
        en = "Shadow Walk"
        es = "Paso sombrío"
    }
    // FILE: scripts\entity\tactical\enemies\xxmob_skeleton_lich.nut
    // context: xxmob_skeleton_lich.onDeath.w
    // en = "longsword"  // identificador de arma
    // FILE: scripts\entity\tactical\enemies\xxmob_skull.nut
    // en = "glow"
    // en = "flames1"
    // context: xxmob_skull.onRender.moveSpriteOffset()
    // en = "flames2"  // nombre de sprite
    // FILE: scripts\entity\tactical\enemies\xxmob_spider.nut
    // en = "injury"
    // FILE: scripts\entity\tactical\enemies\xxmob_wrider_wolf.nut
    // en = "wolf"
    // en = "helmet"
    // context: xxmob_wrider_wolf.spawnDeadWolf.corpse.CorpseName
    {
        en = "A Frenzied Dire Wolf"
        es = "Un lobo huargo frenético"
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
        es = "Una entidad malévola reúne aquí un ejército para aniquilar a la humanidad."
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
        es = "Una estatua enorme de roca negra. Se dice que esconde un tesoro misterioso."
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
        es = "Una aldea ocupada por los cultistas de Davkul."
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
        es = "Donde cayó la estrella negra. Algo venido del espacio está enloqueciendo a la gente."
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
        es = "El nido de criaturas legendarias. Es un lugar muy peligroso si su dueño sigue con vida."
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
        es = "Ocupado por bestias venenosas y monstruos salvajes, este lugar está lleno de un hedor repugnante y de una penumbra opresiva."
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
        es = "Retorcido por rituales malignos, este lugar rebosa malicia."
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
        es = "Dos grandes facciones librarán aquí una guerra."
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
        es = "Una torre misteriosa donde reside el rey hechicero."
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
        es = "Guarida de una criatura gigantesca que vive desde la era de los mitos. Una pesadilla de una época olvidada."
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
        es = "Algo peligroso se ha apoderado de la ciudad y la ha devastado. No hay supervivientes, así que nadie sabe qué pasó aquí."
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
        es = "Este lugar solo honra a quienes han demostrado su valía."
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
        es = "Una ciudad de exiliados y rebeldes que se alzaron contra la nobleza. El espíritu puro del levantamiento se ha perdido y ahora es una guarida de villanos."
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
        es = "Más grande que cualquier castillo, este árbol parece un ser mítico."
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
        es = "Es la guarida de bestias peligrosas. Miles de huesos de animales y de personas nos advierten de que no nos acerquemos."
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
        es = "Es el lugar que el Gremio de Aventureros ha pedido limpiar. Se han descubierto rastros de magia de portales lanzada a través de un círculo mágico dibujado en el suelo, y hay entidades peligrosas al acecho."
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
        es = "Un lugar que ofrece diversos servicios necesarios para la aventura."
    }
    // FILE: scripts\entity\world\settlements\buildings\xxmage_building.nut
    // en = "shop"
    // FILE: scripts\entity\world\settlements\buildings\xxport_building.nut
    // context: xxport_building.getUITravelRoster.dest.ListName
    {
        // ListName = "Move to " + s.getName(),
        mode = "pattern"
        en = "Move to <town:str>"
        es = "Viajar a <town>"
    }
    // FILE: scripts\entity\world\settlements\xxfantasytown.nut
    // context: xxfantasytown.create.m.UIDescription
    {
        en = "A neutral large city with various races and abhuman coexist."
        es = "Una gran ciudad neutral donde conviven razas diversas y seres no humanos."
    }
    // context: xxfantasytown.spawnRoamingParty.party.faction.spawnEntity()
    {
        en = "Unknown Foes"
        es = "Enemigos desconocidos"
    }
    // context: xxfantasytown.spawnRoamingParty.party.setDescription()
    {
        en = "They are powerful, dangerous, and violent entities beyond all negotiation."
        es = "Son entidades poderosas, peligrosas y violentas con las que no cabe negociación alguna."
    }
    // en = "House <name:str>"
    // en base_es
    // context: xxfantasytown.updateRoster.vars
    // en = "nam"  // clave de variable de plantilla
    // context: xxfantasytown.updateRoster.vars
    // en = "job"  // clave de variable de plantilla
    // context: xxfantasytown.updateRoster.vars
    // en = "hom"  // clave de variable de plantilla
    // context: xxfantasytown.updateRoster.vars
    // en = "nmy"  // clave de variable de plantilla
    // context: xxfantasytown.updateRoster.oneG
    {
        en = "%nam% was a {seasoned | ordinary | poor | ambitious |  common |  diligent | callous | chill} %job% from %hom%."
        es = "%nam% era un %job% {curtido | corriente | pobre | ambicioso | del montón | diligente | insensible | tranquilo} de %hom%."
    }
    // context: xxfantasytown.updateRoster.oneG
    {
        en = "Once famous in %hom%, %nam% now seeks to prove his worth on a much grander stage."
        es = "Famoso en otro tiempo en %hom%, %nam% busca ahora demostrar su valía en un escenario mucho mayor."
    }
    // context: xxfantasytown.updateRoster.oneG
    {
        en = "%nam% is a local %job% born and raised right here in Fantasy Town."
        es = "%nam% es un %job% de aquí, nacido y criado en la mismísima Ciudad Fantasía."
    }
    // context: xxfantasytown.updateRoster.oneG
    {
        en = "Used to finding opportunities in chaos rather than order, %nam% believes this company is the perfect place to thrive."
        es = "Acostumbrado a encontrar oportunidades en el caos antes que en el orden, %nam% cree que esta compañía es el lugar perfecto para prosperar."
    }
    // context: xxfantasytown.updateRoster.oneG
    {
        en = "Unfazed by dirty work that others shun, %nam% thinks a little sacrifice is natural for the sake of efficiency."
        es = "Sin inmutarse ante el trabajo sucio que otros rehúyen, %nam% piensa que un pequeño sacrificio es natural en aras de la eficiencia."
    }
    // context: xxfantasytown.updateRoster.oneG
    {
        en = "Men like %nam%, rumored to have wicked hobbies, are perhaps the most suited for mercenary life."
        es = "Hombres como %nam%, de quien se rumorea que tiene aficiones perversas, son quizá los más indicados para la vida de mercenario."
    }
    // context: xxfantasytown.updateRoster.oneG
    {
        en = "Known for being quite a fighter, %nam% is a fierce and aggressive individual that most people tend to avoid."
        es = "Conocido por ser un buen peleador, %nam% es un individuo feroz y agresivo al que la mayoría de la gente prefiere evitar."
    }
    // context: xxfantasytown.updateRoster.oneG
    {
        en = "Appearing in good spirits, %nam% idly chats away, maintaining a relaxed demeanor throughout."
        es = "De buen humor al parecer, %nam% charla sin prisa y mantiene todo el rato una actitud relajada."
    }
    // context: xxfantasytown.updateRoster.oneG
    {
        en = "Your eyes go to the serious appearance of %nam%, who applied to the mercenary company with an expression full of determination."
        es = "Tus ojos se detienen en el aspecto serio de %nam%, que se ha presentado a la compañía con una expresión llena de determinación."
    }
    // context: xxfantasytown.updateRoster.oneG
    {
        en = "While examining the roughnecks who applied to the mercenary company, your gaze suddenly stops on %nam%."
        es = "Mientras examinas a los matones que se han presentado a la compañía, tu mirada se detiene de pronto en %nam%."
    }
    // context: xxfantasytown.updateRoster.oneG
    {
        en = "%nam% is a curious individual who seeks out new experiences."
        es = "%nam% es un individuo curioso que busca experiencias nuevas."
    }
    // context: xxfantasytown.updateRoster.oneG
    {
        en = "%nam% is a cold-hearted individual who rarely speaks, shows little emotion, and has little empathy for others."
        es = "%nam% es un individuo de corazón frío que rara vez habla, apenas muestra emociones y siente poca empatía por los demás."
    }
    // context: xxfantasytown.updateRoster.oneG
    {
        en = "%nam% is a cunning and shrewd individual who despises anything that might put him at a disadvantage."
        es = "%nam% es un individuo astuto y sagaz que detesta todo lo que pueda ponerlo en desventaja."
    }
    // context: xxfantasytown.updateRoster.oneG
    {
        en = "%nam% has the appearance of someone who has wandered for many years, with no intention of settling down anywhere."
        es = "%nam% tiene el aspecto de quien ha vagado durante muchos años sin intención de echar raíces en ninguna parte."
    }
    // context: xxfantasytown.updateRoster.oneG
    {
        en = "Known as an odd one even among his own kind, %nam% watches you with an unreadable gaze."
        es = "Considerado un bicho raro incluso entre los suyos, %nam% te observa con una mirada indescifrable."
    }
    // context: xxfantasytown.updateRoster.twoG
    {
        en = " He lost his loved ones to %nmy%. He has joined the company to prepare for his revenge."
        es = " Perdió a sus seres queridos a manos de %nmy%. Se ha unido a la compañía para preparar su venganza."
    }
    // context: xxfantasytown.updateRoster.twoG
    {
        en = " He lost his livelihood to %nmy%. He now seeks a fresh start as a mercenary."
        es = " Perdió su medio de vida por culpa de %nmy%. Ahora busca empezar de cero como mercenario."
    }
    // context: xxfantasytown.updateRoster.twoG
    {
        en = " He was put on the hit list of %nmy%. The reason is that {he engaged in forbidden poaching. | he sneaked into the bedroom of a noblewoman. | he did not pay taxes for a long time. | he scammed them. | he harmed their family.}"
        es = " %nmy% ha puesto precio a su cabeza. El motivo es que {practicó la caza furtiva. | se coló en la alcoba de una noble. | pasó mucho tiempo sin pagar impuestos. | los estafó. | hizo daño a su familia.}"
    }
    // context: xxfantasytown.updateRoster.twoG
    {
        en = " He will do anything as long as he is guaranteed {delicious food to fill his stomach | drink and whores | a warm bed to sleep in | crowns matching the danger}."
        es = " Hará cualquier cosa mientras le garanticen {comida sabrosa para llenar el estómago | bebida y putas | una cama caliente donde dormir | coronas acordes al peligro}."
    }
    // context: xxfantasytown.updateRoster.twoG
    {
        en = " Seeking new thrills away from a dull life, %nam% has signed up with the mercenary company."
        es = " En busca de emociones nuevas lejos de una vida aburrida, %nam% se ha alistado en la compañía."
    }
    // context: xxfantasytown.updateRoster.twoG
    {
        en = " His past is shrouded in mystery. He simply waits for an employer while silently tending to his gear."
        es = " Su pasado está envuelto en misterio. Se limita a esperar a un empleador mientras cuida su equipo en silencio."
    }
    // context: xxfantasytown.updateRoster.twoG
    {
        en = " He lost everything when the flames of war swept across the continent. Yet, a firm resolve still shines in his eyes."
        es = " Lo perdió todo cuando las llamas de la guerra arrasaron el continente. Aun así, en sus ojos brilla todavía una firme determinación."
    }
    // context: xxfantasytown.updateRoster.twoG
    {
        en = " Finding pleasure in the act of killing, %nam% joined the company to make use of his deadly talents."
        es = " %nam%, que encuentra placer en el acto de matar, se unió a la compañía para dar uso a sus talentos letales."
    }
    // context: xxfantasytown.updateRoster.twoG
    {
        en = " %nam% cares little for morality or justice. The fact that he can legally cut someone down is what drew him to this company."
        es = " A %nam% le importan poco la moral o la justicia. Lo que le atrajo de esta compañía es poder matar a alguien de forma legal."
    }
    // context: xxfantasytown.updateRoster.twoG
    {
        en = " Dreaming of a fortune, %nam% seems to have a plausible plan for his future."
        es = " %nam% sueña con hacer fortuna y parece tener un plan creíble para su futuro."
    }
    // context: xxfantasytown.updateRoster.twoG
    {
        en = " A man of firm convictions, he took up the life of a sellsword to see his goals through."
        es = " Hombre de firmes convicciones, adoptó la vida de mercenario para llevar a cabo sus metas."
    }
    // context: xxfantasytown.updateRoster.twoG
    {
        en = " He once dreamed of an ordinary and peaceful future, but abandoned that dream in the face of harsh reality."
        es = " En otro tiempo soñó con un futuro corriente y apacible, pero renunció a ese sueño ante la cruda realidad."
    }
    // context: xxfantasytown.updateRoster.twoG
    {
        en = " He was once a member of %nmy%, but now seeks a life as a mercenary to line his pockets with greater riches."
        es = " En otro tiempo fue miembro de %nmy%, pero ahora busca una vida de mercenario para llenarse los bolsillos con mayores riquezas."
    }
    // context: xxfantasytown.updateRoster.twoG
    {
        en = " He is looking for an employer who will recognize and appreciate his talents."
        es = " Busca un empleador que sepa reconocer y apreciar sus talentos."
    }
    // context: xxfantasytown.updateRoster.twoG
    {
        en = " He is looking for a mercenary company that offers reliable pay and capable comrades."
        es = " Busca una compañía de mercenarios que ofrezca una paga segura y camaradas competentes."
    }
    // context: xxfantasytown.updateRoster.twoG
    {
        en = " Wandering through various towns, he has mastered his own unique ways of survival."
        es = " Vagando de pueblo en pueblo, ha perfeccionado sus propios métodos de supervivencia."
    }
    // FILE: scripts\events\events\fantasy_monster_encounter_10_event.nut
    // context: fantasy_monster_encounter_10_event.create.m.Title
    {
        en = "Sudden Events..."
        es = "Sucesos repentinos..."
    }
    // en = "A"
    // context: fantasy_monster_encounter_10_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_78.png[/img]{A man adorned in lavish attire and accompanied by armed men resembling bodyguards arrived at your mercenary company. Although there was a momentary air of tension, the man managed to calm his guards and proceeded to speak with a noble and dignified tone about the purpose of his visit. \n\nAccording to his words, he claimed to be a member of the royal family and expressed significant interest in our mercenary company, desiring to become a patron. However, as a condition, he stated that he wishes to gain diverse experiences through a mercenary's life and requested to be accepted as a member of our mercenary group.}"
        es = "[img]gfx/ui/events/event_78.png[/img]{Un hombre ataviado con ropas lujosas y acompañado de hombres armados que parecen guardaespaldas llega a tu compañía. Aunque por un momento se respira tensión, el hombre consigue calmar a sus guardias y, con un tono noble y digno, pasa a explicar el motivo de su visita. \n\nSegún dice, es miembro de la familia real y siente un gran interés por tu compañía, hasta el punto de desear convertirse en su mecenas. Pero pone una condición: quiere vivir experiencias diversas a través de la vida de mercenario y pide que lo acepten como miembro de tu compañía.}"
    }
    // context: fantasy_monster_encounter_10_event.create.m.Screens.push().Options.Text
    {
        en = "Welcome to join, Your Highness."
        es = "Bienvenido a la compañía, Alteza."
    }
    // en = "B"
    // context: fantasy_monster_encounter_10_event.create.m.Screens.push().Options.Text
    {
        en = "I decline that proposal, Your Highness."
        es = "Rechazo esa propuesta, Alteza."
    }
    // en = "C"
    // context: fantasy_monster_encounter_10_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_78.png[/img]{When you granted him permission to join, a figure who appeared to be the head of his bodyguard stepped forward. He sternly warned you that he would keep an eye on you, and that he would not forgive you if you harmed the man, and then left with the others.}"
        es = "[img]gfx/ui/events/event_78.png[/img]{Cuando le concedes permiso para unirse, da un paso al frente un hombre que parece el jefe de su escolta. Te advierte con severidad de que no te quitará el ojo de encima y de que no te perdonará si le haces daño al hombre; después se marcha con los demás.}"
    }
    // context: fantasy_monster_encounter_10_event.create.m.Screens.push().Options.Text
    {
        en = "Mercenary life won't be easy, Your Highness."
        es = "La vida de mercenario no será fácil, Alteza."
    }
    // context: fantasy_monster_encounter_10_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_78.png[/img]{When you rejected the man's offer, his guards grew indignant and placed their hands on the handles of their weapons. But the man smiled brightly, stopped his bodyguards and said goodbye to you.%SPEECH_ON%Too bad. Actually, I wanted to make you guys my people. I hope we can meet again as friends, not as enemies, my mercenary friends.%SPEECH_OFF%}"
        es = "[img]gfx/ui/events/event_78.png[/img]{Cuando rechazas la oferta del hombre, sus guardias se indignan y llevan la mano a la empuñadura de sus armas. Pero el hombre sonríe de oreja a oreja, detiene a sus guardaespaldas y se despide de ti.%SPEECH_ON%Qué lástima. La verdad es que quería que fueran mi gente. Espero que volvamos a vernos como amigos y no como enemigos, mis amigos mercenarios.%SPEECH_OFF%}"
    }
    // context: fantasy_monster_encounter_10_event.create.m.Screens.push().Options.Text
    {
        en = "Farewell, Your Highness."
        es = "Adiós, Alteza."
    }
    // FILE: scripts\events\events\fantasy_monster_encounter_11_event.nut
    // context: fantasy_monster_encounter_11_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_58.png[/img]{While the company is at rest, %hedgeknight1% requests a private meeting with you.%SPEECH_ON%Boss, may I have a moment of your time? During my days as an adventurer, I came across a rare and valuable item. I had originally planned to sell this item upon retirement, but since I'm enjoying my mercenary life, I believe it would be better to put it to good use within our mercenary group rather than selling it elsewhere. However, I should also receive something in return. How about increasing my wages by 2x? I believe it is a fair deal.%SPEECH_OFF%}"
        es = "[img]gfx/ui/events/event_58.png[/img]{Mientras la compañía descansa, %hedgeknight1% te pide hablar en privado.%SPEECH_ON%Jefe, ¿tienes un momento? En mis días de aventurero di con un objeto raro y valioso. Al principio pensaba venderlo cuando me retirara, pero como estoy disfrutando de la vida de mercenario, creo que sería mejor darle buen uso dentro de la compañía que venderlo por ahí. Eso sí, yo también debería recibir algo a cambio. ¿Qué tal si me doblas la paga? Me parece un trato justo.%SPEECH_OFF%}"
    }
    // context: fantasy_monster_encounter_11_event.create.m.Screens.push().Options.Text
    {
        en = "Accept %hedgeknight1%'s offer"
        es = "Aceptar la oferta de %hedgeknight1%"
    }
    // context: fantasy_monster_encounter_11_event.create.m.Screens.push().Options.getResult._event.m.HedgeKnight1.improveMood()
    {
        en = "The offer was accepted"
        es = "Se aceptó la oferta"
    }
    // context: fantasy_monster_encounter_11_event.create.m.Screens.push().Options.Text
    {
        en = "Reject %hedgeknight1%'s offer"
        es = "Rechazar la oferta de %hedgeknight1%"
    }
    // context: fantasy_monster_encounter_11_event.create.m.Screens.push().Options.getResult._event.m.HedgeKnight1.worsenMood()
    {
        en = "The offer was denied"
        es = "Se rechazó la oferta"
    }
    // context: fantasy_monster_encounter_11_event.create.m.Screens.push().start.List.push().text
    {
        // text = "Proposed item: " + this.Const.Strings.getArticle(iitem.getName()) + iitem.getName()
        mode = "pattern"
        en = "Proposed item: <item:str>"
        es = "Objeto propuesto: <item>"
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
        es = "[img]gfx/ui/events/event_26.png[/img]{La gente con oficios peligrosos y poco corrientes, como los mercenarios y los aventureros, suele tener su propio pasado. Charlando con los hombres durante un descanso, escuchaste la historia del pasado de uno de ellos. Fue lo bastante interesante como para seguir escuchando hasta que la comida estuvo lista, y gracias a ella descubriste qué le había ocurrido tiempo atrás. | Mientras pasabas el rato charlando con uno de los hombres, acabaste oyendo una historia de su pasado. Siguió contando con calma a qué se dedicaba antes de hacerse aventurero y mercenario, y resultó ser una historia bastante interesante. Cuando el largo relato terminó, te miró a los ojos y habló.%SPEECH_ON%Hacía mucho que no tenía una conversación tan profunda con alguien. Gracias por escuchar, jefe.%SPEECH_OFF%}"
    }
    // context: fantasy_monster_encounter_12_event.create.m.Screens.push().Options.Text
    {
        en = "It was an interesting story"
        es = "Fue una historia interesante"
    }
    // context: fantasy_monster_encounter_12_event.create.m.Screens.push().start._event.m.HedgeKnight1.improveMood()
    {
        en = "Was feeling better"
        es = "Se sentía mejor"
    }
    // context: fantasy_monster_encounter_12_event.create.m.Screens.push().start.back_type
    {
        en = "Villager"
        es = "Aldeano"
    }
    // context: fantasy_monster_encounter_12_event.create.m.Screens.push().start.back_type
    {
        en = "Underwear Thief"
        es = "Ladrón de ropa interior"
    }
    // context: fantasy_monster_encounter_12_event.create.m.Screens.push().start.back_type
    {
        en = "Addicted Wanker"
        es = "Masturbador compulsivo"
    }
    // context: fantasy_monster_encounter_12_event.create.m.Screens.push().start.back_type
    {
        en = "Widow Hunter"
        es = "Cazador de viudas"
    }
    // context: fantasy_monster_encounter_12_event.create.m.Screens.push().start.back_type
    {
        en = "Goat Shagger"
        es = "Fornicador de cabras"
    }
    // context: fantasy_monster_encounter_12_event.create.m.Screens.push().start.back_type
    {
        en = "Piss Taster"
        es = "Catador de orines"
    }
    // context: fantasy_monster_encounter_12_event.create.m.Screens.push().start.back_type
    {
        en = "Pox Collector"
        es = "Coleccionista de sífilis"
    }
    // context: fantasy_monster_encounter_12_event.create.m.Screens.push().start.back_type
    {
        en = "Virgin Wizard"
        es = "Mago virgen"
    }
    // context: fantasy_monster_encounter_12_event.create.m.Screens.push().start.back_type
    {
        en = "Gambling Addict"
        es = "Ludópata"
    }
    // context: fantasy_monster_encounter_12_event.create.m.Screens.push().start.back_type
    {
        en = "Son of Whore"
        es = "Hijo de puta"
    }
    // context: fantasy_monster_encounter_12_event.create.m.Screens.push().start.back_type
    {
        en = "Runaway"
        es = "Fugitivo"
    }
    // context: fantasy_monster_encounter_12_event.create.m.Screens.push().start.back_type
    {
        en = "Inquisitor"
        es = "Inquisidor"
    }
    // context: fantasy_monster_encounter_12_event.create.m.Screens.push().start.back_type
    {
        en = "Orphan"
        es = "Huérfano"
    }
    // context: fantasy_monster_encounter_12_event.create.m.Screens.push().start.back_type
    {
        en = "Criminal"
        es = "Criminal"
    }
    // en = "Avenger"
    // en base_es
    // context: fantasy_monster_encounter_12_event.create.m.Screens.push().start.back_type
    {
        en = "Fixer"
        es = "Intermediario"
    }
    // context: fantasy_monster_encounter_12_event.create.m.Screens.push().start.back_type
    {
        en = "Craftsman"
        es = "Artesano"
    }
    // context: fantasy_monster_encounter_12_event.create.m.Screens.push().start.back_type
    {
        en = "Pirate"
        es = "Pirata"
    }
    // context: fantasy_monster_encounter_12_event.create.m.Screens.push().start.back_type
    {
        en = "Scumbag"
        es = "Canalla"
    }
    // context: fantasy_monster_encounter_12_event.create.m.Screens.push().start.back_type
    {
        en = "Cheater"
        es = "Tramposo"
    }
    // context: fantasy_monster_encounter_12_event.create.m.Screens.push().start.back_type
    {
        en = "Proxy Duelist"
        es = "Duelista por encargo"
    }
    // context: fantasy_monster_encounter_12_event.create.m.Screens.push().start.back_type
    {
        en = "Outlaw Hero"
        es = "Héroe forajido"
    }
    // context: fantasy_monster_encounter_12_event.create.m.Screens.push().start.back_type
    {
        en = "Lover"
        es = "Amante"
    }
    // context: fantasy_monster_encounter_12_event.create.m.Screens.push().start.back_type
    {
        en = "Romanticist"
        es = "Romántico"
    }
    // context: fantasy_monster_encounter_12_event.create.m.Screens.push().start.back_type
    {
        en = "Adulterer"
        es = "Adúltero"
    }
    // context: fantasy_monster_encounter_12_event.create.m.Screens.push().start.back_type
    {
        en = "Bodyguard"
        es = "Guardaespaldas"
    }
    // en = "Executioner"
    // en base_es
    // context: fantasy_monster_encounter_12_event.create.m.Screens.push().start.back_type
    // en = "Vigilante"  // sin par: es también el «es» de Vigilant y Watchful, y un par volvería a traducirlo; «Justiciero» lo pone fantasybro.nut
    // context: fantasy_monster_encounter_12_event.create.m.Screens.push().start.back_type
    {
        en = "Daydreamer"
        es = "Soñador"
    }
    // context: fantasy_monster_encounter_12_event.create.m.Screens.push().start.back_type
    {
        en = "Dancer"
        es = "Bailarín"
    }
    // context: fantasy_monster_encounter_12_event.create.m.Screens.push().start.back_type
    {
        en = "Singer"
        es = "Cantante"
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
        en = "<name:str> was a <title:str>"
        es = "<name> era un <title:t>"
    }
    // FILE: scripts\events\events\fantasy_monster_encounter_13_event.nut
    // context: fantasy_monster_encounter_13_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_39.png[/img]{The %companyname% stopped to take a short break. While building a campfire, setting up camp, and preparing meals, each member rests and spends personal time. You wonder what to do during your break.}"
        es = "[img]gfx/ui/events/event_39.png[/img]{La compañía %companyname% se detuvo para un breve descanso. Mientras se enciende la hoguera, se monta el campamento y se prepara la comida, cada hombre descansa y dedica un rato a lo suyo. Te preguntas qué hacer durante el descanso.}"
    }
    // context: fantasy_monster_encounter_13_event.create.m.Screens.push().Options.Text
    {
        en = "Look at what other members are doing."
        es = "Ver qué hacen los demás."
    }
    // context: fantasy_monster_encounter_13_event.create.m.Screens.push().Options.Text
    {
        en = "Rest alone."
        es = "Descansar a solas."
    }
    // context: fantasy_monster_encounter_13_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_26.png[/img]{%SPEECH_ON%{That noble bastard? He was dressed in silk and begging for his life, so I gave him a special parting gift. I stripped his pants off and showed him my burning passion. I'll never forget the look on his high-born face as he was gasping like a beast under me before he croaked. | That old bitch looked noble enough on the outside, but she was as sweet and ripe as a melon on the inside. I sent that her straight to ecstasy in her bed. The next morning, she was literally begging for one more round while handing over her family jewels. It was a pathetic sight, I tell you. | Everyone avoided that bitch because of her nasty temper, but I was different. I handled her so rough all night that I showed her who her real master was. I turned her into a tame little mare. | Wizards are a bunch of untrustworthy freaks. Have you ever seen one of those cowards sleeping with a woman? People say they must stay virgins to keep their mystic powers, right? But I think differently. They probably kidnap mares every night to satisfy their filthy desires and suck out their life force. Just like those damn Necrosavants. You ask if I saw it with my own eyes? Well, have you seen a god with your own eyes before you pray to him? | What will I do after retirement? {I'll marry a decent woman with the gold I've saved, have some kids, and die in a bed like a commoner | I'll meet a real challenger on the battlefield and go out in a blaze of glory after a bloody fight | I'll give a massive blow to that captain over there who's watching us with that sour look on his face | I'll open a small tavern on the northern border and rip off drifters like us for their booze money | Maybe I'll join a nameless monastery, shave my head, and live out my days in peace without shedding blood? Just kidding, of course | Forget retirement, just do something about this shitty dinner first. What the hell is this? It smells like Unhold shit!} | Do you know what I found in the pocket of a goblin I killed last time? A necklace made of human fingers and some tuft of hair. Do those shits actually give gifts to each other? Damn, even those filthy monsters are playing at romance. | This dish is made with my mother's secret recipe. The men in my village loved it so much, they'd visit her late every single night. My father? Never seen the bastard. Probably some piece of shit who ditched his wife and kid. You say the food smells like fuckin' garbage? That's probably just because you haven't washed your filthy ass, fuck you! | What did the boss say when he first recruited us? A family like company? Right, we might have different mothers and fathers, but we're all brothers, aren't we? So when you bastards kick the bucket, I'll be taking your gear. What, you want my boots? Then try slitting my throat tonight. But watch out, I've got a nasty habit of thrashing in my sleep. I might just bite your fingers off first! | My life started going to shit because of gambling. I lost everything I ever earned in a single day. And now, I'm making coin by killing people with you miserable pricks. Then I'll probably take that money right back to the gambling den. What a goddamn life this is. | This booze tastes as foul as horse piss. But if it weren't for this, I'd have gone mad a long time ago. This is the only magic left that keeps our humanity intact. You ask if I've ever tasted horse piss? Well, I've tasted your mother's, and it's pretty damn close!}%SPEECH_OFF%%randombrother% was talking excitedly in front of the campfire, and the men were either laughing or jeering. You decided to stay with the boys until the meal was ready.}"
        es = "[img]gfx/ui/events/event_26.png[/img]{%SPEECH_ON%{¿Ese bastardo noble? Iba vestido de seda y suplicaba por su vida, así que le di un regalo de despedida especial. Le bajé los pantalones y le mostré mi ardiente pasión. Nunca olvidaré la cara de aquel noble jadeando como una bestia debajo de mí antes de estirar la pata. | Esa vieja zorra parecía muy noble por fuera, pero por dentro era dulce y madura como un melón. La mandé directa al éxtasis en su propia cama. A la mañana siguiente me suplicaba literalmente otra ronda mientras me entregaba las joyas de la familia. Un espectáculo patético, te lo digo yo. | Todos evitaban a esa zorra por su mal genio, pero yo era distinto. La traté tan duro toda la noche que le enseñé quién era su verdadero amo. La convertí en una yegüita mansa. | Los magos son una panda de bichos raros de los que no te puedes fiar. ¿Alguna vez has visto a uno de esos cobardes acostarse con una mujer? Dicen que tienen que seguir vírgenes para conservar sus poderes místicos, ¿no? Pues yo pienso distinto. Seguro que secuestran yeguas cada noche para satisfacer sus deseos inmundos y chuparles la fuerza vital. Igual que esos malditos Necrosavantes. ¿Que si lo he visto con mis propios ojos? Bueno, ¿tú has visto a un dios con tus propios ojos antes de rezarle? | ¿Qué haré cuando me retire? {Me casaré con una mujer decente con el oro que he ahorrado, tendré unos cuantos hijos y moriré en una cama como un plebeyo | Encontraré un rival de verdad en el campo de batalla y caeré con gloria tras un combate sangriento | Le daré un buen golpe a ese capitán de ahí que nos mira con esa cara de amargado | Abriré una pequeña taberna en la frontera norte y desplumaré a vagabundos como nosotros con el dinero de la bebida | ¿Quizá me una a un monasterio sin nombre, me rape la cabeza y viva mis días en paz sin derramar sangre? Es broma, por supuesto | Olvídate del retiro, haz algo primero con esta cena de mierda. ¿Qué demonios es esto? ¡Huele a mierda de Trol!} | ¿Sabes qué encontré en el bolsillo de un goblin al que maté la última vez? Un collar hecho de dedos humanos y un mechón de pelo. ¿Esas mierdas de verdad se hacen regalos entre ellas? Maldita sea, hasta esos monstruos inmundos juegan al romance. | Este plato está hecho con la receta secreta de mi madre. A los hombres de mi aldea les gustaba tanto que la visitaban cada noche hasta muy tarde. ¿Mi padre? Nunca vi al bastardo. Seguramente algún pedazo de mierda que abandonó a su mujer y a su hijo. ¿Que la comida huele a puta basura? ¡Eso será porque no te has lavado ese culo mugriento, vete a la mierda! | ¿Qué dijo el jefe cuando nos reclutó? ¿Que seríamos una compañía como una familia? Claro, quizá tengamos padres y madres distintos, pero todos somos hermanos, ¿no? Así que cuando ustedes, bastardos, estiren la pata, me quedaré con su equipo. ¿Qué, quieres mis botas? Entonces intenta degollarme esta noche. Pero ten cuidado, tengo la mala costumbre de agitarme en sueños. ¡Puede que te arranque los dedos de un mordisco antes! | Mi vida empezó a irse a la mierda por el juego. Perdí en un solo día todo lo que había ganado. Y ahora me gano la vida matando gente con ustedes, miserables desgraciados. Y luego seguramente me lleve ese dinero de vuelta a la casa de apuestas. Qué maldita vida es esta. | Este licor sabe tan asqueroso como meados de caballo. Pero de no ser por esto, me habría vuelto loco hace mucho. Es la única magia que nos queda para conservar la humanidad intacta. ¿Que si he probado los meados de caballo? Bueno, he probado los de tu madre, ¡y se parecen bastante!}%SPEECH_OFF%%randombrother% hablaba animadamente frente a la hoguera, y los hombres reían o lo abucheaban. Decidiste quedarte con los muchachos hasta que la comida estuvo lista.}"
    }
    // context: fantasy_monster_encounter_13_event.create.m.Screens.push().Options.Text
    {
        en = "Ha, funny"
        es = "Ja, qué gracioso"
    }
    // context: fantasy_monster_encounter_13_event.create.m.Screens.push().start.bro.worsenMood()
    {
        en = "Was feeling worse"
        es = "Se sentía peor"
    }
    // context: fantasy_monster_encounter_13_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_26.png[/img]{%hedgeknight1% is yelling and swearing. Perhaps there was a problem with the medicine I purchased from the merchant yesterday. The medicine certainly seems to be effective. However, it looked very different from the effect %hedgeknight1% boasted about yesterday. %hedgeknight1% had lost all the hair on his body and looked like an ugly Alp. The members burst out laughing when they saw %hedgeknight1%'s misfortune. If one person is unhappy and everyone is happy, that's it. | When you went to the place where the members were noisily gathered, you noticed %hedgeknight1% acting like an asshole again.%SPEECH_ON%Well guys, this time I'm absolutely certain I'll succeed, so make sure to bet on my success. Is everyone ready? Let's get started.%SPEECH_OFF%%hedgeknight1% immediately shouted, ignited several swords and started juggling them. But soon after, he lost his balance and dropped the flaming daggers, then began rolling around on the ground, screaming like a banshee. Fortunately, he did not die and brought great enjoyment to the audience. It was a fantastic performance. | It seems like the members are playing a drinking game. Boastful %hedgeknight1%, full of bravado, shouted.%SPEECH_ON%Hey guys, I've never been drunk in my entire life!%SPEECH_OFF%He drank hard liquor by the whole barrel then let out a thunderous roar and began emptying everything from his stomach. His resounding noise and appearance were reminiscent of a dragon. The members burst into laughter as they witnessed the Vomit Dragon.}"
        es = "[img]gfx/ui/events/event_26.png[/img]{%hedgeknight1% grita y maldice. Quizá hubo algún problema con la medicina que le compraste ayer al mercader. Desde luego, la medicina parece hacer efecto. Sin embargo, el efecto es muy distinto del que %hedgeknight1% presumía ayer. %hedgeknight1% ha perdido todo el pelo del cuerpo y parece un Alp feo. Los hombres estallaron en carcajadas al ver la desgracia de %hedgeknight1%. Si uno es infeliz y todos los demás felices, no hay más que hablar. | Cuando fuiste a donde los hombres estaban reunidos alborotando, viste que %hedgeknight1% volvía a hacer el imbécil.%SPEECH_ON%Bueno, chicos, esta vez estoy completamente seguro de que lo lograré, así que apuesten por mi éxito. ¿Todos listos? Empecemos.%SPEECH_OFF%%hedgeknight1% gritó de inmediato, prendió fuego a varias espadas y empezó a hacer malabares con ellas. Pero poco después perdió el equilibrio, dejó caer las dagas en llamas y empezó a rodar por el suelo, chillando como una banshee. Por suerte no murió y le dio una gran alegría al público. Fue una actuación fantástica. | Parece que los hombres juegan a beber. El fanfarrón de %hedgeknight1%, lleno de bravuconería, gritó.%SPEECH_ON%¡Eh, chicos, yo no me he emborrachado en toda mi vida!%SPEECH_OFF%Se bebió un barril entero de licor fuerte, luego soltó un rugido atronador y empezó a vaciar todo el estómago. El estruendo y su aspecto recordaban a un dragón. Los hombres estallaron en carcajadas al presenciar al Dragón Vomitador.}"
    }
    // en = "<bro:str> suffers <injury:str>"
    // en base_es
    // FILE: scripts\events\events\fantasy_monster_encounter_14_event.nut
    // context: fantasy_monster_encounter_14_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_43.png[/img]{You heard rumors that the {village people | girls | women | children} in the town you previously visited were brutally murdered. Some people seem to believe that it was done by your mercenary group, an external force. Such misunderstandings and bad reputations are common for mercenary groups. You recalled a few members acting suspiciously but soon dismissed the thought.}"
        es = "[img]gfx/ui/events/event_43.png[/img]{Oíste rumores de un brutal asesinato de {aldeanos | muchachas | mujeres | niños} en el pueblo que visitaste antes. Algunos parecen creer que fue cosa de tu grupo de mercenarios, una fuerza externa. Esos malentendidos y la mala fama son comunes entre los grupos de mercenarios. Recordaste a algunos hombres comportándose de forma sospechosa, pero pronto apartaste la idea.}"
    }
    // context: fantasy_monster_encounter_14_event.create.m.Screens.push().Options.Text
    {
        en = "%hedgeknight1% has nothing to do with this, and that's not our business."
        es = "%hedgeknight1% no tiene nada que ver con esto, y no es asunto nuestro."
    }
    // context: fantasy_monster_encounter_14_event.create.m.Screens.push().Options.Text
    {
        en = "%hedgeknight1% may have something to do with it, but that's none our business."
        es = "Puede que %hedgeknight1% tenga algo que ver, pero no es asunto nuestro."
    }
    // context: fantasy_monster_encounter_14_event.create.m.Screens.push().Options.getResult._event.m.HedgeKnight1.improveMood()
    {
        en = "Some stats permanently increased"
        es = "Algunos atributos aumentaron de forma permanente"
    }
    // en = "We march on."
    // en base_es
    // context: fantasy_monster_encounter_14_event.create.m.Screens.push().Options.getResult.List.push().text
    {
        // text = _event.m.HedgeKnight1.getName() + "\'s melee skills, ranged skills, initiative and bravery +2."
        mode = "pattern"
        en = "<name:str>'s melee skills, ranged skills, initiative and bravery +2."
        es = "Habilidad cuerpo a cuerpo, Habilidad a distancia, Iniciativa y Resolución de <name> +2."
    }
    // FILE: scripts\events\events\fantasy_monster_encounter_15_event.nut
    // context: fantasy_monster_encounter_15_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_96.png[/img]During a rest, %hedgeknight1% and %hedgeknight2% step into a clearing to spar and sharpen their combat skills. Looking to pass the time, the other brothers gather around and begin placing bets on the outcome. What starts as a light warm-up steadily grows rougher, soon escalating into a fierce bout that looks no different from real combat. At this rate, one of them is bound to get seriously hurt."
        es = "[img]gfx/ui/events/event_96.png[/img]Durante un descanso, %hedgeknight1% y %hedgeknight2% salen a un claro para entrenar y afinar sus habilidades de combate. Con ganas de pasar el rato, los demás hermanos se reúnen alrededor y empiezan a apostar por el resultado. Lo que arranca como un calentamiento ligero se vuelve cada vez más brusco y pronto deriva en una pelea feroz que en nada se distingue de un combate real. A este paso, uno de los dos acabará malherido."
    }
    // context: fantasy_monster_encounter_15_event.create.m.Screens.push().Options.Text
    {
        en = "Watch the sparring match to the end."
        es = "Ver el combate de entrenamiento hasta el final."
    }
    // context: fantasy_monster_encounter_15_event.create.m.Screens.push().Options.Text
    {
        en = "Break up the sparring match."
        es = "Interrumpir el combate de entrenamiento."
    }
    // context: fantasy_monster_encounter_15_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_65.png[/img]The breathless exchange between the two finally comes to an end. Fortunately, no one is gravely injured. A few brothers who lost their bets grumble under their breath, yet everyone applauds the thrilling bout. The two fighters step back with satisfied grins."
        es = "[img]gfx/ui/events/event_65.png[/img]El trepidante intercambio de golpes entre los dos llega por fin a su término. Por suerte, nadie ha salido herido de gravedad. Unos cuantos hermanos que han perdido sus apuestas refunfuñan por lo bajo, pero todos aplauden el emocionante combate. Los dos luchadores se retiran con una sonrisa satisfecha."
    }
    // context: fantasy_monster_encounter_15_event.create.m.Screens.push().Options.Text
    {
        en = "Well fought!"
        es = "¡Bien luchado!"
    }
    // context: fantasy_monster_encounter_15_event.create.m.Screens.push().start.bro.improveMood()
    {
        en = "Enjoyed a good match"
        es = "Disfrutó de un buen combate"
    }
    // context: fantasy_monster_encounter_15_event.create.m.Screens.push().start.List.push().text
    {
        // text = winner.getName() + " gains +1 to all stats."
        mode = "pattern"
        en = "<name:str> gains +1 to all stats."
        es = "<name> obtiene +1 a todos los atributos."
    }
    // en = "<bro:str> suffers <injury:str>"
    // en base_es
    // en = "<student:str> suffers light wounds"
    // en base_es
    // context: fantasy_monster_encounter_15_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_87.png[/img]The overheated sparring match ultimately descends into tragedy. A final blow laced with lethal intent inflicts a mortal wound, and the defeated fighter collapses in a pool of blood, never to rise again."
        es = "[img]gfx/ui/events/event_87.png[/img]El combate de entrenamiento, demasiado acalorado, acaba en tragedia. Un último golpe cargado de intención asesina abre una herida mortal, y el luchador derrotado se desploma en un charco de sangre para no volver a levantarse."
    }
    // context: fantasy_monster_encounter_15_event.create.m.Screens.push().Options.Text
    {
        en = "Damn it..."
        es = "Maldita sea..."
    }
    // context: fantasy_monster_encounter_15_event.create.m.Screens.push().start.List.push().text
    {
        // text = winner.getName() + " gains +3 to all stats."
        mode = "pattern"
        en = "<name:str> gains +3 to all stats."
        es = "<name> obtiene +3 a todos los atributos."
    }
    // context: fantasy_monster_encounter_15_event.create.m.Screens.push().start.fallen.KilledBy
    {
        // KilledBy = "Killed by " + winner.getName(),
        mode = "pattern"
        en = "Killed by <winner:str>"
        es = "Muerto a manos de <winner>"
    }
    // context: fantasy_monster_encounter_15_event.create.m.Screens.push().start.List.push().text
    {
        // text = loser.getName() + " is dead."
        mode = "pattern"
        en = "<name:str> is dead."
        es = "<name> ha muerto."
    }
    // context: fantasy_monster_encounter_15_event.onPrepareVariables._vars.push()
    // en = "hedgeknight2"  // clave de variable de plantilla
    // context: fantasy_monster_encounter_15_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_92.png[/img]{While resting in a nearby village, %hedgeknight1% and several like-minded brothers performed for the villagers. Fortunately, the performance of these art-loving friends was well received by the village people. The villagers rewarded the great performance.}"
        es = "[img]gfx/ui/events/event_92.png[/img]{Mientras descansaban en un pueblo cercano, %hedgeknight1% y varios hermanos de ideas afines dieron una función para los aldeanos. Por suerte, la actuación de estos amantes del arte fue bien recibida por la gente del pueblo. Los aldeanos recompensaron la gran actuación.}"
    }
    // context: fantasy_monster_encounter_15_event.create.m.Screens.push().Options.Text
    {
        en = "These guys have talent."
        es = "Estos tipos tienen talento."
    }
    // context: fantasy_monster_encounter_15_event.create.m.Screens.push().start.List.push().text
    {
        // text = "You gain " + xxmoney + " crowns"
        mode = "pattern"
        en = "You gain <money:int> crowns"
        es = "Ganas <money> coronas"
    }
    // context: fantasy_monster_encounter_15_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_65.png[/img]{As the performance neared its crescendo, %hedgeknight1% became excited and shouted loudly to the crowd.%SPEECH_ON%Ladies and gentlemen, this is not the end. Highlight of today's performance! The most dangerous stunt in the world! To be, or not to be, that is the question!%SPEECH_OFF%}"
        es = "[img]gfx/ui/events/event_65.png[/img]{Cuando la función se acercaba a su clímax, %hedgeknight1% se emocionó y gritó al público.%SPEECH_ON%¡Damas y caballeros, esto no es el final! ¡El plato fuerte de la función de hoy! ¡La acrobacia más peligrosa del mundo! ¡Ser o no ser, esa es la cuestión!%SPEECH_OFF%}"
    }
    // context: fantasy_monster_encounter_15_event.create.m.Screens.push().Options.Text
    {
        en = "Sounds fun. Go ahead!"
        es = "Suena divertido. ¡Adelante!"
    }
    // context: fantasy_monster_encounter_15_event.create.m.Screens.push().Options.Text
    {
        en = "Hey, stop being dangerous! It's an order!"
        es = "¡Eh, basta de peligros! ¡Es una orden!"
    }
    // context: fantasy_monster_encounter_15_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_85.png[/img]{%hedgeknight1%'s life-threatening performance began with people cheering. When the performance that made the audience very nervous ended successfully, thunderous cheers and applause erupted.}"
        es = "[img]gfx/ui/events/event_85.png[/img]{La arriesgada actuación de %hedgeknight1% comenzó entre vítores. Cuando el número, que tuvo al público con el alma en vilo, terminó con éxito, estallaron vítores y aplausos atronadores.}"
    }
    // context: fantasy_monster_encounter_15_event.create.m.Screens.push().Options.Text
    {
        en = "You're the best!"
        es = "¡Eres el mejor!"
    }
    // context: fantasy_monster_encounter_15_event.create.m.Screens.push().start.List.push().text
    {
        // text = _event.m.HedgeKnight1.getName() + "\'s all stats increased by +3"
        mode = "pattern"
        en = "<name:str>'s all stats increased by +3"
        es = "Todos los atributos de <name> aumentan en +3"
    }
    // context: fantasy_monster_encounter_15_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_12.png[/img]{%hedgeknight1%'s life-threatening performance began with people cheering. %hedgeknight1%'s close performance ended in disaster when he lost his balance and fell. People screamed in horror at the tragic ending of the performance.}"
        es = "[img]gfx/ui/events/event_12.png[/img]{La arriesgada actuación de %hedgeknight1% comenzó entre vítores. El número de %hedgeknight1% acabó en desastre cuando perdió el equilibrio y cayó. La gente gritó horrorizada ante el trágico final de la función.}"
    }
    // context: fantasy_monster_encounter_15_event.create.m.Screens.push().Options.Text
    {
        en = "No!"
        es = "¡No!"
    }
    // context: fantasy_monster_encounter_15_event.create.m.Screens.push().start.fallen.KilledBy
    {
        en = "Died recklessly"
        es = "Murió por imprudencia"
    }
    // FILE: scripts\events\events\fantasy_monster_encounter_16_event.nut
    // context: fantasy_monster_encounter_16_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_158.png[/img]{You come across a group of {refugees | mercenaries | militias | merchants | peasants | soldiers | people}. Both sides were tense for a moment, but soon confirmed that there was no hostility between them.%SPEECH_ON%{Hey, mercenaries. Is your income okay these days? Let's share a little about each of our lives. | Greetings. We come from the {east | west | north | south}. The {Barbarians | Orcs | Goblins | Bandits} have been raiding recently and we have been fleeing from their attacks. How have things been on your end? Any good news to share?}%SPEECH_OFF%You talked to them for a while, sharing information. After the conversation, they said they found your information useful and gave you some food.}"
        es = "[img]gfx/ui/events/event_158.png[/img]{Te topas con un grupo de {refugiados | mercenarios | milicianos | mercaderes | campesinos | soldados | personas}. Ambos bandos se tensaron un momento, pero pronto confirmaron que no había hostilidad entre ellos.%SPEECH_ON%{Eh, mercenarios. ¿Qué tal van los ingresos últimamente? Compartamos un poco de nuestras vidas. | Saludos. Venimos del {este | oeste | norte | sur}. Los {bárbaros | orcos | goblins | bandidos} han estado saqueando últimamente y hemos huido de sus ataques. ¿Cómo les ha ido a ustedes? ¿Alguna buena noticia que compartir?}%SPEECH_OFF%Hablaste un rato con ellos e intercambiaron información. Tras la conversación, dijeron que tu información les había sido útil y te dieron algo de comida.}"
    }
    // context: fantasy_monster_encounter_16_event.create.m.Screens.push().Options.Text
    {
        en = "Farewell"
        es = "Adiós"
    }
    // en = "You gain <item:str>"
    // en base_es
    // FILE: scripts\events\events\fantasy_monster_encounter_17_event.nut
    // context: fantasy_monster_encounter_17_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_43.png[/img]{A group of armed individuals has gathered. Upon discovering your mercenary band, they eye you with tense expressions. Judging by their meager armament and unsteady stances, they don't seem like seasoned bandits. A man who appears to be their representative steps forward and addresses you.%SPEECH_ON%We are those who have risen for justice and equality in this land. Since we have risen up against the greed and discrimination of the nobles, we hope that you will also share 1000 crowns in our cause. Should you refuse, we will judge you in accordance with our cause.%SPEECH_OFF%You could infer from the yellow flags they carried that they were recently formed peasant rebel forces. Known as bandits who seize the wealth of the rich and nobility to distribute it freely among the poor, they have gained significant popularity among the common folk. However, upon encountering them firsthand, things seemed quite different from the stories you had heard}"
        es = "[img]gfx/ui/events/event_43.png[/img]{Un grupo de individuos armados se ha reunido. Al descubrir a tu banda de mercenarios, los observan con expresión tensa. A juzgar por su escaso armamento y su postura insegura, no parecen bandidos curtidos. Un hombre que parece su representante da un paso al frente y se dirige a ti.%SPEECH_ON%Somos quienes nos hemos alzado por la justicia y la igualdad en esta tierra. Puesto que nos hemos levantado contra la codicia y la discriminación de los nobles, esperamos que ustedes también aporten 1000 coronas a nuestra causa. Si se niegan, los juzgaremos conforme a nuestra causa.%SPEECH_OFF%Por las banderas amarillas que portaban dedujiste que eran fuerzas rebeldes campesinas de reciente formación. Conocidos como bandidos que arrebatan la riqueza a los ricos y a la nobleza para repartirla entre los pobres, han ganado bastante popularidad entre la gente común. Sin embargo, al encontrarlos en persona, las cosas parecían muy distintas de las historias que habías oído.}"
    }
    // en = "Event"
    // en = "Victory"
    // en base_es
    // en = "Defeat"
    // en base_es
    // context: fantasy_monster_encounter_17_event.create.m.Screens.push().Options.Text
    {
        en = "I will accept your request"
        es = "Acepto su petición"
    }
    // context: fantasy_monster_encounter_17_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_22.png[/img]{You emerged victorious in the battle. One dying rebel, amidst his last breaths, cursed that this wouldn't be the end and that his brethren would surely seek vengeance. %randombrother% put an end to his suffering.}"
        es = "[img]gfx/ui/events/event_22.png[/img]{Saliste victorioso de la batalla. Un rebelde moribundo, en su último aliento, maldijo diciendo que esto no acabaría aquí y que sus hermanos buscarían venganza. %randombrother% puso fin a su sufrimiento.}"
    }
    // context: fantasy_monster_encounter_17_event.create.m.Screens.push().Options.Text
    {
        en = "You should have chosen your opponent more wisely"
        es = "Deberían haber elegido mejor a su rival"
    }
    // context: fantasy_monster_encounter_17_event.create.m.Screens.push().start.List.push().text
    {
        // text = "You gain " + xxmoney + " gold"
        mode = "pattern"
        en = "You gain <money:int> gold"
        es = "Ganas <money> coronas"
    }
    // context: fantasy_monster_encounter_17_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_88.png[/img]{You were defeated in battle and barely managed to escape with your life.}"
        es = "[img]gfx/ui/events/event_88.png[/img]{Fuiste derrotado en la batalla y apenas lograste escapar con vida.}"
    }
    // en = "Damn it!"
    // en base_es
    // FILE: scripts\events\events\fantasy_monster_encounter_18_event.nut
    // context: fantasy_monster_encounter_18_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_05.png[/img]{A {man | woman} with a shabby appearance came to visit.%SPEECH_ON%Hello, mercenaries. Don't you need a girl? I will sell my daughter for a good price. My daughter is smart and will do anything you tell her. Anything.%SPEECH_OFF%}"
        es = "[img]gfx/ui/events/event_05.png[/img]{{Un hombre | Una mujer} de aspecto andrajoso vino a visitarte.%SPEECH_ON%Hola, mercenarios. ¿No necesitan una chica? Les vendo a mi hija por un buen precio. Mi hija es lista y hará todo lo que le digan. Todo.%SPEECH_OFF%}"
    }
    // context: fantasy_monster_encounter_18_event.create.m.Screens.push().Options.Text
    {
        en = "You're a pimp who sells your daughter. Get the hell out."
        es = "Vendes a tu propia hija como un proxeneta. Lárgate de aquí."
    }
    // context: fantasy_monster_encounter_18_event.create.m.Screens.push().Options.Text
    {
        en = "Cut off the neck."
        es = "Córtale el cuello."
    }
    // en = "B1"
    // context: fantasy_monster_encounter_18_event.create.m.Screens.push().Options.getResult
    // en = "B2"  // identificador de pantalla del evento
    // context: fantasy_monster_encounter_18_event.create.m.Screens.push().Options.Text
    {
        en = "Buy her for 10 crowns."
        es = "Comprarla por 10 coronas."
    }
    // context: fantasy_monster_encounter_18_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_05.png[/img]{You cut off the head of a scum who tried to sell their daughter. Leaving the crying girl behind, you signaled the team to start. Only time will reveal whether your actions will be her salvation or a source of resentment.}"
        es = "[img]gfx/ui/events/event_05.png[/img]{Le cortaste la cabeza a la escoria que intentaba vender a su hija. Dejando atrás a la niña llorando, hiciste una señal al grupo para partir. Solo el tiempo dirá si tu acto fue su salvación o una fuente de rencor.}"
    }
    // context: fantasy_monster_encounter_18_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_05.png[/img]{You cut off the head of a scum who tried to sell his daughter. Even though her parents died before her eyes, she remained unfazed as you cleaned the bloody blade. As you turned your back and were about to leave, she asked you a favor.%SPEECH_ON%Please take me with you. Now I have nowhere to turn. I will do whatever you ask of me.%SPEECH_OFF%You turned around with a blank expression, but she followed you recklessly. You don't know what she's thinking, but it's okay to have at least one person to cook and do laundry.}"
        es = "[img]gfx/ui/events/event_05.png[/img]{Le cortaste la cabeza a la escoria que intentaba vender a su hija. Aunque acababa de ver morir a su familia ante sus ojos, ella permaneció impasible mientras limpiabas la hoja ensangrentada. Cuando te diste la vuelta para marcharte, te pidió un favor.%SPEECH_ON%Por favor, llévame contigo. Ya no tengo adónde ir. Haré lo que me pidas.%SPEECH_OFF%Te volviste con el rostro inexpresivo, pero ella te siguió sin pensarlo. No sabes qué piensa, pero no viene mal tener al menos a alguien que cocine y lave la ropa.}"
    }
    // context: fantasy_monster_encounter_18_event.create.m.Screens.push().Options.Text
    {
        en = "You will have to learn how to cook, do laundry, and use a sword."
        es = "Tendrás que aprender a cocinar, lavar la ropa y usar una espada."
    }
    // context: fantasy_monster_encounter_18_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_05.png[/img]{You see the girl crying in despair over the fact that she was sold, and you tell her what to do from now on.}"
        es = "[img]gfx/ui/events/event_05.png[/img]{Ves a la niña llorando desesperada por haber sido vendida y le dices qué hacer de ahora en adelante.}"
    }
    // FILE: scripts\events\events\fantasy_monster_encounter_19_event.nut
    // context: fantasy_monster_encounter_19_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_76.png[/img]{A man wearing a black hood appears in front of you. His face was invisible and he was like a shadow. Soon he spoke in a voice that seemed not of this world.%SPEECH_ON%Your reputation has reached its peak and this is your reward.%SPEECH_OFF%The man disappeared like smoke, leaving behind the medicine. This is truly strange.}"
        es = "[img]gfx/ui/events/event_76.png[/img]{Un hombre con capucha negra aparece ante ti. No se le veía el rostro y era como una sombra. Pronto habló con una voz que no parecía de este mundo.%SPEECH_ON%Tu reputación ha alcanzado su cumbre y esta es tu recompensa.%SPEECH_OFF%El hombre se desvaneció como humo, dejando tras de sí la medicina. Realmente extraño.}"
    }
    // context: fantasy_monster_encounter_19_event.create.m.Screens.push().Options.Text
    {
        en = "What was that just now?"
        es = "¿Qué fue eso?"
    }
    // en = "You gain <item:str>"
    // en base_es
    // FILE: scripts\events\events\fantasy_monster_encounter_1_event.nut
    // context: fantasy_monster_encounter_1_event.create.m.Title
    {
        en = "Entering the city..."
        es = "Entrando en la ciudad..."
    }
    // context: fantasy_monster_encounter_1_event.create.m.Screens.push().ID
    // en = "A1"  // identificador de pantalla del evento
    // context: fantasy_monster_encounter_1_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_31.png[/img]The landscape of a massive city unfolds before your eyes. Once nothing more than a small town on the outskirts, this place has now reborn into a metropolis where numerous races live together in harmony. On the streets, countless diverse non-human pedestrians walk freely, and shops sell rare magic tools and exotic armaments. Here, there are neither noble banners nor greedy tax collectors. This free city is a true land of opportunity.\n\nToday, the core of all economy and prosperity that drives this city is none other than portal magic. Through instability-opened portals, diverse beings from all kinds of worlds crossed over into this land, and among them, it is full of dangerous and hostile entities that refuse dialogue. Eliminating them and securing mysterious loot, that is the massive source of income for this city revolving around the Adventurer Guild and the secret to maintaining peace with the surrounding noble estates.\n\nThose who can fight well and aim for a fortune are flocking to the Adventurer Guild. You closely watch the guild's request board covered in countless bounty posters, marking the subjugation locations on the map that could make money, yet are not too dangerous and relatively close."
        es = "[img]gfx/ui/events/event_31.png[/img]El paisaje de una ciudad inmensa se despliega ante tus ojos. Lo que antaño no era más que un pueblecito en las afueras ha renacido como una metrópolis donde numerosas razas conviven en armonía. Por las calles pasean libremente incontables transeúntes no humanos de lo más diverso, y las tiendas venden raros instrumentos mágicos y armamento exótico. Aquí no hay estandartes nobles ni codiciosos recaudadores de impuestos. Esta ciudad libre es una auténtica tierra de oportunidades.\n\nHoy, el núcleo de toda la economía y la prosperidad que mueve esta ciudad no es otro que la magia de portales. A través de portales abiertos por la inestabilidad, seres de toda clase de mundos han cruzado a esta tierra, y entre ellos abundan las entidades peligrosas y hostiles que rechazan el diálogo. Eliminarlas y hacerse con misterioso botín: esa es la gran fuente de ingresos de esta ciudad, que gira en torno al Gremio de Aventureros, y el secreto para mantener la paz con las haciendas nobles de los alrededores.\n\nQuienes saben pelear y aspiran a hacer fortuna acuden en masa al Gremio de Aventureros. Examinas con atención el tablón de encargos del gremio, cubierto de incontables carteles de recompensa, y marcas en el mapa los lugares de exterminio que podrían dar dinero sin ser demasiado peligrosos y que quedan relativamente cerca."
    }
    // context: fantasy_monster_encounter_1_event.create.m.Screens.push().Options.Text
    {
        en = "I smell money."
        es = "Huelo dinero."
    }
    // en = "A2"
    // context: fantasy_monster_encounter_1_event.create.m.Screens.push().start.List.push().text
    {
        en = "3 Bounty Grounds have been revealed on the map. Clearing 2 of them unlocks special legendary locations with higher difficulty and rarer rewards."
        es = "Se han revelado 3 zonas de recompensa en el mapa. Limpiar 2 de ellas desbloquea lugares legendarios especiales con mayor dificultad y recompensas más raras."
    }
    // context: fantasy_monster_encounter_1_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_146.png[/img]Since portal magic was used, the landscape of this world has changed. It was a blessing, but also a curse. Although we became able to go anywhere using portal magic, conversely, beings from other worlds began crossing over into this place. Warriors who never dismount, blood-sucking vampires, man-eating ogres, toads larger than an adult male, fire-breathing dragons... beings from stories have appeared in reality.\n\nActivating the [color=#04c949]Fantasy Events[/color] provides a few additional events that will make your journey more interesting. This choice cannot be changed, so please decide carefully."
        es = "[img]gfx/ui/events/event_146.png[/img]Desde que se usó la magia de portales, el paisaje de este mundo ha cambiado. Fue una bendición, pero también una maldición. Aunque ahora podemos ir a cualquier parte con la magia de portales, a cambio los seres de otros mundos empezaron a cruzar hacia aquí. Guerreros que nunca desmontan, vampiros chupasangres, ogros devoradores de hombres, sapos más grandes que un hombre adulto, dragones que escupen fuego... los seres de los cuentos han aparecido en la realidad.\n\nActivar los [color=#04c949]eventos de fantasía[/color] añade unos cuantos eventos adicionales que harán tu viaje más interesante. Esta elección no se puede cambiar, así que decide con cuidado."
    }
    // context: fantasy_monster_encounter_1_event.create.m.Screens.push().Options.Text
    {
        en = "Interesting [color=#04c949](Enable Fantasy Events)[/color]"
        es = "Interesante [color=#04c949](activar eventos de fantasía)[/color]"
    }
    // context: fantasy_monster_encounter_1_event.create.m.Screens.push().Options.getResult._event.m.Result
    {
        en = "Fantasy Events is activated."
        es = "Los eventos de fantasía están activados."
    }
    // context: fantasy_monster_encounter_1_event.create.m.Screens.push().Options.getResult._event.m.Result
    {
        en = "The Fantasy Events is activated."
        es = "Los eventos de fantasía están activados."
    }
    // context: fantasy_monster_encounter_1_event.create.m.Screens.push().Options.getResult
    // en = "A3"  // identificador de pantalla del evento
    // context: fantasy_monster_encounter_1_event.create.m.Screens.push().Options.Text
    {
        en = "Not interesting [color=#04c949](Disable Fantasy Events)[/color]"
        es = "No me interesa [color=#04c949](desactivar eventos de fantasía)[/color]"
    }
    // context: fantasy_monster_encounter_1_event.create.m.Screens.push().Options.getResult._event.m.Result
    {
        en = "Fantasy Events is deactivated."
        es = "Los eventos de fantasía están desactivados."
    }
    // context: fantasy_monster_encounter_1_event.create.m.Screens.push().Options.getResult._event.m.Result
    {
        en = "The Fantasy Events is deactivated."
        es = "Los eventos de fantasía están desactivados."
    }
    // context: fantasy_monster_encounter_1_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_60.png[/img]Occasionally, uncontrolled portal magic brings various threats to this world. Otherworldly beings and foreign armies have crossed through abandoned portals, ravaging the land. Rumors say that several bandit gangs have allied with them, waging a campaign of murder and pillage. Fantasy Town has placed bounties on their heads, yet even seasoned soldiers are reluctant to hunt them down.\n\nEnabling [color=#04c949]Unknown Foes[/color] will cause dangerous roaming parties to appear on the world map. Defeating them and visiting Fantasy Town will automatically pay out the bounty reward. Defeated roaming parties will respawn when the bounty is collected and grow stronger as the game progresses. This choice cannot be changed, so please decide carefully."
        es = "[img]gfx/ui/events/event_60.png[/img]De vez en cuando, la magia de portales descontrolada trae diversas amenazas a este mundo. Seres de otros mundos y ejércitos extranjeros han cruzado por portales abandonados y asolan estas tierras. Se rumorea que varias bandas de bandidos se han aliado con ellos en una campaña de asesinatos y pillaje. Ciudad Fantasía ha puesto precio a sus cabezas, pero hasta los soldados más curtidos se resisten a darles caza.\n\nActivar los [color=#04c949]enemigos desconocidos[/color] hará que aparezcan peligrosos grupos errantes en el mapa del mundo. Si los derrotas y visitas Ciudad Fantasía, cobrarás la recompensa automáticamente. Los grupos errantes derrotados reaparecerán cuando se cobre la recompensa y se harán más fuertes a medida que avance la partida. Esta elección no se puede cambiar, así que decide con cuidado."
    }
    // context: fantasy_monster_encounter_1_event.create.m.Screens.push().Options.Text
    {
        en = "Interesting [color=#04c949](Enable Unknown Foes)[/color]"
        es = "Interesante [color=#04c949](activar enemigos desconocidos)[/color]"
    }
    // context: fantasy_monster_encounter_1_event.create.m.Screens.push().Options.getResult._event.m.Result
    {
        en = "Unknown Foes is activated."
        es = "Los enemigos desconocidos están activados."
    }
    // context: fantasy_monster_encounter_1_event.create.m.Screens.push().Options.getResult
    // en = "A4"  // identificador de pantalla del evento
    // context: fantasy_monster_encounter_1_event.create.m.Screens.push().Options.Text
    {
        en = "Not interesting [color=#04c949](Disable Unknown Foes)[/color]"
        es = "No me interesa [color=#04c949](desactivar enemigos desconocidos)[/color]"
    }
    // context: fantasy_monster_encounter_1_event.create.m.Screens.push().Options.getResult._event.m.Result
    {
        en = "Unknown Foes is deactivated."
        es = "Los enemigos desconocidos están desactivados."
    }
    // context: fantasy_monster_encounter_1_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_01.png[/img]Visit 'Grand Bazaar', which is open day and night, to browse a variety of items. You can also entrust the repair of equipment damaged in battle. At 'Magic Shop', you can diversely customize your appearance using mysterious tools. If you want a dangerous and challenging way to earn money by risking your life, head to 'Adventurer's Guild' without hesitation. Now, it is time to explore the town in earnest."
        es = "[img]gfx/ui/events/event_01.png[/img]Visita el «Gran Bazar», abierto día y noche, para curiosear entre una gran variedad de artículos. También puedes encargar allí la reparación del equipo dañado en combate. En la «Tienda de magia» puedes personalizar tu aspecto de mil formas con instrumentos misteriosos. Si buscas una forma peligrosa y desafiante de ganar dinero arriesgando la vida, dirígete sin dudar al «Gremio de Aventureros». Ahora es momento de explorar el pueblo en serio."
    }
    // context: fantasy_monster_encounter_1_event.create.m.Screens.push().Options.Text
    {
        en = "Where to visit first?"
        es = "¿Adónde ir primero?"
    }
    // FILE: scripts\events\events\fantasy_monster_encounter_20_event.nut
    // context: fantasy_monster_encounter_20_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_06.png[/img]{You and a few of your comrades were at a tavern in casual attire when you heard a {villager | vagabond | brawler | drunkard} at a nearby table mention the name of your mercenary group.%SPEECH_ON%%companyname%? What a {shit name | scum}? When it comes to real mercenary groups, it's gotta be %mname%!%SPEECH_OFF%You had no intention of reacting to such trivial gossip, but %hedgeknight1%, who is always quick to anger, couldn't hold back this time either.%SPEECH_ON%{Hey, if you keep flapping your damn mouth, you'll be begging for a fist to your face. Got it? | Keep yapping like that, and you'll find yourself face-first in the dirt. | Damn motherfucker, are you itching to get hit?}%SPEECH_OFF%In an instant, a fight broke out. Luckily, no one died and it didn't lead to any major problems, but you're fed up with these unexpected situations.}"
        es = "[img]gfx/ui/events/event_06.png[/img]{Tú y unos cuantos camaradas estaban en una taberna vestidos de paisano cuando oyeron a un {aldeano | vagabundo | pendenciero | borracho} de una mesa cercana mencionar el nombre de tu grupo de mercenarios.%SPEECH_ON%¿%companyname%? ¡Qué {nombre de mierda | escoria}! Si hablamos de grupos de mercenarios de verdad, ¡tiene que ser %mname%!%SPEECH_OFF%No tenías intención de reaccionar a un chismorreo tan trivial, pero %hedgeknight1%, siempre rápido para enfadarse, tampoco esta vez pudo contenerse.%SPEECH_ON%{Eh, si sigues moviendo esa maldita boca, acabarás suplicando que te parta la cara. ¿Entendido? | Sigue ladrando así y acabarás de bruces en el suelo. | Maldito hijo de puta, ¿tienes ganas de que te peguen?}%SPEECH_OFF%En un instante estalló una pelea. Por suerte nadie murió y la cosa no pasó a mayores, pero estás harto de estos imprevistos.}"
    }
    // context: fantasy_monster_encounter_20_event.create.m.Screens.push().Options.Text
    {
        en = "Damn it, just let me rest quietly."
        es = "Maldita sea, déjenme descansar tranquilo."
    }
    // en = "<bro:str> suffers <injury:str>"
    // en base_es
    // context: fantasy_monster_encounter_20_event.onUpdateScore.mname.push()
    {
        en = "Devil Dogs"
        es = "Perros del Diablo"
    }
    // context: fantasy_monster_encounter_20_event.onUpdateScore.mname.push()
    {
        en = "War Pigs"
        es = "Cerdos de Guerra"
    }
    // context: fantasy_monster_encounter_20_event.onUpdateScore.mname.push()
    {
        en = "Blood Raven"
        es = "Cuervo Sangriento"
    }
    // context: fantasy_monster_encounter_20_event.onUpdateScore.mname.push()
    {
        en = "Band of the Falcon"
        es = "Banda del Halcón"
    }
    // context: fantasy_monster_encounter_20_event.onUpdateScore.mname.push()
    {
        en = "Steel Wolves"
        es = "Lobos de Acero"
    }
    // context: fantasy_monster_encounter_20_event.onUpdateScore.mname.push()
    {
        en = "Lion Company"
        es = "Compañía del León"
    }
    // context: fantasy_monster_encounter_20_event.onUpdateScore.mname.push()
    {
        en = "Chimera Squad"
        es = "Escuadrón Quimera"
    }
    // context: fantasy_monster_encounter_20_event.onUpdateScore.mname.push()
    {
        en = "Blood Union Pack"
        es = "Manada de la Unión de Sangre"
    }
    // context: fantasy_monster_encounter_20_event.onUpdateScore.mname.push()
    {
        en = "Free Merchants Guild"
        es = "Gremio de Mercaderes Libres"
    }
    // context: fantasy_monster_encounter_20_event.onPrepareVariables._vars.push()
    // en = "mname"  // identificador de variable de evento, no se muestra
    // FILE: scripts\events\events\fantasy_monster_encounter_21_event.nut
    // context: fantasy_monster_encounter_21_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_82.png[/img]%hedgeknight1% has settled into %companyname% and is now a veteran brother. It brings to mind when you first hired him. He looked like a hopeless weakling who would never survive as a mercenary, yet through his stubborn grit and resilience, he has remained with you to this day. He may lack natural talent, but his hard work and diligence have carried him this far."
        es = "[img]gfx/ui/events/event_82.png[/img]%hedgeknight1% se ha hecho un sitio en %companyname% y ya es un hermano veterano. Te viene a la memoria el día en que lo contrataste. Parecía un enclenque sin remedio que jamás sobreviviría como mercenario y, sin embargo, a fuerza de tesón y aguante, sigue contigo a día de hoy. Puede que le falte talento natural, pero su esfuerzo y su constancia lo han traído hasta aquí."
    }
    // context: fantasy_monster_encounter_21_event.create.m.Screens.push().Options.Text
    {
        en = "A genius forged through sheer hard work!"
        es = "¡Un genio forjado a base de puro esfuerzo!"
    }
    // en = "Melee Skill"
    // en base_es
    // en = "Ranged Skill"
    // en base_es
    // en = "Melee Defense"
    // en base_es
    // en = "Ranged Defense"
    // en base_es
    // en = "Hitpoints"
    // en base_es
    // context: fantasy_monster_encounter_21_event.create.m.Screens.push().start.statName
    {
        en = "Stamina"
        es = "Fatiga máxima"
    }
    // en = "Initiative"
    // en base_es
    // context: fantasy_monster_encounter_21_event.create.m.Screens.push().start.statName
    {
        en = "Bravery"
        es = "Resolución"
    }
    // context: fantasy_monster_encounter_21_event.create.m.Screens.push().start.List.push().text
    {
        // text = _event.m.HedgeKnight1.getName() + "\'s " + statName + " increases by " + r
        mode = "pattern"
        en = "<name:str>'s <stat:str> increases by <r:int>"
        es = "<name> obtiene +<r> de <stat:t>"
    }
    // context: fantasy_monster_encounter_21_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_05.png[/img]{%hedgeknight1% walks up to you.%SPEECH_ON%I have an important story to tell you, even though it's personal. I heard a rumor that my {sister | childhood friend} who was lost a long time ago is in this village. When we were young, a group of thieves came to our village and I think they kidnapped her and sold her here. I would appreciate it if you could help me find her.%SPEECH_OFF%}"
        es = "[img]gfx/ui/events/event_05.png[/img]{%hedgeknight1% se te acerca.%SPEECH_ON%Tengo algo importante que contarte, aunque es personal. He oído el rumor de que mi {hermana | amiga de la infancia}, desaparecida hace mucho tiempo, está en este pueblo. Cuando éramos jóvenes, una banda de ladrones llegó a nuestra aldea y creo que la secuestraron y la vendieron aquí. Te agradecería que me ayudaras a encontrarla.%SPEECH_OFF%}"
    }
    // context: fantasy_monster_encounter_21_event.create.m.Screens.push().Options.Text
    {
        en = "Sure. Let's find her together."
        es = "Claro. Busquémosla juntos."
    }
    // context: fantasy_monster_encounter_21_event.create.m.Screens.push().Options.Text
    {
        en = "Don't be swayed by rumors"
        es = "No te dejes llevar por rumores"
    }
    // context: fantasy_monster_encounter_21_event.create.m.Screens.push().Options.getResult._event.m.HedgeKnight1.worsenMood()
    {
        en = "Disappointed with the recent decision."
        es = "Decepcionado con la decisión reciente."
    }
    // context: fantasy_monster_encounter_21_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_80.png[/img]{While investigating in the village, %hedgeknight1% ran towards you in a hurry.%SPEECH_ON%I found those sons of bitches. Their faces I can never forget even after all these years. They're still trafficking people and some of the women they kidnapped are being used as prostitutes here in this village. It's time to get revenge on those fucking bastards.%SPEECH_OFF%}"
        es = "[img]gfx/ui/events/event_80.png[/img]{Mientras investigaban en el pueblo, %hedgeknight1% corrió hacia ti a toda prisa.%SPEECH_ON%He encontrado a esos hijos de puta. Sus caras no las olvidaré nunca, ni después de tantos años. Siguen traficando con personas, y algunas de las mujeres que secuestraron están siendo usadas como prostitutas aquí, en este pueblo. Es hora de vengarse de esos malditos bastardos.%SPEECH_OFF%}"
    }
    // context: fantasy_monster_encounter_21_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_91.png[/img]{After a fierce battle, %hedgeknight1% interrogates one of the survivors, but it appears that the woman he was looking for has already passed away. %hedgeknight1% became enraged, killing all remaining survivors and freeing the women who had been forcibly brought here. This bloodshed in the village made people fearful. One of the liberated women wants to join a mercenary group, saying she has nowhere else to go.}"
        es = "[img]gfx/ui/events/event_91.png[/img]{Tras una feroz batalla, %hedgeknight1% interroga a uno de los supervivientes, pero parece que la mujer que buscaba ya ha fallecido. %hedgeknight1% montó en cólera, mató a todos los supervivientes que quedaban y liberó a las mujeres traídas aquí a la fuerza. Este derramamiento de sangre en el pueblo atemorizó a la gente. Una de las mujeres liberadas quiere unirse al grupo de mercenarios, pues dice que no tiene otro sitio adonde ir.}"
    }
    // FILE: scripts\events\events\fantasy_monster_encounter_22_event.nut
    // context: fantasy_monster_encounter_22_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_31.png[/img]{You have lost your way in the village and stepped into a building at the end of a secluded alley. The place is filled with the sticky, pungent smell of sweat and the sounds of moaning. What you find is a group of masked, naked people tangled together, indulging in their secret pleasures.\n\nCould this be the very place the drunkards whispered about, where the high and mighty come to indulge in their secret vices? With a bitter smile, you are about to turn away when you notice a strange idol standing at the center of the gathering. The hideous and repulsive idol resembles no creature of this world. Simply looking at it sends a chill down your spine.\n\nSuddenly, one of the men notices your presence. He comes charging toward you, his grotesque member dangling as he shouts.%SPEECH_ON%You bastard! Who the hell are you? How did you get in here? What sewer did you crawl out of, you rat?%SPEECH_OFF%Before you can even offer an explanation, the mood turns hostile in an instant. One by one, the others begin drawing their weapons. It seems they have no intention of letting you leave alive. %SPEECH_ON%What the hell are these bastards, Boss? What's going on here?%SPEECH_OFF%You have never been so glad to hear %randombrother%'s voice.}"
        es = "[img]gfx/ui/events/event_31.png[/img]{Te has perdido en el pueblo y has entrado en un edificio al final de un callejón apartado. El lugar está impregnado de un olor pegajoso y penetrante a sudor, y lleno de gemidos. Lo que encuentras es un grupo de personas desnudas y enmascaradas, enredadas unas con otras, entregadas a sus placeres secretos.\n\n¿Será este el lugar del que susurraban los borrachos, donde los poderosos acuden a entregarse a sus vicios secretos? Con una sonrisa amarga, estás a punto de darte la vuelta cuando reparas en un extraño ídolo que se alza en el centro de la reunión. El ídolo, horrendo y repulsivo, no se parece a ninguna criatura de este mundo. Solo con mirarlo se te hiela la sangre.\n\nDe pronto, uno de los hombres repara en tu presencia. Carga hacia ti, con su grotesco miembro bamboleándose, mientras grita.%SPEECH_ON%¡Bastardo! ¿Quién demonios eres? ¿Cómo has entrado aquí? ¿De qué alcantarilla has salido, rata?%SPEECH_OFF%Antes de que puedas dar una explicación, el ambiente se vuelve hostil al instante. Uno tras otro, los demás empiezan a desenvainar sus armas. Parece que no tienen intención de dejarte salir con vida. %SPEECH_ON%¿Qué demonios son estos bastardos, jefe? ¿Qué está pasando aquí?%SPEECH_OFF%Nunca te habías alegrado tanto de oír la voz de %randombrother%.}"
    }
    // en = "Attack!"
    // en base_es
    // context: fantasy_monster_encounter_22_event.create.m.Screens.push().Options.getResult.setNaked._entity.setName()
    {
        en = "Naked Man"
        es = "Hombre desnudo"
    }
    // context: fantasy_monster_encounter_22_event.create.m.Screens.push().Options.getResult.setNaked._entity.setName()
    {
        en = "Naked Woman"
        es = "Mujer desnuda"
    }
    // context: fantasy_monster_encounter_22_event.create.m.Screens.push().Options.getResult.setNaked._entity.setName()
    {
        en = "Naked Noble Knight"
        es = "Caballero noble desnudo"
    }
    // context: fantasy_monster_encounter_22_event.create.m.Screens.push().Options.Text
    {
        en = "Run!"
        es = "¡Corran!"
    }
    // context: fantasy_monster_encounter_22_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_31.png[/img]{You have slain all of the Naked. After the battle, while searching the area, you discover that the hideous idol you saw earlier has mysteriously vanished without a trace. What on earth could have been going on here?}"
        es = "[img]gfx/ui/events/event_31.png[/img]{Has matado a todos los Desnudos. Tras la batalla, al registrar la zona, descubres que el horrendo ídolo que viste antes ha desaparecido misteriosamente sin dejar rastro. ¿Qué demonios estaba pasando aquí?}"
    }
    // context: fantasy_monster_encounter_22_event.create.m.Screens.push().Options.Text
    {
        en = "It was a strange place..."
        es = "Era un lugar extraño..."
    }
    // context: fantasy_monster_encounter_22_event.create.m.Screens.push().start.List.push().text
    {
        en = "You gain 200 crown"
        es = "Ganas 200 coronas"
    }
    // context: fantasy_monster_encounter_22_event.create.m.Screens.push().start.List.push().text
    {
        en = "A noble house has turned hostile against you."
        es = "Una casa noble se ha vuelto hostil contra ustedes."
    }
    // context: fantasy_monster_encounter_22_event.create.m.Screens.push().start.nobles.addPlayerRelation()
    {
        en = "You are considered traitors"
        es = "Los consideran traidores"
    }
    // context: fantasy_monster_encounter_22_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_31.png[/img]{You were defeated in battle and barely managed to escape with your life.}"
        es = "[img]gfx/ui/events/event_31.png[/img]{Fuiste derrotado en la batalla y apenas lograste escapar con vida.}"
    }
    // FILE: scripts\events\events\fantasy_monster_encounter_2_event.nut
    // context: fantasy_monster_encounter_2_event.create.m.Title
    {
        en = "The End of a Long Journey...?"
        es = "¿El final de un largo viaje...?"
    }
    // context: fantasy_monster_encounter_2_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_126.png[/img]On a pleasantly sunny day, while soaking in the warmth, a sudden change of heart comes over you. Although you have lived a life without regrets as a mercenary until now, a strong desire to let everything go and set out on a new path takes hold of you. You pause for a moment to wonder whether this feeling is a fleeting impulse or a decision for the perfect ending you have been picturing in your heart for a long time."
        es = "[img]gfx/ui/events/event_126.png[/img]En un día agradable y soleado, mientras disfrutas del calor, sientes de repente que algo cambia en tu interior. Hasta ahora has vivido como mercenario sin arrepentirte de nada, pero se apodera de ti un fuerte deseo de dejarlo todo y emprender un nuevo camino. Te detienes un momento a preguntarte si este sentimiento es un impulso pasajero o la decisión que te dará el final perfecto que tu corazón imagina desde hace mucho tiempo."
    }
    // en = "The %companyname% needs their commander!"
    // en base_es
    // en = "It's time to retire from mercenary life. (End Campaign)"
    // en base_es
    // en = "autosave"
    // context: fantasy_monster_encounter_2_event.endingGo.variant
    // en = "[img]gfx/ui/banners/banner_<variant>.png[/img]"  // ruta de la imagen del estandarte: no hay texto que traducir
    // context: fantasy_monster_encounter_2_event.endingGo.lastscreen
    // en = "xxending1"  // nombre de fichero de imagen
    // context: fantasy_monster_encounter_2_event.endingGo.lasttxt
    {
        en = "[color=#f2f1df]\n\n...And you, who once led %companyname%, also laid down your sword and began a new life. Followers who were deeply moved by how you followed the greater cause, upheld honor and humanity, and walked the righteous path even in troubled times gathered endlessly around you. This soon grew into a massive force, and eventually, even the high nobles followed the tide and unanimously nominated you for the long-vacant throne. In accordance with the will of the people, you ascended to the throne and ushered in an era of peace and prosperity through benevolent rule. Future generations will remember you as the greatest figure of this age.[/color]"
        es = "[color=#f2f1df]\n\n...Y tú, que una vez lideraste %companyname%, también dejaste la espada y empezaste una nueva vida. A tu alrededor se congregaron sin cesar seguidores conmovidos por cómo habías servido a la gran causa, defendido el honor y la humanidad y recorrido la senda de la rectitud incluso en tiempos difíciles. Pronto formaron una fuerza inmensa y, al final, hasta la alta nobleza se sumó a la corriente y te propuso por unanimidad para el trono, vacante desde hacía mucho. Conforme a la voluntad del pueblo, ascendiste al trono e inauguraste una era de paz y prosperidad con un gobierno benévolo. Las generaciones futuras te recordarán como la figura más grande de esta época.[/color]"
    }
    // context: fantasy_monster_encounter_2_event.endingGo.lastname
    {
        en = "Founding King"
        es = "el Rey Fundador"
    }
    // context: fantasy_monster_encounter_2_event.endingGo.lastscreen
    // en = "xxending2"  // nombre de fichero de imagen
    // context: fantasy_monster_encounter_2_event.endingGo.lasttxt
    {
        en = "[color=#f2f1df]\n\n...And you, who once led %companyname%, also laid down your sword and began a new life. People felt both awe and terror at the ruthlessness and cruelty you showed during your mercenary days. One day, you vanished without a trace along with a vast fortune in gold. Yet people still say that if troubled times return once more, you will surely come back...[/color]"
        es = "[color=#f2f1df]\n\n...Y tú, que una vez lideraste %companyname%, también dejaste la espada y empezaste una nueva vida. La gente sentía a la vez asombro y terror por la crueldad y la falta de piedad que mostraste en tus días de mercenario. Un día desapareciste sin dejar rastro, y contigo una inmensa fortuna en oro. Pero la gente aún dice que, si vuelven los tiempos difíciles, seguro que tú también regresarás...[/color]"
    }
    // context: fantasy_monster_encounter_2_event.endingGo.lastname
    {
        en = "Dread Lord"
        es = "el Señor del Pavor"
    }
    // context: fantasy_monster_encounter_2_event.endingGo.lastscreen
    // en = "xxending3"  // nombre de fichero de imagen
    // context: fantasy_monster_encounter_2_event.endingGo.lasttxt
    {
        en = "[color=#f2f1df]\n\n...And you, who once led %companyname%, became {a great tycoon | a high noble} based on the vast fortune you had amassed. Looking out over your endlessly sprawling estate and laborers, you smile with deep satisfaction.[/color]"
        es = "[color=#f2f1df]\n\n...Y tú, que una vez lideraste %companyname%, te convertiste en {un gran magnate | un noble de alto rango} gracias a la inmensa fortuna que habías amasado. Al contemplar tus tierras, que se extienden sin fin, y a quienes las trabajan, sonríes con honda satisfacción.[/color]"
    }
    // context: fantasy_monster_encounter_2_event.endingGo.lastscreen
    // en = "xxending4"  // nombre de fichero de imagen
    // context: fantasy_monster_encounter_2_event.endingGo.lasttxt
    {
        en = "[color=#f2f1df]\n\n...And it is said that after retiring, you, who once led %companyname%, spent joyful days with the many beauties who followed you. Delicious food and fine wine flowed endlessly, and the happy times spent with those women made you forget even the memories of the harsh battlefields.[/color]"
        es = "[color=#f2f1df]\n\n...Y se dice que tú, que una vez lideraste %companyname%, pasaste tras retirarte días dichosos con las muchas bellezas que te siguieron. Nunca faltaron la comida deliciosa ni el buen vino, y los ratos felices con aquellas mujeres te hicieron olvidar hasta los recuerdos de los crudos campos de batalla.[/color]"
    }
    // context: fantasy_monster_encounter_2_event.endingGo.lastscreen
    // en = "xxending5"  // nombre de fichero de imagen
    // context: fantasy_monster_encounter_2_event.endingGo.lasttxt
    {
        en = "[color=#f2f1df]\n\n...And you, who once led %companyname%, also laid down your sword and began a new life. {Those were safe and peaceful days, yet from time to time, memories of your mercenary days when your blood boiled would come back to you. | Settling in a quiet village, you built a warm family with the one you love. The bitter age of chaos had finally come to an end, and watching your children grow up smiling, untouched by the tragedies of war, you at last found true peace.}[/color]"
        es = "[color=#f2f1df]\n\n...Y tú, que una vez lideraste %companyname%, también dejaste la espada y empezaste una nueva vida. {Fueron días seguros y apacibles, aunque de vez en cuando te volvían a la memoria tus días de mercenario, cuando te hervía la sangre. | Te asentaste en un pueblo tranquilo y formaste una familia llena de cariño con la persona a la que amas. La amarga era del caos había llegado por fin a su término y, al ver crecer a tus hijos con una sonrisa, ajenos a las tragedias de la guerra, encontraste al fin la verdadera paz.}[/color]"
    }
    // context: fantasy_monster_encounter_2_event.endingGo.lastname
    {
        en = "Great Hero"
        es = "el Gran Héroe"
    }
    // context: fantasy_monster_encounter_2_event.endingGo.lastname
    {
        en = "Eternal Legend"
        es = "la Leyenda Eterna"
    }
    // en = "<score:int> Points"
    // en base_es
    // en = "companyname"
    // context: fantasy_monster_encounter_2_event.endingGo.txt
    {
        en = "[color=#f2f1df]\nThere are countless stories in the world. Heroes who defeated evil monsters, adventurers who witnessed the ends of the earth, conquerors who brought numerous armies to their knees, and mages who conquered death. The story of %companyname% will also remain as a legend for future generations alongside them.\n\nThe era of chaos is coming to an end. The great war of the noble houses, the endlessly surging hordes of orcs and goblins, and the desperate struggles against the undead that never stopped coming no matter how many were cut down. Having survived countless adversities and protected the people from numerous calamities, %companyname% transcended being a mere mercenary company to become true heroes, the object of endless praise from the people, and the greatest inspiration for bards. Now, the members of %companyname% have each gone their separate ways to write new stories of their own.[/color]"
        es = "[color=#f2f1df]\nHay incontables historias en el mundo. Héroes que derrotaron a monstruos malvados, aventureros que vieron los confines de la tierra, conquistadores que pusieron de rodillas a numerosos ejércitos y magos que vencieron a la muerte. Junto a las suyas, la historia de %companyname% también perdurará como una leyenda para las generaciones futuras.\n\nLa era del caos llega a su fin. La gran guerra de las casas nobles, las hordas de orcos y goblins que surgían sin cesar y las luchas desesperadas contra unos no muertos que nunca dejaban de llegar, por muchos que cayeran. Tras sobrevivir a incontables adversidades y proteger al pueblo de numerosas calamidades, los miembros de %companyname% dejaron de ser meros mercenarios para convertirse en auténticos héroes, objeto de las alabanzas sin fin del pueblo y la mayor inspiración de los bardos. Ahora, cada uno de los miembros de %companyname% ha tomado su propio camino para escribir una nueva historia.[/color]"
    }
    // context: fantasy_monster_encounter_2_event.endingGo
    {
        // data.Text += "\n\n[color=#bfbfbf]- The tale of the \'" + this.buildTextFromTemplate(lastname, vars) + "\' -[/color]";
        mode = "pattern"
        en = "\n\n[color=#bfbfbf]- The tale of the '<title:str>' -[/color]"
        es = "\n\n[color=#bfbfbf]- La historia de «<title>» -[/color]"
    }
    // context: fantasy_monster_encounter_2_event.addAllBrotherEnding.endingText
    {
        en = "%name% retired from %companyname% with a heavy pouch of crowns as severance pay. Having met good companions, fought without regrets, and ultimately survived to gain great wealth, the life of a mercenary was the most valuable chapter of their life. Now leaving the battlefield behind, they will spend the rest of their days in peace."
        es = "%name% se retiró de %companyname% con una pesada bolsa de coronas como finiquito. Encontró buenos compañeros, luchó sin arrepentirse de nada y al final sobrevivió y amasó una gran fortuna: sus años de mercenario fueron el capítulo más valioso de su vida. Ahora deja atrás el campo de batalla y pasará en paz el resto de sus días."
    }
    // en = "randomname"
    // en = "randomnoblehouse"
    // en = "randomnoble"
    // en = "randomtown"
    // en = "name"
    // context: fantasy_monster_encounter_2_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_60.png[/img]A group of exoticly armed soldiers is approaching. With earth-colored skin and small eyes, these outsiders are different from the Southerners. They are probably warriors from the East across the great sea. The discovery of portal magic brought even them to our land. If we encounter them, we will surely engage in combat. We must prepare for battle, or flee."
        es = "[img]gfx/ui/events/event_60.png[/img]Se acerca un grupo de soldados con armas exóticas. De piel terrosa y ojos pequeños, estos forasteros son distintos de los sureños. Probablemente sean guerreros del Oriente, de más allá del gran mar. El descubrimiento de la magia de portales los ha traído incluso a ellos a nuestra tierra. Si nos encontramos con ellos, sin duda habrá combate. Debemos prepararnos para la batalla, o huir."
    }
    // context: fantasy_monster_encounter_2_event.create.m.Screens.push().Options.Text
    {
        en = "Let's take what can be money!"
        es = "¡Llevémonos todo lo que valga dinero!"
    }
    // context: fantasy_monster_encounter_2_event.create.m.Screens.push().start.List.push().text
    {
        en = "A hideout of exotic villains will now appear"
        es = "Ahora aparecerá una guarida de villanos exóticos"
    }
    // FILE: scripts\events\events\fantasy_monster_encounter_3_event.nut
    // context: fantasy_monster_encounter_3_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_22.png[/img]{A group of warriors are fighting against hordes of monsters to protect the people. The number of monsters was huge, but they were fighting among themselves, so the warriors could barely hold on. One of the people has spotted your mercenaries and calls for help.}"
        es = "[img]gfx/ui/events/event_22.png[/img]{Un grupo de guerreros lucha contra hordas de monstruos para proteger a la gente. Los monstruos eran muchísimos, pero peleaban entre ellos, así que los guerreros apenas lograban resistir. Uno de los presentes ha visto a tus mercenarios y pide ayuda.}"
    }
    // context: fantasy_monster_encounter_3_event.create.m.Screens.push().Options.Text
    {
        en = "No reason to take risk. Retreat!"
        es = "No hay motivo para arriesgarse. ¡Retirada!"
    }
    // context: fantasy_monster_encounter_3_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_04.png[/img]{After the battle was won, the survivors offered a substantial amount of gold as a token of gratitude.}"
        es = "[img]gfx/ui/events/event_04.png[/img]{Ganada la batalla, los supervivientes ofrecieron una buena suma de oro como muestra de gratitud.}"
    }
    // context: fantasy_monster_encounter_3_event.create.m.Screens.push().Options.Text
    {
        en = "It was worth it."
        es = "Valió la pena."
    }
    // context: fantasy_monster_encounter_3_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_88.png[/img]{Your party was defeated and managed to escape.}"
        es = "[img]gfx/ui/events/event_88.png[/img]{Tu grupo fue derrotado y logró escapar.}"
    }
    // FILE: scripts\events\events\fantasy_monster_encounter_4_event.nut
    // context: fantasy_monster_encounter_4_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_65.png[/img]{Entering the nearby town, it was crowded with excited crowds. The reason they gathered was because a legal murder festival was taking place while the town leaders and guards were watching. The festival was a Deathmatch in which one of the two armed men fought until death. Sometimes a festival is better to attend than to just watch. The reason, of course, is the prize money.\n\n[color=#999999]This battle cannot be retreated from once it begins.[/color]}"
        es = "[img]gfx/ui/events/event_65.png[/img]{Al entrar en el pueblo cercano, lo encontraste abarrotado de gente exaltada. Se habían reunido porque se celebraba un asesinato legal a modo de festival, bajo la mirada de los líderes y los guardias del pueblo. El festival era un combate a muerte en el que dos hombres armados luchaban hasta que uno moría. A veces es mejor participar en un festival que limitarse a mirar. La razón, por supuesto, es el premio en metálico.\n\n[color=#999999]Una vez empezado, no es posible retirarse de este combate.[/color]}"
    }
    // context: fantasy_monster_encounter_4_event.create.m.Screens.push().start.Options.push().Text
    {
        // Text = bro.getName() + " joins the Deathmatch",
        mode = "pattern"
        en = "<name:str> joins the Deathmatch"
        es = "<name> participa en el combate a muerte"
    }
    // context: fantasy_monster_encounter_4_event.create.m.Screens.push().start.Options.push().Text
    {
        en = "We do not participate"
        es = "No participamos"
    }
    // context: fantasy_monster_encounter_4_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_64.png[/img]{%chosen% finishes preparing for battle and enters the arena. The crowd laughs, chats and cheers. On the other side you see an armed tough guy. Probably one of the two will never see the sun rise tomorrow.}"
        es = "[img]gfx/ui/events/event_64.png[/img]{%chosen% termina de prepararse para el combate y entra en la arena. La multitud ríe, charla y vitorea. Al otro lado ves a un tipo duro armado. Probablemente uno de los dos nunca verá salir el sol mañana.}"
    }
    // en = "You can take him, %chosen%!"
    // en base_es
    // context: fantasy_monster_encounter_4_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_58.png[/img]{After %chosen%'s fatal attack, the man stumbles and falls. He is not breathing and motionless. %chosen% is quite alright, nodding smugly as he sheathes his weapon.%SPEECH_ON%No big deal. I didn't break a sweat killing this fucker.%SPEECH_OFF%You don't know if it's true or not, but one thing is for sure. That he won and received a prize.}"
        es = "[img]gfx/ui/events/event_58.png[/img]{Tras el golpe mortal de %chosen%, el hombre se tambalea y cae. No respira y no se mueve. %chosen% está perfectamente, y asiente con suficiencia mientras envaina su arma.%SPEECH_ON%Nada del otro mundo. Ni he sudado para matar a este cabrón.%SPEECH_OFF%No sabes si es cierto o no, pero una cosa es segura. Que ganó y recibió el premio.}"
    }
    // en = "You did well, %chosen%."
    // en base_es
    // context: fantasy_monster_encounter_4_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_12.png[/img]{You helplessly watched as the man cut %chosen%.}"
        es = "[img]gfx/ui/events/event_12.png[/img]{Contemplaste impotente cómo el hombre abatía a %chosen%.}"
    }
    // context: fantasy_monster_encounter_4_event.create.m.Screens.push().start.bro.worsenMood()
    {
        en = "was furious at your poor decision"
        es = "estaba furioso por tu mala decisión"
    }
    // en = "chosen"
    // FILE: scripts\events\events\fantasy_monster_encounter_5_event.nut
    // context: fantasy_monster_encounter_5_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_174.png[/img]{Upon arrival at the nearby town, you encountered a wandering mage who was selling mysterious items. Mages are a rare presence in this world, so out of curiosity, you approached him to take a look at the goods he was selling.%SPEECH_ON%Greetings. I have brought with me a collection of rare and exotic items. Please, allow me to show them to you.%SPEECH_OFF%}"
        es = "[img]gfx/ui/events/event_174.png[/img]{Al llegar al pueblo cercano, te topaste con un mago errante que vendía objetos misteriosos. Los magos son una presencia rara en este mundo, así que, por curiosidad, te acercaste a echar un vistazo a la mercancía que vendía.%SPEECH_ON%Saludos. Traigo conmigo una colección de objetos raros y exóticos. Permíteme que te los muestre, por favor.%SPEECH_OFF%}"
    }
    // context: fantasy_monster_encounter_5_event.create.m.Screens.push().Options.Text
    {
        en = "Show me what you sell?"
        es = "Muéstrame lo que vendes"
    }
    // context: fantasy_monster_encounter_5_event.create.m.Screens.push().Options.Text
    {
        en = "Not interesting"
        es = "No me interesa"
    }
    // context: fantasy_monster_encounter_5_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_174.png[/img]{The mage takes out his items.%SPEECH_ON%These items are not easily found elsewhere%SPEECH_OFF%}"
        es = "[img]gfx/ui/events/event_174.png[/img]{El mago saca sus objetos.%SPEECH_ON%Estos objetos no se encuentran fácilmente en otra parte%SPEECH_OFF%}"
    }
    // context: fantasy_monster_encounter_5_event.create.m.Screens.push().Options.Text
    {
        en = "Potion of Knowledge : 650 crowns"
        es = "Poción de conocimiento: 650 coronas"
    }
    // context: fantasy_monster_encounter_5_event.create.m.Screens.push().Options.Text
    {
        en = "Happy Powder : 300 crowns"
        es = "Polvo Feliz: 300 coronas"
    }
    // context: fantasy_monster_encounter_5_event.create.m.Screens.push().Options.Text
    {
        en = "Night Owl Elixir : 250 crowns"
        es = "Elixir de Búho Nocturno: 250 coronas"
    }
    // context: fantasy_monster_encounter_5_event.create.m.Screens.push().Options.Text
    {
        en = "Second Wind Potion : 250 crowns"
        es = "Poción de segundo aliento: 250 coronas"
    }
    // context: fantasy_monster_encounter_5_event.create.m.Screens.push().Options.Text
    {
        en = "See other items"
        es = "Ver otros objetos"
    }
    // context: fantasy_monster_encounter_5_event.create.m.Screens.push().Options.Text
    {
        en = "Lionheart Potion : 200 crowns"
        es = "Poción Corazón de León: 200 coronas"
    }
    // context: fantasy_monster_encounter_5_event.create.m.Screens.push().Options.Text
    {
        en = "Cat Potion : 250 crowns"
        es = "Poción de Gato: 250 coronas"
    }
    // context: fantasy_monster_encounter_5_event.create.m.Screens.push().Options.Text
    {
        en = "Iron Will Potion : 200 crowns"
        es = "Poción Voluntad de Hierro: 200 coronas"
    }
    // context: fantasy_monster_encounter_5_event.create.m.Screens.push().Options.Text
    {
        en = "Tamed Wolf : 500 crowns"
        es = "Lobo domesticado: 500 coronas"
    }
    // context: fantasy_monster_encounter_5_event.create.m.Screens.push().Options.getResult
    // en = "B3"  // identificador de pantalla de evento, no se muestra
    // context: fantasy_monster_encounter_5_event.create.m.Screens.push().Options.Text
    {
        en = "Reinforced Throwing Net : 100 crowns"
        es = "Red arrojadiza reforzada: 100 coronas"
    }
    // context: fantasy_monster_encounter_5_event.create.m.Screens.push().Options.Text
    {
        en = "Flask of Blessed Water : 300 crowns"
        es = "Frasco de agua bendita: 300 coronas"
    }
    // context: fantasy_monster_encounter_5_event.create.m.Screens.push().Options.Text
    {
        en = "Acid Bottle : 300 crowns"
        es = "Frasco de ácido: 300 coronas"
    }
    // context: fantasy_monster_encounter_5_event.create.m.Screens.push().Options.Text
    {
        en = "If you don't wanna die, drop everything you got and fuck off!"
        es = "Si no quieres morir, suelta todo lo que tienes y ¡lárgate a la mierda!"
    }
    // context: fantasy_monster_encounter_5_event.create.m.Screens.push().Options.getResult
    // en = "Fight"  // identificador de pantalla del evento
    // context: fantasy_monster_encounter_5_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_174.png[/img]{You and the mage come to an agreement on the items. After you exchange coins and goods, you leave your seat for the next guests.}"
        es = "[img]gfx/ui/events/event_174.png[/img]{Llegas a un acuerdo con el mago sobre los objetos. Tras intercambiar monedas y mercancía, cedes tu asiento a los siguientes clientes.}"
    }
    // context: fantasy_monster_encounter_5_event.create.m.Screens.push().Options.Text
    {
        en = "It was a good deal"
        es = "Fue un buen trato"
    }
    // en = "You gain <item:str>"
    // en base_es
    // en = "You spend <v:str_tag> Crowns"
    // en base_es
    // context: fantasy_monster_encounter_5_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_50.png[/img]{The mage's expression crumples at your intimidation.%SPEECH_ON%How dare you threaten the mage? You picked the wrong opponent!%SPEECH_OFF%When the mage casts a spell, a group of monsters are summoned and people run away screaming in surprise.}"
        es = "[img]gfx/ui/events/event_50.png[/img]{Al mago se le descompone el gesto ante tu intimidación.%SPEECH_ON%¿Cómo te atreves a amenazar al mago? ¡Has elegido al rival equivocado!%SPEECH_OFF%Cuando el mago lanza un hechizo, aparece un grupo de monstruos invocados y la gente huye gritando del susto.}"
    }
    // context: fantasy_monster_encounter_5_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_60.png[/img]{The fierce battle is over. You and your companions have scoured the area for valuables. After collecting all the valuables, the party decided to leave.}"
        es = "[img]gfx/ui/events/event_60.png[/img]{El feroz combate ha terminado. Tú y tus compañeros han rastreado la zona en busca de objetos de valor. Tras recoger todo lo valioso, el grupo decidió marcharse.}"
    }
    // context: fantasy_monster_encounter_5_event.create.m.Screens.push().Options.Text
    {
        en = "Let's take what can be money and leave this place"
        es = "Tomemos lo que valga dinero y larguémonos de aquí"
    }
    // context: fantasy_monster_encounter_5_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_50.png[/img]{The mage looked at your face carefully and his expression turned bad.%SPEECH_ON%Oh I know you! That's the person the mage guild was looking for with a bounty!%SPEECH_OFF%As the wizard cast his spell, his allies were instantly summoned.%SPEECH_ON%There is a bounty on their heads. Capture or Kill!%SPEECH_OFF%}"
        es = "[img]gfx/ui/events/event_50.png[/img]{El mago te miró la cara con atención y se le torció el gesto.%SPEECH_ON%¡Oh, yo te conozco! ¡Eres la persona por la que el gremio de magos ofrecía una recompensa!%SPEECH_OFF%En cuanto el hechicero lanzó su conjuro, sus aliados aparecieron invocados al instante.%SPEECH_ON%Hay una recompensa por sus cabezas. ¡Captúrenlos o mátenlos!%SPEECH_OFF%}"
    }
    // FILE: scripts\events\events\fantasy_monster_encounter_6_event.nut
    // context: fantasy_monster_encounter_6_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_115.png[/img]{Your mercenaries stumbled upon a small shack located in a secluded area. The interior of the shack was old and dusty, strewn with cobwebs and filled with stuffed specimens of various plants and animals. While exploring the house, you found a skeleton lying on the bed. It was probably the owner of the shack. Next to it lay an unknown bottle of medicine and a piece of paper that appeared to be a note written by him.%SPEECH_ON%I have dedicated my life to finding a way to transcend the feeble human body. Through dissecting and experimenting on various plants and animals, I have finally extracted the essence that could transform a human into a being beyond. However, the potion proved to be highly toxic for human use. If it is aged for several centuries, its toxicity will diminish. I hope someone will fulfill my lifelong aspiration and witness its effects.%SPEECH_OFF%You tried to disregard the absurd contents of the note, but one of your companions had already picked up the bottle of potion, ready to consume its contents.}"
        es = "[img]gfx/ui/events/event_115.png[/img]{Tus mercenarios dieron con una pequeña choza en un lugar apartado. El interior era viejo y polvoriento, cubierto de telarañas y lleno de especímenes disecados de plantas y animales diversos. Mientras explorabas la casa, encontraste un esqueleto tendido en la cama. Probablemente era el dueño de la choza. A su lado había un frasco de una medicina desconocida y un trozo de papel que parecía una nota escrita por él.%SPEECH_ON%He dedicado mi vida a buscar la forma de trascender el débil cuerpo humano. Diseccionando y experimentando con toda clase de plantas y animales, por fin he extraído la esencia capaz de transformar a un humano en un ser superior. Sin embargo, la poción resultó ser muy tóxica para el consumo humano. Si se deja envejecer varios siglos, su toxicidad disminuirá. Espero que alguien cumpla la aspiración de mi vida y sea testigo de sus efectos.%SPEECH_OFF%Intentaste no hacer caso del absurdo contenido de la nota, pero uno de tus compañeros ya tenía en la mano el frasco de la poción, dispuesto a bebérsela.}"
    }
    // context: fantasy_monster_encounter_6_event.create.m.Screens.push().Options.Text
    {
        en = "Allow %chosen% to drink this potion"
        es = "Dejar que %chosen% beba la poción"
    }
    // context: fantasy_monster_encounter_6_event.create.m.Screens.push().Options.Text
    {
        en = "Stop it, %chosen%!"
        es = "¡Detente, %chosen%!"
    }
    // context: fantasy_monster_encounter_6_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_115.png[/img]{%SPEECH_ON%Aww! I feel like my body is burning, save me!%SPEECH_OFF% %chosen% rolled in agony for a while, groaning, until he eventually lost consciousness. You thought he had died, but he was still breathing. After some time had passed, %chosen% regained consciousness. He claimed that something massive had changed in his body. You think he looks noticeably uglier now.}"
        es = "[img]gfx/ui/events/event_115.png[/img]{%SPEECH_ON%¡Ay! ¡Siento que me arde el cuerpo, sálvenme!%SPEECH_OFF% %chosen% se revolcó de dolor un buen rato, gimiendo, hasta que al final perdió el conocimiento. Pensaste que había muerto, pero aún respiraba. Pasado un tiempo, %chosen% recobró el conocimiento. Afirmó que algo enorme había cambiado en su cuerpo. A ti te parece que ahora está bastante más feo.}"
    }
    // context: fantasy_monster_encounter_6_event.create.m.Screens.push().Options.Text
    {
        en = "Thou art lucky to still be alive"
        es = "Afortunado eres de seguir con vida"
    }
    // context: fantasy_monster_encounter_6_event.create.m.Screens.push().start.List.push().text
    {
        // text = "A change has taken place in " + _event.m.Champion.getName() + "\'s body!"
        mode = "pattern"
        en = "A change has taken place in <name:str>'s body!"
        es = "¡Algo ha cambiado en el cuerpo de <name>!"
    }
    // context: fantasy_monster_encounter_6_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_115.png[/img]{You successfully managed to prevent %chosen% from drinking the potion, but it slipped from his hands and shattered on the floor. The spot where the potion fell emitted fumes as if it had been dissolved in hydrochloric acid, leaving a deeply corroded indentation.}"
        es = "[img]gfx/ui/events/event_115.png[/img]{Conseguiste impedir que %chosen% bebiera la poción, pero el frasco se le escurrió de las manos y se hizo añicos contra el suelo. El punto donde cayó la poción desprendió humo, como si lo hubieran disuelto en ácido clorhídrico, y dejó una marca profundamente corroída.}"
    }
    // context: fantasy_monster_encounter_6_event.create.m.Screens.push().Options.Text
    {
        en = "You were inches away from death just now, idiot!"
        es = "¡Has estado a un paso de la muerte, idiota!"
    }
    // FILE: scripts\events\events\fantasy_monster_encounter_7_event.nut
    // context: fantasy_monster_encounter_7_event.create.m.Screens.push().Text
    {
        // Text = "[img]gfx/ui/events/event_05.png[/img]{You witness the intimate conversation between %swornbroa% and %swornbrob%, who have been comrades in arms for a long time. Contrary to their veteran mercenary image, they exchange affectionate words, accompanied by shy smiles and an elusive atmosphere. Curiosity about their secret conversation fills your mind, yet you find yourself pondering whether intruding upon their privacy would be the right course of action}",
        mode = "pattern"
        en = "[img]gfx/ui/events/event_05.png[/img]{You witness the intimate conversation between %swornbroa% and %swornbrob%, who have been comrades in arms for a long time. Contrary to their veteran mercenary image, they exchange affectionate words, accompanied by shy smiles and an elusive atmosphere. Curiosity about their secret conversation fills your mind, yet you find yourself pondering whether intruding upon their privacy would be the right course of action}"
        es = "[img]gfx/ui/events/event_05.png[/img]{Presencias la conversación íntima entre %swornbroa% y %swornbrob%, que llevan mucho tiempo siendo compañeros de armas. En contra de su imagen de mercenarios veteranos, intercambian palabras afectuosas, acompañadas de sonrisas tímidas y un ambiente esquivo. La curiosidad por su conversación secreta te llena la mente, pero te preguntas si entrometerte en su intimidad sería lo correcto}"
    }
    // context: fantasy_monster_encounter_7_event.create.m.Screens.push().Options.Text
    {
        en = "Eavesdrop on their conversation."
        es = "Escuchar su conversación a escondidas."
    }
    // context: fantasy_monster_encounter_7_event.create.m.Screens.push().Options.Text
    {
        en = "Respect their privacy."
        es = "Respetar su intimidad."
    }
    // context: fantasy_monster_encounter_7_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_172.png[/img]{%SPEECH_ON%We've been fightin' side by side for a damn long time, buddy. If it weren't for ya, I'd be pushin' up daisies in the cold earth by now. You're like my real family, no doubt 'bout it. When you're in danger, I'll put everything on the line to get you out.%SPEECH_OFF%The two shared a warm friendship and became sworn brothers.}"
        es = "[img]gfx/ui/events/event_172.png[/img]{%SPEECH_ON%Llevamos un montón de tiempo peleando codo con codo, compadre. Si no fuera por ti, a estas alturas estaría criando malvas bajo la tierra fría. Eres como mi verdadera familia, de eso no hay duda. Cuando estés en peligro, lo arriesgaré todo para sacarte de ahí.%SPEECH_OFF%Los dos compartieron una cálida amistad y se convirtieron en hermanos jurados.}"
    }
    // context: fantasy_monster_encounter_7_event.create.m.Screens.push().Options.Text
    {
        en = "It's really heating up in here, huh?"
        es = "Vaya, aquí sube la temperatura, ¿eh?"
    }
    // context: fantasy_monster_encounter_7_event.create.m.Screens.push().start._event.m.SwornBroA.improveMood()
    {
        en = "Has gained a sworn brother"
        es = "Ha ganado un hermano jurado"
    }
    // context: fantasy_monster_encounter_7_event.create.m.Screens.push().start.List.push().text
    {
        // text = _event.m.SwornBroA.getName() + " has gained a sworn brother (+5 all stats)"
        mode = "pattern"
        en = "<name:str> has gained a sworn brother (+5 all stats)"
        es = "<name> ha ganado un hermano jurado (+5 a todos los atributos)"
    }
    // context: fantasy_monster_encounter_7_event.create.m.Screens.push().start.List.push().text
    // en = "<_event.m.SwornBroB.getName()> has gained a sworn brother (+5 all stats)"  // mismo patrón que otro par: <name:str> has gained a sworn brother (+5 all stats)
    // context: fantasy_monster_encounter_7_event.create.m.Screens.push().start._event.m.SwornBroA.setTitle()
    {
        en = "the Sworn Brother"
        es = "el Hermano Jurado"
    }
    // context: fantasy_monster_encounter_7_event.onPrepareVariables._vars.push()
    // en = "swornbroa"  // nombre de variable de evento, no se muestra
    // context: fantasy_monster_encounter_7_event.onPrepareVariables._vars.push()
    // en = "swornbrob"  // nombre de variable de evento, no se muestra
    // FILE: scripts\events\events\fantasy_monster_encounter_7b_event.nut
    // context: fantasy_monster_encounter_7b_event.create.m.Screens.push().Text
    {
        // Text = "[img]gfx/ui/events/event_64.png[/img]{%swornbroa% walks up to you.%SPEECH_ON%I\'m weary now, Boss. My sworn brother has also departed, and the life of a mercenary has grown distasteful. I shall retire henceforth. I\'ll leave my gear here, so do as thou wilt.%SPEECH_OFF%You wanted to dissuade him, but instead, you decided to respect his choice by requesting a handshake.}",
        mode = "pattern"
        en = "[img]gfx/ui/events/event_64.png[/img]{%swornbroa% walks up to you.%SPEECH_ON%I'm weary now, Boss. My sworn brother has also departed, and the life of a mercenary has grown distasteful. I shall retire henceforth. I'll leave my gear here, so do as thou wilt.%SPEECH_OFF%You wanted to dissuade him, but instead, you decided to respect his choice by requesting a handshake.}"
        es = "[img]gfx/ui/events/event_64.png[/img]{%swornbroa% se acerca a ti.%SPEECH_ON%Estoy cansado, jefe. Mi hermano jurado también se ha ido, y la vida de mercenario se me ha vuelto desagradable. Me retiro a partir de ahora. Dejaré mi equipo aquí; haz con él lo que te plazca.%SPEECH_OFF%Querías disuadirlo, pero en vez de eso decidiste respetar su decisión y le pediste un apretón de manos.}"
    }
    // en = "Farewell!"
    // en base_es
    // context: fantasy_monster_encounter_7b_event.create.m.Screens.push().start.List.push().text
    {
        // text = _event.m.SwornBroA.getName() + " leaves the " + this.World.Assets.getName()
        mode = "pattern"
        en = "<name:str> leaves the <company:str>"
        es = "<name> abandona <company>"
    }
    // FILE: scripts\events\events\fantasy_monster_encounter_8_event.nut
    // context: fantasy_monster_encounter_8_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_80.png[/img]{When your mercenary group entered a nearby village, a girl came running to us, crying.%SPEECH_ON%Please help me, sir. I have been kidnapped. If they catch me again, I might die. Please save me!%SPEECH_OFF%Soon, a group of armed men come after her and confront you.%SPEECH_ON%{Hey, I don't know what you heard from that bitch, but it's all lies. We're doing business in town legally and that bitch is our property. Just go away! | Sir, don't be fooled by her lies! She is an evil witch. We are just doing our job at the request of the villagers. Please go away!}%SPEECH_OFF%The woman cried and shouted.%SPEECH_ON%{Those devilish bastards are lying. They kidnap innocent women, lock them up, force them to do all sorts of disgusting things, and just torment them until they die. Please help me. I don't want to die. | Those evil bastards killed my family and burned my house. I'd rather commit suicide here than be dragged away by those bastards!%SPEECH_OFF%}"
        es = "[img]gfx/ui/events/event_80.png[/img]{Cuando tu grupo de mercenarios entró en un pueblo cercano, una muchacha vino corriendo hacia ti, llorando.%SPEECH_ON%Ayúdeme, por favor, señor. Me secuestraron. Si vuelven a atraparme, podría morir. ¡Sálveme, se lo ruego!%SPEECH_OFF%Enseguida, un grupo de hombres armados llega tras ella y te planta cara.%SPEECH_ON%{Eh, no sé qué te habrá contado esa zorra, pero todo es mentira. Hacemos negocios legales en el pueblo y esa zorra es propiedad nuestra. ¡Largo de aquí! | Señor, ¡no se deje engañar por sus mentiras! Es una bruja malvada. Solo cumplimos con nuestro trabajo a petición de los aldeanos. ¡Váyase, por favor!}%SPEECH_OFF%La mujer gritó entre lágrimas.%SPEECH_ON%{Esos cabrones endemoniados mienten. Secuestran a mujeres inocentes, las encierran, las obligan a hacer toda clase de cosas asquerosas y las atormentan hasta que mueren. Ayúdeme, por favor. No quiero morir. | Esos malditos desgraciados mataron a mi familia y quemaron mi casa. ¡Prefiero quitarme la vida aquí mismo antes que dejar que esos cabrones me arrastren!%SPEECH_OFF%}"
    }
    // context: fantasy_monster_encounter_8_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_80.png[/img]{When your mercenary group entered a nearby village, a girl came running to us, crying.%SPEECH_ON%Please help me, sir. I have been kidnapped. If they catch me again, I might die. Please save me!%SPEECH_OFF%Soon, a group of armed men come after her and confront you.%SPEECH_ON%{Hey, I don't know what you heard from that bitch, but it's all lies. We're doing business in town legally and that bitch is our property. Just go away! | Sir, don't be fooled by her lies! She is an evil witch. We are just doing our job at the request of the villagers. Please go away!}%SPEECH_OFF%The woman cried and shouted.%SPEECH_ON%Those evil bastards killed my family and burned my house. I'd rather commit suicide here than be dragged away by those bastards!%SPEECH_OFF%}"
        es = "[img]gfx/ui/events/event_80.png[/img]{Cuando tu grupo de mercenarios entró en un pueblo cercano, una muchacha vino corriendo hacia ti, llorando.%SPEECH_ON%Ayúdeme, por favor, señor. Me secuestraron. Si vuelven a atraparme, podría morir. ¡Sálveme, se lo ruego!%SPEECH_OFF%Enseguida, un grupo de hombres armados llega tras ella y te planta cara.%SPEECH_ON%{Eh, no sé qué te habrá contado esa zorra, pero todo es mentira. Hacemos negocios legales en el pueblo y esa zorra es propiedad nuestra. ¡Largo de aquí! | Señor, ¡no se deje engañar por sus mentiras! Es una bruja malvada. Solo cumplimos con nuestro trabajo a petición de los aldeanos. ¡Váyase, por favor!}%SPEECH_OFF%La mujer gritó entre lágrimas.%SPEECH_ON%Esos malditos desgraciados mataron a mi familia y quemaron mi casa. ¡Prefiero quitarme la vida aquí mismo antes que dejar que esos cabrones me arrastren!%SPEECH_OFF%}"
    }
    // context: fantasy_monster_encounter_8_event.create.m.Screens.push().Options.Text
    {
        en = "Must save this woman. Prepare for battle!"
        es = "Hay que salvar a esta mujer. ¡Prepárense para la batalla!"
    }
    // context: fantasy_monster_encounter_8_event.create.m.Screens.push().Options.Text
    {
        en = "It's none of our business."
        es = "No es asunto nuestro."
    }
    // context: fantasy_monster_encounter_8_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_91.png[/img]{After a fierce battle, all kidnappers were killed. This bloodshed in the village made people fearful. The rescued woman is grateful and wants to join %companyname%, saying she has nowhere else to go.}"
        es = "[img]gfx/ui/events/event_91.png[/img]{Tras un feroz combate, todos los secuestradores murieron. Este derramamiento de sangre en el pueblo atemorizó a la gente. La mujer rescatada está agradecida y quiere unirse a %companyname%, pues dice que no tiene adónde ir.}"
    }
    // context: fantasy_monster_encounter_8_event.create.m.Screens.push().Options.Text
    {
        en = "Welcome. (Slot required)"
        es = "Bienvenida. (Se requiere un hueco)"
    }
    // context: fantasy_monster_encounter_8_event.create.m.Screens.push().Options.Text
    {
        en = "No need for strangers."
        es = "No necesitamos desconocidos."
    }
    // context: fantasy_monster_encounter_8_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_88.png[/img]{Your party was defeated and managed to escape. This bloodshed in the village made people fearful.}"
        es = "[img]gfx/ui/events/event_88.png[/img]{Tu grupo fue derrotado y logró escapar. Este derramamiento de sangre en el pueblo atemorizó a la gente.}"
    }
    // FILE: scripts\events\events\fantasy_monster_encounter_9_event.nut
    // context: fantasy_monster_encounter_9_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_36.png[/img]{You halted your steps in front of a small but well-tended tomb. Judging by the flowers left by people, it seemed to be the grave of someone quite respected. On the gravestone, the following inscription was written.%SPEECH_ON%A nameless warrior, who sacrificed themselves to save many, rests here.%SPEECH_OFF%You recalled hearing about this tomb before. It was said to be the resting place of a valiant warrior who sacrificed his life fighting against evil to safeguard the lives of others. A sorcerer, who had been his companion, cast a spell on the tomb, ensuring that grave robbers couldn't recklessly disturb it.}"
        es = "[img]gfx/ui/events/event_36.png[/img]{Detuviste tus pasos ante una tumba pequeña pero bien cuidada. A juzgar por las flores que la gente había dejado, parecía la sepultura de alguien muy respetado. En la lápida estaba escrita la siguiente inscripción.%SPEECH_ON%Aquí descansa un guerrero sin nombre que se sacrificó para salvar a muchos.%SPEECH_OFF%Recordaste haber oído hablar de esta tumba. Se decía que era el lugar de descanso de un valiente guerrero que sacrificó su vida luchando contra el mal para proteger la de otros. Un hechicero que había sido su compañero lanzó un hechizo sobre la tumba para que los saqueadores no pudieran profanarla a la ligera.}"
    }
    // context: fantasy_monster_encounter_9_event.create.m.Screens.push().Options.Text
    {
        en = "Dig into the tomb in search of the item"
        es = "Excavar la tumba en busca del objeto"
    }
    // context: fantasy_monster_encounter_9_event.create.m.Screens.push().Options.Text
    {
        en = "Leave the tomb undisturbed"
        es = "Dejar la tumba en paz"
    }
    // context: fantasy_monster_encounter_9_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_12.png[/img]{At the end of digging through the tomb, you discovered the artifact once wielded by the warrior. However, as you unearthed it, a unsettling mist enveloped you. Could it be that there is truly a curse lingering within the tomb?}"
        es = "[img]gfx/ui/events/event_12.png[/img]{Al terminar de excavar la tumba, descubriste el artefacto que una vez empuñó el guerrero. Sin embargo, al desenterrarlo, una niebla inquietante te envolvió. ¿Será que de verdad hay una maldición en la tumba?}"
    }
    // context: fantasy_monster_encounter_9_event.create.m.Screens.push().Options.Text
    {
        en = "I have a bad feeling..."
        es = "Tengo un mal presentimiento..."
    }
    // context: fantasy_monster_encounter_9_event.create.m.Screens.push().start.fallen.KilledBy
    {
        en = "Died suddenly"
        es = "Murió de repente"
    }
    // en = "<actor:str_tag> has died"
    // en base_es
    // en = "<bro:str> suffers <injury:str>"
    // en base_es
    // context: fantasy_monster_encounter_9_event.create.m.Screens.push().start.List.push().text
    {
        // text = "You lost " + rr + " gold"
        mode = "pattern"
        en = "You lost <rr:int> gold"
        es = "Has perdido <rr> coronas"
    }
    // FILE: scripts\events\events\scenario\xxcustom_hero_intro_event.nut
    // context: xxcustom_hero_intro_event.create.m.Screens.push().ID
    // en = "apage1"  // identificador de pantalla de evento, no se muestra
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_62.png[/img]{The world is a dangerous place. Robbers and pillagers lay in ambush by the roads, wild beasts roam the dark forests and orc tribes are restless beyond the boundaries of civilization. There are rumors even of dark magic being at work, the dead rising from their graves and walking again. There is plenty of opportunity to earn good money, whether by taking on contracts you can find in the villages and cities all over the land, or by venturing out on your own to explore and raid. \n\n[color=#56e64c]Choose your avatar character[/color]}"
        es = "[img]gfx/ui/events/event_62.png[/img]{El mundo es un lugar peligroso. Ladrones y saqueadores acechan en los caminos, bestias salvajes merodean por los bosques oscuros y las tribus de orcos se agitan más allá de las fronteras de la civilización. Hay incluso rumores de magia oscura en acción, de muertos que se levantan de sus tumbas y vuelven a caminar. Hay muchas oportunidades de ganar buen dinero, ya sea aceptando los contratos que se encuentran en los pueblos y ciudades de toda la tierra, o aventurándose por cuenta propia a explorar y saquear. \n\n[color=#56e64c]Elige tu personaje avatar[/color]}"
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.Text
    {
        en = "Adventurer + 1 Skill Book (Recommended)"
        es = "Aventurero + 1 Libro de habilidades (recomendado)"
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.getResult
    // en = "GG"  // identificador de pantalla de evento, no se muestra
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.Text
    {
        en = "Adventurer + 3 Skill Book + 1 Limit Break Potion"
        es = "Aventurero + 3 Libros de habilidades + 1 Poción de rebasar límites"
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.Text
    {
        en = "12 Adventurer of the same race"
        es = "12 Aventureros de la misma raza"
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.getResult
    // en = "bpage1"  // identificador de pantalla de evento, no se muestra
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.Text
    {
        en = "Royalty + Royal Guard (S)"
        es = "Realeza + Guardia real (S)"
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.Text
    {
        en = "[color=#04c949]Previous Page[/color]"
        es = "[color=#04c949]Página anterior[/color]"
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.getResult
    // en = "apage4"  // identificador de pantalla de evento, no se muestra
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.Text
    {
        en = "[color=#04c949]Next Page[/color]"
        es = "[color=#04c949]Página siguiente[/color]"
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.getResult
    // en = "apage2"  // identificador de pantalla de evento, no se muestra
    // context: xxcustom_hero_intro_event.create.m.Screens.push().start._event.m.Title
    {
        en = "Page 1"
        es = "Página 1"
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.Text
    {
        en = "Crimson Knight (S)"
        es = "Caballero carmesí (S)"
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.Text
    {
        en = "Hight Elf (S)"
        es = "Alto elfo (S)"
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.Text
    {
        en = "Sky Warden (S)"
        es = "Guardián del cielo (S)"
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.Text
    {
        en = "Demon Slayer (S)"
        es = "Cazademonios (S)"
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.getResult
    // en = "apage3"  // identificador de pantalla de evento, no se muestra
    // context: xxcustom_hero_intro_event.create.m.Screens.push().start._event.m.Title
    {
        en = "Page 2"
        es = "Página 2"
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.Text
    {
        en = "Holy Knight (S)"
        es = "Caballero sagrado (S)"
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.Text
    {
        en = "Martial Master (S)"
        es = "Maestro marcial (S)"
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.Text
    {
        en = "Hedge Mage (S)"
        es = "Mago errante (S)"
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.Text
    {
        en = "Warlock (S)"
        es = "Brujo (S)"
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().start._event.m.Title
    {
        en = "Page 3"
        es = "Página 3"
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.Text
    {
        en = "Test (cheat)"
        es = "Prueba (truco)"
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().start._event.m.Title
    {
        en = "Page 4"
        es = "Página 4"
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_74.png[/img]{Think carefully and act wisely to survive in this wild and dangerous world. Good luck. \n\n[color=#56e64c]The game is over when the avatar character dies.[/color]}"
        es = "[img]gfx/ui/events/event_74.png[/img]{Piensa bien y actúa con cabeza para sobrevivir en este mundo salvaje y peligroso. Buena suerte. \n\n[color=#56e64c]La partida termina cuando muere el personaje avatar.[/color]}"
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
        es = "Como Guardia real experimentado y muy bien entrenado, %name% ha dedicado su vida a proteger a la familia real, cumpliendo con sus deberes con aplomo y una lealtad inquebrantable."
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().start.xxlonexx.setTitle()
    {
        en = "Holy Knight"
        es = "Caballero sagrado"
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().start.xxlonexx.getBackground().m.RawDescription
    {
        en = "True to their sacred oath, %name% the Holy Knight charges forward with a noble purpose, ready to face any foe that threatens to snuff out the justice."
        es = "Fiel a su sagrado juramento, %name%, Caballero sagrado, carga hacia delante con un propósito noble, dispuesto a enfrentarse a cualquier enemigo que amenace con apagar la justicia."
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().start.xxlonexx.setTitle()
    {
        en = "Martial Master"
        es = "Maestro marcial"
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().start.xxlonexx.getBackground().m.RawDescription
    {
        en = "Having reached the pinnacle through relentless training, %name% stands as one who has forged body and mind into one, confronting all foes with unshakable resolve to prove their martial path."
        es = "Tras alcanzar la cima mediante un entrenamiento implacable, %name% es alguien que ha forjado cuerpo y mente en uno solo, y se enfrenta a todos sus enemigos con una determinación inquebrantable para demostrar su senda marcial."
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().start.xxlonexx.setTitle()
    {
        en = "Hedge Mage"
        es = "Mago errante"
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().start.xxlonexx.getBackground().m.RawDescription
    {
        en = "Wandering without a fixed abode, %name% pursues the secrets of magic through endless inquiry, risking all in exchange for knowledge and power."
        es = "Errante y sin morada fija, %name% persigue los secretos de la magia mediante una indagación sin fin, arriesgándolo todo a cambio de conocimiento y poder."
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().start.xxlonexx.setTitle()
    {
        en = "Warlock"
        es = "Brujo"
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().start.xxlonexx.getBackground().m.RawDescription
    {
        en = "Embracing forbidden forces to surpass mortal limits, %name% communes with beings beyond the veil, a dangerous presence capable of unsettling the very order of the world through sheer will"
        es = "Abrazando fuerzas prohibidas para superar los límites mortales, %name% comulga con seres de más allá del velo, una presencia peligrosa capaz de trastocar el mismo orden del mundo por pura fuerza de voluntad"
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_78.png[/img]{The world is a dangerous place. Robbers and pillagers lay in ambush by the roads, wild beasts roam the dark forests and orc tribes are restless beyond the boundaries of civilization. There are rumors even of dark magic being at work, the dead rising from their graves and walking again. There is plenty of opportunity to earn good money, whether by taking on contracts you can find in the villages and cities all over the land, or by venturing out on your own to explore and raid. \n\n[color=#56e64c]Choose a background for your mercenaries[/color]}"
        es = "[img]gfx/ui/events/event_78.png[/img]{El mundo es un lugar peligroso. Ladrones y saqueadores acechan en los caminos, bestias salvajes merodean por los bosques oscuros y las tribus de orcos se agitan más allá de las fronteras de la civilización. Hay incluso rumores de magia oscura en acción, de muertos que se levantan de sus tumbas y vuelven a caminar. Hay muchas oportunidades de ganar buen dinero, ya sea aceptando los contratos que se encuentran en los pueblos y ciudades de toda la tierra, o aventurándose por cuenta propia a explorar y saquear. \n\n[color=#56e64c]Elige un trasfondo para tus mercenarios[/color]}"
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.Text
    {
        en = "Beastkin"
        es = "Semibestia"
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.getResult
    // en = "GX"  // identificador de pantalla de evento, no se muestra
    // en = "Goblin"
    // en base_es
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.Text
    {
        en = "Lizardman"
        es = "Hombre lagarto"
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.getResult
    // en = "bpage6"  // identificador de pantalla de evento, no se muestra
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.getResult
    // en = "bpage2"  // identificador de pantalla de evento, no se muestra
    // context: xxcustom_hero_intro_event.create.m.Screens.push().start._event.m.Title
    {
        en = "Page 1B"
        es = "Página 1B"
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
    // en = "bpage3"  // identificador de pantalla de evento, no se muestra
    // context: xxcustom_hero_intro_event.create.m.Screens.push().start._event.m.Title
    {
        en = "Page 2B"
        es = "Página 2B"
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.Text
    {
        en = "Druid"
        es = "Druida"
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.Text
    {
        en = "Dark Elf"
        es = "Elfo oscuro"
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.Text
    {
        en = "Jotun"
        es = "Jotun"
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.Text
    {
        en = "Gray Clan"
        es = "Clan Gris"
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.getResult
    // en = "bpage4"  // identificador de pantalla de evento, no se muestra
    // context: xxcustom_hero_intro_event.create.m.Screens.push().start._event.m.Title
    {
        en = "Page 3B"
        es = "Página 3B"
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
        es = "Wulin"
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.Text
    {
        en = "Dwarf"
        es = "Enano"
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.getResult
    // en = "bpage5"  // identificador de pantalla de evento, no se muestra
    // context: xxcustom_hero_intro_event.create.m.Screens.push().start._event.m.Title
    {
        en = "Page 4B"
        es = "Página 4B"
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.Text
    {
        en = "Human Male"
        es = "Humano"
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.Text
    {
        en = "Human Female"
        es = "Humana"
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.Text
    {
        en = "Crimson Elf Female"
        es = "Elfa carmesí"
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.Text
    {
        en = "Umbra Female"
        es = "Umbra (mujer)"
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().start._event.m.Title
    {
        en = "Page 5B"
        es = "Página 5B"
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.Text
    {
        en = "Elf Female"
        es = "Elfa"
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Options.Text
    {
        en = "Back to single avatar selection"
        es = "Volver a la elección de un solo avatar"
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().start._event.m.Title
    {
        en = "Page 6B"
        es = "Página 6B"
    }
    // context: xxcustom_hero_intro_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_74.png[/img]{Think carefully and act wisely to survive in this wild and dangerous world. Good luck. \n\n[color=#56e64c]The game ends when all 12 starting members die.[/color]}"
        es = "[img]gfx/ui/events/event_74.png[/img]{Piensa bien y actúa con cabeza para sobrevivir en este mundo salvaje y peligroso. Buena suerte. \n\n[color=#56e64c]La partida termina cuando mueren los 12 miembros iniciales.[/color]}"
    }
    // FILE: scripts\events\events\xxbanditcamp_enter_event.nut
    // context: xxbanditcamp_enter_event.create.m.Title
    {
        en = "At the bandit hideout..."
        es = "En la guarida de bandidos..."
    }
    // context: xxbanditcamp_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_54.png[/img]A sinister presence can be felt at the bandit hideout. It seems they have joined forces with exotic villains."
        es = "[img]gfx/ui/events/event_54.png[/img]Se percibe una presencia siniestra en la guarida de bandidos. Parece que han unido fuerzas con villanos exóticos."
    }
    // context: xxbanditcamp_enter_event.create.m.Screens.push().Options.getResult.mob
    // en = "necromancer"  // nombre de fichero del enemigo
    // en = "Retreat!"
    // en base_es
    // context: xxbanditcamp_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_112.png[/img]The fierce battle has ended. It's time to gather the loot."
        es = "[img]gfx/ui/events/event_112.png[/img]La feroz batalla ha terminado. Es hora de recoger el botín."
    }
    // context: xxbanditcamp_enter_event.create.m.Screens.push().start.List.push().text
    {
        en = "You gain 5000 crowns"
        es = "Obtienes 5000 coronas"
    }
    // context: xxbanditcamp_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_88.png[/img]Defeated in battle. Barely escaped with only life."
        es = "[img]gfx/ui/events/event_88.png[/img]Derrotados en la batalla. Apenas escaparon con vida."
    }
    // context: xxbanditcamp_enter_event.create.m.Screens.push().Options.Text
    {
        en = "Shouldn't have come here..."
        es = "No deberíamos haber venido..."
    }
    // FILE: scripts\events\events\xxblackdragontown_enter_event.nut
    // context: xxblackdragontown_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_50.png[/img]{A gigantic and violent creature, the Black Dragon is one of the most vicious creatures. He possesses high intelligence and boundless hostility towards humans, and has amassed an army of his own. Allied forces have rallied to thwart his world-destroying ambitions. Your mercenary group can engage in battle for the future of humanity and a promised reward worth more than that.}"
        es = "[img]gfx/ui/events/event_50.png[/img]{Criatura gigantesca y violenta, el Dragón negro es una de las criaturas más crueles. Posee una gran inteligencia y una hostilidad sin límites hacia los humanos, y ha reunido un ejército propio. Las fuerzas aliadas se han congregado para frustrar sus ambiciones de destruir el mundo. Tu grupo de mercenarios puede entrar en combate por el futuro de la humanidad y por una recompensa prometida que vale más que eso.}"
    }
    // context: xxblackdragontown_enter_event.create.m.Screens.push().Options.Text
    {
        en = "Prepare for Battle!"
        es = "¡Prepárense para la batalla!"
    }
    // en = "Fall back!"
    // en base_es
    // context: xxblackdragontown_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_04.png[/img]{The evil beast that sought to destroy mankind is slain. The few surviving enemies flee, and a victory feast and rewards are prepared for the heroes. The party eats and drinks plenty of beer and food to wash away the fatigue of battle. After resting, you receive your rewards and set off on the next journey.}"
        es = "[img]gfx/ui/events/event_04.png[/img]{La bestia maligna que pretendía destruir a la humanidad ha sido abatida. Los pocos enemigos supervivientes huyen, y se preparan un banquete de la victoria y recompensas para los héroes. El grupo come y bebe cerveza y comida en abundancia para quitarse de encima el cansancio de la batalla. Tras descansar, recibes tus recompensas y partes hacia el siguiente viaje.}"
    }
    // context: xxblackdragontown_enter_event.create.m.Screens.push().start.bro.improveMood()
    {
        en = "Morale has risen."
        es = "La moral ha subido."
    }
    // context: xxblackdragontown_enter_event.create.m.Screens.push().start.List.push().text
    {
        en = "You gain 30000 gold"
        es = "Obtienes 30000 coronas"
    }
    // context: xxblackdragontown_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_88.png[/img]{What the hell is this place? Seeing an escape opportunity, you decide to run away from this place.}"
        es = "[img]gfx/ui/events/event_88.png[/img]{¿Qué demonios es este lugar? Al ver una oportunidad de escapar, decides huir de aquí.}"
    }
    // FILE: scripts\events\events\xxblackstatuetown_enter_event.nut
    // context: xxblackstatuetown_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_116.png[/img]{The black rock statue is modeled after a legendary figure from the ancient kingdom. The ancient kingdom possessed great technology and civilization, but it was destroyed for some unknown reason, and only this gigantic statue is the last remnant of its glorious past. Legend has it that mysterious treasures are buried here, but dangerous beings guard them. Now you have to choose. Will you take the risk and go on a treasure hunt, or will you just pass by the statue?}"
        es = "[img]gfx/ui/events/event_116.png[/img]{La estatua de roca negra está hecha a imagen de una figura legendaria del antiguo reino. El antiguo reino poseía una gran tecnología y civilización, pero fue destruido por alguna razón desconocida, y esta estatua gigantesca es el último vestigio de su glorioso pasado. Según la leyenda, aquí hay tesoros misteriosos enterrados, pero los guardan seres peligrosos. Ahora tienes que elegir. ¿Correrás el riesgo y emprenderás la búsqueda del tesoro, o pasarás de largo junto a la estatua?}"
    }
    // context: xxblackstatuetown_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_116.png[/img]{Enemies standing in your way are no longer here. After finding all the useful items, you leave.}"
        es = "[img]gfx/ui/events/event_116.png[/img]{Los enemigos que se interponían en tu camino ya no están. Tras encontrar todos los objetos útiles, te marchas.}"
    }
    // context: xxblackstatuetown_enter_event.create.m.Screens.push().start.List.push().text
    {
        en = "You gain 10000 gold"
        es = "Obtienes 10000 coronas"
    }
    // FILE: scripts\events\events\xxculttown_enter_event.nut
    // context: xxculttown_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_111.png[/img]{This abandoned village is being taken over by maddened cultists. The cultists kidnap innocent victims here and sacrifice them to their god.}"
        es = "[img]gfx/ui/events/event_111.png[/img]{Este pueblo abandonado está siendo ocupado por cultistas enloquecidos. Los cultistas secuestran a víctimas inocentes y las sacrifican aquí a su dios.}"
    }
    // context: xxculttown_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_111.png[/img]{The bloody battle is over. You and your companions have scoured the area for valuables. After collecting all the valuables, the party decided to leave.}"
        es = "[img]gfx/ui/events/event_111.png[/img]{La sangrienta batalla ha terminado. Tú y tus compañeros han rastreado la zona en busca de objetos de valor. Tras recoger todo lo valioso, el grupo decidió marcharse.}"
    }
    // FILE: scripts\events\events\xxdarkstartown_enter_event.nut
    // context: xxdarkstartown_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_154.png[/img]{A long time ago, there was a great city with a brilliant civilization. It prospered for ages, but one day it was destroyed by a dark star that fell from the sky. This ruined place remained abandoned for a long time, and is now occupied by fanatics who worship the Dark Star.}"
        es = "[img]gfx/ui/events/event_154.png[/img]{Hace mucho tiempo, hubo una gran ciudad de brillante civilización. Prosperó durante eras, pero un día fue destruida por una estrella oscura caída del cielo. Este lugar en ruinas permaneció abandonado mucho tiempo, y ahora lo ocupan fanáticos que adoran a la Estrella oscura.}"
    }
    // context: xxdarkstartown_enter_event.create.m.Screens.push().Options.getResult._event.registerToShowAfterCombat()
    // en = "VictoryA"  // identificador de pantalla de evento, no se muestra
    // context: xxdarkstartown_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_28.png[/img]The fierce battle is over, but it is too early to celebrate. This place still feels dangerous. A quick search must be finished to gather useful items and leave this place. What will be the focus of the search?\n\n[color=#56e64c]You can only recruit one Epic Hero per game.[/color]"
        es = "[img]gfx/ui/events/event_28.png[/img]El feroz combate ha terminado, pero es pronto para celebrarlo. Este lugar aún parece peligroso. Hay que terminar un registro rápido para reunir objetos útiles y marcharse de aquí. ¿En qué se centrará la búsqueda?\n\n[color=#56e64c]Solo puedes reclutar un Héroe épico por partida.[/color]"
    }
    // context: xxdarkstartown_enter_event.create.m.Screens.push().Options.Text
    {
        en = "Survivor (Epic Hero Joins)"
        es = "Superviviente (se une un Héroe épico)"
    }
    // context: xxdarkstartown_enter_event.create.m.Screens.push().Options.getResult
    // en = "VictoryB"  // identificador de pantalla de evento, no se muestra
    // context: xxdarkstartown_enter_event.create.m.Screens.push().Options.getResult
    // en = "VictoryC"  // identificador de pantalla de evento, no se muestra
    // context: xxdarkstartown_enter_event.create.m.Screens.push().Options.Text
    {
        en = "Item"
        es = "Objetos"
    }
    // context: xxdarkstartown_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_28.png[/img]A survivor has been found during the search. Having survived this hellish place, they must be a seasoned warrior. Impressed by your heroic deeds, they wish to join your mercenary group."
        es = "[img]gfx/ui/events/event_28.png[/img]Durante el registro se ha encontrado a un superviviente. Para haber sobrevivido en este lugar infernal, debe de ser un guerrero curtido. Impresionado por tus hazañas heroicas, desea unirse a tu grupo de mercenarios."
    }
    // context: xxdarkstartown_enter_event.create.m.Screens.push().Options.Text
    {
        en = "Welcome."
        es = "Bienvenido."
    }
    // context: xxdarkstartown_enter_event.create.m.Screens.push().start.List.push().text
    {
        en = "A new brother joins the party"
        es = "Un nuevo hermano se une a la compañía"
    }
    // context: xxdarkstartown_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_154.png[/img]{You obtained useful items. Among them were rare objects you had neither seen nor heard of before. After securing enough loot, you prepare to leave.}"
        es = "[img]gfx/ui/events/event_154.png[/img]{Has obtenido objetos útiles. Entre ellos había objetos raros que nunca habías visto ni oído mencionar. Tras asegurar suficiente botín, te preparas para partir.}"
    }
    // context: xxdarkstartown_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_88.png[/img]What the hell is this place? Seeing an escape opportunity, you decide to run away from this place."
        es = "[img]gfx/ui/events/event_88.png[/img]¿Qué demonios es este lugar? Al ver una oportunidad de escapar, decides huir de aquí."
    }
    // FILE: scripts\events\events\xxdragontown_enter_event.nut
    // context: xxdragontown_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_36.png[/img]{Deep scars and burns are visible on the earth. This place where there is no life form and only silence flows, it must be the dragon nest in the stories of the old men. People say the dragons went extinct a long time ago, but the heat is proof that the nest's owner stayed there until recently. Soon there was a sound like thunder from the sky, and a great shadow swallowed the earth. If the old tales of the old men are true, the owner of this nest will attack the invaders mercilessly.}"
        es = "[img]gfx/ui/events/event_36.png[/img]{En la tierra se ven cicatrices profundas y quemaduras. Este lugar sin ninguna forma de vida, donde solo fluye el silencio, debe de ser el nido de dragón de las historias de los viejos. La gente dice que los dragones se extinguieron hace mucho, pero el calor demuestra que el dueño del nido estuvo aquí hasta hace poco. Pronto se oyó un sonido como de trueno desde el cielo, y una gran sombra engulló la tierra. Si los viejos cuentos de los ancianos son ciertos, el dueño de este nido atacará sin piedad a los intrusos.}"
    }
    // context: xxdragontown_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_04.png[/img]Useful items have been secured. Some rare objects are among them. After gathering enough loot, preparations for a quick departure are made."
        es = "[img]gfx/ui/events/event_04.png[/img]Se han asegurado objetos útiles. Entre ellos hay algunos objetos raros. Tras reunir suficiente botín, se hacen los preparativos para una partida rápida."
    }
    // context: xxdragontown_enter_event.create.m.Screens.push().Options.Text
    {
        en = "Good."
        es = "Bien."
    }
    // FILE: scripts\events\events\xxghoultown_enter_event.nut
    // context: xxghoultown_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_69.png[/img]{Occupied by venomous beasts and feral monsters, this place reeks of a disgusting stench and oppressive gloom. Drawn by the scent of fresh human flesh, a horde of monsters emerges from the darkness.}"
        es = "[img]gfx/ui/events/event_69.png[/img]{Ocupado por bestias venenosas y monstruos salvajes, este lugar apesta a un hedor repugnante y a una penumbra opresiva. Atraída por el olor a carne humana fresca, una horda de monstruos surge de la oscuridad.}"
    }
    // context: xxghoultown_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_131.png[/img]{The fierce battle is over. You and your companions have scoured the area for valuables. After collecting all the valuables, the party decided to leave.}"
        es = "[img]gfx/ui/events/event_131.png[/img]{El feroz combate ha terminado. Tú y tus compañeros han rastreado la zona en busca de objetos de valor. Tras recoger todo lo valioso, el grupo decidió marcharse.}"
    }
    // context: xxghoultown_enter_event.create.m.Screens.push().start.List.push().text
    {
        en = "You gain 10000 crowns"
        es = "Obtienes 10000 coronas"
    }
    // FILE: scripts\events\events\xxinfidungeon_enter_event.nut
    // context: xxinfidungeon_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_132.png[/img]{This evil place is a disaster brought about by the endless desires of the wizards. Hallucinations materialize, and those who set foot here never return. It feels as though sinister beings are lurking.\n\n%SPEECH_START%Damn, only fools would be obsessed with treasure and come here!%SPEECH_OFF%%randombrother% grumbles. You nod and smile bitterly. Many adventurers and villains have come here in search of something valuable, only to meet their end. Now, you are searching the area to confirm the rumors.}"
        es = "[img]gfx/ui/events/event_132.png[/img]{Este lugar maligno es un desastre provocado por los deseos sin fin de los magos. Las alucinaciones se materializan, y quienes ponen un pie aquí jamás regresan. Se siente como si seres siniestros estuvieran al acecho.\n\n%SPEECH_START%¡Maldición, solo los necios se obsesionarían con un tesoro y vendrían aquí!%SPEECH_OFF%%randombrother% refunfuña. Asientes y sonríes con amargura. Muchos aventureros y villanos han venido aquí en busca de algo valioso, solo para encontrar su fin. Ahora registras la zona para confirmar los rumores.}"
    }
    // context: xxinfidungeon_enter_event.create.m.Screens.push().Options.Text
    {
        en = "Let's be careful and look around."
        es = "Vamos con cuidado y echemos un vistazo."
    }
    // context: xxinfidungeon_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_132.png[/img]{The fierce battle is over. You and your companions have scoured the area for valuables. After collecting all the valuables, the party decided to leave.}"
        es = "[img]gfx/ui/events/event_132.png[/img]{La feroz batalla ha terminado. Tú y tus compañeros han registrado la zona en busca de objetos de valor. Tras recoger todo lo valioso, el grupo decidió marcharse.}"
    }
    // context: xxinfidungeon_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_88.png[/img]{What the hell is this madness place? Seeing an escape opportunity, you decide to run away from this place.}"
        es = "[img]gfx/ui/events/event_88.png[/img]{¿Qué demonios es este lugar de locura? Al ver una oportunidad de escapar, decides huir de aquí.}"
    }
    // FILE: scripts\events\events\xxknighttown_enter_event.nut
    // context: xxknighttown_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_78.png[/img]{This region has fertile land and a merciful monarch, making the people happy. There were many enemies who were aiming for this fertile land, but the lord and the people overcame the ordeal with one heart. Unfortunately, the Order of the Griffin, called the strongest Knights on the continent, invaded this land. The lord and the people have asked you for help to defeat them. Are you ready to make your worst enemy for a little sympathy and valuable material rewards?}"
        es = "[img]gfx/ui/events/event_78.png[/img]{Esta región tiene tierras fértiles y un monarca misericordioso, lo que hace feliz a su gente. Hubo muchos enemigos que codiciaban estas tierras fértiles, pero el señor y su pueblo superaron la prueba con un solo corazón. Por desgracia, la Orden del Grifo, llamada los Caballeros más fuertes del continente, ha invadido estas tierras. El señor y su pueblo te han pedido ayuda para derrotarlos. ¿Estás listo para granjearte el peor de los enemigos a cambio de un poco de compasión y valiosas recompensas materiales?}"
    }
    // context: xxknighttown_enter_event.create.m.Screens.push().Options.Text
    {
        en = "We will protect your people"
        es = "Protegeremos a tu pueblo"
    }
    // context: xxknighttown_enter_event.create.m.Screens.push().Options.getResult
    // en = "AA"  // identificador de pantalla devuelto por getResult, no se muestra
    // context: xxknighttown_enter_event.create.m.Screens.push().Options.Text
    {
        en = "Nonsense! We can't take this risk"
        es = "¡Tonterías! No podemos correr ese riesgo"
    }
    // context: xxknighttown_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_78.png[/img]{The lord and his people are very grateful for your courageous decision. Now is the time to prepare for the great battle. Do you want to go into battle with them? Or would you only go out with your troops?}"
        es = "[img]gfx/ui/events/event_78.png[/img]{El señor y su pueblo están muy agradecidos por tu valiente decisión. Ahora es el momento de prepararse para la gran batalla. ¿Quieres ir a la batalla con ellos? ¿O saldrás solo con tus tropas?}"
    }
    // context: xxknighttown_enter_event.create.m.Screens.push().Options.Text
    {
        en = "Let's defeat the enemy together"
        es = "Derrotemos juntos al enemigo"
    }
    // context: xxknighttown_enter_event.create.m.Screens.push().Options.Text
    {
        en = "We have enough troops to defeat them. You and your men focus on defense."
        es = "Tenemos tropas de sobra para derrotarlos. Tú y tus hombres, concéntrense en la defensa."
    }
    // context: xxknighttown_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_87.png[/img]{You have triumphed against the greatest army in history. The lord and his people praise you for your deeds. This battle will be remembered forever. But what is more important to a mercenary is a reward worthy of it.}"
        es = "[img]gfx/ui/events/event_87.png[/img]{Has triunfado contra el mayor ejército de la historia. El señor y su pueblo alaban tus hazañas. Esta batalla será recordada para siempre. Pero lo que más importa a un mercenario es una recompensa digna de ella.}"
    }
    // context: xxknighttown_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_24.png[/img]{You have won the greatest army in history without any help. The lord and his people praise you for your deeds. This battle will be remembered forever. But what is more important to a mercenary is a reward worthy of it.}"
        es = "[img]gfx/ui/events/event_24.png[/img]{Has vencido al mayor ejército de la historia sin ayuda alguna. El señor y su pueblo alaban tus hazañas. Esta batalla será recordada para siempre. Pero lo que más importa a un mercenario es una recompensa digna de ella.}"
    }
    // context: xxknighttown_enter_event.create.m.Screens.push().Options.Text
    {
        en = "Received more rewards than promised."
        es = "Recibimos más de lo prometido."
    }
    // context: xxknighttown_enter_event.create.m.Screens.push().start.List.push().text
    {
        en = "You gain 15000 gold"
        es = "Ganas 15000 coronas"
    }
    // FILE: scripts\events\events\xxmagetown_enter_event.nut
    // context: xxmagetown_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_108.png[/img]{A mystical aura wafted around the gigantic wizard tower. As your party approached the tower, in an instant, a blue mist filled the surroundings. As the mist cleared, an old man in a fancy robe appeared with a group of troops. The old man opened his mouth with a solemn voice.%SPEECH_ON%I am the master of the tower and the ruler of this area. No army can set foot on my tower. Mercenaries, leave my tower now!%SPEECH_OFF%Fighting an army of wizard is a risky move, but there will be something very rare in the tower. You have to make a choice.}"
        es = "[img]gfx/ui/events/event_108.png[/img]{Un aura mística flotaba alrededor de la gigantesca torre del mago. Cuando tu grupo se acercó a la torre, en un instante, una niebla azul llenó los alrededores. Al disiparse la niebla, un anciano con una túnica elegante apareció junto a un grupo de tropas. El anciano abrió la boca con voz solemne.%SPEECH_ON%Soy el amo de la torre y el soberano de esta zona. Ningún ejército puede poner un pie en mi torre. Mercenarios, ¡abandonen mi torre ahora mismo!%SPEECH_OFF%Luchar contra un ejército de magos es una jugada arriesgada, pero en la torre habrá algo muy raro. Tienes que tomar una decisión.}"
    }
    // context: xxmagetown_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_56.png[/img]The fierce battle has ended. It's time to gather the loot."
        es = "[img]gfx/ui/events/event_56.png[/img]La feroz batalla ha terminado. Es hora de recoger el botín."
    }
    // context: xxmagetown_enter_event.create.m.Screens.push().start.bro.improveMood()
    {
        en = "Morale has risen"
        es = "La moral ha subido"
    }
    // FILE: scripts\events\events\xxogretown_enter_event.nut
    // context: xxogretown_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_123.png[/img]{A stench of death and fear fills the air. A gigantic evil alive since the mythic age rules over this place. A being filled with unimaginable malice and hunger will show no mercy to anyone who dares to trespass on its domain.}"
        es = "[img]gfx/ui/events/event_123.png[/img]{Un hedor a muerte y miedo llena el aire. Un mal gigantesco, vivo desde la era de los mitos, gobierna este lugar. Un ser lleno de una malicia y un hambre inimaginables no mostrará piedad con nadie que ose invadir sus dominios.}"
    }
    // FILE: scripts\events\events\xxruinedtown_enter_event.nut
    // context: xxruinedtown_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_71.png[/img]{This town has been destroyed, reduced to ashes. Every single survivor has either fled or been slaughtered. The Guild has placed a massive bounty on this location. As you step deeper into the wreckage, whatever butchered this place is now turning its gaze toward you. It is none other than...}"
        es = "[img]gfx/ui/events/event_71.png[/img]{Este pueblo ha sido destruido, reducido a cenizas. Todos los supervivientes han huido o han sido masacrados. El Gremio ha puesto una enorme recompensa por este lugar. Mientras te adentras entre los escombros, lo que sea que masacró este lugar vuelve ahora su mirada hacia ti. No es otra cosa que...}"
    }
    // context: xxruinedtown_enter_event.create.m.Screens.push().start.Options[0].Text
    {
        en = "Bandits!"
        es = "¡Bandidos!"
    }
    // context: xxruinedtown_enter_event.create.m.Screens.push().start.Options[0].Text
    {
        en = "Undead!"
        es = "¡No muertos!"
    }
    // context: xxruinedtown_enter_event.create.m.Screens.push().start.Options[0].Text
    {
        en = "Orcs!"
        es = "¡Orcos!"
    }
    // context: xxruinedtown_enter_event.create.m.Screens.push().start.Options[0].Text
    {
        en = "Infected!"
        es = "¡Infectados!"
    }
    // context: xxruinedtown_enter_event.create.m.Screens.push().start.Options[0].Text
    {
        en = "Demons!"
        es = "¡Demonios!"
    }
    // context: xxruinedtown_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_68.png[/img]{The bloody battle is over. It would be best to collect the useful items and leave this place.}"
        es = "[img]gfx/ui/events/event_68.png[/img]{La sangrienta batalla ha terminado. Lo mejor sería recoger los objetos útiles y abandonar este lugar.}"
    }
    // context: xxruinedtown_enter_event.create.m.Screens.push().Options.Text
    {
        en = "It's done"
        es = "Está hecho"
    }
    // en = "You gain <item:str>"
    // en base_es
    // context: xxruinedtown_enter_event.create.m.Screens.push().start.List.push().text
    // en = "You gain <money> crowns"  // mismo patrón que otro par: You gain <money:int> crowns
    // context: xxruinedtown_enter_event.create.m.Screens.push().start.List.push().text
    {
        en = "The Guild has placed a bounty on another location."
        es = "El Gremio ha puesto una recompensa por otro lugar."
    }
    // FILE: scripts\events\events\xxswordtown_enter_event.nut
    // context: xxswordtown_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_20.png[/img]{You have reached the Hall of Proving, a swordsmanship academy that has produced many legendary swordmasters. Those who graduate from the Hall of Proving usually follow the path of the sword throughout their lives and prove their worth as warriors. The secret books kept in the battlefield of proof are treasures that any warrior would covet. If you want to enter this place, you can only do so if your outstanding skills are recognized through a confrontation with the sword masters guarding this place.}"
        es = "[img]gfx/ui/events/event_20.png[/img]{Has llegado a la Sala de la prueba, una academia de esgrima que ha producido muchos maestros espadachines legendarios. Quienes se gradúan en la Sala de la prueba suelen seguir el camino de la espada durante toda su vida y demuestran su valía como guerreros. Los libros secretos que se guardan en el campo de batalla de la prueba son tesoros que cualquier guerrero codiciaría. Si quieres entrar en este lugar, solo podrás hacerlo si tus extraordinarias habilidades son reconocidas en un enfrentamiento con los maestros de la espada que lo custodian.}"
    }
    // context: xxswordtown_enter_event.create.m.Screens.push().Options.getResult.setDisciple._entity.setName()
    {
        en = "Sword Disciple"
        es = "Discípulo de la espada"
    }
    // context: xxswordtown_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_68.png[/img]{Your mercenary group has defeated numerous Sword Masters and earned the right to enter this place. You gather useful items from the secret book and prepare to leave this place.}"
        es = "[img]gfx/ui/events/event_68.png[/img]{Tu grupo de mercenarios ha derrotado a numerosos Maestros de la espada y se ha ganado el derecho a entrar en este lugar. Recoges objetos útiles del libro secreto y te preparas para marcharte.}"
    }
    // context: xxswordtown_enter_event.create.m.Screens.push().Options.Text
    {
        en = "We will use these well."
        es = "Les daremos buen uso."
    }
    // FILE: scripts\events\events\xxthieftown_enter_event.nut
    // context: xxthieftown_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_31.png[/img]{At one time the city was a symbol and hope for the people who rose up against the oppression of the nobility. However, its innocence has disappeared and it is now a fortress for villains.}"
        es = "[img]gfx/ui/events/event_31.png[/img]{En su día la ciudad fue un símbolo y una esperanza para la gente que se alzó contra la opresión de la nobleza. Sin embargo, su inocencia ha desaparecido y ahora es una fortaleza de villanos.}"
    }
    // context: xxthieftown_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_68.png[/img]{The bloody battle is over. You and your companions have scoured the town for valuables. After collecting all the valuables, your party decided to leave this place.}"
        es = "[img]gfx/ui/events/event_68.png[/img]{La sangrienta batalla ha terminado. Tú y tus compañeros han registrado el pueblo en busca de objetos de valor. Tras recoger todo lo valioso, tu grupo decidió abandonar este lugar.}"
    }
    // context: xxthieftown_enter_event.create.m.Screens.push().Options.Text
    {
        en = "We will use these well. Rest in peace."
        es = "Les daremos buen uso. Descansa en paz."
    }
    // FILE: scripts\events\events\xxtreetown_enter_event.nut
    // context: xxtreetown_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_44.png[/img]{A huge and majestic old tree that looks like something out of a story stands before you. As you approach the tree, a voice whispers in the wind, warning you.%SPEECH_ON%Stop, human! Don't come any closer!%SPEECH_OFF%A group of warriors is aiming their bows at you. They have beautiful features with long ears and a grace not found in orcs or goblins. They are elves.%SPEECH_ON%Humans are not welcome in this forest. Go back and never set foot here again.%SPEECH_OFF%You must choose. Will you fight them or retreat?}"
        es = "[img]gfx/ui/events/event_44.png[/img]{Un árbol viejo, enorme y majestuoso, que parece sacado de un cuento, se alza ante ti. Al acercarte al árbol, una voz susurra en el viento para advertirte.%SPEECH_ON%¡Detente, humano! ¡No te acerques más!%SPEECH_OFF%Un grupo de guerreros te apunta con sus arcos. Tienen hermosos rasgos, orejas largas y una gracia que no se encuentra en orcos ni goblins. Son elfos.%SPEECH_ON%Los humanos no son bienvenidos en este bosque. Vuelvan atrás y no pongan un pie aquí nunca más.%SPEECH_OFF%Debes elegir. ¿Lucharás contra ellos o te retirarás?}"
    }
    // context: xxtreetown_enter_event.create.m.Screens.push().Options.Text
    {
        en = "Everyone, retreat!"
        es = "¡Todos, retirada!"
    }
    // context: xxtreetown_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_10.png[/img]{The forest is stained with blood and nothing stands in your way anymore. You gather useful things from the odd tree and prepare to leave.}"
        es = "[img]gfx/ui/events/event_10.png[/img]{El bosque está teñido de sangre y ya nada se interpone en tu camino. Recoges cosas útiles del extraño árbol y te preparas para marcharte.}"
    }
    // context: xxtreetown_enter_event.create.m.Screens.push().start.List.push().text
    {
        en = "You gain 5000 gold"
        es = "Ganas 5000 coronas"
    }
    // FILE: scripts\events\events\xxwolftown_enter_event.nut
    // context: xxwolftown_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_118.png[/img]{This huge cave is home to savage beasts. Only fearless fools roam here and become fresh food for the beasts. It is very brave or foolish to step into this place.}"
        es = "[img]gfx/ui/events/event_118.png[/img]{Esta enorme cueva es el hogar de bestias salvajes. Solo los necios sin miedo vagan por aquí y acaban siendo alimento fresco para las bestias. Entrar en este lugar es muy valiente o muy estúpido.}"
    }
    // context: xxwolftown_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_56.png[/img]{You take a deep breath and look around you. The beasts that have long been a nuisance to the area will no longer cause problems.}"
        es = "[img]gfx/ui/events/event_56.png[/img]{Respiras hondo y miras a tu alrededor. Las bestias que durante tanto tiempo han sido un azote para la zona ya no causarán más problemas.}"
    }
    // FILE: scripts\events\events\xxztown_enter_event.nut
    // context: xxztown_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_118.png[/img]Portal magic is a useful but unstable technology. Magic cast without thorough calculation ends up summoning uncontrollable monsters, often creating a dangerous situation like this place. Quite a bit of time has already passed and the portal itself has naturally vanished, but the monsters are still trampling this land. Of course, to mercenaries like you, this crisis is just a lucrative bonanza. You will resolve this situation and obtain a rightful reward from the Adventurer's Guild."
        es = "[img]gfx/ui/events/event_118.png[/img]La magia de portales es una tecnología útil pero inestable. La magia lanzada sin cálculos minuciosos acaba invocando monstruos incontrolables, y a menudo crea una situación peligrosa como la de este lugar. Ya ha pasado bastante tiempo y el portal se ha desvanecido por sí solo, pero los monstruos siguen pisoteando estas tierras. Por supuesto, para mercenarios como tú, esta crisis no es más que un lucrativo filón. Resolverás esta situación y obtendrás una justa recompensa del Gremio de Aventureros."
    }
    // context: xxztown_enter_event.create.m.Screens.push().Options.Text
    {
        en = "Enemies! Prepare for battle!"
        es = "¡Enemigos! ¡Prepárense para la batalla!"
    }
    // context: xxztown_enter_event.create.m.Screens.push().start.List.push().text
    {
        en = "Now, special legendary locations that provide high difficulty and rare rewards appear on the map."
        es = "Ahora aparecen en el mapa lugares legendarios especiales que ofrecen gran dificultad y recompensas raras."
    }
    // context: xxztown_enter_event.spawnTowns.spawnHelper()
    // en = "Ogre4"  // identificador interno de localización con sufijo numérico, no se muestra
    // context: xxztown_enter_event.spawnTowns.spawnHelper()
    // en = "Sword5"  // identificador interno de localización con sufijo numérico, no se muestra
    // context: xxztown_enter_event.spawnTowns.spawnHelper()
    // en = "Ruined6"  // identificador interno de localización con sufijo numérico, no se muestra
    // context: xxztown_enter_event.spawnTowns.spawnHelper()
    // en = "Thief7"  // identificador interno de localización con sufijo numérico, no se muestra
    // context: xxztown_enter_event.spawnTowns.spawnHelper()
    // en = "Ghoul8"  // identificador interno de localización con sufijo numérico, no se muestra
    // context: xxztown_enter_event.spawnTowns.spawnHelper()
    // en = "Red Dragon9"  // identificador interno de localización con sufijo numérico, no se muestra
    // context: xxztown_enter_event.spawnTowns.spawnHelper()
    // en = "Wolf10"  // identificador interno de localización con sufijo numérico, no se muestra
    // context: xxztown_enter_event.spawnTowns.spawnHelper()
    // en = "Mage11"  // identificador interno de localización con sufijo numérico, no se muestra
    // context: xxztown_enter_event.spawnTowns.spawnHelper()
    // en = "Cult12"  // identificador interno de localización con sufijo numérico, no se muestra
    // context: xxztown_enter_event.spawnTowns.spawnHelper()
    // en = "Knight13"  // identificador interno de localización con sufijo numérico, no se muestra
    // context: xxztown_enter_event.spawnTowns.spawnHelper()
    // en = "Infinite14"  // identificador interno de localización con sufijo numérico, no se muestra
    // context: xxztown_enter_event.spawnTowns.spawnHelper()
    // en = "Black Dragon15"  // identificador interno de localización con sufijo numérico, no se muestra
    // context: xxztown_enter_event.spawnTowns.spawnHelper()
    // en = "Black Rock16"  // identificador interno de localización con sufijo numérico, no se muestra
    // context: xxztown_enter_event.spawnTowns.spawnHelper()
    // en = "Dark Star17"  // identificador interno de localización con sufijo numérico, no se muestra
    // FILE: scripts\events\events\xxzzarena_event.nut
    // context: xxzzarena_event.addStatusList._screen.List.push().text
    {
        // text = "You have [color=#e6b71e]" + this.World.Assets.getMoney() + "[/color] crowns"
        mode = "pattern"
        en = "You have [color=#e6b71e]<money:int>[/color] crowns"
        es = "Tienes [color=#e6b71e]<money>[/color] coronas"
    }
    // context: xxzzarena_event.addStatusList._screen.List.push().text
    {
        // text = "You have [color=#bea8ff]" + _event.m.ChaosPoint + "[/color] chaos crystals"
        mode = "pattern"
        en = "You have [color=#bea8ff]<chaos:int>[/color] chaos crystals"
        es = "Tienes [color=#bea8ff]<chaos>[/color] cristales de caos"
    }
    // context: xxzzarena_event.addStatusList._screen.List.push().text
    {
        // text = "You have [color=#a6e7ff]" + _event.m.DivinePoint + "[/color] divine crystals"
        mode = "pattern"
        en = "You have [color=#a6e7ff]<divine:int>[/color] divine crystals"
        es = "Tienes [color=#a6e7ff]<divine>[/color] cristales divinos"
    }
    // context: xxzzarena_event.addStatusList._screen.List.push().text
    {
        // text = "You have [color=#abf2a7]" + _event.m.TimePoint + "[/color] daily action point"
        mode = "pattern"
        en = "You have [color=#abf2a7]<time:int>[/color] daily action point"
        es = "Tienes [color=#abf2a7]<time>[/color] puntos de acción diarios"
    }
    // context: xxzzarena_event.create.m.Title
    {
        en = "In the guild"
        es = "En el gremio"
    }
    // context: xxzzarena_event.create.m.Screens.push().ID
    // en = "Start1"  // identificador de pantalla, no se muestra
    // context: xxzzarena_event.create.m.Screens.push().Text
    {
        en = "[color=#56e64c]Adventure Portal[/color]: Engage in battles of hard difficulty to earn special rewards.\n([color=#d11313]Requirements[/color]: 500 Crowns)\n\n[color=#56e64c]Chaos Portal[/color]: Engage in battles of extreme difficulty to earn Chaos Crystals.\n([color=#d11313]Requirements[/color]: Chaos Potion, or 3000 Crowns)\n\n[color=#56e64c]Chaos Shop[/color]: Use Chaos Crystals to get special items.\n\n[color=#56e64c]Hard Labor[/color]: Struggle to earn your crowns.\n([color=#d11313]Requirements[/color]: 60 daily action point)"
        es = "[color=#56e64c]Portal de aventura[/color]: participa en batallas de dificultad alta para ganar recompensas especiales.\n([color=#d11313]Requisitos[/color]: 500 coronas)\n\n[color=#56e64c]Portal del caos[/color]: participa en batallas de dificultad extrema para ganar cristales de caos.\n([color=#d11313]Requisitos[/color]: Poción de caos o 3000 coronas)\n\n[color=#56e64c]Tienda del caos[/color]: usa cristales de caos para conseguir objetos especiales.\n\n[color=#56e64c]Trabajo duro[/color]: esfuérzate para ganar coronas.\n([color=#d11313]Requisitos[/color]: 60 puntos de acción diarios)"
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.Text
    {
        en = "Adventure Portal"
        es = "Portal de aventura"
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.getResult
    // en = "Battle1"  // identificador de pantalla devuelto por getResult, no se muestra
    // context: xxzzarena_event.create.m.Screens.push().Options.getResult
    // en = "Getout"  // identificador de pantalla devuelto por getResult, no se muestra
    // context: xxzzarena_event.create.m.Screens.push().Options.Text
    {
        en = "Chaos Portal"
        es = "Portal del caos"
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.getResult
    // en = "Start1B"  // identificador de pantalla devuelto por getResult, no se muestra
    // context: xxzzarena_event.create.m.Screens.push().Options.Text
    {
        en = "Chaos Shop"
        es = "Tienda del caos"
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.Text
    {
        en = "Hard Labor"
        es = "Trabajo duro"
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.Text
    {
        en = "Next Page"
        es = "Página siguiente"
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.getResult
    // en = "Start2"  // identificador de pantalla devuelto por getResult, no se muestra
    // context: xxzzarena_event.create.m.Screens.push().Options.Text
    {
        en = "Exit"
        es = "Salir"
    }
    // context: xxzzarena_event.create.m.Screens.push().Text
    {
        en = "[color=#56e64c]Betting on the Fighter[/color]: You are betting crowns on one of two fighters. The higher the payout, the lower the chance of winning.\n([color=#d11313]Requirements[/color]: 100 Crowns + 40 daily action point)\n\n[color=#56e64c]Divine Shop[/color]: Purchase Divine Crystals, or use them to buy special items."
        es = "[color=#56e64c]Apostar por el luchador[/color]: apuestas coronas por uno de dos luchadores. Cuanto mayor es el premio, menor es la probabilidad de ganar.\n([color=#d11313]Requisitos[/color]: 100 coronas + 40 puntos de acción diarios)\n\n[color=#56e64c]Tienda divina[/color]: compra cristales divinos o úsalos para adquirir objetos especiales."
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.Text
    {
        en = "Betting on the Fighter"
        es = "Apostar por el luchador"
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.Text
    {
        en = "Divine Shop"
        es = "Tienda divina"
    }
    // context: xxzzarena_event.create.m.Screens.push().Text
    {
        en = "How would you like to pay the admission fee?"
        es = "¿Cómo quieres pagar la entrada?"
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.Text
    {
        en = "Chaos Potion"
        es = "Poción de caos"
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.getResult
    // en = "Battle2"  // identificador de pantalla devuelto por getResult, no se muestra
    // context: xxzzarena_event.create.m.Screens.push().start.Options.push().Text
    {
        // Text =  rr + " Crowns",
        mode = "pattern"
        en = "<rr:int> Crowns"
        es = "<rr> coronas"
    }
    // context: xxzzarena_event.create.m.Screens.push().Text
    {
        en = "You can use Chaos Crystals to purchase special items."
        es = "Puedes usar cristales de caos para comprar objetos especiales."
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.Text
    {
        en = "400 Crowns (30)"
        es = "400 coronas (30)"
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.Text
    {
        en = "Enhancement Scroll (100)"
        es = "Pergamino de mejora (100)"
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.Text
    {
        en = "Rare Consumables (150)"
        es = "Consumibles raros (150)"
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.Text
    {
        en = "Named Item (100)"
        es = "Objeto de renombre (100)"
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.Text
    {
        en = "Promising Mercenary (350)"
        es = "Mercenario prometedor (350)"
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.getResult
    // en = "NewbroA"  // identificador de pantalla devuelto por getResult, no se muestra
    // context: xxzzarena_event.create.m.Screens.push().Options.Text
    {
        en = "An audience with the Grand Finale (999)"
        es = "Una audiencia con el Gran Final (999)"
    }
    // context: xxzzarena_event.create.m.Screens.push().Text
    {
        en = "Purchasing Divine Crystals costs 5000 Crowns. The drop rates are as follows:\n\n50% chance to get 1–100\n50% chance to get 1\n\nAlso you can use Divine Crystals to purchase special items."
        es = "Comprar cristales divinos cuesta 5000 coronas. Las probabilidades son las siguientes:\n\n50% de probabilidad de obtener de 1 a 100\n50% de probabilidad de obtener 1\n\nAdemás, puedes usar cristales divinos para comprar objetos especiales."
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.Text
    {
        en = "Buy Divine Crystal"
        es = "Comprar cristal divino"
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.Text
    {
        en = "Buy Special Item"
        es = "Comprar objeto especial"
    }
    // context: xxzzarena_event.create.m.Screens.push().Text
    {
        en = "You can use Divine Crystals to purchase special items."
        es = "Puedes usar cristales divinos para comprar objetos especiales."
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.Text
    {
        en = "Mystery Box (20)"
        es = "Caja misteriosa (20)"
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.Text
    {
        en = "Epic Skill BooK (600)"
        es = "Libro de habilidades épico (600)"
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.Text
    {
        en = "Panacea Waterskin (350)"
        es = "Odre de panacea (350)"
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.Text
    {
        en = "Limit Break Potion (1000)"
        es = "Poción de rebasar límites (1000)"
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.Text
    {
        en = "Mysterious Jug (1500)"
        es = "Jarra misteriosa (1500)"
    }
    // context: xxzzarena_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_112.png[/img]{You select a sealed box containing an item and pay the price.%SPEECH_ON%Well, here it is.%SPEECH_OFF%}"
        es = "[img]gfx/ui/events/event_112.png[/img]{Eliges una caja sellada que contiene un objeto y pagas el precio.%SPEECH_ON%Bueno, aquí tienes.%SPEECH_OFF%}"
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.Text
    {
        en = "Thanks"
        es = "Gracias"
    }
    // context: xxzzarena_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_74.png[/img]{The Adventurers' Guild is bustling with those seeking new challenges. By paying a commission fee, they can open a path to dangerous conflict zones through portal magic. There, adventurers will face powerful enemies. Triumph in battle and claim special rewards.}"
        es = "[img]gfx/ui/events/event_74.png[/img]{El Gremio de Aventureros bulle de gente que busca nuevos desafíos. Pagando una comisión, pueden abrir un camino hacia peligrosas zonas de conflicto mediante magia de portales. Allí, los aventureros se enfrentarán a enemigos poderosos. Triunfa en la batalla y reclama recompensas especiales.}"
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.Text
    {
        en = "It's time to work."
        es = "Es hora de trabajar."
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.Text
    {
        en = "Not ready yet."
        es = "Aún no estamos listos."
    }
    // context: xxzzarena_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_22.png[/img]{With the battle drawing to a close, a few enemies beg for mercy. %randombrother% looks to you for what to do next. | The battle is over, but some surviving enemies await your mercy.}"
        es = "[img]gfx/ui/events/event_22.png[/img]{Con la batalla llegando a su fin, unos pocos enemigos suplican clemencia. %randombrother% te mira esperando saber qué hacer ahora. | La batalla ha terminado, pero algunos enemigos supervivientes aguardan tu clemencia.}"
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.Text
    {
        en = "Kill them all."
        es = "Mátenlos a todos."
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.Text
    {
        en = "Chase them away."
        es = "Ahuyéntenlos."
    }
    // context: xxzzarena_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_62.png[/img]{After the battle ended, %companyname% collected the rewards and returned to the village.}"
        es = "[img]gfx/ui/events/event_62.png[/img]{Tras acabar la batalla, %companyname% recogió las recompensas y regresó al pueblo.}"
    }
    // context: xxzzarena_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_88.png[/img]{%companyname% was defeated in the battle, and the surviving members barely fled.}"
        es = "[img]gfx/ui/events/event_88.png[/img]{%companyname% fue derrotada en la batalla, y los miembros supervivientes apenas lograron huir.}"
    }
    // context: xxzzarena_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_89.png[/img]{The Chaos Portal leads to conflict zones inhabited by even more dangerous and hostile entities. In this place, phenomena occur that defy the laws and logic of our world, making every moment a perilous one. However, victory in battle here will reward you with rare and highly valuable treasures.}"
        es = "[img]gfx/ui/events/event_89.png[/img]{El Portal del caos conduce a zonas de conflicto habitadas por entidades aún más peligrosas y hostiles. En este lugar ocurren fenómenos que desafían las leyes y la lógica de nuestro mundo, y cada instante es un peligro. Sin embargo, la victoria en batalla aquí te recompensará con tesoros raros y muy valiosos.}"
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.getResult._event.registerToShowAfterCombat()
    // en = "Victory2"  // identificador de pantalla, no se muestra
    // context: xxzzarena_event.create.m.Screens.push().Options.getResult._event.registerToShowAfterCombat()
    // en = "Defeat2"  // identificador de pantalla, no se muestra
    // context: xxzzarena_event.create.m.Screens.push().start._event.m.Title
    {
        // _event.m.Title = "Chaos Portal : Level " + (aaaxx + 0) + "";
        mode = "pattern"
        en = "Chaos Portal : Level <level:int>"
        es = "Portal del caos: nivel <level>"
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.Text
    {
        en = "Decrease difficulty"
        es = "Reducir dificultad"
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.Text
    {
        en = "Maintain difficulty"
        es = "Mantener dificultad"
    }
    // context: xxzzarena_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_132.png[/img]{A fierce struggle has ended in victory. Secure the loot and prepare to leave this area.\n\n[color=#56e64c]Choose the difficulty for the next battle in the Chaos Portal[/color]}"
        es = "[img]gfx/ui/events/event_132.png[/img]{Una feroz lucha ha terminado en victoria. Asegura el botín y prepárate para abandonar esta zona.\n\n[color=#56e64c]Elige la dificultad de la próxima batalla en el Portal del caos[/color]}"
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.Text
    {
        en = "Increase difficulty + Green vial"
        es = "Aumentar dificultad + Vial verde"
    }
    // context: xxzzarena_event.create.m.Screens.push().start.List.push().text
    {
        // text = "You gain " + rr + " Chaos Crystals (currently " + _event.m.ChaosPoint + ")."
        mode = "pattern"
        en = "You gain <rr:int> Chaos Crystals (currently <chaos:int>)."
        es = "Ganas <rr> cristales de caos (actualmente <chaos>)."
    }
    // context: xxzzarena_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_133.png[/img]{A mercenary with a special talent hopes to join your mercenary group.}"
        es = "[img]gfx/ui/events/event_133.png[/img]{Un mercenario con un talento especial espera unirse a tu grupo de mercenarios.}"
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.Text
    {
        en = "Invite (Slot required)"
        es = "Invitar (requiere hueco)"
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.Text
    {
        en = "Decline (Gain 5000 Crwons)"
        es = "Rechazar (ganas 5000 coronas)"
    }
    // context: xxzzarena_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_50.png[/img]{Every story must come to an end. And now, it is time to place the final period. All the battles fought, the sacrifices made, and the moments of choice you've faced have led to this single moment. Only those who are truly prepared have the right to face this grand finale. Now, the most majestic, legendary, and greatest finale is about to unfold. Are you ready? Now, everything moves toward its end.\n\n[color=#999999]This battle cannot be retreated from once it begins.[/color]}"
        es = "[img]gfx/ui/events/event_50.png[/img]{Toda historia debe llegar a su fin. Y ahora es el momento de poner el punto final. Todas las batallas libradas, los sacrificios hechos y los momentos de decisión que has afrontado te han conducido a este único instante. Solo quienes están verdaderamente preparados tienen derecho a enfrentarse a este gran final. Ahora, el final más majestuoso, legendario y grandioso está a punto de desplegarse. ¿Estás listo? Ahora todo se encamina hacia su fin.\n\n[color=#999999]De esta batalla no es posible retirarse una vez que comienza.[/color]}"
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.Text
    {
        en = "For the most glorious battle!"
        es = "¡Por la batalla más gloriosa!"
    }
    // context: xxzzarena_event.create.m.Screens.push().start._event.m.Title
    {
        en = "An audience with the Grand Finale"
        es = "Una audiencia con el Gran Final"
    }
    // context: xxzzarena_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_28.png[/img]{You did it. You overcame the greatest trials and have finally arrived at this moment. Battling through the storm of fate and navigating the flames of hardship, you have now reached the pinnacle. Now, it is time to face what lies beyond.}"
        es = "[img]gfx/ui/events/event_28.png[/img]{Lo lograste. Superaste las pruebas más grandes y por fin has llegado a este momento. Luchando a través de la tormenta del destino y atravesando las llamas de la adversidad, has alcanzado la cima. Ahora es el momento de enfrentarte a lo que hay más allá.}"
    }
    // context: xxzzarena_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_72.png[/img]{The town was large and prosperous, but there was always a lack of hands for dirty, hard work. Members of %companyname% helped out at a nearby {farm | pig farm | stable | cowshed | brothel | guild }. Someone grumbled irritably.%SPEECH_ON%{I didn't become a mercenary to do this damn thing... | I want to stop doing this fucking shit and do some mercenary work! | Damn, give me some real work instead of this! | This is no work for a mercenary!}%SPEECH_OFF%}"
        es = "[img]gfx/ui/events/event_72.png[/img]{El pueblo era grande y próspero, pero siempre faltaban manos para el trabajo sucio y duro. Los miembros de %companyname% echaron una mano en {una granja | una granja de cerdos | un establo | una vaquería | un burdel | un gremio } de los alrededores. Alguien refunfuñó irritado.%SPEECH_ON%{No me hice mercenario para hacer esta maldita cosa... | ¡Quiero dejar esta puta mierda y hacer trabajo de mercenario! | ¡Maldición, denme trabajo de verdad en vez de esto! | ¡Esto no es trabajo para un mercenario!}%SPEECH_OFF%}"
    }
    // en = "That's enough."
    // en base_es
    // context: xxzzarena_event.create.m.Screens.push().start.List.push().text
    {
        // text = "Earned [color=#56e64c]" + gmoney + "[/color]crowns"
        mode = "pattern"
        en = "Earned [color=#56e64c]<gmoney:int>[/color]crowns"
        es = "Has ganado [color=#56e64c]<gmoney>[/color] coronas"
    }
    // context: xxzzarena_event.create.m.Screens.push().start.bro.worsenMood()
    {
        en = "was disappointed"
        es = "está decepcionado"
    }
    // en = "<bro:str> is exhausted"
    // en base_es
    // context: xxzzarena_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_62.png[/img]{Who would you like to bet on?}"
        es = "[img]gfx/ui/events/event_62.png[/img]{¿Por quién quieres apostar?}"
    }
    // context: xxzzarena_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_62.png[/img]{Victory! You won 100 Crowns.}"
        es = "[img]gfx/ui/events/event_62.png[/img]{¡Victoria! Has ganado 100 coronas.}"
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.Text
    {
        en = "Yes!"
        es = "¡Sí!"
    }
    // context: xxzzarena_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_62.png[/img]{Defeat... You lost 100 Crowns.}"
        es = "[img]gfx/ui/events/event_62.png[/img]{Derrota... Has perdido 100 coronas.}"
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.Text
    {
        en = "No..."
        es = "No..."
    }
    // context: xxzzarena_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_70.png[/img]{Request denied. Please review the requirements.}"
        es = "[img]gfx/ui/events/event_70.png[/img]{Solicitud denegada. Revisa los requisitos.}"
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.Text
    {
        en = "{Feel like shit | What? | Damn! | What a joke}"
        es = "{Qué mierda | ¿Qué? | ¡Maldición! | Vaya broma}"
    }
    // context: xxzzarena_event.create.m.Screens.push().Options.Text
    {
        en = "1000 Crowns (30)"
        es = "1000 coronas (30)"
    }
    // FILE: scripts\events\events\xxzzchangepotion_event.nut
    // context: xxzzchangepotion_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_63.png[/img]{Choose your new look}"
        es = "[img]gfx/ui/events/event_63.png[/img]{Elige tu nuevo aspecto}"
    }
    // context: xxzzchangepotion_event.create.m.Screens.push().Options.getResult
    // en = "apage6"  // identificador de pantalla devuelto por getResult, no se muestra
    // context: xxzzchangepotion_event.create.m.Screens.push().Options.getResult
    // en = "apage5"  // identificador de pantalla devuelto por getResult, no se muestra
    // context: xxzzchangepotion_event.create.m.Screens.push().start._event.m.Title
    {
        en = "Page 5"
        es = "Página 5"
    }
    // en = "Random"
    // en base_es
    // context: xxzzchangepotion_event.create.m.Screens.push().start._event.m.Title
    {
        en = "Page 6"
        es = "Página 6"
    }
    // context: xxzzchangepotion_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_74.png[/img]{Your look has changed.}"
        es = "[img]gfx/ui/events/event_74.png[/img]{Tu aspecto ha cambiado.}"
    }
    // en = "Good"
    // en base_es
    // FILE: scripts\events\events\xxzzchaospotion_event.nut
    // context: xxzzchaospotion_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_82.png[/img]{Select the stats %hedgeknight1% will gain.}"
        es = "[img]gfx/ui/events/event_82.png[/img]{Selecciona los atributos que ganará %hedgeknight1%.}"
    }
    // context: xxzzchaospotion_event.create.m.Screens.push().Options.Text
    // en = "%lsk1name%"  // solo un token de evento, sin texto que traducir
    // context: xxzzchaospotion_event.create.m.Screens.push().Options.Text
    // en = "%lsk2name%"  // solo un token de evento, sin texto que traducir
    // context: xxzzchaospotion_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_74.png[/img]{The potion effect appears on %hedgeknight1%}"
        es = "[img]gfx/ui/events/event_74.png[/img]{El efecto de la poción se manifiesta en %hedgeknight1%}"
    }
    // context: xxzzchaospotion_event.create.m.Screens.push().start.sk_type
    {
        en = "+1 Hitpoints"
        es = "+1 Puntos de vida"
    }
    // context: xxzzchaospotion_event.create.m.Screens.push().start.sk_type
    {
        en = "+1 Stamina (Fatigue)"
        es = "+1 de Fatiga máxima"
    }
    // context: xxzzchaospotion_event.create.m.Screens.push().start.sk_type
    {
        en = "+1 Bravery"
        es = "+1 Resolución"
    }
    // context: xxzzchaospotion_event.create.m.Screens.push().start.sk_type
    {
        en = "+1 Initiative"
        es = "+1 Iniciativa"
    }
    // context: xxzzchaospotion_event.create.m.Screens.push().start.sk_type
    {
        en = "+1 Melee Skill"
        es = "+1 Habilidad cuerpo a cuerpo"
    }
    // context: xxzzchaospotion_event.create.m.Screens.push().start.sk_type
    {
        en = "+1 Ranged Skill"
        es = "+1 Habilidad a distancia"
    }
    // context: xxzzchaospotion_event.create.m.Screens.push().start.sk_type
    {
        en = "+1 Melee Defense"
        es = "+1 Defensa cuerpo a cuerpo"
    }
    // context: xxzzchaospotion_event.create.m.Screens.push().start.sk_type
    {
        en = "+1 Ranged Defense"
        es = "+1 Defensa a distancia"
    }
    // context: xxzzchaospotion_event.create.m.Screens.push().start.sk_type
    {
        en = "+1% Melee Damage"
        es = "+1% de daño cuerpo a cuerpo"
    }
    // context: xxzzchaospotion_event.create.m.Screens.push().start.sk_type
    {
        en = "+1% Ranged Damage"
        es = "+1% de daño a distancia"
    }
    // context: xxzzchaospotion_event.create.m.Screens.push().start.sk_type
    {
        en = "+1% Damage (51% chance to gain)"
        es = "+1% de daño (51% de probabilidad de obtenerlo)"
    }
    // context: xxzzchaospotion_event.create.m.Screens.push().start.sk_type
    {
        en = "+1% Armor Damage"
        es = "+1% de daño a la armadura"
    }
    // context: xxzzchaospotion_event.create.m.Screens.push().start.sk_type
    {
        en = "+1% Armor Ignoring Damage (51% chance to gain)"
        es = "+1% de daño que ignora la armadura (51% de probabilidad de obtenerlo)"
    }
    // context: xxzzchaospotion_event.create.m.Screens.push().start.sk_type
    {
        en = "+2% Damage on a hit to the head"
        es = "+2% de daño en impactos a la cabeza"
    }
    // context: xxzzchaospotion_event.create.m.Screens.push().start.sk_type
    {
        en = "+1% Chance to hit the head  (51% chance to gain)"
        es = "+1% de probabilidad de acertar en la cabeza (51% de probabilidad de obtenerlo)"
    }
    // context: xxzzchaospotion_event.create.m.Screens.push().start.sk_type
    {
        en = "+2% Experience Gain"
        es = "+2% de experiencia obtenida"
    }
    // context: xxzzchaospotion_event.create.m.Screens.push().start.gtxt
    {
        en = "Failed!"
        es = "¡Ha fallado!"
    }
    // context: xxzzchaospotion_event.onPrepareVariables.rr._vars.push()
    // en = "lsk1name"  // nombre de variable de evento
    // context: xxzzchaospotion_event.onPrepareVariables.rr._vars.push()
    // en = "lsk2name"  // nombre de variable de evento
    // FILE: scripts\events\events\xxzzskillbook2_event.nut
    // context: xxzzskillbook2_event.create.screen.ID
    // en = "apage<currentPage>"  // identificador de pantalla de evento
    // context: xxzzskillbook2_event.create.screen.Text
    {
        en = "Select the skill you want."
        es = "Selecciona la habilidad que quieras."
    }
    // context: xxzzskillbook2_event.create.screen.start._event.m.Title
    {
        // _event.m.Title = "Page " + currentPage + " / " + totalPages;
        mode = "pattern"
        en = "Page <current:int> / <total:int>"
        es = "Página <current> / <total>"
    }
    // context: xxzzskillbook2_event.create.screen.Options.push().Text
    {
        en = "[color=#5ca3ed]View Skill Description[/color]"
        es = "[color=#5ca3ed]Ver descripción de la habilidad[/color]"
    }
    // context: xxzzskillbook2_event.create.screen.Options.push().getResult
    // en = "viewskill"  // identificador de resultado de opción
    // context: xxzzskillbook2_event.create.screen.Options.push().Text
    {
        en = "[color=#f55951]Random Skill[/color]"
        es = "[color=#f55951]Habilidad aleatoria[/color]"
    }
    // context: xxzzskillbook2_event.create.screen.Options.push().Text
    {
        en = "[color=#3fcc69]Previous Page[/color]"
        es = "[color=#3fcc69]Página anterior[/color]"
    }
    // context: xxzzskillbook2_event.create.screen.Options.push().getResult
    // en = "apage<prevPage>"  // identificador de pantalla de evento
    // context: xxzzskillbook2_event.create.screen.Options.push().Text
    {
        en = "[color=#3fcc69]Next Page[/color]"
        es = "[color=#3fcc69]Página siguiente[/color]"
    }
    // context: xxzzskillbook2_event.create.screen.Options.push().getResult
    // en = "apage<nextPage>"  // identificador de pantalla de evento
    // context: xxzzskillbook2_event.create.m.Screens.push().Options.Text
    {
        en = "Back"
        es = "Atrás"
    }
    // context: xxzzskillbook2_event.create.m.Screens.push().start.item.m.Name
    {
        // item.m.Name = "[color=#e61c1c]Skill Scroll:[/color]\n" + skName;
        mode = "pattern"
        en = "[color=#e61c1c]Skill Scroll:[/color]\n<skill:str>"
        es = "[color=#e61c1c]Pergamino de habilidad:[/color]\n<skill>"
    }
    // FILE: scripts\events\events\xxzzskillbook_event.nut
    // context: xxzzskillbook_event.create.m.Screens.push().start.item.m.Name
    {
        // item.m.Name = "[color=#fdc33e]Skill Scroll:[/color]\n" + skName;
        mode = "pattern"
        en = "[color=#fdc33e]Skill Scroll:[/color]\n<skill:str>"
        es = "[color=#fdc33e]Pergamino de habilidad:[/color]\n<skill>"
    }
    // FILE: scripts\events\events\xxzzskillbookz_event.nut
    // context: xxzzskillbookz_event.create.m.Screens.push().start.Text
    {
        // this.Text = "[color=#f55951]" + ownerName + "[/color] already has [color=#3fcc69]" + skName + "[/color] skill.\n\nWould you like to replace it with [color=#3fcc69]" + sk_path.getName() + "[/color]? If you decline, no skill will be learned, and the scroll will be wasted.";
        mode = "pattern"
        en = "[color=#f55951]<owner:str>[/color] already has [color=#3fcc69]<skill:str>[/color] skill.\n\nWould you like to replace it with [color=#3fcc69]<newskill:str>[/color]? If you decline, no skill will be learned, and the scroll will be wasted."
        es = "[color=#f55951]<owner>[/color] ya tiene la habilidad [color=#3fcc69]<skill>[/color].\n\n¿Quieres sustituirla por [color=#3fcc69]<newskill>[/color]? Si rechazas, no se aprenderá ninguna habilidad y el pergamino se perderá."
    }
    // context: xxzzskillbookz_event.create.m.Screens.push().start.Options.push().Text
    {
        en = "Learn"
        es = "Aprender"
    }
    // en = "Cancel"
    // en base_es
    // context: xxzzskillbookz_event.create.m.Screens.push().start.Text
    {
        // this.Text = "%hedgeknight1% learned a new skill.\n\n[color=#3fcc69]" + sk_path.getName() + "[/color]";
        mode = "pattern"
        en = "%hedgeknight1% learned a new skill.\n\n[color=#3fcc69]<skill:str>[/color]"
        es = "%hedgeknight1% ha aprendido una nueva habilidad.\n\n[color=#3fcc69]<skill>[/color]"
    }
    // FILE: scripts\events\events\xxzzuscroll_event.nut
    // context: xxzzuscroll_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_137.png[/img]Select equipment to enhance"
        es = "[img]gfx/ui/events/event_137.png[/img]Selecciona el equipo que quieres mejorar"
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
        es = "el Gran Aventurero"
    }
    // context: fantasy_faction.onUpdateRoster.character.setTitle()
    {
        en = "the Archmage"
        es = "el Archimago"
    }
    // context: fantasy_faction.onUpdateRoster.character.setTitle()
    {
        en = "the Watch Captain"
        es = "el Capitán de la Ronda"
    }
    // context: fantasy_faction.onUpdateRoster.character.setTitle()
    {
        en = "the Guard Captain"
        es = "el Capitán de la Guardia"
    }
    // FILE: scripts\items\accessory\xx_potion_nice.nut
    // context: xx_potion_nice.create.m.Name
    {
        en = "Phoenix Potion"
        es = "Poción de fénix"
    }
    // context: xx_potion_nice.create.m.Description
    {
        en = "Fully restores health and the durability of currently equipped items for yourself or an ally during combat. Also removes debuffs and temporary injuries."
        es = "Restaura por completo la salud y la durabilidad de los objetos equipados de uno mismo o de un aliado durante el combate. También elimina los efectos negativos y las lesiones temporales."
    }
    // context: xx_potion_nice.create.m.Description
    {
        en = "Fully restores health and the durability of currently equipped items for yourself or an ally during combat."
        es = "Restaura por completo la salud y la durabilidad de los objetos equipados de uno mismo o de un aliado durante el combate."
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
        es = "Imbuido con el poder del Necrosavante, este anillo despierta la sed de sangre en quien lo lleva."
    }
    // context: xxbloodring.create.m.Sprite
    // en = "xxsilvertrophy"  // nombre de sprite
    // en = "image"
    // context: xxbloodring.getTooltip.result.push().text
    {
        en = "When attacking a bleeding target: +15% Damage, +5 Melee Skill, +5 Ranged Skill, 10% Lifesteal on Hit"
        es = "Al atacar a un objetivo que sangra: +15% de daño, +5 de Habilidad cuerpo a cuerpo, +5 de Habilidad a distancia, 10% de robo de vida al acertar"
    }
    // context: xxbloodring.getTooltip.result.push().text
    {
        en = "When attacking a bleeding target: +15% Damage, +5 Melee Skill, +5 Ranged Skill, 30% Lifesteal on Hit"
        es = "Al atacar a un objetivo que sangra: +15% de daño, +5 de Habilidad cuerpo a cuerpo, +5 de Habilidad a distancia, 30% de robo de vida al acertar"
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
        es = "Un anillo con protección mágica. Detecta las intenciones hostiles y avisa a quien lo lleva para que las esquive."
    }
    // context: xxdefring.getTooltip.result.push().text
    {
        en = "The total durability of armor and helmet is 350 or less: +9 Melee defense during battle, 10% Reduced damage taken to armor"
        es = "Si la durabilidad total de armadura y casco es 350 o menos: +9 de Defensa cuerpo a cuerpo durante la batalla, 10% menos de daño recibido en la armadura"
    }
    // context: xxdefring.getTooltip.result.push().text
    {
        en = "The total durability of armor and helmet is 350 or less: +9 Melee defense during battle, 15% Reduced damage taken to armor"
        es = "Si la durabilidad total de armadura y casco es 350 o menos: +9 de Defensa cuerpo a cuerpo durante la batalla, 15% menos de daño recibido en la armadura"
    }
    // context: xxdefring.getTooltip.result.push().text
    {
        en = "The total durability of armor and helmet exceeds 350: +5 Melee defense during battle"
        es = "Si la durabilidad total de armadura y casco supera 350: +5 de Defensa cuerpo a cuerpo durante la batalla"
    }
    // context: xxdefring.getTooltip.result.push().text
    {
        en = "The total durability of armor and helmet exceeds 350: +9 Melee defense during battle"
        es = "Si la durabilidad total de armadura y casco supera 350: +9 de Defensa cuerpo a cuerpo durante la batalla"
    }
    // context: xxdefring.getTooltip.result.push().text
    {
        // text = "[color=" + this.Const.UI.Color.NegativeValue + "]WARNING:[/color] If you have learned Nimble perk or Battle forged perk, this will not work."
        mode = "pattern"
        en = "[color=<color:str>]WARNING:[/color] If you have learned Nimble perk or Battle forged perk, this will not work."
        es = "[color=<color>]ADVERTENCIA:[/color] Si has aprendido la ventaja Ligero o la ventaja Forjado en batalla, esto no tendrá efecto."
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
        es = "Una faja que llevó el Grande."
    }
    // context: xxgoldtrophy.create.m.Sprite
    // en = "xxgoldtrophy"  // nombre de sprite
    // en = "<v:val_tag> Experience Gain"
    // en base_es
    // context: xxgoldtrophy.getTooltip.result.push().text
    {
        // text = "[color=" + this.Const.UI.Color.PositiveValue + "]+7[/color] All Stats"
        mode = "pattern"
        en = "[color=<color:str>]+7[/color] All Stats"
        es = "[color=<color>]+7[/color] a todos los atributos"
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
        es = "Se dice que lo llevaban los guardianes de tiempos antiguos; este collar simboliza una férrea voluntad de proteger a su pueblo."
    }
    // context: xxsilvertrophy.getTooltip.result.push().text
    {
        en = "My attacks do not damage allies. When ranged attacking, obstacles are ignored if there are allies around the target. (some skills do not apply)"
        es = "Mis ataques no dañan a los aliados. Al atacar a distancia, se ignoran los obstáculos si hay aliados alrededor del objetivo. (No se aplica a algunas habilidades)"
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
        es = "Este misterioso carcaj está imbuido de magia élfica. Sirve como flechas, virotes o pólvora según el arma a distancia."
    }
    // context: xxuquiver.getTooltip.result.push().text
    {
        // text = "Contains [color=" + this.Const.UI.Color.PositiveValue + "]" + this.m.Ammo + "[/color] projectiles"
        mode = "pattern"
        en = "Contains [color=<color:str>]<ammo:int>[/color] projectiles"
        es = "Contiene [color=<color>]<ammo>[/color] proyectiles"
    }
    // en = "<open:tag>Is empty and useless<close:tag>"
    // en base_es
    // en = "<v:val_tag> Ranged Skill"
    // en base_es
    // context: xxuquiver.getTooltip.result.push().text
    {
        en = "Inflicts 10 Pain when these projectiles are used on Undead. (non-lethal, counts as bleeding)"
        es = "Inflige 10 de Dolor cuando estos proyectiles se usan contra no muertos. (no letal, cuenta como sangrado)"
    }
    // context: xxuquiver.getTooltip.result.push().text
    {
        en = "Inflicts 10 Pain Damage when these projectiles are used on Undead. (Inflicts damage that ignores armor but does not kill)"
        es = "Inflige 10 de daño de Dolor cuando estos proyectiles se usan contra no muertos. (Inflige daño que ignora la armadura, pero no mata)"
    }
    // FILE: scripts\items\armor\xxdress.nut
    // context: xxdress.create.m.Name
    {
        en = "Dress"
        es = "Vestido"
    }
    // context: xxdress.create.m.Description
    {
        en = "Protects the body from enemy attacks."
        es = "Protege el cuerpo de los ataques enemigos."
    }
    // context: xxdress.create.m.Description
    {
        en = "Women's clothing. Fashionable but offering little in protection."
        es = "Ropa de mujer. Elegante, pero ofrece poca protección."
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
        es = "Ropa que visten los meditadores de Oriente"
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
        es = "Armadura pesada que protege el cuerpo"
    }
    // FILE: scripts\items\armor\xxsc_armor_out.nut
    // context: xxsc_armor_out.create.m.NameList
    {
        en = "Paragon"
        es = "Parangón"
    }
    // context: xxsc_armor_out.create.m.NameList
    {
        en = "Ancestor"
        es = "Ancestro"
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
        es = "Yeti"
    }
    // context: xxsc_armor_out.create.m.NameList
    {
        en = "Buddy"
        es = "Camarada"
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
        es = "Dominador"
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
        es = "Supervisor"
    }
    // context: xxsc_armor_out.create.m.NameList
    {
        en = "Overlord"
        es = "Señor supremo"
    }
    // context: xxsc_armor_out.create.m.NameList
    {
        en = "Sage"
        es = "Sabio"
    }
    // context: xxsc_armor_out.create.m.NameList
    {
        en = "Tyrant"
        es = "Tirano"
    }
    // context: xxsc_armor_out.create.m.NameList
    {
        en = "Elder"
        es = "Anciano"
    }
    // en = "Invincible"
    // en base_es
    // context: xxsc_armor_out.create.m.NameList
    {
        en = "Unbeatable"
        es = "Invencible"
    }
    // context: xxsc_armor_out.create.m.NameList
    {
        en = "Preserver"
        es = "Preservador"
    }
    // context: xxsc_armor_out.create.m.NameList
    {
        en = "Saver"
        es = "Salvador"
    }
    // context: xxsc_armor_out.create.m.Description
    {
        en = "The outward appearance of this item is but a magically woven illusion. its true value is decided only by the whims of fate."
        es = "El aspecto exterior de este objeto no es más que una ilusión tejida con magia. Su verdadero valor lo deciden solo los caprichos del destino."
    }
    // FILE: scripts\items\armor\xxsteelarmor.nut
    // context: xxsteelarmor.create.m.Description
    {
        en = "It is a masterpiece forged from the finest steel by the most outstanding craftsmen."
        es = "Es una obra maestra forjada con el mejor acero por los artesanos más destacados."
    }
    // context: xxsteelarmor.create.m.NameList
    {
        en = "Grand Amor"
        es = "Gran armadura"
    }
    // context: xxsteelarmor.create.m.NameList
    {
        en = "Grand Plate Amor"
        es = "Gran armadura de placas"
    }
    // context: xxsteelarmor.create.m.NameList
    {
        en = "Grand Steel Amor"
        es = "Gran armadura de acero"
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
        es = "Se ha aplicado un cambio de forma."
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
        en = "Heals [color=<color:str>]10[/color] hitpoints of the wearer each turn"
        es = "Cura [color=<color>]10[/color] puntos de vida a quien la lleva cada turno"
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
        es = "Armadura ligera que protege el cuerpo"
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
        es = "Una fina capa decorativa que se lleva sobre la armadura. Aporta orgullo, estilo y algo de protección adicional."
    }
    // context: xxcape_upgrade.create.m.ArmorDescription
    {
        en = "A cape has been attached to this armor for additional protection."
        es = "Se ha añadido una capa a esta armadura para darle protección adicional."
    }
    // en = "<v:int_tag> Durability"
    // en base_es
    // FILE: scripts\items\helmets\named\xxdragonhat.nut
    // context: xxdragonhat.create.m.Name
    {
        en = "the Red Dragon Helmet"
        es = "el Casco del Dragón rojo"
    }
    // context: xxdragonhat.create.m.Description
    {
        en = "A helmet decorated with a model of a red dragon."
        es = "Un casco decorado con una figura de dragón rojo."
    }
    // FILE: scripts\items\helmets\named\xxinvisiblehat.nut
    // context: xxinvisiblehat.create.m.Name
    {
        en = "the Invisible Hood"
        es = "la Capucha invisible"
    }
    // context: xxinvisiblehat.create.m.Description
    {
        en = "It is a transparent material hood made by ancient magic."
        es = "Una capucha de material transparente creada mediante magia antigua."
    }
    // FILE: scripts\items\helmets\xxhat_hairband.nut
    // context: xxhat_hairband.create.m.Name
    {
        en = "Headband"
        es = "Diadema"
    }
    // context: xxhat_hairband.create.m.Description
    {
        en = "Equipment to protect the head."
        es = "Equipo para proteger la cabeza."
    }
    // FILE: scripts\items\helmets\xxhat_hunshat.nut
    // context: xxhat_hunshat.create.m.Name
    {
        en = "Eatern Nomad Hat"
        es = "Sombrero de nómada oriental"
    }
    // context: xxhat_hunshat.create.m.Description
    {
        en = "Light equipment to protect the head."
        es = "Equipo ligero para proteger la cabeza."
    }
    // FILE: scripts\items\helmets\xxhat_hunshelm.nut
    // context: xxhat_hunshelm.create.m.Name
    {
        en = "Eastern Helm"
        es = "Yelmo oriental"
    }
    // FILE: scripts\items\helmets\xxhat_hwaranghat.nut
    // context: xxhat_hwaranghat.create.m.Name
    {
        en = "Hwarang Helmet"
        es = "Yelmo hwarang"
    }
    // context: xxhat_hwaranghat.create.m.Description
    {
        en = "Ornate helmet with feathers on both sides."
        es = "Casco ornamentado con plumas a ambos lados."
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
        es = "Una protección para la cabeza que resguarda de la lluvia y de las flechas."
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
        es = "Un casco vistoso para proteger la cabeza."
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
        es = "Eleva al usuario al nivel 11. Si ya tiene nivel 11 o superior, sube 1 nivel."
    }
    // context: xx11_lvlpotion.getTooltip.result.push().text
    {
        en = "Use by right-clicking or dragging on the currently selected character slot. This item will be consumed in the process."
        es = "Se usa haciendo clic derecho o arrastrándolo a la casilla del personaje seleccionado. El objeto se consume en el proceso."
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
        es = "Cambia tu apariencia y adopta la forma de otra raza. Poco importa si el cambio es real o solo una ilusión."
    }
    // FILE: scripts\items\misc\xxchaospotion.nut
    // context: xxchaospotion.create.m.Description
    {
        en = "Anyone who drinks this liquid permanently gains one of two stats."
        es = "Quien beba este líquido gana permanentemente uno de dos atributos."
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
        es = "El número máximo de habilidades que se pueden aprender con libros de habilidades pasa a ser 3."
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
        es = "+5 a todos los atributos de forma permanente."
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
        en = "Increases the user's max Hitpoints by 150. The user can no longer wear helmets or armor.\n\n[color=<color:str>]Warning : Any helmet and armor currently equipped will be lost.[/color]"
        es = "Aumenta en 150 los Puntos de vida máximos del usuario. El usuario ya no puede llevar cascos ni armaduras.\n\n[color=<color>]Advertencia: se perderán el casco y la armadura que lleve equipados.[/color]"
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
        es = "Se dice que quien bebe esto puede revivir su vida y cambiar las decisiones que tomó por el camino. (La ventaja Dotado no devuelve puntos de ventaja.)"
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
        es = "Al usarla, te teletransporta al instante al Portal. No se puede usar durante contratos de escolta o de entrega, ni en la pantalla del pueblo."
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
        en = "If a standard weapon you currently have equipped is on the following list, this stone upgrades it to a Named Item and enhances its stats.\n\n[color=<color:str>]Upgradable Weapon List : [/color]Goedendag, Fire Lance, Throwing Spear, Staff Sling, Nomad Sling, Spiked Bolas, Spiked Impaler, Notched Blade, Lute, Obsidian Dagger, Reproach of the Old Gods, Censer of the Diviner, Main Weapons of Fantasy Town"
        es = "Si un arma estándar que tienes equipada está en la siguiente lista, esta piedra la convierte en objeto de renombre y mejora sus estadísticas.\n\n[color=<color>]Lista de armas mejorables: [/color]Goedendag, Lanza de fuego, Lanza arrojadiza, Fustíbalo, Honda nómada, Bolas con pinchos, Empalador puntiagudo, Hoja mellada, Laúd, Daga de obsidiana, Reproche de los Viejos Dioses, Incensario del Gran Adivino, armas principales de Ciudad Fantasía"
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
        es = "Si tu reputación es «Temido»: +15 a todos los atributos en batallas nocturnas\n\nSi tu reputación es «Santo»: +7 a todos los atributos en batallas diurnas"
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
        es = "Crea un pergamino de habilidad para aprender una habilidad especial. Ofrece de 8 a 12 opciones aleatorias."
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
        es = "Crea un pergamino de habilidad para aprender una habilidad especial. Ofrece todas las opciones. Los pergaminos creados con este objeto no acarrean la penalización de aumento de salario."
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
        es = "Contiene una habilidad especial. Haz clic derecho para aprenderla. Puedes aprender un máximo de 2 habilidades especiales. Si superas ese límite, se reiniciarán las habilidades aprendidas. Usar este objeto aumenta el salario diario en 10 o cuesta 1000 coronas adicionales. (No disponible para mercenarios especiales.)"
    }
    // context: xxsbook_z.getTooltip.result.push().text
    {
        en = "Contains a special skill. Right-click to learn it. You can learn a maximum of 2 special skills. Exceeding this limit will reset your learned skills. (Unavailable for special mercenaries.)"
        es = "Contiene una habilidad especial. Haz clic derecho para aprenderla. Puedes aprender un máximo de 2 habilidades especiales. Si superas ese límite, se reiniciarán las habilidades aprendidas. (No disponible para mercenarios especiales.)"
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
        es = "Copia la forma de la armadura del objetivo seleccionado y crea una armadura con atributos aleatorios. Si el objetivo no lleva armadura, crea una túnica invisible."
    }
    // context: xxsc_armor.getTooltip.result.push().text
    {
        en = "Item option: (100 to 400 Durability), (-50 to -10 Max Fatigue)"
        es = "Atributos del objeto: (100 a 400 de durabilidad), (-50 a -10 de Fatiga máxima)"
    }
    // context: xxsc_armor.getTooltip.result.push().text
    {
        // text = "Item option: [color=" + this.Const.UI.Color.PositiveValue + "](100 ~ 400 Durability), (-40 ~ -10 Max Fatigue)[/color]"
        mode = "pattern"
        en = "Item option: [color=<color:str>](100 ~ 400 Durability), (-40 ~ -10 Max Fatigue)[/color]"
        es = "Atributos del objeto: [color=<color>](100 ~ 400 de durabilidad), (-40 ~ -10 de Fatiga máxima)[/color]"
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
        es = "Copia la forma del casco del objetivo seleccionado y crea un casco con atributos aleatorios. Si el objetivo no lleva casco, crea un sombrero invisible."
    }
    // context: xxsc_helmet.getTooltip.result.push().text
    {
        en = "Item option: (100 to 400 Durability), (-40 to -5 Max Fatigue), (-3 to 0 Vision)"
        es = "Atributos del objeto: (100 a 400 de durabilidad), (-40 a -5 de Fatiga máxima), (-3 a 0 de visión)"
    }
    // context: xxsc_helmet.getTooltip.result.push().text
    {
        // text = "Item option: [color=" + this.Const.UI.Color.PositiveValue + "](100 ~ 400 Durability), (-20 ~ -5 Max Fatigue), (-3 ~ 0 Vision)[/color]"
        mode = "pattern"
        en = "Item option: [color=<color:str>](100 ~ 400 Durability), (-20 ~ -5 Max Fatigue), (-3 ~ 0 Vision)[/color]"
        es = "Atributos del objeto: [color=<color>](100 ~ 400 de durabilidad), (-20 ~ -5 de Fatiga máxima), (-3 ~ 0 de visión)[/color]"
    }
    // FILE: scripts\items\misc\xxtransmog_armor.nut
    // context: xxtransmog_armor.m.StoredName
    {
        en = "Nude Robe"
        es = "Túnica invisible"
    }
    // context: xxtransmog_armor.create.m.Name
    {
        en = "Transmog Kit (Armor)"
        es = "Kit de transfiguración (armadura)"
    }
    // context: xxtransmog_armor.create.m.Description
    {
        en = "Used to save the appearance of the equipped armor. Saves a transparent appearance if the armor slot is empty."
        es = "Sirve para guardar la apariencia de la armadura equipada. Si la casilla de armadura está vacía, guarda una apariencia transparente."
    }
    // context: xxtransmog_armor.getName
    {
        // return this.m.Name + (this.m.IsUsed ? " (Saved)" : "");
        mode = "pattern"
        en = "<name:str> (Saved)"
        es = "<name> (guardado)"
    }
    // context: xxtransmog_armor.getDescription.desc
    {
        // local desc = "Saved Appearance: [color=#116a2c]" + this.m.StoredName + "[/color]\n";
        mode = "pattern"
        en = "Saved Appearance: [color=#116a2c]<stored:str>[/color]\n"
        es = "Apariencia guardada: [color=#116a2c]<stored>[/color]\n"
    }
    // context: xxtransmog_armor.getDescription
    {
        en = "Using this on any armor will consume it to forge a new piece with the saved look.\n\n"
        es = "Al usarlo sobre cualquier armadura, la consume para forjar una pieza nueva con el aspecto guardado.\n\n"
    }
    // context: xxtransmog_armor.getDescription
    {
        en = "[color=#1e8a1e]Special abilities maintained for:[/color] Davkul, Emperor, Ijirok, and Lindwurm Armor"
        es = "[color=#1e8a1e]Se conservan las habilidades especiales de:[/color] las armaduras de Davkul, del emperador, de Ijirok y de Lindwurm"
    }
    // FILE: scripts\items\misc\xxtransmog_helmet.nut
    // context: xxtransmog_helmet.m.StoredName
    {
        en = "Nude Hood"
        es = "Capucha invisible"
    }
    // context: xxtransmog_helmet.create.m.Name
    {
        en = "Transmog Kit (Helmet)"
        es = "Kit de transfiguración (casco)"
    }
    // context: xxtransmog_helmet.create.m.Description
    {
        en = "Used to save the appearance of the equipped helmet. Saves a transparent appearance if the helmet slot is empty."
        es = "Sirve para guardar la apariencia del casco equipado. Si la casilla de casco está vacía, guarda una apariencia transparente."
    }
    // context: xxtransmog_helmet.getDescription
    {
        en = "Using this on any helmet will consume it to forge a new piece with the saved look.\n\n"
        es = "Al usarlo sobre cualquier casco, lo consume para forjar una pieza nueva con el aspecto guardado.\n\n"
    }
    // context: xxtransmog_helmet.getDescription
    {
        en = "[color=#1e8a1e]Special abilities maintained for:[/color] Fangshire, Davakul, Emperor, Ijirok, and Lindwurm Helmet"
        es = "[color=#1e8a1e]Se conservan las habilidades especiales de:[/color] El Colmillo y los cascos de Davkul, del emperador, de Ijirok y de Lindwurm"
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
        es = "Mejora el objeto de renombre equipado. En las armas, aumenta el daño entre un 5 y un 10% de su valor actual. En armaduras y cascos, aumenta la durabilidad entre un 1 y un 10% de su valor actual. La mejora tiene un 70% de probabilidad de éxito. Si falla, hay un 7% de probabilidad de que el objeto se destruya. Solo se pueden mejorar [color=#a13600]armas, armaduras y cascos de renombre[/color]."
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
        en = "<attacker:str> is dazed by the Dullahan Shield"
        es = "<attacker> queda atontado por el Escudo de dullahan"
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
        es = "Una bestia legendaria de la era mítica. Proporciona gran movilidad y poder de combate, y además es resistente.\n\n+15 de Habilidad cuerpo a cuerpo\nMoverse cuesta 1 PA menos\nMoverse no genera fatiga\n100% de probabilidad de salvarse al morir"
    }
    // context: xxbigbird_shield.onBeforeDamageReceived.Tactical.EventLog.logEx()
    {
        // this.Tactical.EventLog.logEx(this.Const.UI.getColorizedEntityName(actor) + "\'s " + this.getName() + " is hit for [b]" + this.Math.floor(damage) + "[/b] damage and has been struck down!");
        mode = "pattern"
        en = "<actor:str>'s <item:str> is hit for [b]<damage:int>[/b] damage and has been struck down!"
        es = "¡<item> de <actor> recibe [b]<damage>[/b] de daño y cae!"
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
        es = "Un caballo de guerra con armadura pesada. Proporciona gran movilidad y poder de combate, y además es resistente.\n\n+10 de Habilidad cuerpo a cuerpo\nMoverse cuesta 1 PA menos\nMoverse no genera fatiga\n-10 de Defensa a distancia\n65% de probabilidad de salvarse al morir"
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
        es = "Un caballo criado para el combate. Proporciona gran movilidad y poder de combate.\n\n+5 de Habilidad cuerpo a cuerpo\nMoverse cuesta 1 PA menos\nMoverse no genera fatiga\n-10 de Defensa a distancia\n65% de probabilidad de salvarse al morir"
    }
    // FILE: scripts\items\shields\xxmantlet_shield.nut
    // context: xxmantlet_shield.create.m.Name
    {
        en = "Mantlet"
        es = "Mantelete"
    }
    // context: xxmantlet_shield.create.m.Description
    {
        // this.m.Description = "A large mobile shield that protects multiple allies from ranged attacks.\n\n-50% Attack Damage\nMovement costs 1 more AP\nAllies within 1 tile gain +25 Ranged Defense (excluding summoned units)\n\n[color=" + this.Const.UI.Color.NegativeValue + "]This item cannot be placed in the bag.[/color]";
        mode = "pattern"
        en = "A large mobile shield that protects multiple allies from ranged attacks.\n\n-50% Attack Damage\nMovement costs 1 more AP\nAllies within 1 tile gain +25 Ranged Defense (excluding summoned units)\n\n[color=<color:str>]This item cannot be placed in the bag.[/color]"
        es = "Un gran escudo móvil que protege a varios aliados de los ataques a distancia.\n\n-50% de daño de ataque\nMoverse cuesta 1 PA más\nLos aliados a 1 casilla ganan +25 de Defensa a distancia (excepto unidades invocadas)\n\n[color=<color>]Este objeto no se puede guardar en la bolsa.[/color]"
    }
    // context: xxmantlet_shield.create.m.Description
    {
        // this.m.Description = "A large mobile shield that protects multiple allies from ranged attacks.\n\n-50% Attack Damage\nMovement costs 1 more AP\nAllies within 1 tile gain +25 Ranged Defense (excluding summoned units)\n\n[color=" + this.Const.UI.Color.NegativeValue + "]This item cannot be placed in the bag. During combat, it cannot be swapped until destroyed.[/color]";
        mode = "pattern"
        en = "A large mobile shield that protects multiple allies from ranged attacks.\n\n-50% Attack Damage\nMovement costs 1 more AP\nAllies within 1 tile gain +25 Ranged Defense (excluding summoned units)\n\n[color=<color:str>]This item cannot be placed in the bag. During combat, it cannot be swapped until destroyed.[/color]"
        es = "Un gran escudo móvil que protege a varios aliados de los ataques a distancia.\n\n-50% de daño de ataque\nMoverse cuesta 1 PA más\nLos aliados a 1 casilla ganan +25 de Defensa a distancia (excepto unidades invocadas)\n\n[color=<color>]Este objeto no se puede guardar en la bolsa. Durante el combate no se puede cambiar hasta que se destruya.[/color]"
    }
    // FILE: scripts\items\shields\xxwarboar_shield.nut
    // context: xxwarboar_shield.create.m.Name
    {
        en = "Warboar"
        es = "Jabalí de guerra"
    }
    // context: xxwarboar_shield.create.m.Description
    {
        en = "A wild beast tamed for war. It provides high mobility and combat power and is even sturdy.\n\nMovement costs 1 less AP\nCauses no fatigue from movement\n75% chance to be saved on death"
        es = "Una bestia salvaje domada para la guerra. Proporciona gran movilidad y poder de combate, y además es resistente.\n\nMoverse cuesta 1 PA menos\nMoverse no genera fatiga\n75% de probabilidad de salvarse al morir"
    }
    // context: xxwarboar_shield.create.m.Description
    {
        en = "A wild beast tamed for war. It provides high mobility and combat power and is even sturdy.\nMovement costs 1 less AP\nCauses no fatigue from movement\n75% chance to be saved on death"
        es = "Una bestia salvaje domada para la guerra. Proporciona gran movilidad y poder de combate, y además es resistente.\nMoverse cuesta 1 PA menos\nMoverse no genera fatiga\n75% de probabilidad de salvarse al morir"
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
        es = "Una lanza de diseño sureño con una carga explosiva que, al encenderse, escupe fuego a lo largo de dos casillas."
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
        es = "Bolsa de bolas con pinchos (de renombre)"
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
        es = "Reproche de los Viejos Dioses (de renombre)"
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
        es = "Instrumento musical, Maza, Dos manos"
    }
    // FILE: scripts\items\weapons\named\uq_miasma_flail.nut
    // context: uq_miasma_flail.create.m.Name
    {
        en = "Censer of the Diviner (Named)"
        es = "Incensario del Gran Adivino (de renombre)"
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
        es = "Más ligera que una lanza común, pero más pesada que una jabalina, esta arma está pensada para arrojarse a corta distancia."
    }
    // en = "Throw Spear"
    // en base_es
    // context: uq_throwing_spear.onEquip.qq.m.Description
    {
        en = "Hurl a spear at a target. Ignores the opponent's shield. Can not be used while engaged in melee."
        es = "Arroja una lanza a un objetivo. Ignora el escudo del oponente. No se puede usar mientras se está trabado en cuerpo a cuerpo."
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
        es = "Un arma a distancia de destrucción masiva que destroza armaduras con facilidad. Tiene muy poca durabilidad y se desgasta rápido."
    }
    // context: uq_xxarcanespear.create.m.Categories
    {
        en = "Weapon, Two-Handed"
        es = "Arma, Dos manos"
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
        es = "Un arma sencilla hecha de bambú. Tosca pero útil."
    }
    // en = "Spear, Two-Handed"
    // en base_es
    // en = "<v:val_tag> Experience Gain"
    // en base_es
    // FILE: scripts\items\weapons\named\uq_xxcestus.nut
    // context: uq_xxcestus.create.m.Name
    {
        en = "Leather Cestus (Named)"
        es = "Cesto de cuero (de renombre)"
    }
    // context: uq_xxcestus.create.m.Description
    {
        en = "Combat gloves designed to protect boxer's hands."
        es = "Guantes de combate diseñados para proteger las manos del púgil."
    }
    // context: uq_xxcestus.getTooltip.ret.push().text
    {
        en = "+1% Chance to hit head per level"
        es = "+1% de probabilidad de acertar en la cabeza por nivel"
    }
    // context: uq_xxcestus.getTooltip.ret.push().text
    {
        en = "If you do not have the Quick Hands perk: +20 Initiative, +5 Melee Defense"
        es = "Si no tienes la ventaja Manos ágiles: +20 de Iniciativa, +5 de Defensa cuerpo a cuerpo"
    }
    // FILE: scripts\items\weapons\named\uq_xxcestusb.nut
    // context: uq_xxcestusb.create.m.Name
    {
        en = "Cestus (Named)"
        es = "Cesto (de renombre)"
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
        es = "Era demasiado grande para llamarla espada. Enorme, gruesa, pesada y demasiado tosca. En verdad, era un pedazo de hierro en bruto."
    }
    // en = "Sword, Two-Handed"
    // en base_es
    // context: uq_xxdragonsw.getTooltip.ret.push().text
    {
        en = "+45 Damage at night"
        es = "+45 de daño de noche"
    }
    // context: uq_xxdragonsw.getTooltip.ret.push().text
    {
        en = "+30 Damage at night"
        es = "+30 de daño de noche"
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
        es = "Una enorme lanza de forma cónica. Un arma idónea para caballería con armadura pesada."
    }
    // context: uq_xxheavylance.getTooltip.ret.push().text
    {
        en = "When the total durability of armor and helmet is 500 or more : +50% Increase armor damage"
        es = "Si la durabilidad total de armadura y casco es 500 o más: +50% de daño a la armadura"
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
        es = "Espadas poco comunes que se empuñan como un puño en cada mano."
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
        es = "Un arma de autodefensa adaptada de una herramienta agrícola. Es difícil de manejar, pero muy poderosa en manos de un experto."
    }
    // context: uq_xxkusarigama.getTooltip.ret.push().text
    {
        en = "On Hit: 15% chance to inflict 150 Pain (non-lethal, counts as bleeding)"
        es = "Al acertar: 15% de probabilidad de infligir 150 de Dolor (no letal, cuenta como sangrado)"
    }
    // en = "<v:val_tag> Experience Gain"
    // en base_es
    // context: uq_xxkusarigama.getTooltip.ret.push().text
    {
        en = "On Hit: 15% chance to strong bleeding (250 Damage, 2 Turn, Ignore bleeding immunity)"
        es = "Al acertar: 15% de probabilidad de causar una hemorragia grave (250 de daño, 2 turnos, ignora la inmunidad a la hemorragia)"
    }
    // FILE: scripts\items\weapons\named\uq_xxmagicstaff.nut
    // context: uq_xxmagicstaff.create.m.Name
    {
        en = "Magic Staff (Named)"
        es = "Bastón mágico (de renombre)"
    }
    // context: uq_xxmagicstaff.create.m.Description
    {
        en = "A wooden staff imbued with mysterious power. It is even more powerful if used by those with magical powers."
        es = "Un bastón de madera imbuido de un poder misterioso. Resulta aún más poderoso en manos de quienes poseen poderes mágicos."
    }
    // en = "Mace, Two-Handed"
    // en base_es
    // context: uq_xxmagicstaff.getTooltip.ret.push().text
    {
        en = "Current resolve is 80 or more: Max damage increases by 50% of current resolve (max : +60)"
        es = "Con una Resolución actual de 80 o más: el daño máximo aumenta en el 50% de la Resolución actual (máx.: +60)"
    }
    // context: uq_xxmagicstaff.getTooltip.ret.push().text
    {
        en = "Current resolve is 80 or more: Max damage increases by 50% of current resolve (max : +100)"
        es = "Con una Resolución actual de 80 o más: el daño máximo aumenta en el 50% de la Resolución actual (máx.: +100)"
    }
    // en = "<v:val_tag> Melee Skill"
    // en base_es
    // FILE: scripts\items\weapons\named\uq_xxmeteor.nut
    // context: uq_xxmeteor.create.m.Name
    {
        en = "Meteor Hammer (Named)"
        es = "Martillo meteoro (de renombre)"
    }
    // context: uq_xxmeteor.create.m.Description
    {
        en = "A weapon with iron balls at the ends of both ropes. This weapon has a long range."
        es = "Un arma con bolas de hierro en los extremos de dos cuerdas. Tiene un alcance largo."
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
        es = "Un arma a distancia de gran precisión. Expone los puntos débiles del objetivo."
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
        es = "Una exótica espada a dos manos de hoja muy larga. Solo los guerreros diestros saben usarla como es debido."
    }
    // context: uq_xxnodachi.getTooltip.ret.push().text
    {
        // text = "[color=" + this.Const.UI.Color.PositiveValue + "]+2.5[/color] Damage per level (max : +50)"
        mode = "pattern"
        en = "[color=<color:str>]+2.5[/color] Damage per level (max : +50)"
        es = "[color=<color>]+2.5[/color] de daño por nivel (máx.: +50)"
    }
    // context: uq_xxnodachi.getTooltip.ret.push().text
    {
        // text = "[color=" + this.Const.UI.Color.NegativeValue + "]-30%[/color] Melee, Ranged Defense"
        mode = "pattern"
        en = "[color=<color:str>]-30%[/color] Melee, Ranged Defense"
        es = "[color=<color>]-30%[/color] de Defensa cuerpo a cuerpo y a distancia"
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
        es = "Arma avanzada de largo alcance que usa pólvora. Es la cumbre de la tecnología avanzada, y hoy en día pocos saben fabricarla."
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
        es = "Un arma antigua con una hoja en forma de anillo. Tiene la misteriosa capacidad de regresar a quien la lanzó, lo que la hace aún más letal en manos de un guerrero adiestrado tanto en el combate cuerpo a cuerpo como a distancia."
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
        es = "Un arma cuya hoja lleva grabada magia rúnica."
    }
    // en = "Cleaver, Two-Handed"
    // en base_es
    // context: uq_xxruneblade.getTooltip.ret.push().text
    {
        en = "Max Damage Bonus : Ranged Defense x 1 (max : +100)"
        es = "Bonificación al daño máximo: Defensa a distancia x 1 (máx.: +100)"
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
        es = "El shuriken es un arma arrojadiza que usan los guerreros de Oriente. Hace poco daño a la armadura, pero es muy ligero y puede lanzarse muchas veces."
    }
    // context: uq_xxshuriken.getTooltip.ret.push().text
    {
        en = "When the left hand is empty: When hitting, inflicts an 'Overwhelming' debuff on the target."
        es = "Con la mano izquierda vacía: al acertar, inflige al objetivo el efecto negativo «Abrumado»."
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
        es = "Solo para monstruos"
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
        es = "El arma del héroe legendario que luchó solo contra mil enemigos por su pueblo. Imbuida con el alma de un héroe, esta arma encierra poderes místicos."
    }
    // context: xxcrosslance.getTooltip.ret.push().text
    {
        en = "Spear, Polearm mastery effect: +10 Max damage"
        es = "Efecto de dominio de lanza o arma de asta: +10 de daño máximo"
    }
    // Los que empiezan por «Palabra/Palabra» no los saca el extractor, que los
    // toma por rutas; los vigila barrido_frases.py.
    // context: xxrifle.getTooltip, uq_xxrifle.getTooltip
    {
        en = "Throwing/Crossbow/Bow mastery effect: +1 Range, +1 Vision, +10 Max damage"
        es = "Efecto de dominio de arma arrojadiza, ballesta o arco: +1 de alcance, +1 de visión, +10 de daño máximo"
    }
    // context: xxitem_heavylanceaa_skill, xxitem_heavylancebb_skill
    {
        mode = "pattern"
        en = "Polearm/Spear mastery effect: <n:int> Fatigue cost."
        es = "Efecto de dominio de arma de asta o lanza: <n> al coste de Fatiga."
    }
    // context: xxitem_ringbladeaa_skill
    {
        en = "Cleaver/Throwing mastery effect: -2 Fatigue cost."
        es = "Efecto de dominio de cuchilla o arma arrojadiza: -2 al coste de Fatiga."
    }
    // context: xxitem_meteoraa_skill
    {
        en = "Flail/Mace/Hammer mastery effect: -2 Fatigue cost. +30 Piercing Damage when hitting the head."
        es = "Efecto de dominio de mayal, maza o martillo: -2 al coste de Fatiga. +30 de daño perforante al acertar en la cabeza."
    }
    // context: xxitem_shurikenaa_skill
    {
        en = "Dagger/Throwing mastery effect: -20% Fatigue cost. -1 Action point cost."
        es = "Efecto de dominio de daga o arma arrojadiza: -20% al coste de Fatiga. -1 al coste de PA."
    }
    // Las 33 habilidades del mod que dicen su alcance ponen la cifra sin color.
    {
        en = "Has a range of 1 tiles"
        es = "Tiene un alcance de 1 casilla"
    }
    {
        mode = "pattern"
        en = "Has a range of <n:int> tiles"
        es = "Tiene un alcance de <n> casillas"
    }
    // context: fantasy_monster_encounter_5_event
    {
        mode = "pattern"
        en = "You spend <n:int> Crowns"
        es = "Gastas <n> coronas"
    }
    // context: xxcrosslance.getTooltip.ret.push().text
    {
        en = "+10 Melee Defense, +10 Resolve"
        es = "+10 de Defensa cuerpo a cuerpo, +10 de Resolución"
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
        es = "Un arma de hierro forjado brutalmente enorme, tosca y malévola. Demasiado pesada para que un humano corriente la use con eficacia."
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
        es = "Un arma que aplastó brutalmente miles de cabezas humanas. Contiene el rencor de los muertos."
    }
    // context: xxorc_flail_two_handed.getTooltip.ret.push().text
    {
        en = "Reduces the Resolve of any opponent engaged in melee by -10"
        es = "Reduce la Resolución de cualquier oponente involucrado en combate cuerpo a cuerpo en -10"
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
        es = "Arma mágica de los antiguos, esta guadaña es conocida por segar vidas."
    }
    // en = "Polearm, Two-Handed"
    // en base_es
    // context: xxscythe.getTooltip.ret.push().text
    {
        en = "When killing enemy: -10 fatigue, +20 healing HP, +20 repair armor"
        es = "Al matar a un enemigo: -10 de fatiga, +20 de puntos de vida curados, +20 de armadura reparada"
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
        en = "Leather Cestus"
        es = "Cesto de cuero"
    }
    // FILE: scripts\items\weapons\xxcestusb.nut
    // context: xxcestusb.create.m.Name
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
        es = "Un libro que contiene todo el conocimiento sobre la muerte."
    }
    // en = "Maximum Fatigue <mod:val_tag>"
    // en base_es
    // context: xxdeadbook.getTooltip.ret.push().text
    {
        en = "When using a Dagger : +20% Melee damage, +50 Melee skill. \n\nIf the dagger is an Obsidian Dagger : +20 Melee and Ranged defense."
        es = "Al usar una daga: +20% de daño cuerpo a cuerpo, +50 de Habilidad cuerpo a cuerpo. \n\nSi la daga es una Daga de obsidiana: +20 de Defensa cuerpo a cuerpo y a distancia."
    }
    // context: xxdeadbook.getTooltip.ret.push().text
    {
        en = "When using a Dagger : +20% Melee damage, +50 Melee skill. \n\nIf the dagger is an Obsidian Dagger : +10 Melee and Ranged defense."
        es = "Al usar una daga: +20% de daño cuerpo a cuerpo, +50 de Habilidad cuerpo a cuerpo. \n\nSi la daga es una Daga de obsidiana: +10 de Defensa cuerpo a cuerpo y a distancia."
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
        en = "When the total durability of armor and helmet is 500 or more : +70% Increase armor damage"
        es = "Si la durabilidad total de armadura y casco es 500 o más: +70% de daño a la armadura"
    }
    // context: xxheavylance.getTooltip.ret.push().text
    {
        en = "No double grip bonus"
        es = "Sin bonificación por doble agarre"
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
        es = "Un objeto secundario para combatir con dos armas. Requiere un arma principal."
    }
    // en = "<v:val_tag> Melee Damage"
    // en base_es
    // en = "<v:val_tag> Melee Defense"
    // en base_es
    // context: xxlefts.getTooltip.ret.push().text
    {
        en = "Special skill added when equipping a one-handed melee weapon in the main hand (with some exceptions)"
        es = "Añade una habilidad especial al equipar un arma cuerpo a cuerpo de una mano en la mano principal (con algunas excepciones)"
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
        es = "Eficaz de noche. Puede lanzarse para prender fuego a una casilla."
    }
    // en = "Worn in Offhand"
    // en base_es
    // context: xxtorch.getTooltip.result.push().text
    {
        en = "Active: Throws the torch to ignite the target area. (Consumed on use.)"
        es = "Activa: lanza la antorcha para incendiar la zona objetivo. (Se consume al usarla.)"
    }
    // context: xxtorch.getTooltip.result.push().text
    {
        en = "Active: Throws the torch to ignite the target area. (Success Chance: 71%, Range: 2 tiles, Consumed on use.)"
        es = "Activa: lanza la antorcha para incendiar la zona objetivo. (Probabilidad de éxito: 71%, alcance: 2 casillas, se consume al usarla.)"
    }
    // context: xxtorch.getTooltip.result.push().text
    {
        en = "Passive (Night only): +5 Melee and Ranged Skill. Night penalties are removed."
        es = "Pasiva (solo de noche): +5 de Habilidad cuerpo a cuerpo y a distancia. Elimina las penalizaciones nocturnas."
    }
    // context: xxtorch.getTooltip.result.push().text
    {
        en = "Passive (Night only): Melee and Ranged Skill +10. Melee and Ranged Defense -15. Night penalties are removed."
        es = "Pasiva (solo de noche): +10 de Habilidad cuerpo a cuerpo y a distancia. -15 de Defensa cuerpo a cuerpo y a distancia. Elimina las penalizaciones nocturnas."
    }
    // FILE: scripts\mapgen\templates\tactical\tiles\swampx1.nut
    // context: swampx1.onFirstPass.tile.spawnDetail()
    // en = "xxbluewater"  // nombre de sprite de detalle de casilla
    // FILE: scripts\scenarios\world\xxcustom_hero_scenario.nut
    // context: xxcustom_hero_scenario.create.m.Name
    {
        en = "Fantasy Scenario"
        es = "Origen de fantasía"
    }
    // context: xxcustom_hero_scenario.create.m.Description
    {
        en = "[p=c][img]gfx/ui/events/event_116.png[/img][/p][p]Choose your avatar and write your own story.\n\n[color=#bcad8c]Avatar : [/color]If your avatar dies, the campaign ends.[/p]"
        es = "[p=c][img]gfx/ui/events/event_116.png[/img][/p][p]Elige a tu avatar y escribe tu propia historia.\n\n[color=#bcad8c]Avatar: [/color]Si tu avatar muere, la campaña termina.[/p]"
    }
    // FILE: scripts\skills\actives\ai_blackdragon_skill.nut
    // context: ai_blackdragon_skill.create.m.Name
    {
        en = "Dragon Strike"
        es = "Golpe de dragón"
    }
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
    // en = "poison cloud"  // identificador de tipo de efecto de casilla
    // context: ai_blackdragonbreath_skill.onApply.p.Tooltip
    {
        en = "poison cloud here, harmful only to humans"
        es = "Aquí hay una nube venenosa, dañina solo para los humanos"
    }
    // context: ai_blackdragonbreath_skill.onApply.p.Tooltip
    {
        en = "poison cloud here, harmful to any living being"
        es = "Aquí hay una nube venenosa, dañina para cualquier ser vivo"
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
        es = "Despedazado"
    }
    // context: ai_deathwind_skill.onUse.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(_user) + " casts death wind");
        mode = "pattern"
        en = "<user:str> casts death wind"
        es = "<user> conjura un viento de muerte"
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
        es = "Aquí arde el fuego, fundiendo por igual armadura y carne"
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
        en = "Burrow"
        es = "Excavar"
    }
    // en = "<actor:str_tag> uses Darkflight"
    // en base_es
    // context: ai_earthmove.create.m.Name
    {
        en = "Instant Move"
        es = "Movimiento instantáneo"
    }
    // FILE: scripts\skills\actives\ai_horsecharge.nut
    // en = "Charge"
    // FILE: scripts\skills\actives\ai_horsejump.nut
    // context: ai_horsejump.create.m.Name
    {
        en = "Forceful Rush"
        es = "Embestida violenta"
    }
    // context: ai_horsejump.onUse.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(target) + " staggered for one turn");
        mode = "pattern"
        en = "<target:str> staggered for one turn"
        es = "<target> se tambalea durante un turno"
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
        en = "Devotion to the Old God"
        es = "Devoción al Viejo Dios"
    }
    // context: ai_mob_scythe_skill.create.m.Name
    {
        en = "Special Attack"
        es = "Ataque especial"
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
        en = "<target:str> is dazed"
        es = "<target> está atontado"
    }
    // context: ai_psv_northknight.onTargetHit.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(_targetEntity) + " is stunned");
        mode = "pattern"
        en = "<target:str> is stunned"
        es = "<target> sufre aturdimiento"
    }
    // FILE: scripts\skills\actives\ai_psv_spiderdemon.nut
    // context: ai_psv_spiderdemon.create.m.Name
    {
        en = "Spider Attack"
        es = "Ataque de araña"
    }
    // FILE: scripts\skills\actives\ai_punch.nut
    // context: ai_punch.onUse.Tactical.EventLog.log()
    // en = "<this.Const.UI.getColorizedEntityName(_user)> has stunned <this.Const.UI.getColorizedEntityName(target)> for one turn"  // mismo patrón que otro par: <user:str> has stunned <target:str> for one turn
    // FILE: scripts\skills\actives\ai_punch_alp.nut
    // context: ai_punch_alp.create.m.Name
    {
        en = "True Nightmare"
        es = "Verdadera pesadilla"
    }
    // en = "<actor:str_tag> is horrified"
    // en base_es
    // context: ai_punch_alp.onUse.p.Type
    // en = "alpfog"  // identificador de tipo de efecto de casilla
    // context: ai_punch_alp.onUse.p.Tooltip
    {
        en = "Nightmare fog lingers here, harmful to any living being"
        es = "Aquí persiste una niebla de pesadilla, dañina para cualquier ser vivo"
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
        en = "<target:str> is hexed by savage magic"
        es = "<target> ha sido maldecido por magia salvaje"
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
    // FILE: scripts\skills\actives\ai_punch_bloodsucker.nut
    // context: ai_punch_bloodsucker.create.m.Name
    {
        en = "Bloodsuck"
        es = "Succión de sangre"
    }
    // context: ai_punch_bloodsucker.onAnySkillUsed.m.Name
    {
        en = "Weak Bloodsuck"
        es = "Succión de sangre débil"
    }
    // FILE: scripts\skills\actives\ai_punch_golem.nut
    // context: ai_punch_golem.create.m.Name
    {
        en = "Golem Attack"
        es = "Ataque de gólem"
    }
    // FILE: scripts\skills\actives\ai_punch_healer.nut
    // context: ai_punch_healer.create.m.Name
    {
        en = "Heal"
        es = "Curar"
    }
    // FILE: scripts\skills\actives\ai_punch_jinn.nut
    // context: ai_punch_jinn.create.m.Name
    {
        en = "Elemental Attack"
        es = "Ataque elemental"
    }
    // FILE: scripts\skills\actives\ai_punch_ogre.nut
    // context: ai_punch_ogre.create.m.Name
    {
        en = "Crushing Sweep"
        es = "Barrido aplastante"
    }
    // context: ai_punch_ogre.onTargetHit.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(_targetEntity) + " was stunned for " + stm + " turn.");
        mode = "pattern"
        en = "<target:str> was stunned for <n:int> turn."
        es = "<target> ha quedado aturdido durante <n> turno."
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
    // FILE: scripts\skills\actives\ai_punch_swing.nut
    // en = "Sweeping Strike"
    // en base_es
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
    // en = "pitchfork"  // identificador de script de arma
    // context: ai_raise_undead.spawnUndead.w
    // en = "warfork"  // identificador de script de arma
    // context: ai_raise_undead.spawnUndead.w
    // en = "spetum"  // identificador de script de arma
    // en = "shortsword"
    // en = "<actor:str_tag> uses Raise Undead"
    // en base_es
    // FILE: scripts\skills\actives\ai_revive.nut
    // context: ai_revive.create.m.Name
    {
        // this.m.Name = "Resurrection (" + this.m.Lifetime + " Times)";
        mode = "pattern"
        en = "Resurrection (<n:int> Times)"
        es = "Resurrección (<n> veces)"
    }
    // context: ai_revive.create.m.Description
    {
        en = "This character can respawn from death's door and fully recover."
        es = "Este personaje puede volver de las puertas de la muerte y recuperarse por completo."
    }
    // FILE: scripts\skills\actives\ai_roc_skill.nut
    // context: ai_roc_skill.create.m.Description
    {
        en = "For this turn, movement costs 1 less AP, causes no fatigue from movement, and ignores zones of control."
        es = "Durante este turno, moverse cuesta 1 PA menos, no genera fatiga e ignora las zonas de control."
    }
    // context: ai_roc_skill.getTooltip.ret.text
    {
        // text = "Cooldown: 11 turn \nCooldown left: [color=#8f1e1e]" + this.Math.max(0, (this.m.Cooldown - this.m.Skillcool)) + "[/color] turn"
        mode = "pattern"
        en = "Cooldown: 11 turn \nCooldown left: [color=#8f1e1e]<n:int>[/color] turn"
        es = "Enfriamiento: 11 turnos \nEnfriamiento restante: [color=#8f1e1e]<n>[/color] turnos"
    }
    // context: ai_roc_skill.getTooltip.ret.push().text
    {
        // text = "[color=" + this.Const.UI.Color.NegativeValue + "]Already in flight.[/color]"
        mode = "pattern"
        en = "[color=<color:str>]Already in flight.[/color]"
        es = "[color=<color>]Ya está en vuelo.[/color]"
    }
    // FILE: scripts\skills\actives\sb2_sumskel_skill.nut
    // context: sb2_sumskel_skill.create.m.Name
    {
        en = "66. Unholy Bless"
        es = "66. Bendición impía"
    }
    // context: sb2_sumskel_skill.create.m.Description
    {
        en = "Make one of your skeleton minion permanently stronger with unholy magic. \n[color=#8f1e1e]Requirements:[/color] Can only be used against friendly summoned skeleton."
        es = "Fortalece permanentemente a uno de tus esbirros esqueleto con magia impía. \n[color=#8f1e1e]Requisitos:[/color] Solo puede usarse sobre un esqueleto aliado invocado."
    }
    // context: sb2_sumskel_skill.getTooltip.ret.push().text
    {
        en = "Add +10 Hit chance, Bonus HP based on the caster's resolve, Action point become 9"
        es = "+10 de probabilidad de acertar, puntos de vida extra según la Resolución del lanzador, los Puntos de acción pasan a ser 9"
    }
    // context: sb2_sumskel_skill.getTooltip.ret.push().text
    {
        // text = "Can be used [color=#8f1e1e]" + this.m.Skillcharge + "[/color] more times in this battle."
        mode = "pattern"
        en = "Can be used [color=#8f1e1e]<n:int>[/color] more times in this battle."
        es = "Puede usarse [color=#8f1e1e]<n>[/color] veces más en esta batalla."
    }
    // context: sb2_sumskel_skill.onUse.actor.setName()
    {
        en = "Draugr"
        es = "Draugr"
    }
    // FILE: scripts\skills\actives\sb2_wolfride_skill.nut
    // context: sb2_wolfride_skill.create.m.Name
    {
        en = "77. Bite"
        es = "77. Mordisco"
    }
    // context: sb2_wolfride_skill.create.m.Description
    {
        en = "Bites the enemy (Melee Skill)"
        es = "Muerde al enemigo (Habilidad cuerpo a cuerpo)"
    }
    // en = "Mangled"
    // en base_es
    // context: sb2_wolfride_skill.getTooltip.ret.push().text
    {
        en = "Cooldown : 1 turn"
        es = "Enfriamiento: 1 turno"
    }
    // FILE: scripts\skills\actives\sb_acciattack_skill.nut
    // context: sb_acciattack_skill.create.m.Name
    {
        en = "1. Accidental Attack"
        es = "1. Ataque accidental"
    }
    // context: sb_acciattack_skill.create.m.Description
    {
        en = "Attack the target with melee weapon. Hit chance is reversed so the attack must miss to deal damage. (Melee Skill)\n[color=#8f1e1e]Requirements:[/color] Melee Weapon"
        es = "Ataca al objetivo con un arma cuerpo a cuerpo. La probabilidad de acertar se invierte, de modo que el ataque tiene que fallar para hacer daño. (Habilidad cuerpo a cuerpo)\n[color=#8f1e1e]Requisitos:[/color] arma cuerpo a cuerpo"
    }
    // context: sb_acciattack_skill.getTooltip.ret.push().text
    {
        // text = "Two-Handed Melee Weapon: [color=" + this.Const.UI.Color.PositiveValue + "]130%[/color] Damage,\nOne-Handed Melee Weapon: [color=" + this.Const.UI.Color.PositiveValue + "]190%[/color] Damage"
        mode = "pattern"
        en = "Two-Handed Melee Weapon: [color=<color1:str>]130%[/color] Damage,\nOne-Handed Melee Weapon: [color=<color2:str>]190%[/color] Damage"
        es = "Arma cuerpo a cuerpo a dos manos: [color=<color1>]130%[/color] de daño,\nArma cuerpo a cuerpo a una mano: [color=<color2>]190%[/color] de daño"
    }
    // FILE: scripts\skills\actives\sb_acidbomb_skill.nut
    // context: sb_acidbomb_skill.create.m.Name
    {
        en = "2. Acid Grenade"
        es = "2. Granada de ácido"
    }
    // context: sb_acidbomb_skill.create.m.Description
    {
        en = "Throws an acid grenade at the target area, corroding armor and helmet. \n[color=#8f1e1e]Requirements:[/color] 199 Crowns"
        es = "Lanza una granada de ácido a la zona objetivo, corroyendo la armadura y el casco. \n[color=#8f1e1e]Requisitos:[/color] 199 coronas"
    }
    // en = "Has a range of <v:int_tag> tiles"
    // en base_es
    // context: sb_acidbomb_skill.getTooltip.ret.push().text
    {
        // text = "Damage: [color=" + this.Const.UI.Color.PositiveValue + "]30~90[/color]"
        mode = "pattern"
        en = "Damage: [color=<color:str>]30~90[/color]"
        es = "Daño: [color=<color>]30~90[/color]"
    }
    // context: sb_acidbomb_skill.getTooltip.ret.push().text
    {
        // text = "Cooldown : 8 turn \nCooldown left: [color=#8f1e1e]" + this.Math.max(0, (this.m.Cooldown - this.m.Skillcool)) + "[/color] turn"
        mode = "pattern"
        en = "Cooldown : 8 turn \nCooldown left: [color=#8f1e1e]<n:int>[/color] turn"
        es = "Enfriamiento: 8 turnos \nEnfriamiento restante: [color=#8f1e1e]<n>[/color] turnos"
    }
    // context: sb_acidbomb_skill.getTooltip.ret.push().text
    {
        // text = "Own [color=#e6b71e]" + this.World.Assets.getMoney() + "[/color] crowns"
        mode = "pattern"
        en = "Own [color=#e6b71e]<n:int>[/color] crowns"
        es = "Tienes [color=#e6b71e]<n>[/color] coronas"
    }
    // FILE: scripts\skills\actives\sb_backstab_skill.nut
    // context: sb_backstab_skill.create.m.Name
    {
        en = "3. Backstab"
        es = "3. Puñalada por la espalda"
    }
    // context: sb_backstab_skill.create.m.Description
    {
        en = "Move behind the target to attack their head. Daze the target, even if it misses. (Melee Skill)\n[color=#8f1e1e]Requirements:[/color] Dagger"
        es = "Te colocas detrás del objetivo para atacarle a la cabeza. Atonta al objetivo aunque falle. (Habilidad cuerpo a cuerpo)\n[color=#8f1e1e]Requisitos:[/color] daga"
    }
    // context: sb_backstab_skill.getTooltip.ret.push().text
    {
        en = "Has +10% chance to hit"
        es = "Tiene +10% de probabilidad de acertar"
    }
    // context: sb_backstab_skill.getTooltip.ret.push().text
    {
        en = "+1 Bonus damage per round (Max at 51 rounds)"
        es = "+1 de daño extra por ronda (máximo en la ronda 51)"
    }
    // context: sb_backstab_skill.onKnockedDown.Time.scheduleEvent().Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(_tag.Target) + " dazed");
        mode = "pattern"
        en = "<target:str> dazed"
        es = "<target> atontado"
    }
    // FILE: scripts\skills\actives\sb_beartrap_skill.nut
    // context: sb_beartrap_skill.create.m.Name
    {
        en = "4. Bear Trap"
        es = "4. Cepo"
    }
    // context: sb_beartrap_skill.create.m.Description
    {
        en = "Place a bear trap on an empty tile. The target who steps on the trap takes 70-90 armor-ignoring damage and is stunned. This damage permanently cripples enemies instead of killing them"
        es = "Coloca un cepo en una casilla vacía. Quien pise la trampa sufre 70-90 de daño que ignora la armadura y queda aturdido. Este daño lisia permanentemente a los enemigos en lugar de matarlos"
    }
    // context: sb_beartrap_skill.getTooltip.ret.push().text
    {
        // text = "Cooldown : 3 turn \nCooldown left: [color=#8f1e1e]" + this.Math.max(0, (this.m.Cooldown - this.m.Skillcool)) + "[/color] turn"
        mode = "pattern"
        en = "Cooldown : 3 turn \nCooldown left: [color=#8f1e1e]<n:int>[/color] turn"
        es = "Enfriamiento: 3 turnos \nEnfriamiento restante: [color=#8f1e1e]<n>[/color] turnos"
    }
    // context: sb_beartrap_skill.onUse.p.Type
    // en = "Beartrap"  // identificador de tipo de efecto de casilla
    // context: sb_beartrap_skill.onUse.p.Tooltip
    {
        en = "Bear Trap is here, grants damage and stun effect."
        es = "Aquí hay un cepo, que causa daño y aturde."
    }
    // context: sb_beartrap_skill.onApplyMagicFire.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(_entity) + " loses HP.");
        mode = "pattern"
        en = "<entity:str> loses HP."
        es = "<entity> pierde puntos de vida."
    }
    // FILE: scripts\skills\actives\sb_bkcharge_skill.nut
    // context: sb_bkcharge_skill.create.m.Name
    {
        en = "5. Berserker Charge"
        es = "5. Carga berserker"
    }
    // context: sb_bkcharge_skill.create.m.Description
    {
        en = "Charges to the target tile, attacking enemies around the landing tile. Damaged enemies are staggered. (Melee Skill)"
        es = "Carga hasta la casilla objetivo y ataca a los enemigos adyacentes a la casilla de llegada. Los enemigos dañados quedan tambaleantes. (Habilidad cuerpo a cuerpo)"
    }
    // context: sb_bkcharge_skill.getTooltip.ret.push().text
    {
        en = "Relentless, Lone Wolf (perk) : +20 Damage"
        es = "Implacable, Lobo solitario (ventaja): +20 de daño"
    }
    // context: sb_bkcharge_skill.getTooltip.ret.push().text
    {
        // text = "Cooldown : 6 turn \nCooldown left: [color=#8f1e1e]" + this.Math.max(0, (this.m.Cooldown - this.m.Skillcool)) + "[/color] turn"
        mode = "pattern"
        en = "Cooldown : 6 turn \nCooldown left: [color=#8f1e1e]<n:int>[/color] turn"
        es = "Enfriamiento: 6 turnos \nEnfriamiento restante: [color=#8f1e1e]<n>[/color] turnos"
    }
    // en = "<open:tag>Can not be used because this character is engaged in melee<close:tag>"
    // en base_es
    // FILE: scripts\skills\actives\sb_blackbomb_skill.nut
    // context: sb_blackbomb_skill.create.m.Name
    {
        en = "6. Black Magic Grenade"
        es = "6. Granada de magia negra"
    }
    // context: sb_blackbomb_skill.create.m.Description
    {
        en = "Throws a magic grenade that has a random negative effect on the target area. \n[color=#8f1e1e]Requirements:[/color] 199 Crowns"
        es = "Lanza una granada mágica que aplica un efecto negativo aleatorio en la zona objetivo. \n[color=#8f1e1e]Requisitos:[/color] 199 coronas"
    }
    // context: sb_blackbomb_skill.getTooltip.ret.push().text
    {
        en = "AOE Random Debuff"
        es = "Efecto negativo aleatorio en área"
    }
    // context: sb_blackbomb_skill.onApply.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(tg) + " loses HP.");
        mode = "pattern"
        en = "<target:str> loses HP."
        es = "<target> pierde puntos de vida."
    }
    // FILE: scripts\skills\actives\sb_blessing_skill.nut
    // context: sb_blessing_skill.create.m.Name
    {
        en = "7. Blessing"
        es = "7. Bendición"
    }
    // context: sb_blessing_skill.create.m.Description
    {
        en = "Gives various beneficial effects to the target"
        es = "Otorga varios efectos beneficiosos al objetivo"
    }
    // context: sb_blessing_skill.getTooltip.ret.push().text
    {
        en = "+2 AP, 30% Less damage taken next, +30% Next attack damage. (If multiple targets are hit, only the first one will receive increased damage. If the attack misses, the effect is wasted)"
        es = "+2 PA, -30% de daño recibido en el siguiente golpe, +30% de daño en el siguiente ataque. (Si se golpea a varios objetivos, solo el primero recibe el daño aumentado. Si el ataque falla, el efecto se desperdicia)"
    }
    // context: sb_blessing_skill.getTooltip.ret.push().text
    {
        // text = "Cooldown: 5 turn \nCooldown left: [color=#8f1e1e]" + this.Math.max(0, (this.m.Cooldown - this.m.Skillcool)) + "[/color] turn"
        mode = "pattern"
        en = "Cooldown: 5 turn \nCooldown left: [color=#8f1e1e]<n:int>[/color] turn"
        es = "Enfriamiento: 5 turnos \nEnfriamiento restante: [color=#8f1e1e]<n>[/color] turnos"
    }
    // FILE: scripts\skills\actives\sb_bloodletting_skill.nut
    // context: sb_bloodletting_skill.create.m.Name
    {
        en = "8. Bloodletting Therapy"
        es = "8. Terapia de sangría"
    }
    // context: sb_bloodletting_skill.create.m.Description
    {
        en = "Heals an ally using bloodletting therapy. This skill can also be used on oneself."
        es = "Cura a un aliado mediante una sangría. Esta habilidad también puede usarse sobre uno mismo."
    }
    // context: sb_bloodletting_skill.getTooltip.ret.push().text
    {
        // text = "Restore [color=" + this.Const.UI.Color.PositiveValue + "]0~50[/color] health"
        mode = "pattern"
        en = "Restore [color=<color:str>]0~50[/color] health"
        es = "Restaura [color=<color>]0~50[/color] puntos de vida"
    }
    // context: sb_bloodletting_skill.getTooltip.ret.push().text
    {
        en = "Removes Poison / Drunk / Hangover effects. Gain a random damage Bleed effect."
        es = "Elimina los efectos de Veneno / Borrachera / Resaca. Provoca una hemorragia de daño aleatorio."
    }
    // FILE: scripts\skills\actives\sb_bloodlust_skill.nut
    // context: sb_bloodlust_skill.create.m.Name
    {
        en = "9. Blood Lust"
        es = "9. Sed de sangre"
    }
    // context: sb_bloodlust_skill.create.m.Description
    {
        // this.m.Description = "Increases combat power with blood lust. This skill can also be used on oneself. When casting a skill, the caster loses [color=" + this.Const.UI.Color.NegativeValue + "]10[/color] Health.";
        mode = "pattern"
        en = "Increases combat power with blood lust. This skill can also be used on oneself. When casting a skill, the caster loses [color=<color:str>]10[/color] Health."
        es = "Aumenta el poder de combate con sed de sangre. Esta habilidad también puede usarse sobre uno mismo. Al lanzarla, el lanzador pierde [color=<color>]10[/color] puntos de vida."
    }
    // context: sb_bloodlust_skill.getTooltip.ret.text
    {
        // text = "[color=" + this.Const.UI.Color.PositiveValue + "]+20%[/color] Melee damage, [color=" + this.Const.UI.Color.PositiveValue + "]+5[/color] Melee skill"
        mode = "pattern"
        en = "[color=<color1:str>]+20%[/color] Melee damage, [color=<color2:str>]+5[/color] Melee skill"
        es = "[color=<color1>]+20%[/color] de daño cuerpo a cuerpo, [color=<color2>]+5[/color] de Habilidad cuerpo a cuerpo"
    }
    // context: sb_bloodlust_skill.getTooltip.ret.text
    {
        en = "Lasts for 1 turns"
        es = "Dura 1 turno"
    }
    // context: sb_bloodlust_skill.getTooltip.ret.text
    {
        en = "Can only be used once per turn."
        es = "Solo puede usarse una vez por turno."
    }
    // FILE: scripts\skills\actives\sb_bribe_skill.nut
    // context: sb_bribe_skill.create.m.Name
    {
        en = "10. Bribe"
        es = "10. Soborno"
    }
    // context: sb_bribe_skill.create.m.Description
    {
        en = "Bribe the target enemy. Bribed target receives flee state, stun for 3 turns.\n[color=#8f1e1e]Requirements:[/color] 149 Crowns"
        es = "Soborna al enemigo objetivo. El objetivo sobornado entra en estado de huida y queda aturdido durante 3 turnos.\n[color=#8f1e1e]Requisitos:[/color] 149 coronas"
    }
    // context: sb_bribe_skill.getTooltip.ret.push().text
    {
        en = "[color=#135213]77%[/color] chance of success (The success rate decreases if the target's bravery is high)"
        es = "[color=#135213]77%[/color] de probabilidad de éxito (la probabilidad disminuye si la Resolución del objetivo es alta)"
    }
    // context: sb_bribe_skill.getTooltip.ret.push().text
    {
        en = "[color=#135213]70%[/color] chance of success (The success rate decreases if the target's bravery is high)"
        es = "[color=#135213]70%[/color] de probabilidad de éxito (la probabilidad disminuye si la Resolución del objetivo es alta)"
    }
    // context: sb_bribe_skill.onUse.Tactical.EventLog.logEx()
    {
        // this.Tactical.EventLog.logEx(this.Const.UI.getColorizedEntityName(target) + " A is bribed");
        mode = "pattern"
        en = "<target:str> A is bribed"
        es = "<target> ha sido sobornado"
    }
    // context: sb_bribe_skill.onUse.Tactical.EventLog.logEx()
    {
        // this.Tactical.EventLog.logEx(this.Const.UI.getColorizedEntityName(target) + " A is not bribed");
        mode = "pattern"
        en = "<target:str> A is not bribed"
        es = "<target> no ha sido sobornado"
    }
    // FILE: scripts\skills\actives\sb_cannon_skill.nut
    // context: sb_cannon_skill.create.m.Name
    {
        en = "11. Cannon Barrage"
        es = "11. Andanada de cañón"
    }
    // context: sb_cannon_skill.create.m.Description
    {
        en = "After 3 turns, bombard the selected area. \n[color=#8f1e1e]Requirements:[/color] 199 Crowns"
        es = "Tras 3 turnos, bombardea la zona seleccionada. \n[color=#8f1e1e]Requisitos:[/color] 199 coronas"
    }
    // context: sb_cannon_skill.getTooltip.ret.push().text
    {
        // text = "Damage: [color=" + this.Const.UI.Color.PositiveValue + "]70 ~ 150[/color] (200% damage to armor)"
        mode = "pattern"
        en = "Damage: [color=<color:str>]70 ~ 150[/color] (200% damage to armor)"
        es = "Daño: [color=<color>]70 ~ 150[/color] (200% de daño a la armadura)"
    }
    // context: sb_cannon_skill.getTooltip.ret.push().text
    {
        // text = "Cooldown : 7 turn \nCooldown left: [color=#8f1e1e]" + this.Math.max(0, (this.m.Cooldown - this.m.Skillcool)) + "[/color] turn"
        mode = "pattern"
        en = "Cooldown : 7 turn \nCooldown left: [color=#8f1e1e]<n:int>[/color] turn"
        es = "Enfriamiento: 7 turnos \nEnfriamiento restante: [color=#8f1e1e]<n>[/color] turnos"
    }
    // FILE: scripts\skills\actives\sb_chokentoss_skill.nut
    // context: sb_chokentoss_skill.create.m.Name
    {
        en = "12. Brute Toss"
        es = "12. Lanzamiento brutal"
    }
    // context: sb_chokentoss_skill.create.m.Description
    {
        en = "Throws the target to the designated tile, dealing damage. Always a 77% chance of success. Removes shieldwall / spearwall / riposte. (Takedown Skill)"
        es = "Arroja al objetivo a la casilla designada, causándole daño. Siempre tiene un 77% de probabilidad de éxito. Elimina Muro de escudos / Muro de lanzas / Contraataque. (Habilidad de derribo)"
    }
    // context: sb_chokentoss_skill.getTooltip.ret.push().text
    {
        // text = "Has a range of " + this.getMaxRange() + " tiles (After Level 10 : Increased Max Range)"
        mode = "pattern"
        en = "Has a range of <n:int> tiles (After Level 10 : Increased Max Range)"
        es = "Tiene un alcance de <n> casillas (a partir del nivel 10: alcance máximo aumentado)"
    }
    // context: sb_chokentoss_skill.getTooltip.ret.push().text
    {
        en = "Base Damage 30~150 (150% damage to armor, Max damage increases with the number of Takedown skills)"
        es = "Daño base 30~150 (150% de daño a la armadura; el daño máximo aumenta con el número de habilidades de derribo)"
    }
    // context: sb_chokentoss_skill.getTooltip.ret.push().text
    {
        // text = "[color=" + this.Const.UI.Color.NegativeValue + "]WARNING:[/color] This skill is removed at the end of the turn or when waiting."
        mode = "pattern"
        en = "[color=<color:str>]WARNING:[/color] This skill is removed at the end of the turn or when waiting."
        es = "[color=<color>]AVISO:[/color] Esta habilidad desaparece al final del turno o al esperar."
    }
    // context: sb_chokentoss_skill.onUse.Tactical.EventLog.logEx()
    {
        // this.Tactical.EventLog.logEx(this.Const.UI.getColorizedEntityName(_user) + " uses " + this.getName() + " on " + this.Const.UI.getColorizedEntityName(target) + ", but misses");
        mode = "pattern"
        en = "<user:str> uses <skill:str> on <target:str>, but misses"
        es = "<user> usa <skill> contra <target>, pero falla"
    }
    // context: sb_chokentoss_skill.onUse.Tactical.EventLog.logEx()
    {
        // this.Tactical.EventLog.logEx(this.Const.UI.getColorizedEntityName(_user) + " uses " + this.getName() + " on " + this.Const.UI.getColorizedEntityName(target));
        mode = "pattern"
        en = "<user:str> uses <skill:str> on <target:str>"
        es = "<user> usa <skill> contra <target>"
    }
    // context: sb_chokentoss_skill.onUse.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(_user) + " threw " + this.Const.UI.getColorizedEntityName(target));
        mode = "pattern"
        en = "<user:str> threw <target:str>"
        es = "<user> ha arrojado a <target>"
    }
    // FILE: scripts\skills\actives\sb_command_skill.nut
    // context: sb_command_skill.create.m.Name
    {
        en = "13. Battle Command"
        es = "13. Orden de batalla"
    }
    // context: sb_command_skill.create.m.Description
    {
        en = "Give tactical orders to all allies to prepare for enemy attacks."
        es = "Da órdenes tácticas a todos los aliados para prepararse ante los ataques enemigos."
    }
    // context: sb_command_skill.getTooltip.ret.push().text
    {
        en = "Command all allies to use Shield Wall, Spear Wall, and Riposte"
        es = "Ordena a todos los aliados usar Muro de escudos, Muro de lanzas y Contraataque"
    }
    // FILE: scripts\skills\actives\sb_concent_skill.nut
    // context: sb_concent_skill.create.m.Name
    {
        en = "14. Concentration"
        es = "14. Concentración"
    }
    // context: sb_concent_skill.create.m.Description
    {
        en = "Use all AP this turn. Gain beneficial buffs until the next turn."
        es = "Consume todos los PA de este turno. Obtiene efectos beneficiosos hasta el siguiente turno."
    }
    // context: sb_concent_skill.getTooltip.ret.push().text
    {
        en = "+50% Damage. +20 Melee skill. +20 Ranged skill. -50% Skill fatigue cost. Removed fatigue penalty from enemy attacks."
        es = "+50% de daño. +20 de Habilidad cuerpo a cuerpo. +20 de Habilidad a distancia. -50% de coste de fatiga de las habilidades. Elimina la penalización de fatiga por ataques enemigos."
    }
    // context: sb_concent_skill.getTooltip.ret.push().text
    {
        // text = "Cooldown: 4 turn \nCooldown left: [color=#8f1e1e]" + this.Math.max(0, (this.m.Cooldown - this.m.Skillcool)) + "[/color] turn"
        mode = "pattern"
        en = "Cooldown: 4 turn \nCooldown left: [color=#8f1e1e]<n:int>[/color] turn"
        es = "Enfriamiento: 4 turnos \nEnfriamiento restante: [color=#8f1e1e]<n>[/color] turnos"
    }
    // FILE: scripts\skills\actives\sb_cqcthrowing_skill.nut
    // context: sb_cqcthrowing_skill.create.m.Name
    {
        en = "15. Perfect Aimed Throw"
        es = "15. Lanzamiento perfecto"
    }
    // context: sb_cqcthrowing_skill.create.m.Description
    {
        en = "Deals powerful damage to an enemy located 3 tiles away. (Ranged Skill)\n[color=#8f1e1e]Requirements:[/color] Javelin / Throwing Axe / Throwing Spear / Staff Sling / Spiked Bolas"
        es = "Inflige un daño devastador a un enemigo situado a 3 casillas. (Habilidad a distancia)\n[color=#8f1e1e]Requisitos:[/color] Jabalina / Hacha arrojadiza / Lanza arrojadiza / Fustíbalo / Bolas con pinchos"
    }
    // context: sb_cqcthrowing_skill.getTooltip.ret.push().text
    {
        en = "Throwing Mastery : +20% Hit Chance"
        es = "Dominio de Armas arrojadizas: +20% de probabilidad de acertar"
    }
    // context: sb_cqcthrowing_skill.getTooltip.ret.push().text
    {
        // text = "Has [color=#135213]" + ammo + "[/color] throwing weapons left"
        mode = "pattern"
        en = "Has [color=#135213]<n:int>[/color] throwing weapons left"
        es = "Le quedan [color=#135213]<n>[/color] armas arrojadizas"
    }
    // context: sb_cqcthrowing_skill.getTooltip.ret.push().text
    {
        en = "[color=#8f1e1e]No throwing weapons left[/color]"
        es = "[color=#8f1e1e]No le quedan armas arrojadizas[/color]"
    }
    // FILE: scripts\skills\actives\sb_cure_skill.nut
    // context: sb_cure_skill.create.m.Name
    {
        en = "16. Battle Cure"
        es = "16. Cura de batalla"
    }
    // context: sb_cure_skill.create.m.Description
    {
        en = "Removes various negative effects inflicted in battle. \n[color=#8f1e1e]Requirements:[/color] 99 Crowns"
        es = "Elimina varios efectos negativos sufridos en batalla. \n[color=#8f1e1e]Requisitos:[/color] 99 coronas"
    }
    // context: sb_cure_skill.getTooltip.ret.push().text
    {
        en = "Bandages and Antidote in bag : Using both items. Heal 50 HP. Reduce 50 fatigue. Removes Semi/Temporary Injuries. Immunity to Poison and Bleeding for 3~5 turns"
        es = "Con vendas y Antídoto en la bolsa: consume ambos objetos. Cura 50 puntos de vida. Reduce 50 de fatiga. Elimina las lesiones temporales y semipermanentes. Inmunidad al veneno y la hemorragia durante 3~5 turnos"
    }
    // context: sb_cure_skill.onUse.Tactical.EventLog.logEx()
    // en = "<this.Const.UI.getColorizedEntityName(_user)> uses <this.getName()> on <this.Const.UI.getColorizedEntityName(_targetTile.getEntity())>"  // mismo patrón que otro par: <user:str> uses <skill:str> on <target:str>
    // FILE: scripts\skills\actives\sb_demon_skill.nut
    // context: sb_demon_skill.create.m.Name
    {
        en = "17. Demonize"
        es = "17. Demonización"
    }
    // context: sb_demon_skill.create.m.Description
    {
        en = "Gains great power through evil sorcery. But it could come with a terrible cost."
        es = "Obtiene un gran poder mediante hechicería maligna. Pero puede tener un precio terrible."
    }
    // context: sb_demon_skill.getTooltip.ret.push().text
    {
        en = "+100 HP. +50% damage. Reaches full condition. The armor and helm drop, remaining durability forms living armor."
        es = "+100 de puntos de vida. +50% de daño. Recupera la condición al máximo. La armadura y el casco se caen; su durabilidad restante forma una armadura viviente."
    }
    // context: sb_demon_skill.getTooltip.ret.push().text
    {
        en = "When you have Unspeakable Ritual(73) skill : Further increases the damage of this skill."
        es = "Si tienes la habilidad Ritual innombrable (73): aumenta aún más el daño de esta habilidad."
    }
    // context: sb_demon_skill.getTooltip.ret.push().text
    {
        // text = "This skill is used by selecting self as a target. [color=" + this.Const.UI.Color.NegativeValue + "]Terrible things can happen to this character after a battle[/color]"
        mode = "pattern"
        en = "This skill is used by selecting self as a target. [color=<color:str>]Terrible things can happen to this character after a battle[/color]"
        es = "Esta habilidad se usa seleccionándose a uno mismo como objetivo. [color=<color>]A este personaje le pueden ocurrir cosas terribles tras una batalla[/color]"
    }
    // FILE: scripts\skills\actives\sb_devablow_skill.nut
    // context: sb_devablow_skill.create.m.Name
    {
        en = "18. Devastating Blow"
        es = "18. Golpe devastador"
    }
    // context: sb_devablow_skill.create.m.Description
    {
        en = "Use a powerful strike with a melee weapon. It puts a lot of strain on the weapon. (Melee Skill)\n[color=#8f1e1e]Requirements:[/color] Melee Weapon"
        es = "Asesta un golpe poderoso con un arma cuerpo a cuerpo. Somete el arma a un gran desgaste. (Habilidad cuerpo a cuerpo)\n[color=#8f1e1e]Requisitos:[/color] arma cuerpo a cuerpo"
    }
    // context: sb_devablow_skill.getTooltip.ret.push().text
    {
        // text = "Two-Handed Melee Weapon: [color=" + this.Const.UI.Color.PositiveValue + "]200%[/color] Damage, \nOne-Handed Melee Weapon: [color=" + this.Const.UI.Color.PositiveValue + "]300%[/color] Damage"
        mode = "pattern"
        en = "Two-Handed Melee Weapon: [color=<color1:str>]200%[/color] Damage, \nOne-Handed Melee Weapon: [color=<color2:str>]300%[/color] Damage"
        es = "Arma cuerpo a cuerpo a dos manos: [color=<color1>]200%[/color] de daño, \nArma cuerpo a cuerpo a una mano: [color=<color2>]300%[/color] de daño"
    }
    // context: sb_devablow_skill.getTooltip.ret.push().text
    {
        en = "50% chance to disarm the target on hit."
        es = "50% de probabilidad de desarmar al objetivo al acertar."
    }
    // context: sb_devablow_skill.getTooltip.ret.push().text
    {
        // text = "[color=" + this.Const.UI.Color.NegativeValue + "]WARNING:[/color] Uses 26% of max weapon durability. Cannot be used if current durability is 10 or less."
        mode = "pattern"
        en = "[color=<color:str>]WARNING:[/color] Uses 26% of max weapon durability. Cannot be used if current durability is 10 or less."
        es = "[color=<color>]AVISO:[/color] Consume el 26% de la durabilidad máxima del arma. No puede usarse si la durabilidad actual es 10 o menos."
    }
    // context: sb_devablow_skill.getTooltip.ret.push().text
    {
        // text = "[color=" + this.Const.UI.Color.NegativeValue + "]WARNING:[/color] Uses 30% of max weapon durability. Cannot be used if current durability is 10 or less."
        mode = "pattern"
        en = "[color=<color:str>]WARNING:[/color] Uses 30% of max weapon durability. Cannot be used if current durability is 10 or less."
        es = "[color=<color>]AVISO:[/color] Consume el 30% de la durabilidad máxima del arma. No puede usarse si la durabilidad actual es 10 o menos."
    }
    // context: sb_devablow_skill.onUse.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(_user) + " has disarmed " + this.Const.UI.getColorizedEntityName(target) + " for one turn");
        mode = "pattern"
        en = "<user:str> has disarmed <target:str> for one turn"
        es = "<user> ha desarmado a <target> durante un turno"
    }
    // FILE: scripts\skills\actives\sb_drainblood_skill.nut
    // context: sb_drainblood_skill.create.m.Name
    {
        en = "19. Drain Blood"
        es = "19. Drenar sangre"
    }
    // context: sb_drainblood_skill.create.m.Description
    {
        en = "Cast on a bleeding target to deal damage and restore the caster's fatigue. This effect is enhanced by stacks of bleeding on the target."
        es = "Se lanza sobre un objetivo que sangra para infligir daño y recuperar fatiga del lanzador. El efecto aumenta con cada acumulación de sangrado del objetivo."
    }
    // context: sb_drainblood_skill.getTooltip.ret.push().text
    {
        en = "Inflicts 30 damage per stack of bleeding and restores 15 fatigue to the caster"
        es = "Inflige 30 de daño por acumulación de sangrado y recupera 15 de fatiga al lanzador"
    }
    // context: sb_drainblood_skill.getTooltip.ret.push().text
    {
        // text = "Cooldown: 2 turn \nCooldown left: [color=#8f1e1e]" + this.Math.max(0, (this.m.Cooldown - this.m.Skillcool)) + "[/color] turn"
        mode = "pattern"
        en = "Cooldown: 2 turn \nCooldown left: [color=#8f1e1e]<left:int>[/color] turn"
        es = "Enfriamiento: 2 turnos \nEnfriamiento restante: [color=#8f1e1e]<left>[/color] turnos"
    }
    // FILE: scripts\skills\actives\sb_earthquake_skill.nut
    // context: sb_earthquake_skill.create.m.Name
    {
        en = "20. Earthquake"
        es = "20. Terremoto"
    }
    // context: sb_earthquake_skill.create.m.Description
    {
        en = "Shakes the ground with magic, inflicting negative effects on targets in the area. Has no effect on caster himself."
        es = "Sacude el suelo con magia e inflige efectos negativos a los objetivos de la zona. No afecta al propio lanzador."
    }
    // context: sb_earthquake_skill.getTooltip.ret.push().text
    {
        en = "Negative effects: Staggered (-50% initiative), Expose Weakness (-10 defense, 2 turn), Morale Check (50% chance)"
        es = "Efectos negativos: Tambaleante (-50% de iniciativa), Debilidad expuesta (-10 de defensa, 2 turnos), Prueba de moral (50% de probabilidad)"
    }
    // context: sb_earthquake_skill.getTooltip.ret.push().text
    {
        // text = "Cooldown: 7 turn \nCooldown left: [color=#8f1e1e]" + this.Math.max(0, (this.m.Cooldown - this.m.Skillcool)) + "[/color] turn"
        mode = "pattern"
        en = "Cooldown: 7 turn \nCooldown left: [color=#8f1e1e]<left:int>[/color] turn"
        es = "Enfriamiento: 7 turnos \nEnfriamiento restante: [color=#8f1e1e]<left>[/color] turnos"
    }
    // FILE: scripts\skills\actives\sb_electric_skill.nut
    // context: sb_electric_skill.create.m.Name
    {
        en = "21. Electric Shock"
        es = "21. Descarga eléctrica"
    }
    // context: sb_electric_skill.create.m.Description
    {
        en = "Deal electrical damage to the target and stun for 1 turn"
        es = "Inflige daño eléctrico al objetivo y lo aturde durante 1 turno"
    }
    // context: sb_electric_skill.getTooltip.ret.push().text
    {
        en = "Targets with soaked or similar debuffs take 300% more damage."
        es = "Los objetivos empapados o con penalizaciones similares reciben un 300% más de daño."
    }
    // FILE: scripts\skills\actives\sb_feast_skill.nut
    // context: sb_feast_skill.create.m.Name
    {
        en = "22. Feast"
        es = "22. Festín"
    }
    // context: sb_feast_skill.create.m.Description
    {
        en = "Feast on a corpse to regain health and reduce fatigue."
        es = "Se da un festín con un cadáver para recuperar salud y reducir la fatiga."
    }
    // context: sb_feast_skill.getTooltip.text
    {
        en = "Restore 25 Health and 25 Fatigue. Removes all temporary injuries"
        es = "Recupera 25 de salud y 25 de fatiga. Elimina todas las lesiones temporales"
    }
    // context: sb_feast_skill.getTooltip.text
    {
        en = "Can be used when there is a corpse on the caster's tile."
        es = "Se puede usar cuando hay un cadáver en la casilla del lanzador."
    }
    // FILE: scripts\skills\actives\sb_fireball_skill.nut
    // context: sb_fireball_skill.create.m.Name
    {
        en = "23. Fire Ball"
        es = "23. Bola de fuego"
    }
    // context: sb_fireball_skill.create.m.Description
    {
        en = "Casts a powerful fireball spell that explodes at the target location. Can hit many targets. (Ranged Skill)"
        es = "Lanza un poderoso hechizo de bola de fuego que explota en el punto elegido. Puede alcanzar a varios objetivos. (Habilidad a distancia)"
    }
    // context: sb_fireball_skill.getTooltip.ret.push().text
    {
        en = "+9% Hit chance, Ignores obstacles, Can hit up to 4 targets, +2 Max damage per level"
        es = "+9% de probabilidad de acertar, ignora los obstáculos, puede alcanzar hasta 4 objetivos, +2 de daño máximo por nivel"
    }
    // FILE: scripts\skills\actives\sb_firebomb_skill.nut
    // context: sb_firebomb_skill.create.m.Name
    {
        en = "24. Hellfire Grenade"
        es = "24. Granada infernal"
    }
    // context: sb_firebomb_skill.create.m.Description
    {
        en = "Throws a grenade that emits malicious magical flames, burning 7 tiles over 3 rounds. Burns away existing tile effects like Smoke or Miasma. This fire is stronger than normal flame, lasts longer, ignore fire immunity and burns all enemies and allies at the target location regardless. Anyone ending their turn inside the burning area will catch fire and take damage - friend and foe alike. \n[color=#8f1e1e]Requirements:[/color] 199 Crowns"
        es = "Arroja una granada que desprende llamas mágicas malignas y quema 7 casillas durante 3 rondas. Consume los efectos de casilla existentes, como el humo o el miasma. Este fuego es más fuerte que las llamas normales, dura más, ignora la inmunidad al fuego y quema sin distinción a todos los enemigos y aliados del punto elegido. Cualquiera que termine su turno dentro de la zona en llamas prenderá y recibirá daño, sea amigo o enemigo. \n[color=#8f1e1e]Requisitos:[/color] 199 coronas"
    }
    // context: sb_firebomb_skill.getTooltip.ret.push().text
    {
        en = "20~30 Damage per turn to both health and armor. (This damage permanently cripples enemies instead of killing them)"
        es = "20~30 de daño por turno tanto a la salud como a la armadura. (Este daño deja lisiados permanentemente a los enemigos en lugar de matarlos)"
    }
    // context: sb_firebomb_skill.onApply.p.Type
    {
        en = "Hellfire"
        es = "Fuego infernal"
    }
    // context: sb_firebomb_skill.onApply.p.Tooltip
    {
        en = "Hellfire rages here, melting armor and flesh alike"
        es = "Aquí arde el fuego infernal, que funde por igual armadura y carne"
    }
    // FILE: scripts\skills\actives\sb_flamewave_skill.nut
    // context: sb_flamewave_skill.create.m.Name
    {
        en = "25. Flame Wave"
        es = "25. Ola de llamas"
    }
    // context: sb_flamewave_skill.create.m.Description
    {
        en = "Burns and dazes multiple targets in a straight line. Can hit up to 5 targets. \n[color=#8f1e1e]Requirements:[/color] 199 Crowns"
        es = "Quema y atonta a varios objetivos en línea recta. Puede alcanzar hasta 5 objetivos. \n[color=#8f1e1e]Requisitos:[/color] 199 coronas"
    }
    // context: sb_flamewave_skill.applyEffectToTarget.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(_target) + " is dazed");
        mode = "pattern"
        en = "<name:str> is dazed"
        es = "<name> está atontado"
    }
    // FILE: scripts\skills\actives\sb_flingback_skill.nut
    // context: sb_flingback_skill.create.m.Name
    {
        en = "26. Fling Back"
        es = "26. Arrojar hacia atrás"
    }
    // context: sb_flingback_skill.create.m.Description
    {
        en = "Throws the target behind the caster, dealing damage. The caster moves to the location where the target was originally. On hit, staggers the target and removes shieldwall / spearwall / riposte. (Melee, Takedown Skill)"
        es = "Arroja al objetivo detrás del lanzador e inflige daño. El lanzador se desplaza a la posición que ocupaba el objetivo. Si acierta, hace tambalear al objetivo y le elimina Muro de escudos / Muro de lanzas / Contraataque. (Habilidad cuerpo a cuerpo, de derribo)"
    }
    // context: sb_flingback_skill.getTooltip.ret.push().text
    {
        en = "+15% Additional hit chance, Max damage increases with the number of Takedown skills"
        es = "+15% de probabilidad adicional de acertar, el daño máximo aumenta con el número de habilidades de derribo"
    }
    // context: sb_flingback_skill.getTooltip.ret.push().text
    {
        // text = "Cooldown: 3 turn \nCooldown left: [color=#8f1e1e]" + this.Math.max(0, (this.m.Cooldown - this.m.Skillcool)) + "[/color] turn"
        mode = "pattern"
        en = "Cooldown: 3 turn \nCooldown left: [color=#8f1e1e]<left:int>[/color] turn"
        es = "Enfriamiento: 3 turnos \nEnfriamiento restante: [color=#8f1e1e]<left>[/color] turnos"
    }
    // context: sb_flingback_skill.onUse.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(_user) + " moved " + this.Const.UI.getColorizedEntityName(target));
        mode = "pattern"
        en = "<user:str> moved <target:str>"
        es = "<user> ha movido a <target>"
    }
    // context: sb_flingback_skill.onUse.Tactical.EventLog.log()
    // en = "<this.Const.UI.getColorizedEntityName(_user)> has staggered <this.Const.UI.getColorizedEntityName(target)> for one turn"  // mismo patrón que otro par: <user:str> has staggered <target:str> for one turn
    // FILE: scripts\skills\actives\sb_fonature_skill.nut
    // context: sb_fonature_skill.create.m.Name
    {
        en = "27. Force of Nature"
        es = "27. Fuerza de la naturaleza"
    }
    // context: sb_fonature_skill.create.m.Description
    {
        en = "Roots and damages the target with poisonous vines."
        es = "Inmoviliza y daña al objetivo con enredaderas venenosas."
    }
    // FILE: scripts\skills\actives\sb_frenzy_skill.nut
    // context: sb_frenzy_skill.create.m.Name
    {
        en = "28. Wicked Frenzy"
        es = "28. Frenesí perverso"
    }
    // context: sb_frenzy_skill.create.m.Description
    {
        en = "Steals the power of your allies to strengthen yourself. This effect lasts until the end of the battle."
        es = "Roba el poder de tus aliados para fortalecerte. El efecto dura hasta el final de la batalla."
    }
    // context: sb_frenzy_skill.getTooltip.ret.push().text
    {
        en = "[color=#8f1e1e]Target ally[/color] : -50% to all stats. The morale status becomes 'Breaking'."
        es = "[color=#8f1e1e]Aliado objetivo[/color]: -50% a todos los atributos. Su estado de moral pasa a ser «Viniéndose abajo»."
    }
    // context: sb_frenzy_skill.getTooltip.ret.push().text
    {
        en = "[color=#135213]Self[/color] : +15% to all stats. +30% Damage when attacking enemies within 1 tile."
        es = "[color=#135213]Uno mismo[/color]: +15% a todos los atributos. +30% de daño al atacar a enemigos a 1 casilla de distancia."
    }
    // FILE: scripts\skills\actives\sb_frostblast_skill.nut
    // context: sb_frostblast_skill.create.m.Name
    {
        en = "29. Frost Blast"
        es = "29. Ráfaga de escarcha"
    }
    // context: sb_frostblast_skill.create.m.Description
    {
        en = "Casts a powerful cold spell. The area affected by the skill turns into a snow tile, and units located at that point become cold. (Ranged Skill)"
        es = "Lanza un poderoso hechizo de frío. La zona afectada por la habilidad se convierte en casilla de nieve y las unidades que se encuentren en ella pasan frío. (Habilidad a distancia)"
    }
    // context: sb_frostblast_skill.getTooltip.ret.push().text
    {
        en = "+20% Hit chance, Ignores obstacles, Can hit up to 7 targets"
        es = "+20% de probabilidad de acertar, ignora los obstáculos, puede alcanzar hasta 7 objetivos"
    }
    // context: sb_frostblast_skill.getTooltip.ret.push().text
    {
        en = "The targets become soaked and Chilled, taking damage based on the hit chance"
        es = "Los objetivos quedan empapados y enfriados, y reciben daño en función de la probabilidad de acertar"
    }
    // context: sb_frostblast_skill.applyEffectToTargets.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(target) + " is soaked.");
        mode = "pattern"
        en = "<name:str> is soaked."
        es = "<name> está empapado."
    }
    // FILE: scripts\skills\actives\sb_gale_skill.nut
    // context: sb_gale_skill.create.m.Name
    {
        en = "30. Gale Force"
        es = "30. Vendaval"
    }
    // context: sb_gale_skill.create.m.Description
    {
        en = "A strong wind knocks the target back by 1–3 tiles and deals armor-ignoring damage. On hit, staggers the target and removes shieldwall / spearwall / riposte. (Ranged Skill)"
        es = "Un fuerte viento empuja al objetivo de 1 a 3 casillas hacia atrás e inflige daño que ignora la armadura. Si acierta, hace tambalear al objetivo y le elimina Muro de escudos / Muro de lanzas / Contraataque. (Habilidad a distancia)"
    }
    // context: sb_gale_skill.getTooltip.ret.push().text
    {
        en = "+11% Additional hit chance. Ignores obstacles and only attacks selected target."
        es = "+11% de probabilidad adicional de acertar. Ignora los obstáculos y solo ataca al objetivo seleccionado."
    }
    // context: sb_gale_skill.getTooltip.ret.push().text
    {
        en = "Bullseye, Anticipation, Reach advantage, Taunt (perk) : +10 Damage"
        es = "Diana, Anticipación, Ventaja del alcance, Provocar (ventaja): +10 de daño"
    }
    // context: sb_gale_skill.onTargetHit.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(_targetEntity) + " was knocked back");
        mode = "pattern"
        en = "<name:str> was knocked back"
        es = "<name> ha salido despedido hacia atrás"
    }
    // FILE: scripts\skills\actives\sb_great_skill.nut
    // context: sb_great_skill.create.m.Name
    {
        en = "31. Great Awakening"
        es = "31. Gran despertar"
    }
    // context: sb_great_skill.create.m.Description
    {
        en = "Use all AP this turn to activate Great Awakening next turn. While active, deal ranged skill damage to nearby enemies and halve skill AP costs. Once the effect ends, you are confused for 1 turns."
        es = "Gasta todos los PA de este turno para activar Gran despertar en el siguiente. Mientras está activo, inflige daño de habilidad a distancia a los enemigos cercanos y reduce a la mitad el coste en PA de las habilidades. Cuando termina el efecto, quedas confundido durante 1 turno."
    }
    // context: sb_great_skill.create.m.Description
    {
        en = "Use all AP this turn to activate Great Awakening next turn. While active, deal ranged skill damage to nearby enemies and halve skill AP costs. Once the effect ends, you cannot take action for 1 turn."
        es = "Gasta todos los PA de este turno para activar Gran despertar en el siguiente. Mientras está activo, inflige daño de habilidad a distancia a los enemigos cercanos y reduce a la mitad el coste en PA de las habilidades. Cuando termina el efecto, no puedes actuar durante 1 turno."
    }
    // context: sb_great_skill.getTooltip.ret.push().text
    {
        en = "Lone Wolf (perk) : Each perk increases the usage limit and range of this skill by +1."
        es = "Lobo solitario (ventaja): cada ventaja aumenta en +1 el límite de usos y el alcance de esta habilidad."
    }
    // context: sb_great_skill.getTooltip.ret.push().text
    {
        // text = "Can be used [color=#8f1e1e]" + rr + "[/color] more times in this battle."
        mode = "pattern"
        en = "Can be used [color=#8f1e1e]<rr:int>[/color] more times in this battle."
        es = "Se puede usar [color=#8f1e1e]<rr>[/color] veces más en esta batalla."
    }
    // FILE: scripts\skills\actives\sb_headbutt_skill.nut
    // context: sb_headbutt_skill.create.m.Name
    {
        en = "32. Headbutt"
        es = "32. Cabezazo"
    }
    // context: sb_headbutt_skill.create.m.Description
    {
        en = "Deals damage to a single target. Always hit the head. (Melee Skill)"
        es = "Inflige daño a un solo objetivo. Siempre golpea la cabeza. (Habilidad cuerpo a cuerpo)"
    }
    // context: sb_headbutt_skill.getTooltip.ret.push().text
    {
        en = "Steel brow, Head hunter (perk) : +30 Damage"
        es = "Cabeza dura, Cazador de cabezas (ventaja): +30 de daño"
    }
    // FILE: scripts\skills\actives\sb_heal_skill.nut
    // context: sb_heal_skill.create.m.Name
    {
        en = "33. Magical Healing"
        es = "33. Curación mágica"
    }
    // context: sb_heal_skill.create.m.Description
    {
        en = "Restores a friendly target's health, armor, and helmet."
        es = "Recupera la salud, la armadura y el casco de un objetivo aliado."
    }
    // context: sb_heal_skill.getTooltip.ret.push().text
    {
        // text = "Restore [color=" + this.Const.UI.Color.PositiveValue + "]50 + (Caster\'s resolve x 0.5)[/color] health"
        mode = "pattern"
        en = "Restore [color=<color:str>]50 + (Caster's resolve x 0.5)[/color] health"
        es = "Recupera [color=<color>]50 + (Resolución del lanzador x 0,5)[/color] de salud"
    }
    // context: sb_heal_skill.getTooltip.ret.push().text
    {
        // text = "Restore [color=" + this.Const.UI.Color.PositiveValue + "]80 + (Caster\'s resolve x 0.5)[/color] armor and helmet"
        mode = "pattern"
        en = "Restore [color=<color:str>]80 + (Caster's resolve x 0.5)[/color] armor and helmet"
        es = "Recupera [color=<color>]80 + (Resolución del lanzador x 0,5)[/color] de armadura y casco"
    }
    // FILE: scripts\skills\actives\sb_hide_skill.nut
    // context: sb_hide_skill.create.m.Name
    {
        en = "34. Camouflage"
        es = "34. Camuflaje"
    }
    // context: sb_hide_skill.create.m.Description
    {
        en = "Creates a bush and hides at the current position. While hidden, deals 15% more damage and takes 15% less damage."
        es = "Crea un arbusto y se oculta en la posición actual. Mientras está oculto, inflige un 15% más de daño y recibe un 15% menos."
    }
    // FILE: scripts\skills\actives\sb_holyspear_skill.nut
    // context: sb_holyspear_skill.create.m.Name
    {
        en = "35. Holy Spear"
        es = "35. Lanza sagrada"
    }
    // context: sb_holyspear_skill.create.m.Description
    {
        en = "Throws a holy spear filled with divine magic power at the enemy. Damage is increased if there are many friendly characters with this skill near the caster. (Ranged Skill) (This skill can be learned by multiple mercenaries.)"
        es = "Arroja al enemigo una lanza sagrada cargada de poder mágico divino. El daño aumenta si hay muchos personajes aliados con esta habilidad cerca del lanzador. (Habilidad a distancia) (Esta habilidad la pueden aprender varios mercenarios.)"
    }
    // context: sb_holyspear_skill.getTooltip.ret.push().text
    {
        en = "+20% Additional hit chance, -10% Hit chance per distance tile, Ignores obstacles and only attacks selected target."
        es = "+20% de probabilidad adicional de acertar, -10% de probabilidad de acertar por casilla de distancia, ignora los obstáculos y solo ataca al objetivo seleccionado."
    }
    // context: sb_holyspear_skill.getTooltip.ret.push().text
    {
        en = "Damage increases by +50 for each ally who has this skill within 3 tiles around the caster. (max +200)"
        es = "El daño aumenta +50 por cada aliado con esta habilidad a 3 casillas o menos del lanzador. (máx. +200)"
    }
    // FILE: scripts\skills\actives\sb_judo_skill.nut
    // context: sb_judo_skill.create.m.Name
    {
        en = "36. Judo Throw"
        es = "36. Lanzamiento de judo"
    }
    // context: sb_judo_skill.create.m.Description
    {
        en = "Throws the target behind the caster, dealing damage. Always 68% chance to hit. On hit, staggers the target and removes shieldwall / spearwall / riposte. (Melee, Takedown Skill)"
        es = "Arroja al objetivo detrás del lanzador e inflige daño. Siempre tiene un 68% de probabilidad de acertar. Si acierta, hace tambalear al objetivo y le elimina Muro de escudos / Muro de lanzas / Contraataque. (Habilidad cuerpo a cuerpo, de derribo)"
    }
    // context: sb_judo_skill.create.m.Description
    {
        en = "Throws the target behind the caster, dealing damage. Always 65% chance to hit. On hit, staggers the target and removes shieldwall / spearwall / riposte. (Melee, Takedown Skill)"
        es = "Arroja al objetivo detrás del lanzador e inflige daño. Siempre tiene un 65% de probabilidad de acertar. Si acierta, hace tambalear al objetivo y le elimina Muro de escudos / Muro de lanzas / Contraataque. (Habilidad cuerpo a cuerpo, de derribo)"
    }
    // context: sb_judo_skill.getTooltip.ret.push().text
    {
        en = "Max damage increases with the number of Takedown skills"
        es = "El daño máximo aumenta con el número de habilidades de derribo"
    }
    // FILE: scripts\skills\actives\sb_kick_skill.nut
    // context: sb_kick_skill.create.m.Name
    {
        en = "37. Kick"
        es = "37. Patada"
    }
    // context: sb_kick_skill.create.m.Description
    {
        en = "Attacks the enemy with a kick. Duelist perks apply. Can hit the head. (Melee Skill)"
        es = "Ataca al enemigo con una patada. Se aplican las ventajas de Duelista. Puede golpear la cabeza. (Habilidad cuerpo a cuerpo)"
    }
    // context: sb_kick_skill.getTooltip.ret.push().text
    {
        en = "Relentless, Lone Wolf (perk) : +20 Max Damage"
        es = "Implacable, Lobo solitario (ventaja): +20 de daño máximo"
    }
    // context: sb_kick_skill.getTooltip.ret.push().text
    {
        // text = "Cooldown: 1 turn \nCooldown left: [color=#8f1e1e]" + this.Math.max(0, (this.m.Cooldown - this.m.Skillcool)) + "[/color] turn"
        mode = "pattern"
        en = "Cooldown: 1 turn \nCooldown left: [color=#8f1e1e]<left:int>[/color] turn"
        es = "Enfriamiento: 1 turno \nEnfriamiento restante: [color=#8f1e1e]<left>[/color] turnos"
    }
    // FILE: scripts\skills\actives\sb_linebreaker_skill.nut
    // context: sb_linebreaker_skill.create.m.Name
    {
        en = "38. Line Breaker"
        es = "38. Rompelíneas"
    }
    // context: sb_linebreaker_skill.create.m.Description
    {
        en = "Knock the target 1 tile back, dealing damage. The caster moves to the location where the target was originally. On hit, staggers the target and removes shieldwall / spearwall / riposte. (Melee, Takedown Skill)"
        es = "Empuja al objetivo 1 casilla hacia atrás e inflige daño. El lanzador se desplaza a la posición que ocupaba el objetivo. Si acierta, hace tambalear al objetivo y le elimina Muro de escudos / Muro de lanzas / Contraataque. (Habilidad cuerpo a cuerpo, de derribo)"
    }
    // context: sb_linebreaker_skill.onUse.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(_user) + " \'s skill didn\'t hit " + this.Const.UI.getColorizedEntityName(target));
        mode = "pattern"
        en = "<user:str> 's skill didn't hit <target:str>"
        es = "La habilidad de <user> no ha acertado a <target>"
    }
    // FILE: scripts\skills\actives\sb_lute_skill.nut
    // context: sb_lute_skill.create.m.Name
    {
        en = "39. Magical Song"
        es = "39. Canción mágica"
    }
    // context: sb_lute_skill.create.m.Description
    {
        en = "Sings a magical song to relieve the fatigue of allies within 3 tiles."
        es = "Entona una canción mágica para aliviar la fatiga de los aliados a 3 casillas o menos."
    }
    // context: sb_lute_skill.create.m.Description
    {
        en = "Sing a magical lute song to relieve the fatigue of allies. \n[color=#8f1e1e]Requirements:[/color] Lute"
        es = "Entona una canción mágica con el laúd para aliviar la fatiga de los aliados. \n[color=#8f1e1e]Requisitos:[/color] Laúd"
    }
    // context: sb_lute_skill.getTooltip.ret.push().text
    {
        en = "Restores 5 Fatigue.\n# With a Lute: +7\n# As a Minstrel: +3"
        es = "Recupera 5 de Fatiga.\n# Con un laúd: +7\n# Si es juglar: +3"
    }
    // context: sb_lute_skill.create.m.Name
    {
        en = "39. Magical Lute Song"
        es = "39. Canción mágica del laúd"
    }
    // context: sb_lute_skill.getTooltip.ret.push().text
    {
        en = "Nearby allies within 3 tiles: -10 fatigue. (50% increased effectiveness if the caster is a 'Minstrel')"
        es = "Aliados a 3 casillas o menos: -10 de fatiga. (Un 50% más de eficacia si el lanzador es «Juglar»)"
    }
    // FILE: scripts\skills\actives\sb_manaforce_skill.nut
    // context: sb_manaforce_skill.create.m.Name
    {
        en = "40. Thunderstorm"
        es = "40. Tormenta eléctrica"
    }
    // context: sb_manaforce_skill.create.m.Description
    {
        en = "Inflicts ranged damage to enemies within 2 tiles around you. (Ranged Skill)"
        es = "Inflige daño a distancia a los enemigos a 2 casillas o menos de ti. (Habilidad a distancia)"
    }
    // context: sb_manaforce_skill.getTooltip.ret.push().text
    {
        en = "+20% Hit chance, Ignores obstacles"
        es = "+20% de probabilidad de acertar, ignora los obstáculos"
    }
    // context: sb_manaforce_skill.getTooltip.ret.push().text
    {
        en = "Targets with soaked or similar debuffs take 50% more damage."
        es = "Los objetivos empapados o con penalizaciones similares reciben un 50% más de daño."
    }
    // FILE: scripts\skills\actives\sb_march_skill.nut
    // context: sb_march_skill.create.m.Name
    {
        en = "41. Forced March"
        es = "41. Marcha forzada"
    }
    // context: sb_march_skill.create.m.Description
    {
        en = "When not in melee combat, move 1 tile without using AP."
        es = "Cuando no está en combate cuerpo a cuerpo, se mueve 1 casilla sin gastar PA."
    }
    // FILE: scripts\skills\actives\sb_mark_skill.nut
    // context: sb_mark_skill.create.m.Name
    {
        en = "42. Mark"
        es = "42. Marcar"
    }
    // context: sb_mark_skill.create.m.Description
    {
        en = "Inflicts Expose Weakness on the target. Reduces Melee and Ranged Defense by 20 for 3 turns."
        es = "Inflige Debilidad expuesta al objetivo. Reduce la Defensa cuerpo a cuerpo y a distancia en 20 durante 3 turnos."
    }
    // context: sb_mark_skill.getTooltip.ret.push().text
    {
        en = "+10 Defense reduction per specific perk: #Resilient, #Steel brow, #Backstabber, #Anticipation, #Relentless, #Taunt, #Reach advantage, #Overwhelm, #Lone Wolf, #Head hunter"
        es = "+10 de reducción de defensa por cada una de estas ventajas: #Resiliente, #Cabeza dura, #Oportunista, #Anticipación, #Implacable, #Provocar, #Ventaja del alcance, #Abrumar, #Lobo solitario, #Cazador de cabezas"
    }
    // FILE: scripts\skills\actives\sb_miracle_skill.nut
    // context: sb_miracle_skill.create.m.Name
    {
        en = "43. Miracle"
        es = "43. Milagro"
    }
    // context: sb_miracle_skill.create.m.Description
    {
        en = "Restores 30 health and reduces fatigue for all allies except yourself within 2 tiles."
        es = "Restaura 30 de salud y reduce la fatiga de todos los aliados a 2 casillas o menos, excepto tú."
    }
    // context: sb_miracle_skill.getTooltip.ret.push().text
    {
        // text = "When your reputation is Dreaded(0-9) or Saintly(90-100): Both the actual AoE and effects of this skill are doubled. (Current reputation score: " + this.World.Assets.getMoralReputation() + ")"
        mode = "pattern"
        en = "When your reputation is Dreaded(0-9) or Saintly(90-100): Both the actual AoE and effects of this skill are doubled. (Current reputation score: <score:val>)"
        es = "Si tu reputación es «Temido» (0-9) o «Santo» (90-100): se duplican tanto el área real como los efectos de esta habilidad. (Puntuación de reputación actual: <score>)"
    }
    // context: sb_miracle_skill.create.m.Description
    {
        en = "Heal and lower fatigue nearby allies. No effect on self"
        es = "Cura y reduce la fatiga de los aliados cercanos. No afecta a uno mismo"
    }
    // context: sb_miracle_skill.getTooltip.ret.push().text
    {
        en = "This skill affects allies within 2 tiles."
        es = "Esta habilidad afecta a los aliados a 2 casillas o menos."
    }
    // context: sb_miracle_skill.getTooltip.ret.push().text
    {
        // text = "Restore [color=" + this.Const.UI.Color.PositiveValue + "]20[/color] health and reduce fatigue"
        mode = "pattern"
        en = "Restore [color=<color:str>]20[/color] health and reduce fatigue"
        es = "Recupera [color=<color>]20[/color] de salud y reduce la fatiga"
    }
    // context: sb_miracle_skill.getTooltip.ret.push().text
    {
        en = "Usable 1x per battle"
        es = "Se puede usar 1 vez por batalla"
    }
    // FILE: scripts\skills\actives\sb_moneysteal_skill.nut
    // context: sb_moneysteal_skill.create.m.Name
    {
        en = "44. Stealing"
        es = "44. Robo"
    }
    // context: sb_moneysteal_skill.create.m.Description
    {
        en = "Steals random crowns and dazes the target."
        es = "Roba una cantidad aleatoria de coronas y atonta al objetivo."
    }
    // context: sb_moneysteal_skill.onUse.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(_user) + " stole " + rr + " crowns");
        mode = "pattern"
        en = "<user:str> stole <rr:int> crowns"
        es = "<user> ha robado <rr> coronas"
    }
    // context: sb_moneysteal_skill.onUse.Tactical.EventLog.log()
    // en = "<this.Const.UI.getColorizedEntityName(target)> is dazed"  // mismo patrón que otro par: <name:str> is dazed
    // FILE: scripts\skills\actives\sb_multishot_skill.nut
    // context: sb_multishot_skill.create.m.Name
    {
        en = "45. Multi Shot"
        es = "45. Disparo múltiple"
    }
    // context: sb_multishot_skill.create.m.Description
    {
        en = "Shoots arrows at up to 3 targets. (Ranged Skill)\n[color=#8f1e1e]Requirements:[/color] Bow or Crossbow"
        es = "Dispara flechas a un máximo de 3 objetivos. (Habilidad a distancia)\n[color=#8f1e1e]Requisitos:[/color] Arco o ballesta"
    }
    // en = "Shot"
    // en base_es
    // context: sb_multishot_skill.getTooltip.ret.push().text
    {
        en = "Has +5% chance to hit, and -3% per tile of distance"
        es = "Tiene un +5% de probabilidad de acertar, y -3% por casilla de distancia"
    }
    // context: sb_multishot_skill.getTooltip.ret.push().text
    {
        en = "+10% Damage. -4 AP cost when using a bow"
        es = "+10% de daño. -4 de coste en PA al usar un arco"
    }
    // FILE: scripts\skills\actives\sb_penshot_skill.nut
    // context: sb_penshot_skill.create.m.Name
    {
        en = "46. Penetrating Shot"
        es = "46. Disparo penetrante"
    }
    // context: sb_penshot_skill.create.m.Description
    {
        en = "Penetrates the target with a powerful shot. Attacks up to 2 additional targets in a line behind the target. (Ranged Skill)\n[color=#8f1e1e]Requirements:[/color] Bow or Crossbow"
        es = "Atraviesa al objetivo con un disparo poderoso. Ataca hasta a 2 objetivos adicionales en línea detrás del objetivo. (Habilidad a distancia)\n[color=#8f1e1e]Requisitos:[/color] Arco o ballesta"
    }
    // context: sb_penshot_skill.getTooltip.ret.push().text
    {
        en = "+10% Damage. 5 Bleeding damage (2 turns). -4 AP cost when using a bow"
        es = "+10% de daño. 5 de daño por sangrado (2 turnos). -4 de coste en PA al usar un arco"
    }
    // FILE: scripts\skills\actives\sb_pincer_skill.nut
    // context: sb_pincer_skill.create.m.Name
    {
        en = "47. Surrounding Strike"
        es = "47. Golpe envolvente"
    }
    // context: sb_pincer_skill.create.m.Description
    {
        en = "Deals a powerful attack when at least 3 your allies are within 1 tile of the target.  (Melee Skill)\n[color=#8f1e1e]Requirements:[/color] Melee Weapon"
        es = "Ejecuta un ataque poderoso cuando al menos 3 de tus aliados están a 1 casilla del objetivo. (Habilidad cuerpo a cuerpo)\n[color=#8f1e1e]Requisitos:[/color] Arma cuerpo a cuerpo"
    }
    // en = "Has <v:val_tag> chance to hit"
    // en base_es
    // FILE: scripts\skills\actives\sb_pull2_skill.nut
    // context: sb_pull2_skill.create.m.Name
    {
        en = "49. Abyssal Grab"
        es = "49. Agarre abisal"
    }
    // context: sb_pull2_skill.create.m.Description
    {
        en = "Pulls a distant enemy target towards you and binds it with tentacles."
        es = "Atrae hacia ti a un enemigo lejano y lo inmoviliza con tentáculos."
    }
    // context: sb_pull2_skill.getTooltip.ret.push().text
    {
        en = "On Target: Unable to move. Removes shieldwall / spearwall / riposte. -50% Defense and Hit Chance. Takes 10 ~ 15 damage per turn. (This damage permanently cripples enemies instead of killing them)"
        es = "Sobre el objetivo: no puede moverse. Elimina Muro de escudos / Muro de lanzas / Contraataque. -50% de Defensa y de probabilidad de acertar. Recibe de 10 a 15 de daño por turno. (Este daño deja lisiados permanentemente a los enemigos en lugar de matarlos)"
    }
    // context: sb_pull2_skill.getTooltip.ret.push().text
    {
        en = "Effect on target: Unable to move. Removes shieldwall / spearwall / riposte. -50% Melee and Ranged Defense. -70% Hit chance against enemies. Takes 10 ~ 15 damage per turn. (This damage permanently cripples enemies instead of killing them)"
        es = "Efecto sobre el objetivo: no puede moverse. Elimina Muro de escudos / Muro de lanzas / Contraataque. -50% de Defensa cuerpo a cuerpo y a distancia. -70% de probabilidad de acertar contra enemigos. Recibe de 10 a 15 de daño por turno. (Este daño deja lisiados permanentemente a los enemigos en lugar de matarlos)"
    }
    // FILE: scripts\skills\actives\sb_pull_skill.nut
    // context: sb_pull_skill.create.m.Name
    {
        en = "48. Telekinetic Explosion"
        es = "48. Explosión telecinética"
    }
    // context: sb_pull_skill.create.m.Description
    {
        en = "Inflicts 33 fatigue to targets in the target area and pushes them out of the center. Staggers the targets and removes shieldwall / spearwall / riposte."
        es = "Inflige 33 de fatiga a los objetivos de la zona elegida y los empuja fuera del centro. Hace tambalear a los objetivos y les elimina Muro de escudos / Muro de lanzas / Contraataque."
    }
    // FILE: scripts\skills\actives\sb_puri_skill.nut
    // context: sb_puri_skill.create.m.Name
    {
        en = "50. Purifying Flame"
        es = "50. Llama purificadora"
    }
    // context: sb_puri_skill.create.m.Description
    {
        en = "Cast a spell that exterminate undead in a wide area in front. Only affects enemy undead targets."
        es = "Lanza un hechizo que extermina a los no muertos en una zona amplia al frente. Solo afecta a los objetivos no muertos enemigos."
    }
    // context: sb_puri_skill.getTooltip.ret.push().text
    {
        en = "-9 Permanently reduce melee and ranged defense (100% chance)"
        es = "-9 de Defensa cuerpo a cuerpo y a distancia de forma permanente (100% de probabilidad)"
    }
    // context: sb_puri_skill.getTooltip.ret.push().text
    {
        en = "20~60 Armor ignoring damage (65% chance)"
        es = "20~60 de daño que ignora la armadura (65% de probabilidad)"
    }
    // FILE: scripts\skills\actives\sb_rain_skill.nut
    // context: sb_rain_skill.create.m.Name
    {
        en = "51. Extreme Weather"
        es = "51. Clima extremo"
    }
    // context: sb_rain_skill.create.m.Description
    {
        en = "Reduces the melee skills, ranged skills, melee defense, and ranged defense of all enemies on the battlefield by 5. Lasts for 5 turns.\n[color=#8f1e1e]Requirements:[/color] 199 Crowns"
        es = "Reduce en 5 la Habilidad cuerpo a cuerpo, la Habilidad a distancia, la Defensa cuerpo a cuerpo y la Defensa a distancia de todos los enemigos del campo de batalla. Dura 5 turnos.\n[color=#8f1e1e]Requisitos:[/color] 199 coronas"
    }
    // context: sb_rain_skill.create.m.Description
    {
        en = "Causes abnormal weather, reduces the melee skills, ranged skills, melee defense, and ranged defense of all enemies on the battlefield by -5. \n[color=#8f1e1e]Requirements:[/color] 199 Crowns"
        es = "Provoca un clima anómalo que reduce en 5 la Habilidad cuerpo a cuerpo, la Habilidad a distancia, la Defensa cuerpo a cuerpo y la Defensa a distancia de todos los enemigos del campo de batalla. \n[color=#8f1e1e]Requisitos:[/color] 199 coronas"
    }
    // FILE: scripts\skills\actives\sb_revel_skill.nut
    // context: sb_revel_skill.create.m.Name
    {
        en = "52. Courage Boost"
        es = "52. Inyección de valor"
    }
    // context: sb_revel_skill.create.m.Description
    {
        en = "Increases the target's morale to the maximum and decreases fatigue by 30. Can be used on allies."
        es = "Eleva la moral del objetivo al máximo y reduce su fatiga en 30. Se puede usar en aliados."
    }
    // context: sb_revel_skill.getTooltip.ret.push().text
    {
        en = "Taunt, Fortified Mind, Rally The Troops (perk) : Each perk increases the usage limit and range of this skill by +1."
        es = "Provocar, Mentalidad fuerte, Reunir a las tropas (ventaja): cada ventaja aumenta en +1 el límite de usos y el alcance de esta habilidad."
    }
    // FILE: scripts\skills\actives\sb_rock_skill.nut
    // context: sb_rock_skill.create.m.Name
    {
        en = "53. Boulder Throw"
        es = "53. Lanzar peñasco"
    }
    // context: sb_rock_skill.create.m.Description
    {
        en = "Throws a huge boulder at an enemy, dealing damage. Ranged damage type. Duelist perks apply. Can hit the head. (Ranged Skill)"
        es = "Arroja un peñasco enorme a un enemigo e inflige daño. Es daño de tipo a distancia. Se aplican las ventajas de Duelista. Puede golpear la cabeza. (Habilidad a distancia)"
    }
    // context: sb_rock_skill.getTooltip.ret.push().text
    {
        en = "Hit chance is determined by the higher of the melee and ranged skills. -4% per tile of distance"
        es = "La probabilidad de acertar se calcula con la mayor de las dos habilidades, cuerpo a cuerpo o a distancia. -4% por casilla de distancia"
    }
    // context: sb_rock_skill.getTooltip.ret.push().text
    {
        en = "Targets with a shield will always be hit. (10~50 damage to shields)"
        es = "Los objetivos con escudo siempre reciben el impacto. (10~50 de daño a los escudos)"
    }
    // en = "<user:str_tag> has destroyed <entity:str_tag>'s shield"
    // en base_es
    // en = "<actor:str_tag>'s shield is hit for [b]<dmg:int>[/b] damage"
    // en base_es
    // FILE: scripts\skills\actives\sb_sand_skill.nut
    // context: sb_sand_skill.create.m.Name
    {
        en = "54. Throw Dirt"
        es = "54. Lanzar tierra"
    }
    // context: sb_sand_skill.create.m.Description
    {
        en = "Throws dirt at the target, reducing attack power and initiative."
        es = "Lanza tierra al objetivo y reduce su poder de ataque y su iniciativa."
    }
    // context: sb_sand_skill.getTooltip.ret.push().text
    {
        en = "On Hit (75% chance): Target gains Distracted effect (-35% Damage, -35% Initiative, 1 Turn)"
        es = "Si acierta (75% de probabilidad): el objetivo queda Distraído (-35% de daño, -35% de Iniciativa, 1 turno)"
    }
    // context: sb_sand_skill.getTooltip.ret.push().text
    {
        en = "On Hit (71% chance): Target gains Distracted effect (-35% Damage, -35% Initiative, 1 Turn)"
        es = "Si acierta (71% de probabilidad): el objetivo queda Distraído (-35% de daño, -35% de Iniciativa, 1 turno)"
    }
    // context: sb_sand_skill.getTooltip.ret.push().text
    {
        en = "Backstabber (perk) : This skill always succeeds. +1 Max Range."
        es = "Oportunista (ventaja): esta habilidad siempre tiene éxito. +1 de alcance máximo."
    }
    // en = "<user:str_tag> throws dirt in <entity:str_tag>'s face to distract them"
    // en base_es
    // FILE: scripts\skills\actives\sb_scream_skill.nut
    // context: sb_scream_skill.create.m.Name
    {
        en = "55. Banshee Scream"
        es = "55. Grito de banshee"
    }
    // context: sb_scream_skill.create.m.Description
    {
        en = "Inflicts Expose Weakness on targets in a wide area in front. Reduces Melee and Ranged Defense by 10 for 2 turns."
        es = "Inflige Debilidad expuesta a los objetivos de una zona amplia al frente. Reduce la Defensa cuerpo a cuerpo y a distancia en 10 durante 2 turnos."
    }
    // context: sb_scream_skill.getTooltip.ret.push().text
    {
        en = "If the target's Melee or Ranged Defense is below 0 : 111 Piercing Damage, Horrified debuff"
        es = "Si la Defensa cuerpo a cuerpo o a distancia del objetivo es inferior a 0: 111 de daño perforante, penalización de Horrorizado"
    }
    // FILE: scripts\skills\actives\sb_sguard_skill.nut
    // context: sb_sguard_skill.create.m.Name
    {
        en = "56. Shield Guard"
        es = "56. Guardia de escudo"
    }
    // context: sb_sguard_skill.create.m.Description
    {
        en = "Reduces damage received by the target by 99% this turn. The caster loses 20% of current shield durability. This skill can also be used on oneself.\n[color=#8f1e1e]Requirements:[/color] Shield"
        es = "Reduce en un 99% el daño que recibe el objetivo este turno. El lanzador pierde el 20% de la durabilidad actual de su escudo. Esta habilidad también se puede usar en uno mismo.\n[color=#8f1e1e]Requisitos:[/color] Escudo"
    }
    // context: sb_sguard_skill.create.m.Description
    {
        en = "Reduces damage received by the target by 99% this turn. The caster loses 25% of current shield durability. This skill can also be used on oneself.\n[color=#8f1e1e]Requirements:[/color] Shield"
        es = "Reduce en un 99% el daño que recibe el objetivo este turno. El lanzador pierde el 25% de la durabilidad actual de su escudo. Esta habilidad también se puede usar en uno mismo.\n[color=#8f1e1e]Requisitos:[/color] Escudo"
    }
    // context: sb_sguard_skill.getTooltip.ret.push().text
    {
        en = "Cannot be used if the shield's durability is 5 or less"
        es = "No se puede usar si la durabilidad del escudo es de 5 o menos"
    }
    // FILE: scripts\skills\actives\sb_shadowwalk_skill.nut
    // context: sb_shadowwalk_skill.create.m.Name
    {
        en = "57. Shadow Walk"
        es = "57. Paso sombrío"
    }
    // context: sb_shadowwalk_skill.create.m.Description
    {
        en = "Ignore zone of control and teleports to the target tile."
        es = "Ignora las zonas de control y se teletransporta a la casilla elegida."
    }
    // context: sb_shadowwalk_skill.getTooltip.ret.push().text
    {
        // text = "Reach Advantage (perk) : Increases the range of this skill by +2. (Current range " + this.getMaxRange() + " tiles)"
        mode = "pattern"
        en = "Reach Advantage (perk) : Increases the range of this skill by +2. (Current range <range:int> tiles)"
        es = "Ventaja del alcance (ventaja): aumenta en +2 el alcance de esta habilidad. (Alcance actual: <range> casillas)"
    }
    // context: sb_shadowwalk_skill.getTooltip.ret.push().text
    {
        // text = "Cooldown: 6 turn \nCooldown left: [color=#8f1e1e]" + this.Math.max(0, (this.m.Cooldown - this.m.Skillcool)) + "[/color] turn"
        mode = "pattern"
        en = "Cooldown: 6 turn \nCooldown left: [color=#8f1e1e]<left:int>[/color] turn"
        es = "Enfriamiento: 6 turnos \nEnfriamiento restante: [color=#8f1e1e]<left>[/color] turnos"
    }
    // FILE: scripts\skills\actives\sb_shieldbash_skill.nut
    // context: sb_shieldbash_skill.create.m.Name
    {
        en = "58. Shield Bash"
        es = "58. Golpe de escudo"
    }
    // context: sb_shieldbash_skill.create.m.Description
    {
        en = "Attack the target with a shield. Attack hit chance is always fixed at 68%\n[color=#8f1e1e]Requirements:[/color] Shield"
        es = "Ataca al objetivo con el escudo. La probabilidad de acertar con el ataque es siempre del 68%.\n[color=#8f1e1e]Requisitos:[/color] Escudo"
    }
    // context: sb_shieldbash_skill.create.m.Description
    {
        en = "Attack the target with a shield. \n[color=#8f1e1e]Requirements:[/color] Shield"
        es = "Ataca al objetivo con el escudo. \n[color=#8f1e1e]Requisitos:[/color] Escudo"
    }
    // context: sb_shieldbash_skill.getTooltip.ret.push().text
    {
        // text = "Damage: [color=" + this.Const.UI.Color.PositiveValue + "]50% Max HP + 30[/color]"
        mode = "pattern"
        en = "Damage: [color=<color:str>]50% Max HP + 30[/color]"
        es = "Daño: [color=<color>]50% de PV máx. + 30[/color]"
    }
    // context: sb_shieldbash_skill.getTooltip.ret.push().text
    {
        en = "Removes Shieldwall, Spearwall and Riposte (100% chance to trigger)"
        es = "Elimina Muro de escudos, Muro de lanzas y Contraataque (100% de probabilidad de activarse)"
    }
    // context: sb_shieldbash_skill.getTooltip.ret.push().text
    {
        en = "Attack hit chance is always fixed at 65%"
        es = "La probabilidad de acertar con el ataque es siempre del 65%"
    }
    // FILE: scripts\skills\actives\sb_shockwave_skill.nut
    // context: sb_shockwave_skill.create.m.Name
    {
        en = "59. Shockwave"
        es = "59. Onda expansiva"
    }
    // context: sb_shockwave_skill.create.m.Description
    {
        en = "Create a shockwave with weapon to attack targets in a straight line. Can hit up to 5 targets in a straight line. (Melee Skill)\n[color=#8f1e1e]Requirements:[/color] Melee Weapon"
        es = "Crea una onda expansiva con el arma para atacar a los objetivos en línea recta. Puede alcanzar hasta 5 objetivos en línea recta. (Habilidad cuerpo a cuerpo)\n[color=#8f1e1e]Requisitos:[/color] Arma cuerpo a cuerpo"
    }
    // context: sb_shockwave_skill.getTooltip.ret.push().text
    {
        // text = "Two-Handed Melee Weapon: [color=" + this.Const.UI.Color.PositiveValue + "]110%[/color] Damage, \nOne-Handed Melee Weapon: [color=" + this.Const.UI.Color.PositiveValue + "]120%[/color] Damage"
        mode = "pattern"
        en = "Two-Handed Melee Weapon: [color=<c1:str>]110%[/color] Damage, \nOne-Handed Melee Weapon: [color=<c2:str>]120%[/color] Damage"
        es = "Arma cuerpo a cuerpo a dos manos: [color=<c1>]110%[/color] de daño, \nArma cuerpo a cuerpo a una mano: [color=<c2>]120%[/color] de daño"
    }
    // FILE: scripts\skills\actives\sb_slander_skill.nut
    // context: sb_slander_skill.create.m.Name
    {
        en = "60. Cursed Words"
        es = "60. Palabras malditas"
    }
    // context: sb_slander_skill.create.m.Description
    {
        en = "Reduces morale and dazes the target."
        es = "Reduce la moral y atonta al objetivo."
    }
    // FILE: scripts\skills\actives\sb_snake_skill.nut
    // context: sb_snake_skill.create.m.Name
    {
        en = "61. Serpent Bind"
        es = "61. Atadura de serpiente"
    }
    // context: sb_snake_skill.create.m.Description
    {
        en = "Binds the caster and target to two giant serpents. If either the caster or the target becomes unbound, so will the other."
        es = "Ata al lanzador y al objetivo a dos serpientes gigantes. Si uno de los dos se libera, el otro también."
    }
    // FILE: scripts\skills\actives\sb_snow_skill.nut
    // context: sb_snow_skill.create.m.Name
    {
        en = "62. Double Edge"
        es = "62. Doble filo"
    }
    // context: sb_snow_skill.create.m.Description
    {
        en = "Attack the target (25% chance), or attack self (25% chance), or both (50% chance). 100% chance to hit. \n[color=#8f1e1e]Requirements:[/color] Melee Weapon"
        es = "Ataca al objetivo (25% de probabilidad), a ti mismo (25% de probabilidad) o a ambos (50% de probabilidad). 100% de probabilidad de acertar. \n[color=#8f1e1e]Requisitos:[/color] Arma cuerpo a cuerpo"
    }
    // context: sb_snow_skill.getTooltip.ret.push().text
    {
        en = "Resilient (perk) : This skill reduces damage by -70% when hitting self."
        es = "Resiliente (ventaja): esta habilidad reduce el daño un 70% al golpearte a ti mismo."
    }
    // context: sb_snow_skill.getTooltip.ret.push().text
    {
        // text = "Two-Handed Melee Weapon: [color=" + this.Const.UI.Color.PositiveValue + "]90%[/color] Damage,\nOne-Handed Melee Weapon: [color=" + this.Const.UI.Color.PositiveValue + "]140%[/color] Damage"
        mode = "pattern"
        en = "Two-Handed Melee Weapon: [color=<c1:str>]90%[/color] Damage,\nOne-Handed Melee Weapon: [color=<c2:str>]140%[/color] Damage"
        es = "Arma cuerpo a cuerpo a dos manos: [color=<c1>]90%[/color] de daño,\nArma cuerpo a cuerpo a una mano: [color=<c2>]140%[/color] de daño"
    }
    // FILE: scripts\skills\actives\sb_stormfury_skill.nut
    // context: sb_stormfury_skill.create.m.Name
    {
        en = "63. Storm Fury"
        es = "63. Furia de tormenta"
    }
    // context: sb_stormfury_skill.create.m.Description
    {
        en = "Only attacks enemies within 1 tile. This skill always deals max damage. (Melee Skill)\n[color=#8f1e1e]Requirements:[/color] Melee Weapon"
        es = "Solo ataca a enemigos a 1 casilla de distancia. Esta habilidad siempre inflige el daño máximo. (Habilidad cuerpo a cuerpo)\n[color=#8f1e1e]Requisitos:[/color] Arma cuerpo a cuerpo"
    }
    // context: sb_stormfury_skill.getTooltip.ret.push().text
    {
        // text = "Two-Handed Melee Weapon: [color=" + this.Const.UI.Color.PositiveValue + "]110%[/color] Damage, \nOne-Handed Melee Weapon: [color=" + this.Const.UI.Color.PositiveValue + "]100%[/color] Damage"
        mode = "pattern"
        en = "Two-Handed Melee Weapon: [color=<c1:str>]110%[/color] Damage, \nOne-Handed Melee Weapon: [color=<c2:str>]100%[/color] Damage"
        es = "Arma cuerpo a cuerpo a dos manos: [color=<c1>]110%[/color] de daño, \nArma cuerpo a cuerpo a una mano: [color=<c2>]100%[/color] de daño"
    }
    // FILE: scripts\skills\actives\sb_strike_skill.nut
    // context: sb_strike_skill.create.m.Name
    {
        en = "64. Fury Strike"
        es = "64. Golpe de furia"
    }
    // context: sb_strike_skill.create.m.Description
    {
        en = "Uses 100 fury points to strike the target 3 times. (Melee Skill)\n[color=#8f1e1e]Requirements:[/color] Unarmed / Cestus"
        es = "Gasta 100 puntos de furia para golpear al objetivo 3 veces. (Habilidad cuerpo a cuerpo)\n[color=#8f1e1e]Requisitos:[/color] Sin armas / Cesto"
    }
    // context: sb_strike_skill.getTooltip.ret.push().text
    {
        en = "[color=#135213]Passive:[/color] : Increased damage for Unarmed and Cestus. Extra damage if the Off-Hand, Head, and Body slots are empty."
        es = "[color=#135213]Pasiva:[/color] : más daño sin armas y con cesto. Daño adicional si las ranuras de mano secundaria, cabeza y cuerpo están vacías."
    }
    // context: sb_strike_skill.getTooltip.ret.push().text
    {
        // text = "You gain fury points with Unarmed or Cestus attacks. (Currently [color=#8f1e1e]" + this.m.Skilltime + "[/color] points)"
        mode = "pattern"
        en = "You gain fury points with Unarmed or Cestus attacks. (Currently [color=#8f1e1e]<pts:int>[/color] points)"
        es = "Ganas puntos de furia con los ataques sin armas o con cesto. (Actualmente: [color=#8f1e1e]<pts>[/color] puntos)"
    }
    // FILE: scripts\skills\actives\sb_sumfiend_skill.nut
    // context: sb_sumfiend_skill.create.m.Name
    {
        en = "65. Summon Fiend"
        es = "65. Invocar engendro"
    }
    // context: sb_sumfiend_skill.create.m.Description
    {
        en = "Summons a powerful monster for a limited time."
        es = "Invoca un monstruo poderoso durante un tiempo limitado."
    }
    // context: sb_sumfiend_skill.getTooltip.ret.text
    {
        // text = "Cooldown : 8 turn (The summoned creature lasts for 8 turns) \nCooldown left: [color=#8f1e1e]" + this.Math.max(0, (this.m.Cooldown - this.m.Skillcool)) + "[/color] turn"
        mode = "pattern"
        en = "Cooldown : 8 turn (The summoned creature lasts for 8 turns) \nCooldown left: [color=#8f1e1e]<cd:int>[/color] turn"
        es = "Enfriamiento: 8 turnos (la criatura invocada dura 8 turnos) \nEnfriamiento restante: [color=#8f1e1e]<cd>[/color] turnos"
    }
    // context: sb_sumfiend_skill.getTooltip.ret.text
    {
        en = "When caster level is 10 or higher: +10 Damage, +10 Melee skill, +200 Health"
        es = "Si el lanzador es de nivel 10 o superior: +10 de daño, +10 de Habilidad cuerpo a cuerpo, +200 de salud"
    }
    // context: sb_sumfiend_skill.onUse.entity.setName()
    {
        // entity.setName("Frenzied " + entity.getName());
        mode = "pattern"
        en = "Frenzied <name:str>"
        es = "<name> frenético"
    }
    // context: sb_sumfiend_skill.onUse.entity.setName()
    {
        en = "Abyssal Fiend"
        es = "Engendro abisal"
    }
    // FILE: scripts\skills\actives\sb_sumskel_skill.nut
    // context: sb_sumskel_skill.create.m.Name
    {
        en = "66. Raise Dead"
        es = "66. Alzar a los muertos"
    }
    // context: sb_sumskel_skill.create.m.Description
    {
        en = "Resurrects a corpse as a skeleton minion. \n[color=#8f1e1e]Requirements:[/color] There must be a corpse at the target location."
        es = "Resucita un cadáver como esbirro esquelético. \n[color=#8f1e1e]Requisitos:[/color] Debe haber un cadáver en la casilla objetivo."
    }
    // FILE: scripts\skills\actives\sb_sumwolf_skill.nut
    // context: sb_sumwolf_skill.create.m.Name
    {
        en = "67. Summon Spirit Wolf"
        es = "67. Invocar lobo espiritual"
    }
    // context: sb_sumwolf_skill.create.m.Description
    {
        en = "Summon Spirit Wolf and send him charging into the enemy."
        es = "Invoca un lobo espiritual y lánzalo a la carga contra el enemigo."
    }
    // context: sb_sumwolf_skill.getTooltip.ret.text
    {
        en = "When caster level is 10 or higher: +100% Damage, +10 Melee skill, +100 HP"
        es = "Si el lanzador es de nivel 10 o superior: +100% de daño, +10 de Habilidad cuerpo a cuerpo, +100 PV"
    }
    // context: sb_sumwolf_skill.onUse.entity.setName()
    {
        en = "Ancient Spirit Wolf"
        es = "Lobo espiritual ancestral"
    }
    // context: sb_sumwolf_skill.onUse.entity.setName()
    {
        en = "Spirit Wolf"
        es = "Lobo espiritual"
    }
    // FILE: scripts\skills\actives\sb_swap_skill.nut
    // context: sb_swap_skill.create.m.Name
    {
        en = "68. Forced Swap"
        es = "68. Intercambio forzado"
    }
    // context: sb_swap_skill.create.m.Description
    {
        en = "Switch positions with the target. Inflicts 15 fatigue if the target is an enemy. To use this skill, both you and the target must be free to move."
        es = "Intercambia la posición con el objetivo. Inflige 15 de fatiga si el objetivo es un enemigo. Para usar esta habilidad, tanto tú como el objetivo deben poder moverse libremente."
    }
    // context: sb_swap_skill.create.m.Description
    {
        en = "Switch positions with the enemy. Inflicts 15 fatigue. Attract the enemy's attention when using this skill. To use this skill, both you and the target must be free to move."
        es = "Intercambia la posición con el enemigo. Inflige 15 de fatiga. Al usar esta habilidad atraes la atención del enemigo. Para usarla, tanto tú como el objetivo deben poder moverse libremente."
    }
    // context: sb_swap_skill.getTooltip.ret.push().text
    {
        // text = "Reach Advantage (perk) : Increases the range of this skill by +1. (Current range " + this.getMaxRange() + " tiles)"
        mode = "pattern"
        en = "Reach Advantage (perk) : Increases the range of this skill by +1. (Current range <range:int> tiles)"
        es = "Ventaja del alcance (ventaja): aumenta el alcance de esta habilidad en +1. (Alcance actual: <range> casillas)"
    }
    // context: sb_swap_skill.getTooltip.ret.push().text
    {
        // text = "cooldown : 1 turn \nCooldown left: [color=#8f1e1e]" + this.Math.max(0, (this.m.Cooldown - this.m.Skillcool)) + "[/color] turn"
        mode = "pattern"
        en = "cooldown : 1 turn \nCooldown left: [color=#8f1e1e]<cd:int>[/color] turn"
        es = "Enfriamiento: 1 turno \nEnfriamiento restante: [color=#8f1e1e]<cd>[/color] turnos"
    }
    // en = "<open:tag>Can not be used while rooted<close:tag>"
    // en base_es
    // FILE: scripts\skills\actives\sb_sweep_skill.nut
    // context: sb_sweep_skill.create.m.Name
    {
        en = "69. Grappling"
        es = "69. Agarre"
    }
    // context: sb_sweep_skill.create.m.Description
    {
        en = "75% chance to inflict fatigue and disarm the target. (Takedown Skill)"
        es = "75% de probabilidad de infligir fatiga y desarmar al objetivo. (Habilidad de derribo)"
    }
    // context: sb_sweep_skill.create.m.Description
    {
        en = "71% chance to inflict fatigue and disarm the target. (Takedown Skill)"
        es = "71% de probabilidad de infligir fatiga y desarmar al objetivo. (Habilidad de derribo)"
    }
    // context: sb_sweep_skill.getTooltip.ret.push().text
    {
        en = "Fatigue inflicted on the target increases with the number of Takedown skills. (Base 25)"
        es = "La fatiga infligida al objetivo aumenta con el número de habilidades de derribo. (Base: 25)"
    }
    // context: sb_sweep_skill.getTooltip.ret.push().text
    {
        en = "Backstabber (perk) : This skill always succeeds."
        es = "Oportunista (ventaja): esta habilidad siempre tiene éxito."
    }
    // FILE: scripts\skills\actives\sb_taichi_skill.nut
    // context: sb_taichi_skill.create.m.Name
    {
        en = "70. Tai Chi Weapon Form"
        es = "70. Forma de arma de taichí"
    }
    // context: sb_taichi_skill.create.m.Description
    {
        en = "Gain Riposte and Spearwall effects. Affected by Sword and Spear mastery. \n[color=#8f1e1e]Requirements:[/color] Melee Weapon"
        es = "Obtienes los efectos de Contraataque y Muro de lanzas. Se beneficia del dominio de la espada y de la lanza. \n[color=#8f1e1e]Requisitos:[/color] Arma cuerpo a cuerpo"
    }
    // context: sb_taichi_skill.getTooltip.ret.push().text
    {
        en = "Anticipation (perk) : This skill reduces AP by -2."
        es = "Anticipación (ventaja): esta habilidad cuesta 2 PA menos."
    }
    // en = "<actor:str_tag> uses Riposte"
    // en base_es
    // en = "<actor:str_tag> uses Spearwall"
    // en base_es
    // FILE: scripts\skills\actives\sb_tieup_skill.nut
    // context: sb_tieup_skill.create.m.Name
    {
        en = "71. Silent Takedown"
        es = "71. Derribo silencioso"
    }
    // context: sb_tieup_skill.create.m.Description
    {
        en = "Put the enemy to sleep, inflict fatigue, and ensnare the target with a net to prevent movement. The net becomes more difficult for the target to break free from based on your current level. (Takedown Skill)"
        es = "Duerme al enemigo, le inflige fatiga y lo atrapa con una red que le impide moverse. Cuanto mayor es tu nivel actual, más le cuesta al objetivo liberarse de la red. (Habilidad de derribo)"
    }
    // context: sb_tieup_skill.getTooltip.ret.push().text
    {
        en = "Fatigue inflicted on the target increases with the number of Takedown skills. (Base 6)"
        es = "La fatiga infligida al objetivo aumenta con el número de habilidades de derribo. (Base: 6)"
    }
    // en = "<actor:str_tag> falls to sleep"
    // en base_es
    // FILE: scripts\skills\actives\sb_unlrage_skill.nut
    // context: sb_unlrage_skill.create.m.Name
    {
        en = "72. Unleash the Rage"
        es = "72. Desatar la furia"
    }
    // context: sb_unlrage_skill.create.m.Description
    {
        en = "Releases inner rage, greatly increasing combat abilities."
        es = "Libera la furia interior, lo que aumenta mucho las capacidades de combate."
    }
    // context: sb_unlrage_skill.getTooltip.ret.text
    {
        en = "+30% Damage, 30% Less damage taken"
        es = "+30% de daño, 30% menos de daño recibido"
    }
    // context: sb_unlrage_skill.getTooltip.ret.text
    {
        en = "Lasts for 3 turns"
        es = "Dura 3 turnos"
    }
    // FILE: scripts\skills\actives\sb_warcrime_skill.nut
    // context: sb_warcrime_skill.create.m.Name
    {
        en = "73. Unspeakable Ritual"
        es = "73. Ritual innombrable"
    }
    // context: sb_warcrime_skill.create.m.Description
    {
        en = "Deals armor-ignoring damage equal to 50% of the target's currently accumulated fatigue. Can only be used against targets that have accumulated 30 or more fatigue. (Max damage: 500)"
        es = "Inflige daño que ignora la armadura igual al 50% de la fatiga acumulada actualmente por el objetivo. Solo puede usarse contra objetivos con 30 o más de fatiga acumulada. (Daño máximo: 500)"
    }
    // FILE: scripts\skills\actives\sb_warcry_skill.nut
    // context: sb_warcry_skill.create.m.Name
    {
        en = "74. Warcry"
        es = "74. Grito de guerra"
    }
    // context: sb_warcry_skill.create.m.Description
    {
        en = "Let out a terrifying roar that negatively affects nearby enemies."
        es = "Suelta un rugido aterrador que perjudica a los enemigos cercanos."
    }
    // context: sb_warcry_skill.getTooltip.ret.push().text
    {
        en = "Enemies within 2 tiles have their damage taken permanently increased by 20% and may have their morale reduced. This effect can stack. On enemies with exposed weaknesses, the effect is increased by 2.5 times."
        es = "Los enemigos a 2 casillas o menos reciben permanentemente un 20% más de daño y pueden ver reducida su moral. Este efecto se acumula. En enemigos con debilidad expuesta, el efecto se multiplica por 2,5."
    }
    // FILE: scripts\skills\actives\sb_waterbomb_skill.nut
    // context: sb_waterbomb_skill.create.m.Name
    {
        en = "75. Flood Bomb"
        es = "75. Bomba de inundación"
    }
    // context: sb_waterbomb_skill.create.m.Description
    {
        en = "Fills the 7 tiles containing the spot with a large amount of water, dealing damage and turning the terrain into a swamp. \n[color=#8f1e1e]Requirements:[/color] 199 Crowns"
        es = "Inunda el punto elegido y las casillas que lo rodean (7 en total) con una gran cantidad de agua, lo que inflige daño y convierte el terreno en pantano. \n[color=#8f1e1e]Requisitos:[/color] 199 coronas"
    }
    // context: sb_waterbomb_skill.getTooltip.ret.push().text
    {
        en = "Soaks the targets and deals 10~70 Armor ignoring damage. (This damage permanently cripples enemies instead of killing them)"
        es = "Empapa a los objetivos e inflige 10~70 de daño que ignora la armadura. (Este daño deja lisiados permanentemente a los enemigos en lugar de matarlos)"
    }
    // context: sb_waterbomb_skill.onUse.Time.scheduleEvent().Time.scheduleEvent().Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(target) + " is soaked and loses HP.");
        mode = "pattern"
        en = "<name:str> is soaked and loses HP."
        es = "<name> queda empapado y pierde PV."
    }
    // FILE: scripts\skills\actives\sb_whirlwind_skill.nut
    // context: sb_whirlwind_skill.create.m.Name
    {
        en = "76. Whirlwind Attack"
        es = "76. Ataque torbellino"
    }
    // context: sb_whirlwind_skill.create.m.Description
    {
        en = "Only attacks enemies within 2 tile. (Melee Skill)\n[color=#8f1e1e]Requirements:[/color] One-Handed Melee Weapon"
        es = "Solo ataca a enemigos a 2 casillas o menos. (Habilidad cuerpo a cuerpo)\n[color=#8f1e1e]Requisitos:[/color] Arma cuerpo a cuerpo a una mano"
    }
    // context: sb_whirlwind_skill.getTooltip.ret.push().text
    {
        // text = "Damage: [color=" + this.Const.UI.Color.PositiveValue + "]110% current weapon damage[/color]"
        mode = "pattern"
        en = "Damage: [color=<c1:str>]110% current weapon damage[/color]"
        es = "Daño: [color=<c1>]110% del daño actual del arma[/color]"
    }
    // FILE: scripts\skills\actives\sb_wolfride_skill.nut
    // context: sb_wolfride_skill.create.m.Name
    {
        en = "77. Riding a Giant Wolf"
        es = "77. Montar un lobo gigante"
    }
    // context: sb_wolfride_skill.create.m.Description
    {
        en = "Summon and ride a giant wolf."
        es = "Invoca un lobo gigante y móntalo."
    }
    // context: sb_wolfride_skill.getTooltip.ret.text
    {
        en = "Add a Bite skill, Movement costs 1 less AP, Causes no fatigue from movement, -7 Melee and Ranged Defense"
        es = "Añade la habilidad Mordisco, moverse cuesta 1 PA menos, moverse no causa fatiga, -7 de Defensa cuerpo a cuerpo y a distancia"
    }
    // context: sb_wolfride_skill.getTooltip.ret.text
    {
        en = "Lasts for 4 turns"
        es = "Dura 4 turnos"
    }
    // FILE: scripts\skills\actives\sb_zeroshot_skill.nut
    // context: sb_zeroshot_skill.create.m.Name
    {
        en = "78. Point Blank Shot"
        es = "78. Disparo a quemarropa"
    }
    // context: sb_zeroshot_skill.create.m.Description
    {
        en = "Attacks enemies with extremely powerful close-range fire. The powerful recoil can knock back targets and yourself. Learning crossbow and firearms mastery reduces fatigue when using it. (Ranged Skill)\n[color=#8f1e1e]Requirements:[/color] Handgonne / Hextech Rifle"
        es = "Ataca a los enemigos con un disparo a corta distancia extremadamente potente. El fuerte retroceso puede empujar hacia atrás al objetivo y a ti mismo. Aprender el dominio de la ballesta y de las armas de fuego reduce la fatiga al usarlo. (Habilidad a distancia)\n[color=#8f1e1e]Requisitos:[/color] Cañón de mano / Rifle hextech"
    }
    // context: sb_zeroshot_skill.getTooltip.ret.push().text
    {
        en = "+35% Additional hit chance"
        es = "+35% de probabilidad adicional de acertar"
    }
    // context: sb_zeroshot_skill.getTooltip.ret.push().text
    {
        en = "+50% Damage"
        es = "+50% de daño"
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
        es = "79. Asesino ágil (pasiva)"
    }
    // context: sbp_agile_skill.create.m.Description
    {
        en = "If you are faster than the target when attacking, you gain +11 melee and ranged skills. If you are faster than the attacker when attacked, you gain +11 melee and ranged defense."
        es = "Si eres más rápido que el objetivo al atacar, ganas +11 de Habilidad cuerpo a cuerpo y a distancia. Si eres más rápido que el atacante cuando te atacan, ganas +11 de Defensa cuerpo a cuerpo y a distancia."
    }
    // context: sbp_agile_skill.create.m.Description
    {
        en = "If you are faster than the target when attacking, you gain +9 melee and ranged skills. If you are faster than the attacker when attacked, you gain +9 melee and ranged defense."
        es = "Si eres más rápido que el objetivo al atacar, ganas +9 de Habilidad cuerpo a cuerpo y a distancia. Si eres más rápido que el atacante cuando te atacan, ganas +9 de Defensa cuerpo a cuerpo y a distancia."
    }
    // FILE: scripts\skills\actives\sbp_allrounder_skill.nut
    // context: sbp_allrounder_skill.create.m.Name
    {
        en = "80. Transcendence"
        es = "80. Trascendencia"
    }
    // context: sbp_allrounder_skill.create.m.Description
    {
        en = "+2 All Stats. (This skill can be learned by multiple mercenaries.) (This skill can be learned multiple times.)"
        es = "+2 a todos los atributos. (Esta habilidad puede ser aprendida por varios mercenarios.) (Esta habilidad puede aprenderse varias veces.)"
    }
    // FILE: scripts\skills\actives\sbp_banner_skill.nut
    // context: sbp_banner_skill.create.m.Name
    {
        en = "81. Banner Lord (passive)"
        es = "81. Señor del estandarte (pasiva)"
    }
    // context: sbp_banner_skill.create.m.Description
    {
        en = "When equipped with the Battle Standard (banner): +20 Damage, +5 All Stats."
        es = "Con el Estandarte de Batalla (estandarte) equipado: +20 de daño, +5 a todos los atributos."
    }
    // context: sbp_banner_skill.create.m.Description
    {
        en = "When you use the Battle Standard (banner item), you gain +20 Damage, +7 Melee Skill, +7 Melee Defense, +7 Ranged Defense"
        es = "Cuando usas el Estandarte de Batalla (el objeto estandarte), ganas +20 de daño, +7 de Habilidad cuerpo a cuerpo, +7 de Defensa cuerpo a cuerpo y +7 de Defensa a distancia"
    }
    // FILE: scripts\skills\actives\sbp_battletrance_skill.nut
    // context: sbp_battletrance_skill.create.m.Name
    {
        en = "82. Battle Trance (passive)"
        es = "82. Trance de batalla (pasiva)"
    }
    // context: sbp_battletrance_skill.create.m.Description
    {
        en = "You become stronger after using a lot of fatigue."
        es = "Te vuelves más fuerte tras gastar mucha fatiga."
    }
    // context: sbp_battletrance_skill.getTooltip.ret.push().text
    {
        en = "When the currently used fatigue is 80% or more of the total fatigue: +10 Melee Defense, +10 Ranged Defense"
        es = "Cuando la fatiga acumulada es el 80% o más de la Fatiga máxima: +10 de Defensa cuerpo a cuerpo, +10 de Defensa a distancia"
    }
    // context: sbp_battletrance_skill.getTooltip.ret.push().text
    {
        en = "When the currently used fatigue is 80% or more of the total fatigue: +8 Melee Defense, +8 Ranged Defense"
        es = "Cuando la fatiga acumulada es el 80% o más de la Fatiga máxima: +8 de Defensa cuerpo a cuerpo, +8 de Defensa a distancia"
    }
    // context: sbp_battletrance_skill.getTooltip.ret.push().text
    {
        en = "When remaining fatigue is 20 or less more: +10 Melee Skill, +10 Ranged Skill"
        es = "Cuando la fatiga restante es 20 o menos: +10 de Habilidad cuerpo a cuerpo, +10 de Habilidad a distancia"
    }
    // context: sbp_battletrance_skill.getTooltip.ret.push().text
    {
        en = "When remaining fatigue is 25 or less more: +8 Melee Skill, +8 Ranged Skill"
        es = "Cuando la fatiga restante es 25 o menos: +8 de Habilidad cuerpo a cuerpo, +8 de Habilidad a distancia"
    }
    // FILE: scripts\skills\actives\sbp_beater_skill.nut
    // context: sbp_beater_skill.create.m.Name
    {
        en = "83. Vengeance (passive)"
        es = "83. Venganza (pasiva)"
    }
    // context: sbp_beater_skill.create.m.Description
    {
        en = "Once per turn, deals 20 non-lethal damage when this character successfully attacks or dodges."
        es = "Una vez por turno, cuando este personaje acierta un ataque o esquiva uno, inflige 20 de daño no letal."
    }
    // context: sbp_beater_skill.create.m.Description
    {
        en = "Once per turn, when this character successfully attacks or dodges, deals 5 damage. (This damage cannot kill the target)"
        es = "Una vez por turno, cuando este personaje acierta un ataque o esquiva uno, inflige 5 de daño. (Este daño no puede matar al objetivo)"
    }
    // context: sbp_beater_skill.onMissed.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(_attacker) + " takes 20 damage");
        mode = "pattern"
        en = "<name:str> takes 20 damage"
        es = "<name> recibe 20 de daño"
    }
    // context: sbp_beater_skill.onTargetHit.Tactical.EventLog.log()
    // en = "<this.Const.UI.getColorizedEntityName(_targetEntity)> takes 20 damage"  // mismo patrón que otro par: <name:str> takes 20 damage
    // context: sbp_beater_skill.onMissed.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(_attacker) + " takes 5 damage");
        mode = "pattern"
        en = "<name:str> takes 5 damage"
        es = "<name> recibe 5 de daño"
    }
    // FILE: scripts\skills\actives\sbp_challenger_skill.nut
    // context: sbp_challenger_skill.create.m.Name
    {
        en = "85. Challenger (passive)"
        es = "85. Retador (pasiva)"
    }
    // context: sbp_challenger_skill.create.m.Description
    {
        en = "+50% Damage, +5 Melee Skills, +5 Ranged Skills when surrounded by 3 or more enemies."
        es = "+50% de daño, +5 de Habilidad cuerpo a cuerpo, +5 de Habilidad a distancia cuando te rodean 3 o más enemigos."
    }
    // context: sbp_challenger_skill.create.m.Description
    {
        en = "+50% Damage when surrounded by 3 or more enemies."
        es = "+50% de daño cuando te rodean 3 o más enemigos."
    }
    // FILE: scripts\skills\actives\sbp_counter_skill.nut
    // context: sbp_counter_skill.create.m.Name
    {
        en = "86. Adaptive Counter (passive)"
        es = "86. Contra adaptativa (pasiva)"
    }
    // context: sbp_counter_skill.create.m.Description
    {
        en = "For every point of Ranged Defense, gain +0.5 Melee and Ranged Skill. (Max: 20)"
        es = "Ganas +0,5 de Habilidad cuerpo a cuerpo y a distancia por cada punto de Defensa a distancia. (Máx.: 20)"
    }
    // context: sbp_counter_skill.getTooltip.ret.text
    {
        // text = "Current Bonus : " + q
        mode = "pattern"
        en = "Current Bonus : <q:int>"
        es = "Bonificación actual: <q>"
    }
    // context: sbp_counter_skill.create.m.Description
    {
        en = "Gain bonuses to Melee Skill and Ranged Skill equal to 0.6 for every point of Ranged Defense. (Max : 60)"
        es = "Ganas una bonificación a Habilidad cuerpo a cuerpo y Habilidad a distancia igual a 0,6 por cada punto de Defensa a distancia. (Máx.: 60)"
    }
    // FILE: scripts\skills\actives\sbp_desolator_skill.nut
    // context: sbp_desolator_skill.create.m.Name
    {
        en = "87. Desolator (passive)"
        es = "87. Desolador (pasiva)"
    }
    // context: sbp_desolator_skill.create.m.Description
    {
        en = "+20% AOE Damage with each following perk: \n#Crippling Strikes, #Executioner, #Fearsome"
        es = "+20% de daño de área por cada una de estas ventajas: \n#Golpes paralizantes, #Verdugo, #Temible"
    }
    // FILE: scripts\skills\actives\sbp_drunk_skill.nut
    // context: sbp_drunk_skill.create.m.Name
    {
        en = "88. Drunken Master (passive)"
        es = "88. Maestro borracho (pasiva)"
    }
    // context: sbp_drunk_skill.create.m.Description
    {
        en = "Increased combat skills when drunk."
        es = "Mejores habilidades de combate al estar borracho."
    }
    // context: sbp_drunk_skill.getTooltip.ret.push().text
    {
        en = "At the start of combat: If you do not have a weapon equipped, you will be Drunk."
        es = "Al empezar el combate: si no llevas ningún arma equipada, te emborrachas."
    }
    // context: sbp_drunk_skill.getTooltip.ret.push().text
    {
        en = "When Drunk or Hangover : +55% Damage. 55% Less damage taken."
        es = "Borracho o con Resaca: +55% de daño. 55% menos de daño recibido."
    }
    // FILE: scripts\skills\actives\sbp_goblin_skill.nut
    // context: sbp_goblin_skill.create.m.Name
    {
        en = "89. Goblin Weaponology (passive)"
        es = "89. Armamento goblin (pasiva)"
    }
    // context: sbp_goblin_skill.create.m.Description
    {
        en = "When using the Goblin named weapon: 55% chance to gain +100% Armor Penetration and +10 Melee Defense at the start of the turn (lasts 1 turn)"
        es = "Al usar un arma goblin de renombre: 55% de probabilidad de ganar +100% de penetración de armadura y +10 de Defensa cuerpo a cuerpo al empezar el turno (dura 1 turno)"
    }
    // context: sbp_goblin_skill.create.m.Description
    {
        en = "When using the Goblin's named weapon: 50% chance to gain +100% Armor Penetration and +5 Melee Defense at the start of the turn (lasts 1 turn)"
        es = "Al usar un arma goblin de renombre: 50% de probabilidad de ganar +100% de penetración de armadura y +5 de Defensa cuerpo a cuerpo al empezar el turno (dura 1 turno)"
    }
    // FILE: scripts\skills\actives\sbp_hardenskin_skill.nut
    // context: sbp_hardenskin_skill.create.m.Name
    {
        en = "90. Harden Skin (passive)"
        es = "90. Piel endurecida (pasiva)"
    }
    // context: sbp_hardenskin_skill.create.m.Description
    {
        en = "By training the body to the extreme, one can become so invincible that even armor is not necessary"
        es = "Entrenando el cuerpo hasta el extremo, uno puede volverse tan invencible que ni siquiera necesita armadura"
    }
    // context: sbp_hardenskin_skill.getTooltip.ret.push().text
    {
        en = "When the head slot is empty: +12 Melee Skill, +12 Ranged Skill, +12 Melee Defense"
        es = "Con la ranura de cabeza vacía: +12 de Habilidad cuerpo a cuerpo, +12 de Habilidad a distancia, +12 de Defensa cuerpo a cuerpo"
    }
    // context: sbp_hardenskin_skill.getTooltip.ret.push().text
    {
        en = "When the body slot is empty: +120 HP"
        es = "Con la ranura de cuerpo vacía: +120 PV"
    }
    // context: sbp_hardenskin_skill.getTooltip.ret.push().text
    {
        en = "When the head and body slots are empty: No morale check triggered upon losing hitpoints"
        es = "Con las ranuras de cabeza y cuerpo vacías: no se hacen pruebas de moral al perder puntos de vida"
    }
    // FILE: scripts\skills\actives\sbp_headcollector_skill.nut
    // context: sbp_headcollector_skill.create.m.Name
    {
        en = "91. Head Collector (passive)"
        es = "91. Coleccionista de cabezas (pasiva)"
    }
    // context: sbp_headcollector_skill.create.m.Description
    {
        en = "+15% Chance to hit head. On hitting the head, restores 10 Fatigue."
        es = "+15% de probabilidad de golpear la cabeza. Al golpear la cabeza, recuperas 10 de Fatiga."
    }
    // context: sbp_headcollector_skill.getTooltip.ret.push().text
    {
        en = "When you have Skull Surgery(105) skill : +10% Melee Damage."
        es = "Si tienes la habilidad Cirugía craneal (105): +10% de daño cuerpo a cuerpo."
    }
    // FILE: scripts\skills\actives\sbp_hunting_skill.nut
    // context: sbp_hunting_skill.create.m.Name
    {
        en = "92. Poor Man's Weapon (passive)"
        es = "92. Arma de pobre (pasiva)"
    }
    // context: sbp_hunting_skill.create.m.Description
    {
        en = "Weapons priced at 900 crowns or below: +10 Melee and Ranged Skills. 50% chance to gain +10–200% Random Damage Bonus at the start of each turn."
        es = "Con armas de 900 coronas o menos: +10 de Habilidad cuerpo a cuerpo y a distancia. 50% de probabilidad de ganar una bonificación de daño aleatoria de entre +10% y +200% al empezar cada turno."
    }
    // FILE: scripts\skills\actives\sbp_kensei_skill.nut
    // context: sbp_kensei_skill.create.m.Name
    {
        en = "93. Kensei (passive)"
        es = "93. Kensei (pasiva)"
    }
    // context: sbp_kensei_skill.create.m.Description
    {
        en = "Enhances the basic attack skill when using a sword. +20% Damage, +10% Armor Piercing.\n\nSwordmaster (Background): Grants the Confident status effect at the start of battle and restores the stats reduced by the Old trait."
        es = "Mejora la habilidad de ataque básico al usar una espada. +20% de daño, +10% de daño que ignora la armadura.\n\nMaestro espadachín (trasfondo): comienza la batalla con moral «Confiado» y recupera los atributos reducidos por el rasgo «Viejo»."
    }
    // context: sbp_kensei_skill.create.m.Description
    {
        en = "Enhances the basic attack skill when using a sword. +20% Damage, +10% Armor Piercing."
        es = "Mejora la habilidad de ataque básico al usar una espada. +20% de daño, +10% de daño que ignora la armadura."
    }
    // FILE: scripts\skills\actives\sbp_laststand_skill.nut
    // context: sbp_laststand_skill.create.m.Name
    {
        en = "94. Last Stand (passive)"
        es = "94. Última resistencia (pasiva)"
    }
    // context: sbp_laststand_skill.create.m.Description
    {
        en = "+70% damage increase when current morale status is 'Wavering' or 'Breaking'"
        es = "+70% de daño cuando el estado de moral actual es «Vacilante» o «Viniéndose abajo»"
    }
    // FILE: scripts\skills\actives\sbp_lifestealer_skill.nut
    // context: sbp_lifestealer_skill.create.m.Name
    {
        en = "95. Lifestealer (passive)"
        es = "95. Robavidas (pasiva)"
    }
    // context: sbp_lifestealer_skill.create.m.Description
    {
        en = "When attacking, 30% damage lifesteal on hit"
        es = "Al atacar, robas vida equivalente al 30% del daño que aciertas"
    }
    // FILE: scripts\skills\actives\sbp_manamt_skill.nut
    // context: sbp_manamt_skill.create.m.Name
    {
        en = "84. Mana Mastery (passive)"
        es = "84. Maestría de maná (pasiva)"
    }
    // context: sbp_manamt_skill.create.m.Description
    {
        en = "For every point of current Bravery above 60, gain +0.8% Damage. (Max: +40%)"
        es = "Ganas +0,8% de daño por cada punto de Resolución actual por encima de 60. (Máx.: +40%)"
    }
    // context: sbp_manamt_skill.create.m.Description
    {
        en = "Gain +0.8% Damage for every point of current Bravery above 50. (Max: +40%)"
        es = "Ganas +0,8% de daño por cada punto de Resolución actual por encima de 50. (Máx.: +40%)"
    }
    // context: sbp_manamt_skill.getTooltip.ret.text
    {
        // text = "Current Bonus : " + q + "%"
        mode = "pattern"
        en = "Current Bonus : <q:int>%"
        es = "Bonificación actual: <q>%"
    }
    // FILE: scripts\skills\actives\sbp_maso_skill.nut
    // context: sbp_maso_skill.create.m.Name
    {
        en = "96. Masochism (passive)"
        es = "96. Masoquismo (pasiva)"
    }
    // context: sbp_maso_skill.create.m.Description
    {
        en = "This character enjoys its own pain and becomes stronger as they take more damage."
        es = "Este personaje disfruta de su propio dolor y se vuelve más fuerte cuanto más daño recibe."
    }
    // context: sbp_maso_skill.getTooltip.ret.push().text
    {
        en = "Your damage increases by up to 140% in proportion to your lost health"
        es = "Tu daño aumenta hasta un 140% en proporción a la salud perdida"
    }
    // context: sbp_maso_skill.getTooltip.ret.push().text
    {
        en = "When you are bleeding: +5 Melee and Ranged skill"
        es = "Cuando sangras: +5 de Habilidad cuerpo a cuerpo y a distancia"
    }
    // context: sbp_maso_skill.getTooltip.ret.push().text
    {
        en = "When your background is 'Flagellant': +5 Melee and Ranged skill"
        es = "Cuando tu trasfondo es «Flagelante»: +5 de Habilidad cuerpo a cuerpo y a distancia"
    }
    // FILE: scripts\skills\actives\sbp_oddball_skill.nut
    // context: sbp_oddball_skill.create.m.Name
    {
        en = "97. Oddball (passive)"
        es = "97. Bicho raro (pasiva)"
    }
    // context: sbp_oddball_skill.create.m.Description
    {
        en = "+10% Damage per specific perk: \n#Resilient, #Steel brow, #Backstabber, #Anticipation, #Relentless, #Taunt, #Reach advantage, #Overwhelm, #Lone Wolf, #Head hunter"
        es = "+10% de daño por cada una de estas ventajas: \n#Resiliente, #Cabeza dura, #Oportunista, #Anticipación, #Implacable, #Provocar, #Ventaja del alcance, #Abrumar, #Lobo solitario, #Cazador de cabezas"
    }
    // FILE: scripts\skills\actives\sbp_orc_skill.nut
    // context: sbp_orc_skill.create.m.Name
    {
        en = "98. Orc Weaponology (passive)"
        es = "98. Armamento orco (pasiva)"
    }
    // context: sbp_orc_skill.create.m.Description
    {
        en = "When using an Orc's weapon or shield: +9 Fatigue Recovery per turn"
        es = "Al usar un arma o escudo orco: +9 de recuperación de Fatiga por turno"
    }
    // context: sbp_orc_skill.create.m.Description
    {
        en = "When using an Orc's weapon or shield: +8 Fatigue Recovery per turn"
        es = "Al usar un arma o escudo orco: +8 de recuperación de Fatiga por turno"
    }
    // FILE: scripts\skills\actives\sbp_outsider_skill.nut
    // context: sbp_outsider_skill.create.m.Name
    {
        en = "99. Outsider (passive)"
        es = "99. Forastero (pasiva)"
    }
    // context: sbp_outsider_skill.create.m.Description
    {
        en = "With no ally within 2 tiles of distance, gain a +9 bonus to Melee Skill, Ranged Skill, Melee Defense, Ranged Defense, and Resolve."
        es = "Sin aliados a 2 casillas o menos, ganas +9 de Habilidad cuerpo a cuerpo, Habilidad a distancia, Defensa cuerpo a cuerpo, Defensa a distancia y Resolución."
    }
    // FILE: scripts\skills\actives\sbp_overwarmup_skill.nut
    // context: sbp_overwarmup_skill.create.m.Name
    {
        en = "100. Warm-up (passive)"
        es = "100. Calentamiento (pasiva)"
    }
    // context: sbp_overwarmup_skill.create.m.Description
    {
        en = "+5 All Stats. But unable to act for 1 turns at the start of battle."
        es = "+5 a todos los atributos. Pero no puedes actuar durante 1 turno al empezar la batalla."
    }
    // context: sbp_overwarmup_skill.getTooltip.ret.text
    {
        en = "Anticipation (perk) : Adds +5 to this skill's stat bonus."
        es = "Anticipación (ventaja): añade +5 a la bonificación de atributos de esta habilidad."
    }
    // FILE: scripts\skills\actives\sbp_prudence_skill.nut
    // context: sbp_prudence_skill.create.m.Name
    {
        en = "101. Prudence (passive)"
        es = "101. Prudencia (pasiva)"
    }
    // context: sbp_prudence_skill.create.m.Description
    {
        en = "This character decides every action carefully and remains cool-headed."
        es = "Este personaje medita cada acción con cuidado y mantiene la cabeza fría."
    }
    // context: sbp_prudence_skill.getTooltip.ret.push().text
    {
        en = "[color=#135213]+12[/color] Melee Defense, [color=#135213]+12[/color] Ranged Defense"
        es = "[color=#135213]+12[/color] de Defensa cuerpo a cuerpo, [color=#135213]+12[/color] de Defensa a distancia"
    }
    // context: sbp_prudence_skill.getTooltip.ret.push().text
    {
        en = "[color=#135213]+12[/color] Melee Defense"
        es = "[color=#135213]+12[/color] de Defensa cuerpo a cuerpo"
    }
    // context: sbp_prudence_skill.getTooltip.ret.push().text
    {
        en = "When [color=#8f1e1e]Fleeing[/color] state: [color=#135213]75%[/color] chance become [color=#135213]Breaking[/color] state at start of turn"
        es = "En estado [color=#8f1e1e]Huyendo[/color]: [color=#135213]75%[/color] de probabilidad de pasar al estado [color=#135213]Viniéndose abajo[/color] al empezar el turno"
    }
    // context: sbp_prudence_skill.getTooltip.ret.push().text
    {
        en = "When [color=#8f1e1e]Fleeing[/color] state: [color=#135213]71%[/color] chance become [color=#135213]Breaking[/color] state at start of turn"
        es = "En estado [color=#8f1e1e]Huyendo[/color]: [color=#135213]71%[/color] de probabilidad de pasar al estado [color=#135213]Viniéndose abajo[/color] al empezar el turno"
    }
    // context: sbp_prudence_skill.getTooltip.ret.push().text
    {
        en = "[color=#8f1e1e]+1[/color] Additional Action Point per tile moved"
        es = "[color=#8f1e1e]+1[/color] Punto de acción adicional por casilla recorrida"
    }
    // FILE: scripts\skills\actives\sbp_rapid_skill.nut
    // context: sbp_rapid_skill.create.m.Name
    {
        en = "102. Rapid Reflexes (passive)"
        es = "102. Reflejos rápidos (pasiva)"
    }
    // context: sbp_rapid_skill.create.m.Description
    {
        en = "+20 initiative. 20% Less damage taken"
        es = "+20 de Iniciativa. 20% menos de daño recibido"
    }
    // FILE: scripts\skills\actives\sbp_selfcare_skill.nut
    // context: sbp_selfcare_skill.create.m.Name
    {
        en = "103. Self Care (passive)"
        es = "103. Autocuidado (pasiva)"
    }
    // context: sbp_selfcare_skill.create.m.Description
    {
        en = "Fully restores own hitpoints and gear durability after winning a battle. Removes semi/temporary injuries. Has a 5% chance to remove permanent injuries and all other negative effects."
        es = "Restaura por completo sus propios puntos de vida y la durabilidad de su equipo tras ganar una batalla. Elimina las lesiones temporales y semipermanentes. Tiene un 5% de probabilidad de eliminar las lesiones permanentes y todos los demás efectos negativos."
    }
    // context: sbp_selfcare_skill.create.m.Description
    {
        en = "Fully restores own hitpoints and gear durability after combat."
        es = "Restaura por completo sus propios puntos de vida y la durabilidad de su equipo tras el combate."
    }
    // FILE: scripts\skills\actives\sbp_sharpshooter_skill.nut
    // context: sbp_sharpshooter_skill.create.m.Name
    {
        en = "104. Sharpshooter (passive)"
        es = "104. Tirador experto (pasiva)"
    }
    // context: sbp_sharpshooter_skill.create.m.Description
    {
        en = "+5 Damage per tile of distance to the target when using a Bow or Crossbow skill. Bullseye (perk) enhances this damage."
        es = "+5 de daño por cada casilla de distancia hasta el objetivo al usar una habilidad de arco o ballesta. Diana (ventaja) mejora este daño."
    }
    // FILE: scripts\skills\actives\sbp_skullsurgery_skill.nut
    // context: sbp_skullsurgery_skill.create.m.Name
    {
        en = "105. Skull Surgery (passive)"
        es = "105. Cirugía craneal (pasiva)"
    }
    // context: sbp_skullsurgery_skill.create.m.Description
    {
        en = "On hitting the head, 10 Piercing Damage and Exposed Weakness (-10 Defense for 2 turns). Triggers only once per turn."
        es = "Al golpear la cabeza, 10 de daño perforante y Debilidad expuesta (-10 de Defensa durante 2 turnos). Solo se activa una vez por turno."
    }
    // FILE: scripts\skills\actives\sbp_spear_skill.nut
    // context: sbp_spear_skill.create.m.Name
    {
        en = "106. Steel Thorn (passive)"
        es = "106. Espina de acero (pasiva)"
    }
    // context: sbp_spear_skill.create.m.Description
    {
        en = "While Spear Wall or Riposte: +20% Melee Damage, +15 Melee Skill, +15 Melee Defense"
        es = "Mientras tengas Muro de lanzas o Contraataque: +20% de daño cuerpo a cuerpo, +15 de Habilidad cuerpo a cuerpo, +15 de Defensa cuerpo a cuerpo"
    }
    // context: sbp_spear_skill.create.m.Description
    {
        en = "+15 Melee Skill and Defense when the you have the 'Spear Wall' or 'Riposte' buff"
        es = "+15 de Habilidad cuerpo a cuerpo y Defensa mientras tengas el efecto «Muro de lanzas» o «Contraataque»"
    }
    // FILE: scripts\skills\actives\sbp_veteran_skill.nut
    // context: sbp_veteran_skill.create.m.Name
    {
        en = "107. Veteran (passive)"
        es = "107. Veterano (pasiva)"
    }
    // context: sbp_veteran_skill.create.m.Description
    {
        en = "Melee and Ranged Skill increase by +1 for every 8 working days. (Max bonus 15)"
        es = "La Habilidad cuerpo a cuerpo y a distancia aumentan +1 por cada 8 días de servicio. (Bonificación máx.: 15)"
    }
    // context: sbp_veteran_skill.create.m.Description
    {
        en = "Melee and Ranged Skill increase by +1 for every 6 working days. (Max bonus 20)"
        es = "La Habilidad cuerpo a cuerpo y a distancia aumentan +1 por cada 6 días de servicio. (Bonificación máx.: 20)"
    }
    // context: sbp_veteran_skill.getTooltip.ret.push().text
    {
        // text = "Total working day: " + hire + " Day \nBonus: " + rr
        mode = "pattern"
        en = "Total working day: <hire:int> Day \nBonus: <rr:int>"
        es = "Días de servicio totales: <hire> días \nBonificación: <rr>"
    }
    // FILE: scripts\skills\actives\sbq10p_bluff_skill.nut
    // context: sbq10p_bluff_skill.create.m.Name
    {
        en = "117. Tactical Bluff (passive)"
        es = "117. Farol táctico (pasiva)"
    }
    // context: sbq10p_bluff_skill.create.m.Description
    {
        en = "30% Less damage taken and +30 Resolve for the first 5 turns."
        es = "30% menos de daño recibido y +30 de Resolución durante los 5 primeros turnos."
    }
    // FILE: scripts\skills\actives\sbq11_poking_skill.nut
    // context: sbq11_poking_skill.create.m.Name
    {
        en = "118. Poking"
        es = "118. Pinchazo"
    }
    // context: sbq11_poking_skill.create.m.Description
    {
        en = "A quick attack, with a random hit chance penalty applied in each battle. (Melee skill)\n[color=#8f1e1e]Requirements:[/color] One-Handed Dagger / One-Handed Sword / One-Handed Spear"
        es = "Un ataque rápido con una penalización aleatoria a la probabilidad de acertar en cada batalla. (Habilidad cuerpo a cuerpo)\n[color=#8f1e1e]Requisitos:[/color] Daga a una mano / Espada a una mano / Lanza a una mano"
    }
    // en = "Stabbed"
    // en base_es
    // context: sbq11_poking_skill.getTooltip.ret.push().text
    {
        // text = "-" + this.m.Poke + "% Hit chance penalty"
        mode = "pattern"
        en = "-<poke:int>% Hit chance penalty"
        es = "-<poke>% de penalización a la probabilidad de acertar"
    }
    // FILE: scripts\skills\actives\sbq12_swipe_skill.nut
    // context: sbq12_swipe_skill.create.m.Name
    {
        en = "119. Spirit Swipe"
        es = "119. Zarpazo espiritual"
    }
    // context: sbq12_swipe_skill.create.m.Description
    {
        en = "Inflicts bleeding on enemies in the selected area, ignoring bleed immunity."
        es = "Inflige sangrado a los enemigos de la zona seleccionada, ignorando la inmunidad al sangrado."
    }
    // context: sbq12_swipe_skill.getTooltip.ret.push().text
    {
        en = "Inflicts 10 bleeding damage per turn for 2 turns."
        es = "Inflige 10 de daño por sangrado por turno durante 2 turnos."
    }
    // FILE: scripts\skills\actives\sbq13p_rhythm_skill.nut
    // context: sbq13p_rhythm_skill.create.m.Name
    {
        en = "120. Combat Rhythm (passive)"
        es = "120. Ritmo de combate (pasiva)"
    }
    // context: sbq13p_rhythm_skill.create.m.Description
    {
        en = "Deal +50% damage every 3rd turn."
        es = "Infliges +50% de daño en cada turno múltiplo de 3."
    }
    // context: sbq13p_rhythm_skill.create.m.Description
    {
        en = "Gain +35% damage every multiple of 3 turns."
        es = "Ganas +35% de daño en cada turno múltiplo de 3."
    }
    // FILE: scripts\skills\actives\sbq14p_dgambler_skill.nut
    // context: sbq14p_dgambler_skill.create.m.Name
    {
        en = "121. Deadly Gambler (passive)"
        es = "121. Jugador letal (pasiva)"
    }
    // context: sbq14p_dgambler_skill.create.m.Description
    {
        en = "+25% Damage. -7 Melee and Ranged Skill."
        es = "+25% de daño. -7 de Habilidad cuerpo a cuerpo y a distancia."
    }
    // context: sbq14p_dgambler_skill.create.m.Description
    {
        en = "+25% Damage. -10 Melee and Ranged Skill."
        es = "+25% de daño. -10 de Habilidad cuerpo a cuerpo y a distancia."
    }
    // FILE: scripts\skills\actives\sbq15p_frontliner_skill.nut
    // context: sbq15p_frontliner_skill.create.m.Name
    {
        en = "122. Frontliner (passive)"
        es = "122. Primera línea (pasiva)"
    }
    // context: sbq15p_frontliner_skill.create.m.Description
    {
        en = "+15% Damage when engaged in melee (in ZOC)"
        es = "+15% de daño al estar trabado en cuerpo a cuerpo (en zona de control)"
    }
    // FILE: scripts\skills\actives\sbq16p_bsage_skill.nut
    // context: sbq16p_bsage_skill.create.m.Name
    {
        en = "123. Battle Sage (passive)"
        es = "123. Sabio de batalla (pasiva)"
    }
    // context: sbq16p_bsage_skill.create.m.Description
    {
        en = "For every point of current Resolve above 60, gain +0.5 Melee and Ranged Skill. (Max: 20)"
        es = "Ganas +0,5 de Habilidad cuerpo a cuerpo y a distancia por cada punto de Resolución actual por encima de 60. (Máx.: 20)"
    }
    // context: sbq16p_bsage_skill.create.m.Description
    {
        en = "When Resolve is 50 or higher, Melee and Ranged Skills gain a bonus. (Max : 36)"
        es = "Cuando la Resolución es 50 o más, la Habilidad cuerpo a cuerpo y la Habilidad a distancia reciben una bonificación. (Máx.: 36)"
    }
    // FILE: scripts\skills\actives\sbq17p_marksmanship_skill.nut
    // context: sbq17p_marksmanship_skill.create.m.Name
    {
        en = "124. Marksmanship (passive)"
        es = "124. Puntería (pasiva)"
    }
    // context: sbq17p_marksmanship_skill.create.m.Description
    {
        en = "+20% Ranged Damage"
        es = "+20% de daño a distancia"
    }
    // FILE: scripts\skills\actives\sbq18_mend_skill.nut
    // context: sbq18_mend_skill.create.m.Name
    {
        en = "125. Arcane Mend"
        es = "125. Reparación arcana"
    }
    // context: sbq18_mend_skill.create.m.Description
    {
        en = "Restores a friendly target's equp"
        es = "Repara el equipo de un objetivo aliado."
    }
    // context: sbq18_mend_skill.getTooltip.ret.push().text
    {
        en = "Restores 150 Armor, 150 Helmet, 10 Weapon, and 10 Shield durability "
        es = "Restaura 150 puntos de durabilidad de armadura, 150 de casco, 10 de arma y 10 de escudo "
    }
    // FILE: scripts\skills\actives\sbq19_sumvenomorph_skill.nut
    // context: sbq19_sumvenomorph_skill.create.m.Name
    {
        en = "126. Summon Venomorph"
        es = "126. Invocar venomorfo"
    }
    // context: sbq19_sumvenomorph_skill.create.m.Description
    {
        en = "Summon the ranged creature, Venomorph. Its attacks inflict Poisoned."
        es = "Invoca una criatura a distancia, el venomorfo. Sus ataques infligen Envenenado."
    }
    // context: sbq19_sumvenomorph_skill.getTooltip.ret.text
    {
        en = "When caster level is 10 or higher: +10 Damage, Inflict bleed, Gains a bonus to Hit Chance based on the summoner's Ranged Skill."
        es = "Cuando el lanzador tiene nivel 10 o más: +10 de daño, inflige sangrado y obtiene una bonificación a la probabilidad de acertar según la Habilidad a distancia del invocador."
    }
    // FILE: scripts\skills\actives\sbq1_propaganda_skill.nut
    // context: sbq1_propaganda_skill.create.m.Name
    {
        en = "108. Propaganda"
        es = "108. Propaganda"
    }
    // context: sbq1_propaganda_skill.create.m.Description
    {
        en = "Target an enemy or ally to gain distinct reputaion and renown effects (Active). Also, +50% Experience Gain (Passive)."
        es = "Elige a un enemigo o a un aliado como objetivo para obtener distintos efectos de reputación y renombre (activa). Además, +50% de ganancia de experiencia (pasiva)."
    }
    // context: sbq1_propaganda_skill.getTooltip.ret.push().text
    {
        en = "When used on yourself or an ally : +1~2 Reputation, +5 Renown"
        es = "Al usarla sobre ti mismo o un aliado: +1~2 de reputación, +5 de renombre"
    }
    // context: sbq1_propaganda_skill.getTooltip.ret.push().text
    {
        en = "When used on an enemy : -1~2 Reputation, +5 Renown"
        es = "Al usarla sobre un enemigo: -1~2 de reputación, +5 de renombre"
    }
    // context: sbq1_propaganda_skill.getTooltip.ret.push().text
    {
        en = "Propaganda can be used once per battle, and recharges only after winning a battle. High reputation represents Good, and low reputation represents Evil."
        es = "Propaganda puede usarse una vez por batalla y solo se recarga tras ganar una batalla. Una reputación alta representa el Bien y una reputación baja, el Mal."
    }
    // FILE: scripts\skills\actives\sbq20p_darkaura_skill.nut
    // context: sbq20p_darkaura_skill.create.m.Name
    {
        en = "127. Dark Aura (passive)"
        es = "127. Aura oscura (pasiva)"
    }
    // context: sbq20p_darkaura_skill.create.m.Description
    {
        en = "At the start of every 2rd turn, targets within 1 tile of you lose 35 HP. (This effect cannot reduce HP below 1)"
        es = "Cada dos turnos, al inicio del turno, los objetivos a 1 casilla de ti pierden 35 PV. (Este efecto no puede reducir los PV por debajo de 1)"
    }
    // context: sbq20p_darkaura_skill.create.m.Description
    {
        en = "At the start of every 2rd turn, targets within 1 tile of you lose 30 HP. (This effect cannot reduce HP below 1)"
        es = "Cada dos turnos, al inicio del turno, los objetivos a 1 casilla de ti pierden 30 PV. (Este efecto no puede reducir los PV por debajo de 1)"
    }
    // FILE: scripts\skills\actives\sbq21p_fortress_skill.nut
    // context: sbq21p_fortress_skill.create.m.Name
    {
        en = "128. Living Fortress (passive)"
        es = "128. Fortaleza viviente (pasiva)"
    }
    // context: sbq21p_fortress_skill.create.m.Description
    {
        en = "Bonus Melee and Ranged Defense per specific perk: \n+4 Bonus: #Resilient, #Anticipation \n+3 Bonus: #Fortified mind, #Steel brow \n+2 Bonus: #Shield expert, #Underdog, #Indomitable"
        es = "Bonificación a la Defensa cuerpo a cuerpo y a distancia por cada ventaja concreta: \n+4: #Resiliente, #Anticipación \n+3: #Mentalidad fuerte, #Cabeza dura \n+2: #Experto en escudos, #Desvalido, #Indomable"
    }
    // FILE: scripts\skills\actives\sbq22_kiting_skill.nut
    // context: sbq22_kiting_skill.create.m.Name
    {
        en = "129. Kiting"
        es = "129. Hostigamiento"
    }
    // context: sbq22_kiting_skill.create.m.Description
    {
        en = "If you are not engaged in melee (ZOC) after attacking, you can move 1 tile at no AP cost."
        es = "Si tras atacar no estás trabado en cuerpo a cuerpo (zona de control), puedes moverte 1 casilla sin coste de PA."
    }
    // FILE: scripts\skills\actives\sbq23_rebuild_skill.nut
    // context: sbq23_rebuild_skill.create.m.Name
    {
        en = "130. Rebuild"
        es = "130. Reconstrucción"
    }
    // context: sbq23_rebuild_skill.create.m.Description
    {
        en = "Restores your hitpoints, helmet and armor durability to 50% of their maximum. Gain confused for 3 turns."
        es = "Restaura tus puntos de vida y la durabilidad del casco y la armadura al 50% de su máximo. Quedas confundido durante 3 turnos."
    }
    // context: sbq23_rebuild_skill.getTooltip.ret.push().text
    {
        // text = "When your reputation is Dreaded(0-9) or Saintly(90-100): Fully restores, Reduces confused duration. (Current reputation score: " + this.World.Assets.getMoralReputation() + ")"
        mode = "pattern"
        en = "When your reputation is Dreaded(0-9) or Saintly(90-100): Fully restores, Reduces confused duration. (Current reputation score: <score:val>)"
        es = "Si tu reputación es «Temido» (0-9) o «Santo» (90-100): la restauración es completa y la confusión dura menos. (Puntuación de reputación actual: <score>)"
    }
    // context: sbq23_rebuild_skill.create.m.Description
    {
        en = "Becoming highly vulnerable and unable to act for 2 turns. After this, restores hitpoints, helmet and armor durability to 50% of their maximum."
        es = "Quedas muy vulnerable y sin poder actuar durante 2 turnos. Después, restaura los puntos de vida y la durabilidad del casco y la armadura al 50% de su máximo."
    }
    // FILE: scripts\skills\actives\sbq24_spikeshower_skill.nut
    // context: sbq24_spikeshower_skill.create.m.Name
    {
        en = "131. Spike Shower"
        es = "131. Lluvia de púas"
    }
    // context: sbq24_spikeshower_skill.create.m.Description
    {
        en = "Attacks 4 tiles in a cone shape. (Melee Skill)\n[color=#8f1e1e]Requirements:[/color] Spear, Polearm"
        es = "Ataca 4 casillas en forma de cono. (Habilidad cuerpo a cuerpo)\n[color=#8f1e1e]Requisitos:[/color] lanza, arma de asta"
    }
    // context: sbq24_spikeshower_skill.getTooltip.ret.push().text
    {
        // text = "Damage: [color=" + this.Const.UI.Color.PositiveValue + "]80% current weapon damage[/color]"
        mode = "pattern"
        en = "Damage: [color=<color:str>]80% current weapon damage[/color]"
        es = "Daño: [color=<color>]80% del daño actual del arma[/color]"
    }
    // FILE: scripts\skills\actives\sbq25_battlescar_skill.nut
    // context: sbq25_battlescar_skill.create.m.Name
    {
        en = "132. Battle Scar"
        es = "132. Cicatriz de batalla"
    }
    // context: sbq25_battlescar_skill.create.m.Description
    {
        en = "The designated target gains a bonus of +8% Damage per Temporary Injury and +25% Damage per Permanent Injury until the end of this combat. This skill can also be used on oneself."
        es = "El objetivo designado obtiene +8% de daño por cada lesión temporal y +25% de daño por cada lesión permanente hasta el final de este combate. Esta habilidad también puede usarse sobre uno mismo."
    }
    // FILE: scripts\skills\actives\sbq26p_rodelero_skill.nut
    // context: sbq26p_rodelero_skill.create.m.Name
    {
        en = "133. Rodelero (passive)"
        es = "133. Rodelero (pasiva)"
    }
    // context: sbq26p_rodelero_skill.create.m.Description
    {
        en = "While a shield is equipped, grants +10% Damage. Also enables the Duelist perk (if learned)."
        es = "Mientras llevas un escudo equipado, otorga +10% de daño. Además, activa la ventaja Duelista (si está aprendida)."
    }
    // FILE: scripts\skills\actives\sbq27_psteed_skill.nut
    // context: sbq27_psteed_skill.create.m.Name
    {
        en = "134. Riding a Phantom Steed"
        es = "134. Montar un corcel fantasma"
    }
    // context: sbq27_psteed_skill.create.m.Description
    {
        en = "Summon and ride a phantom steed."
        es = "Invoca y monta un corcel fantasma."
    }
    // context: sbq27_psteed_skill.getTooltip.ret.text
    {
        en = "Movement costs 1 less AP, Causes no fatigue from movement, -10 Melee and Ranged Defense"
        es = "Moverse cuesta 1 PA menos, el movimiento no causa fatiga, -10 de Defensa cuerpo a cuerpo y a distancia"
    }
    // context: sbq27_psteed_skill.getTooltip.ret.text
    {
        en = "Lasts for 5 turns"
        es = "Dura 5 turnos"
    }
    // context: sbq27_psteed_skill.getTooltip.ret.text
    {
        // text = "Cooldown : 5 turn \nCooldown left: [color=#8f1e1e]" + this.Math.max(0, (this.m.Cooldown - this.m.Skillcool)) + "[/color] turn"
        mode = "pattern"
        en = "Cooldown : 5 turn \nCooldown left: [color=#8f1e1e]<turns:int>[/color] turn"
        es = "Enfriamiento: 5 turnos \nEnfriamiento restante: [color=#8f1e1e]<turns>[/color] turnos"
    }
    // FILE: scripts\skills\actives\sbq28p_vitality_skill.nut
    // context: sbq28p_vitality_skill.create.m.Name
    {
        en = "135. Adaptive Vitality (passive)"
        es = "135. Vitalidad adaptativa (pasiva)"
    }
    // context: sbq28p_vitality_skill.create.m.Description
    {
        en = "For every point of Ranged Defense, gain +0.5 Health and Max Fatigue. (Max: 25)"
        es = "Ganas +0,5 a los Puntos de vida y a la Fatiga máxima por cada punto de Defensa a distancia. (Máx.: 25)"
    }
    // context: sbq28p_vitality_skill.create.m.Description
    {
        en = "Gain bonuses to Health and Max Fatigue equal to 0.6 for every point of Ranged Defense. (Max : 60)"
        es = "Obtiene una bonificación a los Puntos de vida y a la Fatiga máxima igual a 0,6 por cada punto de Defensa a distancia. (Máx.: 60)"
    }
    // FILE: scripts\skills\actives\sbq29p_marathoner_skill.nut
    // context: sbq29p_marathoner_skill.create.m.Name
    {
        en = "136. Marathoner (passive)"
        es = "136. Maratonista (pasiva)"
    }
    // context: sbq29p_marathoner_skill.create.m.Description
    {
        en = "For every point of Initiative above 110, gain +0.5 Health and Max Fatigue. (Max: 25)"
        es = "Ganas +0,5 a los Puntos de vida y a la Fatiga máxima por cada punto de Iniciativa por encima de 110. (Máx.: 25)"
    }
    // context: sbq29p_marathoner_skill.create.m.Description
    {
        en = "Gain bonuses to Health and Max Fatigue equal to 0.6 for every point of Initiative above 110. (Max : 60)"
        es = "Obtiene una bonificación a los Puntos de vida y a la Fatiga máxima igual a 0,6 por cada punto de Iniciativa por encima de 110. (Máx.: 60)"
    }
    // FILE: scripts\skills\actives\sbq2p_honest_skill.nut
    // context: sbq2p_honest_skill.create.m.Name
    {
        en = "109. Honest Attacker (passive)"
        es = "109. Atacante honesto (pasiva)"
    }
    // context: sbq2p_honest_skill.create.m.Description
    {
        en = "Damage increased by +30%. Head attack probability is reduced to 0%."
        es = "El daño aumenta un 30%. La probabilidad de golpear la cabeza se reduce al 0%."
    }
    // FILE: scripts\skills\actives\sbq30_chainnet_skill.nut
    // context: sbq30_chainnet_skill.create.m.Name
    {
        en = "137. Chain Net"
        es = "137. Red en cadena"
    }
    // context: sbq30_chainnet_skill.create.m.Description
    {
        en = "Throw a net that chains between nearby enemies, entangling up to three targets.\n[color=#8f1e1e]Requirements:[/color] Throwing Net"
        es = "Lanza una red que se encadena entre enemigos cercanos y atrapa hasta a tres objetivos.\n[color=#8f1e1e]Requisitos:[/color] Red arrojadiza"
    }
    // en = "Has a range of <v:int_tag> tiles"
    // en base_es
    // context: sbq30_chainnet_skill.getTooltip.ret.extend().text
    {
        en = "Throwing Mastery: +1 Range, -25% Fatigue cost"
        es = "Dominio de Armas arrojadizas: +1 de alcance, -25% al coste de Fatiga"
    }
    // FILE: scripts\skills\actives\sbq3p_shieldf_skill.nut
    // context: sbq3p_shieldf_skill.create.m.Name
    {
        en = "110. Shield of Faith (passive)"
        es = "110. Escudo de fe (pasiva)"
    }
    // context: sbq3p_shieldf_skill.create.m.Description
    {
        en = "When equipped with a Shield : +25 Max Fatigue +10 Bravery (This effect is doubled when it is a named or legendary shield)"
        es = "Con un escudo equipado: +25 de Fatiga máxima, +10 de Resolución (este efecto se duplica si el escudo es de renombre o legendario)"
    }
    // FILE: scripts\skills\actives\sbq4_dragonkick_skill.nut
    // context: sbq4_dragonkick_skill.create.m.Name
    {
        en = "111. Dragon Tooth Kick"
        es = "111. Patada de diente de dragón"
    }
    // context: sbq4_dragonkick_skill.create.m.Description
    {
        en = "Jumps towards a target 2 tiles away and strikes with a powerful flying kick. When hit, the target is knocked back."
        es = "Salta hacia un objetivo a 2 casillas y lo golpea con una potente patada voladora. Si acierta, el objetivo retrocede."
    }
    // context: sbq4_dragonkick_skill.getTooltip.ret.push().text
    {
        en = "When you have Kick(37) skill : This skill will be strengthened"
        es = "Si tienes la habilidad Patada (37): esta habilidad se potencia"
    }
    // en = "Moves the user next to the target, ignoring Zone of Control"
    // en base_es
    // en = "<actor:str_tag> lunges and is repelled"
    // en base_es
    // context: sbq4_dragonkick_skill.onUpdate.m.Name
    {
        en = "111. 화룡각"
        es = "111. Patada de dragón de fuego"
    }
    // context: sbq4_dragonkick_skill.onUpdate.m.Name
    {
        en = "111. 용아각"
        es = "111. Patada de diente de dragón"
    }
    // FILE: scripts\skills\actives\sbq5_wrath_skill.nut
    // context: sbq5_wrath_skill.create.m.Name
    {
        en = "112. Wrath of Davkul"
        es = "112. Ira de Davkul"
    }
    // context: sbq5_wrath_skill.create.m.Description
    {
        en = "Apply the Pain effect to all enemies on the next turn. After casting the skill, you will be unable to act for 2 turns. This skill can only be used while engaged in melee with an enemy. \n[color=#8f1e1e]Requirements:[/color] 299 Crowns"
        es = "Aplica el efecto Dolor a todos los enemigos en el siguiente turno. Tras lanzar la habilidad, no podrás actuar durante 2 turnos. Esta habilidad solo puede usarse estando trabado en cuerpo a cuerpo con un enemigo. \n[color=#8f1e1e]Requisitos:[/color] 299 coronas"
    }
    // context: sbq5_wrath_skill.getTooltip.ret.push().text
    {
        en = "10-50 health lost at the start of the next turn. This effect cannot cause death."
        es = "Pierde entre 10 y 50 puntos de vida al comienzo del siguiente turno. Este efecto no puede causar la muerte."
    }
    // context: sbq5_wrath_skill.getTooltip.ret.push().text
    {
        en = "Pain: Lose 10-50 health at the start of its next turn. This effect is classified as bleeding, but does not cause death."
        es = "Dolor: pierde entre 10 y 50 puntos de vida al comienzo de su siguiente turno. Este efecto cuenta como sangrado, pero no causa la muerte."
    }
    // context: sbq5_wrath_skill.getTooltip.ret.push().text
    {
        // text = "[color=" + this.Const.UI.Color.NegativeValue + "]This skill can only be used while engaged in melee.[/color]"
        mode = "pattern"
        en = "[color=<color:str>]This skill can only be used while engaged in melee.[/color]"
        es = "[color=<color>]Esta habilidad solo puede usarse estando trabado en cuerpo a cuerpo.[/color]"
    }
    // context: sbq5_wrath_skill.onTurnStart.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(actor) + " successfully casts the spell and activates its effect.");
        mode = "pattern"
        en = "<actor:str> successfully casts the spell and activates its effect."
        es = "<actor> lanza el hechizo con éxito y activa su efecto."
    }
    // context: sbq5_wrath_skill.onTurnStart.effect.m.Name
    {
        // effect.m.Name = "Pain (" + dmg + " Damage)";
        mode = "pattern"
        en = "Pain (<dmg:int> Damage)"
        es = "Dolor (<dmg> de daño)"
    }
    // FILE: scripts\skills\actives\sbq6_bigfire_skill.nut
    // context: sbq6_bigfire_skill.create.m.Name
    {
        en = "113. Armageddon"
        es = "113. Armagedón"
    }
    // context: sbq6_bigfire_skill.create.m.Description
    {
        en = "Damages all, including self (65% chance to hit). After casting the skill, you will be unable to act for 2 turns. This skill can only be used while engaged in melee.\n[color=#8f1e1e]Requirements:[/color] 299 Crowns"
        es = "Daña a todos, incluido tú mismo (65% de probabilidad de acertar). Tras lanzar la habilidad, no podrás actuar durante 2 turnos. Esta habilidad solo puede usarse estando trabado en cuerpo a cuerpo.\n[color=#8f1e1e]Requisitos:[/color] 299 coronas"
    }
    // context: sbq6_bigfire_skill.create.m.Description
    {
        en = "Damages all, including self (66% chance to hit). After casting the skill, you will be unable to act for 2 turns. This skill can only be used while engaged in melee.\n[color=#8f1e1e]Requirements:[/color] 299 Crowns"
        es = "Daña a todos, incluido tú mismo (66% de probabilidad de acertar). Tras lanzar la habilidad, no podrás actuar durante 2 turnos. Esta habilidad solo puede usarse estando trabado en cuerpo a cuerpo.\n[color=#8f1e1e]Requisitos:[/color] 299 coronas"
    }
    // context: sbq6_bigfire_skill.getTooltip.ret.push().text
    {
        // text = "Damage: [color=" + this.Const.UI.Color.PositiveValue + "]20 ~ 50[/color] (150% damage to armor)"
        mode = "pattern"
        en = "Damage: [color=<color:str>]20 ~ 50[/color] (150% damage to armor)"
        es = "Daño: [color=<color>]20 ~ 50[/color] (150% de daño a la armadura)"
    }
    // context: sbq6_bigfire_skill.getTooltip.ret.push().text
    {
        en = "Resilient (perk) : +50% Damage with this skill and takes no damage"
        es = "Resiliente (ventaja): +50% de daño con esta habilidad y no recibe daño"
    }
    // context: sbq6_bigfire_skill.getTooltip.ret.push().text
    {
        // text = "Can be used [color=#8f1e1e]" + this.m.Skillcharge + "[/color] more times in this battle"
        mode = "pattern"
        en = "Can be used [color=#8f1e1e]<charges:int>[/color] more times in this battle"
        es = "Puede usarse [color=#8f1e1e]<charges>[/color] veces más en esta batalla"
    }
    // FILE: scripts\skills\actives\sbq7_bug_skill.nut
    // context: sbq7_bug_skill.create.m.Name
    {
        en = "114. Swarm of Insects"
        es = "114. Enjambre de insectos"
    }
    // context: sbq7_bug_skill.create.m.Description
    {
        en = "Summons a swarm of insects to weaken the target."
        es = "Invoca un enjambre de insectos para debilitar al objetivo."
    }
    // context: sbq7_bug_skill.getTooltip.ret.push().text
    {
        en = "Target has -50% to Melee Skill, Ranged Skill, Melee Defense, Ranged Defense, and Initiative for 3 turns"
        es = "El objetivo sufre -50% a la Habilidad cuerpo a cuerpo, la Habilidad a distancia, la Defensa cuerpo a cuerpo, la Defensa a distancia y la Iniciativa durante 3 turnos"
    }
    // FILE: scripts\skills\actives\sbq8_uproot_skill.nut
    // context: sbq8_uproot_skill.create.m.Name
    {
        en = "115. Uproot"
        es = "115. Desarraigo"
    }
    // context: sbq8_uproot_skill.create.m.Description
    {
        en = "Massive roots emerge from the ground, damaging only enemies in a straight line and inflicting the Staggered status."
        es = "Enormes raíces emergen del suelo, dañando solo a los enemigos en línea recta e infligiendo el estado Tambaleante."
    }
    // context: sbq8_uproot_skill.create.m.Description
    {
        en = "Massive roots emerge from the ground, damaging three targets in a straight line and inflicting the Staggered status."
        es = "Enormes raíces emergen del suelo, dañando a tres objetivos en línea recta e infligiendo el estado Tambaleante."
    }
    // en = "uproot"
    // context: sbq8_uproot_skill.applyEffectToTarget.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(_user) + " has staggered " + this.Const.UI.getColorizedEntityName(_target) + " for one turn");
        mode = "pattern"
        en = "<user:str> has staggered <target:str> for one turn"
        es = "<user> ha hecho tambalear a <target> durante un turno"
    }
    // FILE: scripts\skills\actives\sbq9_domi_skill.nut
    // context: sbq9_domi_skill.create.m.Name
    {
        en = "116. Battle Domination Aura"
        es = "116. Aura de dominio de la batalla"
    }
    // context: sbq9_domi_skill.create.m.Name
    {
        en = "116. Battle Domination"
        es = "116. Dominio de la batalla"
    }
    // context: sbq9_domi_skill.create.m.Description
    {
        en = "While active, consumes 3 Fatigue at the start of a new round to grant a buff to all allies within 2 tiles for this round, increasing all their stats by +3."
        es = "Mientras está activa, consume 3 de Fatiga al inicio de cada ronda para otorgar durante esa ronda una mejora a todos los aliados a 2 casillas o menos: +3 a todos sus atributos."
    }
    // context: sbq9_domi_skill.onUpdate.m.Name
    {
        en = "116. Battle Domination Aura (Deactivate)"
        es = "116. Aura de dominio de la batalla (desactivar)"
    }
    // context: sbq9_domi_skill.onUpdate.m.Description
    {
        en = "Deactivate this skill."
        es = "Desactiva esta habilidad."
    }
    // context: sbq9_domi_skill.onUse._user.removeSprite()
    // en = "sbq8_domi"  // nombre de sprite
    // context: sbq9_domi_skill.create.m.Description
    {
        en = "Applies a negative effect to enemies with specific states on the battlefield, reducing damage dealt by 30% and increasing damage received by 30%."
        es = "Aplica un efecto negativo a los enemigos del campo de batalla que estén en ciertos estados: el daño que infligen se reduce un 30% y el que reciben aumenta un 30%."
    }
    // context: sbq9_domi_skill.getTooltip.ret.push().text
    {
        en = "Targets enemies in the following states: Staggered, Distracted, Expose Weakness, Spent fatigue greater than 50%"
        es = "Afecta a los enemigos en los estados siguientes: Tambaleante, Distraído, Debilidad expuesta, fatiga gastada superior al 50%"
    }
    // FILE: scripts\skills\actives\xxitem_arcanespearaa_skill.nut
    // context: xxitem_arcanespearaa_skill.create.m.Name
    {
        en = "Arcane Bolts"
        es = "Proyectiles arcanos"
    }
    // context: xxitem_arcanespearaa_skill.create.m.Description
    {
        en = "Fires multiple projectiles filled with arcane energy to attack enemies at a target location."
        es = "Dispara varios proyectiles cargados de energía arcana para atacar a los enemigos de la zona objetivo."
    }
    // context: xxitem_arcanespearaa_skill.create.m.Description
    {
        en = "Fires multiple projectiles filled with arcane energy to attack enemies at a target location. Projectiles can be blocked by obstacles."
        es = "Dispara varios proyectiles cargados de energía arcana para atacar a los enemigos de la zona objetivo. Los obstáculos pueden bloquear los proyectiles."
    }
    // context: xxitem_arcanespearaa_skill.getTooltip.ret.push().text
    {
        en = "-1% per tile of distance"
        es = "-1% por casilla de distancia"
    }
    // context: xxitem_arcanespearaa_skill.getTooltip.ret.push().text
    {
        en = "Has 5% chance to hit, and -1% per tile of distance"
        es = "Tiene un 5% de probabilidad de acertar, y -1% por casilla de distancia"
    }
    // context: xxitem_arcanespearaa_skill.getTooltip.ret.push().text
    {
        en = "Attacks 5 times against random targets in the area. Can attack multiple times on one target"
        es = "Ataca 5 veces a objetivos aleatorios de la zona. Puede atacar varias veces al mismo objetivo"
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
        es = "Ataca al enemigo con un potente golpe sin armas."
    }
    // en = "Pummeled to death"
    // en base_es
    // context: xxitem_cestusaa_skill.getTooltip.ret.extend().text
    {
        en = "When attacking the head : Daze, Stun"
        es = "Al atacar la cabeza: atonta, aturde"
    }
    // en = "<user:str_tag> struck a hit that leaves <targetentity:str_tag> dazed"
    // en base_es
    // context: xxitem_cestusaa_skill.onTargetHit.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(user) + " has stunned " + this.Const.UI.getColorizedEntityName(_targetEntity) + " for one turn");
        mode = "pattern"
        en = "<user:str> has stunned <target:str> for one turn"
        es = "<user> ha aturdido a <target> durante un turno"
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
        es = "Realiza un ritual de muerte que mata al objetivo al instante."
    }
    // context: xxitem_deadbookaa_skill.getTooltip.ret.push().text
    {
        en = "Instantly kill when used against a target with less than 120 health"
        es = "Mata al instante si se usa contra un objetivo con menos de 120 puntos de vida"
    }
    // context: xxitem_deadbookaa_skill.getTooltip.ret.push().text
    {
        en = "Instantly kill when used against a target with less than 100 health"
        es = "Mata al instante si se usa contra un objetivo con menos de 100 puntos de vida"
    }
    // context: xxitem_deadbookaa_skill.getTooltip.ret.push().text
    {
        // text = "You can use [color=" + this.Const.UI.Color.PositiveValue + "]1[/color] time per battle"
        mode = "pattern"
        en = "You can use [color=<color:str>]1[/color] time per battle"
        es = "Puedes usarla [color=<color>]1[/color] vez por batalla"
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
        es = "Ataca al objetivo con un tajo despiadado."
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
        es = "Blande el arma en un amplio arco que golpea tres casillas adyacentes en sentido antihorario. El objetivo alcanzado puede retroceder."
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
        es = "Una potente estocada."
    }
    // context: xxitem_heavylanceaa_skill.getTooltip.ret.push().text
    {
        en = "+50 Damage"
        es = "+50 de daño"
    }
    // context: xxitem_heavylanceaa_skill.getTooltip.ret.push().text
    {
        en = "+30 Damage, +5% Chance to Hit"
        es = "+30 de daño, +5% de probabilidad de acertar"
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
        es = "Carga contra un objetivo y le causa daño. Esta habilidad se potencia estando montado."
    }
    // context: xxitem_heavylancebb_skill.getTooltip.ret.push().text
    {
        en = "+100 Damage"
        es = "+100 de daño"
    }
    // context: xxitem_heavylancebb_skill.getTooltip.ret.push().text
    {
        en = "+60 Damage"
        es = "+60 de daño"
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
        es = "Sal de una zona de control sin provocar ataques gratuitos."
    }
    // context: xxitem_horseaa_skill.getTooltip.ret.push().text
    {
        en = "Cooldown: 1 turn"
        es = "Enfriamiento: 1 turno"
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
        es = "Puñalada y tajo rápidos y veloces. Ataca dos veces."
    }
    // context: xxitem_kataraa_skill.getTooltip.ret.push().text
    {
        en = "When hitting the head: 15 Piercing damage"
        es = "Al golpear la cabeza: 15 de daño perforante"
    }
    // context: xxitem_kataraa_skill.getTooltip.ret.push().text
    {
        en = "Dagger mastery effect: +8% hit chance, -8 skill fatigue"
        es = "Efecto de dominio de dagas: +8% de probabilidad de acertar, -8 de fatiga de la habilidad"
    }
    // FILE: scripts\skills\actives\xxitem_katarbb_skill.nut
    // en = "Riposte"
    // en base_es
    // en = "Prepare to immediately counter-attack any opponent that attempts to attack in melee and misses."
    // en base_es
    // context: xxitem_katarbb_skill.getTooltip.ret.push().text
    {
        en = "+20% Damage on Riposte"
        es = "+20% de daño en Contraataque"
    }
    // context: xxitem_katarbb_skill.getTooltip.ret.push().text
    {
        en = "+30% Damage on Riposte"
        es = "+30% de daño en Contraataque"
    }
    // context: xxitem_katarbb_skill.getTooltip.ret.push().text
    {
        en = "Dagger mastery effect: +20% Hit Chance on Riposte, -8 skill fatigue"
        es = "Efecto de dominio de dagas: +20% de probabilidad de acertar con Contraataque, -8 de fatiga de la habilidad"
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
        es = "Ataca dos veces con el arma principal.\n[color=#8f1e1e]Requisitos:[/color] arma cuerpo a cuerpo de una mano (algunas armas excluidas)"
    }
    // en = "Cut down"
    // en base_es
    // context: xxitem_leftsaa_skill.getTooltip.ret.push().text
    {
        // text = "[color=" + this.Const.UI.Color.NegativeValue + "]-5%[/color] Hit Chance"
        mode = "pattern"
        en = "[color=<color:str>]-5%[/color] Hit Chance"
        es = "[color=<color>]-5%[/color] de probabilidad de acertar"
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
        es = "Un ataque de fuerza arcana que inflige fatiga adicional con cada acierto."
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
        es = "Lanzar esta habilidad sobre ti mismo descarta el mantelete que llevas equipado."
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
        es = "Golpea al enemigo con una bola de hierro atada a una cuerda. Golpear la cabeza tiene un efecto adicional."
    }
    // en = "Smashed"
    // en base_es
    // context: xxitem_meteoraa_skill.getTooltip.ret.push().text
    {
        en = "When hitting the head: 30 Piercing Damage, Daze"
        es = "Al golpear la cabeza: 30 de daño perforante, atonta"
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
        es = "Dispara energía mágica al objetivo. El objetivo alcanzado queda con sus debilidades expuestas, lo que reduce su defensa cuerpo a cuerpo y a distancia en 10 durante 3 turnos."
    }
    // context: xxitem_mstaffaa_skill.getTooltip.ret.push().text
    {
        en = "+25% Additional hit chance, -70% damage if within 1 tile, Ignores obstacles and only attacks selected target"
        es = "+25% de probabilidad adicional de acertar, -70% de daño si el objetivo está a 1 casilla, ignora los obstáculos y solo ataca al objetivo seleccionado"
    }
    // context: xxitem_mstaffaa_skill.getTooltip.ret.push().text
    {
        en = "+25% Additional hit chance, -1% Hit chance per distance tile, Ignores obstacles and only attacks selected target."
        es = "+25% de probabilidad adicional de acertar, -1% de probabilidad de acertar por casilla de distancia, ignora los obstáculos y solo ataca al objetivo seleccionado."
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
        en = "<actor:str> drinks phoenix potion"
        es = "<actor> bebe una poción de fénix"
    }
    // FILE: scripts\skills\actives\xxitem_reputation_skill.nut
    // context: xxitem_reputation_skill.getDescription
    {
        en = "When your reputation was Dreaded(0-9): All stats +15 in night battles"
        es = "Si tu reputación es «Temido» (0-9): +15 a todos los atributos en batallas nocturnas"
    }
    // context: xxitem_reputation_skill.getDescription
    {
        en = "When your reputation was 'Dreaded' : All stats +15 in night battles"
        es = "Si tu reputación es «Temido»: todos los atributos +15 en batallas nocturnas"
    }
    // context: xxitem_reputation_skill.getDescription
    {
        en = "When your reputation was Saintly(90-100): All stats +7 in day battles"
        es = "Si tu reputación es «Santo» (90-100): +7 a todos los atributos en batallas diurnas"
    }
    // context: xxitem_reputation_skill.getDescription
    {
        en = "When your reputation was 'Saintly' : All stats +7 in day battles"
        es = "Si tu reputación es «Santo»: todos los atributos +7 en batallas diurnas"
    }
    // context: xxitem_reputation_skill.getDescription
    {
        // return "When your reputation was Dreaded(0-9): All stats +15 in night battles\n\nWhen your reputation was Saintly(90-100): All stats +7 in day battles\n\nCurrent reputation score: " + this.World.Assets.getMoralReputation();
        mode = "pattern"
        en = "When your reputation was Dreaded(0-9): All stats +15 in night battles\n\nWhen your reputation was Saintly(90-100): All stats +7 in day battles\n\nCurrent reputation score: <score:val>"
        es = "Si tu reputación es «Temido» (0-9): +15 a todos los atributos en batallas nocturnas\n\nSi tu reputación es «Santo» (90-100): +7 a todos los atributos en batallas diurnas\n\nPuntuación de reputación actual: <score>"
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
        es = "Dispara al enemigo desde lejos."
    }
    // context: xxitem_rifleaa_skill.getTooltip.ret.push().text
    {
        en = "+10% chance to hit, -2% per tile of distance, damage penalty within 2 tiles"
        es = "+10% de probabilidad de acertar, -2% por casilla de distancia, penalización al daño a 2 casillas o menos"
    }
    // context: xxitem_rifleaa_skill.getTooltip.ret.push().text
    {
        en = "When hitting the head: 77 Piercing damage"
        es = "Al golpear la cabeza: 77 de daño perforante"
    }
    // context: xxitem_rifleaa_skill.getTooltip.ret.push().text
    {
        en = "Has +10% chance to hit, and -2% per tile of distance.If the distance to the target is less than 3 tiles, the hit chance is greatly reduced."
        es = "Tiene +10% de probabilidad de acertar, y -2% por casilla de distancia. Si la distancia al objetivo es menor de 3 casillas, la probabilidad de acertar se reduce mucho."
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
        es = "Cuando la Habilidad a distancia supera 80: el daño máximo aumenta un 40% de la Habilidad a distancia (máx.: +60)"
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
        es = "Lanza una hoja que causa daño al objetivo."
    }
    // context: xxitem_ringbladebb_skill.getTooltip.ret.push().text
    {
        en = "+5% chance to hit, -10% per tile of distance, -50% damage if within 1 tile"
        es = "+5% de probabilidad de acertar, -10% por casilla de distancia, -50% de daño si el objetivo está a 1 casilla"
    }
    // context: xxitem_ringbladebb_skill.getTooltip.ret.push().text
    {
        en = "Has +5% chance to hit, and -10% per tile of distance"
        es = "Tiene +5% de probabilidad de acertar, y -10% por casilla de distancia"
    }
    // context: xxitem_ringbladebb_skill.getTooltip.ret.push().text
    {
        en = "When melee skill is over 80 : Max damage increases by 40% of melee skill (max : +60)"
        es = "Cuando la Habilidad cuerpo a cuerpo supera 80: el daño máximo aumenta un 40% de la Habilidad cuerpo a cuerpo (máx.: +60)"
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
        es = "Lanza un shuriken a un objetivo. No puede usarse estando trabado en cuerpo a cuerpo."
    }
    // context: xxitem_shurikenaa_skill.getTooltip.ret.push().text
    {
        en = "+20% chance to hit, -10% per tile of distance, -70% damage if within 1 tile"
        es = "+20% de probabilidad de acertar, -10% por casilla de distancia, -70% de daño si el objetivo está a 1 casilla"
    }
    // context: xxitem_shurikenaa_skill.getTooltip.ret.push().text
    {
        // text = "Has [color=" + this.Const.UI.Color.PositiveValue + "]" + ammo + "[/color] shuriken left"
        mode = "pattern"
        en = "Has [color=<color:str>]<ammo:int>[/color] shuriken left"
        es = "Quedan [color=<color>]<ammo>[/color] shuriken"
    }
    // context: xxitem_shurikenaa_skill.getTooltip.ret.push().text
    {
        // text = "[color=" + this.Const.UI.Color.NegativeValue + "]No shuriken left[/color]"
        mode = "pattern"
        en = "[color=<color:str>]No shuriken left[/color]"
        es = "[color=<color>]No quedan shuriken[/color]"
    }
    // context: xxitem_shurikenaa_skill.getTooltip.ret.push().text
    {
        // text = "Has " + (20 + this.m.AdditionalAccuracy) + "% chance to hit, and " + (-10 + this.m.AdditionalHitChance) + "% per tile of distance"
        mode = "pattern"
        en = "Has <hit:int>% chance to hit, and <dist:int>% per tile of distance"
        es = "Tiene <hit>% de probabilidad de acertar, y <dist>% por casilla de distancia"
    }
    // FILE: scripts\skills\actives\xxitem_torch_skill.nut
    // context: xxitem_torch_skill.create.m.Name
    {
        en = "Throw Torch"
        es = "Arrojar antorcha"
    }
    // context: xxitem_torch_skill.create.m.Description
    {
        en = "Throws a torch at the target location. Has a 75% chance to set the area ablaze. Anyone ending their turn inside the burning area will catch fire and take damage - friend and foe alike."
        es = "Lanza una antorcha a la zona objetivo. Tiene un 75% de probabilidad de incendiar la zona. Cualquiera que termine su turno dentro de la zona en llamas prenderá fuego y recibirá daño, sea amigo o enemigo."
    }
    // context: xxitem_torch_skill.create.m.Description
    {
        en = "Throws a torch at the target location. Has a 71% chance to set the area ablaze. Anyone ending their turn inside the burning area will catch fire and take damage - friend and foe alike."
        es = "Lanza una antorcha a la zona objetivo. Tiene un 71% de probabilidad de incendiar la zona. Cualquiera que termine su turno dentro de la zona en llamas prenderá fuego y recibirá daño, sea amigo o enemigo."
    }
    // context: xxitem_torch_skill.getTooltip.ret.push().text
    {
        en = "Ablaze for 2 rounds. Water and snow cannot burn. Burns away existing tile effects like Smoke or Miasma."
        es = "En llamas durante 2 rondas. El agua y la nieve no arden. Consume los efectos de casilla existentes, como Humo o Miasma."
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
        es = "No puede llevar casco ni armadura."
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
        en = "+<n:int> Hitpoints\n"
        es = "+<n> Puntos de vida\n"
    }
    // context: xxzzchaospotion_skill.getTooltip.s1
    {
        // local s1 = "+" + ax.getAsInt("qzst") + " Stamina (Fatigue)\n";
        mode = "pattern"
        en = "+<n:int> Stamina (Fatigue)\n"
        es = "+<n> de Fatiga máxima\n"
    }
    // context: xxzzchaospotion_skill.getTooltip.s2
    {
        // local s2 = "+" + ax.getAsInt("qzbr") + " Bravery\n";
        mode = "pattern"
        en = "+<n:int> Bravery\n"
        es = "+<n> de Resolución\n"
    }
    // context: xxzzchaospotion_skill.getTooltip.s3
    {
        // local s3 = "+" + ax.getAsInt("qzin") + " Initiative\n";
        mode = "pattern"
        en = "+<n:int> Initiative\n"
        es = "+<n> de Iniciativa\n"
    }
    // context: xxzzchaospotion_skill.getTooltip.s4
    {
        // local s4 = "+" + ax.getAsInt("qzms") + " Melee Skill\n";
        mode = "pattern"
        en = "+<n:int> Melee Skill\n"
        es = "+<n> de Habilidad cuerpo a cuerpo\n"
    }
    // context: xxzzchaospotion_skill.getTooltip.s5
    {
        // local s5 = "+" + ax.getAsInt("qzrs") + " Ranged Skill\n";
        mode = "pattern"
        en = "+<n:int> Ranged Skill\n"
        es = "+<n> de Habilidad a distancia\n"
    }
    // context: xxzzchaospotion_skill.getTooltip.s6
    {
        // local s6 = "+" + ax.getAsInt("qzmd") + " Melee Defense\n";
        mode = "pattern"
        en = "+<n:int> Melee Defense\n"
        es = "+<n> de Defensa cuerpo a cuerpo\n"
    }
    // context: xxzzchaospotion_skill.getTooltip.s7
    {
        // local s7 = "+" + ax.getAsInt("qzrd") + " Ranged Defense\n";
        mode = "pattern"
        en = "+<n:int> Ranged Defense\n"
        es = "+<n> de Defensa a distancia\n"
    }
    // context: xxzzchaospotion_skill.getTooltip.s8
    {
        // local s8 = "+" + ax.getAsInt("xxcp8") + "% Melee Damage\n";
        mode = "pattern"
        en = "+<n:int>% Melee Damage\n"
        es = "+<n>% de daño cuerpo a cuerpo\n"
    }
    // context: xxzzchaospotion_skill.getTooltip.s9
    {
        // local s9 = "+" + ax.getAsInt("xxcp9") + "% Ranged Damage\n";
        mode = "pattern"
        en = "+<n:int>% Ranged Damage\n"
        es = "+<n>% de daño a distancia\n"
    }
    // context: xxzzchaospotion_skill.getTooltip.s10
    {
        // local s10 = "+" + ax.getAsInt("xxcp10") + "% Damage\n";
        mode = "pattern"
        en = "+<n:int>% Damage\n"
        es = "+<n>% de daño\n"
    }
    // context: xxzzchaospotion_skill.getTooltip.s11
    {
        // local s11 = "+" + ax.getAsInt("xxcp11") + "% Armor Damage\n";
        mode = "pattern"
        en = "+<n:int>% Armor Damage\n"
        es = "+<n>% de daño a la armadura\n"
    }
    // context: xxzzchaospotion_skill.getTooltip.s12
    {
        // local s12 = "+" + ax.getAsInt("xxcp12") + "% Armor Ignoring Damage\n";
        mode = "pattern"
        en = "+<n:int>% Armor Ignoring Damage\n"
        es = "+<n>% de daño que ignora la armadura\n"
    }
    // context: xxzzchaospotion_skill.getTooltip.s13
    {
        // local s13 = "+" + ax.getAsInt("xxcp13") * 2 + "% Damage on a hit to the head\n";
        mode = "pattern"
        en = "+<n:int>% Damage on a hit to the head\n"
        es = "+<n>% de daño al golpear la cabeza\n"
    }
    // context: xxzzchaospotion_skill.getTooltip.s14
    {
        // local s14 = "+" + ax.getAsInt("xxcp14") + "% Chance to hit the head\n";
        mode = "pattern"
        en = "+<n:int>% Chance to hit the head\n"
        es = "+<n>% de probabilidad de golpear la cabeza\n"
    }
    // context: xxzzchaospotion_skill.getTooltip.s15
    {
        // local s15 = "+" + ax.getAsInt("xxcp15") * 2 + "% Experience Gain\n";
        mode = "pattern"
        en = "+<n:int>% Experience Gain\n"
        es = "+<n>% de ganancia de experiencia\n"
    }
    // context: xxzzchaospotion_skill.getTooltip.text
    {
        en = "Stat Bonus"
        es = "Bonificación de atributos"
    }
    // FILE: scripts\skills\actives\xxzzlimitpotion_skill.nut
    // context: xxzzlimitpotion_skill.create.m.Description
    {
        en = "The max number of skills this character can learn through skill books is 3."
        es = "El número máximo de habilidades que este personaje puede aprender con libros de habilidades es 3."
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
        es = "Los aventureros proceden de razas diversas y son guerreros diestros que se arriesgan y afrontan desafíos por honor, por convicción, por dinero o por la mera emoción de la aventura."
    }
    // context: xxhero_background.create.m.GoodEnding
    {
        en = "%name% retired from %companyname%. After retirement, {Wanting a quiet life, %name% settled in a small village, bought land, built a house, and lived a normal but happy life as hoped. | %name% returned to the life of an adventurer, slaying monsters, finding treasure, and discovering mysterious places, and was remembered as a great adventurer. | %name% gathered like-minded individuals to form a mercenary group, became the leader, earned the respect, and made a name in the world. | %name% became a great teacher to rookie adventurers, built up a reputation, and was eventually elected as the Master of the Adventurer's Guild.}"
        es = "%name% se retiró de %companyname%. Tras retirarse, {deseando una vida tranquila, %name% se asentó en una pequeña aldea, compró tierras, construyó una casa y vivió una vida corriente pero feliz, como esperaba. | %name% volvió a la vida de aventurero, matando monstruos, encontrando tesoros y descubriendo lugares misteriosos, y fue recordado como un gran aventurero. | %name% reunió a gente afín para formar un grupo de mercenarios, se convirtió en su líder, se ganó su respeto y se hizo un nombre en el mundo. | %name% se convirtió en un gran maestro de aventureros novatos, se labró una reputación y al final fue elegido Maestre del Gremio de Aventureros.}"
    }
    // context: xxhero_background.create.m.BadEnding
    {
        en = "%name% retired from %companyname%. {Since then, no one has heard any news about %name% | %name% is believed to have died shortly thereafter from injuries sustained in battle | %name% returned as an adventurer, but is said to have died a miserable death, having done nothing of note.}"
        es = "%name% se retiró de %companyname%. {Desde entonces, nadie ha vuelto a saber nada de %name% | Se cree que %name% murió poco después por las heridas sufridas en batalla | %name% volvió a ser aventurero, pero se dice que tuvo una muerte miserable sin haber hecho nada digno de mención.}"
    }
    // context: xxhero_background.onBuildDescription
    {
        en = "{Adventurers come from all walks of life, seasoned warriors who brave danger and challenge for honor, conviction, gold, or the mere thrill of adventure itself. %fullname% is one such wanderer. | %fullname% has devoted his entire life to seeking legendary treasures and mythical beings in pursuit of wealth and renown. | From delving into deep dungeons to slaying foul beasts, %fullname% is a veteran adventurer who has seen it all. | Rejecting the safety of stone walls, %fullname% has roamed dark ruins and monster infested wastes relying only on his skill and cold steel.} {%name% has cheated death many times while exploring countless ruins, and he is now ready to carve out a new tale within your company. | Having faced all manner of strange entities in dark dungeons, the combat experience of %name% will be a great boon against any threat your company may face. | %name% will follow you to the ends of the world as long as the coin is sufficient, yet his eyes betray an ambition that goes far beyond a mere contract. | For %name%, the life of a mercenary is not so different from that of an adventurer. He knows exactly what must be done on the field of battle.}"
        es = "{Los aventureros vienen de todas partes: guerreros curtidos que desafían el peligro por honor, por convicción, por oro o por la mera emoción de la aventura. %fullname% es uno de esos errantes. | %fullname% ha dedicado toda su vida a buscar tesoros legendarios y seres míticos en pos de riqueza y renombre. | De adentrarse en mazmorras profundas a matar bestias inmundas, %fullname% es un aventurero veterano que lo ha visto todo. | Rechazando la seguridad de los muros de piedra, %fullname% ha vagado por ruinas oscuras y yermos infestados de monstruos confiando solo en su destreza y en el frío acero.} {%name% ha burlado a la muerte muchas veces explorando incontables ruinas, y ahora está listo para forjar una nueva historia en tu compañía. | Tras enfrentarse a toda clase de entidades extrañas en mazmorras oscuras, la experiencia de combate de %name% será una gran ayuda contra cualquier amenaza que tu compañía pueda encontrar. | %name% te seguirá hasta el fin del mundo mientras las monedas alcancen, pero sus ojos delatan una ambición que va mucho más allá de un simple contrato. | Para %name%, la vida de mercenario no es tan distinta de la de aventurero. Sabe exactamente lo que hay que hacer en el campo de batalla.}"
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
        en = "Not much is known about his past, but his combat skills are undoubtedly outstanding. [color=<color:str>](Warning: This character cannot use skill books.)[/color]"
        es = "No se sabe gran cosa de su pasado, pero su destreza en combate es sin duda extraordinaria. [color=<color>](Aviso: este personaje no puede usar libros de habilidades.)[/color]"
    }
    // context: xxherocrimson_background.create.m.GoodEnding
    {
        en = "%name% retired from %companyname%. After retirement, he continued his life as a mercenary and adventurer, gaining fame for his many exploits, and his stories became legendary and passed down to future generations."
        es = "%name% se retiró de %companyname%. Tras retirarse, siguió su vida de mercenario y aventurero, se hizo famoso por sus muchas hazañas, y sus historias se volvieron legendarias y pasaron a las generaciones futuras."
    }
    // context: xxherocrimson_background.create.m.BadEnding
    {
        en = "%name% retired from %companyname%. Since then, no one has heard any news about %name%"
        es = "%name% se retiró de %companyname%. Desde entonces, nadie ha vuelto a saber nada de %name%"
    }
    // context: xxherocrimson_background.getTooltip.text
    {
        // text = "[color=" + this.Const.UI.Color.PositiveValue + "]+1[/color] Action point"
        mode = "pattern"
        en = "[color=<color:str>]+1[/color] Action point"
        es = "[color=<color>]+1[/color] Punto de acción"
    }
    // en = "<v:val_tag> Damage"
    // en base_es
    // context: xxherocrimson_background.getTooltip.text
    {
        // text = "[color=" + this.Const.UI.Color.PositiveValue + "]+10%[/color] Chance to hit head"
        mode = "pattern"
        en = "[color=<color:str>]+10%[/color] Chance to hit head"
        es = "[color=<color>]+10%[/color] de probabilidad de golpear la cabeza"
    }
    // context: xxherocrimson_background.getTooltip.text
    {
        // text = "[color=" + this.Const.UI.Color.PositiveValue + "]+10%[/color] Armor piercing damage"
        mode = "pattern"
        en = "[color=<color:str>]+10%[/color] Armor piercing damage"
        es = "[color=<color>]+10%[/color] de daño que ignora la armadura"
    }
    // context: xxherocrimson_background.getTooltip.text
    {
        // text = "[color=" + this.Const.UI.Color.PositiveValue + "]+10%[/color] Armor Damage"
        mode = "pattern"
        en = "[color=<color:str>]+10%[/color] Armor Damage"
        es = "[color=<color>]+10%[/color] de daño a la armadura"
    }
    // context: xxherocrimson_background.onBuildDescription
    {
        // return "%name% is a reticent man who doesn\'t talk much about himself. His past is unknown, but his combat skills are reliable. [color=" + this.Const.UI.Color.NegativeValue + "](Warning: This character cannot use skill books.)[/color]";
        mode = "pattern"
        en = "%name% is a reticent man who doesn't talk much about himself. His past is unknown, but his combat skills are reliable. [color=<color:str>](Warning: This character cannot use skill books.)[/color]"
        es = "%name% es un hombre reservado que no habla mucho de sí mismo. Su pasado es desconocido, pero su destreza en combate es fiable. [color=<color>](Aviso: este personaje no puede usar libros de habilidades.)[/color]"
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
        en = "To stand against the threats to humanity, Demon Slayers are those who have chosen the path of the half-demon through ancient magic. [color=<color:str>](Warning: This character cannot use skill books.)[/color]"
        es = "Para plantar cara a las amenazas contra la humanidad, los Cazademonios son quienes han elegido el camino del semidemonio mediante magia antigua. [color=<color>](Aviso: este personaje no puede usar libros de habilidades.)[/color]"
    }
    // context: xxherodslayer_background.getTooltip.text
    {
        en = "[color=#135213]+20%[/color] Damage"
        es = "[color=#135213]+20%[/color] de daño"
    }
    // context: xxherodslayer_background.getTooltip.text
    {
        en = "[color=#135213]+2[/color] Vision"
        es = "[color=#135213]+2[/color] de Visión"
    }
    // context: xxherodslayer_background.getTooltip.text
    {
        en = "[color=#135213]+5[/color] Fatigue regeneration per turn"
        es = "[color=#135213]+5[/color] de regeneración de Fatiga por turno"
    }
    // context: xxherodslayer_background.getTooltip.text
    {
        en = "When killing enemy : [color=#135213]2[/color] AP recovery"
        es = "Al matar a un enemigo: recupera [color=#135213]2[/color] Puntos de acción"
    }
    // context: xxherodslayer_background.onBuildDescription
    {
        // return "To stand against the threats to humanity, %name% has chosen the path of the half-demon through ancient magic. [color=" + this.Const.UI.Color.NegativeValue + "](Warning: This character cannot use skill books.)[/color]";
        mode = "pattern"
        en = "To stand against the threats to humanity, %name% has chosen the path of the half-demon through ancient magic. [color=<color:str>](Warning: This character cannot use skill books.)[/color]"
        es = "Para plantar cara a las amenazas contra la humanidad, %name% ha elegido el camino del semidemonio mediante magia antigua. [color=<color>](Aviso: este personaje no puede usar libros de habilidades.)[/color]"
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
        en = "High Elves are the oldest and purest bloodline of ancient elf races. [color=<color:str>](Warning: This character cannot use skill books.)[/color]"
        es = "Los Altos elfos son el linaje más antiguo y puro de las antiguas razas élficas. [color=<color>](Aviso: este personaje no puede usar libros de habilidades.)[/color]"
    }
    // context: xxherohighelf_background.create.m.GoodEnding
    {
        en = "%name% retired from %companyname%. After retirement, she continued her life as a mercenary and adventurer, gaining fame for her many exploits, and her story has become legendary and passed down through generations."
        es = "%name% se retiró de %companyname%. Tras retirarse, siguió viviendo como mercenaria y aventurera, ganó fama por sus muchas hazañas, y su historia se volvió legendaria y pasó de generación en generación."
    }
    // context: xxherohighelf_background.onBuildDescription
    {
        // return "%name% is a High Elf, belonging to the oldest and purest bloodline of the ancient elf races. [color=" + this.Const.UI.Color.NegativeValue + "](Warning: This character cannot use skill books.)[/color]";
        mode = "pattern"
        en = "%name% is a High Elf, belonging to the oldest and purest bloodline of the ancient elf races. [color=<color:str>](Warning: This character cannot use skill books.)[/color]"
        es = "%name% es una Alta elfa, perteneciente al linaje más antiguo y puro de las antiguas razas élficas. [color=<color>](Aviso: este personaje no puede usar libros de habilidades.)[/color]"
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
        en = "Sky Warden is a strong and wise warrior from a forgotten, ancient Avian race. [color=<color:str>](Warning: This character cannot use skill books.)[/color]"
        es = "El Guardián del cielo es un guerrero fuerte y sabio de una raza aviar antigua y olvidada. [color=<color>](Aviso: este personaje no puede usar libros de habilidades.)[/color]"
    }
    // context: xxheroroc_background.onBuildDescription
    {
        // return "%name% is a strong and wise warrior from a forgotten, ancient Avian race. [color=" + this.Const.UI.Color.NegativeValue + "](Warning: This character cannot use skill books.)[/color]";
        mode = "pattern"
        en = "%name% is a strong and wise warrior from a forgotten, ancient Avian race. [color=<color:str>](Warning: This character cannot use skill books.)[/color]"
        es = "%name% es un guerrero fuerte y sabio de una raza aviar antigua y olvidada. [color=<color>](Aviso: este personaje no puede usar libros de habilidades.)[/color]"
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
        en = "People with royal blood usually have high status and great authority. Some royalty sometimes become mercenaries for their own ambition or pleasure. [color=<color:str>](Warning: This character cannot use skill books.)[/color]"
        es = "Quienes llevan sangre real suelen gozar de alta posición y gran autoridad. Algunos miembros de la realeza se hacen mercenarios por ambición o por placer. [color=<color>](Aviso: este personaje no puede usar libros de habilidades.)[/color]"
    }
    // context: xxheroroyal_background.create.m.GoodEnding
    {
        en = "%name% started the succession war by gathering his soldiers based on his experience and mercenary skills acquired from the %companyname%. He eventually seized his goal of the throne by battling and persuading against the great nobles."
        es = "%name% inició la guerra de sucesión reuniendo a sus soldados gracias a la experiencia y las habilidades de mercenario adquiridas en %companyname%. Al final alcanzó su meta, el trono, combatiendo y persuadiendo a los grandes nobles."
    }
    // context: xxheroroyal_background.create.m.BadEnding
    {
        en = "%name% retired from %companyname%. After retiring, he lost his life to an assassin sent by another royal family."
        es = "%name% se retiró de %companyname%. Tras retirarse, perdió la vida a manos de un asesino enviado por otra familia real."
    }
    // context: xxheroroyal_background.getTooltip.text
    {
        // text = "Add [color=" + this.Const.UI.Color.PositiveValue + "]300[/color] crowns when winning a battle"
        mode = "pattern"
        en = "Add [color=<color:str>]300[/color] crowns when winning a battle"
        es = "Añade [color=<color>]300[/color] coronas al ganar una batalla"
    }
    // context: xxheroroyal_background.getTooltip.text
    {
        // text = "Get [color=" + this.Const.UI.Color.PositiveValue + "]20[/color] crowns when killing humans"
        mode = "pattern"
        en = "Get [color=<color:str>]20[/color] crowns when killing humans"
        es = "Obtiene [color=<color>]20[/color] coronas al matar humanos"
    }
    // context: xxheroroyal_background.getTooltip.text
    {
        en = "[color=#8f1e1e]Handicap:[/color] Ranged skills are always 0. Attacking a target at a distance of 2 tiles or more will always miss"
        es = "[color=#8f1e1e]Desventaja:[/color] la Habilidad a distancia siempre es 0. Atacar a un objetivo a 2 casillas o más siempre falla"
    }
    // context: xxheroroyal_background.getTooltip.text
    {
        en = "[color=#8f1e1e]When this character dies:[/color] Player will lose 10,000 crowns as a penalty and their reputation with a random noble house will decrease"
        es = "[color=#8f1e1e]Cuando este personaje muere:[/color] el jugador pierde 10.000 coronas como penalización y su reputación con una casa noble aleatoria disminuye"
    }
    // context: xxheroroyal_background.onBuildDescription
    {
        // return "%name% is a member of the royal family, descended from a noble bloodline. [color=" + this.Const.UI.Color.NegativeValue + "](Warning: This character cannot use skill books.)[/color]";
        mode = "pattern"
        en = "%name% is a member of the royal family, descended from a noble bloodline. [color=<color:str>](Warning: This character cannot use skill books.)[/color]"
        es = "%name% es miembro de la familia real, descendiente de un linaje noble. [color=<color>](Aviso: este personaje no puede usar libros de habilidades.)[/color]"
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
        es = "Adentrarse en la vida de mercenaria siendo mujer no es poca cosa. El campo de batalla no entiende de géneros, y es un lugar que muestra sus filos más crueles a quienes considera débiles."
    }
    // context: xxi_female_background.create.m.GoodEnding
    {
        en = "%name% retired from %companyname%. After retirement, she settled in a small town. It is said that there she returned to the life of an ordinary woman and lived happily."
        es = "%name% se retiró de %companyname%. Tras retirarse, se estableció en un pueblo pequeño. Se dice que allí volvió a la vida de una mujer corriente y vivió feliz."
    }
    // context: xxi_female_background.onBuildDescription
    {
        en = "{Stepping into the life of a mercenary as a woman is no simple feat. The battlefield knows no gender, and it is a place that bares its most cruel edges to those it deems weak. | The battlefield was never a place meant for an ordinary woman, yet the harshness of the world has forced them to wear heavy chainmail instead of soft garments. | Leaving behind the quiet life of a village for the front lines, the steps of a woman are heavy yet firm. For one who abandoned a peaceful life, all that remains is a struggle for survival that she must prove through her own strength alone.} {%name% has already thrown the dice with her life as the stake. Will she become a formidable warrior, or meet a wretched end amidst the mockery of her enemies? | %name% can no longer remain a fragile being waiting for the protection of others. She must face enemies who seek her life by day, and she must remain wary even of her own comrades and their greedy glares by night. | %name% knows well that this path may lead only to a grave. However, her eyes hold a will for survival that is far more powerful than any fear. | There is no place for %name% to return to now. The only way to silence those who mock her is to prove her worth on the field of battle.}"
        es = "{Adentrarse en la vida de mercenaria siendo mujer no es poca cosa. El campo de batalla no entiende de géneros, y es un lugar que muestra sus filos más crueles a quienes considera débiles. | El campo de batalla nunca fue un lugar hecho para una mujer corriente, pero la dureza del mundo las ha obligado a vestir pesadas cotas de malla en vez de ropas suaves. | Al dejar atrás la vida tranquila de la aldea por el frente de batalla, los pasos de una mujer son pesados pero firmes. Para quien abandonó una vida en paz, solo queda una lucha por la supervivencia que debe demostrar únicamente con su propia fuerza.} {%name% ya ha echado los dados con su vida como apuesta. ¿Se convertirá en una guerrera formidable, o hallará un final miserable entre las burlas de sus enemigos? | %name% ya no puede seguir siendo un ser frágil que espera la protección de otros. De día debe enfrentarse a enemigos que buscan su vida, y de noche debe estar alerta incluso ante sus propios camaradas y sus miradas codiciosas. | %name% sabe bien que este camino quizá solo conduzca a una tumba. Sin embargo, en sus ojos hay una voluntad de sobrevivir mucho más poderosa que cualquier miedo. | Ya no hay lugar al que %name% pueda volver. La única forma de acallar a quienes se burlan de ella es demostrar su valía en el campo de batalla.}"
    }
    // FILE: scripts\skills\effects\ai_anti_effect.nut
    // context: ai_anti_effect.create.m.Name
    {
        en = "Immune to Poison and Bleeding"
        es = "Inmune al Veneno y al Sangrado"
    }
    // context: ai_anti_effect.getDescription
    {
        // return "This character is immune to any kind of poison and bleeding for another [color=" + this.Const.UI.Color.NegativeValue + "]" + this.m.TurnsLeft + "[/color] turn(s).";
        mode = "pattern"
        en = "This character is immune to any kind of poison and bleeding for another [color=<color:str>]<turns:int>[/color] turn(s)."
        es = "Este personaje es inmune a cualquier tipo de veneno y sangrado durante [color=<color>]<turns>[/color] turnos más."
    }
    // FILE: scripts\skills\effects\ai_confuse_effect.nut
    // context: ai_confuse_effect.create.m.Name
    {
        en = "Confused"
        es = "Confundido"
    }
    // context: ai_confuse_effect.getDescription
    {
        // return "This character is confused. Lasts for [color=" + this.Const.UI.Color.NegativeValue + "]" + this.m.TurnsLeft + "[/color] turn(s).";
        mode = "pattern"
        en = "This character is confused. Lasts for [color=<color:str>]<turns:int>[/color] turn(s)."
        es = "Este personaje está confundido. Dura [color=<color>]<turns>[/color] turno(s)."
    }
    // en = "<v:val_tag> Melee Skill"
    // en base_es
    // en = "<v:val_tag> Ranged Skill"
    // en base_es
    // en = "<v:val_tag> Melee Defense"
    // en base_es
    // en = "<v:val_tag> Ranged Defense"
    // en base_es
    // en = "<v:int_tag> Fatigue Recovery per turn"
    // en base_es
    // FILE: scripts\skills\effects\ai_ddebuff_effect.nut
    // context: ai_ddebuff_effect.create.m.Name
    {
        en = "Infinite and Endless Debuff"
        es = "Penalización infinita e interminable"
    }
    // context: ai_ddebuff_effect.create.m.Description
    {
        en = "This character takes more damage from enemies and has a reduced chance to hit and dodge."
        es = "Este personaje recibe más daño de los enemigos y tiene menos probabilidad de acertar y de esquivar."
    }
    // en = "<name:str> (x<n:int>)"
    // en base_es
    // context: ai_ddebuff_effect.getTooltip.text
    {
        // text = "[color=" + this.Const.UI.Color.NegativeValue + "]-" + this.m.Count * 1 + "[/color] Melee and Ranged Skill"
        mode = "pattern"
        en = "[color=<color:str>]-<count:int>[/color] Melee and Ranged Skill"
        es = "[color=<color>]-<count>[/color] de Habilidad cuerpo a cuerpo y a distancia"
    }
    // context: ai_ddebuff_effect.getTooltip.text
    {
        // text = "[color=" + this.Const.UI.Color.NegativeValue + "]-" + this.m.Count * 1 + "[/color] Melee and Ranged Defense"
        mode = "pattern"
        en = "[color=<color:str>]-<count:int>[/color] Melee and Ranged Defense"
        es = "[color=<color>]-<count>[/color] de Defensa cuerpo a cuerpo y a distancia"
    }
    // context: ai_ddebuff_effect.getTooltip.text
    {
        // text = "[color=" + this.Const.UI.Color.NegativeValue + "]" + this.m.Count * 0.01 * 100 + "%[/color] More Damage Taken"
        // Color, cifra y `%` en una captura :val_tag. Un `[color=<c:str>]` al principio deja la regla con la clave
        // «[color=», que ninguna cadena produce, y con un `%` literal tras :val la captura se lo come y no casa.
        mode = "pattern"
        en = "<pct:val_tag> More Damage Taken"
        es = "<pct> más de daño recibido"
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
        es = "Este personaje está mortalmente herido"
    }
    // context: ai_mortalwound_effect.getTooltip.text
    {
        // text = "[color=" + this.Const.UI.Color.NegativeValue + "]-99%[/color] All stats except health. Unable to act"
        mode = "pattern"
        en = "[color=<color:str>]-99%[/color] All stats except health. Unable to act"
        es = "[color=<color>]-99%[/color] a todos los atributos salvo la salud. No puede actuar"
    }
    // FILE: scripts\skills\effects\ai_ogre_effect.nut
    // context: ai_ogre_effect.create.m.Name
    {
        // this.m.Name = "Ogre Disease (" + this.m.Damage + " Stack)";
        mode = "pattern"
        en = "Ogre Disease (<dmg:int> Stack)"
        es = "Enfermedad de ogro (<dmg> acumulaciones)"
    }
    // context: ai_ogre_effect.create.m.KilledString
    {
        en = "Died from ogre disease"
        es = "Murió de enfermedad de ogro"
    }
    // context: ai_ogre_effect.getDescription
    {
        en = "At 5 or more stacks, deals 7 damage per stack at turn end. Removed if The Ogre is not within 4 tiles."
        es = "Con 5 o más acumulaciones, inflige 7 de daño por acumulación al final del turno. Desaparece si no hay ningún Ogro a 4 casillas o menos."
    }
    // context: ai_ogre_effect.getDescription
    {
        // return "This character loses [color=" + this.Const.UI.Color.NegativeValue + "]" + this.m.Damage + "[/color] hitpoints at the end of each turn. This effect will disappear at the end of the turn if there are no Ogre within 3 tiles nearby.";
        mode = "pattern"
        en = "This character loses [color=<color:str>]<dmg:int>[/color] hitpoints at the end of each turn. This effect will disappear at the end of the turn if there are no Ogre within 3 tiles nearby."
        es = "Este personaje pierde [color=<color>]<dmg>[/color] puntos de vida al final de cada turno. Este efecto desaparecerá al final del turno si no hay ningún Ogro a 3 casillas o menos."
    }
    // FILE: scripts\skills\effects\ai_pain_effect.nut
    // context: ai_pain_effect.setDamage.m.Name
    // en = "<this.m.Name> (<_d> Damage)"  // mismo patrón que otro par: Pain (<dmg:int> Damage)
    // context: ai_pain_effect.create.m.Name
    {
        en = "Pain"
        es = "Dolor"
    }
    // context: ai_pain_effect.getDescription
    {
        // return "This character will lose [color=" + this.Const.UI.Color.NegativeValue + "]" + this.m.Damage + "[/color] hitpoints at the start of next turn. (non-lethal, counts as bleeding)";
        mode = "pattern"
        en = "This character will lose [color=<color:str>]<dmg:int>[/color] hitpoints at the start of next turn. (non-lethal, counts as bleeding)"
        es = "Este personaje perderá [color=<color>]<dmg>[/color] puntos de vida al inicio del próximo turno. (no letal, cuenta como sangrado)"
    }
    // context: ai_pain_effect.getDescription
    {
        // return "This character will lose [color=" + this.Const.UI.Color.NegativeValue + "]" + this.m.Damage + "[/color] hitpoints at the start of next turn. This effect is classified as bleeding, but does not cause death.";
        mode = "pattern"
        en = "This character will lose [color=<color:str>]<dmg:int>[/color] hitpoints at the start of next turn. This effect is classified as bleeding, but does not cause death."
        es = "Este personaje perderá [color=<color>]<dmg>[/color] puntos de vida al inicio del próximo turno. Este efecto se clasifica como sangrado, pero no causa la muerte."
    }
    // context: ai_pain_effect.onNewRound.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(actor) + " lost " + dmg + " health due to the pain effect.");
        mode = "pattern"
        en = "<name:str> lost <dmg:int> health due to the pain effect."
        es = "<name> perdió <dmg> de salud por el efecto de dolor."
    }
    // context: ai_pain_effect.onNewRound.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(actor) + " lost " + dmg + " health due to the pain effect. (Resistance effects have been applied)");
        mode = "pattern"
        en = "<name:str> lost <dmg:int> health due to the pain effect. (Resistance effects have been applied)"
        es = "<name> perdió <dmg> de salud por el efecto de dolor. (Se han aplicado los efectos de resistencia)"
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
        es = "Contraataca al esquivar un ataque cuerpo a cuerpo. Aunque reciba el golpe, contraatacará una vez."
    }
    // FILE: scripts\skills\effects\ai_riposte_katar_effect.nut
    // context: ai_riposte_katar_effect.getDescription
    {
        en = "This character is prepared to immediately counter-attack on any failed attempt to attack him in melee. Bonus damage on Riposte."
        es = "Este personaje está preparado para contraatacar inmediatamente ante cualquier intento fallido de atacarlo cuerpo a cuerpo. Daño extra en el Contraataque."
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
        en = "Limited Life (<turns:int> turn)"
        es = "Vida limitada (<turns> turnos)"
    }
    // context: ai_selfkill_effect.getDescription
    {
        // return "This character dies after [color=" + this.Const.UI.Color.NegativeValue + "]" + this.m.TurnsLeft + "[/color] turn(s).";
        mode = "pattern"
        en = "This character dies after [color=<color:str>]<turns:int>[/color] turn(s)."
        es = "Este personaje muere tras [color=<color>]<turns>[/color] turnos."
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
        en = "This character is soaked. It will last for [color=<color:str>]<turns:int>[/color] more turn(s)."
        es = "Este personaje está empapado. Durará [color=<color>]<turns>[/color] turnos más."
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
        en = "This character cannot act for [color=<color:str>]<turns:int>[/color] turn(s)."
        es = "Este personaje no puede actuar durante [color=<color>]<turns>[/color] turnos."
    }
    // FILE: scripts\skills\effects\ai_weak_effect.nut
    // context: ai_weak_effect.create.m.Name
    {
        // this.m.Name = "Expose Weakness (" + this.m.Count + " Stack)";
        mode = "pattern"
        en = "Expose Weakness (<count:int> Stack)"
        es = "Debilidad expuesta (<count> acumulaciones)"
    }
    // context: ai_weak_effect.getDescription
    {
        // return "This character has reduced melee and ranged defense for [color=" + this.Const.UI.Color.NegativeValue + "]" + this.m.TurnsLeft + "[/color] turn(s).";
        mode = "pattern"
        en = "This character has reduced melee and ranged defense for [color=<color:str>]<turns:int>[/color] turn(s)."
        es = "Este personaje tiene reducida la Defensa cuerpo a cuerpo y a distancia durante [color=<color>]<turns>[/color] turnos."
    }
    // context: ai_weak_effect.getTooltip.text
    {
        // text = "[color=" + this.Const.UI.Color.NegativeValue + "]-" + this.Math.maxf(1, 1 * this.m.Count) + "[/color] Melee and Ranged Defense"
        mode = "pattern"
        en = "[color=<color:str>]-<count:val>[/color] Melee and Ranged Defense"
        es = "[color=<color>]-<count>[/color] de Defensa cuerpo a cuerpo y a distancia"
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
        en = "The next attack will inflict [color=<color:str>]+30%[/color] damage to a single target. If multiple targets are hit, only the first one will receive increased damage. If the attack misses, the effect is wasted."
        es = "El próximo ataque infligirá [color=<color>]+30%[/color] de daño a un único objetivo. Si se golpea a varios objetivos, solo el primero recibirá el daño aumentado. Si el ataque falla, el efecto se desperdicia."
    }
    // FILE: scripts\skills\effects\sb_blessing_effect_b.nut
    // context: sb_blessing_effect_b.create.m.Description
    {
        // this.m.Description = "Take [color=" + this.Const.UI.Color.PositiveValue + "]30%[/color] less damage next time.";
        mode = "pattern"
        en = "Take [color=<color:str>]30%[/color] less damage next time."
        es = "La próxima vez recibe un [color=<color>]30%[/color] menos de daño."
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
        es = "Este personaje se demoniza con una hechicería maligna y obtiene grandes capacidades. Pero pueden ocurrirle cosas terribles después de una batalla."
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
        es = "+15% a todos los atributos. +30% de daño al atacar a enemigos a 1 casilla. Este efecto dura hasta el final de la batalla."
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
        es = "-50% a todos los atributos. Este efecto dura hasta el final de la batalla."
    }
    // FILE: scripts\skills\effects\sb_great_effect.nut
    // context: sb_great_effect.create.m.Name
    {
        en = "Great Awakening"
        es = "Gran despertar"
    }
    // context: sb_great_effect.create.m.Description
    {
        en = "Skill AP cost reduced by half. Once the effect ends, you are confused for 1 turns. (-30% to Skills, Defense, and Initiative)"
        es = "El coste en Puntos de acción de las habilidades se reduce a la mitad. Cuando termina el efecto, quedas confundido durante 1 turno. (-30% de Habilidad, Defensa e Iniciativa)"
    }
    // context: sb_great_effect.create.m.Description
    {
        en = "Skill AP cost reduced by half. Once the effect ends, you cannot take action for 1 turn."
        es = "El coste en Puntos de acción de las habilidades se reduce a la mitad. Cuando termina el efecto, no puedes actuar durante 1 turno."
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
        es = "-5 de Habilidad cuerpo a cuerpo, Habilidad a distancia, Defensa cuerpo a cuerpo y Defensa a distancia"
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
        es = "Este personaje está bajo el efecto de guardia con escudo."
    }
    // context: sb_sguard_effect.getTooltip.text
    {
        en = "99% Less damage taken"
        es = "99% menos de daño recibido"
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
        es = "Este personaje está enredado con una serpiente gigante."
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
        en = "This character is entangled. Each turn, loss of 10-15 hitpoints. (This damage permanently cripples enemies instead of killing them)"
        es = "Este personaje está atrapado. Cada turno pierde 10-15 puntos de vida. (Este daño lisia permanentemente a los enemigos en vez de matarlos)"
    }
    // context: sb_snake_target_effect.create.m.Description
    {
        // this.m.Description = "This character is entangled. Each turn, loss of [color=" + this.Const.UI.Color.NegativeValue + "]10 ~ 15[/color] hitpoints. (This damage permanently cripples enemies instead of killing them)";
        mode = "pattern"
        en = "This character is entangled. Each turn, loss of [color=<color:str>]10 ~ 15[/color] hitpoints. (This damage permanently cripples enemies instead of killing them)"
        es = "Este personaje está atrapado. Cada turno pierde [color=<color>]10 ~ 15[/color] puntos de vida. (Este daño lisia permanentemente a los enemigos en vez de matarlos)"
    }
    // context: sb_snake_target_effect.getTooltip.text
    {
        // text = "[color=" + this.Const.UI.Color.NegativeValue + "]-50%[/color] Melee and Ranged Defense"
        mode = "pattern"
        en = "[color=<color:str>]-50%[/color] Melee and Ranged Defense"
        es = "[color=<color>]-50%[/color] de Defensa cuerpo a cuerpo y a distancia"
    }
    // context: sb_snake_target_effect.getTooltip.text
    {
        // text = "[color=" + this.Const.UI.Color.NegativeValue + "]-50%[/color] Chance to Hit."
        mode = "pattern"
        en = "[color=<color:str>]-50%[/color] Chance to Hit."
        es = "[color=<color>]-50%[/color] de probabilidad de acertar."
    }
    // context: sb_snake_target_effect.getTooltip.text
    {
        // text = "[color=" + this.Const.UI.Color.NegativeValue + "]When attacking an enemy, hit chance decreases by -70%[/color]"
        mode = "pattern"
        en = "[color=<color:str>]When attacking an enemy, hit chance decreases by -70%[/color]"
        es = "[color=<color>]Al atacar a un enemigo, la probabilidad de acertar se reduce en un 70%[/color]"
    }
    // FILE: scripts\skills\effects\sb_unlrage_effect.nut
    // context: sb_unlrage_effect.create.m.Name
    {
        en = "Unleash the Rage"
        es = "Desatar la furia"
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
        es = "Gana una bonificación de +8% de daño por cada lesión temporal y de +25% de daño por cada lesión permanente hasta el final de este combate."
    }
    // FILE: scripts\skills\effects\sbq27_psteed_effect.nut
    // context: sbq27_psteed_effect.onRemoved.actor.removeSprite()
    // en = "psteed"  // nombre de sprite, nunca se muestra
    // FILE: scripts\skills\effects\sbq8_domi_effect.nut
    // context: sbq8_domi_effect.create.m.Name
    {
        en = "Battle Domination Aura"
        es = "Aura de dominio de la batalla"
    }
    // context: sbq8_domi_effect.create.m.Description
    {
        en = "+3 All Stats. (lasts this round)"
        es = "+3 a todos los atributos. (dura esta ronda)"
    }
    // context: sbq8_domi_effect.create.m.Name
    {
        en = "Entrapped"
        es = "Atrapado"
    }
    // context: sbq8_domi_effect.create.m.Description
    {
        en = "Reduces damage dealt by 30% and increases damage received by 30%."
        es = "Reduce el daño infligido un 30% y aumenta el daño recibido un 30%."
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
        es = "Este objeto no funciona con los mods Legends y Reforged."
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
        es = "Este objeto no funciona con el mod Legends."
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
        es = "Arma, Una mano"
    }
    // FILE: scripts\!mods_preload\mod_fantasy_skill_guide.nut
    // context: ::mods_registerMod()
    {
        en = "Fantasy Skillbook"
        es = "Libro de habilidades de fantasía"
    }
    // FILE: scripts\mods\skillbook_config.nut
    // context: ::SkillbookConfig.Title
    {
        en = "Fantasy Skillbook List"
        es = "Lista del libro de habilidades de fantasía"
    }
    // context: ::SkillbookConfig.SearchPlaceholder
    {
        en = "Search skills"
        es = "Buscar habilidades"
    }
    // context: ::SkillbookConfig.SearchPlaceholderOwned
    {
        en = "Search skills or mercenaries"
        es = "Buscar habilidades o mercenarios"
    }
    // context: ::SkillbookConfig.FooterLoading
    {
        en = "Loading skills..."
        es = "Cargando habilidades..."
    }
    // context: ::SkillbookConfig.FooterReady
    {
        en = "Skills: {count}  |  Effects collected: {ok}  |  Failed: {fail}"
        es = "Habilidades: {count}  |  Efectos recopilados: {ok}  |  Fallidos: {fail}"
    }
    // context: ::SkillbookConfig.FooterOwned
    {
        en = "Owned skills: {count}  |  Unique IDs: {owned}"
        es = "Habilidades aprendidas: {count}  |  ID únicos: {owned}"
    }
    // context: ::SkillbookConfig.NoResults
    {
        en = "No matching skills."
        es = "No hay habilidades que coincidan."
    }
    // context: ::SkillbookConfig.BtnAllSkills
    {
        en = "Skill List"
        es = "Lista de habilidades"
    }
    // context: ::SkillbookConfig.BtnOwnedSkills
    {
        en = "Owned Skills"
        es = "Habilidades aprendidas"
    }
    // context: ::SkillbookConfig.OwnedByHeading
    {
        en = "Owned by"
        es = "Aprendida por"
    }
    // context: ::SkillbookConfig.DescHeading
    {
        en = "Description"
        es = "Descripción"
    }
    // context: ::SkillbookConfig.CostHeading
    {
        en = "Basic Info"
        es = "Información básica"
    }
    // context: ::SkillbookConfig.EffectsHeading
    {
        en = "Additional Info"
        es = "Información adicional"
    }
    // context: ::SkillbookConfig.LabelAP
    {
        en = "AP"
        es = "PA"
    }
    // en = "Fatigue"
    // en base_es
    // context: ::SkillbookConfig.LabelRange
    {
        en = "Range"
        es = "Alcance"
    }
    // FILE: scripts\mods\skillbook_connection.nut
    // context: ::SkillbookGuide.collectOwnedSkillIDs.candidateIDs.push()
    // en = "actives.<shortName>"  // identificador de habilidad
    // context: ::SkillbookGuide.toggle.m.JSHandle.asyncCall()
    // en = "toggle"  // nombre de función del JS
    // FILE: scripts\entity\tactical\enemies\xxmob_necromancer.nut
    // context: xxmob_necromancer.onTurnEnd.spawn.m.Name (a mano: FallenHeroTitles[5] del base; el nombre es Wiederganger, que el base deja igual, así que sin :t)
    {
        // spawn.m.Name = spawn.m.Name + " " + this.Const.Strings.FallenHeroTitles[5];
        mode = "pattern"
        en = "<name:str> the Undying"
        es = "<name> el Que no Muere"
    }
    // context: el invocado es siempre zombie_yeoman (Wiederganger); el base tiene la regla "Wiederganger <name:str>", que se prueba antes y deja el título en inglés, así que va también el literal
    {
        en = "Wiederganger the Undying"
        es = "Wiederganger el Que no Muere"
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
    // FILE: scripts\skills\actives\ai_damaged_move.nut
    // context: ai_damaged_move.create.m.Name
    {
        en = "Runaway Steed"
        es = "Montura desbocada"
    }
    // FILE: scripts\skills\actives\ai_punch_subzero.nut
    // context: ai_punch_subzero.create.m.Name
    {
        en = "Frost Blast"
        es = "Ráfaga de escarcha"
    }
    // FILE: scripts\skills\effects\sb_frostblast_effect.nut
    // context: sb_frostblast_effect.create.m.Name
    {
        en = "Chilled (Frost Blast)"
        es = "Enfriado (Ráfaga de escarcha)"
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
        en = "This character is heavily weakened in melee and ranged defense. Cannot act for [color=<color:str>]<turns:int>[/color] turn(s)."
        es = "Este personaje tiene muy debilitadas la Defensa cuerpo a cuerpo y a distancia. No puede actuar durante [color=<color>]<turns>[/color] turnos."
    }
]
::Rosetta.add(rosetta, pairs);
