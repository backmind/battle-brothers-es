if (!("Rosetta" in getroottable())) return;
if (::Hooks.SQClass.ModVersion(::Rosetta.Version) < ::Hooks.SQClass.ModVersion("0.5.0")) return;

local rosetta = {
    mod = {id = "mod_stronghold", version = "2.18.1"}
    author = "..."
    lang = "es"
}
local pairs = [
    // FILE: mod_stronghold\const\stronghold_base_visuals.nut
    // en = "Default"
    // en base_es
    // context: ::Stronghold.VisualsMap["Default"].Author
    {
        en = "Overhype"
        es = "Overhype"
    }
    // context: ::Stronghold.VisualsMap["Luft_Basic"].Name
    {
        en = "Basic Camp"
        es = "Campamento básico"
    }
    // context: ::Stronghold.VisualsMap["Luft_Basic"].Author
    {
        en = "Luftwaffle"
        es = "Luftwaffle"
    }
    // context: ::Stronghold.VisualsMap["Luft_Brigand"].Name
    {
        en = "Brigand Fort"
        es = "Fuerte de bandidos"
    }
    // context: ::Stronghold.VisualsMap["Luft_Fishing"].Name
    {
        en = "Fishing Village"
        es = "Aldea de pescadores"
    }
    // context: ::Stronghold.VisualsMap["Luft_Necro"].Name
    {
        en = "Necromancer's Lair [unfinished]"
        es = "Guarida del nigromante [sin terminar]"
    }
    // FILE: mod_stronghold\const\stronghold_building_defs.nut
    // en = "Alchemist"
    // en base_es
    // en = "An alchemist offering exotic and quite dangerous contraptions for a tidy sum."
    // en base_es
    // en = "Arena"
    // en = "The arena offers an opportunity to earn gold and fame in fights that are to the death, and in front of crowds that cheer for the most gruesome manner in which lives are dispatched."
    // en base_es
    // context: ::Stronghold.BuildingDefs.Arena.Requirements.Text
    {
        en = "Required base size: Stronghold (4/4)."
        es = "Tamaño de base requerido: Bastión (4/4)."
    }
    // context: ::Stronghold.BuildingDefs.Armorsmith.Name
    {
        en = "Armorsmith"
        es = "Armero"
    }
    // en = "This armorer's workshop is the right place to look for well-made and durable protection. Damaged equipment can also be repaired here for a price."
    // en base_es
    // en = "Tavern"
    // en base_es
    // en = "A large tavern filled with patrons from all over the lands, offering beverages, food and a lively atmosphere in which to share news and rumors."
    // en base_es
    // en = "Kennel"
    // en base_es
    // en = "A kennel where strong and fast dogs are bred for war."
    // en base_es
    // en = "Taxidermist"
    // en base_es
    // en = "For the right price, a taxidermist can create useful items from all kinds of trophies you bring him."
    // en base_es
    // en = "Temple"
    // en base_es
    // en = "A refuge from the harsh world outside. You can seek healing here for your wounded and pray for salvation of your eternal soul."
    // en base_es
    // en = "Training Hall"
    // en base_es
    // en = "A meeting point for those of the fighting profession. Have your men train with and learn from experienced fighters here, so you can mold them faster into hardened mercenaries."
    // en base_es
    // en = "Weaponsmith"
    // en base_es
    // en = "A weapon smith's workshop displaying all kinds of well crafted weapons. Damaged equipment can also be repaired here for a price."
    // en base_es
    // en = "Fletcher"
    // en base_es
    // en = "A fletcher offering all kinds of expertly crafted ranged weaponry."
    // en base_es
    // context: ::Stronghold.BuildingDefs.Port.Name
    {
        en = "Port"
        es = "Puerto"
    }
    // en = "A harbor that serves both foreign trading ships and local fishermen. You'll likely be able to book passage by sea to other parts of the continent here."
    // en base_es
    // context: ::Stronghold.BuildingDefs.Port.Requirements.Text
    {
        en = "Live next to the sea."
        es = "Estar junto al mar."
    }
    // en = "Barber"
    // en base_es
    // en = "Customize the appearance of your men at the barber. Have their hair cut and their beards trimmed or buy dubious potions to lose weight."
    // en base_es
    // context: ::Stronghold.BuildingDefs.Crowd.Name
    {
        en = "Recruits"
        es = "Reclutas"
    }
    // context: ::Stronghold.BuildingDefs.Crowd.Description
    {
        en = "Hire more or less promising recruits."
        es = "Contrata reclutas más o menos prometedores."
    }
    // context: ::Stronghold.BuildingDefs.Crowd.Requirements.Text
    {
        en = "Be connected to other settlements via road."
        es = "Estar conectado a otros asentamientos por camino."
    }
    // FILE: mod_stronghold\const\stronghold_faction_defs.nut
    // en = "Goblin Raiders"
    // en base_es
    // context: ::Stronghold.FactionDefs[this.Const.FactionType.Goblins].Description
    {
        en = "A warband of goblins."
        es = "Una banda de guerra de goblins."
    }
    // en = "Barbarians"
    // en base_es
    // en = "A warband of barbarian tribals."
    // en base_es
    // en = "Nomads"
    // en base_es
    // context: ::Stronghold.FactionDefs[this.Const.FactionType.OrientalBandits].Description
    {
        en = "A warband of nomads."
        es = "Una banda de guerra de nómadas."
    }
    // en = "Orc Marauders"
    // en base_es
    // context: ::Stronghold.FactionDefs[this.Const.FactionType.Orcs].Description
    {
        en = "A warband of Orcs."
        es = "Una banda de guerra de orcos."
    }
    // context: ::Stronghold.FactionDefs[this.Const.FactionType.Zombies].Name
    {
        en = "Army of the dead"
        es = "Ejército de los muertos"
    }
    // context: ::Stronghold.FactionDefs[this.Const.FactionType.Zombies].Description
    {
        en = "An army of undead lead by a necromancer."
        es = "Un ejército de no muertos liderado por un nigromante."
    }
    // context: ::Stronghold.FactionDefs[this.Const.FactionType.NobleHouse].Name
    {
        en = "Noble Army"
        es = "Ejército noble"
    }
    // context: ::Stronghold.FactionDefs[this.Const.FactionType.NobleHouse].Description
    {
        en = "An army of noble soldiers."
        es = "Un ejército de soldados de la nobleza."
    }
    // context: ::Stronghold.FactionDefs[this.Const.FactionType.OrientalCityState].Name
    {
        en = "City State Army"
        es = "Ejército de la ciudad-estado"
    }
    // context: ::Stronghold.FactionDefs[this.Const.FactionType.OrientalCityState].Description
    {
        en = "An army of city state soldiers."
        es = "Un ejército de soldados de una ciudad-estado."
    }
    // FILE: mod_stronghold\const\stronghold_location_defs.nut
    // en = "Blast Furnace"
    // en base_es
    // en = "The blast furnace produces the blazing temperatures needed to make the most durable of metal alloys. Handy armorsmiths will use these alloys to create sturdy armor in the nearest settlement."
    // en base_es
    // context: ::Stronghold.LocationDefs.Collector.Name
    // en = "Collector"  // sin par: Legends lo usa para un rasgo de las casas nobles; lo pone stronghold.nut
    // context: ::Stronghold.LocationDefs.Collector.Description
    {
        en = "The collector gathers common and rare substances from plants and creatures for use in crafting."
        es = "El recolector reúne sustancias comunes y raras de plantas y criaturas para usarlas en la fabricación."
    }
    // en = "Gold Mine"
    // en base_es
    // en = "A deep mine build atop a gold ore vein. This rare metal has a tendency to bring out the worst in people."
    // en base_es
    // context: ::Stronghold.LocationDefs.Ore_Smelter.Name
    {
        en = "Ore Smelter"
        es = "Fundición de mineral"
    }
    // en = "The burning hot ore smelters produce high quality metal ingots used by able weapon smiths to create the most sophisticated of arms."
    // en base_es
    // en = "Stone Watchtower"
    // en base_es
    // en = "A stone watchtower occupied by well trained soldiers on guard duty."
    // en base_es
    // context: ::Stronghold.LocationDefs.Militia_Trainingcamp.Name
    {
        en = "Militia Trainingcamp"
        es = "Campo de instrucción de la milicia"
    }
    // en = "A large compound of militia barracks. This camp will turn ordinary peasants into somewhat able soldiers that can defend their home and their loved ones."
    // en base_es
    // context: ::Stronghold.LocationDefs.Troop_Quarters.Name
    {
        en = "Troop Quarters"
        es = "Alojamiento de tropas"
    }
    // context: ::Stronghold.LocationDefs.Troop_Quarters.Description
    {
        en = "A collection of housing units, with space for unwashed mercenaries and their partners for the night."
        es = "Un conjunto de viviendas, con sitio para mercenarios mugrientos y sus acompañantes de una noche."
    }
    // context: ::Stronghold.LocationDefs.Warehouse.Name
    {
        en = "Warehouse"
        es = "Almacén"
    }
    // context: ::Stronghold.LocationDefs.Warehouse.Description
    {
        en = "A big warehouse, used to store various items and construction materials."
        es = "Un gran almacén donde se guardan objetos diversos y materiales de construcción."
    }
    // en = "Wheat Fields"
    // en base_es
    // en = "Golden wheat can be seen glistening in the sun from afar. Many people from the nearby settlement work here, farmhands and daytalers mostly."
    // en base_es
    // en = "Workshop"
    // en base_es
    // en = "The workshop is proficient in making all kinds of tools and other supplies needed to keep carts and machines working."
    // en base_es
    // FILE: mod_stronghold\const\stronghold_settings_defs.nut
    // en = "General"
    // en base_es
    // context: ::Stronghold.SettingsDefs.GeneralSettings.PriceMult.SettingsName
    {
        en = "Global price multiplier"
        es = "Multiplicador global de precios"
    }
    // context: ::Stronghold.SettingsDefs.GeneralSettings.PriceMult.SettingsDescription
    {
        en = "Every other price in Stronghold will be multiplied with this value."
        es = "Todos los demás precios de Stronghold se multiplican por este valor."
    }
    // context: ::Stronghold.SettingsDefs.Buildings.SettingsName
    {
        en = "Buildings"
        es = "Edificios"
    }
    // context: ::Stronghold.SettingsDefs.Buildings.Alchemist.Price.SettingsName
    {
        en = "Price"
        es = "Precio"
    }
    // context: ::Stronghold.SettingsDefs.Buildings.Alchemist.Price.SettingsDescription
    {
        en = "Price in thousands of crowns (multiply by Global price multiplier to get the full value)"
        es = "Precio en miles de coronas (multiplícalo por el Multiplicador global de precios para obtener el valor total)"
    }
    // context: ::Stronghold.SettingsDefs.Buildings.Crowd.SettingsName
    {
        en = "Crowd"
        es = "Reclutas"
    }
    // context: ::Stronghold.SettingsDefs.BaseTiers.SettingsName
    {
        en = "Base Tiers"
        es = "Niveles de base"
    }
    // context: ::Stronghold.SettingsDefs.BaseTiers.SettingsDescription.SettingsName
    {
        en = "Tier 1"
        es = "Nivel 1"
    }
    // context: ::Stronghold.SettingsDefs.BaseTiers.SettingsDescription.BattleCount.SettingsName
    {
        en = "Amount of battles"
        es = "Número de batallas"
    }
    // context: ::Stronghold.SettingsDefs.BaseTiers.SettingsDescription.BattleCount.SettingsDescription
    {
        en = "The amount of battles you will have to fight to build this base."
        es = "El número de batallas que tendrás que librar para construir esta base."
    }
    // context: ::Stronghold.SettingsDefs.BaseTiers.SettingsDescription.MaxAttachedLocations.SettingsName
    {
        en = "Maximum attached locations"
        es = "Máximo de ubicaciones anexas"
    }
    // context: ::Stronghold.SettingsDefs.BaseTiers.SettingsDescription.MaxAttachedLocations.SettingsDescription
    {
        en = "The maximum amount of locations that can be built for this base tier."
        es = "El número máximo de ubicaciones que se pueden construir en este nivel de base."
    }
    // context: ::Stronghold.SettingsDefs.BaseTiers.SettingsDescription.SellPrice.SettingsName
    {
        en = "Sell Price Multiplier"
        es = "Multiplicador del precio de venta"
    }
    // context: ::Stronghold.SettingsDefs.BaseTiers.SettingsDescription.SellPrice.SettingsDescription
    {
        en = "The price multiplier on selling items at this base tier."
        es = "El multiplicador de precio al vender objetos en este nivel de base."
    }
    // context: ::Stronghold.SettingsDefs.BaseTiers.SettingsDescription.EffectRadius.SettingsName
    {
        en = "Effect Radius in tiles"
        es = "Radio de efecto en casillas"
    }
    // context: ::Stronghold.SettingsDefs.BaseTiers.SettingsDescription.EffectRadius.SettingsDescription
    {
        en = "The radius of the white effect circle on the map, which affects things like enemy attacks and location effects."
        es = "El radio del círculo blanco de efecto en el mapa, que influye en cosas como los ataques enemigos y los efectos de las ubicaciones."
    }
    // context: ::Stronghold.SettingsDefs.BaseTiers.SettingsDescription.BuyPrice.SettingsName
    {
        en = "Buy Price Multiplier"
        es = "Multiplicador del precio de compra"
    }
    // context: ::Stronghold.SettingsDefs.BaseTiers.SettingsDescription.BuyPrice.SettingsDescription
    {
        en = "The price multiplier on buying items at this base tier."
        es = "El multiplicador de precio al comprar objetos en este nivel de base."
    }
    // context: ::Stronghold.SettingsDefs.BaseTiers.SettingsDescription.Rarity.SettingsName
    {
        en = "Rarity Multiplier"
        es = "Multiplicador de rareza"
    }
    // context: ::Stronghold.SettingsDefs.BaseTiers.SettingsDescription.Rarity.SettingsDescription
    {
        en = "The 'rarity' multiplier affects how many items will spawn in shops."
        es = "El multiplicador de «rareza» afecta a cuántos objetos aparecerán en las tiendas."
    }
    // context: ::Stronghold.SettingsDefs.BaseTiers.SettingsDescription.MaxBuildings.SettingsName
    {
        en = "Maximum Buildings"
        es = "Máximo de edificios"
    }
    // context: ::Stronghold.SettingsDefs.BaseTiers.SettingsDescription.MaxBuildings.SettingsDescription
    {
        en = "The maximum amount of buildings that can be built for this base tier."
        es = "El número máximo de edificios que se pueden construir en este nivel de base."
    }
    // context: ::Stronghold.SettingsDefs.BaseTiers.SettingsDescription.SettingsName
    {
        en = "Tier 2"
        es = "Nivel 2"
    }
    // context: ::Stronghold.SettingsDefs.BaseTiers.SettingsDescription.SettingsName
    {
        en = "Tier 3"
        es = "Nivel 3"
    }
    // context: ::Stronghold.SettingsDefs.BaseTiers.SettingsDescription.SettingsName
    {
        en = "Tier 4"
        es = "Nivel 4"
    }
    // context: ::Stronghold.SettingsDefs.BaseFight.SettingsName
    {
        en = "Build/Upgrade Fights"
        es = "Combates al construir o mejorar"
    }
    // context: ::Stronghold.SettingsDefs.BaseFight.BaseDifficulty.SettingsName
    {
        en = "Base Difficulty"
        es = "Dificultad base"
    }
    // context: ::Stronghold.SettingsDefs.BaseFight.WaveDifficulty.SettingsName
    {
        en = "Difficulty per wave"
        es = "Dificultad por oleada"
    }
    // context: ::Stronghold.SettingsDefs.BaseFight.WaveDifficulty.SettingsDescription
    {
        en = "The added difficulty per wave. For example, when upgrading to a Fort, the first fight will have Base Difficulty + 1x Wave Difficulty, the second fight will have Base Difficulty + 2x Wave Difficulty."
        es = "La dificultad añadida por oleada. Por ejemplo, al mejorar a un fuerte, el primer combate tendrá Dificultad base + 1x Dificultad por oleada y el segundo, Dificultad base + 2x Dificultad por oleada."
    }
    // context: ::Stronghold.SettingsDefs.BaseFight.ControlAlliesDuringBaseAttacks.SettingsName
    {
        en = "Control allies during base fights"
        es = "Controlar aliados al defender la base"
    }
    // context: ::Stronghold.SettingsDefs.BaseFight.ControlAlliesDuringBaseAttacks.SettingsDescription
    {
        en = "If this is enabled, you can control the allied mercenaries during base fights (build, upgrade, attacks). This must be chosen before battle! WARNING: This can lead to issues when using other mods, such as Reforged or Legends."
        es = "Si está activado, puedes controlar a los mercenarios aliados durante los combates de la base (construcción, mejora, ataques). ¡Hay que elegirlo antes de la batalla! ADVERTENCIA: puede causar problemas con otros mods, como Reforged o Legends."
    }
    // context: ::Stronghold.SettingsDefs.Locations.SettingsName
    {
        en = "Locations"
        es = "Ubicaciones"
    }
    // context: ::Stronghold.SettingsDefs.Locations.Wheat_Fields.EffectTime.SettingsName
    {
        en = "Effect time in days"
        es = "Duración del efecto en días"
    }
    // context: ::Stronghold.SettingsDefs.Locations.Wheat_Fields.EffectTime.SettingsDescription
    {
        en = "Amount of days the effects lasts after leaving the base effect radius."
        es = "Número de días que duran los efectos tras salir del radio de efecto de la base."
    }
    // context: ::Stronghold.SettingsDefs.Locations.Wheat_Fields.StatGain.SettingsName
    {
        en = "Stats per level"
        es = "Atributos por nivel"
    }
    // context: ::Stronghold.SettingsDefs.Locations.Wheat_Fields.StatGain.SettingsDescription
    {
        en = "The stats gained per level of the location."
        es = "Los atributos ganados por cada nivel de la ubicación."
    }
    // context: ::Stronghold.SettingsDefs.Locations.Wheat_Fields.UpgradePrice.SettingsName
    {
        en = "Price to upgrade"
        es = "Precio de mejora"
    }
    // context: ::Stronghold.SettingsDefs.Locations.Blast_Furnace.RepairMultiplier.SettingsName
    {
        en = "Repair Price Multiplier"
        es = "Multiplicador de reparación"
    }
    // context: ::Stronghold.SettingsDefs.Locations.Troop_Quarters.MoodStateStart.SettingsName
    {
        en = "Mood State"
        es = "Estado de ánimo"
    }
    // context: ::Stronghold.SettingsDefs.Locations.Troop_Quarters.MoodStateStart.SettingsDescription
    {
        en = "Default mood state for stored brothers."
        es = "Estado de ánimo predeterminado de los hermanos alojados."
    }
    // context: ::Stronghold.SettingsDefs.Locations.Troop_Quarters.MoodChange.SettingsName
    {
        en = "Mood change per day"
        es = "Cambio de ánimo por día"
    }
    // context: ::Stronghold.SettingsDefs.Locations.Troop_Quarters.MoodStatePerLevel.SettingsName
    {
        en = "Mood state per level"
        es = "Estado de ánimo por nivel"
    }
    // context: ::Stronghold.SettingsDefs.Locations.Troop_Quarters.WageCost.SettingsName
    {
        en = "Wage Cost Multiplier"
        es = "Multiplicador de salarios"
    }
    // context: ::Stronghold.SettingsDefs.Locations.Troop_Quarters.WageCost.SettingsDescription
    {
        en = "Default wage cost Multiplier."
        es = "Multiplicador de salarios predeterminado."
    }
    // context: ::Stronghold.SettingsDefs.Locations.Troop_Quarters.MaxTroops.SettingsName
    {
        en = "Maximum stored brothers"
        es = "Máximo de hermanos alojados"
    }
    // context: ::Stronghold.SettingsDefs.Locations.Troop_Quarters.MaxTroops.SettingsDescription
    {
        en = "Max. brothers that can be stored per level of the location."
        es = "Máx. de hermanos que se pueden alojar por nivel de la ubicación."
    }
    // context: ::Stronghold.SettingsDefs.Locations.Troop_Quarters.WageCostPerLevel.SettingsName
    {
        en = "Wage Cost Multiplier per level"
        es = "Multiplicador de salarios por nivel"
    }
    // context: ::Stronghold.SettingsDefs.Locations.Troop_Quarters.WageCostPerLevel.SettingsDescription
    {
        en = "The normal wage of brothers is multiplied by the 'Wage Cost multiplier' minus this value."
        es = "El salario normal de los hermanos se multiplica por el «Multiplicador de salarios» menos este valor."
    }
    // context: ::Stronghold.SettingsDefs.Locations.Stone_Watchtower.MovementSpeedIncrease.SettingsName
    {
        en = "Movement Speed Increase"
        es = "Velocidad de movimiento extra"
    }
    // context: ::Stronghold.SettingsDefs.Locations.Stone_Watchtower.VisionIncrease.SettingsName
    {
        en = "Vision Increase"
        es = "Aumento de visión"
    }
    // context: ::Stronghold.SettingsDefs.Locations.Warehouse.MaxItemSlots.SettingsName
    {
        en = "Maximum amount of items"
        es = "Cantidad máxima de objetos"
    }
    // context: ::Stronghold.SettingsDefs.Locations.Warehouse.MaxItemSlots.SettingsDescription
    {
        en = "Maximum slots in the warehouse per level of the base. Reload the savefile to apply."
        es = "Huecos máximos del almacén por nivel de la base. Recarga la partida guardada para aplicarlo."
    }
    // context: ::Stronghold.SettingsDefs.Locations.Gold_Mine.DailyIncome.SettingsName
    {
        en = "Crowns per day"
        es = "Coronas por día"
    }
    // context: ::Stronghold.SettingsDefs.Locations.Ore_Smelter.ReforgeMultiplier.SettingsName
    {
        en = "Reforge price multiplier"
        es = "Multiplicador del precio de reforja"
    }
    // context: ::Stronghold.SettingsDefs.Locations.Ore_Smelter.ReforgeMultiplier.SettingsDescription
    {
        en = "Base reforge price multiplier, before location upgrades."
        es = "Multiplicador base del precio de reforja, antes de las mejoras de la ubicación."
    }
    // context: ::Stronghold.SettingsDefs.Locations.Collector.Chance.SettingsName
    {
        en = "Item drop chance"
        es = "Probabilidad de obtener objeto"
    }
    // context: ::Stronghold.SettingsDefs.Locations.Collector.Chance.SettingsDescription
    {
        en = "Chance to get an item each day."
        es = "Probabilidad de obtener un objeto cada día."
    }
    // context: ::Stronghold.SettingsDefs.Locations.Militia_Trainingcamp.MaxBrotherExpLevel.SettingsName
    {
        en = "Max brother level"
        es = "Nivel máx. del hermano"
    }
    // context: ::Stronghold.SettingsDefs.Locations.Militia_Trainingcamp.MaxBrotherExpLevel.SettingsDescription
    {
        en = "The maximum level a brother can have and still benefit from the generated experience."
        es = "El nivel máximo que puede tener un hermano para seguir beneficiándose de la experiencia generada."
    }
    // context: ::Stronghold.SettingsDefs.Locations.Militia_Trainingcamp.RecruitIncrease.SettingsName
    {
        en = "Added recruits"
        es = "Reclutas adicionales"
    }
    // context: ::Stronghold.SettingsDefs.Locations.Militia_Trainingcamp.MaxBrotherExpLevelUpgrade.SettingsName
    {
        en = "Max brother level per upgrade"
        es = "Nivel máx. del hermano por mejora"
    }
    // context: ::Stronghold.SettingsDefs.Locations.Militia_Trainingcamp.MaxBrotherExpLevelUpgrade.SettingsDescription
    {
        en = "Each location upgrade increases the level cap by this value."
        es = "Cada mejora de la ubicación aumenta el límite de nivel en este valor."
    }
    // context: ::Stronghold.SettingsDefs.Locations.Militia_Trainingcamp.DailyIncome.SettingsName
    {
        en = "Daily experience"
        es = "Experiencia diaria"
    }
    // context: ::Stronghold.SettingsDefs.Locations.Militia_Trainingcamp.DailyIncome.SettingsDescription
    {
        en = "Experience that is generated each day and distributed among all stored brothers."
        es = "Experiencia que se genera cada día y se reparte entre todos los hermanos alojados."
    }
    // context: ::Stronghold.SettingsDefs.Locations.Militia_Trainingcamp.AlliedPartyStrengthIncrease.SettingsName
    {
        en = "Allied party strength increase"
        es = "Fuerza extra de los aliados"
    }
    // context: ::Stronghold.SettingsDefs.Locations.Militia_Trainingcamp.AlliedPartyStrengthIncrease.SettingsDescription
    {
        en = "The resource value that is added to all allied parties - guards, caravans and such."
        es = "El valor de recursos que se añade a todos los grupos aliados: guardias, caravanas y demás."
    }
    // context: ::Stronghold.SettingsDefs.Locations.Workshop.DailyIncome.SettingsName
    {
        en = "Tools per day"
        es = "Herramientas por día"
    }
    // context: ::Stronghold.SettingsDefs.Locations.Workshop.MaxItemSlots.SettingsName
    {
        en = "Maximum amout of stored tools"
        es = "Máximo de herramientas"
    }
    // context: ::Stronghold.SettingsDefs.Misc.SettingsName
    {
        en = "Miscellaneous"
        es = "Varios"
    }
    // context: ::Stronghold.SettingsDefs.Misc.SettingsDescription
    {
        en = "Various settings"
        es = "Ajustes diversos"
    }
    // context: ::Stronghold.SettingsDefs.Misc.BaseRaidsEnabled.SettingsName
    {
        en = "Enable base raids"
        es = "Activar asaltos a la base"
    }
    // context: ::Stronghold.SettingsDefs.Misc.BaseRaidsEnabled.SettingsDescription
    {
        en = "If this is enabled, enemy camps in a radius around your base will periodically try to raid your base."
        es = "Si está activado, los campamentos enemigos en un radio alrededor de tu base intentarán asaltarla periódicamente."
    }
    // context: ::Stronghold.SettingsDefs.Misc.BaseRaidStrengthMultiplier.SettingsName
    {
        en = "Base attack strength multiplier"
        es = "Multiplicador de los asaltos"
    }
    // context: ::Stronghold.SettingsDefs.Misc.BaseRaidStrengthMultiplier.SettingsDescription
    {
        en = "A multiplier for the total strength of the periodic base attacks that happen when your base is within range of an enemy camp."
        es = "Un multiplicador de la fuerza total de los ataques periódicos que sufre tu base cuando está al alcance de un campamento enemigo."
    }
    // context: ::Stronghold.SettingsDefs.Misc.RaidedCostPerDay.SettingsName
    {
        en = "Cost per day to remove the Raided status"
        es = "Precio diario para quitar Asaltado"
    }
    // context: ::Stronghold.SettingsDefs.Misc.RaidedCostPerDay.SettingsDescription
    {
        en = "The Raided debuff is applied after you fail to defend against a base raid."
        es = "El efecto negativo Asaltado se aplica cuando no logras defender la base de un asalto."
    }
    // context: ::Stronghold.SettingsDefs.Misc.MercenaryPrice.SettingsName
    {
        en = "Hire Mercenaries price"
        es = "Precio de contratar mercenarios"
    }
    // context: ::Stronghold.SettingsDefs.Misc.MercenaryPrice.SettingsDescription
    {
        en = "The price to hire mercenaries after the quest."
        es = "El precio para contratar mercenarios tras la misión."
    }
    // context: ::Stronghold.SettingsDefs.Misc.TrainerPrice.SettingsName
    {
        en = "Hire Trainer price"
        es = "Precio de contratar al instructor"
    }
    // context: ::Stronghold.SettingsDefs.Misc.TrainerPrice.SettingsDescription
    {
        en = "The price to hire the trainer after the quest."
        es = "El precio para contratar al instructor tras la misión."
    }
    // context: ::Stronghold.SettingsDefs.Misc.RoadCost.SettingsName
    {
        en = "Cost per road piece"
        es = "Precio por tramo de camino"
    }
    // context: ::Stronghold.SettingsDefs.Misc.RoadCost.SettingsDescription
    {
        en = "Requires a restart of the game to update the prices for roads."
        es = "Hay que reiniciar el juego para que se actualicen los precios de los caminos."
    }
    // context: ::Stronghold.SettingsDefs.Misc.GiftFlatCost.SettingsName
    {
        en = "Send gifts cost"
        es = "Precio de enviar regalos"
    }
    // context: ::Stronghold.SettingsDefs.Misc.GiftFlatCost.SettingsDescription
    {
        en = "The base cost to send gifts to an allied faction."
        es = "El precio base por enviar regalos a una facción aliada."
    }
    // context: ::Stronghold.SettingsDefs.Misc.RenownCost.SettingsName
    {
        en = "Renown per level"
        es = "Renombre por nivel"
    }
    // context: ::Stronghold.SettingsDefs.Misc.RenownCost.SettingsDescription
    {
        en = "The required renown to upgrade and/or build a base, per level."
        es = "El renombre necesario para mejorar o construir una base, por nivel."
    }
    // context: ::Stronghold.SettingsDefs.Misc.TrainerBuffDurationExpMult.SettingsName
    {
        en = "Trainer Buff Multiplier"
        es = "Multiplicador del instructor"
    }
    // context: ::Stronghold.SettingsDefs.Misc.TrainerBuffDurationExpMult.SettingsDescription
    {
        en = "The experience multiplier of the trainer buff."
        es = "El multiplicador de experiencia de la bonificación del instructor."
    }
    // context: ::Stronghold.SettingsDefs.Misc.MercenaryFollowDays.SettingsName
    {
        en = "Mercenary Services Duration"
        es = "Duración del servicio mercenario"
    }
    // context: ::Stronghold.SettingsDefs.Misc.WaterPrice.SettingsName
    {
        en = "Water of life price"
        es = "Precio del agua de la vida"
    }
    // context: ::Stronghold.SettingsDefs.Misc.WaterPrice.SettingsDescription
    {
        en = "The price to buy water of life after the quest."
        es = "El precio para comprar agua de la vida tras la misión."
    }
    // context: ::Stronghold.SettingsDefs.Misc.TrainerBuffDurationInDays.SettingsName
    {
        en = "Trainer Buff duration in days"
        es = "Días de bonificación del instructor"
    }
    // context: ::Stronghold.SettingsDefs.Misc.GuardStrength.SettingsName
    {
        en = "Default guard strength"
        es = "Fuerza base de los guardias"
    }
    // context: ::Stronghold.SettingsDefs.Misc.GuardStrength.SettingsDescription
    {
        en = "The default 'strength' of the mercenary base guards. This number is multiplied by the base tier, increased by the training hall location effect (if it is built) and finally multiplied by a scaling multiplier."
        es = "La «fuerza» predeterminada de los guardias mercenarios de la base. Este número se multiplica por el nivel de la base, aumenta con el efecto del Campo de instrucción de la milicia (si está construido) y, por último, se multiplica por un multiplicador de escala."
    }
    // context: ::Stronghold.SettingsDefs.Misc.PatrolStrength.SettingsName
    {
        en = "Default patrol strength"
        es = "Fuerza base de las patrullas"
    }
    // context: ::Stronghold.SettingsDefs.Misc.PatrolStrength.SettingsDescription
    {
        en = "The default 'strength' of the mercenary road patrols. This number is multiplied by the base tier, increased by the training hall location effect (if it is built) and finally multiplied by a scaling multiplier."
        es = "La «fuerza» predeterminada de las patrullas mercenarias de los caminos. Este número se multiplica por el nivel de la base, aumenta con el efecto del Campo de instrucción de la milicia (si está construido) y, por último, se multiplica por un multiplicador de escala."
    }
    // context: ::Stronghold.SettingsDefs.Misc.CaravanStrength.SettingsName
    {
        en = "Default caravan strength"
        es = "Fuerza base de las caravanas"
    }
    // context: ::Stronghold.SettingsDefs.Misc.CaravanStrength.SettingsDescription
    {
        en = "The default 'strength' of the mercenary caravan guards. This number is multiplied by the base tier, increased by the training hall location effect (if it is built) and finally multiplied by a scaling multiplier."
        es = "La «fuerza» predeterminada de los guardias mercenarios de las caravanas. Este número se multiplica por el nivel de la base, aumenta con el efecto del Campo de instrucción de la milicia (si está construido) y, por último, se multiplica por un multiplicador de escala."
    }
    // FILE: mod_stronghold\const\stronghold_various.nut
    // en = "The <this.World.Assets.getName()>"
    // context: ::Stronghold.buildMainBase.playerFaction.setMotto()
    {
        // playerFaction.setMotto("\"" + "Soldiers Live" + "\"");
        en = "\"Soldiers Live\""
        es = "«Los soldados viven»"
    }
    // context: ::Stronghold.buildMainBase.playerFaction.setDescription()
    {
        en = "The only way to leave the company is feet first."
        es = "La única forma de dejar la compañía es con los pies por delante."
    }
    // FILE: mod_stronghold\hooks\blueprint.nut
    // en = "IMadeThis"
    // FILE: mod_stronghold\hooks\patrol_roads_action.nut
    // en = "<home:str> Company"
    // en base_es
    // en = "Professional soldiers in service to local lords."
    // en base_es
    // FILE: mod_stronghold\hooks\tooltip_events.nut
    // en = "Pay [img]gfx/ui/tooltips/money.png[/img]<price:int> to have it repaired"
    // en base_es
    // en = "Not enough crowns to pay for repairs!"
    // en base_es
    // context: tooltip_events.o.tactical_helper_addHintsToTooltip.result.push().text
    {
        en = "Press SHIFT + Right Mouse Button to reforge this named item "
        es = "Pulsa Mayús + clic derecho para reforjar este objeto con nombre "
    }
    // context: tooltip_events.o.general_queryUIElementTooltipData.text
    {
        en = "The Keep"
        es = "El Torreón"
    }
    // context: tooltip_events.o.general_queryUIElementTooltipData.text
    {
        en = "Manage your settlement"
        es = "Gestiona tu asentamiento"
    }
    // context: tooltip_events.o.general_queryUIElementTooltipData.ret.text
    {
        en = "Stronghold"
        es = "Bastión"
    }
    // context: tooltip_events.o.general_queryUIElementTooltipData.ret.text
    {
        en = "Click here to learn more about Stronghold."
        es = "Haz clic aquí para saber más sobre Stronghold."
    }
    // FILE: mod_stronghold\keybinds.nut
    // context: ::Stronghold.Mod.Keybinds.addJSKeybind()
    // en = "reforge"  // id del atajo de MSU, no se muestra
    // context: ::Stronghold.Mod.Keybinds.addJSKeybind()
    // en = "shift+rightclick"  // combinación de teclas por defecto que interpreta MSU
    // context: ::Stronghold.Mod.Keybinds.addJSKeybind()
    {
        en = "Reforge named item"
        es = "Reforjar objeto con nombre"
    }
    // context: ::Stronghold.Mod.Keybinds.addJSKeybind()
    {
        en = "Key combination to press on an item in the warehouse to reforge it, if you've got the right location."
        es = "Combinación de teclas para usar sobre un objeto del almacén y reforjarlo, si tienes la ubicación adecuada."
    }
    // context: ::Stronghold.Mod.Keybinds.addJSKeybind()
    // en = "repair"  // id del atajo de MSU, no se muestra
    // context: ::Stronghold.Mod.Keybinds.addJSKeybind()
    // en = "alt+rightclick"  // combinación de teclas por defecto que interpreta MSU
    // context: ::Stronghold.Mod.Keybinds.addJSKeybind()
    {
        en = "Repair item"
        es = "Reparar objeto"
    }
    // context: ::Stronghold.Mod.Keybinds.addJSKeybind()
    {
        en = "Key combination to press on an item in the warehouse to repair it, if you've got the right location."
        es = "Combinación de teclas para usar sobre un objeto del almacén y repararlo, si tienes la ubicación adecuada."
    }
    // FILE: mod_stronghold\load.nut
    // context: folders
    // en = "/const"  // ruta de carpeta de scripts, no se muestra
    // context: folders
    // en = "/hooks"  // ruta de carpeta de scripts, no se muestra
    // FILE: mod_stronghold\stronghold_settings.nut
    // context: ::Stronghold.Hamlet.Name
    {
        en = "Hamlet"
        es = "Aldea"
    }
    // context: ::Stronghold.BaseTiers[1].Name
    {
        en = "Outpost"
        es = "Puesto avanzado"
    }
    // context: ::Stronghold.BaseTiers[1].UnlockDescription
    {
        en = "You can construct up to two settlement buildings.\nYou can construct up to four locations, granting various advantages such as storing brothers and items.\nYou will be able to upgrade your base, unlocking more features."
        es = "Puedes construir hasta dos edificios de asentamiento.\nPuedes construir hasta cuatro ubicaciones, que otorgan diversas ventajas, como alojar hermanos y guardar objetos.\nPodrás mejorar tu base y desbloquear más funciones."
    }
    // context: ::Stronghold.BaseTiers[2].Name
    {
        en = "Fort"
        es = "Fuerte"
    }
    // context: ::Stronghold.BaseTiers[3].Name
    {
        en = "Castle"
        es = "Castillo"
    }
    // context: settingsPage.::Stronghold.Mod.ModSettings.addPage()
    {
        en = "Settings"
        es = "Ajustes"
    }
    // context: createSettings.settingsPage.addDivider()
    // en = "divider2_<keyID>"  // id del divisor de la página de ajustes de MSU, no se muestra
    // context: settingOrder
    {
        en = "Misc"
        es = "Miscelánea"
    }
    // FILE: mod_stronghold\tooltips.nut
    // context: ::Stronghold.Mod.Tooltips.setTooltips().Screen.Module.Main.ShowEffectRadius.::MSU.Class.BasicTooltip()
    {
        en = "Effect Radius"
        es = "Radio de efecto"
    }
    // context: ::Stronghold.Mod.Tooltips.setTooltips().Screen.Module.Main.ShowEffectRadius.::MSU.Class.BasicTooltip()
    {
        en = "The effect radius of your base determines the range at which location effects apply. Any camps within this radius will also periodically attack your base."
        es = "El radio de efecto de tu base determina el alcance en el que se aplican los efectos de las ubicaciones. Además, cualquier campamento dentro de este radio atacará tu base periódicamente."
    }
    // context: ::Stronghold.Mod.Tooltips.setTooltips().Screen.Module.Main.ShowBanner.::MSU.Class.BasicTooltip()
    {
        en = "Show banner"
        es = "Mostrar estandarte"
    }
    // context: ::Stronghold.Mod.Tooltips.setTooltips().Screen.Module.Main.ShowBanner.::MSU.Class.BasicTooltip()
    {
        en = "Show/hide the banner above your base on the worldmap."
        es = "Muestra u oculta el estandarte sobre tu base en el mapa del mundo."
    }
    // context: ::Stronghold.Mod.Tooltips.setTooltips().Screen.Module.Misc.RoadZoom.::MSU.Class.BasicTooltip()
    {
        en = "Show location"
        es = "Mostrar ubicación"
    }
    // context: ::Stronghold.Mod.Tooltips.setTooltips().Screen.Module.Misc.RoadZoom.::MSU.Class.BasicTooltip()
    {
        en = "[img]gfx/ui/icons/mouse_left_button.png[/img]Left click to move camera to location.\n [img]gfx/ui/icons/mouse_right_button.png[/img]Right click to return to your base."
        es = "[img]gfx/ui/icons/mouse_left_button.png[/img]Clic izquierdo para mover la cámara a la ubicación.\n [img]gfx/ui/icons/mouse_right_button.png[/img]Clic derecho para volver a tu base."
    }
    // context: ::Stronghold.Mod.Tooltips.setTooltips().Screen.Module.Misc.TrainBrotherChooseAttribute.::MSU.Class.BasicTooltip()
    {
        en = "Choose Talent"
        es = "Elegir talento"
    }
    // context: ::Stronghold.Mod.Tooltips.setTooltips().Screen.Module.Misc.TrainBrotherChooseAttribute.::MSU.Class.BasicTooltip()
    {
        en = "Choose the talent that you want to increase. Only talents below three stars may be chosen."
        es = "Elige el talento que quieres aumentar. Solo se pueden elegir talentos con menos de tres estrellas."
    }
    // context: ::Stronghold.Mod.Tooltips.setTooltips().Screen.Module.Roster.PlayerWages.::MSU.Class.BasicTooltip()
    {
        en = "Player Party Wages"
        es = "Salarios del grupo"
    }
    // context: ::Stronghold.Mod.Tooltips.setTooltips().Screen.Module.Roster.PlayerWages.::MSU.Class.BasicTooltip()
    {
        en = "The wages of all the brothers in your party."
        es = "Los salarios de todos los hermanos de tu grupo."
    }
    // context: ::Stronghold.Mod.Tooltips.setTooltips().Screen.Module.Roster.StrongholdWages.::MSU.Class.BasicTooltip()
    {
        en = "Base Wages"
        es = "Salarios de la base"
    }
    // context: ::Stronghold.Mod.Tooltips.setTooltips().Screen.Module.Roster.StrongholdWages.::MSU.Class.BasicTooltip()
    {
        en = "The wages of all the brothers in this base, reduced by the effect of the Troop Quarters location."
        es = "Los salarios de todos los hermanos de esta base, reducidos por el efecto de la ubicación Alojamiento de tropas."
    }
    // context: ::Stronghold.Mod.Tooltips.setTooltips().Screen.Module.Roster.StripAll.::MSU.Class.BasicTooltip()
    {
        en = "Strip Gear"
        es = "Quitar equipo"
    }
    // context: ::Stronghold.Mod.Tooltips.setTooltips().Screen.Module.Roster.StripAll.::MSU.Class.BasicTooltip()
    {
        en = "Strip all items from this brother and add them to the stash."
        es = "Quitar todos los objetos a este hermano y añadirlos al alijo."
    }
    // context: ::Stronghold.Mod.Tooltips.setTooltips().Screen.Module.Stash.SmallIcons.::MSU.Class.BasicTooltip()
    {
        en = "Toggle small icons"
        es = "Alternar iconos pequeños"
    }
    // context: ::Stronghold.Mod.Tooltips.setTooltips().Screen.Module.Stash.SmallIcons.::MSU.Class.BasicTooltip()
    {
        en = "Toggle between smaller and normal icons."
        es = "Alterna entre iconos pequeños y normales."
    }
    // FILE: scripts\ai\world\orders\stronghold_destroy_order.nut
    // en = "Destroying"
    // en base_es
    // FILE: scripts\ai\world\orders\stronghold_unload_gifts_order.nut
    // context: stronghold_unload_gifts_order.onExecute.news.set()
    // en = "Destination"  // clave de datos de la noticia (news.set), no se muestra
    // context: stronghold_unload_gifts_order.onExecute.news.set()
    // en = "Reputation"  // clave de datos de la noticia (news.set), no se muestra
    // FILE: scripts\contracts\contracts\stronghold_defeat_assailant_contract.nut
    // context: stronghold_defeat_assailant_contract.start.m.Name.format()
    {
        // this.m.Name = format("Defend your %s", this.getHome().getSizeName());
        mode = "pattern"
        en = "Defend your <size:str>"
        es = "Defender tu <size:m>"
    }
    // en = "Running"
    // context: stronghold_defeat_assailant_contract.createStates.m.States.push().start.Contract.m.BulletpointsObjectives.format()
    {
        // format("Defend against %i more %s", this.Contract.m.AttacksRemaining, this.Contract.m.AttacksRemaining == 1 ? "attack." : "attacks.")
        mode = "pattern"
        en = "Defend against <attacks:int> more attack."
        es = "Resiste <attacks> ataque más."
    }
    // context: stronghold_defeat_assailant_contract.createStates.m.States.push().start.Contract.m.BulletpointsObjectives.format()
    {
        // format("Defend against %i more %s", this.Contract.m.AttacksRemaining, this.Contract.m.AttacksRemaining == 1 ? "attack." : "attacks.")
        mode = "pattern"
        en = "Defend against <attacks:int> more attacks."
        es = "Resiste <attacks> ataques más."
    }
    // context: stronghold_defeat_assailant_contract.createScreens.m.Screens.push().Title
    {
        en = "Now under construction"
        es = "En construcción"
    }
    // context: stronghold_defeat_assailant_contract.createScreens.m.Screens.push().Options.Text
    {
        en = "Let us prepare."
        es = "Preparémonos."
    }
    // context: stronghold_defeat_assailant_contract.createScreens.m.Screens.push().start.Text.format()
    {
        // this.Text = format("[img]gfx/ui/events/event_31.png[/img]The construction of your %s has begun. Your hired engineers expect that this will take %i %s, during which you won't be able to enter all its buildings and locations. The ruckus has drawn the attention of nearby enemies, and you can expect them to send an attack party within the next day.", ::Stronghold.BaseTiers[this.Contract.m.TargetLevel].Name, this.Contract.m.TargetLevel, this.Contract.m.TargetLevel == 1 ? " day" : " days") ;
        mode = "pattern"
        en = "[img]gfx/ui/events/event_31.png[/img]The construction of your <tier:str> has begun. Your hired engineers expect that this will take <days:int>  day, during which you won't be able to enter all its buildings and locations. The ruckus has drawn the attention of nearby enemies, and you can expect them to send an attack party within the next day."
        es = "[img]gfx/ui/events/event_31.png[/img]Ha comenzado la construcción de tu <tier:m>. Los ingenieros que contrataste calculan que llevará <days> día, durante el cual no podrás acceder a todos sus edificios y ubicaciones. El alboroto ha atraído la atención de los enemigos cercanos, y es de esperar que envíen un grupo de ataque en el transcurso del próximo día."
    }
    // context: stronghold_defeat_assailant_contract.createScreens.m.Screens.push().start.Text.format()
    {
        // this.Text = format("[img]gfx/ui/events/event_31.png[/img]The construction of your %s has begun. Your hired engineers expect that this will take %i %s, during which you won't be able to enter all its buildings and locations. The ruckus has drawn the attention of nearby enemies, and you can expect them to send an attack party within the next day.", ::Stronghold.BaseTiers[this.Contract.m.TargetLevel].Name, this.Contract.m.TargetLevel, this.Contract.m.TargetLevel == 1 ? " day" : " days") ;
        mode = "pattern"
        en = "[img]gfx/ui/events/event_31.png[/img]The construction of your <tier:str> has begun. Your hired engineers expect that this will take <days:int>  days, during which you won't be able to enter all its buildings and locations. The ruckus has drawn the attention of nearby enemies, and you can expect them to send an attack party within the next day."
        es = "[img]gfx/ui/events/event_31.png[/img]Ha comenzado la construcción de tu <tier:m>. Los ingenieros que contrataste calculan que llevará <days> días, durante los cuales no podrás acceder a todos sus edificios y ubicaciones. El alboroto ha atraído la atención de los enemigos cercanos, y es de esperar que envíen un grupo de ataque en el transcurso del próximo día."
    }
    // context: stronghold_defeat_assailant_contract.createScreens.m.Screens.push().Title
    // en = "Incoming!"  // sin par: Legends lo usa para una habilidad; lo pone stronghold.nut
    // en = "Prepare for battle!"
    // en base_es
    // context: stronghold_defeat_assailant_contract.createScreens.m.Screens.push().start.Text
    {
        // this.Text = "[img]gfx/ui/events/event_10.png[/img]Your scouts have informed you that the enemies are imminent, hailing from the " + this.Const.Strings.Direction8[this.Contract.m.Home.getTile().getDirection8To(this.Contract.m.Target.getTile())]
        mode = "pattern"
        en = "[img]gfx/ui/events/event_10.png[/img]Your scouts have informed you that the enemies are imminent, hailing from the <direction:str>"
        es = "[img]gfx/ui/events/event_10.png[/img]Tus exploradores te informan de que los enemigos están a punto de llegar, procedentes del <direction:t>"
    }
    // en = "Victory!"
    // en base_es
    // context: stronghold_defeat_assailant_contract.createScreens.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_26.png[/img]You have defeated the enemies, but it is not over yet. You can expect another attack during the next day."
        es = "[img]gfx/ui/events/event_26.png[/img]Has derrotado a los enemigos, pero esto aún no ha terminado. Es de esperar otro ataque en el transcurso del próximo día."
    }
    // context: stronghold_defeat_assailant_contract.createScreens.m.Screens.push().Options.Text
    {
        en = "Let's prepare."
        es = "Preparémonos."
    }
    // en = "Excellent."
    // en base_es
    // context: stronghold_defeat_assailant_contract.createScreens.m.Screens.push().start.Text.format()
    {
        // this.Text = format("[img]gfx/ui/events/event_24.png[/img]You have defeated all the enemies. Your %s is now secure.", this.Stronghold.BaseTiers[this.Contract.m.TargetLevel].Name)
        mode = "pattern"
        en = "[img]gfx/ui/events/event_24.png[/img]You have defeated all the enemies. Your <tier:str> is now secure."
        es = "[img]gfx/ui/events/event_24.png[/img]Has derrotado a todos los enemigos. Tu <tier:m> ya está a salvo."
    }
    // context: stronghold_defeat_assailant_contract.createScreens.m.Screens.push().Title
    {
        en = "Failure!"
        es = "¡Fracaso!"
    }
    // context: stronghold_defeat_assailant_contract.createScreens.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_68.png[/img]You ran from the battle. Your fortress has been wiped from the map. Perhaps you bit off more than you could chew."
        es = "[img]gfx/ui/events/event_68.png[/img]Huiste de la batalla. Tu fortaleza ha sido borrada del mapa. Quizá quisiste abarcar más de lo que podías."
    }
    // context: stronghold_defeat_assailant_contract.createScreens.m.Screens.push().Options.Text
    {
        en = "This was unwise."
        es = "No fue prudente."
    }
    // context: stronghold_defeat_assailant_contract.createScreens.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_68.png[/img]You ran from the battle. Your upgrade has been interrupted, and your base knocked back to the previous level."
        es = "[img]gfx/ui/events/event_68.png[/img]Huiste de la batalla. La mejora se ha interrumpido y tu base ha retrocedido al nivel anterior."
    }
    // context: stronghold_defeat_assailant_contract.createScreens.m.Screens.push().Options.Text
    {
        en = "We'll get them next time."
        es = "La próxima vez serán nuestros."
    }
    // FILE: scripts\contracts\contracts\stronghold_find_waterskin_recipe_contract.nut
    // context: stronghold_find_waterskin_recipe_contract.m.Title
    {
        en = "Find the recipe for the strange water"
        es = "Encontrar la receta del agua extraña"
    }
    // context: stronghold_find_waterskin_recipe_contract.create.m.Name
    {
        en = "Find a mythical recipe"
        es = "Encontrar una receta mítica"
    }
    // en = "Offer"
    // context: stronghold_find_waterskin_recipe_contract.createStates.m.States.push().start.Contract.m.BulletpointsObjectives
    {
        en = "Find the location in the desert."
        es = "Encuentra el lugar en el desierto."
    }
    // en = "Task"
    // en = "Return"
    // en = "Return to <home:str>"
    // en base_es
    // context: stronghold_find_waterskin_recipe_contract.createStates.m.States.push().update.Contract.setScreen()
    // en = "Success1"
    // identificador de pantalla
    // context: stronghold_find_waterskin_recipe_contract.createScreens.m.Screens.push().Text
    {
        en = "According to legends, an ancient graveyard in the desert holds the recipe for eternal youth. Embark on a quest to retrieve the recipe!"
        es = "Según las leyendas, un antiguo cementerio del desierto guarda la receta de la eterna juventud. ¡Emprende una misión para recuperarla!"
    }
    // context: stronghold_find_waterskin_recipe_contract.createScreens.m.Screens.push().Options.Text
    {
        en = "What are my options?"
        es = "¿Qué opciones tengo?"
    }
    // context: stronghold_find_waterskin_recipe_contract.createScreens.m.Screens.push().Options.Text
    {
        en = "I don't want to embark on this quest right now."
        es = "No quiero emprender esta misión ahora mismo."
    }
    // context: stronghold_find_waterskin_recipe_contract.createScreens.m.Screens.push().Text
    {
        en = "Do you wish to start this quest?"
        es = "¿Quieres comenzar esta misión?"
    }
    // context: stronghold_find_waterskin_recipe_contract.createScreens.m.Screens.push().Options.Text
    {
        en = "Yes."
        es = "Sí."
    }
    // en = "No."
    // en base_es
    // en = "After the battle..."
    // en base_es
    // context: stronghold_find_waterskin_recipe_contract.createScreens.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_161.png[/img]{After defeating the defenders, you search the remains. You find an ancient parchment filled with an unrecognisable script. You also find a flask, filled with a strange liquid. The liquid behaves like water, however through the glass it is hard to tell the true nature of it. You suspect that this is the fabled water of life. You lazily jab at the ribcages of the skeletons nearby — the bones are picked clean and have been so for some time. Either the flask did not do them any good, or they obtained it after their threads were unwound.}"
        es = "[img]gfx/ui/events/event_161.png[/img]{Tras derrotar a los defensores, registras los restos. Encuentras un pergamino antiguo cubierto de una escritura irreconocible. También encuentras un frasco lleno de un líquido extraño. El líquido se comporta como el agua, aunque a través del cristal es difícil saber cuál es su verdadera naturaleza. Sospechas que se trata de la legendaria agua de la vida. Hurgas con desgana entre las costillas de los esqueletos cercanos: los huesos están mondos, y lo están desde hace tiempo. O el frasco no les sirvió de nada, o lo consiguieron después de que se cortara el hilo de sus vidas.}"
    }
    // context: stronghold_find_waterskin_recipe_contract.createScreens.m.Screens.push().Options.Text
    {
        en = "Time to head home."
        es = "Hora de volver a casa."
    }
    // context: stronghold_find_waterskin_recipe_contract.createScreens.m.Screens.push().start.List.push().text
    {
        en = "You gain a water skin and a parchment."
        es = "Obtienes un odre de agua y un pergamino."
    }
    // context: stronghold_find_waterskin_recipe_contract.createScreens.m.Screens.push().Title
    {
        en = "As you approach"
        es = "Al acercarte"
    }
    // context: stronghold_find_waterskin_recipe_contract.createScreens.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_167.png[/img]{You find the remains of a desert camp. It is surrounded by a pickled carpet of human bones. Some of the bones in the center start to move, and a small cohort of fleshless dead assemble themselves — three members of the warband are decorated well, and seem to be far above the station of the others. As you wonder how this pitiful group has managed to survive this long, the ground begins to rumble, and a host of massive, enchanted rocks begin to emerge.}"
        es = "[img]gfx/ui/events/event_167.png[/img]{Encuentras los restos de un campamento en el desierto. Lo rodea una alfombra de huesos humanos curtidos. Algunos huesos del centro empiezan a moverse y una pequeña cohorte de muertos descarnados se recompone: tres miembros de la partida van bien engalanados y parecen estar muy por encima del rango de los demás. Mientras te preguntas cómo ha logrado sobrevivir tanto tiempo este grupo lamentable, el suelo empieza a retumbar y una hueste de rocas enormes y encantadas comienza a emerger.}"
    }
    // en = "To arms!"
    // en base_es
    // context: stronghold_find_waterskin_recipe_contract.createScreens.m.Screens.push().Options.Text
    {
        en = "Run, you fools!"
        es = "¡Huyan, insensatos!"
    }
    // en = "On your return..."
    // en base_es
    // context: stronghold_find_waterskin_recipe_contract.createScreens.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_15.png[/img]{A historian manages to translate the parchment. It describes the process to create the water of life. It will be costly — but the guild of the alchemists is confident that they will manage to create it.}"
        es = "[img]gfx/ui/events/event_15.png[/img]{Un historiador logra traducir el pergamino. Describe el proceso para crear el agua de la vida. Será costoso, pero el gremio de los alquimistas confía en que conseguirá elaborarla.}"
    }
    // context: stronghold_find_waterskin_recipe_contract.createScreens.m.Screens.push().start.List.push().text
    {
        en = "You gain the recipe for the Water of Life."
        es = "Obtienes la receta del agua de la vida."
    }
    // FILE: scripts\contracts\contracts\stronghold_free_mercenaries_contract.nut
    // context: stronghold_free_mercenaries_contract.m.Title
    {
        en = "Free the mercenaries"
        es = "Liberar a los mercenarios"
    }
    // context: stronghold_free_mercenaries_contract.createStates.m.States.push().start.Contract.m.BulletpointsObjectives
    {
        en = "Hunt down the noble caravan"
        es = "Da caza a la caravana noble"
    }
    // context: stronghold_free_mercenaries_contract.createStates.m.States.push().start.Contract.m.BulletpointsObjectives
    {
        en = "Don't let their men escape"
        es = "No dejes que escapen sus hombres"
    }
    // context: stronghold_free_mercenaries_contract.createStates.m.States.push().start.Contract.m.BulletpointsObjectives
    {
        // "Hunt down the noble caravan moving from " + originTownName + " to " + this.Contract.m.Destination.getName(),
        mode = "pattern"
        en = "Hunt down the noble caravan moving from <origin:str> to <destination:str>"
        es = "Da caza a la caravana noble que va de <origin> a <destination>"
    }
    // context: stronghold_free_mercenaries_contract.createStates.m.States.push().start.Contract.m.BulletpointsObjectives
    {
        en = "Don't let it reach its destination, and don't let anyone flee the battle!"
        es = "¡No dejes que llegue a su destino ni que nadie huya de la batalla!"
    }
    // en = "Failure1"
    // context: stronghold_free_mercenaries_contract.createStates.m.States.push().update.Contract.setScreen()
    // en = "Failure2"
    // identificador de pantalla
    // context: stronghold_free_mercenaries_contract.createScreens.m.Screens.push().Text
    {
        en = "Word has reached us that a band of mercenaries is being transported to a fortress, awaiting execution for a crime they almost certainly weren't being spotted committing. The mercenary community is in uproar about yet another unfair treatment of entirely honest brothers in arms.\n%randombrother% suggests that we could score some points if we went and helped those poor souls out of their predicatment. We probably shouldn't be seen doing it, though.\n\n The prisoner transport will start moving in [b]three days[/b]. \n\n [b]WARNING: Some players experience crashing when starting a combat related to this fight. Make a save before you accept this contract![/b]"
        es = "Nos ha llegado la noticia de que una banda de mercenarios está siendo trasladada a una fortaleza, donde aguarda su ejecución por un crimen que casi con toda seguridad nadie los vio cometer. La comunidad mercenaria está indignada por este nuevo trato injusto a unos hermanos de armas de lo más honrados.\n%randombrother% sugiere que podríamos ganar puntos si fuéramos a sacar del apuro a esas pobres almas. Aunque probablemente no convenga que nos vean haciéndolo.\n\n El convoy de prisioneros se pondrá en marcha en [b]tres días[/b]. \n\n [b]AVISO: Algunos jugadores sufren cierres del juego al iniciar un combate relacionado con esta lucha. ¡Guarda la partida antes de aceptar este contrato![/b]"
    }
    // context: stronghold_free_mercenaries_contract.createScreens.m.Screens.push().Text
    {
        en = "Defeat the patrol that escorts the prisoners before they reach their destination. Don't let too many of them escape!"
        es = "Derrota a la patrulla que escolta a los prisioneros antes de que lleguen a su destino. ¡No dejes que escapen demasiados!"
    }
    // context: stronghold_free_mercenaries_contract.createScreens.m.Screens.push().Options.getResult
    {
        en = "Details"
        es = "Detalles"
    }
    // context: stronghold_free_mercenaries_contract.createScreens.m.Screens.push().Options.Text
    {
        en = "Understood."
        es = "Entendido."
    }
    // context: stronghold_free_mercenaries_contract.createScreens.m.Screens.push().start.Text
    {
        en = "Stronghold failed to find suitable settlements for this quest. It will be auto-completed. You can now hire mercenaries."
        es = "Stronghold no ha encontrado asentamientos adecuados para esta misión. Se completará automáticamente. Ya puedes contratar mercenarios."
    }
    // context: stronghold_free_mercenaries_contract.createScreens.m.Screens.push().start.party.setDescription()
    {
        en = "An army of noble soldiers, escorting prisoners."
        es = "Un ejército de soldados de una casa noble que escolta a unos prisioneros."
    }
    // context: stronghold_free_mercenaries_contract.createScreens.m.Screens.push().start.Text
    {
        // this.Text = "The caravan will prepare for three days at " + params.Origin.getName() + " before starting to move towards " + params.Destination.getName() + ". Make sure you move in time!"
        mode = "pattern"
        en = "The caravan will prepare for three days at <origin:str> before starting to move towards <destination:str>. Make sure you move in time!"
        es = "La caravana se preparará durante tres días en <origin> antes de partir hacia <destination>. ¡Asegúrate de ponerte en marcha a tiempo!"
    }
    // context: stronghold_free_mercenaries_contract.createScreens.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_53.png[/img]{After defeating the noble army, you release the mercenaries from their chains. They turn on the corpses of their captors and strip them for anything they can carry — partly out of spite, partly out of nessessity. When they are finished, they indicate that they are ready to follow you home.}"
        es = "[img]gfx/ui/events/event_53.png[/img]{Tras derrotar al ejército noble, liberas a los mercenarios de sus cadenas. Se lanzan sobre los cadáveres de sus captores y los despojan de todo lo que pueden cargar, en parte por despecho y en parte por necesidad. Cuando terminan, te indican que están listos para seguirte a casa.}"
    }
    // context: stronghold_free_mercenaries_contract.createScreens.m.Screens.push().Options.Text
    {
        en = "Time to bring the boys home."
        es = "Hora de llevar a los muchachos a casa."
    }
    // context: stronghold_free_mercenaries_contract.createScreens.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_53.png[/img]{The mercenaries are rejoiced after being freed. They ask if they can settle down in your stronghold, and you readily agree: you can never have enough strong arms.\nAfter this stunt, we are in high favours with the other mercenary companies. They might even follow us on our adventures at discount rates.}"
        es = "[img]gfx/ui/events/event_53.png[/img]{Los mercenarios celebran su liberación. Te preguntan si pueden establecerse en tu bastión y aceptas de buena gana: nunca sobran brazos fuertes.\nTras esta hazaña, gozamos del favor de las demás compañías mercenarias. Puede que incluso nos acompañen en nuestras aventuras a precios rebajados.}"
    }
    // context: stronghold_free_mercenaries_contract.createScreens.m.Screens.push().Options.Text
    {
        en = "You can tag along."
        es = "Pueden acompañarnos."
    }
    // context: stronghold_free_mercenaries_contract.createScreens.m.Screens.push().Options.Text
    {
        en = "You deserve a break."
        es = "Se merecen un descanso."
    }
    // context: stronghold_free_mercenaries_contract.createScreens.m.Screens.push().start.List.push().text
    {
        en = "You can now hire mercenaries"
        es = "Ya puedes contratar mercenarios"
    }
    // context: stronghold_free_mercenaries_contract.createScreens.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_95.png[/img]{You couldn't save the mercenaries in time. They will be abandoned to whatever fate has chosen for them, which most likely means the hangman's noose in short order. This one's on you!}"
        es = "[img]gfx/ui/events/event_95.png[/img]{No pudiste salvar a tiempo a los mercenarios. Quedarán abandonados al destino que les haya tocado, que muy probablemente sea la soga del verdugo dentro de poco. ¡Esto es culpa tuya!}"
    }
    // context: stronghold_free_mercenaries_contract.createScreens.m.Screens.push().Options.Text
    {
        en = "That's terrible."
        es = "Es terrible."
    }
    // context: stronghold_free_mercenaries_contract.createScreens.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_53.png[/img]{The mercenaries are rejoiced after being freed. They ask if they can settle down in your stronghold, and you readily agree: you can never have enough strong arms. However, your castellan informs you that your actions have not gone unnoticed. Too many of their soldiers lived to tell their story, and the nobles have declared you their enemy.\nStill: after this stunt, we are in high favours with the other mercenary companies. They might even follow us on our adventures at discount rates.}"
        es = "[img]gfx/ui/events/event_53.png[/img]{Los mercenarios celebran su liberación. Te preguntan si pueden establecerse en tu bastión y aceptas de buena gana: nunca sobran brazos fuertes. Sin embargo, tu alcaide te informa de que tus actos no han pasado desapercibidos. Demasiados soldados sobrevivieron para contarlo, y los nobles te han declarado su enemigo.\nAun así, tras esta hazaña gozamos del favor de las demás compañías mercenarias. Puede que incluso nos acompañen en nuestras aventuras a precios rebajados.}"
    }
    // en = "Damnit!"
    // en base_es
    // context: stronghold_free_mercenaries_contract.createScreens.m.Screens.push().Options.getResult.World.FactionManager.getFaction(this.Contract.m.Enemy_Faction).addPlayerRelationEx()
    {
        en = "Murdered their men to free condemned criminals"
        es = "Asesinaste a sus hombres para liberar a criminales condenados"
    }
    // context: stronghold_free_mercenaries_contract.spawnMercenaries.party.playerFaction.spawnEntity()
    {
        en = "Freed mercenaries"
        es = "Mercenarios liberados"
    }
    // context: stronghold_free_mercenaries_contract.spawnMercenaries.party.setDescription()
    {
        en = "A band of mercenaries following you around."
        es = "Una banda de mercenarios que te sigue a todas partes."
    }
    // FILE: scripts\contracts\contracts\stronghold_free_trainer_contract.nut
    // context: stronghold_free_trainer_contract.m.Title
    {
        en = "Find the legendary trainer"
        es = "Encontrar al instructor legendario"
    }
    // context: stronghold_free_trainer_contract.createStates.m.States.push().start.Contract.m.BulletpointsObjectives
    {
        en = "Find the Field of War"
        es = "Encuentra el Campo de Guerra"
    }
    // context: stronghold_free_trainer_contract.createScreens.m.Screens.push().Text
    {
        en = "Escaped slaves from the northern barbarians speak of the Field of War, a location where warriors refine their skills and eventually become Chosen, elite barbarian warriors. Allegedly, a legendary trainer teaches them their skills. This individual would be a great asset to our stronghold. Go and find him!"
        es = "Esclavos huidos de los bárbaros del norte hablan del Campo de Guerra, un lugar donde los guerreros perfeccionan sus habilidades hasta que al final se convierten en Elegidos, la élite de los guerreros bárbaros. Según dicen, un instructor legendario les enseña lo que saben. Alguien así sería de gran valor para nuestro bastión. ¡Ve a buscarlo!"
    }
    // context: stronghold_free_trainer_contract.createScreens.m.Screens.push().Text
    {
        en = "Find the Field of War in the frozen north."
        es = "Encuentra el Campo de Guerra en el norte helado."
    }
    // en = "As you approach..."
    // en base_es
    // context: stronghold_free_trainer_contract.createScreens.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_08.png[/img]{From a distance, you can already hear the sounds of banging metal and rancious laughter. You approach a great clearing in the woods, where great numbers of barbarian warriors are fighting each other in practice. The smell of blood and mead fills the air. The wary northmen step aside as you make your way to the middle. At the center, you find a great tent, guarded by a plethora of fierce warriors. Your men wait outside as you enter.\n A great king of the barbarians, who calls himself the Lord of War, greets you. He is accompanied by a surprising sight: an old swordmaster. This must be the legendary trainer of the Chosen. You ask him to accompany you, but he refuses. %SPEECH_ON%These people know the true meaning of life: to master the martial arts, and become a fabled warrior. Show me that you have what it takes to deserve my skills!%SPEECH_OFF%. A contest of champions it is.}"
        es = "[img]gfx/ui/events/event_08.png[/img]{Ya desde lejos se oyen golpes de metal y carcajadas estruendosas. Te acercas a un gran claro en el bosque, donde multitud de guerreros bárbaros se enfrentan entre sí para entrenar. El aire huele a sangre y a hidromiel. Los recelosos norteños se apartan mientras avanzas hacia el centro. Allí encuentras una gran tienda, custodiada por una nutrida guardia de guerreros feroces. Tus hombres esperan fuera mientras entras.\n Te recibe un gran rey de los bárbaros que se hace llamar el Señor de la Guerra. Lo acompaña algo sorprendente: un viejo maestro de la espada. Este debe de ser el legendario instructor de los Elegidos. Le pides que te acompañe, pero se niega. %SPEECH_ON%Esta gente conoce el verdadero sentido de la vida: dominar las artes marciales y convertirse en un guerrero de leyenda. ¡Demuéstrame que tienes lo que hace falta para merecer mis enseñanzas!%SPEECH_OFF%. Será, pues, un duelo de campeones.}"
    }
    // context: stronghold_free_trainer_contract.createScreens.m.Screens.push().Options.Text
    {
        en = "We accept the challenge."
        es = "Aceptamos el desafío."
    }
    // context: stronghold_free_trainer_contract.createScreens.m.Screens.push().Options.getResult.Contract.m.Screens.push().Title
    {
        en = "Prepare yourself."
        es = "Prepárate."
    }
    // context: stronghold_free_trainer_contract.createScreens.m.Screens.push().Options.getResult.Contract.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_07.png[/img]{Choose your champions.}"
        es = "[img]gfx/ui/events/event_07.png[/img]{Elige a tus campeones.}"
    }
    // context: stronghold_free_trainer_contract.createScreens.m.Screens.push().Options.Text
    {
        en = "We will practice more and return another day."
        es = "Entrenaremos más y volveremos otro día."
    }
    // context: stronghold_free_trainer_contract.createScreens.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_139.png[/img]{The northmen form a circle, and your champions step inside. The king emerges from the tent, and two other Chosen join him.}"
        es = "[img]gfx/ui/events/event_139.png[/img]{Los norteños forman un círculo y tus campeones entran en él. El rey sale de la tienda y otros dos Elegidos se le unen.}"
    }
    // context: stronghold_free_trainer_contract.createScreens.m.Screens.push().Options.Text
    {
        en = "Make me proud, brothers!"
        es = "¡No me decepcionen, hermanos!"
    }
    // context: stronghold_free_trainer_contract.createScreens.m.Screens.push().Options.getResult.Contract.addToCombat()
    {
        en = "The Lord of War"
        es = "El Señor de la Guerra"
    }
    // context: stronghold_free_trainer_contract.createScreens.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_50.png[/img]Your champions cut down the Lord of War and their Chosen. The once rowdy crowd fail to object as you gather up their gear. The old swordmaster is impressed by the performance of your group.%SPEECH_ON%So there are some true warriors left among the men of the south. Very well, I will accompany you.%SPEECH_OFF%"
        es = "[img]gfx/ui/events/event_50.png[/img]Tus campeones abaten al Señor de la Guerra y a sus Elegidos. La multitud, antes tan bulliciosa, no protesta mientras recoges su equipo. El viejo maestro de la espada queda impresionado por la actuación de tu grupo.%SPEECH_ON%Así que aún quedan verdaderos guerreros entre los hombres del sur. Muy bien, te acompañaré.%SPEECH_OFF%"
    }
    // context: stronghold_free_trainer_contract.createScreens.m.Screens.push().Options.Text
    {
        en = "Time to go home."
        es = "Hora de volver a casa."
    }
    // context: stronghold_free_trainer_contract.createScreens.m.Screens.push().Text
    {
        // El fichero del mod está en cp1252: la raya es el byte 0x97, no U+2014.
        en = "[img]gfx/ui/events/event_135.png[/img]{Under thunderous cheers by the northmen, your champions are cut down by the Lord of War and his chosen. The old swordmaster sneers: he knew this would happen. You leave the Fields of War, having achieved nothing \x97 aside from losing some of your best men.}"
        es = "[img]gfx/ui/events/event_135.png[/img]{Entre los vítores atronadores de los norteños, tus campeones caen ante el Señor de la Guerra y sus Elegidos. El viejo maestro de la espada sonríe con desdén: sabía que esto pasaría. Abandonas los Campos de Guerra sin haber logrado nada, salvo perder a algunos de tus mejores hombres.}"
    }
    // context: stronghold_free_trainer_contract.createScreens.m.Screens.push().Options.Text
    {
        en = "What a disaster."
        es = "Qué desastre."
    }
    // context: stronghold_free_trainer_contract.createScreens.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_53.png[/img]{The old swordmaster appreciates your stronghold. He agrees to teach your new mercenaries, though his services don't come cheap.}"
        es = "[img]gfx/ui/events/event_53.png[/img]{Al viejo maestro de la espada le agrada tu bastión. Accede a instruir a tus nuevos mercenarios, aunque sus servicios no salen baratos.}"
    }
    // context: stronghold_free_trainer_contract.createScreens.m.Screens.push().start.List.push().text
    {
        en = "You can now get highly accelerated training for new brothers."
        es = "Ahora puedes conseguir un entrenamiento muy acelerado para los hermanos nuevos."
    }
    // context: stronghold_free_trainer_contract.champtionOptions.options.push().Text
    {
        // Text = "You are one of our champions, " + bro.getName() + " .",
        mode = "pattern"
        en = "You are one of our champions, <name:str> ."
        es = "Eres uno de nuestros campeones, <name>."
    }
    // FILE: scripts\entity\world\attached_location\collector_location.nut
    // context: collector_location.create.m.Description
    {
        en = "A collector of various common and rare natural goods."
        es = "Un recolector de diversos bienes naturales, comunes y raros."
    }
    // FILE: scripts\entity\world\attached_location\troop_quarters_location.nut
    // context: troop_quarters_location.m.MoodText
    {
        // MoodText = "Spent a night in %s troop housing.",
        mode = "pattern"
        en = "Spent a night in <quality:str> troop housing."
        es = "Pasó una noche en un alojamiento de tropas <quality:t>."
    }
    // context: troop_quarters_location.m.MoodTexts
    {
        en = "ratty"
        es = "cochambroso"
    }
    // context: troop_quarters_location.m.MoodTexts
    {
        en = "mediocre"
        es = "mediocre"
    }
    // context: troop_quarters_location.m.MoodTexts
    {
        en = "fine"
        es = "decente"
    }
    // context: troop_quarters_location.m.MoodTexts
    {
        en = "superb"
        es = "magnífico"
    }
    // context: troop_quarters_location.create.m.Description
    {
        en = "Housing for your brothers."
        es = "Alojamiento para tus hermanos."
    }
    // en = "Did not get paid"
    // en base_es
    // FILE: scripts\entity\world\attached_location\warehouse_location.nut
    // context: warehouse_location.create.m.Description
    {
        en = "The warehouse of your company."
        es = "El almacén de tu compañía."
    }
    // context: warehouse_location.create.m.Stash.setID()
    // en = "warehouse"  // ID interno del alijo (setID), no se muestra
    // FILE: scripts\entity\world\locations\legendary\stronghold_trainer_location.nut
    // context: stronghold_trainer_location.getDescription
    {
        en = "The Fields of War"
        es = "Los Campos de Guerra"
    }
    // context: stronghold_trainer_location.onSpawned.m.Name
    {
        en = "Field of War"
        es = "Campo de Guerra"
    }
    // FILE: scripts\entity\world\locations\legendary\stronghold_waterskin_location.nut
    // context: stronghold_waterskin_location.getDescription
    {
        en = "An ancient graveyard."
        es = "Un antiguo cementerio."
    }
    // en = "Ancient Graveyard"
    // en base_es
    // FILE: scripts\entity\world\settlements\buildings\stronghold_management_building.nut
    // context: stronghold_management_building.create.m.Name
    {
        en = "Management"
        es = "Administración"
    }
    // context: stronghold_management_building.create.m.Description
    {
        en = "Manage your base"
        es = "Gestiona tu base"
    }
    // FILE: scripts\entity\world\settlements\situations\stronghold_overflow_situation.nut
    // context: stronghold_overflow_situation.create.m.Description
    {
        en = "You have too many items! Enter your keep and collect them before leaving the base."
        es = "¡Tienes demasiados objetos! Entra en tu torreón y recógelos antes de salir de la base."
    }
    // FILE: scripts\entity\world\settlements\situations\stronghold_well_supplied_ai_situation.nut
    // en = "Well Supplied"
    // en base_es
    // context: stronghold_well_supplied_ai_situation.create.m.Description
    {
        en = "This place has been recently supplied with fresh wares, and shops will now have more items for sale."
        es = "Este lugar ha sido abastecido recientemente con productos frescos, y ahora las tiendas tendrán más objetos a la venta."
    }
    // en = "Trade with %settlement% is prospering, my friend! Safe roads and full stocks, let's hope it stays this way..."
    // en base_es
    // en = "My cousin over in %settlement% keeps bragging about how good they have it there. Well stocked market stands and all. Not like this rotten place."
    // en base_es
    // en = "<actor:str> now is <name:str>"
    // en base_es
    // en = "<actor:str> no longer is <name:str>"
    // en base_es
    // FILE: scripts\entity\world\settlements\situations\stronghold_well_supplied_situation.nut
    // context: stronghold_well_supplied_situation.create.m.Descriptions
    {
        en = "The few merchants that venture to this settlement have little to gain."
        es = "Los pocos mercaderes que se aventuran hasta este asentamiento tienen poco que ganar."
    }
    // context: stronghold_well_supplied_situation.create.m.Descriptions
    {
        en = "Your fort is one among many, leading to mediocre prices for your goods."
        es = "Tu fuerte es uno entre muchos, así que tus mercancías se venden a precios mediocres."
    }
    // context: stronghold_well_supplied_situation.create.m.Descriptions
    {
        en = "With no noble house asking for tariffs, you can get very good prices for your goods."
        es = "Sin ninguna casa noble que exija aranceles, puedes obtener muy buenos precios por tus mercancías."
    }
    // context: stronghold_well_supplied_situation.create.m.Descriptions
    {
        en = "As the lords of a grand stronghold, merchants offer you excellent prices and ship in their most rare wares."
        es = "Como eres señor de un gran bastión, los mercaderes te ofrecen precios excelentes y te traen sus mercancías más raras."
    }
    // en = "The "
    // context: stronghold_well_supplied_situation.defineName
    {
        // final_name += company_name + "'s boon";
        // Lo compone en castellano stronghold.nut; esto queda por si el
        // enganche no se instala.
        mode = "pattern"
        en = "The <company:str>'s boon"
        es = "Comercio de <company>"
    }
    // en = "<actor:str> now has <name:str>"
    // en base_es
    // en = "<actor:str> no longer has <name:str>"
    // en base_es
    // FILE: scripts\entity\world\settlements\stronghold_hamlet.nut
    // en = "Fortress"
    // en base_es
    // context: stronghold_hamlet.create.m.UIDescription
    {
        en = "Your hamlet"
        es = "Tu aldea"
    }
    // context: stronghold_hamlet.updateTown.getLabel()
    // en = "<this.getLabel(name).Text>"  // asignación de etiqueta en código, no es texto visible
    // context: stronghold_hamlet.updateTown.getLabel()
    // en = "<this.getLabel(name).Visible>"  // asignación de visibilidad en código, no es texto visible
    // FILE: scripts\entity\world\settlements\stronghold_player_base.nut
    // context: stronghold_player_base.getTooltip.ret.push().text.format()
    {
        // text = format("\n Currently upgrading to a %s", this.getSizeName(true))
        mode = "pattern"
        en = "\n Currently upgrading to a <size:str>"
        es = "\n Mejora en curso: <size:m>"
    }
    // context: stronghold_player_base.onEnter.::Stronghold.StrongholdScreen.updateData()
    // en = "Assets"  // clave de módulo pasada a updateData(), no se muestra
    // context: stronghold_player_base.updateTown.m.UIDescription.format()
    {
        // this.m.UIDescription = format("Your %s", this.getSizeName());
        mode = "pattern"
        en = "Your <size:str>"
        es = "Tu <size:m>"
    }
    // context: stronghold_player_base.defineName
    // El nombre de la base es compañía + "'s " (o "' " si acaba en s) + nivel.
    // Un patrón por nivel y no uno con <size:t>: una regla «<x>'s <y>» casaría
    // con cualquier posesivo inglés que llegue sin par.
    {
        mode = "pattern"
        en = "<company:str>'s Hamlet"
        es = "Aldea de <company>"
    }
    {
        mode = "pattern"
        en = "<company:str>' Hamlet"
        es = "Aldea de <company>"
    }
    {
        mode = "pattern"
        en = "<company:str>'s Outpost"
        es = "Puesto avanzado de <company>"
    }
    {
        mode = "pattern"
        en = "<company:str>' Outpost"
        es = "Puesto avanzado de <company>"
    }
    {
        mode = "pattern"
        en = "<company:str>'s Fort"
        es = "Fuerte de <company>"
    }
    {
        mode = "pattern"
        en = "<company:str>' Fort"
        es = "Fuerte de <company>"
    }
    {
        mode = "pattern"
        en = "<company:str>'s Castle"
        es = "Castillo de <company>"
    }
    {
        mode = "pattern"
        en = "<company:str>' Castle"
        es = "Castillo de <company>"
    }
    {
        mode = "pattern"
        en = "<company:str>'s Stronghold"
        es = "Bastión de <company>"
    }
    {
        mode = "pattern"
        en = "<company:str>' Stronghold"
        es = "Bastión de <company>"
    }
    // en = "lighting"
    // context: stronghold_player_base.buildWarehouseLocation.locationDef
    // en = "<::Stronghold.Locations[>Warehouse<]>"  // clave de tabla interna (Locations["Warehouse"]), no se muestra
    // FILE: scripts\events\events\stronghold_attackers_event.nut
    // context: stronghold_attackers_event.create.m.Title
    {
        en = "Meanwhile..."
        es = "Mientras tanto..."
    }
    // en = "A"
    // context: stronghold_attackers_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_45.png[/img]Your scouts have informed you that a troop of enemies is approaching %destination%, hailing from a place called '%origin%', towards the %direction%."
        es = "[img]gfx/ui/events/event_45.png[/img]Tus exploradores te informan de que una tropa de enemigos se acerca a %destination%, procedente de un lugar llamado «%origin%», situado al %direction%."
    }
    // en = "Prepare to march."
    // en base_es
    // context: stronghold_attackers_event.onPrepareVariables._vars.push()
    // en = "destination"  // nombre de variable de plantilla (%destination%), no se muestra
    // en = "origin"
    // en = "direction"
    // FILE: scripts\events\mod_stronghold\stronghold_caravan_gifts_event.nut
    // context: stronghold_caravan_gifts_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_45.png[/img]Your caravan has arrived at %destination%. The gifts have been well received, and your reputation with %destinationFaction% has increased by %reputation%."
        es = "[img]gfx/ui/events/event_45.png[/img]Tu caravana ha llegado a %destination%. Los regalos han sido bien recibidos y tu reputación con %destinationFaction% ha aumentado en %reputation%."
    }
    // context: stronghold_caravan_gifts_event.onPrepareVariables._vars.push()
    // en = "reputation"  // nombre de variable de plantilla (%reputation%), no se muestra
    // FILE: scripts\events\mod_stronghold\stronghold_intro_event.nut
    // context: stronghold_intro_event.create.requirementsText
    {
        // El texto del evento llega entero: bienvenida, requisitos, funciones,
        // puerto y cierre se montan con += y coloredText(), que envuelve cada
        // pieza en [color=...][/color]. Una sola regla con una pieza :t por
        // tramo; las piezas de color tienen sus reglas justo debajo.
        mode = "pattern"
        en = "Welcome to Stronghold. Here you can see what you need to build your base. You will start with a small <n1:str>, which can later be upgraded to unlock more features.\n\nBuilding a <n2:str> requires: <reqs:str>\n\n Building a <n3:str> will unlock these features: \n<unlocks:str>\n\n Also, you <coastal:str>\n\n Once you've built the <n4:str>, click the large fortification in the background to open the management menu.<cierre:str>"
        es = "Ha llegado la hora de fundar tu propia base. Aquí puedes ver lo que necesitas para construir tu base. Empezarás con un <n1:m> pequeño, que más adelante podrás mejorar para desbloquear más funciones.\n\nConstruir un <n2:m> requiere: <reqs:t>\n\n Construir un <n3:m> desbloqueará estas funciones: \n<unlocks:t>\n\n Además, <coastal:t>\n\n Cuando hayas construido el <n4:m>, haz clic en la gran fortificación del fondo para abrir el menú de gestión.<cierre:t>"
    }
    // context: stronghold_intro_event.create (renownText + moneyText + tileText + contractText)
    {
        mode = "pattern"
        en = "<c1:tag>\n-Having at least <renombre:val> renown (currently: <actual:val>).[/color]<c2:tag>\n-Price: <precio:val> crowns.[/color]<c3:tag>\n-Standing on an empty tile.[/color]<c4:tag>\n-Not having an active contract.[/color]"
        es = "<c1>\n-Tener al menos <renombre> de renombre (ahora: <actual>).[/color]<c2>\n-Precio: <precio> coronas.[/color]<c3>\n-Estar en una casilla vacía.[/color]<c4>\n-No tener ningún contrato activo.[/color]"
    }
    // context: stronghold_intro_event.create.coastalText.coloredText()
    {
        mode = "pattern"
        en = "<c:tag>you will be able to build a port here.[/color]"
        es = "<c>podrás construir un puerto aquí.[/color]"
    }
    // context: stronghold_intro_event.create.coastalText.coloredText()
    {
        mode = "pattern"
        en = "<c:tag>you won't be able to build a port here, as you're not close enough to the sea.[/color]"
        es = "<c>no podrás construir un puerto aquí, porque no estás lo bastante cerca del mar.[/color]"
    }
    // context: stronghold_intro_event.create.coloredText().format()
    {
        // requirementsText += coloredText(format("\n\nYou can build a %s!", name)) + " Do you wish to proceed?"
        mode = "pattern"
        en = "<c:tag>\n\nYou can build a <name:str>![/color] Do you wish to proceed?"
        es = "<c>\n\n¡Puedes construir un <name:m>![/color] ¿Quieres continuar?"
    }
    // context: stronghold_intro_event.create.A_options.Text.format()
    {
        // Text = format("Yes, build a %s here", name),
        mode = "pattern"
        en = "Yes, build a <name:str> here"
        es = "Sí, construir aquí un <name:m>"
    }
    // en = "No"
    // en base_es
    // context: stronghold_intro_event.create.coloredText()
    {
        // requirementsText += coloredText("\n\nYou cannot build a " + name + "!", false) + " Return when you have fulfilled all the requirements."
        mode = "pattern"
        en = "<c:tag>\n\nYou cannot build a <name:str>![/color] Return when you have fulfilled all the requirements."
        es = "<c>\n\n¡No puedes construir un <name:m>![/color] Vuelve cuando cumplas todos los requisitos."
    }
    // en = "Alright."
    // en base_es
    // context: stronghold_intro_event.create.m.Screens.push().Text
    {
        en = "Are you sure? You will need a strong company to repel attackers."
        es = "¿Estás seguro? Necesitarás una compañía fuerte para repeler a los atacantes."
    }
    // context: stronghold_intro_event.create.m.Screens.push().Options.Text
    {
        en = "Yes"
        es = "Sí"
    }
    // FILE: scripts\factions\actions\stronghold_guard_base_action.nut
    // context: stronghold_guard_base_action.onExecute.party._faction.spawnEntity()
    {
        // local party = _faction.spawnEntity(playerBase.getTile(), "Mercenary guards of " + playerBase.getName(), true, this.Const.World.Spawn.Mercenaries, partyStrength);
        mode = "pattern"
        en = "Mercenary guards of <name:str>"
        es = "Guardia mercenaria de <name>"
    }
    // context: stronghold_guard_base_action.onExecute.party.setDescription().format()
    {
        // party.setDescription(format("A band of mercenaries defending the %s.", playerBase.getSizeName()));
        mode = "pattern"
        en = "A band of mercenaries defending the <size:str>."
        es = "Una banda de mercenarios que defiende tu <size:m>."
    }
    // FILE: scripts\factions\actions\stronghold_patrol_roads_action.nut
    // context: stronghold_patrol_roads_action.onExecute.party._faction.spawnEntity()
    {
        // local party = _faction.spawnEntity(playerBase.getTile(), "Mercenary patrol of " + playerBase.getName(), true, this.Const.World.Spawn.Mercenaries, partyStrength);
        mode = "pattern"
        en = "Mercenary patrol of <name:str>"
        es = "Patrulla mercenaria de <name>"
    }
    // context: stronghold_patrol_roads_action.onExecute.party.setDescription()
    {
        en = "A band of mercenaries patrolling the roads."
        es = "Una banda de mercenarios que patrulla los caminos."
    }
    // FILE: scripts\factions\actions\stronghold_send_caravan_action.nut
    // context: stronghold_send_caravan_action.onExecute.party._faction.spawnEntity()
    {
        // local party = _faction.spawnEntity(playerBase.getTile(), "Caravan of " + playerBase.getName(), true, this.Const.World.Spawn.Caravan, 50);
        mode = "pattern"
        en = "Caravan of <name:str>"
        es = "Caravana de <name>"
    }
    // context: stronghold_send_caravan_action.onExecute.party.setDescription()
    {
        en = "A caravan from your stronghold, escorted by mercenaries"
        es = "Una caravana de tu bastión, escoltada por mercenarios"
    }
    // FILE: scripts\factions\stronghold_player_faction.nut
    // context: stronghold_player_faction.onUpdateRoster.character.setTitle()
    {
        en = " the Castellan"
        es = " el Alcaide"
    }
    // FILE: scripts\skills\effects_world\stronghold_well_fed_effect.nut
    // context: stronghold_well_fed_effect.create.m.Name
    {
        en = "Well fed"
        es = "Bien alimentado"
    }
    // context: stronghold_well_fed_effect.getDescription
    {
        en = "This character feels energized after eating well."
        es = "Este personaje se siente lleno de energía tras haber comido bien."
    }
    // context: stronghold_well_fed_effect.getTooltip.timeText
    {
        // local timeText = "Will be gone in " + timeRemaining + " days.";
        mode = "pattern"
        en = "Will be gone in <days:int> days."
        es = "Desaparecerá en <days> días."
    }
    // context: stronghold_well_fed_effect.getTooltip.timeText
    {
        en = "Will be gone by tomorrow."
        es = "Desaparecerá mañana."
    }
    // en = "<bonus:val_tag> Resolve"
    // en base_es
    // en = "<v:int_tag> Hitpoints"
    // en base_es
    // en = "<v:val_tag> Max Fatigue"
    // en base_es
    // FILE: scripts\ui\screens\stronghold\modules\stronghold_screen_buildings_module.nut
    // context: stronghold_screen_buildings_module.getUIData.requirements.Text
    {
        // Text = "Maximum amount of buildings for this base level: " + (this.getTown().getActiveBuildings().len() - 2) + " / " + (this.getTown().getMaxBuildings() - 2), // minus two for management building and marketplace
        mode = "pattern"
        en = "Maximum amount of buildings for this base level: <current:int> / <max:int>"
        es = "Número máximo de edificios para este nivel de base: <current> / <max>"
    }
    // FILE: scripts\ui\screens\stronghold\modules\stronghold_screen_main_module.nut
    // context: stronghold_screen_main_module.changeBaseName.getTown().getLabel()
    // en = "<this.getTown().getLabel(name).Text>"  // asignación de etiqueta en código, no es texto visible
    // context: stronghold_screen_main_module.changeBaseName.unit.setName()
    // en = "Mercenary guards of <_data>"  // el mismo patrón que stronghold_guard_base_action
    // FILE: scripts\ui\screens\stronghold\modules\stronghold_screen_misc_module.nut
    // context: stronghold_screen_misc_module.onSendGift.party.playerFaction.spawnEntity()
    {
        // local party = playerFaction.spawnEntity(playerBase.getTile(), "Giftbearers of " + playerBase.getName(), true, this.Const.World.Spawn.Caravan, 100);
        mode = "pattern"
        en = "Giftbearers of <name:str>"
        es = "Portadores de regalos de <name>"
    }
    // context: stronghold_screen_misc_module.onSendGift.party.setDescription()
    {
        // party.setDescription("A caravan bringing gifts to " + targetSettlement.getName());
        mode = "pattern"
        en = "A caravan bringing gifts to <settlement:str>"
        es = "Una caravana que lleva regalos a <settlement>"
    }
    // en = "Hitpoints"
    // en base_es
    // context: stronghold_screen_misc_module.onTrainBrother.attrKey
    // en = "Bravery"  // clave de atributo interna (attrKey), no se muestra
    // context: stronghold_screen_misc_module.onTrainBrother.attrKey
    // en = "Stamina"  // clave de atributo interna (attrKey), no se muestra
    // en = "Initiative"
    // en base_es
    // context: stronghold_screen_misc_module.onHireMercenaries.party.playerFaction.spawnEntity()
    {
        // local party = playerFaction.spawnEntity(playerBase.getTile(), "Mercenary band of " + playerBase.getName(), true, this.Const.World.Spawn.Mercenaries, partyStrength);
        mode = "pattern"
        en = "Mercenary band of <name:str>"
        es = "Banda mercenaria de <name>"
    }
    // Cuando conviven varias partidas con el mismo nombre, faction.nut les
    // antepone el ordinal ("2nd Mercenary guards of X"), como a las compañías
    // nobles del base, y los patrones de arriba no casan con él delante. Un
    // patrón por ordinal y partida, hasta el sexto como en el base. «Guardia» va
    // en singular colectivo para que el ordinal concuerde.
    { mode = "pattern", en = "1st Mercenary guards of <name:str>", es = "Primera guardia mercenaria de <name>" }
    { mode = "pattern", en = "2nd Mercenary guards of <name:str>", es = "Segunda guardia mercenaria de <name>" }
    { mode = "pattern", en = "3rd Mercenary guards of <name:str>", es = "Tercera guardia mercenaria de <name>" }
    { mode = "pattern", en = "4th Mercenary guards of <name:str>", es = "Cuarta guardia mercenaria de <name>" }
    { mode = "pattern", en = "5th Mercenary guards of <name:str>", es = "Quinta guardia mercenaria de <name>" }
    { mode = "pattern", en = "6th Mercenary guards of <name:str>", es = "Sexta guardia mercenaria de <name>" }
    { mode = "pattern", en = "1st Mercenary patrol of <name:str>", es = "Primera patrulla mercenaria de <name>" }
    { mode = "pattern", en = "2nd Mercenary patrol of <name:str>", es = "Segunda patrulla mercenaria de <name>" }
    { mode = "pattern", en = "3rd Mercenary patrol of <name:str>", es = "Tercera patrulla mercenaria de <name>" }
    { mode = "pattern", en = "4th Mercenary patrol of <name:str>", es = "Cuarta patrulla mercenaria de <name>" }
    { mode = "pattern", en = "5th Mercenary patrol of <name:str>", es = "Quinta patrulla mercenaria de <name>" }
    { mode = "pattern", en = "6th Mercenary patrol of <name:str>", es = "Sexta patrulla mercenaria de <name>" }
    { mode = "pattern", en = "1st Caravan of <name:str>", es = "Primera caravana de <name>" }
    { mode = "pattern", en = "2nd Caravan of <name:str>", es = "Segunda caravana de <name>" }
    { mode = "pattern", en = "3rd Caravan of <name:str>", es = "Tercera caravana de <name>" }
    { mode = "pattern", en = "4th Caravan of <name:str>", es = "Cuarta caravana de <name>" }
    { mode = "pattern", en = "5th Caravan of <name:str>", es = "Quinta caravana de <name>" }
    { mode = "pattern", en = "6th Caravan of <name:str>", es = "Sexta caravana de <name>" }
    { mode = "pattern", en = "1st Giftbearers of <name:str>", es = "Primeros portadores de regalos de <name>" }
    { mode = "pattern", en = "2nd Giftbearers of <name:str>", es = "Segundos portadores de regalos de <name>" }
    { mode = "pattern", en = "3rd Giftbearers of <name:str>", es = "Terceros portadores de regalos de <name>" }
    { mode = "pattern", en = "4th Giftbearers of <name:str>", es = "Cuartos portadores de regalos de <name>" }
    { mode = "pattern", en = "5th Giftbearers of <name:str>", es = "Quintos portadores de regalos de <name>" }
    { mode = "pattern", en = "6th Giftbearers of <name:str>", es = "Sextos portadores de regalos de <name>" }
    { mode = "pattern", en = "1st Mercenary band of <name:str>", es = "Primera banda mercenaria de <name>" }
    { mode = "pattern", en = "2nd Mercenary band of <name:str>", es = "Segunda banda mercenaria de <name>" }
    { mode = "pattern", en = "3rd Mercenary band of <name:str>", es = "Tercera banda mercenaria de <name>" }
    { mode = "pattern", en = "4th Mercenary band of <name:str>", es = "Cuarta banda mercenaria de <name>" }
    { mode = "pattern", en = "5th Mercenary band of <name:str>", es = "Quinta banda mercenaria de <name>" }
    { mode = "pattern", en = "6th Mercenary band of <name:str>", es = "Sexta banda mercenaria de <name>" }
    { en = "1st Freed mercenaries", es = "Primeros mercenarios liberados" }
    { en = "2nd Freed mercenaries", es = "Segundos mercenarios liberados" }
    { en = "3rd Freed mercenaries", es = "Terceros mercenarios liberados" }
    { en = "4th Freed mercenaries", es = "Cuartos mercenarios liberados" }
    { en = "5th Freed mercenaries", es = "Quintos mercenarios liberados" }
    { en = "6th Freed mercenaries", es = "Sextos mercenarios liberados" }
    // context: stronghold_screen_misc_module.onHireMercenaries.party.setDescription()
    {
        en = "A band of mercenaries accompanying your party."
        es = "Una banda de mercenarios que acompaña a tu grupo."
    }
    // FILE: scripts\ui\screens\stronghold\modules\stronghold_screen_stash_module.nut
    // context: stronghold_screen_stash_module.getUIData._ret.SubTitle
    {
        en = "Your Warehouse"
        es = "Tu almacén"
    }
    // FILE: scripts\ui\screens\stronghold\stronghold_screen.nut
    // en = "show"
]
::Rosetta.add(rosetta, pairs);
