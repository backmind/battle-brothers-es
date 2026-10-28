if (!("Rosetta" in getroottable())) return;
if (::Hooks.SQClass.ModVersion(::Rosetta.Version) < ::Hooks.SQClass.ModVersion("0.5.0")) return;

local rosetta = {
    mod = {id = "mod_sellswords", version = "8.5.2"}
    author = "..."
    lang = "es"
}
local pairs = [
    // FILE: mod_sellswords\config\a_sellswords_character_names.nut
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "William III"
        es = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "John VI"
        es = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Roger de Flor"
        es = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Götz von Berlich"
        es = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Sir John Chandos"
        es = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Francisco II"
        es = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "János VI"
        es = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Thomas Montagu"
        es = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Michael II"
        es = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Philip of Swabia"
        es = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Geoffrey Charny"
        es = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Gaspar Guzmán"
        es = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "René of Anjou"
        es = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Bertrand de Born"
        es = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Guy of Lusignan"
        es = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Jean de Vienne"
        es = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "James St. George"
        es = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Richard FitzGil"
        es = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Thibaut Chamgn"
        es = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Alfonso Albuque"
        es = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Juan de Cueva"
        es = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Charles of Anjou"
        es = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Stephen of Blois"
        es = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Philip III"
        es = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Fulk IV of Anjou"
        es = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Tancred Sicily"
        es = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Raymond Poiters"
        es = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Baldwin Boulogne"
        es = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Bohemond Taranto"
        es = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Stephen Tournai"
        es = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Henry de Bohun"
        es = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Conan Brittany"
        es = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Gilbert Clare"
        es = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Hubert de Burgh"
        es = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Ralph de Gael"
        es = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Richard Clare"
        es = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Simon de Montfort"
        es = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Richard V"
        es = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "William of Ypres"
        es = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Robert de Vere"
        es = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "John de Warenne"
        es = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Abyss de Cranes"
        es = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Emo the Dark"
        es = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Breaky de Devo"
        es = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Son von Satan"
        es = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Rygar III"
        es = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Chiru of Hanguk"
        es = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Grenik de Slav"
        es = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Abyss von Crane"
        es = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Luft the Rat"
        es = ""
    }
    // context: ::Const.Strings.crBaronNames
    {
        en = "Lord Charles"
        es = ""
    }
    // context: ::Const.Strings.crBaronNames
    {
        en = "Lord Louis"
        es = ""
    }
    // context: ::Const.Strings.crBaronNames
    {
        en = "Lord Carloman"
        es = ""
    }
    // context: ::Const.Strings.crBaronNames
    {
        en = "Lord Eudes"
        es = ""
    }
    // context: ::Const.Strings.crBaronNames
    {
        en = "Lord Robert"
        es = ""
    }
    // context: ::Const.Strings.crBaronNames
    {
        en = "Lord Raoul"
        es = ""
    }
    // context: ::Const.Strings.crBaronNames
    {
        en = "Lord Lothaire"
        es = ""
    }
    // context: ::Const.Strings.crBaronNames
    {
        en = "Lord Hugues"
        es = ""
    }
    // context: ::Const.Strings.crBaronNames
    {
        en = "Lord Henri"
        es = ""
    }
    // context: ::Const.Strings.crBaronNames
    {
        en = "Lord Philippe"
        es = ""
    }
    // context: ::Const.Strings.crBaronNames
    {
        en = "Lord Jean"
        es = ""
    }
    // context: ::Const.Strings.crBaronNames
    {
        en = "Lord NapoleonIer"
        es = ""
    }
    // context: ::Const.Strings.crBlacksmithNames
    {
        en = "Muradin"
        es = ""
    }
    // context: ::Const.Strings.crBlacksmithNames
    {
        en = "Modimus"
        es = ""
    }
    // context: ::Const.Strings.crBlacksmithNames
    {
        en = "Aegrim"
        es = ""
    }
    // context: ::Const.Strings.crBlacksmithNames
    {
        en = "Vanndar"
        es = ""
    }
    // context: ::Const.Strings.crBlacksmithNames
    {
        en = "Thane"
        es = ""
    }
    // context: ::Const.Strings.crBlacksmithNames
    {
        en = "Baelgun"
        es = ""
    }
    // en = "Grim"
    // en base_es
    // context: ::Const.Strings.crBlacksmithTitles
    {
        en = "Bronzebeard"
        es = ""
    }
    // context: ::Const.Strings.crBlacksmithTitles
    {
        en = "Stormheart"
        es = ""
    }
    // context: ::Const.Strings.crBlacksmithTitles
    {
        en = "Flamebeard"
        es = ""
    }
    // context: ::Const.Strings.crBlacksmithTitles
    {
        en = "Stormpike"
        es = ""
    }
    // context: ::Const.Strings.crBlacksmithTitles
    {
        en = "Stonehearth"
        es = ""
    }
    // context: ::Const.Strings.crBlacksmithTitles
    {
        en = "Hammerfall"
        es = ""
    }
    // context: ::Const.Strings.crBlacksmithTitles
    {
        en = "Thunderbrew "
        es = ""
    }
    // context: ::Const.Strings.crDesperadoNames
    {
        en = "Foltest"
        es = ""
    }
    // context: ::Const.Strings.crDesperadoNames
    {
        en = "Radovid"
        es = ""
    }
    // context: ::Const.Strings.crDesperadoNames
    {
        en = "Henselt"
        es = ""
    }
    // context: ::Const.Strings.crDesperadoNames
    {
        en = "Keira Metz"
        es = ""
    }
    // context: ::Const.Strings.crDesperadoNames
    {
        en = "Dijkstra"
        es = ""
    }
    // context: ::Const.Strings.crDesperadoNames
    {
        en = "Vernon Roche"
        es = ""
    }
    // context: ::Const.Strings.crDesperadoNames
    {
        en = "John Natalis"
        es = ""
    }
    // context: ::Const.Strings.crDesperadoNames
    {
        en = "Dandelion"
        es = ""
    }
    // context: ::Const.Strings.crDesperadoNames
    {
        en = "Thaler"
        es = ""
    }
    // context: ::Const.Strings.crDesperadoNames
    {
        en = "John Calveit"
        es = ""
    }
    // context: ::Const.Strings.crDesperadoNames
    {
        en = "Morvran Voorhis"
        es = ""
    }
    // context: ::Const.Strings.crDesperadoNames
    {
        en = "Stefan Skellen"
        es = ""
    }
    // context: ::Const.Strings.crDesperadoNames
    {
        en = "Cahir"
        es = ""
    }
    // context: ::Const.Strings.crDesperadoNames
    {
        en = "James Hind"
        es = ""
    }
    // context: ::Const.Strings.crDesperadoNames
    {
        en = "Cartouche"
        es = ""
    }
    // context: ::Const.Strings.crDesperadoNames
    {
        en = "Hannikel"
        es = ""
    }
    // context: ::Const.Strings.crDesperadoNames
    {
        en = "Eppelein"
        es = ""
    }
    // context: ::Const.Strings.crDesperadoNames
    {
        en = "Schinderhannes"
        es = ""
    }
    // context: ::Const.Strings.crDesperadoNames
    {
        en = "Boarische Hiasl"
        es = ""
    }
    // context: ::Const.Strings.crDesperadoNames
    {
        en = "Hans Kohlhase"
        es = ""
    }
    // context: ::Const.Strings.crDesperadoNames
    {
        en = "Mathias Kneibl"
        es = ""
    }
    // context: ::Const.Strings.crDesperadoTitles
    {
        en = "the Knight Slayer"
        es = ""
    }
    // context: ::Const.Strings.crDesperadoTitles
    {
        en = "the Wolfhunter"
        es = ""
    }
    // context: ::Const.Strings.crDesperadoTitles
    {
        en = "the Waking Flame"
        es = ""
    }
    // context: ::Const.Strings.crDesperadoTitles
    {
        en = "the Dragonborn"
        es = ""
    }
    // context: ::Const.Strings.crDesperadoTitles
    {
        en = "the Revager"
        es = ""
    }
    // context: ::Const.Strings.crDesperadoTitles
    {
        en = "the Unchained Aggressor"
        es = ""
    }
    // context: ::Const.Strings.crDesperadoTitles
    {
        en = "the Knightmare"
        es = ""
    }
    // context: ::Const.Strings.crDesperadoTitles
    {
        en = "the Scourge Harverster"
        es = ""
    }
    // context: ::Const.Strings.crDesperadoTitles
    {
        en = "the Infernal Guardian"
        es = ""
    }
    // context: ::Const.Strings.crDesperadoTitles
    {
        en = "the Indomitable Fury"
        es = ""
    }
    // context: ::Const.Strings.crDesperadoTitles
    {
        en = "the Conviction"
        es = ""
    }
    // context: ::Const.Strings.crDesperadoTitles
    {
        en = "the Flame Bringer"
        es = ""
    }
    // context: ::Const.Strings.crDesperadoTitles
    {
        en = "of the Nightfal"
        es = ""
    }
    // context: ::Const.Strings.crDesperadoTitles
    {
        en = "the Ironbane"
        es = ""
    }
    // context: ::Const.Strings.crDesperadoTitles
    {
        en = "of the Four Winds"
        es = ""
    }
    // context: ::Const.Strings.crDesperadoTitles
    {
        en = "the Savage Hero"
        es = ""
    }
    // context: ::Const.Strings.crDesperadoTitles
    {
        en = "the Vengeance Incarnate"
        es = ""
    }
    // context: ::Const.Strings.crDesperadoTitles
    {
        en = "the Leper"
        es = ""
    }
    // context: ::Const.Strings.crDesperadoTitles
    {
        en = "the Outlaw"
        es = ""
    }
    // context: ::Const.Strings.crHashshashinNames
    {
        en = "Abul Nuqoud"
        es = ""
    }
    // en = "Malik"
    // en base_es
    // context: ::Const.Strings.crHashshashinNames
    {
        en = "Kadar"
        es = ""
    }
    // context: ::Const.Strings.crHashshashinNames
    {
        en = "Ibn Jubayr"
        es = ""
    }
    // context: ::Const.Strings.crHashshashinNames
    {
        en = "Haytham"
        es = ""
    }
    // context: ::Const.Strings.crHashshashinNames
    {
        en = "Suleiman"
        es = ""
    }
    // context: ::Const.Strings.crHashshashinNames
    {
        en = "Manuel"
        es = ""
    }
    // context: ::Const.Strings.crHashshashinNames
    {
        en = "Yusuf"
        es = "Yusuf"
    }
    // context: ::Const.Strings.crHashshashinTitles
    {
        en = "Ibn-La Ahad"
        es = ""
    }
    // context: ::Const.Strings.crHashshashinTitles
    {
        en = "Vidic"
        es = ""
    }
    // context: ::Const.Strings.crHashshashinTitles
    {
        en = "Al-Sayf"
        es = ""
    }
    // context: ::Const.Strings.crHashshashinTitles
    {
        en = "ad-Din Sinan"
        es = ""
    }
    // context: ::Const.Strings.crHashshashinTitles
    {
        en = "the Lionheart"
        es = ""
    }
    // context: ::Const.Strings.crHashshashinTitles
    {
        en = "Hastings"
        es = ""
    }
    // context: ::Const.Strings.crHashshashinTitles
    {
        en = "Savonarola"
        es = ""
    }
    // context: ::Const.Strings.crHashshashinTitles
    {
        en = "Kaczmarek"
        es = ""
    }
    // context: ::Const.Strings.crHashshashinTitles
    {
        en = "Barleti"
        es = ""
    }
    // context: ::Const.Strings.crHashshashinTitles
    {
        en = "Tazim"
        es = ""
    }
    // en = "Harald"
    // en base_es
    // context: ::Const.Strings.crBarbarianChampionNames
    {
        en = "Hildr"
        es = ""
    }
    // context: ::Const.Strings.crBarbarianChampionNames
    {
        en = "Raud"
        es = ""
    }
    // context: ::Const.Strings.crBarbarianChampionNames
    {
        en = "Steinunn"
        es = ""
    }
    // context: ::Const.Strings.crBarbarianChampionNames
    {
        en = "Egill"
        es = "Egill"
    }
    // context: ::Const.Strings.crBarbarianChampionNames
    {
        en = "Steinvor"
        es = ""
    }
    // context: ::Const.Strings.crBarbarianChampionNames
    {
        en = "Thorkell"
        es = ""
    }
    // context: ::Const.Strings.crBarbarianChampionNames
    {
        en = "Rusla"
        es = ""
    }
    // context: ::Const.Strings.crBarbarianChampionNames
    {
        en = "Embla"
        es = "Embla"
    }
    // context: ::Const.Strings.crBarbarianChampionNames
    {
        en = "Hallfrid"
        es = ""
    }
    // context: ::Const.Strings.crBarbarianChampionNames
    {
        en = "Hrodgeir"
        es = ""
    }
    // context: ::Const.Strings.crBarbarianChampionNames
    {
        en = "Arinbjorn"
        es = ""
    }
    // context: ::Const.Strings.crBarbarianChampionNames
    {
        en = "Tyrkir"
        es = ""
    }
    // context: ::Const.Strings.crBarbarianChampionNames
    {
        en = "Sorli"
        es = ""
    }
    // context: ::Const.Strings.crBarbarianChampionNames
    {
        en = "Stakar"
        es = ""
    }
    // context: ::Const.Strings.crBarbarianChampionNames
    {
        en = "Authulf"
        es = ""
    }
    // context: ::Const.Strings.crBarbarianChampionTitles
    {
        en = "Bluetooth"
        es = ""
    }
    // context: ::Const.Strings.crBarbarianChampionTitles
    {
        en = "Fairhair"
        es = ""
    }
    // context: ::Const.Strings.crBarbarianChampionTitles
    {
        en = "Lodbrok"
        es = ""
    }
    // context: ::Const.Strings.crBarbarianChampionTitles
    {
        en = "Sighvatsdottir"
        es = ""
    }
    // context: ::Const.Strings.crBarbarianChampionTitles
    {
        en = "the Tall"
        es = "el Alto"
    }
    // context: ::Const.Strings.crBarbarianChampionTitles
    {
        en = "Skallagrimsson"
        es = ""
    }
    // context: ::Const.Strings.crBarbarianChampionTitles
    {
        en = "the White"
        es = "la Blanca"
    }
    // context: ::Const.Strings.crBarbarianChampionTitles
    {
        en = "the Steel-Forged"
        es = ""
    }
    // context: ::Const.Strings.crBarbarianChampionTitles
    {
        en = "the Raven Cut"
        es = ""
    }
    // en = "the Menace"
    // en base_es
    // context: ::Const.Strings.crBarbarianChampionTitles
    {
        en = "the Giantslayer"
        es = ""
    }
    // context: ::Const.Strings.FemaleKnightNames
    {
        en = "Dame Jean"
        es = ""
    }
    // context: ::Const.Strings.FemaleKnightNames
    {
        en = "Dame Eula"
        es = ""
    }
    // context: ::Const.Strings.FemaleKnightNames
    {
        en = "Dame Hertha"
        es = ""
    }
    // context: ::Const.Strings.FemaleKnightNames
    {
        en = "Dame Vennessa"
        es = ""
    }
    // context: ::Const.Strings.FemaleKnightNames
    {
        en = "Dame Amber"
        es = ""
    }
    // context: ::Const.Strings.FemaleKnightNames
    {
        en = "Dame Klee"
        es = ""
    }
    // context: ::Const.Strings.FemaleKnightNames
    {
        en = "Dame Lisa"
        es = ""
    }
    // context: ::Const.Strings.FemaleKnightNames
    {
        en = "Dame Sucrose"
        es = ""
    }
    // context: ::Const.Strings.FemaleKnightNames
    {
        en = "Dame Noelle"
        es = ""
    }
    // context: ::Const.Strings.FemaleKnightNames
    {
        en = "Dame Margaret"
        es = ""
    }
    // context: ::Const.Strings.FemaleKnightNames
    {
        en = "Dame Maria"
        es = ""
    }
    // context: ::Const.Strings.FemaleKnightNames
    {
        en = "Dame Centaurea"
        es = ""
    }
    // context: ::Const.Strings.FemaleKnightNames
    {
        en = "Dame Senomy"
        es = ""
    }
    // context: ::Const.Strings.FemaleKnightNames
    {
        en = "Dame Willow"
        es = ""
    }
    // context: ::Const.Strings.FemaleKnightNames
    {
        en = "Dame Liz"
        es = ""
    }
    // context: ::Const.Strings.LightSwordsmanNames
    {
        en = "Johannes Liechtenauer"
        es = ""
    }
    // context: ::Const.Strings.LightSwordsmanNames
    {
        en = "Sigmund Ringeck"
        es = ""
    }
    // context: ::Const.Strings.LightSwordsmanNames
    {
        en = "Fiore dei Liberi"
        es = ""
    }
    // context: ::Const.Strings.LightSwordsmanNames
    {
        en = "Kamiizumi Nobutsuna"
        es = ""
    }
    // context: ::Const.Strings.LightSwordsmanNames
    {
        en = "Donald McBane"
        es = ""
    }
    // context: ::Const.Strings.LightSwordsmanNames
    {
        en = "Joseph Bologne"
        es = ""
    }
    // context: ::Const.Strings.LightSwordsmanNames
    {
        en = "Gyorgy Thury"
        es = ""
    }
    // context: ::Const.Strings.LightSwordsmanNames
    {
        en = "William Marshal"
        es = ""
    }
    // context: ::Const.Strings.LightSwordsmanNames
    {
        en = "Antonio Manciolino"
        es = ""
    }
    // context: ::Const.Strings.LightSwordsmanNames
    {
        en = "Camillo Agrippa"
        es = ""
    }
    // context: ::Const.Strings.LightSwordsmanNames
    {
        en = "Giacomo di Grassi"
        es = ""
    }
    // context: ::Const.Strings.LightSwordsmanNames
    {
        en = "Angelo Viggiani"
        es = ""
    }
    // context: ::Const.Strings.LightSwordsmanNames
    {
        en = "George Silver"
        es = ""
    }
    // context: ::Const.Strings.LightSwordsmanNames
    {
        en = "Henry de Sainct-Didier"
        es = ""
    }
    // context: ::Const.Strings.SergeantTitles
    {
        en = "the Defender of the Weak"
        es = ""
    }
    // context: ::Const.Strings.SergeantTitles
    {
        en = "the Hardiness"
        es = ""
    }
    // context: ::Const.Strings.SergeantTitles
    {
        en = "the Relentless Assault"
        es = ""
    }
    // context: ::Const.Strings.SergeantTitles
    {
        en = "the Vengeance Aura"
        es = ""
    }
    // context: ::Const.Strings.SergeantTitles
    {
        en = "the Steed of Glory"
        es = ""
    }
    // context: ::Const.Strings.SergeantTitles
    {
        en = "the Softened Blows"
        es = ""
    }
    // context: ::Const.Strings.SergeantTitles
    {
        en = "the Luminescence"
        es = ""
    }
    // context: ::Const.Strings.SergeantTitles
    {
        en = "the Law and Order"
        es = ""
    }
    // context: ::Const.Strings.SergeantTitles
    {
        en = "the Vim and Vigor"
        es = ""
    }
    // context: ::Const.Strings.SergeantTitles
    {
        en = "the Lawbringer"
        es = ""
    }
    // context: ::Const.Strings.SellswordsNames
    {
        en = "Emo of Cutter"
        es = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Thallos"
        es = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Nymor"
        es = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Sylvan"
        es = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Aelius"
        es = "Aelius"
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Lior"
        es = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Faelon"
        es = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Eryndor"
        es = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Calanthor"
        es = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Isoldar"
        es = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Lysan"
        es = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Marisar"
        es = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Oran"
        es = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Tethyr"
        es = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Avenor"
        es = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Briarthorn"
        es = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Elowyn"
        es = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Faelorn"
        es = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Glyndor"
        es = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Hesperon"
        es = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Illyrion"
        es = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Junir"
        es = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Kael"
        es = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Lythan"
        es = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Miras"
        es = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Naidar"
        es = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Ophion"
        es = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Phaedron"
        es = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Quillar"
        es = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Roswyn"
        es = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Seraphor"
        es = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Talon"
        es = "Garra"
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Virel"
        es = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Wynor"
        es = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Xanthor"
        es = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Ysolde"
        es = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Zephyrus"
        es = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Bryndor"
        es = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Eirlan"
        es = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Melanthor"
        es = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Ondros"
        es = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Selenor"
        es = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Elyon"
        es = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Asteros"
        es = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Liraen"
        es = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Niar"
        es = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Orian"
        es = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Rhiandor"
        es = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Selindor"
        es = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Thalon"
        es = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Virelith"
        es = ""
    }
    // context: ::Const.Strings.WarlockTitles
    {
        en = "Twilight Vanquisher"
        es = ""
    }
    // context: ::Const.Strings.WarlockTitles
    {
        en = "the Hallowed"
        es = ""
    }
    // context: ::Const.Strings.WarlockTitles
    {
        en = "the Nightfall"
        es = ""
    }
    // context: ::Const.Strings.WarlockTitles
    {
        en = "Of the Shattered Sun"
        es = ""
    }
    // context: ::Const.Strings.WarlockTitles
    {
        en = "the Darkbinder"
        es = ""
    }
    // context: ::Const.Strings.WarlockTitles
    {
        en = "the Somber"
        es = ""
    }
    // en = "the Defiler"
    // en base_es
    // context: ::Const.Strings.WarlockTitles
    {
        en = "the Foul"
        es = ""
    }
    // context: ::Const.Strings.WarlockTitles
    {
        en = "the Decrepit"
        es = ""
    }
    // context: ::Const.Strings.WarlockTitles
    {
        en = "the Shadowlord"
        es = ""
    }
    // en = "Fleshrender"
    // en base_es
    // context: ::Const.Strings.crBerserkerTitles
    {
        en = "the Stormrider"
        es = ""
    }
    // context: ::Const.Strings.crBerserkerTitles
    {
        en = "the Deathbringer"
        es = ""
    }
    // context: ::Const.Strings.crBerserkerTitles
    {
        en = "Of the Vengeful"
        es = ""
    }
    // context: ::Const.Strings.crBerserkerTitles
    {
        en = "the Sundering"
        es = ""
    }
    // context: ::Const.Strings.crBerserkerTitles
    {
        en = "Worldcarver"
        es = ""
    }
    // context: ::Const.Strings.crBerserkerTitles
    {
        en = "Dire Reaver"
        es = ""
    }
    // context: ::Const.Strings.crBerserkerTitles
    {
        en = "the Cyclone"
        es = ""
    }
    // context: ::Const.Strings.crBerserkerTitles
    {
        en = "the Bloodcursed"
        es = ""
    }
    // context: ::Const.Strings.crBerserkerTitles
    {
        en = "Fierce Adamantite Ravager"
        es = ""
    }
    // context: ::Const.Strings.crBerserkerTitles
    {
        en = "the Skullcrusher"
        es = ""
    }
    // context: ::Const.Strings.crBerserkerTitles
    {
        en = "the Thunderstorm"
        es = ""
    }
    // context: ::Const.Strings.SlayerNames
    {
        en = "the Lindwurm Hunter"
        es = ""
    }
    // context: ::Const.Strings.SlayerNames
    {
        en = "the Wurmhunter"
        es = ""
    }
    // context: ::Const.Strings.SlayerNames
    {
        en = "the Lizard Hunter"
        es = ""
    }
    // context: ::Const.Strings.SlayerNames
    {
        en = "the Lizard Slayer"
        es = ""
    }
    // en = "Woodstalker"
    // en base_es
    // context: ::Const.Strings.SlayerNames
    {
        en = "the Lindwurm Slayer"
        es = ""
    }
    // context: ::Const.Strings.SlayerNames
    {
        en = "the Unhold Slayer"
        es = ""
    }
    // en = "the Tracker"
    // en base_es
    // en = "the Trophyhunter"
    // en base_es
    // en = "the Hunter"
    // en base_es
    // en = "the Orc Slayer"
    // en base_es
    // context: ::Const.Strings.SlayerNames
    {
        en = "the Dragon Slayer"
        es = ""
    }
    // FILE: mod_sellswords\config\a_sellswords_global.nut
    // context: ::Const.EntityType.crSellsword_Ranger.::Const.EntityType.addNew()
    {
        en = "ss08"
        es = ""
    }
    // context: ::Const.EntityType.crSellsword_Ranger.::Const.EntityType.addNew()
    {
        en = "Sellsword Ranger"
        es = "Guardabosques mercenario"
    }
    // context: ::Const.EntityType.crSellsword_Ranger.::Const.EntityType.addNew()
    {
        en = "Sellsword Rangers"
        es = "Guardabosques mercenarios"
    }
    // context: ::Const.EntityType.crSellsword.::Const.EntityType.addNew()
    {
        en = "ss06"
        es = ""
    }
    // en = "Sellsword"
    // en base_es
    // context: ::Const.EntityType.crSellsword.::Const.EntityType.addNew()
    {
        en = "Sellswords"
        es = "Mercenarios"
    }
    // context: ::Const.EntityType.crSellsword_Elite.::Const.EntityType.addNew()
    {
        en = "ss07"
        es = ""
    }
    // context: ::Const.EntityType.crSellsword_Elite.::Const.EntityType.addNew()
    {
        en = "Sellsword Elite"
        es = "Mercenario de élite"
    }
    // context: ::Const.EntityType.crSellsword_Elite.::Const.EntityType.addNew()
    {
        en = "Sellsword Elites"
        es = "Mercenarios de élite"
    }
    // context: ::Const.EntityType.crSellswordveteran.::Const.EntityType.addNew()
    {
        en = "ss09"
        es = ""
    }
    // context: ::Const.EntityType.crSellswordveteran.::Const.EntityType.addNew()
    {
        en = "Sellsword Veteran"
        es = "Mercenario veterano"
    }
    // context: ::Const.EntityType.crSellswordveteran.::Const.EntityType.addNew()
    {
        en = "Sellsword Veterans"
        es = "Mercenarios veteranos"
    }
    // context: ::Const.EntityType.crSquire.::Const.EntityType.addNew()
    {
        en = "ss10"
        es = ""
    }
    // en = "Squire"
    // en base_es
    // context: ::Const.EntityType.crSquire.::Const.EntityType.addNew()
    {
        en = "Squires"
        es = "Escuderos"
    }
    // context: ::Const.EntityType.crBarbblacksmith.::Const.EntityType.addNew()
    {
        en = "ss01"
        es = ""
    }
    // context: ::Const.EntityType.crBarbblacksmith.::Const.EntityType.addNew()
    {
        en = "Barbarian Blacksmith"
        es = "Herrero bárbaro"
    }
    // context: ::Const.EntityType.crBarbblacksmith.::Const.EntityType.addNew()
    {
        en = "Barbarian Blacksmiths"
        es = "Herreros bárbaros"
    }
    // en = "Conscript"
    // en base_es
    // en = "Conscripts"
    // en base_es
    // en = "Fallen Betrayer"
    // en base_es
    // en = "Fallen Betrayers"
    // en base_es
    // context: ::Const.EntityType.crBaron.::Const.EntityType.addNew()
    {
        en = "ss02"
        es = ""
    }
    // en = "Baron"
    // en base_es
    // context: ::Const.EntityType.crBaron.::Const.EntityType.addNew()
    {
        en = "Barons"
        es = "Barones"
    }
    // en = "Manhunter"
    // en base_es
    // en = "Manhunters"
    // en base_es
    // context: ::Const.EntityType.crSlaveowner.::Const.EntityType.addNew()
    {
        en = "Slave Owner"
        es = "Amo de esclavos"
    }
    // context: ::Const.EntityType.crSlaveowner.::Const.EntityType.addNew()
    {
        en = "Slave Owners"
        es = "Amos de esclavos"
    }
    // context: ::Const.EntityType.crAbjectfighter.::Const.EntityType.addNew()
    {
        en = "Slave Fighter"
        es = "Luchador esclavo"
    }
    // context: ::Const.EntityType.crAbjectfighter.::Const.EntityType.addNew()
    {
        en = "Slave Fighters"
        es = "Luchadores esclavos"
    }
    // context: ::Const.EntityType.crAbjectgladiator.::Const.EntityType.addNew()
    {
        en = "Slave Gladiator"
        es = "Gladiador esclavo"
    }
    // context: ::Const.EntityType.crAbjectgladiator.::Const.EntityType.addNew()
    {
        en = "Slave Gladiators"
        es = "Gladiadores esclavos"
    }
    // en = "Warden"
    // en base_es
    // context: ::Const.EntityType.crWarden.::Const.EntityType.addNew()
    {
        en = "Wardens"
        es = "Guardias"
    }
    // context: ::Const.EntityType.crDesperado.::Const.EntityType.addNew()
    {
        en = "ss04"
        es = ""
    }
    // context: ::Const.EntityType.crDesperado.::Const.EntityType.addNew()
    {
        en = "Desperado"
        es = "Forajido"
    }
    // context: ::Const.EntityType.crDesperado.::Const.EntityType.addNew()
    {
        en = "Desperados"
        es = "Forajidos"
    }
    // context: ::Const.EntityType.crHashshashin.::Const.EntityType.addNew()
    {
        en = "ss05"
        es = ""
    }
    // context: ::Const.EntityType.crHashshashin.::Const.EntityType.addNew()
    {
        en = "Hashshashin"
        es = "Hashshashin"
    }
    // context: ::Const.EntityType.crHashshashin.::Const.EntityType.addNew()
    {
        en = "Hashshashins"
        es = "Hashshashins"
    }
    // context: ::Const.EntityType.crOrcPillager.::Const.EntityType.addNew()
    {
        en = "Orc Pillager"
        es = "Saqueador orco"
    }
    // context: ::Const.EntityType.crOrcPillager.::Const.EntityType.addNew()
    {
        en = "Orc Pillagers"
        es = "Saqueadores orcos"
    }
    // context: ::Const.EntityType.crBarbarianZerker_Low.::Const.EntityType.addNew()
    {
        en = "Barbarian Rager"
        es = "Furibundo bárbaro"
    }
    // context: ::Const.EntityType.crBarbarianZerker_Low.::Const.EntityType.addNew()
    {
        en = "Barbarian Ragers"
        es = "Furibundos bárbaros"
    }
    // context: ::Const.EntityType.crBarbarianZerker_High.::Const.EntityType.addNew()
    {
        en = "Barbarian Berserker"
        es = "Berserker bárbaro"
    }
    // context: ::Const.EntityType.crBarbarianZerker_High.::Const.EntityType.addNew()
    {
        en = "Barbarian Berserkers"
        es = "Berserkers bárbaros"
    }
    // en = "Knight"
    // en base_es
    // en = "Knights"
    // en base_es
    // en = "Hedge Knight"
    // en base_es
    // en = "Hedge Knights"
    // en base_es
    // en = "Oathbringer"
    // en base_es
    // en = "Oathbringers"
    // en base_es
    // context: ::Const.EntityType.crBarbhunter.::Const.EntityType.addNew()
    {
        en = "Barbarian Hunter"
        es = "Cazador bárbaro"
    }
    // context: ::Const.EntityType.crBarbhunter.::Const.EntityType.addNew()
    {
        en = "Barbarian Hunters"
        es = "Cazadores bárbaros"
    }
    // en = "Mercenary"
    // en base_es
    // en = "Mercenaries"
    // en base_es
    // context: ::Const.EntityType.crPeasantgravedigger.::Const.EntityType.addNew()
    {
        en = "ss11"
        es = ""
    }
    // en = "Gravedigger"
    // en base_es
    // context: ::Const.EntityType.crPeasantgravedigger.::Const.EntityType.addNew()
    {
        en = "Gravediggers"
        es = "Sepultureros"
    }
    // context: ::Const.EntityType.crPeasantherbalist.::Const.EntityType.addNew()
    {
        en = "ss12"
        es = ""
    }
    // context: ::Const.EntityType.crPeasantherbalist.::Const.EntityType.addNew()
    {
        en = "Herbalist"
        es = "Herbolario"
    }
    // context: ::Const.EntityType.crPeasantherbalist.::Const.EntityType.addNew()
    {
        en = "Herbalists"
        es = "Herbolarios"
    }
    // context: ::Const.EntityType.crPeasantblacksmith.::Const.EntityType.addNew()
    {
        en = "Blacksmith"
        es = "Herrero"
    }
    // context: ::Const.EntityType.crPeasantblacksmith.::Const.EntityType.addNew()
    {
        en = "Blacksmiths"
        es = "Herreros"
    }
    // en = "Butcher"
    // en base_es
    // context: ::Const.EntityType.crPeasantbutcher.::Const.EntityType.addNew()
    {
        en = "Butchers"
        es = "Carniceros"
    }
    // en = "Minstrel"
    // en base_es
    // context: ::Const.EntityType.crPeasantminstrel.::Const.EntityType.addNew()
    {
        en = "Minstrels"
        es = "Juglares"
    }
    // context: ::Const.EntityType.crPeasantjuggler.::Const.EntityType.addNew()
    {
        en = "ss13"
        es = ""
    }
    // en = "Juggler"
    // en base_es
    // context: ::Const.EntityType.crPeasantjuggler.::Const.EntityType.addNew()
    {
        en = "Jugglers"
        es = "Malabaristas"
    }
    // context: ::Const.EntityType.crBanditleaderwolf.::Const.EntityType.addNew()
    {
        en = "Disguised Bandit Leader"
        es = "Líder bandido disfrazado"
    }
    // context: ::Const.EntityType.crBanditleaderwolf.::Const.EntityType.addNew()
    {
        en = "Disguised Bandit Leaders"
        es = "Líderes bandidos disfrazados"
    }
    // en = "Barbarian Chosen"
    // en base_es
    // context: ::Const.EntityType.crBarbarianChampionhigh.::Const.EntityType.addNew()
    {
        en = "Barbarian Chosens"
        es = "Elegidos bárbaros"
    }
    // en = "Retired Soldier"
    // en base_es
    // context: ::Const.EntityType.crRetiredsoldier.::Const.EntityType.addNew()
    {
        en = "Retired Soldiers"
        es = "Soldados retirados"
    }
    // context: ::Const.EntityType.crPeasantkiller.::Const.EntityType.addNew()
    {
        en = "ss14"
        es = ""
    }
    // en = "Killer"
    // context: ::Const.EntityType.crPeasantkiller.::Const.EntityType.addNew()
    {
        en = "Killers"
        es = "Asesinos"
    }
    // context: ::Const.EntityType.crZombieswordmaster.::Const.EntityType.addNew()
    {
        en = "ss15"
        es = ""
    }
    // context: ::Const.EntityType.crZombieswordmaster.::Const.EntityType.addNew()
    {
        en = "Yaksha"
        es = "Yaksha"
    }
    // context: ::Const.EntityType.crZombieswordmaster.::Const.EntityType.addNew()
    {
        en = "Yakshas"
        es = "Yakshas"
    }
    // context: ::Const.EntityType.crOutlander.::Const.EntityType.addNew()
    {
        en = "ss16"
        es = ""
    }
    // context: ::Const.EntityType.crOutlander.::Const.EntityType.addNew()
    {
        en = "Outlander"
        es = "Forastero"
    }
    // context: ::Const.EntityType.crOutlander.::Const.EntityType.addNew()
    {
        en = "Outlanders"
        es = "Forasteros"
    }
    // context: ::Const.EntityType.crInfantry.::Const.EntityType.addNew()
    {
        en = "Infantry"
        es = "Infante"
    }
    // context: ::Const.EntityType.crInfantry.::Const.EntityType.addNew()
    {
        en = "Infantries"
        es = "Infantes"
    }
    // context: ::Const.EntityType.crGuardsman.::Const.EntityType.addNew()
    {
        en = "ss03"
        es = ""
    }
    // context: ::Const.EntityType.crGuardsman.::Const.EntityType.addNew()
    {
        en = "Guardsman"
        es = "Soldado de guardia"
    }
    // context: ::Const.EntityType.crGuardsman.::Const.EntityType.addNew()
    {
        en = "Guardsmen"
        es = "Soldados de guardia"
    }
    // context: ::Const.EntityType.Solemner.::Const.EntityType.addNew()
    {
        en = "Mulathamin"
        es = "Mulathamin"
    }
    // context: ::Const.EntityType.Solemner.::Const.EntityType.addNew()
    {
        en = "Mulathamun"
        es = "Mulathamun"
    }
    // context: ::Const.EntityType.crHonoraryknight.::Const.EntityType.addNew()
    {
        en = "Honorary Knight"
        es = "Caballero honorario"
    }
    // context: ::Const.EntityType.crHonoraryknight.::Const.EntityType.addNew()
    {
        en = "Honorary Knights"
        es = "Caballeros honorarios"
    }
    // context: ::Const.EntityType.crSellsword_Sergeant.::Const.EntityType.addNew()
    {
        en = "Sellsword Sergeant"
        es = "Sargento mercenario"
    }
    // context: ::Const.EntityType.crSellsword_Sergeant.::Const.EntityType.addNew()
    {
        en = "Sellsword Sergeants"
        es = "Sargentos mercenarios"
    }
    // context: ::Const.EntityType.crSellsword_Banner.::Const.EntityType.addNew()
    {
        en = "Sellsword Standard Bearer"
        es = "Abanderado mercenario"
    }
    // context: ::Const.EntityType.crSellsword_Banner.::Const.EntityType.addNew()
    {
        en = "Sellsword Standard Bearers"
        es = "Abanderados mercenarios"
    }
    // context: ::Const.EntityType.crSkeleton.::Const.EntityType.addNew()
    {
        en = "Ancient Praetoriani"
        es = "Pretorianos ancestrales"
    }
    // context: ::Const.EntityType.crSkeleton.::Const.EntityType.addNew()
    {
        en = "Ancient Praetorianus"
        es = "Pretoriano ancestral"
    }
    // context: ::Const.EntityType.crGoblinwarrior.::Const.EntityType.addNew()
    {
        en = "Goblin Warrior"
        es = "Guerrero goblin"
    }
    // context: ::Const.EntityType.crGoblinwarrior.::Const.EntityType.addNew()
    {
        en = "Goblin Warriors"
        es = "Guerreros goblins"
    }
    // en = "Standard Bearer"
    // en base_es
    // en = "Standard Bearers"
    // en base_es
    // en = "Footman"
    // en base_es
    // en = "Footmen"
    // en base_es
    // en = "Billman"
    // en base_es
    // en = "Billmen"
    // en base_es
    // en = "Arbalester"
    // en base_es
    // en = "Arbalesters"
    // en base_es
    // en = "Greatsword"
    // en base_es
    // context: ::Const.EntityType.crZweihander_guest.::Const.EntityType.addNew()
    {
        en = "Greatswords"
        es = "Mandobles"
    }
    // en = "Sergeant"
    // en base_es
    // en = "Sergeants"
    // en base_es
    // en = "Greataxe"
    // en base_es
    // context: ::Const.EntityType.crBarbarianZweihander.::Const.EntityType.addNew()
    {
        en = "Greataxes"
        es = "Grandes hachas"
    }
    // context: ::Const.EntityType.crNomadZweihander.::Const.EntityType.addNew()
    {
        en = "Grenadier"
        es = "Granadero"
    }
    // context: ::Const.EntityType.crNomadZweihander.::Const.EntityType.addNew()
    {
        en = "Grenadiers"
        es = "Granaderos"
    }
    // en = "Wiederganger"
    // en base_es
    // en = "Wiedergangers"
    // en base_es
    // en = "Necromancer"
    // en base_es
    // en = "Necromancers"
    // en base_es
    // context: ::Const.EntityType.crPaladin_guest.::Const.EntityType.addNew()
    {
        en = "Paladin"
        es = "Paladín"
    }
    // context: ::Const.EntityType.crPaladin_guest.::Const.EntityType.addNew()
    {
        en = "Paladins"
        es = "Paladines"
    }
    // context: ::Const.EntityType.crOrcWarlock.::Const.EntityType.addNew()
    {
        en = "Orc Warlock"
        es = "Brujo orco"
    }
    // context: ::Const.EntityType.crOrcWarlock.::Const.EntityType.addNew()
    {
        en = "Orc Warlocks"
        es = "Brujos orcos"
    }
    // en = "Barbarian King"
    // en base_es
    // en = "Barbarian Kings"
    // en base_es
    // en = "Beast Slayer"
    // en base_es
    // en = "Beast Slayers"
    // en base_es
    // en = "Lindwurm Slayer"
    // en base_es
    // context: ::Const.EntityType.crLindwurm_slayer.::Const.EntityType.addNew()
    {
        en = "Lindwurm Slayers"
        es = "Asesinos de lindwurms"
    }
    // context: ::Const.EntityType.crDeathknight.::Const.EntityType.addNew()
    {
        en = "Death Knight"
        es = "Caballero de la muerte"
    }
    // context: ::Const.EntityType.crDeathknight.::Const.EntityType.addNew()
    {
        en = "Death Knights"
        es = "Caballeros de la muerte"
    }
    // context: ::Const.EntityType.crKnightcommander.::Const.EntityType.addNew()
    {
        en = "Knight Commander"
        es = "Caballero comandante"
    }
    // context: ::Const.EntityType.crKnightcommander.::Const.EntityType.addNew()
    {
        en = "Knight Commanders"
        es = "Caballeros comandantes"
    }
    // context: ::Const.EntityType.crOrcGrunt.::Const.EntityType.addNew()
    {
        en = "Orc Grunt"
        es = "Orco raso"
    }
    // context: ::Const.EntityType.crOrcGrunt.::Const.EntityType.addNew()
    {
        en = "Orc Grunts"
        es = "Orcos rasos"
    }
    // context: ::Const.EntityType.crOrcVanguard.::Const.EntityType.addNew()
    {
        en = "Orc Slaughterer"
        es = "Matarife orco"
    }
    // context: ::Const.EntityType.crOrcVanguard.::Const.EntityType.addNew()
    {
        en = "Orc Slaughterers"
        es = "Matarifes orcos"
    }
    // context: ::Const.EntityType.crOrcPackleader.::Const.EntityType.addNew()
    {
        en = "Orc Packleader"
        es = "Jefe de manada orco"
    }
    // context: ::Const.EntityType.crOrcPackleader.::Const.EntityType.addNew()
    {
        en = "Orc Packleaders"
        es = "Jefes de manada orcos"
    }
    // context: ::Const.EntityType.crNomadScavenger.::Const.EntityType.addNew()
    {
        en = "Nomad Scavenger"
        es = "Carroñero nómada"
    }
    // context: ::Const.EntityType.crNomadScavenger.::Const.EntityType.addNew()
    {
        en = "Nomad Scavengers"
        es = "Carroñeros nómadas"
    }
    // context: ::Const.EntityType.crGoblinRider01.::Const.EntityType.addNew()
    {
        en = "Goblin Gendarme"
        es = "Gendarme goblin"
    }
    // context: ::Const.EntityType.crGoblinRider01.::Const.EntityType.addNew()
    {
        en = "Goblin Gendarmes"
        es = "Gendarmes goblins"
    }
    // context: ::Const.EntityType.crGoblinRider02.::Const.EntityType.addNew()
    {
        en = "Goblin Chasseur"
        es = "Chasseur goblin"
    }
    // context: ::Const.EntityType.crGoblinRider02.::Const.EntityType.addNew()
    {
        en = "Goblin Chasseurs"
        es = "Chasseurs goblins"
    }
    // context: ::Const.EntityType.crGoblinRider03.::Const.EntityType.addNew()
    {
        en = "Goblin Caballero"
        es = "Caballero goblin"
    }
    // context: ::Const.EntityType.crGoblinRider03.::Const.EntityType.addNew()
    {
        en = "Goblin Caballeros"
        es = "Caballeros goblins"
    }
    // context: ::Const.EntityType.crGoblinRider04.::Const.EntityType.addNew()
    {
        en = "Goblin Ranger"
        es = "Guardabosques goblin"
    }
    // context: ::Const.EntityType.crGoblinRider04.::Const.EntityType.addNew()
    {
        en = "Goblin Rangers"
        es = "Guardabosques goblins"
    }
    // context: ::Const.EntityType.crGoblinRider00.::Const.EntityType.addNew()
    {
        en = "Goblin Fighter"
        es = "Luchador goblin"
    }
    // context: ::Const.EntityType.crGoblinRider00.::Const.EntityType.addNew()
    {
        en = "Goblin Fighters"
        es = "Luchadores goblins"
    }
    // en = "Conqueror"
    // en base_es
    // context: ::Const.EntityType.crConqueror.::Const.EntityType.addNew()
    {
        en = "Conquerors"
        es = "Conquistadores"
    }
    // context: ::Const.EntityType.DryadWolf.::Const.EntityType.addNew()
    {
        en = "Verdant Hound"
        es = "Sabueso frondoso"
    }
    // context: ::Const.EntityType.DryadWolf.::Const.EntityType.addNew()
    {
        en = "Verdant Hounds"
        es = "Sabuesos frondosos"
    }
    // context: ::Const.EntityType.DryadSnake.::Const.EntityType.addNew()
    {
        en = "Thicket Stalker"
        es = "Acechador de la espesura"
    }
    // context: ::Const.EntityType.DryadSnake.::Const.EntityType.addNew()
    {
        en = "Thicket Stalkers"
        es = "Acechadores de la espesura"
    }
    // context: ::Const.EntityType.DryadUnhold.::Const.EntityType.addNew()
    {
        en = "Woodland Protector"
        es = "Protector del bosque"
    }
    // context: ::Const.EntityType.DryadLindy.::Const.EntityType.addNew()
    {
        en = "Forest Avatar"
        es = "Avatar del bosque"
    }
    // context: ::Const.EntityType.DryadLindy.::Const.EntityType.addNew()
    {
        en = "Forest Avatars"
        es = "Avatares del bosque"
    }
    // context: ::Const.EntityType.DryadWarrior.::Const.EntityType.addNew()
    {
        en = "Briarwalker"
        es = "Caminazarzas"
    }
    // context: ::Const.EntityType.DryadWarrior.::Const.EntityType.addNew()
    {
        en = "Briarwalkers"
        es = "Caminazarzas"
    }
    // context: ::Const.EntityType.DryadGrunt.::Const.EntityType.addNew()
    {
        en = "Dryad Sentinel"
        es = "Centinela dríada"
    }
    // context: ::Const.EntityType.DryadGrunt.::Const.EntityType.addNew()
    {
        en = "Dryad Sentinels"
        es = "Centinelas dríadas"
    }
    // context: ::Const.EntityType.DryadArcher.::Const.EntityType.addNew()
    {
        en = "Thornspitter"
        es = "Escupespinas"
    }
    // context: ::Const.EntityType.DryadArcher.::Const.EntityType.addNew()
    {
        en = "Thornspitters"
        es = "Escupespinas"
    }
    // context: ::Const.EntityType.DryadShaman.::Const.EntityType.addNew()
    {
        en = "Sylvan Sage"
        es = "Sabio silvano"
    }
    // context: ::Const.EntityType.DryadShaman.::Const.EntityType.addNew()
    {
        en = "Sylvan Sages"
        es = "Sabios silvanos"
    }
    // context: ::Const.EntityType.DryadTamer.::Const.EntityType.addNew()
    {
        en = "Wildcaller"
        es = "Invocafieras"
    }
    // context: ::Const.EntityType.DryadTamer.::Const.EntityType.addNew()
    {
        en = "Wildcallers"
        es = "Invocafieras"
    }
    // context: ::Const.EntityType.DryadBoss.::Const.EntityType.addNew()
    {
        en = "Grove Guardian"
        es = "Guardián de la arboleda"
    }
    // context: ::Const.EntityType.DryadBoss.::Const.EntityType.addNew()
    {
        en = "Grove Guardians"
        es = "Guardianes de la arboleda"
    }
    // FILE: mod_sellswords\config\a_sellswords_spawn_troops.nut
    // en = "The King of the North"
    // en base_es
    // context: ::Const.World.Spawn.Troops.crKnightcommander.TitleList
    {
        en = "The Knight Commander"
        es = ""
    }
    // context: ::Const.World.Spawn.Troops.DryadBoss.NameList
    {
        en = "The Guardian"
        es = "la Guardiana"
    }
    // FILE: mod_sellswords\config\chiru_armors.nut
    // context: ::Const.LegendMod.ArmorObjs.extend().ID
    {
        en = "apron"
        es = ""
    }
    // FILE: mod_sellswords\config\dryad_sprite_table.nut
    // en = "armor"
    // en = "helmet"
    // en = "body"
    // en base_es
    // en = "surcoat"
    // en = "head"
    // en base_es
    // en = "beard"
    // en = "hair"
    // en = "accessory"
    // FILE: mod_sellswords\config\necro_consts.nut
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Shadowfang"
        es = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Grimclaw"
        es = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Nightstalker"
        es = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Dreadhowl"
        es = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Blackheart"
        es = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Doomjaw"
        es = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Bloodmoon"
        es = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Shadowpaw"
        es = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Darkfang"
        es = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Midnight"
        es = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Deathshade"
        es = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Shadowthorn"
        es = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Grimfang"
        es = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Voidclaw"
        es = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Nightshade"
        es = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Darkpaw"
        es = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Deathhowl"
        es = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Shadowbite"
        es = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Grimshadow"
        es = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Voidfang"
        es = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Soulreaper"
        es = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Darkmoon"
        es = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Ebonclaw"
        es = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Shadowmaw"
        es = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Grimwraith"
        es = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Dreadclaw"
        es = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Nightfall"
        es = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Darkheart"
        es = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Blackclaw"
        es = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Doomhowl"
        es = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Deathfang"
        es = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Shadowscar"
        es = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Nightdread"
        es = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Eclipse"
        es = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Gloomsnarl"
        es = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Shadowgrip"
        es = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Darkstorm"
        es = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Grimmaw"
        es = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Duskrage"
        es = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Deathgloom"
        es = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Darkshade"
        es = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Nightwrath"
        es = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Shadowshade"
        es = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Ebonfang"
        es = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Doomclaw"
        es = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Deathshadow"
        es = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Blackwraith"
        es = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Grimdark"
        es = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Nightclaw"
        es = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Shadowwraith"
        es = ""
    }
    // context: ::Const.Strings.GhostNames
    {
        en = "Deth"
        es = ""
    }
    // context: ::Const.Strings.GhostNames
    {
        en = "Aeren"
        es = ""
    }
    // context: ::Const.Strings.GhostNames
    {
        en = "Blythe"
        es = ""
    }
    // context: ::Const.Strings.GhostNames
    {
        en = "Phan"
        es = ""
    }
    // context: ::Const.Strings.GhostNames
    {
        en = "Aberra"
        es = ""
    }
    // context: ::Const.Strings.GhostNames
    {
        en = "Undine"
        es = ""
    }
    // context: ::Const.Strings.GhostNames
    {
        en = "Auris"
        es = ""
    }
    // context: ::Const.Strings.GhostNames
    {
        en = "Devo"
        es = ""
    }
    // context: ::Const.Strings.GhostNames
    {
        en = "Angel"
        es = "Angel"
    }
    // context: ::Const.Strings.GhostNames
    {
        en = "Ethae"
        es = ""
    }
    // context: ::Const.Strings.GhostNames
    {
        en = "Kindel"
        es = ""
    }
    // context: ::Const.Strings.GhostNames
    {
        en = "Shayde"
        es = ""
    }
    // context: ::Const.Strings.GhostNames
    {
        en = "Myst"
        es = ""
    }
    // context: ::Const.Strings.GhostNames
    {
        en = "Ethe"
        es = ""
    }
    // context: ::Const.Strings.GhostNames
    {
        en = "Charis"
        es = ""
    }
    // context: ::Const.Strings.GhostNames
    {
        en = "Stray"
        es = ""
    }
    // context: ::Const.Strings.GhostNames
    {
        en = "Eaven"
        es = ""
    }
    // context: ::Const.Strings.GhostNames
    {
        en = "Spec"
        es = ""
    }
    // context: ::Const.Strings.GhostNames
    {
        en = "Flo"
        es = ""
    }
    // context: ::Const.Strings.GhostNames
    {
        en = "Devi"
        es = ""
    }
    // context: ::Const.Strings.GhostNames
    {
        en = "Lloial"
        es = ""
    }
    // context: ::Const.Strings.GhostNames
    {
        en = "Lite"
        es = ""
    }
    // context: ::Const.Strings.GhostNames
    {
        en = "Gallo"
        es = ""
    }
    // context: ::Const.Strings.GhostNames
    {
        en = "Aide"
        es = ""
    }
    // context: ::Const.Strings.GhostNames
    {
        en = "Remane"
        es = ""
    }
    // context: ::Const.Strings.GhostNames
    {
        en = "Aener"
        es = ""
    }
    // context: ::Const.Strings.GhostNames
    {
        en = "Perris"
        es = ""
    }
    // context: ::Const.Strings.GhostNames
    {
        en = "Guya"
        es = ""
    }
    // context: ::Const.Strings.GhostNames
    {
        en = "Spryte"
        es = ""
    }
    // context: ::Const.Strings.GhostNames
    {
        en = "Celeste"
        es = ""
    }
    // context: ::Const.Strings.GhostNames
    {
        en = "Ellis"
        es = ""
    }
    // context: ::Const.Strings.GhostNames
    {
        en = "Ora"
        es = ""
    }
    // context: ::Const.Strings.GhostNames
    {
        en = "Faith"
        es = "Fe"
    }
    // context: ::Const.Strings.GhostNames
    {
        en = "Elyse"
        es = ""
    }
    // context: ::Const.Strings.GhostTitles
    {
        en = "the Haunting Specter"
        es = ""
    }
    // context: ::Const.Strings.GhostTitles
    {
        en = "the Malevolent Phantom"
        es = ""
    }
    // context: ::Const.Strings.GhostTitles
    {
        en = "the Sinister Apparition"
        es = ""
    }
    // context: ::Const.Strings.GhostTitles
    {
        en = "the Vengeful Shade"
        es = ""
    }
    // context: ::Const.Strings.GhostTitles
    {
        en = "the Dreadful Wraith"
        es = ""
    }
    // context: ::Const.Strings.GhostTitles
    {
        en = "the Cursed Spirit"
        es = ""
    }
    // context: ::Const.Strings.GhostTitles
    {
        en = "the Tormented Banshee"
        es = ""
    }
    // context: ::Const.Strings.GhostTitles
    {
        en = "the Eerie Poltergeist"
        es = ""
    }
    // context: ::Const.Strings.GhostTitles
    {
        en = "the Ghastly Revenant"
        es = ""
    }
    // context: ::Const.Strings.GhostTitles
    {
        en = "the Shadowy Banshee"
        es = ""
    }
    // context: ::Const.Strings.GhostTitles
    {
        en = "the Diabolical Entity"
        es = ""
    }
    // context: ::Const.Strings.GhostTitles
    {
        en = "the Sinister Specter"
        es = ""
    }
    // context: ::Const.Strings.GhostTitles
    {
        en = "the Maleficent Apparition"
        es = ""
    }
    // context: ::Const.Strings.GhostTitles
    {
        en = "the Wicked Phantom"
        es = ""
    }
    // context: ::Const.Strings.GhostTitles
    {
        en = "the Wretched Wraith"
        es = ""
    }
    // context: ::Const.Strings.GhostTitles
    {
        en = "the Forsaken Spirit"
        es = ""
    }
    // context: ::Const.Strings.GhostTitles
    {
        en = "the Malevolent Ghost"
        es = ""
    }
    // context: ::Const.Strings.GhostTitles
    {
        en = "the Sinister Shade"
        es = ""
    }
    // context: ::Const.Strings.GhostTitles
    {
        en = "the Ephemeral Fiend"
        es = ""
    }
    // context: ::Const.Strings.GhostTitles
    {
        en = "the Wicked Wight"
        es = ""
    }
    // context: ::Const.Strings.BansheeNames
    {
        en = "Angy"
        es = ""
    }
    // context: ::Const.Strings.BansheeNames
    {
        en = "Damia"
        es = ""
    }
    // context: ::Const.Strings.BansheeNames
    {
        en = "Mindy"
        es = ""
    }
    // context: ::Const.Strings.BansheeNames
    {
        en = "Temprence"
        es = ""
    }
    // context: ::Const.Strings.BansheeNames
    {
        en = "Azure"
        es = ""
    }
    // en = "Misty"
    // en base_es
    // context: ::Const.Strings.BansheeNames
    {
        en = "Guardia"
        es = ""
    }
    // context: ::Const.Strings.BansheeNames
    {
        en = "Natura"
        es = ""
    }
    // context: ::Const.Strings.BansheeNames
    {
        en = "Kendel"
        es = ""
    }
    // context: ::Const.Strings.BansheeNames
    {
        en = "Damya"
        es = ""
    }
    // context: ::Const.Strings.BansheeNames
    {
        en = "Essence"
        es = ""
    }
    // context: ::Const.Strings.BansheeNames
    {
        en = "Carisma"
        es = ""
    }
    // context: ::Const.Strings.BansheeNames
    {
        en = "Mortia"
        es = ""
    }
    // context: ::Const.Strings.BansheeNames
    {
        en = "Vissi"
        es = ""
    }
    // context: ::Const.Strings.BansheeNames
    {
        en = "Mallory"
        es = ""
    }
    // context: ::Const.Strings.BansheeNames
    {
        en = "Aurabelle"
        es = ""
    }
    // context: ::Const.Strings.BansheeNames
    {
        en = "Karmay"
        es = ""
    }
    // context: ::Const.Strings.BansheeNames
    {
        en = "Vexa"
        es = ""
    }
    // context: ::Const.Strings.BansheeNames
    {
        en = "Dove"
        es = ""
    }
    // context: ::Const.Strings.BansheeNames
    {
        en = "Blesse"
        es = ""
    }
    // context: ::Const.Strings.BansheeNames
    {
        en = "Dwelle"
        es = ""
    }
    // context: ::Const.Strings.BansheeNames
    {
        en = "Exme"
        es = ""
    }
    // context: ::Const.Strings.BansheeNames
    {
        en = "Auriel"
        es = ""
    }
    // context: ::Const.Strings.BansheeNames
    {
        en = "Zoe"
        es = ""
    }
    // context: ::Const.Strings.BansheeNames
    {
        en = "Chasity"
        es = ""
    }
    // context: ::Const.Strings.BansheeNames
    {
        en = "Eterna"
        es = ""
    }
    // context: ::Const.Strings.BansheeNames
    {
        en = "Aure"
        es = ""
    }
    // context: ::Const.Strings.BansheeNames
    {
        en = "Angelica"
        es = ""
    }
    // context: ::Const.Strings.BansheeNames
    {
        en = "Via"
        es = ""
    }
    // context: ::Const.Strings.BansheeNames
    {
        en = "Erie"
        es = ""
    }
    // context: ::Const.Strings.BansheeNames
    {
        en = "Mortitia"
        es = ""
    }
    // context: ::Const.Strings.BansheeNames
    {
        en = "Shay"
        es = ""
    }
    // context: ::Const.Strings.BansheeNames
    {
        en = "Ondine"
        es = ""
    }
    // context: ::Const.Strings.BansheeNames
    {
        en = "Lucy"
        es = ""
    }
    // context: ::Const.Strings.BansheeNames
    {
        en = "Auralee"
        es = ""
    }
    // context: ::Const.Strings.BansheeNames
    {
        en = "Topia"
        es = ""
    }
    // context: ::Const.Strings.BansheeTitles
    {
        en = "the Wailing Banshee"
        es = ""
    }
    // context: ::Const.Strings.BansheeTitles
    {
        en = "the Sorrowful Spirit"
        es = ""
    }
    // context: ::Const.Strings.BansheeTitles
    {
        en = "the Keening Specter"
        es = ""
    }
    // context: ::Const.Strings.BansheeTitles
    {
        en = "the Ephemeral Wraith"
        es = ""
    }
    // context: ::Const.Strings.BansheeTitles
    {
        en = "the Mourning Phantom"
        es = ""
    }
    // context: ::Const.Strings.BansheeTitles
    {
        en = "the Lamenting Ghost"
        es = ""
    }
    // context: ::Const.Strings.BansheeTitles
    {
        en = "the Wailing Wraith"
        es = ""
    }
    // context: ::Const.Strings.BansheeTitles
    {
        en = "the Mourning Banshee"
        es = ""
    }
    // context: ::Const.Strings.BansheeTitles
    {
        en = "the Sorrowful Shade"
        es = ""
    }
    // context: ::Const.Strings.BansheeTitles
    {
        en = "the Keening Banshee"
        es = ""
    }
    // context: ::Const.Strings.BansheeTitles
    {
        en = "the Eerie Emissary"
        es = ""
    }
    // context: ::Const.Strings.BansheeTitles
    {
        en = "the Wretched Wail"
        es = ""
    }
    // context: ::Const.Strings.BansheeTitles
    {
        en = "the Crying Apparition"
        es = ""
    }
    // context: ::Const.Strings.BansheeTitles
    {
        en = "the Ephemeral Echo"
        es = ""
    }
    // context: ::Const.Strings.BansheeTitles
    {
        en = "the Wailing Whisper"
        es = ""
    }
    // context: ::Const.Strings.BansheeTitles
    {
        en = "the Sorrowful Siren"
        es = ""
    }
    // context: ::Const.Strings.BansheeTitles
    {
        en = "the Mourning Maiden"
        es = ""
    }
    // context: ::Const.Strings.BansheeTitles
    {
        en = "the Keening Cry"
        es = ""
    }
    // context: ::Const.Strings.BansheeTitles
    {
        en = "the Eerie Enigma"
        es = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Ahhotep"
        es = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Ahmose"
        es = "Ahmose"
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Akhethetep"
        es = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Amenemhat"
        es = "Amenemhat"
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Amenemope"
        es = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Amenhotep"
        es = "Amenhotep"
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Amenirdis"
        es = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Amenmose"
        es = "Amenmose"
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Ameny"
        es = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Ankhesenpepi"
        es = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Djehuty"
        es = "Djehuty"
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Harsiese"
        es = "Harsiese"
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Henuttawy"
        es = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Hetepheres"
        es = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Hori"
        es = "Hori"
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Huy"
        es = "Huy"
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Iset"
        es = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Isetemkheb"
        es = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Isetnofret"
        es = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Karomama"
        es = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Khaemwaset"
        es = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Khamererneb"
        es = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Khenemet"
        es = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Khentkaus"
        es = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Kheti"
        es = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Khnumhotep"
        es = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Maatkare"
        es = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Menkheperre"
        es = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Mhepeshef"
        es = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Mentuhotep"
        es = "Mentuhotep"
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Meresankh"
        es = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Meritamen"
        es = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Meritites"
        es = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Meqy"
        es = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Meryre"
        es = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Minmose"
        es = "Minmose"
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Neferkare"
        es = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Nefernef"
        es = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Nefertari"
        es = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Neferu"
        es = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Nimlot"
        es = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Panehesy"
        es = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Pedubastis"
        es = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Psusennes"
        es = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Ptahhotep"
        es = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Ptahmose"
        es = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Qar"
        es = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Ramesses"
        es = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Ramose"
        es = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Sekhemrek"
        es = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Senusret"
        es = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Setepenre"
        es = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Shoshenq"
        es = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Siamun"
        es = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Smendes"
        es = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Sobekemsaf"
        es = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Sobekhotep"
        es = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Tentamun"
        es = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Thutmose"
        es = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Tiye"
        es = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Usaqmontu"
        es = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Balor"
        es = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Thorne"
        es = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Reynald"
        es = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Aldric"
        es = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Garrick"
        es = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Cedric"
        es = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Lucian"
        es = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Ragnar"
        es = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Percival"
        es = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Desmond"
        es = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Harald"
        es = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Marrok"
        es = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Darian"
        es = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Bran"
        es = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Erasmus"
        es = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Leofric"
        es = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Mortimer"
        es = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Thaddeus"
        es = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Bram"
        es = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Urien"
        es = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Caelan"
        es = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Oswin"
        es = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Valerian"
        es = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Eldric"
        es = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Corvin"
        es = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Declan"
        es = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Fenrir"
        es = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Gideon"
        es = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Hadrian"
        es = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Ignatius"
        es = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Jorah"
        es = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Kalen"
        es = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Lysander"
        es = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Maximus"
        es = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Nathaniel"
        es = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Oberon"
        es = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Quintus"
        es = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Roderick"
        es = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Seraphim"
        es = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Tarquin"
        es = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Uther"
        es = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Vortigern"
        es = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Wulfric"
        es = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Xander"
        es = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Yorick"
        es = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Zephyrus"
        es = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Alistair"
        es = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Benedict"
        es = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Cyrus"
        es = ""
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Blighted"
        es = ""
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Forsaken"
        es = "el Desamparado"
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Revenant"
        es = ""
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Lichborn"
        es = ""
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Rotting"
        es = ""
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Fleshless"
        es = ""
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Gravewalker"
        es = "el Andatumbas"
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Deathless"
        es = ""
    }
    // en = "the Soulless"
    // en base_es
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Tombguard"
        es = ""
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Lamented"
        es = ""
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Wight"
        es = ""
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Corpsebearer"
        es = ""
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Rotknight"
        es = ""
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Boneblade"
        es = ""
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Wraith"
        es = "el Espectro"
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Fleshrender"
        es = ""
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Necroblade"
        es = ""
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Dreadlord"
        es = ""
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Sorrowful"
        es = ""
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Desolate"
        es = ""
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Gravekeeper"
        es = ""
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Reanimated"
        es = ""
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Lichknight"
        es = ""
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Haunted"
        es = "el Embrujado"
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Deathbound"
        es = ""
    }
    // en = "the Cursed"
    // en base_es
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Gravelord"
        es = ""
    }
    // en = "the Hollow"
    // en base_es
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Decaylord"
        es = ""
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Doombringer"
        es = ""
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Forsworn"
        es = ""
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Gravebound"
        es = ""
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Necroknight"
        es = ""
    }
    // en = "the Oathbreaker"
    // en base_es
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Phantom"
        es = ""
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Graveguard"
        es = ""
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Relentless"
        es = "Sin Tregua"
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Spectral"
        es = ""
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Tombwalker"
        es = ""
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Unyielding"
        es = "el Inquebrantable"
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Vanquished"
        es = ""
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Wretched"
        es = "el Miserable"
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Xombified"
        es = ""
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Yawning"
        es = ""
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Zombie Lord"
        es = ""
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Abominable"
        es = ""
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Blightbringer"
        es = ""
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Cryptkeeper"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Decimus"
        es = "Decimus"
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Tiberius"
        es = "Tiberius"
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Marius"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Cassius"
        es = "Cassius"
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Lucius"
        es = "Lucius"
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Maximus"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Titus"
        es = "Titus"
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Octavius"
        es = "Octavius"
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Antonius"
        es = "Antonius"
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Quintus"
        es = "Quintus"
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Julius"
        es = "Julius"
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Claudius"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Marcellus"
        es = "Marcellus"
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Flavius"
        es = "Flavius"
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Gaius"
        es = "Gaius"
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Lucianus"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Aurelius"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Fabius"
        es = "Fabius"
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Marcus"
        es = "Marcus"
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Cassian"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Cornelius"
        es = "Cornelius"
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Decianus"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Drusus"
        es = "Drusus"
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Rufus"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Hadrian"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Decius"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Octavian"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Tiberian"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Valentinus"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Severus"
        es = "Severus"
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Vespasian"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Hadrianus"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Antoninus"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Valerianus"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Marcellinus"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Valentinian"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Maximianus"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Titanius"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Claudianus"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Cassianus"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Domitianus"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Commodianus"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Galerius"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Julianus"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Flavianus"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Honorius"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Severianus"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Octavianus"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Tertius"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Tribonius"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Varianus"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Severinus"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Faustinus"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Proculus"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Valerius"
        es = "Valerius"
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Quirinus"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Rusticus"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Urbicus"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Vitalianus"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Zephyrinus"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Zoticus"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Urbanus"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Fulvianus"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Zeno"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Vitalis"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Ulysses"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Antoninianus"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Vigilius"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Vindex"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Maximinus"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Didius"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Aemilianus"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Blandus"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Honoratus"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Ignatius"
        es = "Ignatius"
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Justinianus"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Laurentius"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Lucillianus"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Mauricius"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Nestorius"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Nicomedes"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Orontius"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Priscillianus"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Secundus"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Tacitus"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Taurus"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Valentinianus"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Zacharias"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Nicanor"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Ovidius"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Paulus"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Quintilianus"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Septimianus"
        es = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Terentius"
        es = "Terentius"
    }
    // FILE: mod_sellswords\config\necro_item_types.nut
    // en = "Ancient"
    // en base_es
    // context: ::Const.Items.addNewItemType()
    {
        en = "Ancient Item"
        es = ""
    }
    // FILE: mod_sellswords\config\necro_perk_defs.nut
    // context: ::Const.Strings.PerkName.ZombieUndying
    {
        en = "Undying Resilience"
        es = "Resistencia imperecedera"
    }
    // context: ::Const.Strings.PerkDescription.ZombieUndying
    {
        en = "Instills the user with an innate defiance toward mortality, enabling it to shrug off fatal blows and rise once more.\n\n[color=#4f1800][u]Passive:[/u][/color]\n• Every battle, you can reanimate yourself once so long as you haven't lost your head.\n• Also grants [color=%positive%]+10[/color] hitpoints."
        es = ""
    }
    // context: ::Const.Strings.PerkName.ZombieFeasting
    {
        en = "Feast On Flesh"
        es = "Festín de carne"
    }
    // context: ::Const.Strings.PerkDescription.ZombieFeasting
    {
        en = "Tastes just like chicken!\n\n[color=#4f1800][u]Passive:[/u][/color]\n• The [color=%negative%]Wiederganger Bite[/color] active skill costs [color=%positive%]1[/color] less AP and restores up to [color=%positive%]50%[/color] of the damage dealt directly to hitpoints."
        es = ""
    }
    // context: ::Const.Strings.PerkName.ZombieInfectious
    {
        en = "Infectious Bite"
        es = "Mordida infecciosa"
    }
    // context: ::Const.Strings.PerkDescription.ZombieInfectious
    {
        en = "Weeks, months or even years of not brushing your teeth creates a virulent agent of decay.\n\n[color=#4f1800][u]Passive:[/u][/color]\n• The [color=%negative%]Wiederganger Bite[/color] skill can inflict a poison that worsens over time."
        es = ""
    }
    // context: ::Const.Strings.PerkName.ZombiePuppet
    {
        en = "Complete Obedience"
        es = "Obediencia absoluta"
    }
    // context: ::Const.Strings.PerkDescription.ZombiePuppet
    {
        en = "With the repeated saturation of dark magic, this undead has long-gotten used to being a puppet for others.\n\n[color=#4f1800][u]Passive:[/u][/color]\n• The bonus stats from being [color=%negative%]Possessed[/color] are increased by 50%."
        es = ""
    }
    // en = "Fallen Hero"
    // en base_es
    // context: ::Const.Strings.PerkDescription.ZombieFallenHero
    {
        en = "Embrace your fate as another restless undead, destined to defy death itself and endure for an eternity.\n\n[color=#4f1800][u]Passive:[/u][/color]\n• Grants [color=%positive%]+3[/color] Action Points.\n• Being fatally slain can't stop you from being reanimated."
        es = ""
    }
    // context: ::Const.Strings.PerkName.SkeletonReconstruction
    {
        en = "Boneforge Mastery"
        es = "Dominio de la forja de huesos"
    }
    // context: ::Const.Strings.PerkDescription.SkeletonReconstruction
    {
        en = "These bones have become yet another weapon in your hands.\n\n[color=#4f1800][u]Passive:[/u][/color]\n• Has a [color=%positive%]100%[/color] chance to survive if struck down or fatally slain."
        es = ""
    }
    // context: ::Const.Strings.PerkName.SkeletonHarden
    {
        en = "Reinforced Framework"
        es = "Armazón reforzado"
    }
    // context: ::Const.Strings.PerkDescription.SkeletonHarden
    {
        en = "Drinking milk makes your bones strong, but bathing in the blood of your enemies makes them even stronger!\n\n[color=#4f1800][u]Passive:[/u][/color]\n• Grants [color=%positive%]+15[/color] hitpoints and reduces slashing damage by [color=%positive%]25%[/color]."
        es = ""
    }
    // context: ::Const.Strings.PerkName.MummyCursedBody
    {
        en = "Cursed Body"
        es = "Cuerpo maldito"
    }
    // context: ::Const.Strings.PerkDescription.MummyCursedBody
    {
        en = "Imbues the bearer with a malevolent dark energy, inflicting misfortune upon those who dare to strike them in combat.\n\n[color=#4f1800][u]Passive:[/u][/color]\n• Reduces the Resolve of adjacent enemies by [color=%negative%]-10[/color].\n• Grants a [color=%positive%]25%[/color] to curse your attacker upon taking damage."
        es = ""
    }
    // context: ::Const.Strings.PerkName.AncientKnowledge
    {
        en = "Ancient Knowledge"
        es = "Saber ancestral"
    }
    // context: ::Const.Strings.PerkDescription.AncientKnowledge
    {
        en = "You have a deep understanding when it comes to ancient weaponry, allowing you use them more effectively.\n\n[color=#4f1800][u]Passive:[/u][/color]\n• Grants a bonus of [color=%positive%]6[/color]-[color=%positive%]12[/color] damage for one-hand 'Ancient' weapons.\n• Grants a bonus of [color=%positive%]8[/color]-[color=%positive%]24[/color] damage and [color=%positive%]+10%[/color] armour penetration for two-hand 'Ancient' weapons.\n• Named 'Ancient' weapons have an additional [color=%positive%]+10%[/color] chance to hit the head."
        es = ""
    }
    // context: ::Const.Strings.PerkName.MummyInsectBreath
    {
        en = "Breath of the Swarm"
        es = "Aliento del enjambre"
    }
    // context: ::Const.Strings.PerkDescription.MummyInsectBreath
    {
        en = "Grants the user the unsettling ability to exhale a cloud of swarming insects, enveloping foes in a maelstrom of biting, stinging creatures.\n\n[color=#4f1800][u]Active:[/u][/color]\n• Unlocks the 'Insect Breath' active skill which applies a 7 turn debuff to an adjacent target.\n• Can only be used once per battle.\n\n• Costs [color=%negative%]3[/color] AP and [color=%negative%]15[/color] Fatigue."
        es = ""
    }
    // context: ::Const.Strings.PerkName.GhostGhastlyTouch
    {
        en = "Etheral Agility"
        es = "Agilidad etérea"
    }
    // context: ::Const.Strings.PerkDescription.GhostGhastlyTouch
    {
        en = "Bestows upon the user a ghostly nimbleness, allowing them to effortlessly phase through obstacles and adversaries alike.\n\n[color=#4f1800][u]Passive:[/u][/color]\n• The [color=%negative%]Ghastly Touch[/color] skill costs [color=%positive%]1[/color] less AP and has [color=%positive%]+5%[/color] hit chance."
        es = ""
    }
    // context: ::Const.Strings.PerkName.GhostSpectralBody
    {
        en = "Phantasmal Composition"
        es = "Composición fantasmal"
    }
    // context: ::Const.Strings.PerkDescription.GhostSpectralBody
    {
        en = "As the user blurs between the realms of existence, they become as insubstantial as a fleeting dream, evading attacks with ease.\n\n[color=#4f1800][u]Passive:[/u][/color]\n• Make incoming melee attacks have a [color=%positive%]-10%[/color] chance to hit you.\n• Grants a complete immunity to all ranged attacks."
        es = ""
    }
    // context: ::Const.Strings.PerkName.GhostVanish
    {
        en = "Spectral Shift"
        es = "Cambio espectral"
    }
    // context: ::Const.Strings.PerkDescription.GhostVanish
    {
        en = "Grants the ability to seamlessly traverse between realms, vanishing from one location and reappearing in another with ethereal grace.\n\n[color=#4f1800][u]Passive:[/u][/color]\n• Upon taking damage, you will be automatically teleported to another empty tile.\n• Prioritises being at least 2 tiles away from any enemies."
        es = ""
    }
    // context: ::Const.Strings.PerkName.GhostPhase
    {
        en = "Phase Through"
        es = "Traspasar"
    }
    // context: ::Const.Strings.PerkDescription.GhostPhase
    {
        en = "Like a wisp of mist on the wind, they glide effortlessly through both obstacles and adversaries alike.\n\n[color=#4f1800][u]Active:[/u][/color]\n• Unlocks the 'Phase Through' active skill which allows you to move up to 3 tiles away, dealing damage to any enemies you pass through.\n\n• Costs [color=%negative%]6[/color] AP and [color=%negative%]0[/color] Fatigue."
        es = ""
    }
    // context: ::Const.Strings.PerkName.GhostSoulEater
    {
        en = "Soul Eater"
        es = "Devoraalmas"
    }
    // context: ::Const.Strings.PerkDescription.GhostSoulEater
    {
        en = "Empowers the wielder, allowing them to draw upon the life force of their foes, consuming their essence with each strike.\n\n[color=#4f1800][u]Passive:[/u][/color]\n• The [color=%negative%]Ghastly Touch[/color], [color=%negative%]Phase Through[/color], and [color=%negative%]Banshee Scream[/color] skills have [color=%positive%]33%[/color] to recover a stack of Nine Lives on hit."
        es = ""
    }
    // context: ::Const.Strings.PerkName.SummonSkeleton
    {
        en = "Osseous Resurrection"
        es = "Resurrección ósea"
    }
    // context: ::Const.Strings.PerkDescription.SummonSkeleton
    {
        en = "Grants the user the ability to use their blood as a medium to bind a lost soul to a pile of well maintained skeletal remains.\n\n[color=#4f1800][u]Active:[/u][/color]\n• Unlocks the 'Reanimate Skeleton' active skill which raises an undead minion in an adjacent tile.\n• The undead raised will have their stats increased based on the current resolve of the caster and will temporarily consume a useable corpse.\n• Taking this perk adds a single corpse to your stash, as well as the ability to obtain more corpses from suitable enemies.\n• The corpse used is returned to your stash at the end of combat, unless it has been destroyed.\n• Repeated use of the skill exacts a mental toll on the user, decreasing their mental state on each cast.\n• Unlocks a recipe in the crafting tent for producing Human Bones.\n\n• Costs [color=%negative%]7[/color] AP and [color=%negative%]35[/color] Fatigue."
        es = ""
    }
    // context: ::Const.Strings.PerkName.SummonZombie
    {
        en = "Undead Rebirth"
        es = "Renacer no muerto"
    }
    // context: ::Const.Strings.PerkDescription.SummonZombie
    {
        en = "Grants the user the ability to utilize their blood as a conduit, binding a departed soul to a meticulously preserved cadaver, facilitating the resurrection of the undead.\n\n[color=#4f1800][u]Active:[/u][/color]\n• Unlocks the 'Reanimate Zombie' active skill which raises an undead minion in an adjacent tile.\n• The undead raised will have their stats increased based on the current resolve of the caster and will temporarily consume a useable corpse.\n• Taking this perk adds a single corpse to your stash, as well as the ability to obtain more corpses from suitable enemies.\n• The corpse used is returned to your stash at the end of combat, unless it has been destroyed.\n• Repeated use of the skill exacts a mental toll on the user, decreasing their mental state on each cast.\n• Unlocks a recipe in the crafting tent for producing Human Carrion.\n\n• Costs [color=%negative%]7[/color] AP and [color=%negative%]35[/color] Fatigue."
        es = ""
    }
    // context: ::Const.Strings.PerkName.SummonZombieDog
    {
        en = "Feral Reawakening"
        es = "Despertar salvaje"
    }
    // context: ::Const.Strings.PerkDescription.SummonZombieDog
    {
        en = "Grants the user the ability to infuse their blood with necromantic energy, facilitating the reanimation of a deceased canine companion.\n\n[color=#4f1800][u]Active:[/u][/color]\n• Unlocks the 'Reanimate Hound' active skill which raises an undead minion in an adjacent tile.\n• The undead raised will have their stats increased based on the current resolve of the caster and will temporarily consume a useable corpse.\n• Taking this perk adds a single corpse to your stash, as well as the ability to obtain more corpses from suitable enemies.\n• The corpse used is returned to your stash at the end of combat, unless it has been destroyed.\n• Repeated use of the skill exacts a mental toll on the user, decreasing their mental state on each cast.\n• Unlocks a recipe in the crafting tent for producing Canine Carrion.\n\n• Costs [color=%negative%]4[/color] AP and [color=%negative%]15[/color] Fatigue."
        es = ""
    }
    // FILE: mod_sellswords\config\necro_perk_trees.nut
    // context: ::Const.Perks.ZombieClassTree.Descriptions
    {
        en = "eating brains"
        es = ""
    }
    // context: ::Const.Perks.SkeletonClassTree.Name
    {
        en = "Ancient Dead"
        es = "Muertos ancestrales"
    }
    // context: ::Const.Perks.SkeletonClassTree.Descriptions
    {
        en = "delivering a boning"
        es = ""
    }
    // context: ::Const.Perks.MummyClassTree.Name
    {
        en = "Embalmed"
        es = "Embalsamados"
    }
    // context: ::Const.Perks.MummyClassTree.Descriptions
    {
        en = "playing in the sand"
        es = ""
    }
    // context: ::Const.Perks.GhostClassTree.Name
    {
        en = "Vengeful Spirit"
        es = "Espíritu vengativo"
    }
    // context: ::Const.Perks.GhostClassTree.Descriptions
    {
        en = "haunting the living"
        es = ""
    }
    // FILE: mod_sellswords\config\sequence_logic.nut
    // context: ::Mod_Sellswords.checkSequence.::Legends.addFallen()
    {
        en = "Their mutations went out of control."
        es = ""
    }
    // FILE: mod_sellswords\config\spawnlist_dryad.nut
    // context: ::Const.World.Spawn.Dryads.Name
    {
        en = "Dryads"
        es = "Dríadas"
    }
    // FILE: mod_sellswords\config\strings.nut
    // context: ::Const.Strings.PerkName.crBackswing
    {
        en = "Follow-up Maneuver"
        es = "Maniobra de seguimiento"
    }
    // context: ::Const.Strings.PerkDescription.crBackswing
    {
        en = "\nMaster the art of turning failure into opportunity.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Once per turn, when missing an attack against an opponent, restore [color=%positive%]3[/color] AP so long as the attack cost more than [color=%negative%]2[/color] AP.\n\n• If this effect triggers, the next attack this turn will then use [color=%negative%]85%[/color] of your Melee and Ranged Skill and only inflicts [color=%negative%]85%[/color] of normal damage.\n"
        es = ""
    }
    // en = "Skullsplitter"
    // en base_es
    // context: ::Const.Strings.PerkDescription.crHackSPM
    {
        // ::Const.Strings.PerkDescription.crHackSPM <- "\nUnleash the full potential of your axe with a series of devastating enhancements, turning every swing into a deadly opportunity.\n\n[color=%passive%][u]Passive:[/u][/color]\n• [color=%skill%]Hack[/color] gains an [color=%positive%]additional[/color] attack but deals [color=%negative%]-20%[/color] damage.\n\n• [color=%skill%]Split Man[/color] gains [color=%positive%]+100%[/color] additional damage to the body.\n\n• [color=%skill%]Strike[/color] gains a follow up attack that deals [color=%negative%]25%[/color] of base damage. This additional attack cannot hit the head.\n\n• [color=%skill%]Chop[/color] deals [color=%positive%]+50%[/color] more damage to Hitpoints when hitting the head.\n";
        mode = "pattern"
        en = "\nUnleash the full potential of your axe with a series of devastating enhancements, turning every swing into a deadly opportunity.\n\n[color=%passive%][u]Passive:[/u][/color]\n• [color=%skill%]Hack[/color] gains an [color=%positive%]additional[/color] attack but deals [color=%negative%]-20%[/color] damage.\n\n• [color=%skill%]Split Man[/color] gains [color=%positive%]+100%[/color] additional damage to the body.\n\n• [color=%skill%]Strike[/color] gains a follow up attack that deals [color=%negative%]25%[/color] of base damage. This additional attack cannot hit the head.\n\n• [color=%skill%]Chop[/color] deals [color=%positive%]+50%[/color] more damage to Hitpoints when hitting the head.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkName.crFoB
    {
        en = "Flurry of Blows"
        es = "Ráfaga de golpes"
    }
    // context: ::Const.Strings.PerkDescription.crFoB
    {
        // ::Const.Strings.PerkDescription.crFoB <- "\n[color=%negative%][u]Requires:[/u] Piercing Damage[/color]\nLearn to target vitals with your piercing attacks!\n\n[color=%passive%][u]Passive:[/u][/color]\n• Every attack that deals at least [color=%positive%]10[/color] damage to Hitpoints, applies a stacking debuff that lowers the target's threshold to receive injury and their Resolve by [color=%positive%]7%[/color].\n\n• If this attack does at least [color=%negative%]30[/color] damage, apply an addtional stack, then inflict a stackable [color=%status%]Bleed[/color] on your target. This effect deals [color=%positive%]10[/color] damage each turn, for two turns, and can stack up to [color=%positive%]5[/color] times.\n\n• Additionally, Piercing attacks can now inflict injuries to Undead.\n";
        mode = "pattern"
        en = "\n[color=%negative%][u]Requires:[/u] Piercing Damage[/color]\nLearn to target vitals with your piercing attacks!\n\n[color=%passive%][u]Passive:[/u][/color]\n• Every attack that deals at least [color=%positive%]10[/color] damage to Hitpoints, applies a stacking debuff that lowers the target's threshold to receive injury and their Resolve by [color=%positive%]7%[/color].\n\n• If this attack does at least [color=%negative%]30[/color] damage, apply an addtional stack, then inflict a stackable [color=%status%]Bleed[/color] on your target. This effect deals [color=%positive%]10[/color] damage each turn, for two turns, and can stack up to [color=%positive%]5[/color] times.\n\n• Additionally, Piercing attacks can now inflict injuries to Undead.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkName.crTotalcover
    {
        en = "Total Cover"
        es = "Cobertura total"
    }
    // context: ::Const.Strings.PerkDescription.crTotalcover
    {
        // ::Const.Strings.PerkDescription.crTotalcover <- "\nMaster the art of deflecting blows with your shield, turning powerful enemy attacks into mere glancing hits.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Grants [color=%positive%]+20%[/color] damage reduction when using [color=%skill%]Shieldwall[/color], and [color=%positive%]+25%[/color] when using [color=%skill%]Fortify[/color].\n";
        mode = "pattern"
        en = "\nMaster the art of deflecting blows with your shield, turning powerful enemy attacks into mere glancing hits.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Grants [color=%positive%]+20%[/color] damage reduction when using [color=%skill%]Shieldwall[/color], and [color=%positive%]+25%[/color] when using [color=%skill%]Fortify[/color].\n"
        es = ""
    }
    // context: ::Const.Strings.PerkDescription.crGuardian
    {
        en = "\n[color=%negative%][u]Requires:[/u] Shield[/color]\nProtect your allies with your shield!\n\n[color=%passive%][u]Passive:[/u][/color]\n• Increase the Melee Defense, Ranged Defense, and Initiative of adjacent allies by [color=%positive%]8%[/color] of your total Melee Defense and Ranged Defense.\n\n• If multiple users with this perk are present, only the highest bonus applies.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkName.crFurinkazan
    {
        en = "Furinkazan"
        es = "Furinkazan"
    }
    // context: ::Const.Strings.PerkDescription.crFurinkazan
    {
        // ::Const.Strings.PerkDescription.crFurinkazan <- "\nMaster the art of movement!\n\n[color=%passive%][u]Passive:[/u][/color]\n• Reduce the Action Point cost of [color=%skill%]Rotation[/color], [color=%skill%]Footwork[/color], [color=%skill%]Evasion[/color], [color=%skill%]Sprint[/color], [color=%skill%]Climb[/color], and [color=%skill%]Audacious Charge[/color] by [color=%negative%]1[/color] and reduce Fatigue costs by [color=%negative%]50%[/color]\n\n• Does not stack with [color=%perk%]Tumble[/color].\n";
        mode = "pattern"
        en = "\nMaster the art of movement!\n\n[color=%passive%][u]Passive:[/u][/color]\n• Reduce the Action Point cost of [color=%skill%]Rotation[/color], [color=%skill%]Footwork[/color], [color=%skill%]Evasion[/color], [color=%skill%]Sprint[/color], [color=%skill%]Climb[/color], and [color=%skill%]Audacious Charge[/color] by [color=%negative%]1[/color] and reduce Fatigue costs by [color=%negative%]50%[/color]\n\n• Does not stack with [color=%perk%]Tumble[/color].\n"
        es = ""
    }
    // context: ::Const.Strings.PerkName.crGrandslam
    {
        en = "Grand Slam"
        es = "Gran porrazo"
    }
    // context: ::Const.Strings.PerkDescription.crGrandslam
    {
        // ::Const.Strings.PerkDescription.crGrandslam <- "\nBeing massive has its pros and cons.\n\n[color=%passive%][u]Passive:[/u][/color]\n• The [color=%status%]Double Grip[/color] effect now increases damage by extra [color=%positive%]25%[/color].\n\n• Increases Armor penetration and damage by [color=%positive%]50%[/color] when Unarmed.\n\n• The [color=%perk%]Muscularity[/color] perk has its damage effect [color=%positive%]tripled[/color].\n\n• Fatigue cost of all skills is increased by [color=%negative%]8%[/color] of your Hitpoints\n\n• Melee and throwing AP costs are increased by [color=%negative%]1[/color]\n\n• Melee Defense, Ranged Defense, and Initiative are reduced by [color=%negative%]8%[/color] of your Hitpoints.\n\n• The maximum Hitpoint value for this perks bonuses and penalties is [color=%positive%]150[/color].\n\n• The [color=%skill%]Riposte[/color] skill has an additional [color=%negative%]-15%[/color] hit chance.\n\n• The [color=%perk%]Duelist[/color] perk now additionally provides [color=%positive%]+20%[/color] additional Armor penetration Two Handed weapons and [color=%positive%]+10%[/color] for One Handed weapons and Throwing Weapons.\n";
        mode = "pattern"
        en = "\nBeing massive has its pros and cons.\n\n[color=%passive%][u]Passive:[/u][/color]\n• The [color=%status%]Double Grip[/color] effect now increases damage by extra [color=%positive%]25%[/color].\n\n• Increases Armor penetration and damage by [color=%positive%]50%[/color] when Unarmed.\n\n• The [color=%perk%]Muscularity[/color] perk has its damage effect [color=%positive%]tripled[/color].\n\n• Fatigue cost of all skills is increased by [color=%negative%]8%[/color] of your Hitpoints\n\n• Melee and throwing AP costs are increased by [color=%negative%]1[/color]\n\n• Melee Defense, Ranged Defense, and Initiative are reduced by [color=%negative%]8%[/color] of your Hitpoints.\n\n• The maximum Hitpoint value for this perks bonuses and penalties is [color=%positive%]150[/color].\n\n• The [color=%skill%]Riposte[/color] skill has an additional [color=%negative%]-15%[/color] hit chance.\n\n• The [color=%perk%]Duelist[/color] perk now additionally provides [color=%positive%]+20%[/color] additional Armor penetration Two Handed weapons and [color=%positive%]+10%[/color] for One Handed weapons and Throwing Weapons.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkName.ArmorMasteryCloth
    {
        en = "Cloth Armor Mastery"
        es = "Dominio de la Armadura de tela"
    }
    // context: ::Const.Strings.PerkDescription.ArmorMasteryCloth
    {
        // ::Const.Strings.PerkDescription.ArmorMasteryCloth <- "\nWithout anything weighing you down, you can jump around the battlefield unimpaired.\n\n[color=%passive%][u]Passive:[/u][/color]\n• If you start your turn adjacent to an enemy, automatically dash to the closest tile available that isn't within an enemy Zone of Control.\n\n• This dash costs [color=%positive%]4[/color] AP, with each other Cloth Armor Tree perk reducing the cost by [color=%negative%]1[/color] to a minimum of [color=%positive%]1[/color] AP.\n\n• Does not trigger if you are rooted unless you have the [color=%skill%]Escape Artist[/color] perk.\n";
        mode = "pattern"
        en = "\nWithout anything weighing you down, you can jump around the battlefield unimpaired.\n\n[color=%passive%][u]Passive:[/u][/color]\n• If you start your turn adjacent to an enemy, automatically dash to the closest tile available that isn't within an enemy Zone of Control.\n\n• This dash costs [color=%positive%]4[/color] AP, with each other Cloth Armor Tree perk reducing the cost by [color=%negative%]1[/color] to a minimum of [color=%positive%]1[/color] AP.\n\n• Does not trigger if you are rooted unless you have the [color=%skill%]Escape Artist[/color] perk.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkName.ArmorMasteryLight
    {
        en = "Light Armor Mastery"
        es = "Dominio de la Armadura ligera"
    }
    // context: ::Const.Strings.PerkDescription.ArmorMasteryLight
    {
        en = "\nThe ability to move swiftly can seem almost like a dance if done by a true master.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Fatigue costs are reduced by up to [color=%positive%]25%[/color]. This bonus drops exponentially when wearing head and body Armor with a total penalty to Maximum Fatigue above 15.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkName.ArmorMasteryMedium
    {
        en = "Medium Armor Mastery"
        es = "Dominio de la Armadura media"
    }
    // context: ::Const.Strings.PerkDescription.ArmorMasteryMedium
    {
        en = "\nStraps and belts, the crux of any armor. Knowing how to stay flexible while bound up is what seperates the wheat from the chaff.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Grants additional Fatigue recovery and Ranged Defense equal to your current Initiative divided by your Armor's total weight, up to a maximum of [color=%positive%]+5[/color].\n\n• This bonus only applies when your Initiative is higher than three times your Armor's total weight, and drops to zero if the total Fatigue penalty is outside the range of [color=%negative%]20[/color] to [color=%negative%]40[/color].\n"
        es = ""
    }
    // context: ::Const.Strings.PerkName.ArmorMasteryHeavy
    {
        en = "Heavy Armor Mastery"
        es = "Dominio de la Armadura pesada"
    }
    // context: ::Const.Strings.PerkDescription.ArmorMasteryHeavy
    {
        // ::Const.Strings.PerkDescription.ArmorMasteryHeavy <- "\nYou've learnt how to shift the substantial weight that your Armor has from a hinderance to an advantage.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Removes the penalties and [color=%positive%]doubles[/color] the Hitpoint mitigation effect applied by Heavy Armor [color=%status%]Encumbrance[/color].\n";
        mode = "pattern"
        en = "\nYou've learnt how to shift the substantial weight that your Armor has from a hinderance to an advantage.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Removes the penalties and [color=%positive%]doubles[/color] the Hitpoint mitigation effect applied by Heavy Armor [color=%status%]Encumbrance[/color].\n"
        es = ""
    }
    // context: ::Const.Strings.PerkName.crClarity
    {
        en = "Stoic Focus"
        es = "Concentración estoica"
    }
    // context: ::Const.Strings.PerkDescription.crClarity
    {
        // ::Const.Strings.PerkDescription.crClarity <- "\nPatience is the key to understanding the world around you.\n\n[color=%passive%][u]Active:[/u][/color]\n• Unlocks the [color=%skill%]Clarity[/color] skill which grants [color=%positive%]+2[/color] Action Points the following turn and [color=%positive%]+1[/color] action point the turn after that.\n\n• Does not work if you are [color=%status%]Dazed[/color], [color=%status%]Drunk[/color], [color=%status%]Hungover[/color], [color=%status%]Taunted[/color], [color=%status%]Staggered[/color], [color=%status%]Horrified[/color], [color=%status%]Concussed[/color], [color=%status%]Fleeing[/color], or over [color=%negative%]50%[/color] Fatigued.\n\n• Costs [color=%negative%]0[/color] AP and [color=%negative%]5[/color] Fatigue.\n";
        mode = "pattern"
        en = "\nPatience is the key to understanding the world around you.\n\n[color=%passive%][u]Active:[/u][/color]\n• Unlocks the [color=%skill%]Clarity[/color] skill which grants [color=%positive%]+2[/color] Action Points the following turn and [color=%positive%]+1[/color] action point the turn after that.\n\n• Does not work if you are [color=%status%]Dazed[/color], [color=%status%]Drunk[/color], [color=%status%]Hungover[/color], [color=%status%]Taunted[/color], [color=%status%]Staggered[/color], [color=%status%]Horrified[/color], [color=%status%]Concussed[/color], [color=%status%]Fleeing[/color], or over [color=%negative%]50%[/color] Fatigued.\n\n• Costs [color=%negative%]0[/color] AP and [color=%negative%]5[/color] Fatigue.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkName.crSignaturemove
    {
        en = "Signature Move"
        es = "Movimiento distintivo"
    }
    // context: ::Const.Strings.PerkDescription.crSignaturemove
    {
        en = "\n[color=%negative%][u]Requires:[/u] Melee Damage[/color]\nLearn to take advantage of your weapon's momentum!\n\n[color=%passive%][u]Passive:[/u][/color]\n• The first connecting attack each turn has its Fatigue cost reduced based on the AP cost of the attack:\n2 AP : [color=%negative%]40%[/color] Fatigue Reduction\n3 AP : [color=%negative%]30%[/color] Fatigue Reduction\n4+ AP : [color=%negative%]20%[/color] Fatigue Reduction\n\n• Your subsequent attacks gain additional damage based on AP cost:\n2 AP : [color=%positive%]+30%[/color] Damage\n3 AP : [color=%positive%]+22.5%[/color] Damage\n4+ AP : [color=%positive%]+15%[/color] Damage\n\n• If your first attack connects and doesn't cost any AP, then the follow-up attack will gain an additional [color=%positive%]+10%[/color] hitchance instead.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkName.crHybridization
    {
        en = "Hybridization"
        es = "Hibridación"
    }
    // context: ::Const.Strings.PerkDescription.crHybridization
    {
        en = "\nHatchet, throwing axe, spear, javelin... they all kill just the same.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Gain [color=%positive%]10%[/color] of your base Ranged Skill as Melee Skill.\n\n• When wielding a Throwing Weapon, gain [color=%positive%]10%[/color] of your base Melee Skill as Ranged Skill.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkName.crbravery
    {
        en = "Once More Into the Breach"
        es = ""
    }
    // context: ::Const.Strings.PerkDescription.crbravery
    {
        // ::Const.Strings.PerkDescription.crbravery <- "\nSummon unwavering courage in the face of adversity, enhancing your combat prowess as your morale wavers or breaks.\n\n[color=%passive%][u]Passive:[/u][/color]\n• When Morale state is [color=%status%]Wavering[/color] increase Resolve, Ranged Skill, Melee Skill, Melee Defense, and Ranged Defense by [color=%positive%]22%[/color].\n\n• When Morale state is [color=%status%]Breaking[/color] increase Resolve, Ranged Skill, Melee Skill, Melee Defense, and Ranged Defense by [color=%positive%]38%[/color].\n\n• When Morale state is [color=%status%]Fleeing[/color] increase Resolve, Ranged Skill, Melee Skill, Melee Defense, and Ranged Defense by [color=%positive%]57%[/color].\n";
        mode = "pattern"
        en = "\nSummon unwavering courage in the face of adversity, enhancing your combat prowess as your morale wavers or breaks.\n\n[color=%passive%][u]Passive:[/u][/color]\n• When Morale state is [color=%status%]Wavering[/color] increase Resolve, Ranged Skill, Melee Skill, Melee Defense, and Ranged Defense by [color=%positive%]22%[/color].\n\n• When Morale state is [color=%status%]Breaking[/color] increase Resolve, Ranged Skill, Melee Skill, Melee Defense, and Ranged Defense by [color=%positive%]38%[/color].\n\n• When Morale state is [color=%status%]Fleeing[/color] increase Resolve, Ranged Skill, Melee Skill, Melee Defense, and Ranged Defense by [color=%positive%]57%[/color].\n"
        es = ""
    }
    // context: ::Const.Strings.PerkName.crinitiative
    {
        en = "In Delay, There Lies No Plenty"
        es = ""
    }
    // context: ::Const.Strings.PerkDescription.crinitiative
    {
        // ::Const.Strings.PerkDescription.crinitiative <- "\nHarness the power of quick reflexes.\n\n[color=%passive%][u]Passive:[/u][/color]\n• [color=%positive%]Double[/color] your Initiative value when determining turn order.\n\n• Also grants immunity to [color=%status%]Staggered[/color].\n";
        mode = "pattern"
        en = "\nHarness the power of quick reflexes.\n\n[color=%passive%][u]Passive:[/u][/color]\n• [color=%positive%]Double[/color] your Initiative value when determining turn order.\n\n• Also grants immunity to [color=%status%]Staggered[/color].\n"
        es = ""
    }
    // context: ::Const.Strings.PerkName.crhitpoints
    {
        en = "Too Stubborn to Die"
        es = "Demasiado terco para morir"
    }
    // context: ::Const.Strings.PerkDescription.crhitpoints
    {
        en = "\nEmbrace your indomitable spirit.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Gain [color=%positive%]0.75%[/color] damage reduction for every [color=%negative%]1%[/color] of missing Hitpoints.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkName.crstamina
    {
        en = "Cycled Breathing"
        es = "Respiración cíclica"
    }
    // context: ::Const.Strings.PerkDescription.crstamina
    {
        // ::Const.Strings.PerkDescription.crstamina <- "\nMaster your breath to transform fatigue into adrenaline.\n\n[color=%passive%][u]Active:[/u][/color]\n• Unlocks the [color=%skill%]Unceasing Mysteries[/color] skill which allows you to gain a stacking increase to Action Points every round.\n\n• Each time you use this skill increase Action Points gained by [color=%positive%]+1[/color] up to a maximum of [color=%positive%]9[/color] and increase Fatigue cost by [color=%negative%]5[/color].\n\n• Also unlocks the [color=%skill%]Recover[/color] skill.\n\n• Costs [color=%negative%]0[/color] AP and [color=%negative%]10[/color] Fatigue.\n";
        mode = "pattern"
        en = "\nMaster your breath to transform fatigue into adrenaline.\n\n[color=%passive%][u]Active:[/u][/color]\n• Unlocks the [color=%skill%]Unceasing Mysteries[/color] skill which allows you to gain a stacking increase to Action Points every round.\n\n• Each time you use this skill increase Action Points gained by [color=%positive%]+1[/color] up to a maximum of [color=%positive%]9[/color] and increase Fatigue cost by [color=%negative%]5[/color].\n\n• Also unlocks the [color=%skill%]Recover[/color] skill.\n\n• Costs [color=%negative%]0[/color] AP and [color=%negative%]10[/color] Fatigue.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkName.crmeleeskill
    {
        en = "Unpredictible Attacker"
        es = "Atacante impredecible"
    }
    // context: ::Const.Strings.PerkDescription.crmeleeskill
    {
        en = "\nConfound your foes with deceptive strikes.\n\n[color=%passive%][u]Passive:[/u][/color]\n• When attacking a target, you follow-up with a quick attack that deals [color=%positive%]20%[/color] total damage of the initial attack.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkName.crrangedskill
    {
        en = "The Ace of Aces"
        es = "El as de ases"
    }
    // context: ::Const.Strings.PerkDescription.crrangedskill
    {
        en = "\nBoom, headshot.\n\n[color=%passive%][u]Passive:[/u][/color]\n• When using ranged weapons, gain a bonus [color=%positive%]+5%[/color] chance to hit the head.\n\n• Additionally, for every ranged enemy that you kill, gain a permanent [color=%positive%]+1%[/color] to that chance.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkName.crmeleedefense
    {
        en = "Battleheart"
        es = "Corazón de batalla"
    }
    // context: ::Const.Strings.PerkDescription.crmeleedefense
    {
        en = "\nWade into the thick of battle, dodging blades from behind and above, aware of all around you during the heat of battle.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Being surrounded no longer affects this character's defences at all.\n\n• Upgraded version of [color=%perk%]Underdog[/color], immune to [color=%perk%]Backstabber[/color].\n\n• Also prevents moral checks upon enemies entering your Zone of Control.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkName.crrangeddefense
    {
        en = "Evasive Maneuvers"
        es = "Maniobras evasivas"
    }
    // context: ::Const.Strings.PerkDescription.crrangeddefense
    {
        // ::Const.Strings.PerkDescription.crrangeddefense <- "\nIncreased reaction speed helps you avoid being inflicted by negative effects.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Most Negative effects will have a seperate roll against your Ranged Defense before applying to you.\n\n• These Negative effect include: [color=%status%]Charm[/color], [color=%status%]Hexed[/color], [color=%status%]Bleeding[/color], [color=%status%]Dazed[/color], [color=%status%]Disarmed[/color], [color=%status%]Distracted[/color], [color=%status%]Poisons[/color], [color=%status%]Horrified[/color], [color=%status%]Insect Swarm[/color], [color=%status%]Baffled[/color], [color=%status%]Staggered[/color], [color=%status%]Stunned[/color], [color=%status%]Withered[/color], and [color=%status%]Netted[/color].\n";
        mode = "pattern"
        en = "\nIncreased reaction speed helps you avoid being inflicted by negative effects.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Most Negative effects will have a seperate roll against your Ranged Defense before applying to you.\n\n• These Negative effect include: [color=%status%]Charm[/color], [color=%status%]Hexed[/color], [color=%status%]Bleeding[/color], [color=%status%]Dazed[/color], [color=%status%]Disarmed[/color], [color=%status%]Distracted[/color], [color=%status%]Poisons[/color], [color=%status%]Horrified[/color], [color=%status%]Insect Swarm[/color], [color=%status%]Baffled[/color], [color=%status%]Staggered[/color], [color=%status%]Stunned[/color], [color=%status%]Withered[/color], and [color=%status%]Netted[/color].\n"
        es = ""
    }
    // context: ::Const.Strings.PerkName.crretrofithooks
    {
        en = "Retrofitted Hooks"
        es = "Ganchos adaptados"
    }
    // context: ::Const.Strings.PerkDescription.crretrofithooks
    {
        // ::Const.Strings.PerkDescription.crretrofithooks <- "\nPull your enemy closer!\n\n[color=%passive%][u]Active:[/u][/color]\n• Unlocks the [color=%skill%]Hook[/color] skill when you are wielding a reach weapon, which allows you to pull your target one tile towards you.\n\n• If your weapon already has this skill, then it will cost [color=%negative%]20%[/color] less Fatigue and gain an additional [color=%positive%]+10%[/color] chance to hit.\n";
        mode = "pattern"
        en = "\nPull your enemy closer!\n\n[color=%passive%][u]Active:[/u][/color]\n• Unlocks the [color=%skill%]Hook[/color] skill when you are wielding a reach weapon, which allows you to pull your target one tile towards you.\n\n• If your weapon already has this skill, then it will cost [color=%negative%]20%[/color] less Fatigue and gain an additional [color=%positive%]+10%[/color] chance to hit.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkName.crirresistibleimpulse
    {
        en = "Irresistible Impulse"
        es = "Impulso irresistible"
    }
    // context: ::Const.Strings.PerkDescription.crirresistibleimpulse
    {
        // ::Const.Strings.PerkDescription.crirresistibleimpulse <- "\nEmbrace the adrenaline, and feel it course through your veins!\n\n[color=%passive%][u]Passive:[/u][/color]\n• Each time you use the [color=%skill%]Adrenaline[/color] skill, gain [color=%positive%]+6[/color] Fatigue recovery, [color=%positive%]+5[/color] Melee Skill, [color=%positive%]+5%[/color] damage, and make enemies [color=%positive%]25%[/color] more likely to target you until the end of your next turn.\n";
        mode = "pattern"
        en = "\nEmbrace the adrenaline, and feel it course through your veins!\n\n[color=%passive%][u]Passive:[/u][/color]\n• Each time you use the [color=%skill%]Adrenaline[/color] skill, gain [color=%positive%]+6[/color] Fatigue recovery, [color=%positive%]+5[/color] Melee Skill, [color=%positive%]+5%[/color] damage, and make enemies [color=%positive%]25%[/color] more likely to target you until the end of your next turn.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkName.crbeforethestorm
    {
        en = "Before the Storm"
        es = "Antes de la tormenta"
    }
    // context: ::Const.Strings.PerkDescription.crbeforethestorm
    {
        // ::Const.Strings.PerkDescription.crbeforethestorm <- "\nTake a moment to prepare for what lies ahead.\n\n[color=%passive%][u]Passive:[/u][/color]\n• If you end your turn with at least [color=%negative%]1[/color] AP left, gain [color=%positive%]+1[/color] AP next turn and recover [color=%positive%]3%[/color] of your maximum Fatigue after gear.\n\n• [color=%skill%]Recover[/color] will always leave you at [color=%negative%]1[/Color] AP to trigger this effect.\n";
        mode = "pattern"
        en = "\nTake a moment to prepare for what lies ahead.\n\n[color=%passive%][u]Passive:[/u][/color]\n• If you end your turn with at least [color=%negative%]1[/color] AP left, gain [color=%positive%]+1[/color] AP next turn and recover [color=%positive%]3%[/color] of your maximum Fatigue after gear.\n\n• [color=%skill%]Recover[/color] will always leave you at [color=%negative%]1[/Color] AP to trigger this effect.\n"
        es = ""
    }
    // en = "Resilient"
    // en base_es
    // context: ::Const.Strings.PerkDescription.crresilient
    {
        // ::Const.Strings.PerkDescription.crresilient <- "\nKeep it together!\n\n[color=#4f1800][u]Passive:[/u][/color]\n• Any negative status effect with a finite duration (e.g., [color=%status%]Bleed[/color], [color=%status%]Charmed[/color]) has its duration reduced to [color=%negative%]1[/color] turn.\n\n• Status effects that have their effects grow weaker over several turns (e.g. [color=%status%]Goblin Poison[/color]) are at their weakest state from the start.\n\n• Grants a [color=%negative%]25%[/color] reduction to the effect of all negative status effects.\n\n• Raises the chance to survive being struck down and not killed from [color=%negative%]33%[/color] to [color=%positive%]66%[/color].\n\n• Allows the use of a second Sequence without negative effects.\n";
        mode = "pattern"
        en = "\nKeep it together!\n\n[color=#4f1800][u]Passive:[/u][/color]\n• Any negative status effect with a finite duration (e.g., [color=%status%]Bleed[/color], [color=%status%]Charmed[/color]) has its duration reduced to [color=%negative%]1[/color] turn.\n\n• Status effects that have their effects grow weaker over several turns (e.g. [color=%status%]Goblin Poison[/color]) are at their weakest state from the start.\n\n• Grants a [color=%negative%]25%[/color] reduction to the effect of all negative status effects.\n\n• Raises the chance to survive being struck down and not killed from [color=%negative%]33%[/color] to [color=%positive%]66%[/color].\n\n• Allows the use of a second Sequence without negative effects.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkName.crAnchor
    {
        en = "Anchor"
        es = "Ancla"
    }
    // context: ::Const.Strings.PerkDescription.crAnchor
    {
        en = "\nHold your ground!\n\n[color=%passive%][u]Passive:[/u][/color]\n• Gain [color=%positive%]+10[/color] Melee Skill and Melee Defense as long as you have not moved during your turn.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkName.crAudaciouscharge
    {
        en = "Audacious Charge"
        es = "Carga audaz"
    }
    // context: ::Const.Strings.PerkDescription.crAudaciouscharge
    {
        // ::Const.Strings.PerkDescription.crAudaciouscharge <- "\nCharge forward with all your might!\n\n[color=%passive%][u]Active:[/u][/color]\n• Unlocks the [color=%skill%]Audacious Charge[/color] skill which allows you to Charge towards a tile up to two tiles away, [color=%status%]Stagger[/color] a random enemy adjacent to that tile, then perform a free attack against them dealing [color=%positive%]10%[/color] of your main-hand weapon damage.\n\n• If the target was already [color=%status%]Staggered[/color] or [color=%status%]Dazed[/color], inflict [color=%status%]Stun[/color].\n\n• Cannot be used when engaged in melee, or used to pass through enemy zones of control.\n\n• Picking this perk will also add [color=%perk%]Furinkazan[/color] to your perk tree, which can reduce the cost of [color=%skill%]Audacious Charge[/color].\n\n• Costs [color=%negative%]4[/color] AP and [color=%negative%]25[/color] Fatigue. \n";
        mode = "pattern"
        en = "\nCharge forward with all your might!\n\n[color=%passive%][u]Active:[/u][/color]\n• Unlocks the [color=%skill%]Audacious Charge[/color] skill which allows you to Charge towards a tile up to two tiles away, [color=%status%]Stagger[/color] a random enemy adjacent to that tile, then perform a free attack against them dealing [color=%positive%]10%[/color] of your main-hand weapon damage.\n\n• If the target was already [color=%status%]Staggered[/color] or [color=%status%]Dazed[/color], inflict [color=%status%]Stun[/color].\n\n• Cannot be used when engaged in melee, or used to pass through enemy zones of control.\n\n• Picking this perk will also add [color=%perk%]Furinkazan[/color] to your perk tree, which can reduce the cost of [color=%skill%]Audacious Charge[/color].\n\n• Costs [color=%negative%]4[/color] AP and [color=%negative%]25[/color] Fatigue. \n"
        es = ""
    }
    // context: ::Const.Strings.PerkName.crBattlerhaposdy
    {
        en = "Battle Rhapsody"
        es = "Rapsodia de batalla"
    }
    // context: ::Const.Strings.PerkDescription.crBattlerhaposdy
    {
        en = "\nHarmonize your movements and attacks to create a deadly performance that leaves your enemies in awe and disarray.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Every successful attack provides a stacking effect which increases Melee Skill, Ranged Skill and Initiative by [color=%positive%]+2[/color].\n\n• Your Action Points are increased by a total of [color=%positive%]+1[/color] at 3 stacks, [color=%positive%]+2[/color] at 6 stacks and [color=%positive%]+3[/color] at 10 stacks.\n\n• Attacks performed against enemies which aren't adjacent only grant a stack after two successful hits.\n\n• You lose half of the stacks if you miss an attack or if you get hit.\n\n• Cannot have more than 10 stacks.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkName.crPerseverance
    {
        en = "Perseverance"
        es = "Perseverancia"
    }
    // context: ::Const.Strings.PerkDescription.crPerseverance
    {
        // ::Const.Strings.PerkDescription.crPerseverance <- "\nLearn to persevere in the face of adversity.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Damage to health is reduced by up to [color=%negative%]60%[/color] based on how much base damage is dealt to you.\n\n• If an attack triggers over [color=%negative%]20%[/color] damage reduction, half of the damage that was ignored will be converted to a [color=%status%]Bleed[/color] that will last for two turns.\n\n• Damage reduction calculation: For every [color=%positive%]5[/color] points of damage exceeding 25, gain one iteration that increments damage reduction by [color=%positive%]+0.5%[/color], capping at [color=%positive%]3.0%[/color]. Final damage reduction is equal to the sum percentage of all increments.\n";
        mode = "pattern"
        en = "\nLearn to persevere in the face of adversity.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Damage to health is reduced by up to [color=%negative%]60%[/color] based on how much base damage is dealt to you.\n\n• If an attack triggers over [color=%negative%]20%[/color] damage reduction, half of the damage that was ignored will be converted to a [color=%status%]Bleed[/color] that will last for two turns.\n\n• Damage reduction calculation: For every [color=%positive%]5[/color] points of damage exceeding 25, gain one iteration that increments damage reduction by [color=%positive%]+0.5%[/color], capping at [color=%positive%]3.0%[/color]. Final damage reduction is equal to the sum percentage of all increments.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkName.crTiC
    {
        en = "Thriving in Chaos"
        es = "Prosperar en el caos"
    }
    // context: ::Const.Strings.PerkDescription.crTiC
    {
        // ::Const.Strings.PerkDescription.crTiC <- "\nLearn to master the chaos of battle.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Always set morale state to [color=%status%]Wavering[/color] at start of each turn.\n\n• Gain [color=%positive%]+5[/color] Melee Skill for each negative status effect you have, such as [color=%status%]Dazed[/color], [color=%status%]Staggered[/color], [color=%status%]Poisoned[/color], [color=%status%]Debilitated[/color] and [color=%status%]Bleeding[/color].\n\n• Gain [color=%positive%]+5[/color] Melee Defense for every Injury you have, including permament ones.\n\n• Gain [color=%positive%]+5[/color] Resolve for every [color=%negative%]33%[/color] of missing Hitpoints.\n\n• Gain [color=%positive%]+5[/color] Initiative for every [color=%negative%]33%[/color] of accumulated Fatigue.\n\n• If all the above conditions are met at least once, gain an additional [color=%positive%]+15%[/color] total damage and damage reduction.\n";
        mode = "pattern"
        en = "\nLearn to master the chaos of battle.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Always set morale state to [color=%status%]Wavering[/color] at start of each turn.\n\n• Gain [color=%positive%]+5[/color] Melee Skill for each negative status effect you have, such as [color=%status%]Dazed[/color], [color=%status%]Staggered[/color], [color=%status%]Poisoned[/color], [color=%status%]Debilitated[/color] and [color=%status%]Bleeding[/color].\n\n• Gain [color=%positive%]+5[/color] Melee Defense for every Injury you have, including permament ones.\n\n• Gain [color=%positive%]+5[/color] Resolve for every [color=%negative%]33%[/color] of missing Hitpoints.\n\n• Gain [color=%positive%]+5[/color] Initiative for every [color=%negative%]33%[/color] of accumulated Fatigue.\n\n• If all the above conditions are met at least once, gain an additional [color=%positive%]+15%[/color] total damage and damage reduction.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkName.crNavigator
    {
        en = "Navigator"
        es = "Navegante"
    }
    // context: ::Const.Strings.PerkDescription.crNavigator
    {
        en = "\nShare your expertise in navigation with your allies.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Grant [color=%perk%]Pathfinder[/color] to all allies adjacent to you at both the start and the end of your turn as long as you are not engaged in melee.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkName.crIronsideweak
    {
        en = "Iron-hide"
        es = "Piel de hierro"
    }
    // context: ::Const.Strings.PerkDescription.crIronsideweak
    {
        en = "\nThrive in the worst of conditions.\n\n[color=%passive%][u]Passive:[/u][/color]\n• All damage received is reduced by [color=%negative%]-3.3%[/color] for each adjacent opponent, up to a maximum of [color=%negative%]-20%[/color] damage reduction.\n"
        es = ""
    }
    // en = "Bruiser"
    // en base_es
    // context: ::Const.Strings.PerkDescription.crBruiser
    {
        en = "\nLearn to beat down your opponents.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Gain scaling buffs to Fatigue and Armor damage based on the damage from your Mainhand weapon. Every [color=%positive%]2[/color] points of maximum damage grants and additional [color=%positive%]+1%[/color] Armor damage and [color=%positive%]+6%[/color] Fatigue damage.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkName.crTrumpcard
    {
        en = "Trump Card"
        es = "Baza ganadora"
    }
    // context: ::Const.Strings.PerkDescription.crTrumpcard
    {
        // ::Const.Strings.PerkDescription.crTrumpcard <- "\nThis character is quick to understand the fighting style of their opponents, getting better at fighting them as the combat draws on.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Each attack applies [color=%status%]Distracted[/color] to enemies.\n\n• [color=%status%]Distracted[/color] enemies have their damage and Initiative reduced by [color=%negative%]35%[/color].\n";
        mode = "pattern"
        en = "\nThis character is quick to understand the fighting style of their opponents, getting better at fighting them as the combat draws on.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Each attack applies [color=%status%]Distracted[/color] to enemies.\n\n• [color=%status%]Distracted[/color] enemies have their damage and Initiative reduced by [color=%negative%]35%[/color].\n"
        es = ""
    }
    // context: ::Const.Strings.PerkName.crHonorheritage
    {
        en = "Honoured Heritage"
        es = "Legado honrado"
    }
    // context: ::Const.Strings.PerkDescription.crHonorheritage
    {
        en = "\nYour optimism has its benefits.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Gain a [color=%positive%]35%[/color] chance to increase your morale by one stage at the end of each turn.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkName.crBlocknormal
    {
        en = "Block Training"
        es = "Entrenamiento de bloqueo"
    }
    // context: ::Const.Strings.PerkDescription.crBlocknormal
    {
        en = "\nYou have learned to block blows with your weapon.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Whenever you are attacked by an adjacent opponent, they roll the attack a second time against your Melee Skill.\n\n• On a success, you receive only [color=%negative%]40%[/color] of the attack's damage. Otherwise gain between [color=%positive%]0-20%[/color] damage reduction based on the result.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkName.crBlockskilled
    {
        en = "Skilled Blocker"
        es = "Bloqueo experto"
    }
    // context: ::Const.Strings.PerkDescription.crBlockskilled
    {
        en = "\nYou have become skilled in blocking blows with your weapon.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Whenever you are attacked by an adjacent opponent, they roll the attack a second time against your Melee Skill.\n\n• On a success, you receive only [color=%negative%]35%[/color] of the attack's damage. Otherwise gain between [color=%positive%]0-30%[/color] damage reduction based on the result.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkName.crBlockmaster
    {
        en = "Master Blocker"
        es = "Bloqueo maestro"
    }
    // context: ::Const.Strings.PerkDescription.crBlockmaster
    {
        en = "\nYou have mastered blocking blows with your weapon.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Whenever you are attacked by an adjacent opponent, they roll the attack a second time against your Melee Skill.\n\n• On a success, you receive only [color=%negative%]30%[/color] of the attack's damage. Otherwise gain between [color=%positive%]0-40%[/color] damage reduction based on the result.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkName.crDiscipline
    {
        en = "Discipline"
        es = "Disciplina"
    }
    // context: ::Const.Strings.PerkDescription.crDiscipline
    {
        en = "\nThis character's senses are heightened when faced with mortal danger.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Gain [color=%positive%]+10[/color] Melee Defence and [color=%positive%]5[/color] Ranged Defense each time you get hit by an attack.\n\n• This bonus lasts until the start of your turn or until an attack misses against you.\n"
        es = ""
    }
    // en = "Ravager"
    // en base_es
    // context: ::Const.Strings.PerkDescription.crRavager
    {
        en = "\nTake advantage of the fear in their eyes.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Gain a stacking buff to Melee and Ranged Skill when attacking an enemy with a lower morale state than yours, and gain an additional bonus based on their total Fatigue percentage.\n\n• Gain [color=%positive%]+5[/color] melee skill and half that as ranged skill for each difference in morale tier, and an additional [color=%positive%]1[/color] for each 20% of their accumulated Fatigue.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkName.crRapidmarch
    {
        en = "Rapid March"
        es = "Marcha rápida"
    }
    // context: ::Const.Strings.PerkDescription.crRapidmarch
    {
        // ::Const.Strings.PerkDescription.crRapidmarch <- "\nTeach your allies to move more efficiently.\n\n[color=%active%][u]Active:[/u][/color]\n• Unlocks the [color=%skill%]Rapid March[/color] skill which targets an adjacent ally and reduces the AP cost for movement by [color=%negative%]1[/color] for each tile, but [color=%positive%]doubles[/color] the Fatigue cost.\n\n• Costs [color=%negative%]3[/color] AP and [color=%negative%]10[/color] Fatigue.\n";
        mode = "pattern"
        en = "\nTeach your allies to move more efficiently.\n\n[color=%active%][u]Active:[/u][/color]\n• Unlocks the [color=%skill%]Rapid March[/color] skill which targets an adjacent ally and reduces the AP cost for movement by [color=%negative%]1[/color] for each tile, but [color=%positive%]doubles[/color] the Fatigue cost.\n\n• Costs [color=%negative%]3[/color] AP and [color=%negative%]10[/color] Fatigue.\n"
        es = ""
    }
    // en = "Reach Advantage"
    // en base_es
    // context: ::Const.Strings.PerkDescription.crReachadvantage
    {
        en = "\n[color=%negative%][u]Requires:[/u] Two-Handed Melee Weapon[/color]\nLearn to use the superior reach of large weapons to keep the enemy from getting close enough to land a good hit.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Mark the enemies adjacent to you at the start of the turn, and gain [color=%positive%]+100%[/color] of your melee skill as melee defense against them until waiting or ending your turn.\n\n• When attacked by a marked opponent, reduce incoming damage by [color=%negative%]80%[/color].\n\n• You also prevent them from approaching your Zone of Control with a [color=%perk%]Spearwall[/color]-like attack which deals [color=%negative%]20%[/color] total damage.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkName.crParthianshot
    {
        en = "Parthian Shot"
        es = "Tiro parto"
    }
    // context: ::Const.Strings.PerkDescription.crParthianshot
    {
        en = "\n[color=%negative%][u]Requires:[/u] Bow[/color]\nMaster the ancient tactic of the Parthian Shot, allowing you to make a precise ranged attack while retreating, catching your enemies off guard and striking fear into their ranks.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Damage penetration and Damage to Hitpoints are increased by [color=%positive%]+2%[/color] of your remaining Action Points.\n\n• The first tile moved each turn will refund the AP and Fatigue costs.\n\n• Movement penalty costs will not be refunded.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkName.DryadSummonWolf
    {
        en = "Call Verdant Hound"
        es = "Llamar al sabueso frondoso"
    }
    // context: ::Const.Strings.PerkDescription.DryadSummonWolf
    {
        en = "\n[color=%negative%][u]Requires:[/u] Heart of the Forest[/color]\nCall upon your loyal Greenwood companions!\n\n[color=%passive%][u]Active:[/u][/color]\n• Unlocks an active skill which summons a 'Verdant Hound', a nimble creature which can flank and harrass the enemy with its superior agility.\n\n• Each use consumes a single charge of the 'Heart of the Forest'.\n\n• Costs [color=%negative%]4[/color] AP and [color=%negative%]20[/color] Fatigue.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkName.DryadSummonSnake
    {
        en = "Conjure Thicket Stalker"
        es = "Conjurar acechador de la espesura"
    }
    // context: ::Const.Strings.PerkDescription.DryadSummonSnake
    {
        en = "\n[color=%negative%][u]Requires:[/u] Heart of the Forest[/color]\nConjurer one among the deadliest of Greenwood predators!\n\n[color=%passive%][u]Active:[/u][/color]\n• Unlocks an active skill which summons a 'Thicket Stalker', a deadly assassin which can bind and harass even the hardiest of opponents.\n\n• Each use consumes a single charge of the 'Heart of the Forest'.\n\n• Costs [color=%negative%]5[/color] AP and [color=%negative%]30[/color] Fatigue.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkName.DryadSummonUnhold
    {
        en = "Beckon Woodland Protector"
        es = "Convocar protector del bosque"
    }
    // context: ::Const.Strings.PerkDescription.DryadSummonUnhold
    {
        en = "\n[color=%negative%][u]Requires:[/u] Heart of the Forest[/color]\nBeckon forth the stalwart defenders of the Greenwoods!\n\n[color=%passive%][u]Active:[/u][/color]\n• Unlocks an active skill which summons a 'Woodland Protector', an ironbark bulwark which can break even the most resilient of shieldwalls.\n\n• Each use consumes three charges of the 'Heart of the Forest'.\n\n• Costs [color=%negative%]7[/color] AP and [color=%negative%]40[/color] Fatigue.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkName.DryadSummonLindwurm
    {
        en = "Summon Forest Avatar"
        es = "Invocar avatar del bosque"
    }
    // context: ::Const.Strings.PerkDescription.DryadSummonLindwurm
    {
        en = "\n[color=%negative%][u]Requires:[/u] Heart of the Forest[/color]\nSummons the living culmination of all the anger the Greenwoods can bring to bear!\n\n[color=%passive%][u]Active:[/u][/color]\n• Unlocks an active skill which summons a 'Forest Avatar', the most powerful denizen of the Greenwoods, one which will surely bring to your foes all the fury that your wrath entails.\n\n• Each use consumes all five charges of the 'Heart of the Forest'.\n\n• Costs [color=%negative%]9[/color] AP and [color=%negative%]50[/color] Fatigue.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkName.DryadForestBlessing
    {
        en = "Blessing of the Forest"
        es = "Bendición del bosque"
    }
    // context: ::Const.Strings.PerkDescription.DryadForestBlessing
    {
        en = "\n[color=%negative%][u]Requires:[/u] Heart of the Forest[/color]\nAwaken the Greenwoods beastial nature and let your foes fertilize your home!\n\n[color=%passive%][u]Active:[/u][/color]\n• Unlocks an active skill to buff a single ally granting them increased damage and combat ability.\n\n• Each use consumes a single charge of the 'Heart of the Forest'.\n\n• Costs [color=%negative%]7[/color] AP and [color=%negative%]30[/color] Fatigue.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkName.DryadNaturalRegrowth
    {
        en = "Natural Regrowth"
        es = "Regeneración natural"
    }
    // context: ::Const.Strings.PerkDescription.DryadNaturalRegrowth
    {
        en = "\n[color=%negative%][u]Requires:[/u] Heart of the Forest[/color]\nBring to your allies the gentle touch of the forest!\n\n[color=%passive%][u]Active:[/u][/color]\n• Unlocks an active skill to heal a single ally and cure them of any temporary injuries.\n\n• Each use consumes a single charge of the 'Heart of the Forest'.\n\n• Costs [color=%negative%]2[/color] AP and [color=%negative%]15[/color] Fatigue.\n"
        es = ""
    }
    // FILE: mod_sellswords\config\y_perk_defs.nut
    // context: perkDefObjects.push().Const
    {
        en = "crbravery"
        es = ""
    }
    // context: perkDefObjects.push().Const
    {
        en = "crinitiative"
        es = ""
    }
    // context: perkDefObjects.push().Const
    {
        en = "crhitpoints"
        es = ""
    }
    // context: perkDefObjects.push().Const
    {
        en = "crstamina"
        es = ""
    }
    // context: perkDefObjects.push().Const
    {
        en = "crmeleeskill"
        es = ""
    }
    // context: perkDefObjects.push().Const
    {
        en = "crrangedskill"
        es = ""
    }
    // context: perkDefObjects.push().Const
    {
        en = "crmeleedefense"
        es = ""
    }
    // context: perkDefObjects.push().Const
    {
        en = "crrangeddefense"
        es = ""
    }
    // context: perkDefObjects.push().Const
    {
        en = "crretrofithooks"
        es = ""
    }
    // context: perkDefObjects.push().Const
    {
        en = "crirresistibleimpulse"
        es = ""
    }
    // context: perkDefObjects.push().Const
    {
        en = "crbeforethestorm"
        es = ""
    }
    // context: perkDefObjects.push().Const
    {
        en = "crresilient"
        es = ""
    }
    // FILE: mod_sellswords\config\z_perks_tree_special_no_ptr.nut
    // context: ::Const.Perks.SpecialTrees.addSpecialPerk.name
    {
        // local name = "Special" + i;
        mode = "pattern"
        en = "Special<i>"
        es = ""
    }
    // context: ::Const.Perks.SpecialTrees.addSpecialPerk.::Const.Perks[name].Name
    {
        en = "Special Perks"
        es = "Ventajas especiales"
    }
    // context: ::Const.Perks.SpecialTrees.addSpecialPerk()
    {
        en = "Once More Unto the Breach"
        es = ""
    }
    // context: ::Const.Perks.SpecialTrees.addSpecialPerk()
    {
        en = "In Delay There Lies No Plenty"
        es = ""
    }
    // context: ::Const.Perks.SpecialTrees.addSpecialPerk()
    {
        en = "A Waking Chant"
        es = ""
    }
    // context: ::Const.Perks.SpecialTrees.addSpecialPerk()
    {
        en = "Strive for Perfection"
        es = ""
    }
    // context: ::Const.Perks.SpecialTrees.addSpecialPerk()
    {
        en = "Ace of Aces"
        es = ""
    }
    // context: ::Const.Perks.SpecialTrees.addSpecialPerk()
    {
        en = "Wrong Door"
        es = ""
    }
    // context: ::Const.Perks.SpecialTrees.addSpecialPerk()
    {
        en = "Experience in street fighting made him very skilled in grappling."
        es = ""
    }
    // FILE: mod_sellswords\config\z_spawnlist_chiruunit.nut
    // context: ::Const.World.Spawn.Noblewithbaron.Name
    {
        en = "Noblewithbaron"
        es = ""
    }
    // context: ::Const.World.Spawn.Barbhunters.Name
    {
        en = "Barbhunters"
        es = ""
    }
    // context: ::Const.World.Spawn.crthieves.Name
    {
        en = "crthieves"
        es = ""
    }
    // context: ::Const.World.Spawn.SAEbandits.Name
    {
        en = "SAEbandits"
        es = ""
    }
    // context: ::Const.World.Spawn.SAEassasins.Name
    {
        en = "SAEassasins"
        es = ""
    }
    // FILE: mod_sellswords\config\z_spawnlist_enhancedunit.nut
    // context: ::Const.World.Spawn.MercenariesHIGH.Name
    {
        en = "MercenariesHIGH"
        es = ""
    }
    // context: ::Const.World.Spawn.MercenariesLOW.Name
    {
        en = "MercenariesLOW"
        es = ""
    }
    // context: ::Const.World.Spawn.Nobleenhanced.Name
    {
        en = "Nobleenhanced"
        es = ""
    }
    // en = "Vampires"
    // en = "Militia"
    // en base_es
    // en = "Caravan"
    // en base_es
    // context: ::Const.World.Spawn.Southernenhanced.Name
    {
        en = "Southernenhanced"
        es = ""
    }
    // FILE: mod_sellswords\hook_helper.nut
    // context: ::Mod_Sellswords.HookHelper.hookDoubleAP_CostIfEngageMelee._object.getTooltip.tooltip.text
    {
        en = "[color=%negative%]AP cost is doubled because this character is engaged in melee[/color]"
        es = ""
    }
    // context: ::Mod_Sellswords.HookHelper.hookNewEatFoodSystem._object.create.m.Name
    {
        en = "Eat or Give Food"
        es = "Comer o dar comida"
    }
    // context: ::Mod_Sellswords.HookHelper.hookNewEatFoodSystem._object.create.m.Description
    {
        en = "Give to an adjacent ally or eat food that slowly heals. AP cost is doubled while engaged in melee, and anyone receiving the item needs to have a free bag slot. Eating this kind of comestible will increase your Fatigue recovery, hitchance and initiative, based on amount of the food."
        es = ""
    }
    // context: ::Mod_Sellswords.HookHelper.hookSpecificItemSkill._skill.hardReset()
    {
        en = "Container"
        es = ""
    }
    // FILE: mod_sellswords\hooks\ai\world\orders\mercenary_order.nut
    // en = "Getting Hired"
    // en base_es
    // FILE: mod_sellswords\hooks\ambitions\oaths\oath_of_camaraderie_ambition.nut
    // context: oath_of_camaraderie_ambition.q.create.m.OathBoonText
    {
        en = "You can take up to [color=%positive%]18[/color] men into battle."
        es = ""
    }
    // FILE: mod_sellswords\hooks\ambitions\oaths\oath_of_endurance_ambition.nut
    // context: oath_of_endurance_ambition.q.create.m.OathBurdenText
    {
        en = "You can only take up to [color=%negative%]14[/color] men into battle."
        es = ""
    }
    // FILE: mod_sellswords\hooks\ambitions\oaths\oath_of_fortification_ambition.nut
    // context: oath_of_fortification_ambition.q.create.m.OathBoonText
    {
        en = "Your men build up [color=%negative%]25%[/color] less Fatigue when using shield skills. The 'Shield Wall' skill now grants an additional [color=%positive%]+10[/color] Melee Defense and [color=%positive%]+10[/color] Ranged Defense. The 'Knock Back' skill now staggers targets on hit."
        es = ""
    }
    // FILE: mod_sellswords\hooks\ambitions\oaths\oath_of_honor_ambition.nut
    // context: oath_of_honor_ambition.q.create.m.OathBoonText
    {
        en = "Your men start battle at Confident morale. When you are at Confident morale, gain [color=%positive%]+20%[/color] resolve."
        es = ""
    }
    // FILE: mod_sellswords\hooks\ambitions\oaths\oath_of_sacrifice_ambition.nut
    // context: oath_of_sacrifice_ambition.q.create.m.OathBoonText
    {
        en = "None of your men take any crowns as wage. And the threshold to sustain injuries on getting hit is increased by [color=%positive%]20%[/color]."
        es = ""
    }
    // FILE: mod_sellswords\hooks\ambitions\oaths\oath_of_valor_ambition.nut
    // context: oath_of_valor_ambition.q.create.m.OathBoonText
    {
        en = "Your men will never flee while in battle, while all attributes debuff cause by low morale will be [color=%positive%]halved[/color]."
        es = ""
    }
    // FILE: mod_sellswords\hooks\ambitions\oaths\oath_of_wrath_ambition.nut
    // context: oath_of_wrath_ambition.q.create.m.OathBurdenText
    {
        en = "Your men have [color=%negative%]-5[/color] Melee Defense and [color=%negative%]-5[/color] Ranged Defense."
        es = ""
    }
    // FILE: mod_sellswords\hooks\config\strings.nut
    // context: ::Const.Strings.PerkDescription.LegendAthlete
    {
        // ::Const.Strings.PerkDescription.LegendAthlete = "\nYou're a well-rounded athlete!\n\n[color=%active%][u]Active:[/u][/color]\n• Unlocks the [color=%skill%]Sprint[/color] skill which allows you to quickly cover four tiles in a straight line.\n\n• Does not work across rough terrain or through enemy zones of control.\n\n• Costs [color=%negative%]5[/color] AP and [color=%negative%]25[/color] Fatigue \n\n• Additionally, unlock the [color=%skill%]Climb[/color] skill which allows you to climb sheer cliffs up to five levels of height in one action.\n\n• Does not trigger attacks of opportunity.\n\n• Costs [color=%negative%]3[/color] AP and [color=%negative%]20[/color] Fatigue.\n\n• Picking the perk will also add [color=%perk%]Furinkazan[/color] to your perk map, which reduces the cost of [color=%skill%]Sprint[/color] and [color=%skill%]Climb[/color].\n";
        mode = "pattern"
        en = "\nYou're a well-rounded athlete!\n\n[color=%active%][u]Active:[/u][/color]\n• Unlocks the [color=%skill%]Sprint[/color] skill which allows you to quickly cover four tiles in a straight line.\n\n• Does not work across rough terrain or through enemy zones of control.\n\n• Costs [color=%negative%]5[/color] AP and [color=%negative%]25[/color] Fatigue \n\n• Additionally, unlock the [color=%skill%]Climb[/color] skill which allows you to climb sheer cliffs up to five levels of height in one action.\n\n• Does not trigger attacks of opportunity.\n\n• Costs [color=%negative%]3[/color] AP and [color=%negative%]20[/color] Fatigue.\n\n• Picking the perk will also add [color=%perk%]Furinkazan[/color] to your perk map, which reduces the cost of [color=%skill%]Sprint[/color] and [color=%skill%]Climb[/color].\n"
        es = ""
    }
    // context: ::Const.Strings.PerkDescription.LegendSmackdown
    {
        // ::Const.Strings.PerkDescription.LegendSmackdown = "\nUse your size and strength to bully your way into a prime position.\n\n[color=%passive%][u]Passive:[/u][/color] \n• Effectiveness vs Armor is increased by [color=%positive%]+20%[/color]. The bonus is increased to [color=%positive%]+30%[/color] for Two-Handed Weapons.\n\n[color=%passive%][u]Active:[/u][/color]\n• Unlocks the [color=%skill%]Wind Up[/color] skill which prepares your next attack to [color=%status%]Knock Back[/color] and [color=%status%]Baffle[/color] your target on hit.\n• [color=%status%]Baffled[/color] enemies suffer [color=%negative%]-15%[/color] Damage, Fatigue, and Initiative.\n\n• Additionally, on hit, reduce targets AP by [color=%negative%]2[/color] for two turns.\n\n• Costs [color=%negative%]2[/color] AP and [color=%negative%]10[/color] Fatigue.\n\n• AP cost is reduced to [color=%negative%]1[/color] if wielding a Two-Handed Melee weapon. Works only with melee weapons, unarmed attacks and one handed slings. With one handed slings it will grant the [color=%skill%]Prepare Bullet[/color] effect.\n";
        mode = "pattern"
        en = "\nUse your size and strength to bully your way into a prime position.\n\n[color=%passive%][u]Passive:[/u][/color] \n• Effectiveness vs Armor is increased by [color=%positive%]+20%[/color]. The bonus is increased to [color=%positive%]+30%[/color] for Two-Handed Weapons.\n\n[color=%passive%][u]Active:[/u][/color]\n• Unlocks the [color=%skill%]Wind Up[/color] skill which prepares your next attack to [color=%status%]Knock Back[/color] and [color=%status%]Baffle[/color] your target on hit.\n• [color=%status%]Baffled[/color] enemies suffer [color=%negative%]-15%[/color] Damage, Fatigue, and Initiative.\n\n• Additionally, on hit, reduce targets AP by [color=%negative%]2[/color] for two turns.\n\n• Costs [color=%negative%]2[/color] AP and [color=%negative%]10[/color] Fatigue.\n\n• AP cost is reduced to [color=%negative%]1[/color] if wielding a Two-Handed Melee weapon. Works only with melee weapons, unarmed attacks and one handed slings. With one handed slings it will grant the [color=%skill%]Prepare Bullet[/color] effect.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkDescription.LegendSpecStaffStun
    {
        // ::Const.Strings.PerkDescription.LegendSpecStaffStun = "\nMaster the movements required to spin your staff in a great flourish so that it lands with additional force.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Any strike with a Staff or Sling-Staff that would normally [color=%status%]Daze[/color], also [color=%status%]Stuns[/color] and [color=%status%]Staggers[/color]. This does not apply to AoE attacks.\n\n• Staff Sweep now applies [color=%status%]Dazed[/color].\n\n• [color=%skill%]Whack a' Smack[/color] gains [color=%positive%]+10%[/color] chance to hit.\n";
        mode = "pattern"
        en = "\nMaster the movements required to spin your staff in a great flourish so that it lands with additional force.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Any strike with a Staff or Sling-Staff that would normally [color=%status%]Daze[/color], also [color=%status%]Stuns[/color] and [color=%status%]Staggers[/color]. This does not apply to AoE attacks.\n\n• Staff Sweep now applies [color=%status%]Dazed[/color].\n\n• [color=%skill%]Whack a' Smack[/color] gains [color=%positive%]+10%[/color] chance to hit.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkDescription.LegendSpecStaffStun
    {
        // ::Const.Strings.PerkDescription.LegendSpecStaffStun = "\nMaster the movements required to spin your staff in a great flourish so that it lands with additional force.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Any strike with a Staff or Sling-Staff that would normally [color=%status%]Daze[/color], also [color=%status%]Stuns[/color] and [color=%status%]Staggers[/color]. This does not apply to AoE attacks.\n\n• Staff Sweep now applies [color=%status%]Dazed[/color].\n";
        mode = "pattern"
        en = "\nMaster the movements required to spin your staff in a great flourish so that it lands with additional force.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Any strike with a Staff or Sling-Staff that would normally [color=%status%]Daze[/color], also [color=%status%]Stuns[/color] and [color=%status%]Staggers[/color]. This does not apply to AoE attacks.\n\n• Staff Sweep now applies [color=%status%]Dazed[/color].\n"
        es = ""
    }
    // context: ::Const.Strings.PerkDescription.LegendTumble
    {
        // ::Const.Strings.PerkDescription.LegendTumble = "\nMake use of your acrobatic skill to improve your movements.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Reduces the Fatigue Cost of [color=%skill%]Lunge[/color], [color=%skill%]Footwork[/color], [color=%skill%]Leap[/color], [color=%skill%]Sprint[/color], [color=%skill%]Evasion[/color], and [color=%skill%]Audacious Charge[/color] by [color=%negative%]50%[/color].\n\n• The Action Point cost of all these skills, except [color=%skill%]Lunge[/color], is reduced by [color=%negative%]1[/color] and that of [color=%skill%]Leap[/color] is reduced by [color=%negative%]3[/color].\n\n• This is an upgraded version of [color=%perk%]Furinkazan[/color] and is not stackable.\n";
        mode = "pattern"
        en = "\nMake use of your acrobatic skill to improve your movements.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Reduces the Fatigue Cost of [color=%skill%]Lunge[/color], [color=%skill%]Footwork[/color], [color=%skill%]Leap[/color], [color=%skill%]Sprint[/color], [color=%skill%]Evasion[/color], and [color=%skill%]Audacious Charge[/color] by [color=%negative%]50%[/color].\n\n• The Action Point cost of all these skills, except [color=%skill%]Lunge[/color], is reduced by [color=%negative%]1[/color] and that of [color=%skill%]Leap[/color] is reduced by [color=%negative%]3[/color].\n\n• This is an upgraded version of [color=%perk%]Furinkazan[/color] and is not stackable.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkDescription.LegendLastStand
    {
        en = "\n'This is the hill that you will NOT die on!'\n\n[color=%passive%][u]Passive:[/u][/color]\n• Gain [color=%positive%]+1[/color] additional Melee and Ranged Defense for every [color=%negative%]2%[/color] of missing Hitpoints below [color=%negative%]66%[/color]\n\n• Gain [color=%positive%]+1[/color] additional Action Points for every [color=%negative%]20%[/color] of missing Hitpoints.\n\n• When below [color=%negative%]44%[/color] Hitpoints this character becomes immune to the effects of subsequent injuries, and moral is no longer affected by health loss.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkDescription.Indomitable
    {
        // ::Const.Strings.PerkDescription.Indomitable = "\n'Mountains cannot be moved, nor taken down!'\n\n[color=%passive%][u]Active:[/u][/color]\n• Unlocks the [color=%skill%]Indomitable[/color] skill which grants a [color=%negative%]50%[/color] damage reduction, as well as immunity to being [color=%status%]Stunned[/color], [color=%status%]Knocked Back[/color], [color=%status%]Grabbed[/color], or [color=%status%]Swallowed[/color] for one turn.\n\n• Base Resolve is [color=%positive%]doubled[/color] until the effect ends.\n• Costs [color=%negative%]5[/color] AP and [color=%negative%]25[/color] Fatigue.\n";
        mode = "pattern"
        en = "\n'Mountains cannot be moved, nor taken down!'\n\n[color=%passive%][u]Active:[/u][/color]\n• Unlocks the [color=%skill%]Indomitable[/color] skill which grants a [color=%negative%]50%[/color] damage reduction, as well as immunity to being [color=%status%]Stunned[/color], [color=%status%]Knocked Back[/color], [color=%status%]Grabbed[/color], or [color=%status%]Swallowed[/color] for one turn.\n\n• Base Resolve is [color=%positive%]doubled[/color] until the effect ends.\n• Costs [color=%negative%]5[/color] AP and [color=%negative%]25[/color] Fatigue.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkDescription.LegendTwirl
    {
        // ::Const.Strings.PerkDescription.LegendTwirl = "\nPractice in physical movement with a partner has given the ability to take the lead and move someone's body in a twirling movement.\n\n[color=%passive%][u]Passive:[/u][/color]\n • The [color=%skill%]Rotation[/color] skill can now target enemies as well as allies. If you don't have [color=%perk%]Rotation[/color], taking this perk will grant you it for as long as you have this perk.\n\n• Picking the perk will also add [color=%perk%]Furinkazan[/color] to your perk map, which reduces the cost of [color=%skill%]Rotation[/color].\n\n• Costs [color=%negative%]3[/color] AP and [color=%negative%]25[/color] Fatigue.\n";
        mode = "pattern"
        en = "\nPractice in physical movement with a partner has given the ability to take the lead and move someone's body in a twirling movement.\n\n[color=%passive%][u]Passive:[/u][/color]\n • The [color=%skill%]Rotation[/color] skill can now target enemies as well as allies. If you don't have [color=%perk%]Rotation[/color], taking this perk will grant you it for as long as you have this perk.\n\n• Picking the perk will also add [color=%perk%]Furinkazan[/color] to your perk map, which reduces the cost of [color=%skill%]Rotation[/color].\n\n• Costs [color=%negative%]3[/color] AP and [color=%negative%]25[/color] Fatigue.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkDescription.QuickHands
    {
        en = "\nLooking for this?\n\n[color=%passive%][u]Passive:[/u][/color]\n• Swapping an item in battle becomes a free action with no Action Point cost, once every turn.\n\n• Does not work when swapping a Shield or between Two-Handed Melee Weapons.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkDescription.LegendMuscularity
    {
        en = "\n[color=%negative%][u]Requires:[/u] Melee or Throwing Weapon Attack[/color]\nPut your full weight into every blow!\n\n[color=%passive%][u]Passive:[/u][/color]\n• Gain additional Minimum and Maximum Damage based on your current Hitpoints. \n\n• The bonus is [color=%positive%]1.5%[/color] of your current Hitpoints per AP for attacks with a base Action Point cost of 5 or less, and [color=%positive%]2%[/color] per AP for attacks with a base Action Point cost of 6 or more.\n\n• The factor is reduced to [color=%negative%]60%[/color] for weapons that have a range of more than one tile and [color=%negative%]80%[/color] for Daggers and Goblin Swords.\n\n• The bonus damage cannot be higher than [color=%positive%]40[/color] for attacks with a base Action cost of 5 or less and [color=%positive%]60[/color] for attacks with base AP cost of 6 or more.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkDescription.Overwhelm
    {
        // ::Const.Strings.PerkDescription.Overwhelm = "\nLearn to take advantage of your initiative and prevent the enemy from attacking effectively by overwhelming them with your attacks!\n\n[color=%passive%][u]Active/Passive:[/u][/color]\n• With every attack, hit or miss, against an opponent that acts after you in the current round, inflict [color=%status%]Overwhelmed[/color] which lowers both Melee and Ranged Skill by [color=%negative%]-10%[/color] for one turn.\n\n• The effect stacks with each attack, up to a maximum of 7 times, and can be applied to multiple targets at once with a single attack.\n\n• Additionally, unlocks the [color=%skill%]Quick Feint[/color] skill which allows you to apply [color=%status%]Overwhelmed[/color] to 4 adjacent targets, and can be used every other turn.\n\n• Costs [color=%negative%]1[/color] AP and [color=%negative%]5[/color] Fatigue.\n";
        mode = "pattern"
        en = "\nLearn to take advantage of your initiative and prevent the enemy from attacking effectively by overwhelming them with your attacks!\n\n[color=%passive%][u]Active/Passive:[/u][/color]\n• With every attack, hit or miss, against an opponent that acts after you in the current round, inflict [color=%status%]Overwhelmed[/color] which lowers both Melee and Ranged Skill by [color=%negative%]-10%[/color] for one turn.\n\n• The effect stacks with each attack, up to a maximum of 7 times, and can be applied to multiple targets at once with a single attack.\n\n• Additionally, unlocks the [color=%skill%]Quick Feint[/color] skill which allows you to apply [color=%status%]Overwhelmed[/color] to 4 adjacent targets, and can be used every other turn.\n\n• Costs [color=%negative%]1[/color] AP and [color=%negative%]5[/color] Fatigue.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkDescription.LegendBattleheart
    {
        en = "\nWade into the thick of battle, dodging blades from behind and above, aware of all around you at the heart of the battle.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Being surrounded no longer affects this character's Defenses at all.\n\n• Upgraded version of [color=%perk%]Underdog[/color], immune to [color=%perk%]Backstabber[/color].\n\n• Also prevents moral checks upon enemies entering your Zone of Control.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkDescription.Underdog
    {
        en = "\nI'm used to it.\n\n[color=%passive%][u]Passive:[/u][/color]\n• The defense malus due to being surrounded by opponents is reduced by [color=%negative%]5[/color].\n\n• If an attacker has the [color=%perk%]Strength In Numbers[/color] perk, the effect of that perk is negated, and the normal defense malus due to being surrounded is applied instead.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkDescription.SunderingStrikes
    {
        en = "\nLearn how to strike best at your targets' Armor to destroy it as fast as possible.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Effectiveness against Armor is increased by [color=%positive%]20%[/color] of your weapon's Armor effectiveness.\n\n• The bonus is increased to [color=%positive%]30%[/color] for Two-Handed Weapons.\n\n• When unarmed, effectiveness against Armor is increased by [color=%positive%]20%[/color].\n"
        es = ""
    }
    // context: ::Const.Strings.PerkDescription.LegendShieldsUp
    {
        // ::Const.Strings.PerkDescription.LegendShieldsUp = "\nDrilling your troops in a shieldwall prepares their reaction time to avoid early deaths on the battlefield.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Taking this perk ensures every mercenary with a shield will use [color=%skill%]Shieldwall[/color] or [color=%skill%]Fortify[/color] before the start of each battle.\n";
        mode = "pattern"
        en = "\nDrilling your troops in a shieldwall prepares their reaction time to avoid early deaths on the battlefield.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Taking this perk ensures every mercenary with a shield will use [color=%skill%]Shieldwall[/color] or [color=%skill%]Fortify[/color] before the start of each battle.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkName.LegendSlaughterer
    {
        en = "Slaughterer"
        es = "Matarife"
    }
    // context: ::Const.Strings.PerkDescription.LegendSlaughterer
    {
        en = "\nA gruesome display, enemies are more likely to lose morale when they witness their allies get split in two.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Melee kills are always fatalities.\n\n• Fatalaties have a [color=%negative%]-10[/color] penalty to enemy Resolve checks.\n\n• Having the 'Bloodthirsty' trait allows you to trigger an additional positive morale check when killing an enemy.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkDescription.LegendCheerOn
    {
        // ::Const.Strings.PerkDescription.LegendCheerOn = "\n[color=%negative%][u]Requires:[/u] Instrument or Banner[/color]\nUse your way with song to cheer on an ally!\n\n[color=%active%][u]Active:[/u][/color]\n• Unlocks the [color=%skill%]Cheer On[/color] skill which grants [color=%positive%]+2[/color] Action Points to an adjacent ally.\n\n• Costs [color=%negative%]3[/color] AP and [color=%negative%]10[/color] Fatigue.\n";
        mode = "pattern"
        en = "\n[color=%negative%][u]Requires:[/u] Instrument or Banner[/color]\nUse your way with song to cheer on an ally!\n\n[color=%active%][u]Active:[/u][/color]\n• Unlocks the [color=%skill%]Cheer On[/color] skill which grants [color=%positive%]+2[/color] Action Points to an adjacent ally.\n\n• Costs [color=%negative%]3[/color] AP and [color=%negative%]10[/color] Fatigue.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkDescription.LegendFavouredEnemyGhoul
    {
        // ::Const.Strings.PerkDescription.LegendFavouredEnemyGhoul = ::Const.Strings.PerkDescription.LegendFavouredEnemyGhoul += "\n\n" + "\n\n• When this character reaches a bonus of [color=%positive%]15%[/color], the perk point spent is refunded.\n";
        en = "\n\n\n\n• When this character reaches a bonus of [color=%positive%]15%[/color], the perk point spent is refunded.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkDescription.LegendFavouredEnemyHexen
    {
        // ::Const.Strings.PerkDescription.LegendFavouredEnemyHexen = ::Const.Strings.PerkDescription.LegendFavouredEnemyHexen += "\n\n" + "\n• When this character reaches a bonus of [color=%positive%]15%[/color], the perk point spent is refunded.\n";
        en = "\n\n\n• When this character reaches a bonus of [color=%positive%]15%[/color], the perk point spent is refunded.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkDescription.LegendFavouredEnemyArcher
    {
        en = "\nMany claim to be the greatest shot in the land, but none have outshot you yet.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Grants [color=%positive%]+5%[/color] base bonus to melee skill, ranged skill, and maximum damage while fighting archer archetypes.\n\n• Additionally, this bonus increases the more archer archetypes you kill and counts all kills made previously with this character retroactively.\n\n• Increase per kill:\n  - Master Archer | [color=%positive%]+0.5%[/color]\n  - Bandit Marksman | [color=%positive%]+0.125%[/color]\n  - Rabble Poacher | [color=%positive%]+0.025%[/color]\n  - Bandit Poacher | [color=%positive%]+0.0625%[/color]\n  - Militia Marksman | [color=%positive%]+0.05%[/color]\n  - Arbalist | [color=%positive%]+0.25%[/color]\n  - Slinger | [color=%positive%]+0.0125%[/color]\n  - Goblin Ambusher | [color=%positive%]+0.0125%[/color]\n  - Nomad Slinger | [color=%positive%]+0.0125%[/color]\n  - Nomad Marksman | [color=%positive%]+0.25%[/color]\n  - Gunner | [color=%positive%]+0.25%[/color]\n  - Desert Stalker | [color=%positive%]+0.5%[/color]\n\n• Also increases spawn rate of archer archetype champions.\n\n• Reduces the penalty for attacking targets behind cover by [color=%negative%]33%[/color].\n\n• Total bonus capped at 25%.\n\n• When this character reaches a bonus of [color=%positive%]15%[/color], the perk point spent is refunded.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkDescription.LegendInTheZone
    {
        en = "\nUse your Armor's blend of protection and mobility to punish your foes mistakes!\n\n[color=%passive%][u]Passive:[/u][/color]\n• Gain a stacking buff that boosts your Melee Skill and Melee Damage by [color=%positive%]0.5%[/color] up to a maximum of [color=%positive%]10%[/color].\n\n• Gain [color=%positive%]0.5%[/color] when you dodge a Melee attack and lose [color=%positive%]1%[/color] when you get hit by any attack.\n\n• When engaged in Melee, the Melee Damage bonus is doubled, up to a maximum of [color=%positive%]20%[/color], and the Melee Skill bonus is converted into Melee Defense instead.\n\n• If your Initiative is higher than twice your combined body and head Armor's penalty to Maximum Fatigue, you start the battle with stacks equal to your Armor's weight above 15.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkDescription.LegendRebound
    {
        en = "\nSurpass your limits!\n\n[color=%passive%][u]Passive:[/u][/color]\n• Fatigue regeneration is increased by [color=%positive%]+5[/color] while over 75% fatigued.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkName.LegendPiercingShot
    {
        en = "Piercing Shot"
        es = "Disparo perforante"
    }
    // context: ::Const.Strings.PerkDescription.LegendPiercingShot
    {
        // ::Const.Strings.PerkDescription.LegendPiercingShot = "\n[color=%negative%][u]Requires:[/u] Crossbow [/color]\nLaunch a shot so powerful it can hit two targets in a straight line.\n\n[color=%passive%][u]Active/Passive:[/u][/color]\n• Unlocks the [color=%skill%]Piercing Bolt[/color] skill which allows you to fire a powerful shot that can pass through your target, dealing [color=%negative%]50%[/color] damage to the enemy behind them.\n\n• Additionally, Handgonnes gain [color=%positive%]+1[/color] range.\n\n• Costs [color=%negative%]5[/color] AP and [color=%negative%]20[/color] Fatigue.\n";
        mode = "pattern"
        en = "\n[color=%negative%][u]Requires:[/u] Crossbow [/color]\nLaunch a shot so powerful it can hit two targets in a straight line.\n\n[color=%passive%][u]Active/Passive:[/u][/color]\n• Unlocks the [color=%skill%]Piercing Bolt[/color] skill which allows you to fire a powerful shot that can pass through your target, dealing [color=%negative%]50%[/color] damage to the enemy behind them.\n\n• Additionally, Handgonnes gain [color=%positive%]+1[/color] range.\n\n• Costs [color=%negative%]5[/color] AP and [color=%negative%]20[/color] Fatigue.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkDescription.FastAdaption
    {
        en = "\nAdapt to your opponent's moves!\n\n[color=%passive%][u]Passive:[/u][/color]\n• Gain an additional stacking [color=%positive%]+20%[/color] chance to hit with each attack that misses an opponent.\n\n• Upon landing a hit, the character will also recover 1 Action Point for every stack up to a maximum of 3 and the bonus will be reset. The refund cannot exceed the maximum Action Points.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkDescription.Fearsome
    {
        en = "\nMake them scatter and flee!\n\n[color=#4f1800][u]Passive:[/u][/color]\n• Any attack that inflicts at least [color=%positive%]1[/color] point of damage to Hitpoints triggers a morale check for the opponent with a penalty equal to [color=%negative%]20%[/color] of your current Resolve.\n\n[color=%negative%]Does not trigger multiple times from the same attacker on the same target in one attack.[/color]\n"
        es = ""
    }
    // context: ::Const.Strings.PerkDescription.Fearsome
    {
        en = "\nMake them scatter and flee!\n\n[color=%passive%][u]Passive:[/u][/color]\n• Any attack that inflicts at least [color=%positive%]1[/color] point of damage to hitpoints triggers a morale check for the opponent with a penalty equal to [color=%negative%]20%[/color] of your current Resolve.\n\n• A kill [color=%positive%]triples[/color] this effect for your next attack, but if you miss the effect will be wasted.\n\n•[color=%negative%] Does not trigger multiple times from the same attacker on the same target from a single attack[/color].\n"
        es = ""
    }
    // context: ::Const.Strings.PerkDescription.Adrenaline
    {
        // ::Const.Strings.PerkDescription.Adrenaline = "\nSeize the initiative!\n\n[color=%active%][u]Active:[/u][/color]\n• Unlocks the [color=%skill%]Adrenaline[/color] skill which puts you first in the turn order for the next round, allowing you another turn before your enemies.\n\n• Additionally adds [color=%perk%]Irresistible Impulse[/color] to your perk map, which grants additional benefits when using [color=%skill%]Adrenaline[/color].\n\n• Costs [color=%negative%]1[/color] AP and [color=%negative%]20[/color] Fatigue.\n";
        mode = "pattern"
        en = "\nSeize the initiative!\n\n[color=%active%][u]Active:[/u][/color]\n• Unlocks the [color=%skill%]Adrenaline[/color] skill which puts you first in the turn order for the next round, allowing you another turn before your enemies.\n\n• Additionally adds [color=%perk%]Irresistible Impulse[/color] to your perk map, which grants additional benefits when using [color=%skill%]Adrenaline[/color].\n\n• Costs [color=%negative%]1[/color] AP and [color=%negative%]20[/color] Fatigue.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkDescription.ReachAdvantage
    {
        en = "\nLearn to use the superior reach of large weapons to keep the enemy from getting close enough to land a good hit.\n\n[color=%passive%][u]Passive:[/u][/color]\n• When hitting an enemy, gain [color=%positive%]+100%[/color] of your Melee Skill as Melee Defense against them until waiting or ending your turn.\n\n• Also, attempt to prevent them from approaching your Zone of Control with an attack of opportunity until next turn with a damage reduction of [color=%negative%]20%[/color].\n"
        es = ""
    }
    // context: ::Const.Strings.PerkDescription.Footwork
    {
        // ::Const.Strings.PerkDescription.Footwork = "\nWork those feet!\n\n[color=%passive%][u]Active:[/u][/color]\n• Unlocks the [color=%skill%]Footwork[/color] skill which allows you to leave a Zone of Control without triggering free attacks by using skillful footwork.\n\n• The Fatigue Cost of the skill increases by [color=%positive%]1[/color] for every 1 point of total penalty to maximum Fatigue from head and body Armor above 15, up to a maximum Fatigue Cost of [color=%negative%]20[/color].\n\n• Picking the perk will also add [color=%perk%]Furinkazan[/color] to your perk map, which reduces the cost of [color=%skill%]Footwork[/color].\n\n• Costs [color=%negative%]3[/color] AP and [color=%negative%]10[/color] Fatigue.\n";
        mode = "pattern"
        en = "\nWork those feet!\n\n[color=%passive%][u]Active:[/u][/color]\n• Unlocks the [color=%skill%]Footwork[/color] skill which allows you to leave a Zone of Control without triggering free attacks by using skillful footwork.\n\n• The Fatigue Cost of the skill increases by [color=%positive%]1[/color] for every 1 point of total penalty to maximum Fatigue from head and body Armor above 15, up to a maximum Fatigue Cost of [color=%negative%]20[/color].\n\n• Picking the perk will also add [color=%perk%]Furinkazan[/color] to your perk map, which reduces the cost of [color=%skill%]Footwork[/color].\n\n• Costs [color=%negative%]3[/color] AP and [color=%negative%]10[/color] Fatigue.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkDescription.Rotation
    {
        // ::Const.Strings.PerkDescription.Rotation = "\nJust like dancing with your nan when you were young.\n\n[color=%active%][u]Active:[/u][/color]\n• Unlocks the [color=%skill%]Rotation[/color] skill which allows two characters to switch places while ignoring Zone of Control, as long as neither character is [color=%status%]Stunned[/color], [color=%status%]Rooted[/color] or otherwise disabled.\n\n• Picking this perk will also add [color=%perk%]Furinkazan[/color] to your perk map, which reduces the cost of [color=%skill%]Rotation[/color]\n\n• Costs [color=%negative%]3[/color] AP and [color=%negative%]25[/color] Fatigue.\n";
        mode = "pattern"
        en = "\nJust like dancing with your nan when you were young.\n\n[color=%active%][u]Active:[/u][/color]\n• Unlocks the [color=%skill%]Rotation[/color] skill which allows two characters to switch places while ignoring Zone of Control, as long as neither character is [color=%status%]Stunned[/color], [color=%status%]Rooted[/color] or otherwise disabled.\n\n• Picking this perk will also add [color=%perk%]Furinkazan[/color] to your perk map, which reduces the cost of [color=%skill%]Rotation[/color]\n\n• Costs [color=%negative%]3[/color] AP and [color=%negative%]25[/color] Fatigue.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkDescription.LegendEvasion
    {
        // ::Const.Strings.PerkDescription.LegendEvasion = "\n'Excuse me'\n\n[color=%active%][u]Active:[/u][/color]\n• Unlocks the [color=%skill%]Evasion[/color] skill which enables this character to move swiftly and safely through any Zone of Control for the next whole turn without incurring any free attacks.\n\n• Picking this perk will also add [color=%perk%]Furinkazan[/color] to your perk map, which reduces the cost of [color=%skill%]Evasion[/color]\n\n• Costs [color=%negative%]4[/color] AP and [color=%negative%]30[/color] Fatigue.\n";
        mode = "pattern"
        en = "\n'Excuse me'\n\n[color=%active%][u]Active:[/u][/color]\n• Unlocks the [color=%skill%]Evasion[/color] skill which enables this character to move swiftly and safely through any Zone of Control for the next whole turn without incurring any free attacks.\n\n• Picking this perk will also add [color=%perk%]Furinkazan[/color] to your perk map, which reduces the cost of [color=%skill%]Evasion[/color]\n\n• Costs [color=%negative%]4[/color] AP and [color=%negative%]30[/color] Fatigue.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkDescription.LegendChoke
    {
        // ::Const.Strings.PerkDescription.LegendChoke = "\nOnce an opponent is fatigued, it may be easier to choke them out than to fight through their Armor.\n\n[color=%active%][u]Active:[/u][/color]\n• Unlocks the [color=%skill%]Choke[/color] skill when both hands are free.\n\n• [color=%status%]Choked[/color] enemies have their Fatigue Recovery reduced by [color=%negative%]15[/color].\n\n• Damage inflicted is equal to the sum of your current Initiative divided by 4 and current Hitpoints divided by 5.\n\n• Hit chance determined by your target's Fatigue, [color=%negative%]0%[/color] if they are fresh and [color=%positive%]100%[/color] if they are exhausted.\n\n• For every point of your targets body Armor that exceeds 125, a penalty is applied to hit chance, up to a maximum of [color=%negative%]35%[/color].\n\n• Hit chance is increased by [color=%positive%]+10%[/color] if your target is [color=%status%]Dazed[/color] or [color=%status%]Parried[/color], [color=%positive%]+15%[/color] if they are [color=%status%]Stunned[/color] or [color=%status%]Netted[/color], and [color=%positive%]+20%[/color] if they are [color=%status%]Grappled[/color] or [color=%status%]Sleeping[/color].\n\n• If your target is [color=%status%]Grappled[/color], damage is increased by [color=%positive%]50%[/color].\n\n• Costs [color=%negative%]4[/color] AP and [color=%negative%]20[/color] Fatigue.\n";
        mode = "pattern"
        en = "\nOnce an opponent is fatigued, it may be easier to choke them out than to fight through their Armor.\n\n[color=%active%][u]Active:[/u][/color]\n• Unlocks the [color=%skill%]Choke[/color] skill when both hands are free.\n\n• [color=%status%]Choked[/color] enemies have their Fatigue Recovery reduced by [color=%negative%]15[/color].\n\n• Damage inflicted is equal to the sum of your current Initiative divided by 4 and current Hitpoints divided by 5.\n\n• Hit chance determined by your target's Fatigue, [color=%negative%]0%[/color] if they are fresh and [color=%positive%]100%[/color] if they are exhausted.\n\n• For every point of your targets body Armor that exceeds 125, a penalty is applied to hit chance, up to a maximum of [color=%negative%]35%[/color].\n\n• Hit chance is increased by [color=%positive%]+10%[/color] if your target is [color=%status%]Dazed[/color] or [color=%status%]Parried[/color], [color=%positive%]+15%[/color] if they are [color=%status%]Stunned[/color] or [color=%status%]Netted[/color], and [color=%positive%]+20%[/color] if they are [color=%status%]Grappled[/color] or [color=%status%]Sleeping[/color].\n\n• If your target is [color=%status%]Grappled[/color], damage is increased by [color=%positive%]50%[/color].\n\n• Costs [color=%negative%]4[/color] AP and [color=%negative%]20[/color] Fatigue.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkDescription.LegendSpecUnarmed
    {
        // ::Const.Strings.PerkDescription.LegendSpecUnarmed = "\nMaster the martial arts of unarmed combat.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Reduces the Fatigue costs of [color=%skill%]Hand to Hand[/color], [color=%skill%]Kick[/color], [color=%skill%]Grapple[/color], and [color=%skill%]Tackle[/color] by [color=%negative%]25%[/color].\n\n• Lowers AP cost for [color=%skill%]Hand to Hand[/color] by [color=%negative%]1[/color] and increases Fatigue inflicted by [color=%positive%]5[/color].\n\n• [color=%skill%]Kick[/color] has its [color=%status%]Daze[/color] chance increased to [color=%positive%]50%[/color] and hit chance increased by [color=%positive%]15%[/color].\n\n• [color=%skill%]Choke[/color] damage is increased by [color=%positive%]+50%[/color] when target is already [color=%status%]Choked[/color] or [color=%skill%]Grappled[/color].\n\n• [color=%skill%]Grapple[/color] now has a [color=%positive%]100%[/color] chance to [color=%status%]Disarm[/color] on hit and the hit chance is increased by [color=%positive%]+10%[/color].\n\n• [color=%skill%]Tackle[/color] gains [color=%positive%]+10%[/color] chance to hit.\n";
        mode = "pattern"
        en = "\nMaster the martial arts of unarmed combat.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Reduces the Fatigue costs of [color=%skill%]Hand to Hand[/color], [color=%skill%]Kick[/color], [color=%skill%]Grapple[/color], and [color=%skill%]Tackle[/color] by [color=%negative%]25%[/color].\n\n• Lowers AP cost for [color=%skill%]Hand to Hand[/color] by [color=%negative%]1[/color] and increases Fatigue inflicted by [color=%positive%]5[/color].\n\n• [color=%skill%]Kick[/color] has its [color=%status%]Daze[/color] chance increased to [color=%positive%]50%[/color] and hit chance increased by [color=%positive%]15%[/color].\n\n• [color=%skill%]Choke[/color] damage is increased by [color=%positive%]+50%[/color] when target is already [color=%status%]Choked[/color] or [color=%skill%]Grappled[/color].\n\n• [color=%skill%]Grapple[/color] now has a [color=%positive%]100%[/color] chance to [color=%status%]Disarm[/color] on hit and the hit chance is increased by [color=%positive%]+10%[/color].\n\n• [color=%skill%]Tackle[/color] gains [color=%positive%]+10%[/color] chance to hit.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkDescription.HoldOut
    {
        // ::Const.Strings.PerkDescription.HoldOut = "\nKeep it together!\n\n[color=%passive%][u]Passive:[/u][/color]\n• Any negative status effect with a finite duration (e.g., [color=%status%]Bleeding[/color], [color=%status%]Charmed[/color]) has its duration reduced to one turn.\n\n• Status effects that have their effects grow weaker over several turns (e.g. [color=%status%]Goblin Poison[/color]) are at their weakest state from the start.\n\n• Grants a [color=%negative%]25%[/color] reduction to the effect of all negative statuses.\n\n• Raises the chance to survive being struck down and not killed from [color=%negative%]33%[/color] to [color=%positive%]66%[/color].\n";
        mode = "pattern"
        en = "\nKeep it together!\n\n[color=%passive%][u]Passive:[/u][/color]\n• Any negative status effect with a finite duration (e.g., [color=%status%]Bleeding[/color], [color=%status%]Charmed[/color]) has its duration reduced to one turn.\n\n• Status effects that have their effects grow weaker over several turns (e.g. [color=%status%]Goblin Poison[/color]) are at their weakest state from the start.\n\n• Grants a [color=%negative%]25%[/color] reduction to the effect of all negative statuses.\n\n• Raises the chance to survive being struck down and not killed from [color=%negative%]33%[/color] to [color=%positive%]66%[/color].\n"
        es = ""
    }
    // context: ::Const.Strings.PerkDescription.LegendBarterGreed
    {
        en = "\nThis character is keen to guard the horde of gold the company has accumulated — and intends to protect it with their life.\n\n[color=#4f1800][u]Passive:[/u][/color]\n• For every 10,000 crowns you have in your stash:\n- Gain [color=%positive%]+1.5[/color] to Melee Skill and Ranged Skill.\n- Gain [color=%positive%]+1.5[/color] as Melee Defense and Ranged Defense.\n- Gain [color=%positive%]+2[/color] to Resolve.\n\n• The Bonus gained from Crowns above 80000 is reduced by [color=%negative%]20%[/color].\n\n• Additionally, your global Barter is divided by [color=%negative%](1 + Brothers with this perk)[/color] at all times.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkDescription.LegendBarterGreed
    {
        en = "\nLust for gold and self interest can be a double edged sword, an immediate benefit in one place, may come at the expense of others. \n\n[color=%passive%][u]Passive:[/u][/color]\n• Gain [color=%positive%]0.06%[/color] of your gear value as Melee and Ranged Skill.\n\n• Gain [color=%positive%]0.08%[/color] of your gear value as Resolve.\n\n• Gain [color=%positive%]0.04%[/color] of your gear value as Melee and Ranged Defense.\n\n• This bonus will cap at [color=%positive%]+20[/color].\n\n• Your global Barter is divided by [color=%negative%](1 + Brothers with this perk)[/color] at all times.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkDescription.LegendBalance
    {
        en = "\nGain increased defense by balancing your Armor's weight and mobility.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Gain [color=%positive%]+10[/color] Ranged Defense when wearing head and body Armor with a total weight of 15 or less.\n\n• Convert [color=%negative%]1[/color] Ranged Defense to Melee Defense for every 2 points that you exceed this value, but reduce the conversion by [color=%negative%]1[/color] for every 10 points that your Current Initiative is below twice your total Armor weight.\n\n• Gain a third of the converted Melee Defense bonus back as Ranged Defense.\n\n• The penalty to Initiative from your accumulated Fatigue is also reduced by [color=%positive%]30%[/color].\n"
        es = ""
    }
    // context: ::Const.Strings.PerkDescription.LegendLithe
    {
        en = "\nSpecialize in Medium Armour! Not as nimble as some but more lithe than others!\n\n[color=%passive%][u]Passive:[/u][/color]\n• Damage to Hitpoints and Armor are reduced by [color=%positive%]25%[/color] when the total penalty to Maximum Fatigue from head and body Armor is between [color=%negative%]25[/color] and [color=%negative%]35[/color].\n\n• Outside this range, the bonus drops exponentially.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkDescription.Nimble
    {
        en = "\nSpecialize in Light Armour! By nimbly dodging or deflecting blows, convert any hits to glancing hits.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Damage to Hitpoints is reduced by up to [color=%negative%]60%[/color] and damage to Armor is reduced by [color=%negative%]half[/color] of that amount.\n\n• This bonus drops exponentially when wearing head and body Armor with a total penalty to Maximum Fatigue above 15.\n\n• Provides [color=%positive%]+10%[/color] extra injury threshold.\n\n• [color=%perk%]Brawny[/color] does not affect this perk.\n\n• Does not affect damage from mental attacks or status effects.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkDescription.SpecThrowing
    {
        en = "\nMaster throwing weapons to wound or kill the enemy before they even get close.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Skills build up [color=%negative%]25%[/color] less Fatigue.\n\n• Gain [color=%positive%]20%[/color] of your Ranged Skill as additional Armor penetration and [color=%positive%]25%[/color] of your Melee Skill as additional Armor effectiveness when attacking at a distance of three tiles or less.\n\n• Throwing Spear now ignores the damage reduction from [color=%perk%]Shield Expert[/color].\n"
        es = ""
    }
    // context: ::Const.Strings.PerkDescription.SpecFlail
    {
        // ::Const.Strings.PerkDescription.SpecFlail = "\nMaster the flail and circumvent your opponent's defenses.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Skills build up [color=%negative%]25%[/color] less Fatigue.\n\n• [color=%skill%]Lash[/color] and [color=%skill%]Hail[/color] ignore the defense bonus of shields.\n\n• [color=%skill%]Pound[/color] ignores an additional [color=%positive%]10%[/color] of Armor on hits to the head.\n\n• [color=%skill%]Thresh[/color] gains [color=%positive%]+5%[/color] chance to hit.\n";
        mode = "pattern"
        en = "\nMaster the flail and circumvent your opponent's defenses.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Skills build up [color=%negative%]25%[/color] less Fatigue.\n\n• [color=%skill%]Lash[/color] and [color=%skill%]Hail[/color] ignore the defense bonus of shields.\n\n• [color=%skill%]Pound[/color] ignores an additional [color=%positive%]10%[/color] of Armor on hits to the head.\n\n• [color=%skill%]Thresh[/color] gains [color=%positive%]+5%[/color] chance to hit.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkDescription.Bullseye
    {
        // ::Const.Strings.PerkDescription.Bullseye = "\nNailed it!\n\n[color=%passive%][u]Passive:[/u][/color]\n• The penalty to hitchance when shooting at a target you have no clear line of fire to is reduced from [color=%negative%]75%[/color] to [color=%negative%]33%[/color] for ranged weapons.\n\n• Unlocks the [color=%skill%]Mark Target[/color] skill.\n\n• Costs [color=%negative%]2[/color] AP and [color=%negative%]15[/color] Fatigue.\n";
        mode = "pattern"
        en = "\nNailed it!\n\n[color=%passive%][u]Passive:[/u][/color]\n• The penalty to hitchance when shooting at a target you have no clear line of fire to is reduced from [color=%negative%]75%[/color] to [color=%negative%]33%[/color] for ranged weapons.\n\n• Unlocks the [color=%skill%]Mark Target[/color] skill.\n\n• Costs [color=%negative%]2[/color] AP and [color=%negative%]15[/color] Fatigue.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkDescription.LegendLookout
    {
        en = "\nLearn to find your enemies before they find you.\n\n[color=%passive%][u]Passive:[/u][/color]\n• This Character's Vision is increased by [color=%positive%]+1[/color] and the ranged penalty at night is reduced by [color=%negative%]50%[/color].\n\n• Will pause the game when an enemy party is discovered nearby while travelling, allowing the party to avoid ambushes.\n\n• While on duty in the scout tent they grant [color=%positive%]+10%[/color] scouting.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkDescription.LegendNetRepair
    {
        en = "\nMany years spent repairing and packing nets allows you to create nets and wield them more effectively.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Unlocks the 'Net' recipe in the crafting tent, which you can use to fix broken ones.\n\n• Grants [color=%positive%]+10[/color] Melee Defense while holding a net and reduces the AP cost of throwing nets to [color=%negative%]3[/color].\n\n• Ignore the weight of nets, both when equipped and in your bag.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkDescription.LegendNetCasting
    {
        // ::Const.Strings.PerkDescription.LegendNetCasting = "\nAlways keep a net handy!\n\n[color=%passive%][u]Active:[/u][/color]\n• Unlocks the [color=%skill%]Throw Portable Net[/color] skill which allows you to throw a makeshift net once per battle.\n\n• Increases the range of all nets by [color=%positive%]2[/color] tiles.\n\n• Allows you to swap nets to and from your bag for no AP.\n\n• Costs [color=%negative%]4[/color] AP and [color=%negative%]25[/color] Fatigue.\n";
        mode = "pattern"
        en = "\nAlways keep a net handy!\n\n[color=%passive%][u]Active:[/u][/color]\n• Unlocks the [color=%skill%]Throw Portable Net[/color] skill which allows you to throw a makeshift net once per battle.\n\n• Increases the range of all nets by [color=%positive%]2[/color] tiles.\n\n• Allows you to swap nets to and from your bag for no AP.\n\n• Costs [color=%negative%]4[/color] AP and [color=%negative%]25[/color] Fatigue.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkDescription.LegendMasteryNets
    {
        en = "\nYou've learned advanced net throwing techniques.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Reduce the Fatigue cost of throwing a net by [color=%negative%]25%[/color].\n\n• Makes throwing other tools such as pots more effective.\n\n• Nets you throw have a chance to be reusable in battle and can be picked up from the ground.\n\n• If the target breaks free:\n- Regular Nets have a [color=%positive%]25%[/color] chance to be reusable.\n- Reinforced Nets have a [color=%positive%]50%[/color] chance to be reusable.\n\n• If the target is killed before breaking free:\n- All nets have a [color=%positive%]100%[/color] chance to be reusable.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkDescription.LegendEscapeArtist
    {
        // ::Const.Strings.PerkDescription.LegendEscapeArtist = "\nOthers see it as magic, but your deft hands know better.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Grants a chance to dodge nets with Ranged Defense.\n\n• At the start of your turn, perform a free [color=%skill%]Break Free[/color] action.\n\n• Grants a baseline [color=%positive%]95%[/color] chance to break yourself free from [color=%status%]Rooting[/color] effects, such as Nets and Webs.\n\n• Reduces the Action Point cost of breaking yourself and your allies free by [color=%negative%]1[/color] and the Fatigue cost by [color=%negative%]70%[/color].\n";
        mode = "pattern"
        en = "\nOthers see it as magic, but your deft hands know better.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Grants a chance to dodge nets with Ranged Defense.\n\n• At the start of your turn, perform a free [color=%skill%]Break Free[/color] action.\n\n• Grants a baseline [color=%positive%]95%[/color] chance to break yourself free from [color=%status%]Rooting[/color] effects, such as Nets and Webs.\n\n• Reduces the Action Point cost of breaking yourself and your allies free by [color=%negative%]1[/color] and the Fatigue cost by [color=%negative%]70%[/color].\n"
        es = ""
    }
    // context: ::Const.Strings.PerkDescription.LegendPackleader
    {
        en = "\nDogs can instinctively identify a pack leader, and your knowledge of their habits allows you to become that leader.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Unlocks the ability to store additional dog items in your bags and use them in battle.\n\n• Grants each dog you unleash the [color=%perk%]Assured Conquest[/color] perk.\n\n• Increases the total Armor of unleashed dogs by [color=%positive%]100%[/color].\n"
        es = ""
    }
    // context: ::Const.Strings.PerkDescription.LegendDogBreeder
    {
        en = "\nIntimate knowledge of dog care and conditions required for breeding allows you to successfully breed dogs.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Unlocks a recipe in the crafting tent for breeding dogs.\n\n• Grants each dog you unleash the [color=%perk%]Fast Adaption[/color] and [color=%perk%]Backswing[/color] perks.\n\n• Increases the Melee Skill of unleashed dogs by [color=%positive%]5[/color].\n"
        es = ""
    }
    // context: ::Const.Strings.PerkDescription.LegendDogHandling
    {
        // ::Const.Strings.PerkDescription.LegendDogHandling = "\nYou have mastered the art of training dogs. In the heat of battle your hounds will respond and react to your commands.\n\n[color=%active%][u]Active:[/u][/color]\n• Unlocks the [color=%skill%]Dog Handling[/color] skill which allows you to order dogs to attack, or defend allies.\n\n• Grants each dog you unleash the [color=%perk%]Overwhelm[/color] perk.\n\n• Increases the Melee Defense of unleashed dogs by [color=%positive%]5[/color].\n";
        mode = "pattern"
        en = "\nYou have mastered the art of training dogs. In the heat of battle your hounds will respond and react to your commands.\n\n[color=%active%][u]Active:[/u][/color]\n• Unlocks the [color=%skill%]Dog Handling[/color] skill which allows you to order dogs to attack, or defend allies.\n\n• Grants each dog you unleash the [color=%perk%]Overwhelm[/color] perk.\n\n• Increases the Melee Defense of unleashed dogs by [color=%positive%]5[/color].\n"
        es = ""
    }
    // context: ::Const.Strings.PerkDescription.LegendDogWhisperer
    {
        en = "\nYou have a way with dogs, the bond you form with them imbues each dog with more confidence and strength, knowing that you are there gives them strength.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Grants each dog you unleash the [color=%perk%]Colossus[/color], [color=%perk%]Fortified Mind[/color], [color=%perk%]Underdog[/color], and [color=%perk%]Clarity[/color] perks.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkDescription.LegendDogMaster
    {
        en = "\nYour way with animals extends so far you can turn away dogs that would otherwise do you harm.\n\n[color=%active%][u]Active:[/u][/color]\n• By spending [color=%negative%]1[/color] item of food you can make a dog flee from battle.\n\n• The food item is chosen at random and the perk does not work if you have less than 25 food.\n\n• Additionally, grant each dog you unleash the [color=%perk%]Dodge[/color] perk.\n\n• Costs [color=%negative%]4[/color] AP and [color=%negative%]15[/color] Fatigue.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkDescription.LegendFieldTreats
    {
        en = "\nMake liberal use of alcohol and food to motivate your mercenaries.\n\n[color=%passive%][u]Active:[/u][/color]\n• Spend [color=%negative%]20[/color] food to take an ally from wavering to steady moral and reduces their current Fatigue by [color=%negative%]-15%[/color]\n\n• Cannot be applied to someone who has already been treated this combat.\n\n• Costs [color=%negative%]4[/color] AP and [color=%negative%]15[/color] Fatigue.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkDescription.LegendFieldTriage
    {
        // ::Const.Strings.PerkDescription.LegendFieldTriage = "\nSpend medicine to heal an ally mid-battle.\n\n[color=%passive%][u]Active:[/u][/color]\n• Unlocks the [color=%skill%]Field Triage[/color] skill which allows you to spend medicine to heal up to [color=%positive%]20%[/color] of a unit's missing health during a battle.\n\n• Heals at a rate of [color=%negative%]3[/color] medicine for every [color=%positive%]4[/color] Hitpoints.\n\n• Costs [color=%negative%]6[/color] AP and [color=%negative%]16[/color] Fatigue.\n";
        mode = "pattern"
        en = "\nSpend medicine to heal an ally mid-battle.\n\n[color=%passive%][u]Active:[/u][/color]\n• Unlocks the [color=%skill%]Field Triage[/color] skill which allows you to spend medicine to heal up to [color=%positive%]20%[/color] of a unit's missing health during a battle.\n\n• Heals at a rate of [color=%negative%]3[/color] medicine for every [color=%positive%]4[/color] Hitpoints.\n\n• Costs [color=%negative%]6[/color] AP and [color=%negative%]16[/color] Fatigue.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkDescription.LegendFieldRepairs
    {
        // ::Const.Strings.PerkDescription.LegendFieldRepairs = "\nSpend tools to repair an allies Armor on the battlefield.\n\n[color=%passive%][u]Active:[/u][/color]\n• Unlocks the [color=%skill%]Field Repairs[/color] skill which allows you to spend tools to repair up to [color=%positive%]20%[/color] of a unit's missing Armor during a battle.\n\n• Repairs Armor at a rate of [color=%negative%]3[/color] tools for every [color=%positive%]10[/color] Armor\n\n• Costs [color=%negative%]6[/color] AP and [color=%negative%]16[/color] Fatigue.\n";
        mode = "pattern"
        en = "\nSpend tools to repair an allies Armor on the battlefield.\n\n[color=%passive%][u]Active:[/u][/color]\n• Unlocks the [color=%skill%]Field Repairs[/color] skill which allows you to spend tools to repair up to [color=%positive%]20%[/color] of a unit's missing Armor during a battle.\n\n• Repairs Armor at a rate of [color=%negative%]3[/color] tools for every [color=%positive%]10[/color] Armor\n\n• Costs [color=%negative%]6[/color] AP and [color=%negative%]16[/color] Fatigue.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkDescription.LegendSpecBandage
    {
        // ::Const.Strings.PerkDescription.LegendSpecBandage = "\nMaster the art of bandaging mid-combat, using any cloth available.\n\n[color=%passive%][u]Active:[/u][/color]\n• Unlocks the [color=%skill%]Bandage[/color] skill which allows you to bandage your allies.\n\n• Can bandage while in a zone of control, and adds [color=%positive%]+5[/color] Hitpoints on the target's following turn.\n\n• Costs [color=%negative%]4[/color] AP and [color=%negative%]10[/color] Fatigue.\n";
        mode = "pattern"
        en = "\nMaster the art of bandaging mid-combat, using any cloth available.\n\n[color=%passive%][u]Active:[/u][/color]\n• Unlocks the [color=%skill%]Bandage[/color] skill which allows you to bandage your allies.\n\n• Can bandage while in a zone of control, and adds [color=%positive%]+5[/color] Hitpoints on the target's following turn.\n\n• Costs [color=%negative%]4[/color] AP and [color=%negative%]10[/color] Fatigue.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkDescription.LegendThrowSand
    {
        // ::Const.Strings.PerkDescription.LegendThrowSand = "\nIt's hard to fight with sand in your eyes.\n\n[color=%passive%][u]Active:[/u][/color]\n• Unlocks the [color=%skill%]Throw Dirt[/color] skill, which lets you throw dirt in the eyes of an enemy to [color=%status%]Distract[/color] them.\n\n• [color=%status%]Distracted[/color] enemies have [color=%negative%]-35%[/color] Initiative and deal [color=%negative%]-35%[/color] Damage.\n\n• Costs [color=%negative%]3[/color] AP and [color=%negative%]5[/color] Fatigue.\n";
        mode = "pattern"
        en = "\nIt's hard to fight with sand in your eyes.\n\n[color=%passive%][u]Active:[/u][/color]\n• Unlocks the [color=%skill%]Throw Dirt[/color] skill, which lets you throw dirt in the eyes of an enemy to [color=%status%]Distract[/color] them.\n\n• [color=%status%]Distracted[/color] enemies have [color=%negative%]-35%[/color] Initiative and deal [color=%negative%]-35%[/color] Damage.\n\n• Costs [color=%negative%]3[/color] AP and [color=%negative%]5[/color] Fatigue.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkDescription.LegendDebilitate
    {
        // ::Const.Strings.PerkDescription.LegendDebilitate = "\nAnkles, hands, elbows and knees, you've learned how to fight dirty to secure victory.\n\n[color=%active%][u]Active:[/u][/color]\n• Unlocks the [color=%skill%]Debilitate[/color] skill which primes your next attack to [color=%status%]Cripple[/color] a target for three turns, reducing their ability to inflict damage by [color=%negative%]-25%[/color] and increasing the damage they take by [color=%positive%]+15%[/color].\n\n• Costs [color=%negative%]2[/color] AP and [color=%negative%]15[/color] Fatigue.\n";
        mode = "pattern"
        en = "\nAnkles, hands, elbows and knees, you've learned how to fight dirty to secure victory.\n\n[color=%active%][u]Active:[/u][/color]\n• Unlocks the [color=%skill%]Debilitate[/color] skill which primes your next attack to [color=%status%]Cripple[/color] a target for three turns, reducing their ability to inflict damage by [color=%negative%]-25%[/color] and increasing the damage they take by [color=%positive%]+15%[/color].\n\n• Costs [color=%negative%]2[/color] AP and [color=%negative%]15[/color] Fatigue.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkDescription.Duelist
    {
        en = "\nBecome one with your weapon and go for the weak spots!\n\n[color=%passive%][u]Passive:[/u][/color]\n• When wielding a one handed weapon and your off hand is empty or you're holding an offhand throwable item, an extra [color=%positive%]+25%[/color] of damage ignores armor.\n\n• Bucklers and parrying daggers gain half of this bonus.\n\n• An extra [color=%positive%]+20%[/color] of damage ignores armor when using Two Handed or Throwing Weapons and having the [color=%perk%]Grandslam[/color] perk, but will reduce Armor Penetration by [color=%negative%]10%[/color] for One Handed weapons.\n\n• Having [color=%perk%]Grandslam[/color] also increases Armor penetration and damage by [color=%positive%]50%[/color] when Unarmed.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkDescription.LegendConservation
    {
        en = "\nConduct profane rituals meant to stave off the passage of time, further preserving the means of your craft.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Reduces the daily medicine cost of maintaining Human Corpses, Bones, and other Carrion by [color=%negative%]50%[/color].\n"
        es = "\nCelebra rituales profanos destinados a frenar el paso del tiempo y preserva aún más los recursos de tu oficio.\n\n[color=%passive%][u]Pasivo:[/u][/color]\n• Reduce en un [color=%positive%]50%[/color] el coste diario de medicina para conservar cadáveres humanos, huesos y demás carroña.\n"
    }
    // context: ::Const.Strings.PerkDescription.LegendChainLightning
    {
        en = "\nUnleash an arcing barrage of lightning!\n\n[color=%active%][u]Active:[/u][/color]\n• Unlocks 'Chain Lightning' skill which inflicts damage to up to 3 enemies, dealing [color=%damage%]15-30[/color] damage which ignores armor.\n\n• Requires a mystic staff.\n\n• Costs [color=%negative%]7[/color] AP and [color=%negative%]50[/color] Fatigue.\n• If you have the 'Staff Mastery' perk, reduce the AP cost by 2 and the base fatigue cost by [color=%negative%]25%[/color].\n"
        es = ""
    }
    // context: ::Const.Strings.PerkDescription.LegendHoldTheLine
    {
        en = "\n'DON'T LET THEM BREAK THROUGH!'\n\n[color=%active%][u]Active:[/u][/color]\n• Unlocks the [color=#400080]Hold the Line[/color] skill which allows you to direct your troops to stand their ground, granting [color=%positive%]+10[/color] Defense and Resolve to all allies within four tiles for one turn.\n\n• Costs [color=%negative%]5[/color] AP and [color=%negative%]20[/color] Fatigue.\n"
        es = ""
    }
    // context: ::Const.Strings.PerkDescription[s].::MSU.String.replace()
    {
        en = "no longer has a penalty"
        es = ""
    }
    // context: ::Const.Strings.PerkDescription[s].::MSU.String.replace()
    {
        en = "has a reduced penalty"
        es = ""
    }
    // context: ::Const.Strings.PerkDescription[s].::MSU.String.replace()
    {
        en = "no longer have a penalty"
        es = ""
    }
    // context: ::Const.Strings.PerkDescription[s].::MSU.String.replace()
    {
        en = "have a reduced penalty"
        es = ""
    }
    // FILE: mod_sellswords\hooks\config\z_perks_tree_class.nut
    // context: ::Const.Perks.VeteranClassTree.Descriptions
    {
        en = "warfare"
        es = ""
    }
    // en = "Veteran"
    // en base_es
    // FILE: mod_sellswords\hooks\config\z_perks_tree_magic.nut
    // context: ::Const.Perks.DryadShamanTree.Descriptions
    {
        en = "healing the soul"
        es = ""
    }
    // context: ::Const.Perks.DryadShamanTree.Name
    {
        en = "Dryad Shaman"
        es = "Chamán dríada"
    }
    // context: ::Const.Perks.DryadTamerTree.Descriptions
    {
        en = "taming wildlife"
        es = ""
    }
    // context: ::Const.Perks.DryadTamerTree.Name
    {
        en = "Dryad Tamer"
        es = "Domador dríada"
    }
    // FILE: mod_sellswords\hooks\contracts\contracts\barbarian_king_contract.nut
    // en = "A mighty warhost of barbarian tribes, united by a self-proclaimed barbarian king."
    // en base_es
    // en = "Overview"
    // en base_es
    // FILE: mod_sellswords\hooks\contracts\contracts\break_greenskin_siege_contract.nut
    // en = "<home:str> Company"
    // en base_es
    // en = "Professional soldiers in service to local lords."
    // en base_es
    // context: break_greenskin_siege_contract.q.spawnSiege.party.World.FactionManager.getFactionOfType(this.Const.FactionType.Goblins).spawnEntity()
    {
        en = "Siege Engines"
        es = ""
    }
    // en = "A horde of greenskins and their siege engines."
    // en base_es
    // en = "Greenskin Horde"
    // en base_es
    // en = "A horde of greenskins marching to war."
    // en base_es
    // FILE: mod_sellswords\hooks\contracts\contracts\confront_warlord_contract.nut
    // en = "A horde of greenskins led by a fearsome orc warlord."
    // en base_es
    // FILE: mod_sellswords\hooks\contracts\contracts\conquer_holy_site_contract.nut
    // en = "Mercenaries1"
    // en = "Attacking"
    // en = "<home:str> Company"
    // en base_es
    // en = "Regiment of <citystate:str>"
    // en base_es
    // en = "Conscripted soldiers loyal to their city state."
    // en base_es
    // FILE: mod_sellswords\hooks\contracts\contracts\decisive_battle_contract.nut
    // context: decisive_battle_contract.q.createStates.state.update.eparty.e.spawnEntity()
    {
        en = "Noble Army"
        es = ""
    }
    // en = "Scouts"
    // en base_es
    // en = "Ambush"
    // en = "Supply Caravan"
    // en base_es
    // en = "A caravan with armed escorts transporting provisions, supplies and equipment between settlements."
    // en base_es
    // en = "Deserters"
    // en base_es
    // en = "Return"
    // FILE: mod_sellswords\hooks\contracts\contracts\defend_holy_site_contract.nut
    // en = "Took sides in the war"
    // en base_es
    // en = "Regiment of <citystate:str>"
    // en base_es
    // en = "You gain <item:str>"
    // en base_es
    // en = "You gain <amount:val_tag> Tools and Supplies."
    // en base_es
    // FILE: mod_sellswords\hooks\contracts\contracts\deliver_item_contract.nut
    // en = "Success2"
    // context: deliver_item_contract.q.createStates.state.update.Contract.setScreen()
    // en = "Success1"
    // identificador de pantalla
    // en = "Thieves1"
    // context: deliver_item_contract.q.createScreens.::Mod_Sellswords.HookHelper.getOptionInEventScreen()
    {
        // ::Mod_Sellswords.HookHelper.getOptionInEventScreen("If you want it, come and take it!", screen).getResult = function()
        mode = "pattern"
        en = "<::Mod_Sellswords.HookHelper.getOptionInEventScreen(If you want it, come and take it!, screen).getResult>"
        es = ""
    }
    // en = "Mercs"
    // context: deliver_item_contract.q.createScreens.::Mod_Sellswords.HookHelper.getOptionInEventScreen()
    {
        // ::Mod_Sellswords.HookHelper.getOptionInEventScreen("Crowns well deserved.", screen).getResult = function()
        mode = "pattern"
        en = "<::Mod_Sellswords.HookHelper.getOptionInEventScreen(Crowns well deserved., screen).getResult>"
        es = ""
    }
    // en = "Delivered some cargo"
    // en base_es
    // context: deliver_item_contract.q.createScreens.screen.start.List.push().text
    {
        // text = "You gain [color=" + this.Const.UI.Color.PositiveEventValue + "]" + this.Contract.m.Payment.getOnCompletion() + "[/color] Crowns and [color=" + this.Const.UI.Color.PositiveEventValue + "]" + xpGained + "[/color] Experience"
        mode = "pattern"
        en = "You gain [color=<this.Const.UI.Color.PositiveEventValue>]<this.Contract.m.Payment.getOnCompletion()>[/color] Crowns and [color=<this.Const.UI.Color.PositiveEventValue>]<xpGained>[/color] Experience"
        es = ""
    }
    // FILE: mod_sellswords\hooks\contracts\contracts\escort_envoy_contract.nut
    // context: escort_envoy_contract.q.createScreens.::Mod_Sellswords.HookHelper.getOptionInEventScreen()
    {
        // ::Mod_Sellswords.HookHelper.getOptionInEventScreen("To arms!", screen).getResult = function()
        mode = "pattern"
        en = "<::Mod_Sellswords.HookHelper.getOptionInEventScreen(To arms!, screen).getResult>"
        es = ""
    }
    // FILE: mod_sellswords\hooks\contracts\contracts\find_artifact_contract.nut
    // context: find_artifact_contract.q.createScreens.::Mod_Sellswords.HookHelper.getOptionInEventScreen()
    {
        // ::Mod_Sellswords.HookHelper.getOptionInEventScreen("Useful knowledge to have.", screen).getResult = function()
        mode = "pattern"
        en = "<::Mod_Sellswords.HookHelper.getOptionInEventScreen(Useful knowledge to have., screen).getResult>"
        es = ""
    }
    // context: find_artifact_contract.q.createScreens.::Mod_Sellswords.HookHelper.getOptionInEventScreen()
    {
        // ::Mod_Sellswords.HookHelper.getOptionInEventScreen("Damnit!", screen).getResult = function()
        mode = "pattern"
        en = "<::Mod_Sellswords.HookHelper.getOptionInEventScreen(Damnit!, screen).getResult>"
        es = ""
    }
    // context: find_artifact_contract.q.createScreens.::Mod_Sellswords.HookHelper.getOptionInEventScreen()
    {
        // ::Mod_Sellswords.HookHelper.getOptionInEventScreen("An unexpected twist!", screen).getResult = function()
        mode = "pattern"
        en = "<::Mod_Sellswords.HookHelper.getOptionInEventScreen(An unexpected twist!, screen).getResult>"
        es = ""
    }
    // FILE: mod_sellswords\hooks\contracts\contracts\free_greenskin_prisoners_contract.nut
    // context: free_greenskin_prisoners_contract.q.createScreens.::Mod_Sellswords.HookHelper.getOptionInEventScreen()
    {
        // ::Mod_Sellswords.HookHelper.getOptionInEventScreen("Let\'s get moving!", screen).getResult = function()
        mode = "pattern"
        en = "<::Mod_Sellswords.HookHelper.getOptionInEventScreen(Let's get moving!, screen).getResult>"
        es = ""
    }
    // en = "Pursuit"
    // FILE: mod_sellswords\hooks\contracts\contracts\hold_chokepoint_contract.nut
    // en = "Failure"
    // en = "Waiting1"
    // context: hold_chokepoint_contract.q.createStates.state.update.Contract.setScreen()
    // en = "Waiting2"
    // identificador de pantalla
    // en = "Victory"
    // en base_es
    // en = "Ultimatum1"
    // en = "<home:str> Company"
    // en base_es
    // FILE: mod_sellswords\hooks\contracts\contracts\last_stand_contract.nut
    // en = "Undead Horde"
    // en base_es
    // en = "A legion of walking dead, back to claim from the living what was once theirs."
    // en base_es
    // FILE: mod_sellswords\hooks\contracts\contracts\legend_barbarian_prisoner_contract.nut
    // context: legend_barbarian_prisoner_contract.q.createStates.state.end.party.World.FactionManager.getFactionOfType(this.Const.FactionType.Barbarians).spawnEntity()
    {
        en = "Barbarian Retaliation"
        es = "Represalia bárbara"
    }
    // context: legend_barbarian_prisoner_contract.q.createStates.state.end.party.setDescription()
    {
        en = "These savages would like to have their buddy back."
        es = "Estos salvajes quieren recuperar a su compinche."
    }
    // FILE: mod_sellswords\hooks\contracts\contracts\legend_deliver_money_contract.nut
    // context: legend_deliver_money_contract.q.createScreens.::Mod_Sellswords.HookHelper.getOptionInEventScreen("Crowns well deserved.",screen).getResult.recipientFaction.addPlayerRelation()
    {
        en = "Delivered the crowns"
        es = "Entregó las coronas"
    }
    // FILE: mod_sellswords\hooks\contracts\contracts\privateering_contract.nut
    // en = "Travel to the lands of %feudfamily%"
    // en base_es
    // en = "Raid and burn down places"
    // en base_es
    // en = "Destroy any caravans or patrols"
    // en base_es
    // en = "Return after 5 days"
    // en base_es
    // en = "Intro"
    // en = "Task"
    // context: privateering_contract.q.createStates.state.end.party.f.spawnEntity()
    {
        // party = f.spawnEntity(origin.getTile(), origin.getName() + " Noble man-at-arms", true, this.Const.World.Spawn.Noblewithbaron, 150 * this.Contract.getDifficultyMult() * this.Contract.getScaledDifficultyMult());
        mode = "pattern"
        en = "<origin.getName()> Noble man-at-arms"
        es = ""
    }
    // en = "<home:str> Company"
    // en base_es
    // en = "Destroy <obj:str> near <settlement:str>"
    // en base_es
    // en = "Destroy any caravans or patrols of %feudfamily%"
    // en base_es
    // context: privateering_contract.q.createStates.state.start.Contract.m.BulletpointsObjectives.push()
    {
        en = "Return in %days%"
        es = ""
    }
    // en = "\x7bHeading out for five whole days will cost you. | That's something the %companyname% can take care of. | Payment?\x7d"
    // en base_es
    // en = "noblehouse"
    // en = "rivalhouse"
    // en = "feudfamily"
    // en = "maxdays"
    // en = "five days"
    // en base_es
    // en = "days"
    // en = "1 day"
    // en base_es
    // en = "nameditem"
    // FILE: mod_sellswords\hooks\contracts\contracts\return_item_contract.nut
    // en = "Rare Coin Collection"
    // en base_es
    // en = "Ceremonial Staff"
    // en base_es
    // en = "Idol of Fertility"
    // en base_es
    // en = "Golden Talisman"
    // en base_es
    // en = "Tome of Arcane Knowledge"
    // en base_es
    // en = "Lockbox"
    // en base_es
    // en = "Demonic Statuette"
    // en base_es
    // en = "Crystal Skull"
    // en base_es
    // en = "Thieves"
    // en base_es
    // en = "A group of thieves and bandits."
    // en base_es
    // FILE: mod_sellswords\hooks\contracts\contracts\root_out_undead_contract.nut
    // context: root_out_undead_contract.q.createScreens.::Mod_Sellswords.HookHelper.getOptionInEventScreen()
    {
        // ::Mod_Sellswords.HookHelper.getOptionInEventScreen("After them!", screen).getResult = function()
        mode = "pattern"
        en = "<::Mod_Sellswords.HookHelper.getOptionInEventScreen(After them!, screen).getResult>"
        es = ""
    }
    // FILE: mod_sellswords\hooks\contracts\contracts\siege_fortification_contract.nut
    // context: siege_fortification_contract.q.createScreens.::Mod_Sellswords.HookHelper.getOptionInEventScreen()
    {
        // ::Mod_Sellswords.HookHelper.getOptionInEventScreen("Charge!", screen).getResult = function()
        mode = "pattern"
        en = "<::Mod_Sellswords.HookHelper.getOptionInEventScreen(Charge!, screen).getResult>"
        es = ""
    }
    // context: siege_fortification_contract.q.createScreens.::Mod_Sellswords.HookHelper.getOptionInEventScreen()
    {
        // ::Mod_Sellswords.HookHelper.getOptionInEventScreen("Get them!", screen).getResult = function()
        mode = "pattern"
        en = "<::Mod_Sellswords.HookHelper.getOptionInEventScreen(Get them!, screen).getResult>"
        es = ""
    }
    // context: siege_fortification_contract.q.createScreens.::Mod_Sellswords.HookHelper.getOptionInEventScreen()
    {
        // ::Mod_Sellswords.HookHelper.getOptionInEventScreen("Damn it!", screen).getResult = function()
        mode = "pattern"
        en = "<::Mod_Sellswords.HookHelper.getOptionInEventScreen(Damn it!, screen).getResult>"
        es = ""
    }
    // context: siege_fortification_contract.q.createScreens.::Mod_Sellswords.HookHelper.getOptionInEventScreen()
    {
        // ::Mod_Sellswords.HookHelper.getOptionInEventScreen("Let\'s end this!", screen).getResult = function()
        mode = "pattern"
        en = "<::Mod_Sellswords.HookHelper.getOptionInEventScreen(Let's end this!, screen).getResult>"
        es = ""
    }
    // en = "<owner:str> Army"
    // en base_es
    // en = "<home:str> Company"
    // en base_es
    // FILE: mod_sellswords\hooks\entity\tactical\enemies\bandit_raider.nut
    // context: bandit_raider.q.assignRandomEquipment.helmet
    {
        en = "headscarf"
        es = ""
    }
    // FILE: mod_sellswords\hooks\entity\tactical\humans\legend_noble_slinger.nut
    // context: legend_noble_slinger.q.assignRandomEquipment.m.Items.equip().Const.World.Common.pickArmor()
    {
        en = "gambeson"
        es = ""
    }
    // FILE: mod_sellswords\hooks\entity\tactical\humans\legend_peasant_farmhand.nut
    // context: legend_peasant_farmhand.q.assignRandomEquipment.m.Items.equip().Const.World.Common.pickArmor()
    {
        en = "sackcloth"
        es = ""
    }
    // FILE: mod_sellswords\hooks\entity\tactical\humans\legend_peasant_monk.nut
    // context: legend_peasant_monk.q.assignRandomEquipment.helmet
    {
        en = "hood"
        es = ""
    }
    // FILE: mod_sellswords\hooks\entity\tactical\legend_skeleton.nut
    // context: legend_skeleton.q.create.m.Name
    {
        en = "Raised Skeleton"
        es = "Esqueleto alzado"
    }
    // FILE: mod_sellswords\hooks\entity\tactical\legend_zombie.nut
    // context: legend_zombie.q.create.m.Name
    {
        en = "Raised Wiederganger"
        es = "Wiederganger alzado"
    }
    // FILE: mod_sellswords\hooks\entity\tactical\tactical_entity_manager.nut
    // en = "<actor:str_tag> has risen from the dead"
    // en base_es
    // FILE: mod_sellswords\hooks\entity\world\entity_manager.nut
    // en = "A free mercenary company travelling the lands and lending their swords to the highest bidder."
    // en base_es
    // context: entity_manager.q.manageAIFreeCompanies.description
    {
        en = "A free company, out for their own share of crowns."
        es = "Una compañía libre que busca su propia parte de las coronas."
    }
    // FILE: mod_sellswords\hooks\entity\world\location.nut
    // context: location.q.createDefenders.key
    {
        // local key = "Enemy" + t.Type.ID;
        mode = "pattern"
        en = "Enemy<t.Type.ID>"
        es = ""
    }
    // FILE: mod_sellswords\hooks\entity\world\locations\legendary\black_monolith_location.nut
    // en = "Black Monolith"
    // en base_es
    // FILE: mod_sellswords\hooks\events\events\dlc2\witchhut_destroyed_event.nut
    // en = "You gain <item:str>"
    // en base_es
    // FILE: mod_sellswords\hooks\events\events\dlc4\location\tundra_elk_destroyed_event.nut
    // en = "You lose <item:str>"
    // en base_es
    // context: tundra_elk_destroyed_event.q.create.screen.start.List.push().text
    {
        en = "You gain [color=#456ca0]Helmet of the Ijirok[/color]"
        es = ""
    }
    // context: tundra_elk_destroyed_event.q.create.screen.start.List.push().text
    {
        en = "You gain [color=#456ca0]Armor of the Ijirok[/color]"
        es = ""
    }
    // context: tundra_elk_destroyed_event.q.create.screen.start.List.push().text
    {
        en = "You gain [color=#456ca0]Winter's Touch[/color]"
        es = ""
    }
    // FILE: mod_sellswords\hooks\events\events\dlc8\lindwurm_slayer_event.nut
    // en = "\x7b%name% is a supposedly famous monster hunter with a particular talent for slaying lindwurms. He says he is the son of Dirk the Dragonslayer, the monster hunter who ostensibly slew the last living dragon.\x7d"
    // en base_es
    // FILE: mod_sellswords\hooks\events\events\dlc8\oathbreaker_event.nut
    // en = "You lose <v:val_tag> Crowns"
    // en base_es
    // en = "Like many men, %name% was found in squalor. Ale on his lips, grime in his ears, piss and shit at least somewhere on his person. But he was an Oathtaker at heart, and by the providence of Young Anselm it was certainly no ordinary circumstance which brought him back into the faith. Of course, he'll still yet pair beer with belief, but now and again one must allow a man his vices, particularly if said man shares an interest in slaying Oathbringers."
    // en base_es
    // FILE: mod_sellswords\hooks\events\events\dlc8\oathtakers_all_oaths_complete_event.nut
    // en = "Completed all of Young Anselm's oaths"
    // en base_es
    // context: oathtakers_all_oaths_complete_event.q.create.screen.start.List.push().text
    {
        // text = bro.getName() + " gains [color=" + this.Const.UI.Color.PositiveEventValue + "]+2[/color] for ALL attributes"
        mode = "pattern"
        en = "<bro.getName()> gains [color=<this.Const.UI.Color.PositiveEventValue>]+2[/color] for ALL attributes"
        es = ""
    }
    // FILE: mod_sellswords\hooks\events\events\legends\legend_mummy_enter_event.nut
    // en = "After the battle..."
    // en base_es
    // FILE: mod_sellswords\hooks\events\events\special\ambition_fulfilled_event.nut
    // en = "Gained confidence in your leadership"
    // en base_es
    // en = "The company gained renown"
    // en base_es
    // en = "You went above and beyond in fulfilling the Oath"
    // en base_es
    // en = "<oath:str> Fulfilled"
    // en base_es
    // en = "currenttown"
    // en = "nearesttown"
    // FILE: mod_sellswords\hooks\factions\actions\patrol_roads_action.nut
    // context: patrol_roads_action.q.onExecute.party.getFaction().spawnEntity()
    {
        // party = this.getFaction().spawnEntity(waypoints[0].getTile(), waypoints[0].getName() + " Noble man-at-arms", true, this.Const.World.Spawn.Noblewithbaron, this.Math.rand(180 + 0.4 * dc, 375) * this.getReputationToDifficultyLightMult());
        mode = "pattern"
        en = "<waypoints[0].getName()> Noble man-at-arms"
        es = ""
    }
    // context: patrol_roads_action.q.onExecute.party.setDescription()
    {
        en = "Soldiers typically well-versed in the use of arms and served as a fully armoured heavy cavalryman."
        es = ""
    }
    // en = "<home:str> Company"
    // en base_es
    // FILE: mod_sellswords\hooks\factions\actions\send_bandit_ambushers_action.nut
    // en = "Brigands"
    // en base_es
    // en = "A rough and tough band of brigands preying on the weak."
    // en base_es
    // FILE: mod_sellswords\hooks\factions\actions\send_barbarian_ambushers_action.nut
    // context: send_barbarian_ambushers_action.q.onExecute.party.getFaction().spawnEntity()
    {
        en = "Barbarians Hunters"
        es = ""
    }
    // en = "Barbarians"
    // en base_es
    // context: send_barbarian_ambushers_action.q.onExecute.party.getFaction().spawnEntity()
    {
        en = "Barbarians Berserkers"
        es = ""
    }
    // en = "A warband of barbarian tribals."
    // en base_es
    // FILE: mod_sellswords\hooks\factions\actions\send_barbarian_roamers_action.nut
    // en = "A band of barbarians out to hunt game."
    // en base_es
    // FILE: mod_sellswords\hooks\factions\actions\send_beast_roamers_action.nut
    // context: send_beast_roamers_action.q.create.beast.party.setDescription()
    {
        en = "A group of Dryads, a blend between tree and man, patrolling the woods to protect their ancient groves."
        es = ""
    }
    // FILE: mod_sellswords\hooks\factions\actions\send_caravan_action.nut
    // context: send_caravan_action.q.onExecute.party._faction.spawnEntity()
    {
        en = "Trading Convoy"
        es = ""
    }
    // en = "Trading Caravan"
    // en base_es
    // en = "A trading caravan from <home:str> that is transporting all manner of goods between settlements."
    // en base_es
    // FILE: mod_sellswords\hooks\factions\actions\send_citystate_army_action.nut
    // en = "Regiment of <citystate:str>"
    // en base_es
    // FILE: mod_sellswords\hooks\factions\actions\send_nomad_ambushers_action.nut
    // en = "Nomads"
    // en base_es
    // en = "A band of desert raiders preying on anyone trying to cross the seas of sand."
    // en base_es
    // FILE: mod_sellswords\hooks\factions\actions\send_nomad_roamers_action.nut
    // en = "A band of nomads scouting the area."
    // en base_es
    // FILE: mod_sellswords\hooks\factions\actions\send_undead_ambushers_action.nut
    // en = "Undead"
    // en base_es
    // FILE: mod_sellswords\hooks\factions\actions\send_undead_roamers_action.nut
    // en = "Something seems wrong."
    // en base_es
    // FILE: mod_sellswords\hooks\hooks_dogs.nut
    // context: 
    {
        en = "warwolf"
        es = ""
    }
    // context: 
    {
        en = "warhound"
        es = ""
    }
    // en = "wardog"
    // FILE: mod_sellswords\hooks\hooks_enemies.nut
    // context: 
    {
        en = "alp"
        es = ""
    }
    // context: 
    {
        en = "direwolf"
        es = ""
    }
    // context: 
    {
        en = "hexe"
        es = ""
    }
    // context: 
    {
        en = "hyena"
        es = ""
    }
    // context: 
    {
        en = "necromancer"
        es = ""
    }
    // context: 
    {
        en = "schrat"
        es = ""
    }
    // context: 
    {
        en = "serpent"
        es = ""
    }
    // context: 
    {
        en = "spider"
        es = ""
    }
    // context: 
    {
        en = "unhold"
        es = ""
    }
    // context: 
    {
        en = "zombie"
        es = ""
    }
    // context: 
    {
        en = "lindwurm"
        es = ""
    }
    // FILE: mod_sellswords\hooks\hooks_humans.nut
    // en = "cultist"
    // context: 
    {
        en = "engineer"
        es = ""
    }
    // en = "mercenary"
    // en = "militia"
    // context: 
    {
        en = "vizier"
        es = ""
    }
    // context: 
    {
        en = "conscript"
        es = ""
    }
    // FILE: mod_sellswords\hooks\items\accessory\legend_heartwood_sap_flask_item.nut
    // context: legend_heartwood_sap_flask_item.q.getTooltip.result.push().text
    {
        en = "This character will gather all his physical strength and willpower to become indomitable for three turns"
        es = ""
    }
    // FILE: mod_sellswords\hooks\items\accessory\legend_hexen_ichor_potion_item.nut
    // context: legend_hexen_ichor_potion_item.q.create.m.Description
    {
        en = "A disgusting Hexen brew, will grants user perfect focus, halving the action point costs of all skills for three turns."
        es = ""
    }
    // FILE: mod_sellswords\hooks\items\accessory\legend_skin_ghoul_blood_flask_item.nut
    // context: legend_skin_ghoul_blood_flask_item.q.getTooltip.result.push().text
    {
        en = "Restores up to [color=%positive%]75%[/color] of missing health and heal wounds"
        es = ""
    }
    // FILE: mod_sellswords\hooks\items\accessory\legend_stollwurm_blood_flask_item.nut
    // context: legend_stollwurm_blood_flask_item.q.getTooltip.result.push().text
    {
        en = "damaging adjacent attackers whenever they deal hitpoint damage or receive hitpoint damage."
        es = ""
    }
    // FILE: mod_sellswords\hooks\items\accessory\sergeant_badge_item.nut
    // context: sergeant_badge_item.q.getTooltip.ret.push().text
    {
        en = "[color=%positive%]+1[/color] Resolve per ally wearing a militia armband or sergeant's sash."
        es = ""
    }
    // context: sergeant_badge_item.q.getTooltip.ret.push().text
    {
        // text = "Current bonus: [color=%positive%]" + this.m.ResolveBonus + "[/color]"
        mode = "pattern"
        en = "Current bonus: [color=%positive%]<this.m.ResolveBonus>[/color]"
        es = ""
    }
    // FILE: mod_sellswords\hooks\items\ammo\legend_armor_piercing_arrows.nut
    // context: legend_armor_piercing_arrows.q.create.m.Description
    {
        en = "A quiver of arrows with thin piercing tips, designed for punching through thick armour.\nIs automatically refilled after each battle if you have enough ammunition.\nGrants [color=%positive%]+25%[/color] Armour Piercing but [color=%negative%]-5%[/color] Damage"
        es = ""
    }
    // FILE: mod_sellswords\hooks\items\ammo\legend_armor_piercing_bolts.nut
    // context: legend_armor_piercing_bolts.q.create.m.Description
    {
        en = "A quiver of bolts with thin piercing tips, designed for punching through thick armour.\nIs automatically refilled after each battle if you have enough ammunition.\nGrants [color=%positive%]+25%[/color] Armour Piercing but [color=%negative%]-5%[/color] Damage"
        es = ""
    }
    // FILE: mod_sellswords\hooks\items\ammo\legend_broad_head_arrows.nut
    // context: legend_broad_head_arrows.q.create.m.Description
    {
        en = "A quiver of arrows with broad tips, designed for tearing through flesh, but is easily stopped by armour.\nIs automatically refilled after each battle if you have enough ammunition.\nGrants [color=%positive%]+30%[/color] Damage to Hitpoints but [color=%negative%]-10%[/color] Armour Piercing and Armour Damage"
        es = ""
    }
    // FILE: mod_sellswords\hooks\items\ammo\legend_broad_head_bolts.nut
    // context: legend_broad_head_bolts.q.create.m.Description
    {
        en = "A quiver of bolts with broad tips, designed for tearing through flesh, but is easily stopped by armour.\nIs automatically refilled after each battle if you have enough ammunition.\nGrants [color=%positive%]+30%[/color] Damage to Hitpoints but [color=%negative%]-10%[/color] Armour Piercing and Armour Damage"
        es = ""
    }
    // FILE: mod_sellswords\hooks\items\ammo\legend_large_armor_piercing_arrows.nut
    // context: legend_large_armor_piercing_arrows.q.create.m.Description
    {
        en = "A large quiver of arrows thin piercing tips, designed for punching through thick armour.\nIs automatically refilled after each battle if you have enough ammunition.\nGrants [color=%positive%]+25%[/color] Armour Piercing but [color=%negative%]-5%[/color] Damage"
        es = ""
    }
    // FILE: mod_sellswords\hooks\items\ammo\legend_large_armor_piercing_bolts.nut
    // context: legend_large_armor_piercing_bolts.q.create.m.Description
    {
        en = "A large quiver of bolts with thin piercing tips, designed for punching through thick armour.\nIs automatically refilled after each battle if you have enough ammunition.\nGrants [color=%positive%]+25%[/color] Armour Piercing but [color=%negative%]-5%[/color] Damage"
        es = ""
    }
    // FILE: mod_sellswords\hooks\items\ammo\legend_large_broad_head_arrows.nut
    // context: legend_large_broad_head_arrows.q.create.m.Description
    {
        en = "A large quiver of arrows with broad tips, designed for tearing through flesh, but is easily stopped by armour.\nIs automatically refilled after each battle if you have enough ammunition.\nGrants [color=%positive%]+30%[/color] Damage to Hitpoints but [color=%negative%]-10%[/color] Armour Piercing and Armour Damage"
        es = ""
    }
    // FILE: mod_sellswords\hooks\items\ammo\legend_large_broad_head_bolts.nut
    // context: legend_large_broad_head_bolts.q.create.m.Description
    {
        en = "A large quiver of bolts with broad tips, designed for tearing through flesh, but is easily stopped by armour.\nIs automatically refilled after each battle if you have enough ammunition.\nGrants [color=%positive%]+30%[/color] Damage to Hitpoints but [color=%negative%]-10%[/color] Armour Piercing and Armour Damage"
        es = ""
    }
    // FILE: mod_sellswords\hooks\items\tools\player_banner.nut
    // context: player_banner.q.getTooltip.result.push().text
    {
        en = "Allies at a range of 4 tiles or less receive [color=%positive%]10-15%[/color] of the Resolve of the character holding this standard as a bonus, varies from their resolve up to a maximum of the standard bearer's Resolve."
        es = ""
    }
    // FILE: mod_sellswords\hooks\items\trade\legend_cooking_spices_trade_item.nut
    // context: legend_cooking_spices_trade_item.q.getTooltip.ret.push().text
    {
        en = "Can be used in recipes 4 times"
        es = ""
    }
    // context: legend_cooking_spices_trade_item.q.getTooltip.ret.push().text
    {
        // text = "Uses remaining: " + this.m.Uses + "/4"
        mode = "pattern"
        en = "Uses remaining: <this.m.Uses>/4"
        es = ""
    }
    // FILE: mod_sellswords\hooks\items\weapons\barbarians\skull_hammer.nut
    // context: skull_hammer.q.create.m.Name
    {
        en = "Two-Handed Rusty Hammer"
        es = "Martillo oxidado a dos manos"
    }
    // en = "A crude metal hammer used with two hands to crush both armor and its wearer alike."
    // en base_es
    // FILE: mod_sellswords\hooks\items\weapons\greenskins\legend_man_mangler.nut
    // context: legend_man_mangler.q.onEquip.skillToAdd.m.Name
    {
        en = "Great Bunt"
        es = "Gran pomazo"
    }
    // FILE: mod_sellswords\hooks\items\weapons\greenskins\legend_meat_hacker.nut
    // context: legend_meat_hacker.q.create.m.Description
    {
        en = "A long shard of sharpened rock firmly wedged into a massive bone. Not well suited for human hands."
        es = ""
    }
    // FILE: mod_sellswords\hooks\items\weapons\legend_longsword.nut
    // context: legend_longsword.q.onEquip.::Mod_Sellswords.HookHelper.hookSpecificItemSkill.call()._skill.m.Name
    {
        en = "Bunt"
        es = "Pomazo"
    }
    // FILE: mod_sellswords\hooks\items\weapons\legendary\lightbringer_sword.nut
    // context: lightbringer_sword.q.getTooltip.result.push().text
    {
        en = "Inflicts an additional [color=%damage%]15%[/color] damage that ignores armor to up to three targets"
        es = ""
    }
    // FILE: mod_sellswords\hooks\retinue\followers\alchemist_follower.nut
    // en = "Has a 25% chance of not consuming any crafting component used by you"
    // en base_es
    // context: alchemist_follower.q.create.m.Effects
    {
        en = "Unlocks 'Snake Oil' recipe"
        es = ""
    }
    // context: alchemist_follower.q.create.m.Effects
    {
        en = "Allows you to refill bombs and flasks with ammunition"
        es = "Te permite rellenar bombas y frascos con munición"
    }
    // FILE: mod_sellswords\hooks\scenarios\world\anatomists_scenario.nut
    // context: anatomists_scenario.q.create.m.Description
    {
        en = "[p=c][img]gfx/ui/events/event_181.png[/img][/p][p]Fueled by an unquenchable thirst for knowledge, the Anatomists have spent years dissecting the exotic and the alien. With social mores dogging their research, however, they've decided to form a mercenary company to acquire new source of fresh specimens.\n\n[color=#bcad8c]Advanced Researchers:[/color] Start with three elite Anatomists and high funds. Doubles the Anatomist drop chance for potions.\n[color=#bcad8c]Fresh Specimens:[/color] Characters come with the 'Resilient' perk, which allows you to withstand mutations from up to two sequences.[/p]"
        es = ""
    }
    // en = "\x7bCaptain? Is it alright if I call you captain? Ah, of course it is. What? No, we were not calling you by another name. Yers is a smooth costard, good sir, and we would not be of such derring-do to refer to you as a sellsword who is as ordinary as any of our coetaneous clodpolls, or state that we were in some sense importuning commerce by conducting business with a man of your particular skills. No sir, we would not. We are not children of perdition, sir.\x7d"
    // en base_es
    // en = "\x7bDespite others' hesitancies, I've no qualms calling you a javel, sir. You are, after all, a javel. A scapegrace. Some sellsword or another, yes? I think only a man who trucks cowardice would avoid calling you what you are. That someone disrespects your intelligence, thinking you yourself know not yourself. Even I see that in you accepting who you are, you are quite a good specimen. I mean, sellsword.\x7d"
    // en base_es
    // en = "\x7bThough our quotidian dialogues are no doubt drollery, beneath the banausic surface I must admit I feel a touch of serotinous savagery lurking within you, coming to the fore as if my words be fire. Even our most desultory talks has me on edge, the way you stare at me with such hateful eyes. Well, know this, bounty hunter, I am no casuist, I speak in earnest. You are too fine a specimen-I mean captain to be lofting some sapskull's brickbats at. Understand?\x7d"
    // en base_es
    // FILE: mod_sellswords\hooks\scenarios\world\beast_hunters_scenario.nut
    // context: beast_hunters_scenario.q.create.m.Description
    {
        en = "[p=c][img]gfx/ui/events/event_122.png[/img][/p][p]You and your kind make your living by hunting down the many beasts that beset villages on the fringes of civilization. It is dangerous work, but it pays well enough and there is always a bigger beast to slay and more crowns to earn.\n\n[color=#bcad8c]Beast Slayers:[/color] Start with three Beast Slayers and decent equipment, as well as some beast trophies. Beast Slayers gain a unique trait when fighting beasts. Chance to find others that support your cause.\n[color=#bcad8c]Expert Skulkers:[/color] See tracks from further away. Recruits gain Escape Artist.\n[color=#bcad8c]Expert Skinners:[/color] Each beast you slay has a 50% chance to drop an additional trophy.\n[color=#bcad8c]Prejudice:[/color] Most people do not trust your kind, get 10% worse prices.[/p]"
        es = ""
    }
    // FILE: mod_sellswords\hooks\scenarios\world\cultists_scenario.nut
    // context: cultists_scenario.q.create.m.Description
    {
        en = "[p=c][img]gfx/ui/events/event_140.png[/img][/p][p]Davkul awaits. You lead a small flock devoted to the elder god, and it is time to spread the word. Find more followers, acquire riches, and please Davkul with sacrifices.\n\n[color=#bcad8c]Cultists:[/color] Start with a group of five cultists. Encounter fanatical special cultists in towns.\n[color=#bcad8c]Sacrifices:[/color] Davkul will occasionally demand sacrifices from you, but also bestow boons upon those loyal to him. Davkul will not sacrifice his chosen elite. Cultists cost 25% less to buy and maintain.\n[color=#c90000]Let the Blood Flow:[/color] All cultists gain bonus melee skill and the [color=#008060]True Believer[/color] perk.[/p]"
        es = ""
    }
    // context: cultists_scenario.q.onSpawnAssets.bros[0].getBackground().m.RawDescription
    {
        en = "When %name% joined, the cultist warmly called you captain, saying \"tis a proper manner to pursue the path into the Black from whence we came\"."
        es = "Cuando %name% se unió, te llamó cariñosamente capitán, diciendo: \"es una forma adecuada de seguir el camino hacia lo Negro de donde venimos\"."
    }
    // context: cultists_scenario.q.onSpawnAssets.bros[1].getBackground().m.RawDescription
    {
        en = "%name% found you upon the road, stating with certainty you were a mercenary captain. You wore but ordinary cloth at that moment, but %name% said that by Davkul's darkness you had an aura of wanted Black about you."
        es = "%name% te encontró en el camino y afirmó con certeza que eras un capitán mercenario. En ese momento no vestías más que ropas corrientes, pero %name% dijo que, por la oscuridad de Davkul, te envolvía un aura del anhelado Negro."
    }
    // context: cultists_scenario.q.onSpawnAssets.bros[2].getBackground().m.RawDescription
    {
        en = "A quiet figure, %name% has shadows beneath the fingerprints, running like the brine beneath a pallid shore. When you exchanged a handshake, it was as though you could hear the hissing of your sanity."
        es = "Figura callada, %name% tiene sombras bajo las huellas de los dedos, que corren como el agua salobre bajo una orilla pálida. Cuando le estrechaste la mano, fue como si pudieras oír el siseo de tu cordura."
    }
    // context: cultists_scenario.q.onSpawnAssets.bros[3].getBackground().m.RawDescription
    {
        en = "%name% banded with you outside a tavern. The first time you saw the cultist, there were scars running up %name%'s arms and across veins that could not be survived. But each morning it appears as though the scars move, slowly creeping in one direction: toward the forehead."
        es = "%name% se unió a ti a las puertas de una taberna. La primera vez que viste a %name%, tenía cicatrices que le subían por los brazos y le cruzaban las venas, heridas a las que nadie habría sobrevivido. Pero cada mañana parece como si las cicatrices se movieran, arrastrándose lentamente en una sola dirección: hacia la frente."
    }
    // FILE: mod_sellswords\hooks\scenarios\world\gladiators_scenario.nut
    // context: gladiators_scenario.q.create.m.Description
    {
        en = "[p=c][img]gfx/ui/events/event_155.png[/img][/p][p]You've fought in the arenas of the south for years. First for your freedom, then for crowns, and finally to become immortal. What else does fate have in stock for you?\n\n[color=#bcad8c]Gladiators:[/color] Start with three experienced gladiators with good equipment, but very high daily wages.\n[color=#bcad8c]Legends of the Arena:[/color] Each gladiator has a unique trait in combat.\n[color=#bcad8c]Dirty Fighters:[/color] New recruits gain the Throw Sand skill.\n[color=#bcad8c]Glorious Three:[/color] You can never have more than 16 fighters in your roster, and if all of your three starting men should die, your campaign ends.[/p]"
        es = ""
    }
    // FILE: mod_sellswords\hooks\scenarios\world\legends_noble_scenario.nut
    // context: legends_noble_scenario.q.onSpawnAssets.bros[1].getBackground().m.RawDescription
    {
        en = "Though a lowly foot soldier %name% has one of the most upbeat outlooks on life you've ever encountered. Unfortunately that extends to an over evaluation of self worth, expecting more pay than most."
        es = "A pesar de servir como simple infantería, %name% tiene una de las visiones de la vida más optimistas que hayas visto nunca. Por desgracia, eso incluye una valoración exagerada de su propia valía, y espera cobrar más que la mayoría."
    }
    // context: legends_noble_scenario.q.onSpawnAssets.bros[2].getBackground().m.RawDescription
    {
        en = "%name% is a hulking figure, both upward and outward. Not much of a talker, but a big eater."
        es = "%name% es una figura descomunal, tanto a lo alto como a lo ancho. De pocas palabras, pero de mucho comer."
    }
    // context: legends_noble_scenario.q.onSpawnAssets.bros[3].getBackground().m.RawDescription
    {
        en = "%name%'s parents both served your family, it runs in the blood. While %name% is dependable in a fight and would never dream of leaving you, it also reduces their %name%'s ambition and drive"
        es = "Los padres de %name% sirvieron a tu familia; lo lleva en la sangre. Aunque %name% es de fiar en combate y jamás soñaría con abandonarte, eso también merma la ambición y el empuje de %name%"
    }
    // context: legends_noble_scenario.q.onSpawnAssets.bros[4].getBackground().m.RawDescription
    {
        en = "%name% has been a servant in your family for 5 generations now, it is unclear how anyone has survived this long, but there are no indications of the old coot giving up any time soon."
        es = "%name% lleva ya 5 generaciones sirviendo a tu familia; nadie sabe cómo alguien ha podido sobrevivir tanto tiempo, pero nada indica que esa reliquia vaya a rendirse pronto."
    }
    // context: legends_noble_scenario.q.onSpawnAssets.bros[5].getBackground().m.RawDescription
    {
        en = "%name% has won the house archery contest several years running, but never shuts up about it. The constant stream of narration makes the great aim easy to dodge."
        es = "%name% ha ganado el concurso de tiro con arco de la casa varios años seguidos, pero no deja de hablar de ello. Ese torrente constante de palabras hace que su gran puntería sea fácil de esquivar."
    }
    // FILE: mod_sellswords\hooks\scenarios\world\legends_rangers_scenario.nut
    // context: legends_rangers_scenario.q.create.m.Description
    {
        en = "[p=c][img]gfx/ui/events/event_115.png[/img][/p][p]Originally hailing from far afield, the rangers are sworn to protect their ancestral woodlands. Increasing intrusions have led the rangers to these lands. \n\n[color=#bcad8c]Outdoorsmen:[/color] Not everyone is cut out for the Rangers, some love nature and are eager to join, others will need more coin to convince. New recruits gain Pathfinder.\n[color=#bcad8c]Expert Scouts:[/color] You move faster on the campaign map and can always get a scouting report for any enemies near you.\n[color=#bcad8c]Guardians:[/color] If your ranger and druid die, its game over.[/p]"
        es = ""
    }
    // FILE: mod_sellswords\hooks\scenarios\world\legends_troupe_scenario.nut
    // context: legends_troupe_scenario.q.create.m.Description
    {
        en = "[p=c][img]gfx/ui/events/event_26.png[/img][/p]The life of an artist is not an easy one, misunderstood and under appreciated. Perhaps performers will have more luck together, find and audience, travel the world, or at least stop having things thrown at you. \n\n[color=#bcad8c]Acrobatics:[/color] Anyone you hire gains the Leap ability \n[color=#bcad8c]Exposure:[/color] You will encounter more performers, and they will be cheaper to hire.\n[color=#bcad8c]Busking:[/color] You gain 10 crowns each day for each member of the troupe. Tavern rumors and drinks are cheaper."
        es = ""
    }
    // FILE: mod_sellswords\hooks\scenarios\world\manhunters_scenario.nut
    // context: manhunters_scenario.q.create.m.Description
    {
        en = "[p=c][img]gfx/ui/events/event_172.png[/img][/p][p]Constant conflict between city states and nomads makes for good business. The bulk of your outfit are captives, forced to fight to earn their freedom, and their ranks grow after each battle.\n\n[color=#bcad8c]Army of Captives:[/color] Start with two manhunters and four indebted. Take up to 16 men into battle at once. Having equal or fewer indebted than non-indebted will make your men dissatisfied.\n[color=#bcad8c]Overseers:[/color] All non-indebted can whip indebted in combat to reset their morale and buff their stats.\n[color=#bcad8c]Captives:[/color] Indebted earn 10% more experience, are capped at level 8, and will die if struck down. However, they are 50% cheaper to buy in towns.[/p]"
        es = ""
    }
    // context: manhunters_scenario.q.onGetBackgroundTooltip._tooltip.push().text
    {
        en = "[color=%negative%]-25%[/color] Experience Gain"
        es = "[color=#8f1e1e]-25%[/color] de experiencia ganada"
    }
    // context: manhunters_scenario.q.onGetBackgroundTooltip._tooltip.push().text
    {
        en = "[color=%positive%]+5%[/color] Experience Gain"
        es = "[color=#135213]+5%[/color] de experiencia ganada"
    }
    // context: manhunters_scenario.q.onGetBackgroundTooltip._tooltip.push().text
    {
        en = "[color=%negative%]-10%[/color] Experience Gain"
        es = "[color=#8f1e1e]-10%[/color] de experiencia ganada"
    }
    // context: manhunters_scenario.q.onGetBackgroundTooltip._tooltip.push().text
    {
        en = "[color=%positive%]+10%[/color] Experience Gain"
        es = "[color=#135213]+10%[/color] de experiencia ganada"
    }
    // context: manhunters_scenario.q.onGetBackgroundTooltip._tooltip.push().text
    {
        en = "Limited to character level 10"
        es = ""
    }
    // en = "Is permanently dead if struck down and will not survive with a permanent injury"
    // en base_es
    // FILE: mod_sellswords\hooks\scenarios\world\trader_scenario.nut
    // context: trader_scenario.q.create.m.Description
    {
        en = "[p=c][img]gfx/ui/events/event_41.png[/img][/p]You are running a small trading caravan and have most of your crowns invested into trading goods. But the roads have become dangerous - brigands and greenskins lay in ambush, and there are rumors of even worse things out there.\n\n [color=#bcad8c]Trader:[/color] Get better prices for buying and selling.\n[color=#bcad8c]Not a Warrior:[/color] Start with no renown, and gain renown at half the normal rate. Every non-combat recruit gains the Pacifist perk. \n[color=#bcad8c]Bribery:[/color] Pay off human enemies instead of fighting them. Combat backgrounds cost more to hire, peddlers and donkeys cost less."
        es = ""
    }
    // en = "Encountered another caravan slaughtered by greenskins"
    // en base_es
    // context: trader_scenario.q.onSpawnAssets.bros[1].getBackground().m.RawDescription
    {
        en = "You found %name% being thrown out of a pub and at first glance thought that was little more than a drunken miscreant. But you watched as off three would-be muggers were soon on the ground. They still managed to take off with a coin purse in the end, sure, but they could not truly defeat %name%. Impressed, you took the newly-impoverished fighter on as a caravan hand."
        es = "Viste cómo echaban a %name% de una taberna y, a primera vista, pensaste que no era más que una sabandija borracha. Pero luego viste cómo tres aspirantes a atracadores acababan pronto en el suelo. Al final lograron escapar con una bolsa de monedas, sí, pero no consiguieron vencer de verdad a %name%. Te causó tal impresión que contrataste a %name%, ahora con los bolsillos vacíos, como ayudante de caravana."
    }
    // FILE: mod_sellswords\hooks\skills\actives\aimed_shot.nut
    // context: aimed_shot.q.onUse.Time.scheduleEvent().m.Name
    {
        en = "Phantom Strike"
        es = "Golpe fantasma"
    }
    // en = "Aimed Shot"
    // en base_es
    // FILE: mod_sellswords\hooks\skills\actives\bandage_ally_skill.nut
    // context: bandage_ally_skill.q.create.m.Description
    {
        en = "Save yourself or another character from bleeding to death by applying pressure and provisional bandaging to any such wound. Heals 5 hitpoints instantly and 5 hitpoints next turn if user has Bandage Mastery. Neither the character using this skill nor the patient may be engaged in melee, unless the character using this skill has Bandage Mastery."
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\actives\bash.nut
    // context: bash.q.getTooltip.ret.push().text
    {
        en = "For each negative effect your target has, deal [color=%positive%]33%[/color] more damage"
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\actives\charm_skill.nut
    // context: charm_skill.q.onDelayedEffect.Time.scheduleEvent().Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(target) + " can not be charmed");
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(target)> can not be charmed"
        es = ""
    }
    // en = "<actor:str_tag> resists being charmed thanks to his resolve"
    // en base_es
    // en = "<actor:str_tag> resists being charmed thanks to his unnatural physiology"
    // en base_es
    // en = "<actor:str_tag> is charmed"
    // en base_es
    // FILE: mod_sellswords\hooks\skills\actives\chop.nut
    // context: chop.q.getTooltip.tooltip.text
    {
        en = "Always hits the body."
        es = ""
    }
    // context: chop.q.getTooltip.tooltip.text
    {
        // tooltip.text = "Inflicts additional [color=%positive%]" + cd + "%[/color] damage on a hit to the head";
        mode = "pattern"
        en = "Inflicts additional [color=%positive%]<cd>%[/color] damage on a hit to the head"
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\actives\disarm_skill.nut
    // context: disarm_skill.q.onGetHitFactors._tooltip.push().text
    {
        en = "[color=%negative%]40%[/color] A formidable Orc Warlord"
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\actives\ghastly_touch.nut
    // context: ghastly_touch.q.create.m.Description
    {
        en = "A touch of something that doesn't belong to the living world. Quickly drain away any piece of life or sanity your victim has."
        es = ""
    }
    // en = "Frightened to death"
    // en base_es
    // en = "Completely ignores armor"
    // en base_es
    // FILE: mod_sellswords\hooks\skills\actives\hand_to_hand.nut
    // context: hand_to_hand.q.getTooltip.ret.push().text
    {
        // text = "Inflicts [color=%damage%]" + this.Const.Combat.FatigueReceivedPerHit * fatigueMultiplier + "[/color] extra fatigue on hit"
        mode = "pattern"
        en = "Inflicts [color=%damage%]<this.Const.Combat.FatigueReceivedPerHit*fatigueMultiplier>[/color] extra fatigue on hit"
        es = ""
    }
    // context: hand_to_hand.q.getTooltip.ret.push().text
    {
        en = "Has a [color=%positive%]10%[/color] additional chance to hit"
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\actives\hex_skill.nut
    // en = "<actor:str_tag> resists being hexed thanks to his unnatural physiology"
    // en base_es
    // en = "<user:str_tag> hexes <target:str_tag>"
    // en base_es
    // FILE: mod_sellswords\hooks\skills\actives\hook.nut
    // context: hook.q.getTooltip.ret.push().text
    {
        en = "Has a range of [color=%positive%]2[/color] tiles"
        es = "Tiene un alcance de [color=%positive%]2[/color] casillas"
    }
    // context: hook.q.getTooltip.ret.push().text
    {
        en = "Has a [color=%positive%]100%[/color] chance to stagger on a hit"
        es = "Tiene un [color=%positive%]100%[/color] de probabilidad de hacer tambalear al impactar"
    }
    // context: hook.q.getTooltip.ret.push().text
    {
        // text = "Has [color=%positive%]" + bonus + "%[/color] chance to hit"
        mode = "pattern"
        en = "Has [color=%positive%]<bonus>%[/color] chance to hit"
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\actives\horrific_scream.nut
    // context: horrific_scream.q.create.m.Description
    {
        en = "Let out a piercing, unworldly sound that is sure to distress anyone unfortunate enough to hear it."
        es = ""
    }
    // context: horrific_scream.q.getTooltip.ret.push().text
    {
        // text = "Has a range of [color=%positive%]" + this.getMaxRange() + "[/color] tiles"
        mode = "pattern"
        en = "Has a range of [color=%positive%]<this.getMaxRange()>[/color] tiles"
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\actives\ignite_firelance_skill.nut
    // context: ignite_firelance_skill.q.getTooltip.tooltip.text
    {
        en = "Has [color=%positive%]+30%[/color] chance to hit"
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\actives\indomitable.nut
    // context: indomitable.q.getTooltip.text
    {
        // text = "Only receive [color=%positive%]" + (100 - 50 * smc) + "%[/color] of any damage"
        mode = "pattern"
        en = "Only receive [color=%positive%]<100-50*smc>%[/color] of any damage"
        es = ""
    }
    // context: indomitable.q.getTooltip.text
    {
        // text = "Base Resolve will be increased by [color=%positive%]" + 100 * smc + "%[/color]"
        mode = "pattern"
        en = "Base Resolve will be increased by [color=%positive%]<100*smc>%[/color]"
        es = ""
    }
    // en = "Become immune to being stunned"
    // en base_es
    // en = "Become immune to being knocked back or grabbed"
    // en base_es
    // FILE: mod_sellswords\hooks\skills\actives\knock_out.nut
    // context: knock_out.q.onUse.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(_user) + " has stunned " + this.Const.UI.getColorizedEntityName(target) + " for one turn");
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(_user)> has stunned <this.Const.UI.getColorizedEntityName(target)> for one turn"
        es = ""
    }
    // context: knock_out.q.onUse.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(_user) + " has staggered " + this.Const.UI.getColorizedEntityName(target) + " for one turn");
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(_user)> has staggered <this.Const.UI.getColorizedEntityName(target)> for one turn"
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\actives\legend_bandage_skill.nut
    // context: legend_bandage_skill.q.create.m.Description
    {
        en = "Save yourself or another character from bleeding to death by applying pressure and provisional bandaging to any such wound. Heals 5 hitpoints instantly and 5 hitpoints next turn. Cost 10 Medicine to use."
        es = ""
    }
    // context: legend_bandage_skill.q.getTooltip.ret.push().text
    {
        // text = "You have [color=%positive%]" + ::World.Assets.getMedicine() + "[/color] medicine."
        mode = "pattern"
        en = "You have [color=%positive%]<::World.Assets.getMedicine()>[/color] medicine."
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\actives\legend_cascade_skill.nut
    // context: legend_cascade_skill.q.onUse.Time.scheduleEvent().m.Name
    {
        en = "Cascading Strike"
        es = "Golpe en cascada"
    }
    // FILE: mod_sellswords\hooks\skills\actives\legend_chain_lightning_skill.nut
    // context: legend_chain_lightning_skill.q.create.m.Description
    {
        en = "Unleash a powerful bolt of lightning that arcs between multiple enemies, dealing damage to each one in its path. Requires a Mystic Staff."
        es = ""
    }
    // context: legend_chain_lightning_skill.q.getTooltip.ret.extend().text
    {
        en = "Inflicts [color=%damage%]15[/color] - [color=%damage%]30[/color] Armor ignoring damage and chains between up to three additional adjacent targets on hit"
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\actives\legend_choke_skill.nut
    // context: legend_choke_skill.q.onGetHitFactors._tooltip.push().text
    {
        // text = "[color=%negative%]" + modarmor + "%[/color] Firm armor"
        mode = "pattern"
        en = "[color=%negative%]<modarmor>%[/color] Firm armor"
        es = ""
    }
    // context: legend_choke_skill.q.onGetHitFactors._tooltip.push().text
    {
        // text = "[color=%negative%]" + modvigor + "%[/color] Fresh and energetic"
        mode = "pattern"
        en = "[color=%negative%]<modvigor>%[/color] Fresh and energetic"
        es = ""
    }
    // context: legend_choke_skill.q.onGetHitFactors._tooltip.push().text
    {
        // text = "[color=%positive%]" + mod + "%[/color] Negative status"
        mode = "pattern"
        en = "[color=%positive%]<mod>%[/color] Negative status"
        es = ""
    }
    // context: legend_choke_skill.q.getTooltip.ret.push().text
    {
        en = "Damage halved due to holding something in your off hand"
        es = "El daño se reduce a la mitad por llevar algo en la mano secundaria"
    }
    // context: legend_choke_skill.q.getTooltip.ret.push().text
    {
        en = "This skill is not useable due to holding something in your main hand"
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\actives\legend_coordinated_volleys_skill.nut
    // context: legend_coordinated_volleys_skill.q.getTooltip.tooltip.extend().text
    {
        en = "[color=%positive%]10[/color] ranged attack to all allies within [color=%positive%]4[/color] tiles for one turn"
        es = "[color=%positive%]10[/color] de ataque a distancia para todos los aliados en un radio de [color=%positive%]4[/color] casillas durante un turno"
    }
    // context: legend_coordinated_volleys_skill.q.getTooltip.tooltip.extend().text
    {
        en = "The penalty to blocked ranged attack hitchance is reduced by [color=%positive%]20%[/color]"
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\actives\legend_demon_hound_bite_skill.nut
    // context: legend_demon_hound_bite_skill.q.create.m.Description
    {
        en = "Tear an enemy assunder with your cursed teeth. A bite can drain the stamina of your victim for 3 turns."
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\actives\legend_dog_master_skill.nut
    // context: legend_dog_master_skill.q.create.m.Description
    {
        en = "Use food to restore a friendly dog's morale"
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\actives\legend_en_garde_skill.nut
    // context: legend_en_garde_skill.q.onGetHitFactors._tooltip.push().text
    {
        // text = "[color=%positive%]" + 20 + "%[/color] Counter attack"
        mode = "pattern"
        en = "[color=%positive%]<20>%[/color] Counter attack"
        es = ""
    }
    // context: legend_en_garde_skill.q.getTooltip.ret.push().text
    {
        en = "Inflicts [color=%damage%] -10 [/color] melee and ranged defense"
        es = ""
    }
    // context: legend_en_garde_skill.q.getTooltip.ret.push().text
    {
        en = "Using [color=%damage%] 120% [/color] melee skill"
        es = ""
    }
    // context: legend_en_garde_skill.q.getTooltip.ret.push().text
    {
        en = "Has a [color=%positive%]100%[/color] chance to parry on a hit thanks to Dagger Mastery"
        es = ""
    }
    // context: legend_en_garde_skill.q.getTooltip.ret.push().text
    {
        // text = "Has a [color=%positive%]" + this.m.StunChance + "%[/color] chance to parry on a hit due to not having Dagger Mastery"
        mode = "pattern"
        en = "Has a [color=%positive%]<this.m.StunChance>%[/color] chance to parry on a hit due to not having Dagger Mastery"
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\actives\legend_field_repairs_skill.nut
    // context: legend_field_repairs_skill.q.create.m.Description
    {
        en = "Repair 20% of missing armor, costs 3 Armor Parts for every 10 missing armor."
        es = ""
    }
    // context: legend_field_repairs_skill.q.getTooltip.ret.push().text
    {
        // text = "You have [color=%positive%]" + this.Math.floor(this.World.Assets.getArmorParts()) + "[/color] tools."
        mode = "pattern"
        en = "You have [color=%positive%]<this.Math.floor(this.World.Assets.getArmorParts())>[/color] tools."
        es = ""
    }
    // context: legend_field_repairs_skill.q.getTooltip.ret.push().text
    {
        // text = "You can repair max [color=%positive%]" + this.Math.floor(repairs) + "[/color] points of armor."
        mode = "pattern"
        en = "You can repair max [color=%positive%]<this.Math.floor(repairs)>[/color] points of armor."
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\actives\legend_field_treats_skill.nut
    // context: legend_field_treats_skill.q.getTooltip.ret.extend().text
    {
        // text = "You have [color=%positive%]" + this.World.Assets.getFood() + "[/color] food."
        mode = "pattern"
        en = "You have [color=%positive%]<this.World.Assets.getFood()>[/color] food."
        es = ""
    }
    // context: legend_field_treats_skill.q.getTooltip.ret.extend().text
    {
        en = "Spend [color=%negative%]-20[/color] food to raise moral state of adjacent ally from wavering to steady."
        es = "Gasta [color=%negative%]-20[/color] de comida para elevar la moral de un aliado adyacente de vacilante a firme."
    }
    // context: legend_field_treats_skill.q.getTooltip.ret.extend().text
    {
        en = "reduces current fatigue by [color=%positive%]-15%[/color]."
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\actives\legend_field_triage_skill.nut
    // context: legend_field_triage_skill.q.create.m.Description
    {
        en = "Heal a unit, costs 3 medicine for every 4 health. Heals up to 20% missing health per use"
        es = ""
    }
    // context: legend_field_triage_skill.q.getTooltip.ret.push().text
    {
        // text = "You have [color=%positive%]" + this.World.Assets.getMedicine() + "[/color] medicine."
        mode = "pattern"
        en = "You have [color=%positive%]<this.World.Assets.getMedicine()>[/color] medicine."
        es = ""
    }
    // context: legend_field_triage_skill.q.getTooltip.ret.push().text
    {
        // text = "You can heal up to [color=%positive%]" + this.Math.floor(hp) + "[/color] hitpoints."
        mode = "pattern"
        en = "You can heal up to [color=%positive%]<this.Math.floor(hp)>[/color] hitpoints."
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\actives\legend_fortify_skill.nut
    // context: legend_fortify_skill.q.getTooltip.tooltip.push().text
    {
        // text = "Grants [color=%positive%]+" + this.Math.floor(item.getMeleeDefense() * mult) + "[/color] Melee Defense for one turn"
        mode = "pattern"
        en = "Grants [color=%positive%]+<this.Math.floor(item.getMeleeDefense()*mult)>[/color] Melee Defense for one turn"
        es = ""
    }
    // context: legend_fortify_skill.q.getTooltip.tooltip.push().text
    {
        // text = "Grants [color=%positive%]+" + this.Math.floor(item.getRangedDefense() * mult) + "[/color] Ranged Defense for one turn"
        mode = "pattern"
        en = "Grants [color=%positive%]+<this.Math.floor(item.getRangedDefense()*mult)>[/color] Ranged Defense for one turn"
        es = ""
    }
    // context: legend_fortify_skill.q.getTooltip.tooltip.push().text
    {
        en = "Grants an additional [color=%positive%]+5[/color] Defense against all attacks."
        es = ""
    }
    // context: legend_fortify_skill.q.getTooltip.tooltip.push().text
    {
        // text = "Only receive [color=%positive%]" + dr + "%[/color] of any damage"
        mode = "pattern"
        en = "Only receive [color=%positive%]<dr>%[/color] of any damage"
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\actives\legend_gruesome_feast_skill.nut
    // context: legend_gruesome_feast_skill.q.create.m.Description
    {
        en = "Feast on a corpse to regain health and cure injuries. Will daze and disgust any non-mutated ally within four tiles."
        es = ""
    }
    // en = "<actor:str_tag> feasts on a corpse"
    // en base_es
    // context: legend_gruesome_feast_skill.q.onUse.a.worsenMood()
    {
        en = "Witnessed someone eat a corpse"
        es = "Vio a alguien comerse un cadáver"
    }
    // FILE: mod_sellswords\hooks\skills\actives\legend_halberd_smite_skill.nut
    // context: legend_halberd_smite_skill.q.getTooltip.ret.push().text
    {
        en = "Has [color=%negative%]-15%[/color] chance to hit targets directly adjacent because the weapon is too unwieldy"
        es = "Tiene un [color=%negative%]-15%[/color] de probabilidad de acertar a objetivos directamente adyacentes porque el arma es demasiado difícil de manejar"
    }
    // FILE: mod_sellswords\hooks\skills\actives\legend_hold_the_line.nut
    // context: legend_hold_the_line.q.create.m.Description
    {
        en = "Instruct your mercenaries to push their advantages, raising melee defence by 10 within 4 tiles"
        es = ""
    }
    // context: legend_hold_the_line.q.getTooltip.ret.push().text
    {
        en = "[color=%positive%]10[/color] defense and resolve to all allies within [color=%positive%]4[/color] tiles for one turn"
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\actives\legend_miasma_skill.nut
    // context: legend_miasma_skill.q.create.m.Description
    {
        en = "Release a dense cloud of noxious gas that only effects living beings"
        es = ""
    }
    // context: legend_miasma_skill.q.getTooltip.text
    {
        en = "Deals 5-10 damage directly to hitpoints to any living units that end their turn in the miasma"
        es = ""
    }
    // context: legend_miasma_skill.q.getTooltip.text
    {
        en = "Lasts for four turns. While the damage can't stack, you reset the duration if you overlap the tiles with subsequent casts"
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\actives\legend_piercing_bolt_skill.nut
    // context: legend_piercing_bolt_skill.q.create.m.Description
    {
        en = "A shot with so much force that it passes straight through one enemy to the enemy behind them."
        es = ""
    }
    // en = "Shot"
    // en base_es
    // FILE: mod_sellswords\hooks\skills\actives\legend_possession_skill.nut
    // context: legend_possession_skill.q.getTooltip.text
    {
        // text = "Has a range of [color=%positive%]" + this.getMaxRange() + "[/color] tiles."
        mode = "pattern"
        en = "Has a range of [color=%positive%]<this.getMaxRange()>[/color] tiles."
        es = ""
    }
    // context: legend_possession_skill.q.getTooltip.text
    {
        en = "Empowers an undead until the end of their next turn."
        es = ""
    }
    // context: legend_possession_skill.q.getTooltip.text
    {
        en = "Grants;\n[color=%positive%]12[/color] AP\n[color=%positive%]+50[/color] Initiative\n[color=%positive%]+15[/color] Melee Skill\n[color=%positive%]+10[/color] Melee Defense\n[color=%positive%]+10[/color] Ranged Defense\nOnly takes [color=%negative%]75%[/color] damage from attacks."
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\actives\legend_puncture_parry_dagger_skill.nut
    // context: legend_puncture_parry_dagger_skill.q.getTooltip.ret.extend().text
    {
        en = "Hit chance determined by your target's fatigue, remaining body armor and negative status like stunned, netted, grappled, etc. [color=%negative%]-50%[/color] hitchance if they are fresh and [color=%negative%]-0%[/color] if they are exhausted. Also has [color=%negative%]-1%[/color] chance to hit for every 5 points of Body Armor durability the target has above 125, up to a maximum of [color=%negative%]-35%[/color]. While negative status can provide you a total of [color=%positive%]+175%[/color] bonus."
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\actives\legend_raise_undead_skill.nut
    // context: legend_raise_undead_skill.q.create.m.Description
    {
        en = "Raise a corpse back to life as an undead, faithfully follows your bidding."
        es = ""
    }
    // context: legend_raise_undead_skill.q.getTooltip.text
    {
        en = "Raises a suitable corpse as a Wiederganger, lasts until the end of combat."
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\actives\legend_safeguard_skill.nut
    // context: legend_safeguard_skill.q.getTooltip.ret.push().text
    {
        en = "Applies Safeguard to someone, increasing their defenses by [color=%positive%]+15[/color]"
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\actives\legend_sling_heavy_stone_skill.nut
    // context: legend_sling_heavy_stone_skill.q.getTooltip.ret.push().text
    {
        en = "Has a [color=%negative%]100%[/color] chance to stun and daze target on a hit to the head if not immunue and always staggers the target"
        es = ""
    }
    // context: legend_sling_heavy_stone_skill.q.getTooltip.ret.push().text
    {
        en = "Has a [color=%negative%]100%[/color] chance to daze a target on a hit to the head and always staggers the target"
        es = "Tiene un [color=%positive%]100%[/color] de probabilidad de atontar al objetivo con un impacto en la cabeza, y siempre lo hace tambalearse"
    }
    // context: legend_sling_heavy_stone_skill.q.getTooltip.ret.push().text
    {
        en = "[color=%negative%]Can not be used because this character is engaged in melee[/color]"
        es = "[color=%negative%]No se puede usar porque este personaje está en combate cuerpo a cuerpo[/color]"
    }
    // en = "<user:str_tag> struck a hit that leaves <targetentity:str_tag> dazed"
    // en base_es
    // FILE: mod_sellswords\hooks\skills\actives\release_falcon_skill.nut
    // context: release_falcon_skill.q.create.m.Description
    {
        en = "Release your falcon to gain vision of the surrounding 12 tiles for the duration of the current round. Can be used every other turn."
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\actives\shieldwall.nut
    // context: shieldwall.q.getTooltip.tooltip.push().text
    {
        // text = "Grants [color=%positive%]+" + this.Math.floor(item.getMeleeDefense() * mult + proficiencyBonus) + "[/color] Melee Defense for one turn"
        mode = "pattern"
        en = "Grants [color=%positive%]+<this.Math.floor(item.getMeleeDefense()*mult + proficiencyBonus)>[/color] Melee Defense for one turn"
        es = ""
    }
    // context: shieldwall.q.getTooltip.tooltip.push().text
    {
        // text = "Grants [color=%positive%]+" + this.Math.floor(item.getRangedDefense() * mult + proficiencyBonus) + "[/color] Ranged Defense for one turn"
        mode = "pattern"
        en = "Grants [color=%positive%]+<this.Math.floor(item.getRangedDefense()*mult + proficiencyBonus)>[/color] Ranged Defense for one turn"
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\actives\slash_lightning.nut
    // context: slash_lightning.q.getTooltip.ret.extend().text
    {
        // text = "Has [color=%positive%]+" + this.m.HitChanceBonus + "%[/color] chance to hit"
        mode = "pattern"
        en = "Has [color=%positive%]+<this.m.HitChanceBonus>%[/color] chance to hit"
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\actives\strike_skill.nut
    // context: strike_skill.q.getTooltip.ret.push().text
    {
        en = "Has [color=%negative%]-15%[/color] chance to hit targets directly adjacent"
        es = "Tiene un [color=%negative%]-15%[/color] de probabilidad de acertar a objetivos directamente adyacentes"
    }
    // context: strike_skill.q.getTooltip.ret.extend().text
    {
        en = "Do a free extra attack with [color=%positive%]25%[/color] damage(not regarded as critical strikes) on a hit"
        es = ""
    }
    // context: strike_skill.q.getTooltip.ret.push().text
    {
        en = "Has [color=%positive%]+5%[/color] chance to hit"
        es = "Tiene un [color=%positive%]+5%[/color] de probabilidad de acierto"
    }
    // FILE: mod_sellswords\hooks\skills\actives\throw_dirt_skill.nut
    // context: throw_dirt_skill.q.create.m.Description
    {
        en = "Throws dirt or sand to distract the enemy. Reduces inititive and damage output of the target by 35% for one turn. Wild Nomad used sand-attack!"
        es = ""
    }
    // context: throw_dirt_skill.q.getTooltip.ret.text
    {
        en = "Throws dirt or sand at the face of the target, temporarily blinding them"
        es = ""
    }
    // en = "<user:str_tag> throws dirt in <entity:str_tag>'s face to distract them"
    // en base_es
    // FILE: mod_sellswords\hooks\skills\actives\zombie_bite.nut
    // context: zombie_bite.q.create.m.Description
    {
        en = "A vicious bite. Will revive humanoid enemies as allied Wiedergangers if dealt as a killing blow."
        es = ""
    }
    // context: zombie_bite.q.getTooltip.ret.push().text
    {
        en = "Has an additional [color=%positive%]15%[/color] chance to hit the head"
        es = ""
    }
    // context: zombie_bite.q.getTooltip.ret.push().text
    {
        en = "Can poison on hit"
        es = ""
    }
    // context: zombie_bite.q.onTargetKilled.isKindOf()
    {
        // if (!this.isKindOf(_targetEntity, "player") && !this.isKindOf(_targetEntity, "human"))
        mode = "pattern"
        en = "<!this.isKindOf(_targetEntity, , , player)&&!this.isKindOf(_targetEntity, , , human)>"
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\backgrounds\anatomist_background.nut
    // context: anatomist_background.q.create.m.BackgroundDescription
    {
        en = "Part scientist, part surgeon. Anatomists are unaccustomed to battle, but are blessed with steady hands.\nAfter a battle, Anatomists have a chance to concoct a Sequence for each suitable enemy slain.\nThis chance increases with each Anatomist in your roster."
        es = ""
    }
    // context: anatomist_background.q.getTooltip.ret.text
    {
        en = "Having an Anatomist in your roster allows you to harvest Sequences from defeated enemies. Each additional Anatomist increases the chance of a successful harvest."
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\backgrounds\brawler_background.nut
    // context: brawler_background.q.getTooltip.ret.push().text
    {
        en = "[color=%positive%]+15%[/color] Damage when unarmed"
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\backgrounds\legend_beggar_commander_op_background.nut
    // context: legend_beggar_commander_op_background.q.onTargetKilled.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log("The framed beggar learned [color=%negative%]" + perk.getName() + "[/color] from " + _targetEntity.getName());
        mode = "pattern"
        en = "The framed beggar learned [color=%negative%]<perk.getName()>[/color] from <_targetEntity.getName()>"
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\backgrounds\legend_husk_background.nut
    // context: legend_husk_background.q.getTooltip.ret.push().text
    {
        en = "Davkul sees this one as spent goods without any value and will never ask you to sacrifice them."
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\effects\alp_potion_effect.nut
    // context: alp_potion_effect.q.getTooltip.ret.text
    {
        // text = "Not affected by nighttime penalties" + "\n[color=%positive%]+1[/color] Vision."
        en = "Not affected by nighttime penalties\n[color=%positive%]+1[/color] Vision."
        es = ""
    }
    // context: alp_potion_effect.q.getTooltip.ret.text
    {
        en = "Further mutations may cause this character's genes to spiral out of control, crippling them"
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\effects\ancient_priest_potion_effect.nut
    // context: ancient_priest_potion_effect.q.getTooltip.ret.text
    {
        // text = "Morale cannot be reduced below Steady\n" + "[color=%positive%]+10[/color] Resolve."
        en = "Morale cannot be reduced below Steady\n[color=%positive%]+10[/color] Resolve."
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\effects\bleeding_effect.nut
    // en = "<actor:str_tag> had his bleeding wound quickly close thanks to his unnatural physiology"
    // en base_es
    // context: bleeding_effect.q.onUpdate.m.Name
    {
        en = "Bleeding from grazes"
        es = "Sangrando por rozaduras"
    }
    // context: bleeding_effect.q.onUpdate.m.Overlay
    {
        en = "graze"
        es = ""
    }
    // context: bleeding_effect.q.getDescription
    {
        // return "This character is suffering from profuse internal bleeding from a recently received hit and will lose [color=%negative%]" + this.m.Damage + "[/color] hitpoints each turn for [color=%negative%]" + this.m.TurnsLeft + "[/color] more turn(s).";
        mode = "pattern"
        en = "This character is suffering from profuse internal bleeding from a recently received hit and will lose [color=%negative%]<this.m.Damage>[/color] hitpoints each turn for [color=%negative%]<this.m.TurnsLeft>[/color] more turn(s)."
        es = ""
    }
    // context: bleeding_effect.q.getDescription
    {
        // return "This character is bleeding profusely from a recently received wound and will lose [color=%negative%]" + this.m.Damage + "[/color] hitpoints each turn for [color=%negative%]" + this.m.TurnsLeft + "[/color] more turn(s).";
        mode = "pattern"
        en = "This character is bleeding profusely from a recently received wound and will lose [color=%negative%]<this.m.Damage>[/color] hitpoints each turn for [color=%negative%]<this.m.TurnsLeft>[/color] more turn(s)."
        es = ""
    }
    // context: bleeding_effect.q.getDescription
    {
        // return "This character is bleeding slowly from multiple recent deep grazes [color=%negative%]" + this.m.Damage + "[/color] hitpoints each turn for [color=%negative%]" + this.m.TurnsLeft + "[/color] more turn(s).";
        mode = "pattern"
        en = "This character is bleeding slowly from multiple recent deep grazes [color=%negative%]<this.m.Damage>[/color] hitpoints each turn for [color=%negative%]<this.m.TurnsLeft>[/color] more turn(s)."
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\effects\dazed_effect.nut
    // en = "<actor:str_tag> shook off being dazed thanks to his unnatural physiology"
    // en base_es
    // FILE: mod_sellswords\hooks\skills\effects\debilitating_attack_effect.nut
    // context: debilitating_attack_effect.q.create.m.Description
    {
        en = "This character has a debilitating attack prepared. Hitting a target will temporarily reduce their ability to inflict damage and increase damage recieved for three turns. Effect removes itself on turn end after a succesful hit or after 3 attacks. Works on Attacks of Opportunity"
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\effects\direwolf_potion_effect.nut
    // context: direwolf_potion_effect.q.getTooltip.ret.text
    {
        // text = "Attacks that miss have [color=%positive%]50%[/color] of their Fatigue cost refunded" + "\n[color=%positive%]+10[/color] Fatigue."
        en = "Attacks that miss have [color=%positive%]50%[/color] of their Fatigue cost refunded\n[color=%positive%]+10[/color] Fatigue."
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\effects\disarmed_effect.nut
    // en = "<actor:str_tag> quickly recovers from being disarmed thanks to his unnatural physiology"
    // en base_es
    // FILE: mod_sellswords\hooks\skills\effects\distracted_effect.nut
    // en = "<actor:str_tag> regained his focus thanks to his unnatural physiology"
    // en base_es
    // FILE: mod_sellswords\hooks\skills\effects\fallen_hero_potion_effect.nut
    // context: fallen_hero_potion_effect.q.getTooltip.ret.text
    {
        // text = "This character accumulates no Fatigue from enemy attacks, whether they hit or miss\n" + "[color=%positive%]+10[/color] Hitpoints."
        en = "This character accumulates no Fatigue from enemy attacks, whether they hit or miss\n[color=%positive%]+10[/color] Hitpoints."
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\effects\geist_potion_effect.nut
    // context: geist_potion_effect.q.getTooltip.ret.text
    {
        en = "An additional [color=%positive%]10%[/color] of damage ignores armor when using melee weapons."
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\effects\goblin_grunt_potion_effect.nut
    // context: goblin_grunt_potion_effect.q.getTooltip.ret.text
    {
        en = "The Action Point costs of the Rotation and Footwork skills are reduced by [color=%positive%]1[/color]. Does not stack with other reductions."
        es = ""
    }
    // context: goblin_grunt_potion_effect.q.getTooltip.ret.text
    {
        // text = "The Fatigue costs of the Rotation and Footwork skills are reduced by [color=%positive%]50%[/color]. Does not stack with other reductions." + "\n[color=%positive%]+10[/color] Initiative."
        en = "The Fatigue costs of the Rotation and Footwork skills are reduced by [color=%positive%]50%[/color]. Does not stack with other reductions.\n[color=%positive%]+10[/color] Initiative."
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\effects\goblin_overseer_potion_effect.nut
    // context: goblin_overseer_potion_effect.q.getTooltip.ret.text
    {
        // text = "An additional [color=%positive%]5%[/color] of damage ignores armor when using bows or crossbows." + "\n[color=%positive%]+10[/color] Ranged Skill."  + "\n[color=%positive%]+10[/color] Ranged Defense."
        en = "An additional [color=%positive%]5%[/color] of damage ignores armor when using bows or crossbows.\n[color=%positive%]+10[/color] Ranged Skill.\n[color=%positive%]+10[/color] Ranged Defense."
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\effects\honor_guard_potion_effect.nut
    // context: honor_guard_potion_effect.q.getTooltip.ret.text
    {
        // text = "This character takes between [color=%positive%]25%[/color] and [color=%positive%]50%[/color] less damage from piercing attacks, such as those from bows or spears." + "\n[color=%positive%]+10[/color] Hitpoints."
        en = "This character takes between [color=%positive%]25%[/color] and [color=%positive%]50%[/color] less damage from piercing attacks, such as those from bows or spears.\n[color=%positive%]+10[/color] Hitpoints."
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\effects\horrified_effect.nut
    // en = "<actor:str_tag> resists being frozen with fear thanks to his unnatural physiology"
    // en base_es
    // FILE: mod_sellswords\hooks\skills\effects\hyena_potion_effect.nut
    // context: hyena_potion_effect.q.getTooltip.ret.text
    {
        // text = "Damage received from the Bleeding status effect is reduced by [color=%negative%]50%[/color]." + "\n[color=%positive%]+10[/color] Hitpoints."
        en = "Damage received from the Bleeding status effect is reduced by [color=%negative%]50%[/color].\n[color=%positive%]+10[/color] Hitpoints."
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\effects\insect_swarm_effect.nut
    // en = "<actor:str_tag> repels insects with his unnatural physiology"
    // en base_es
    // FILE: mod_sellswords\hooks\skills\effects\legend_beer_buzz_effect .nut
    // context: legend_beer_buzz_effect.q.getDescription
    {
        // return "After guzzling beer, this character has [color=%positive%]+9%[/color] damage, damage reduction and  [color=%positive%]+18%[/color] Resolve. At the expense of [color=%negative%]-6%[/color] initiative and hitchance for [color=%negative%]" + this.m.TurnsLeft + "[/color] turn(s).";
        mode = "pattern"
        en = "After guzzling beer, this character has [color=%positive%]+9%[/color] damage, damage reduction and  [color=%positive%]+18%[/color] Resolve. At the expense of [color=%negative%]-6%[/color] initiative and hitchance for [color=%negative%]<this.m.TurnsLeft>[/color] turn(s)."
        es = ""
    }
    // context: legend_beer_buzz_effect.q.getTooltip.text
    {
        en = "[color=%positive%]+9%[/color] Damage"
        es = ""
    }
    // context: legend_beer_buzz_effect.q.getTooltip.text
    {
        en = "[color=%positive%]+9%[/color] Damage Reduction"
        es = ""
    }
    // context: legend_beer_buzz_effect.q.getTooltip.text
    {
        en = "[color=%positive%]+18%[/color] Resolve"
        es = ""
    }
    // context: legend_beer_buzz_effect.q.getTooltip.text
    {
        en = "[color=%negative%]-6%[/color] Melee Skill"
        es = ""
    }
    // context: legend_beer_buzz_effect.q.getTooltip.text
    {
        en = "[color=%negative%]-6%[/color] Ranged Skill"
        es = ""
    }
    // context: legend_beer_buzz_effect.q.getTooltip.text
    {
        en = "[color=%negative%]-6%[/color] Initiative"
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\effects\legend_bleed_prepared_effect.nut
    // context: legend_bleed_prepared_effect.q.getDescription
    {
        en = "This character is preparing an attack to inflict heavy bleeding. The next hit will infict 5 bleed for the next two turns. Effect removes itself on turn end after a succesful hit or after 3 attacks. Works on Attacks of Opportunity"
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\effects\legend_coordinating_volleys.nut
    // context: legend_coordinating_volleys.q.getTooltip.tooltip.extend().text
    {
        en = "The penalty from ranged cover is reduced by [color=%positive%]20%[/color]"
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\effects\legend_fortify_effect.nut
    // context: legend_fortify_effect.q.getTooltip.tooltip.push().text
    {
        // text = "[color=%positive%]+" + this.Math.floor(item.getMeleeDefense() * mult + 5) + "[/color] Melee Defense"
        mode = "pattern"
        en = "[color=%positive%]+<this.Math.floor(item.getMeleeDefense()*mult + 5)>[/color] Melee Defense"
        es = ""
    }
    // context: legend_fortify_effect.q.getTooltip.tooltip.push().text
    {
        // text = "[color=%positive%]+" + this.Math.floor(item.getRangedDefense() * mult + 5) + "[/color] Ranged Defense"
        mode = "pattern"
        en = "[color=%positive%]+<this.Math.floor(item.getRangedDefense()*mult + 5)>[/color] Ranged Defense"
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\effects\legend_grappled_effect.nut
    // context: legend_grappled_effect.q.getTooltip.text
    {
        en = "[color=%negative%]-15[/color] Fatigue recovered per turn"
        es = "[color=%negative%]-15[/color] de Fatiga recuperada por turno"
    }
    // context: legend_grappled_effect.q.getTooltip.text
    {
        en = "[color=%negative%]-40%[/color] Maximum Fatigue"
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\effects\legend_graze_prepared_effect.nut
    // context: legend_graze_prepared_effect.q.getDescription
    {
        en = "This character is preparing an attack to inflict slow bleeding by grazing the flesh. The next hit will infict 2 bleed damage for the next five turns. Effect removes itself on turn end after a succesful hit or after 3 attacks. Works on Attacks of Opportunity"
        es = ""
    }
    // context: legend_graze_prepared_effect.q.onTargetHit.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(_targetEntity) + " is bleeding from grazes");
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(_targetEntity)> is bleeding from grazes"
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\effects\legend_hexe_ichor_potion_effect.nut
    // en = "Perfect Focus"
    // en base_es
    // context: legend_hexe_ichor_potion_effect.q.create.m.Description
    {
        en = "This character has achieved perfect focus as if time itself were to stand still, gaining additional Action Points for this turn."
        es = ""
    }
    // context: legend_hexe_ichor_potion_effect.q.getTooltip.tooltip.push().text
    {
        // text = "[color=%negative%]+" + this.getMalus() + "%[/color] Fatigue built"
        mode = "pattern"
        en = "[color=%negative%]+<this.getMalus()>%[/color] Fatigue built"
        es = ""
    }
    // context: legend_hexe_ichor_potion_effect.q.getTooltip.tooltip.extend().text
    {
        en = "[color=%negative%]This character has lost focus due to switching to a ranged weapon[/color]"
        es = ""
    }
    // context: legend_hexe_ichor_potion_effect.q.getTooltip.tooltip.extend().text
    {
        en = "Action Point Cost is [color=%positive%]halved[/color]"
        es = ""
    }
    // context: legend_hexe_ichor_potion_effect.q.getTooltip.tooltip.extend().text
    {
        en = "[color=%negative%]Will be lost upon switching to a ranged weapon[/color]"
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\effects\legend_lw_relationship_effect.nut
    // context: legend_lw_relationship_effect.q.getTooltip.text
    {
        // text = "[color=%positive%]+" + this.m.Level + "[/color] Melee Skill"
        mode = "pattern"
        en = "[color=%positive%]+<this.m.Level>[/color] Melee Skill"
        es = ""
    }
    // context: legend_lw_relationship_effect.q.getTooltip.text
    {
        // text = "[color=%positive%]+" + this.m.Level + "[/color] Ranged Skill"
        mode = "pattern"
        en = "[color=%positive%]+<this.m.Level>[/color] Ranged Skill"
        es = ""
    }
    // context: legend_lw_relationship_effect.q.getTooltip.text
    {
        // text = "[color=%positive%]+" + this.m.Level + "[/color] Melee Defense"
        mode = "pattern"
        en = "[color=%positive%]+<this.m.Level>[/color] Melee Defense"
        es = ""
    }
    // context: legend_lw_relationship_effect.q.getTooltip.text
    {
        // text = "[color=%positive%]+" + this.m.Level + "[/color] Ranged Defense"
        mode = "pattern"
        en = "[color=%positive%]+<this.m.Level>[/color] Ranged Defense"
        es = ""
    }
    // context: legend_lw_relationship_effect.q.getTooltip.text
    {
        // text = "[color=%positive%]+" + (this.m.Level * 2) + "[/color] Initiative"
        mode = "pattern"
        en = "[color=%positive%]+<this.m.Level*2>[/color] Initiative"
        es = ""
    }
    // context: legend_lw_relationship_effect.q.getTooltip.text
    {
        // text = "[color=%positive%]+" + this.Math.floor(0.34 * this.m.Level) + "[/color] Fatigue Recovery"
        mode = "pattern"
        en = "[color=%positive%]+<this.Math.floor(0.34*this.m.Level)>[/color] Fatigue Recovery"
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\effects\legend_mead_warmth_effect.nut
    // context: legend_mead_warmth_effect.q.getDescription
    {
        // return "After consuming mead, this character has [color=%positive%]+12%[/color] damage, damage reduction and  [color=%positive%]+24%[/color] Resolve. At the expense of [color=%negative%]-9%[/color] initiative and hitchance for [color=%negative%]" + this.m.TurnsLeft + "[/color] turn(s).";
        mode = "pattern"
        en = "After consuming mead, this character has [color=%positive%]+12%[/color] damage, damage reduction and  [color=%positive%]+24%[/color] Resolve. At the expense of [color=%negative%]-9%[/color] initiative and hitchance for [color=%negative%]<this.m.TurnsLeft>[/color] turn(s)."
        es = ""
    }
    // context: legend_mead_warmth_effect.q.getTooltip.text
    {
        en = "[color=%positive%]+12%[/color] Damage"
        es = ""
    }
    // context: legend_mead_warmth_effect.q.getTooltip.text
    {
        en = "[color=%positive%]+12%[/color] Damage Reduction"
        es = ""
    }
    // context: legend_mead_warmth_effect.q.getTooltip.text
    {
        en = "[color=%positive%]+24%[/color] Resolve"
        es = ""
    }
    // context: legend_mead_warmth_effect.q.getTooltip.text
    {
        en = "[color=%negative%]-8%[/color] Melee Skill"
        es = ""
    }
    // context: legend_mead_warmth_effect.q.getTooltip.text
    {
        en = "[color=%negative%]-8%[/color] Ranged Skill"
        es = ""
    }
    // context: legend_mead_warmth_effect.q.getTooltip.text
    {
        en = "[color=%negative%]-8%[/color] Initiative"
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\effects\legend_pie_effect.nut
    // context: legend_pie_effect.q.getDescription
    {
        // return "Thanks to eating food, this character regains Health, Fatigue, Resolve and Initiative for [color=%positive%]" + this.m.TurnsLeft + "[/color] turn(s). ";
        mode = "pattern"
        en = "Thanks to eating food, this character regains Health, Fatigue, Resolve and Initiative for [color=%positive%]<this.m.TurnsLeft>[/color] turn(s). "
        es = ""
    }
    // context: legend_pie_effect.q.getTooltip.title
    {
        en = "Stuffed"
        es = "Atiborrado"
    }
    // context: legend_pie_effect.q.getTooltip.title
    {
        en = "Overate"
        es = "Atracón"
    }
    // context: legend_pie_effect.q.getTooltip.ret.text
    {
        // text = "On self, will recovers fatigue by [color=%positive%]" + crate + "[/color] per turn for ten turns"
        mode = "pattern"
        en = "On self, will recovers fatigue by [color=%positive%]<crate>[/color] per turn for ten turns"
        es = ""
    }
    // context: legend_pie_effect.q.getTooltip.ret.text
    {
        // text = "On self, will increase [color=%positive%]" + rate + "[/color] Initiative for ten turns"
        mode = "pattern"
        en = "On self, will increase [color=%positive%]<rate>[/color] Initiative for ten turns"
        es = ""
    }
    // context: legend_pie_effect.q.getTooltip.ret.text
    {
        // text = "On self, will increase [color=%positive%]" + rate + "[/color] Melee Skill for ten turns"
        mode = "pattern"
        en = "On self, will increase [color=%positive%]<rate>[/color] Melee Skill for ten turns"
        es = ""
    }
    // context: legend_pie_effect.q.getTooltip.ret.text
    {
        // text = "On self, will increase [color=%positive%]" + rate + "[/color] Ranged Skill for ten turns"
        mode = "pattern"
        en = "On self, will increase [color=%positive%]<rate>[/color] Ranged Skill for ten turns"
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\effects\legend_porridge_effect.nut
    // context: legend_porridge_effect.q.getDescription
    {
        // return "Thanks to eating food, this character increase all combat attributes for [color=%positive%]" + this.m.TurnsLeft + "[/color] turn(s). ";
        mode = "pattern"
        en = "Thanks to eating food, this character increase all combat attributes for [color=%positive%]<this.m.TurnsLeft>[/color] turn(s). "
        es = ""
    }
    // context: legend_porridge_effect.q.getTooltip.ret.text
    {
        // text = "On self, will restore [color=%positive%]" + rate + "[/color] Health per turn for ten turns"
        mode = "pattern"
        en = "On self, will restore [color=%positive%]<rate>[/color] Health per turn for ten turns"
        es = ""
    }
    // context: legend_porridge_effect.q.getTooltip.ret.text
    {
        // text = "On self, recovers fatigue by [color=%positive%]" + rate + "[/color] per turn for ten turns"
        mode = "pattern"
        en = "On self, recovers fatigue by [color=%positive%]<rate>[/color] per turn for ten turns"
        es = ""
    }
    // context: legend_porridge_effect.q.getTooltip.ret.text
    {
        // text = "On self, will increase [color=%positive%]" + rate + "[/color] Skill for ten turns"
        mode = "pattern"
        en = "On self, will increase [color=%positive%]<rate>[/color] Skill for ten turns"
        es = ""
    }
    // context: legend_porridge_effect.q.getTooltip.ret.text
    {
        // text = "On self, will increase [color=%positive%]" + rate + "[/color] Defenses for ten turns"
        mode = "pattern"
        en = "On self, will increase [color=%positive%]<rate>[/color] Defenses for ten turns"
        es = ""
    }
    // context: legend_porridge_effect.q.getTooltip.ret.text
    {
        // text = "On self, will increase [color=%positive%]" + rate + "[/color] Resolve for ten turns"
        mode = "pattern"
        en = "On self, will increase [color=%positive%]<rate>[/color] Resolve for ten turns"
        es = ""
    }
    // context: legend_porridge_effect.q.getTooltip.ret.text
    {
        // text = "On self, will increase [color=%positive%]" + 2 * rate + "%[/color] Damage for ten turns"
        mode = "pattern"
        en = "On self, will increase [color=%positive%]<2*rate>%[/color] Damage for ten turns"
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\effects\legend_pudding_effect.nut
    // context: legend_pudding_effect.q.getDescription
    {
        // return "Thanks to eating food, this character regains Health, Resolve and Defenses for [color=%positive%]" + this.m.TurnsLeft + "[/color] turn(s). ";
        mode = "pattern"
        en = "Thanks to eating food, this character regains Health, Resolve and Defenses for [color=%positive%]<this.m.TurnsLeft>[/color] turn(s). "
        es = ""
    }
    // context: legend_pudding_effect.q.getTooltip.ret.text
    {
        // text = "On self, will restore [color=%positive%]" + crate + "[/color] Health per turn for ten turns"
        mode = "pattern"
        en = "On self, will restore [color=%positive%]<crate>[/color] Health per turn for ten turns"
        es = ""
    }
    // context: legend_pudding_effect.q.getTooltip.ret.text
    {
        // text = "On self, will increase [color=%positive%]" + rate + "[/color] Melee Defenses for ten turns"
        mode = "pattern"
        en = "On self, will increase [color=%positive%]<rate>[/color] Melee Defenses for ten turns"
        es = ""
    }
    // context: legend_pudding_effect.q.getTooltip.ret.text
    {
        // text = "On self, will increase [color=%positive%]" + rate + "[/color] Ranged Defenses for ten turns"
        mode = "pattern"
        en = "On self, will increase [color=%positive%]<rate>[/color] Ranged Defenses for ten turns"
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\effects\legend_return_favor_effect.nut
    // context: legend_return_favor_effect.q.onMissed.::Tactical.EventLog.log()
    {
        // ::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(actor) + " has stunned " + this.Const.UI.getColorizedEntityName(_attacker) + " for one turn");
        mode = "pattern"
        en = "<::Const.UI.getColorizedEntityName(actor)> has stunned <this.Const.UI.getColorizedEntityName(_attacker)> for one turn"
        es = ""
    }
    // context: legend_return_favor_effect.q.onMissed.::Tactical.EventLog.log()
    {
        // ::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(actor) + " has dazed " + this.Const.UI.getColorizedEntityName(_attacker) + " for one turn");
        mode = "pattern"
        en = "<::Const.UI.getColorizedEntityName(actor)> has dazed <this.Const.UI.getColorizedEntityName(_attacker)> for one turn"
        es = ""
    }
    // context: legend_return_favor_effect.q.onMissed.::Tactical.EventLog.log()
    {
        // ::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(actor) + " has staggered " + this.Const.UI.getColorizedEntityName(_attacker) + " for one turn");
        mode = "pattern"
        en = "<::Const.UI.getColorizedEntityName(actor)> has staggered <this.Const.UI.getColorizedEntityName(_attacker)> for one turn"
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\effects\legend_safeguarding_effect.nut
    // context: legend_safeguarding_effect.q.create.m.Description
    {
        en = "This character's guard is down while safeguarding"
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\effects\legend_skin_ghoul_blood_effect.nut
    // context: legend_skin_ghoul_blood_effect.q.getTooltip.ret.text
    {
        // text = "[color=%positive%]+ " + healthAdded + "[/color] this turn"
        mode = "pattern"
        en = "[color=%positive%]+ <healthAdded>[/color] this turn"
        es = ""
    }
    // context: legend_skin_ghoul_blood_effect.q.getTooltip.ret.text
    {
        en = "cure all fresh injuries"
        es = ""
    }
    // en = "<actor:str_tag> heals for <hp:int> points"
    // en base_es
    // FILE: mod_sellswords\hooks\skills\effects\legend_stollwurm_blood_effect.nut
    // context: legend_stollwurm_blood_effect.q.getDescription
    {
        en = "This character's blood is highly pressurized and burns upon prolonged exposure to air. Attackers who break skin or spattered with blood will find themselves unpleasantly surprised by the resultant spray."
        es = ""
    }
    // context: legend_stollwurm_blood_effect.q.getTooltip.text
    {
        en = "This character's blood burns with acid, damaging adjacent attackers whenever they deal hitpoint damage or receive hitpoint damage."
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\effects\legend_wine_tipsy_effect.nut
    // context: legend_wine_tipsy_effect.q.getDescription
    {
        // return "After imbibing wine, this character has [color=%positive%]+15%[/color] damage, damage reduction and  [color=%positive%]+30%[/color] Resolve. At the expense of [color=%negative%]-10%[/color] initiative and hitchance for [color=%negative%]" + this.m.TurnsLeft + "[/color] turn(s).";
        mode = "pattern"
        en = "After imbibing wine, this character has [color=%positive%]+15%[/color] damage, damage reduction and  [color=%positive%]+30%[/color] Resolve. At the expense of [color=%negative%]-10%[/color] initiative and hitchance for [color=%negative%]<this.m.TurnsLeft>[/color] turn(s)."
        es = ""
    }
    // context: legend_wine_tipsy_effect.q.getTooltip.text
    {
        en = "[color=%positive%]+15%[/color] Damage"
        es = ""
    }
    // context: legend_wine_tipsy_effect.q.getTooltip.text
    {
        en = "[color=%positive%]+15%[/color] Damage Reduction"
        es = ""
    }
    // context: legend_wine_tipsy_effect.q.getTooltip.text
    {
        en = "[color=%positive%]+30%[/color] Resolve"
        es = ""
    }
    // context: legend_wine_tipsy_effect.q.getTooltip.text
    {
        en = "[color=%negative%]-10%[/color] Melee Skill"
        es = "[color=%negative%]-10%[/color] de Habilidad cuerpo a cuerpo"
    }
    // context: legend_wine_tipsy_effect.q.getTooltip.text
    {
        en = "[color=%negative%]-10%[/color] Ranged Skill"
        es = "[color=%negative%]-10%[/color] de Habilidad a distancia"
    }
    // context: legend_wine_tipsy_effect.q.getTooltip.text
    {
        en = "[color=%negative%]-10%[/color] Initiative"
        es = "[color=%negative%]-10%[/color] de Iniciativa"
    }
    // FILE: mod_sellswords\hooks\skills\effects\legend_zombie_poison_effect.nut
    // context: legend_zombie_poison_effect.q.getTooltip.text
    {
        // text = "[color=%negative%]-" + 1 * remaining + "[/color] Action Points"
        mode = "pattern"
        en = "[color=%negative%]-<1*remaining>[/color] Action Points"
        es = ""
    }
    // context: legend_zombie_poison_effect.q.getTooltip.text
    {
        // text = "[color=%negative%]-" + 1 * remaining + "[/color] Vision"
        mode = "pattern"
        en = "[color=%negative%]-<1*remaining>[/color] Vision"
        es = ""
    }
    // context: legend_zombie_poison_effect.q.getTooltip.text
    {
        // text = "[color=%negative%]-" + seriouslevel * remaining + "[/color] Initiative"
        mode = "pattern"
        en = "[color=%negative%]-<seriouslevel*remaining>[/color] Initiative"
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\effects\lindwurm_potion_effect.nut
    // context: lindwurm_potion_effect.q.getTooltip.ret.push().text
    {
        en = "This character's blood burns with acid, damaging adjacent attackers whenever they deal hitpoint damage."
        es = ""
    }
    // context: lindwurm_potion_effect.q.getTooltip.ret.push().text
    {
        // text = "This character has the blood of Dragons coursing through them." + "\n[color=%positive%]+30[/color] Hitpoints." + "\n[color=%positive%]+30%[/color] additional damage with attacks."
        en = "This character has the blood of Dragons coursing through them.\n[color=%positive%]+30[/color] Hitpoints.\n[color=%positive%]+30%[/color] additional damage with attacks."
        es = ""
    }
    // context: lindwurm_potion_effect.q.getTooltip.ret.push().text
    {
        // text = "This character has the blood of Dragons coursing through them." + "\n[color=%positive%]+15[/color] Hitpoints." + "\n[color=%positive%]+15%[/color] additional damage with attacks."
        en = "This character has the blood of Dragons coursing through them.\n[color=%positive%]+15[/color] Hitpoints.\n[color=%positive%]+15%[/color] additional damage with attacks."
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\effects\nachzehrer_potion_effect.nut
    // context: nachzehrer_potion_effect.q.getDescription
    {
        en = "This character's body has mutated to regrow skin and muscle tissue much more quickly than normal and they gain the speed of nachzehrer. Deep injuries heal much faster than normal as a result. They also seem to have developed a hunger for fresh meat, but that's probably unrelated."
        es = ""
    }
    // context: nachzehrer_potion_effect.q.getTooltip.ret.push().text
    {
        // text = "Reduces the time it takes to heal from any injury by one day, down to a mininum of one day." + "\n[color=%positive%]+20[/color] Initiative."
        en = "Reduces the time it takes to heal from any injury by one day, down to a mininum of one day.\n[color=%positive%]+20[/color] Initiative."
        es = ""
    }
    // context: nachzehrer_potion_effect.q.getTooltip.ret.push().text
    {
        // text = "Reduces the time it takes to heal from any injury by one day, down to a mininum of one day." + "\n[color=%positive%]+10[/color] Initiative."
        en = "Reduces the time it takes to heal from any injury by one day, down to a mininum of one day.\n[color=%positive%]+10[/color] Initiative."
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\effects\necrosavant_potion_effect.nut
    // context: necrosavant_potion_effect.q.getTooltip.ret.push().text
    {
        // text = "Heal [color=%positive%]25%[/color] of hitpoint damage inflicted on adjacent enemies that have blood" + "\n[color=%positive%]+30[/color] Hitpoints." + "\n[color=%positive%]+10[/color] Melee Skill."
        en = "Heal [color=%positive%]25%[/color] of hitpoint damage inflicted on adjacent enemies that have blood\n[color=%positive%]+30[/color] Hitpoints.\n[color=%positive%]+10[/color] Melee Skill."
        es = ""
    }
    // context: necrosavant_potion_effect.q.getTooltip.ret.push().text
    {
        // text = "Heal [color=%positive%]15%[/color] of hitpoint damage inflicted on adjacent enemies that have blood" + "\n[color=%positive%]+10[/color] Hitpoints." + "\n[color=%positive%]+5[/color] Melee Skill."
        en = "Heal [color=%positive%]15%[/color] of hitpoint damage inflicted on adjacent enemies that have blood\n[color=%positive%]+10[/color] Hitpoints.\n[color=%positive%]+5[/color] Melee Skill."
        es = ""
    }
    // en = "<actor:str_tag> heals for <hp:int> points"
    // en base_es
    // FILE: mod_sellswords\hooks\skills\effects\net_effect.nut
    // context: net_effect.q.getTooltip.text
    {
        en = "[color=%negative%]Unable to move[/color]"
        es = "[color=%negative%]Incapaz de moverse[/color]"
    }
    // context: net_effect.q.getTooltip.text
    {
        // text = "[color=%negative%]-" + debuff + "%[/color] Melee Defense"
        mode = "pattern"
        en = "[color=%negative%]-<debuff>%[/color] Melee Defense"
        es = ""
    }
    // context: net_effect.q.getTooltip.text
    {
        // text = "[color=%negative%]-" + debuff + "%[/color] Ranged Defense"
        mode = "pattern"
        en = "[color=%negative%]-<debuff>%[/color] Ranged Defense"
        es = ""
    }
    // context: net_effect.q.getTooltip.text
    {
        // text = "[color=%negative%]-" + debuff + "%[/color] Initiative"
        mode = "pattern"
        en = "[color=%negative%]-<debuff>%[/color] Initiative"
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\effects\orc_berserker_potion_effect.nut
    // context: orc_berserker_potion_effect.q.create.m.Name
    {
        en = "Hyperactive Glands"
        es = "Glándulas hiperactivas"
    }
    // en = "This character gains two stacks of Rage each time they take hitpoint damage, and loses one stack at the end of each turn."
    // en base_es
    // FILE: mod_sellswords\hooks\skills\effects\orc_warlord_potion_effect.nut
    // context: orc_warlord_potion_effect.q.create.m.Name
    {
        en = "Improved Limbic System"
        es = "Sistema límbico mejorado"
    }
    // context: orc_warlord_potion_effect.q.getTooltip.ret.text
    {
        // text = "Using orc weapons no longer imposes additional fatigue costs" + "\n[color=%positive%]+10[/color] Fatigue."
        en = "Using orc weapons no longer imposes additional fatigue costs\n[color=%positive%]+10[/color] Fatigue."
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\effects\orc_warrior_potion_effect.nut
    // context: orc_warrior_potion_effect.q.getTooltip.ret.push().text
    {
        // text = "[color=%positive%]33%[/color] chance to resist the Dazed, Staggered, Stunned, Distracted, and Withered status effects" + "\n[color=%positive%]+20[/color] Hitpoints."
        en = "[color=%positive%]33%[/color] chance to resist the Dazed, Staggered, Stunned, Distracted, and Withered status effects\n[color=%positive%]+20[/color] Hitpoints."
        es = ""
    }
    // context: orc_warrior_potion_effect.q.getTooltip.ret.push().text
    {
        // text = "[color=%positive%]33%[/color] chance to resist the Dazed, Staggered, Stunned, Distracted, and Withered status effects" + "\n[color=%positive%]+10[/color] Hitpoints."
        en = "[color=%positive%]33%[/color] chance to resist the Dazed, Staggered, Stunned, Distracted, and Withered status effects\n[color=%positive%]+10[/color] Hitpoints."
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\effects\orc_young_potion_effect.nut
    // context: orc_young_potion_effect.q.create.m.Name
    {
        en = "Shock Absorbant Wrists"
        es = "Muñecas amortiguadoras"
    }
    // context: orc_young_potion_effect.q.getDescription
    {
        en = "This character's wrists have mutated in such a way that the they dampen the initial shock of opposing forces. In more practical terms, this lets them hit harder. They can also make some pretty outlandish shadow puppets."
        es = ""
    }
    // context: orc_young_potion_effect.q.getTooltip.ret.push().text
    {
        en = "Attacks do [color=%positive%]+20%[/color] additional damage"
        es = ""
    }
    // context: orc_young_potion_effect.q.getTooltip.ret.push().text
    {
        en = "Attacks do [color=%positive%]+10%[/color] additional damage"
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\effects\overwhelmed_effect.nut
    // context: overwhelmed_effect.q.getTooltip.ret.push().text
    {
        // text = "[color=%negative%]-" + this.m.Count * 3.75 + "%[/color] Melee Skill"
        mode = "pattern"
        en = "[color=%negative%]-<this.m.Count*3.75>%[/color] Melee Skill"
        es = ""
    }
    // context: overwhelmed_effect.q.getTooltip.ret.push().text
    {
        // text = "[color=%negative%]-" + this.m.Count * 3.75 + "%[/color] Ranged Skill"
        mode = "pattern"
        en = "[color=%negative%]-<this.m.Count*3.75>%[/color] Ranged Skill"
        es = ""
    }
    // context: overwhelmed_effect.q.getTooltip.ret.push().text
    {
        // text = "[color=%negative%]-" + this.m.Count * 5 + "%[/color] Melee Skill"
        mode = "pattern"
        en = "[color=%negative%]-<this.m.Count*5>%[/color] Melee Skill"
        es = ""
    }
    // context: overwhelmed_effect.q.getTooltip.ret.push().text
    {
        // text = "[color=%negative%]-" + this.m.Count * 5 + "%[/color] Ranged Skill"
        mode = "pattern"
        en = "[color=%negative%]-<this.m.Count*5>%[/color] Ranged Skill"
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\effects\schrat_potion_effect.nut
    // context: schrat_potion_effect.q.create.m.Name
    {
        en = "Schrat Symbiosis"
        es = "Simbiosis de schrat"
    }
    // context: schrat_potion_effect.q.getDescription
    {
        en = "With the proper concoction, and implanting the heart of schrat into the body, the test subject can form a symbiosis with the heart, gaining the abilities and properties of a Schrat."
        es = ""
    }
    // context: schrat_potion_effect.q.getTooltip.ret.text
    {
        en = "Greatly reduces any form of piercing damage, but you take 100% more burning damage."
        es = ""
    }
    // context: schrat_potion_effect.q.getTooltip.ret.push().text
    {
        en = "When taking damage more than or equal to 15% of your health, birth a minature schrat from your blood and surroundings to help you in combat."
        es = ""
    }
    // context: schrat_potion_effect.q.getTooltip.ret.push().text
    {
        en = "Immune to being knocked back or grabbed."
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\effects\serpent_potion_effect.nut
    // context: serpent_potion_effect.q.create.m.Name
    {
        en = "Venom Glands"
        es = "Glándulas de ponzoña"
    }
    // context: serpent_potion_effect.q.getDescription
    {
        en = "This character has developed venom glands that allow them to produce poison strong enough to kill any man. Sadly they do not have the fangs of a snake or spider to deliver this venom and have to resort using piercing or cutting weapons to apply it."
        es = ""
    }
    // context: serpent_potion_effect.q.getTooltip.ret.push().text
    {
        // text = "Piercing or cutting attacks poison the target with Redback venom." + "\n[color=%positive%]+30[/color] Initiative." + "\n[color=%positive%]+15[/color] Melee Skill."
        en = "Piercing or cutting attacks poison the target with Redback venom.\n[color=%positive%]+30[/color] Initiative.\n[color=%positive%]+15[/color] Melee Skill."
        es = ""
    }
    // context: serpent_potion_effect.q.getTooltip.ret.push().text
    {
        // text = "Piercing or cutting attacks poison the target." + "\n[color=%positive%]+15[/color] Initiative." + "\n[color=%positive%]+5[/color] Melee Skill."
        en = "Piercing or cutting attacks poison the target.\n[color=%positive%]+15[/color] Initiative.\n[color=%positive%]+5[/color] Melee Skill."
        es = ""
    }
    // en = "<actor:str_tag> is poisoned"
    // en base_es
    // FILE: mod_sellswords\hooks\skills\effects\shieldwall_effect.nut
    // en = "<description:str> For forming a sturdy shieldwall with allies nearby, the defense is increased further."
    // en base_es
    // context: shieldwall_effect.q.getTooltip.tooltip.push().text
    {
        // text = "[color=%positive%]+" + this.Math.floor(item.getMeleeDefense() * mult + bonus + proficiencyBonus) + "[/color] Melee Defense"
        mode = "pattern"
        en = "[color=%positive%]+<this.Math.floor(item.getMeleeDefense()*mult + bonus + proficiencyBonus)>[/color] Melee Defense"
        es = ""
    }
    // context: shieldwall_effect.q.getTooltip.tooltip.push().text
    {
        // text = "[color=%positive%]+" + this.Math.floor(item.getRangedDefense() * mult + bonus + proficiencyBonus) + "[/color] Ranged Defense"
        mode = "pattern"
        en = "[color=%positive%]+<this.Math.floor(item.getRangedDefense()*mult + bonus + proficiencyBonus)>[/color] Ranged Defense"
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\effects\skeleton_warrior_potion_effect.nut
    // context: skeleton_warrior_potion_effect.q.getTooltip.ret.text
    {
        // text = "Reduces the Fatigue cost of the \'Shieldwall\' skill by [color=%positive%]" + 100 * (1 - this.Const.Combat.WeaponSpecFatigueMult) + "%[/color]" + "\n[color=%positive%]+10[/color] Melee Defense." + "\n[color=%positive%]+10[/color] Fatigue."
        mode = "pattern"
        en = "Reduces the Fatigue cost of the 'Shieldwall' skill by [color=%positive%]<100*1-this.Const.Combat.WeaponSpecFatigueMult>%[/color]\n[color=%positive%]+10[/color] Melee Defense.\n[color=%positive%]+10[/color] Fatigue."
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\effects\staggered_effect.nut
    // en = "<actor:str_tag> shook off being staggered thanks to his unnatural physiology"
    // en base_es
    // FILE: mod_sellswords\hooks\skills\effects\stunned_effect.nut
    // context: stunned_effect.q.getTooltip.text
    {
        en = "[color=%negative%]-35%[/color] Melee Defense"
        es = ""
    }
    // context: stunned_effect.q.getTooltip.text
    {
        en = "[color=%negative%]-35%[/color] Ranged Defense"
        es = ""
    }
    // context: stunned_effect.q.onAdded.Tactical.EventLog.logEx()
    {
        // this.Tactical.EventLog.logEx(this.Const.UI.getColorizedEntityName(this.getContainer().getActor()) + " resists the Stun with " + steel.getName() + " and is Dazed instead.");
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(this.getContainer().getActor())> resists the Stun with <steel.getName()> and is Dazed instead."
        es = ""
    }
    // context: stunned_effect.q.onAdded.Tactical.EventLog.logEx()
    {
        // this.Tactical.EventLog.logEx(this.Const.UI.getColorizedEntityName(this.getContainer().getActor()) + " shakes off the stun but loses " + skill.getName());
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(this.getContainer().getActor())> shakes off the stun but loses <skill.getName()>"
        es = ""
    }
    // en = "<actor:str_tag> shook off being stunned thanks to his unnatural physiology"
    // en base_es
    // FILE: mod_sellswords\hooks\skills\effects\unhold_potion_effect.nut
    // context: unhold_potion_effect.q.getTooltip.ret.push().text
    {
        en = "Heals [color=%positive%]10[/color] Hitpoints each turn. Cannot heal if poisoned."
        es = ""
    }
    // context: unhold_potion_effect.q.getTooltip.ret.push().text
    {
        en = "Heals [color=%positive%]5[/color] Hitpoints each turn. Cannot heal if poisoned."
        es = ""
    }
    // context: unhold_potion_effect.q.getTooltip.ret.push().text
    {
        en = "Heals [color=%positive%]20[/color] head and body armor each turn.  Cannot heal if poisoned."
        es = ""
    }
    // context: unhold_potion_effect.q.onTurnStart.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(actor) + "\'s Hyperactive Cell Growth mutation regenerated " + health_added + " hitpoints");
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(actor)>'s Hyperactive Cell Growth mutation regenerated <health_added> hitpoints"
        es = ""
    }
    // context: unhold_potion_effect.q.onTurnStart.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(actor) + "\'s Hyperactive Cell Growth mutation regenerated " + head_added + " points of head armor");
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(actor)>'s Hyperactive Cell Growth mutation regenerated <head_added> points of head armor"
        es = ""
    }
    // context: unhold_potion_effect.q.onTurnStart.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(actor) + "\'s Hyperactive Cell Growth mutation regenerated " + body_added + " points of body armor");
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(actor)>'s Hyperactive Cell Growth mutation regenerated <body_added> points of body armor"
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\effects\wiederganger_potion_effect.nut
    // context: wiederganger_potion_effect.q.getTooltip.ret.text
    {
        // text = "The threshold to sustain injuries on getting hit is increased by [color=%positive%]33%[/color]." + "\n[color=%positive%]+10[/color] Hitpoints."
        en = "The threshold to sustain injuries on getting hit is increased by [color=%positive%]33%[/color].\n[color=%positive%]+10[/color] Hitpoints."
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\effects\withered_effect.nut
    // en = "<actor:str_tag> quickly recovered from withering thanks to his unnatural physiology"
    // en base_es
    // FILE: mod_sellswords\hooks\skills\legend_favoured_enemy_skill.nut
    // context: legend_favoured_enemy_skill.q.getTooltip.ret.push().text
    {
        en = "The perk point spent on this perk has been refunded."
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\perks\perk_adrenalin.nut
    // context: perk_adrenalin.q.onAdded.::MSU.isKindOf()
    {
        // if (!this.getContainer().hasSkill("perk.crirresistibleimpulse")&& ::MSU.isKindOf(this.getContainer().getActor(), "player") && !::MSU.isNull(this.getContainer().getActor().getBackground()))
        mode = "pattern"
        en = "<::MSU.isKindOf(this.getContainer, (, ), ., getActor, (, ), , , player)&&!::MSU.isNull(this.getContainer().getActor().getBackground())>"
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\perks\perk_legend_balance.nut
    // context: perk_legend_balance.q.getTooltip.tooltip.push().text
    {
        // text = "[color=%positive%]+" + bonus + "[/color] Melee Defense"
        mode = "pattern"
        en = "[color=%positive%]+<bonus>[/color] Melee Defense"
        es = ""
    }
    // context: perk_legend_balance.q.getTooltip.tooltip.push().text
    {
        // text = "[color=%positive%]+" + (10 - bonus) + "[/color] Ranged Defense"
        mode = "pattern"
        en = "[color=%positive%]+<10-bonus>[/color] Ranged Defense"
        es = ""
    }
    // context: perk_legend_balance.q.getTooltip.tooltip.push().text
    {
        // text = "[color=%negative%]-" + (10 - bonus - this.m.Minus) + "[/color] Ranged Defense"
        mode = "pattern"
        en = "[color=%negative%]-<10-bonus-this.m.Minus>[/color] Ranged Defense"
        es = ""
    }
    // context: perk_legend_balance.q.getTooltip.tooltip.push().text
    {
        en = "This character is not wearing any body armor and hence receives no bonus from this perk"
        es = "Este personaje no lleva armadura corporal y, por tanto, no recibe ninguna bonificación de esta ventaja"
    }
    // context: perk_legend_balance.q.getTooltip.tooltip.push().text
    {
        en = "This character's armor is too heavy or their Initiative is too low to receive any bonus from this perk"
        es = ""
    }
    // context: perk_legend_balance.q.getTooltip.tooltip.push().text
    {
        en = "The penalty to Initiative from built-up Fatigue is reduced by [color=%positive%]30%[/color]"
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\perks\perk_legend_barter_greed.nut
    // context: perk_legend_barter_greed.q.getTooltip.text
    {
        // text = "[color=%positive%]+" + this.Math.min(20, this.getBonus() * 0.0006) + "[/color] Melee Skill"
        mode = "pattern"
        en = "[color=%positive%]+<this.Math.min(20, this.getBonus()*0.0006)>[/color] Melee Skill"
        es = ""
    }
    // context: perk_legend_barter_greed.q.getTooltip.text
    {
        // text = "[color=%positive%]+" + this.Math.min(20, this.getBonus() * 0.0006) + "[/color] Ranged Skill"
        mode = "pattern"
        en = "[color=%positive%]+<this.Math.min(20, this.getBonus()*0.0006)>[/color] Ranged Skill"
        es = ""
    }
    // context: perk_legend_barter_greed.q.getTooltip.text
    {
        // text = "[color=%positive%]+" + this.Math.min(20, this.getBonus() * 0.0004) + "[/color] Melee Defense"
        mode = "pattern"
        en = "[color=%positive%]+<this.Math.min(20, this.getBonus()*0.0004)>[/color] Melee Defense"
        es = ""
    }
    // context: perk_legend_barter_greed.q.getTooltip.text
    {
        // text = "[color=%positive%]+" + this.Math.min(20, this.getBonus() * 0.0004) + "[/color] Ranged Defense"
        mode = "pattern"
        en = "[color=%positive%]+<this.Math.min(20, this.getBonus()*0.0004)>[/color] Ranged Defense"
        es = ""
    }
    // context: perk_legend_barter_greed.q.getTooltip.text
    {
        // text = "[color=%positive%]+" + this.Math.min(20, this.getBonus() * 0.0008) + "[/color] Resolve"
        mode = "pattern"
        en = "[color=%positive%]+<this.Math.min(20, this.getBonus()*0.0008)>[/color] Resolve"
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\perks\perk_legend_escape_artist.nut
    // en = "<actor:str_tag> breaks free (Chance: <chance:int>, Rolled: <rolled:int>)"
    // en base_es
    // en = "<actor:str_tag> fails to break free (Chance: <chance:int>, Rolled: <rolled:int>)"
    // en base_es
    // FILE: mod_sellswords\hooks\skills\perks\perk_legend_in_the_zone.nut
    // context: perk_legend_in_the_zone.q.getTooltip.tooltip.push().text
    {
        // text = "+[color=%positive%]" + crbonus + "%[/color] Melee Skill"
        mode = "pattern"
        en = "+[color=%positive%]<crbonus>%[/color] Melee Skill"
        es = ""
    }
    // context: perk_legend_in_the_zone.q.getTooltip.tooltip.push().text
    {
        // text = "+[color=%positive%]" + 0.5 * bonus + "%[/color] Melee Defense"
        mode = "pattern"
        en = "+[color=%positive%]<0.5*bonus>%[/color] Melee Defense"
        es = ""
    }
    // context: perk_legend_in_the_zone.q.getTooltip.tooltip.push().text
    {
        // text = "+[color=%positive%]" + bonus + "%[/color] Melee Damage"
        mode = "pattern"
        en = "+[color=%positive%]<bonus>%[/color] Melee Damage"
        es = ""
    }
    // context: perk_legend_in_the_zone.q.getTooltip.tooltip.push().text
    {
        en = "Melee Damage bonus [color=%negative%]halved[/color] due to not being engaged in melee"
        es = "Bonificación de daño cuerpo a cuerpo [color=%negative%]reducida a la mitad[/color] por no estar en combate cuerpo a cuerpo"
    }
    // FILE: mod_sellswords\hooks\skills\perks\perk_legend_last_stand.nut
    // context: perk_legend_last_stand.q.getTooltip.tooltip.push().text
    {
        // text = "Your melee and ranged defense are increased by [color=%positive%]" + bonus + "[/color]."
        mode = "pattern"
        en = "Your melee and ranged defense are increased by [color=%positive%]<bonus>[/color]."
        es = ""
    }
    // context: perk_legend_last_stand.q.getTooltip.tooltip.push().text
    {
        en = "Immune to the effects of fresh injuries, and not upset by health losses."
        es = "Inmune a los efectos de las heridas recientes; perder salud no le afecta."
    }
    // context: perk_legend_last_stand.q.getTooltip.tooltip.push().text
    {
        // text = "Action Points are increased by [color=%positive%]" + actionPoints + "[/color]."
        mode = "pattern"
        en = "Action Points are increased by [color=%positive%]<actionPoints>[/color]."
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\perks\perk_legend_lithe.nut
    // context: perk_legend_lithe.q.getTooltip.tooltip.push().text
    {
        // text = "Damage to hitpoints from attacks is reduced by [color=%positive%]" + (100-hpBonus) + "%[/color]"
        mode = "pattern"
        en = "Damage to hitpoints from attacks is reduced by [color=%positive%]<100-hpBonus>%[/color]"
        es = ""
    }
    // context: perk_legend_lithe.q.getTooltip.tooltip.push().text
    {
        // text = "Damage to armor from attacks is reduced by [color=%positive%]" + (100-armorBonus) + "%[/color]"
        mode = "pattern"
        en = "Damage to armor from attacks is reduced by [color=%positive%]<100-armorBonus>%[/color]"
        es = ""
    }
    // context: perk_legend_lithe.q.getTooltip.tooltip.push().text
    {
        en = "[color=%negative%]This character's body and head armor are too heavy to gain any benefit from being lithe[/color]"
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\perks\perk_legend_muscularity.nut
    // context: perk_legend_muscularity.q.getUnactivatedPerkTooltipHints.text
    {
        en = "Bonus damage based on current Hitpoints and equipped Weapon:"
        es = ""
    }
    // context: perk_legend_muscularity.q.getUnactivatedPerkTooltipHints
    {
        // text += "\n• At most [color=%positive%]" + this.getBonusDamage(mainhand, mainhand.getRangeMax(), 3) + "[/color] (3 AP or less)";
        mode = "pattern"
        en = "\n• At most [color=%positive%]<this.getBonusDamage(mainhand, mainhand.getRangeMax(), 3)>[/color] (3 AP or less)"
        es = ""
    }
    // context: perk_legend_muscularity.q.getUnactivatedPerkTooltipHints
    {
        // text += "\n• At most [color=%positive%]" + this.getBonusDamage(mainhand, mainhand.getRangeMax(), 4) + "[/color] (4 AP or less)";
        mode = "pattern"
        en = "\n• At most [color=%positive%]<this.getBonusDamage(mainhand, mainhand.getRangeMax(), 4)>[/color] (4 AP or less)"
        es = ""
    }
    // context: perk_legend_muscularity.q.getUnactivatedPerkTooltipHints
    {
        // text += "\n• At most [color=%positive%]" + this.getBonusDamage(mainhand, mainhand.getRangeMax(), 5) + "[/color] (5 AP or less)";
        mode = "pattern"
        en = "\n• At most [color=%positive%]<this.getBonusDamage(mainhand, mainhand.getRangeMax(), 5)>[/color] (5 AP or less)"
        es = ""
    }
    // context: perk_legend_muscularity.q.getUnactivatedPerkTooltipHints
    {
        // text += "\n• At least [color=%positive%]" + this.getBonusDamage(mainhand, mainhand.getRangeMax(), 6) + "[/color] (6 AP or more)";
        mode = "pattern"
        en = "\n• At least [color=%positive%]<this.getBonusDamage(mainhand, mainhand.getRangeMax(), 6)>[/color] (6 AP or more)"
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\perks\perk_legend_shields_up.nut
    // context: perk_legend_shields_up.q.onCombatStarted.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(ally) + " uses Shieldwall due to the Shields Up perk");
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(ally)> uses Shieldwall due to the Shields Up perk"
        es = ""
    }
    // context: perk_legend_shields_up.q.onCombatStarted.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(ally) + " uses Fortify due to the Shields Up perk");
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(ally)> uses Fortify due to the Shields Up perk"
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\racial\ghost_racial.nut
    // context: ghost_racial.q.create.m.Description
    {
        en = "This character doesn't have a corporeal form, making it extremely hard to land a hit."
        es = ""
    }
    // context: ghost_racial.q.getTooltip.text
    {
        en = "Is always [color=%positive%]Levitating[/color]"
        es = ""
    }
    // context: ghost_racial.q.getTooltip.text
    {
        en = "Immune to bleeding, poison and most types of injuries."
        es = "Inmune al sangrado, al veneno y a la mayoría de las heridas."
    }
    // context: ghost_racial.q.getTooltip.text
    {
        en = "Not effected by fatigue, but needs fatigue to equip items."
        es = "No le afecta la Fatiga, pero necesita Fatiga para equipar objetos."
    }
    // context: ghost_racial.q.getTooltip.text
    {
        en = "Not affected by morale or allies fleeing and dying."
        es = ""
    }
    // context: ghost_racial.q.getTooltip.text
    {
        en = "Experience is gained at 50% normal rate."
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\racial\legend_mummy_racial.nut
    // context: legend_mummy_racial.q.create.m.Name
    {
        en = "Curse of the Mummy"
        es = "Maldición de la momia"
    }
    // context: legend_mummy_racial.q.create.m.Description
    {
        en = "Curse the attacker upon death, making them recieve 10% more damage from all sources."
        es = ""
    }
    // context: legend_mummy_racial.q.getTooltip.text
    {
        en = "Curse the attacker on death"
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\racial\skeleton_racial.nut
    // en = "Resistant to Ranged Attacks"
    // en base_es
    // context: skeleton_racial.q.create.m.Description
    {
        en = "Ranged, Slashing and Piercing attacks are not very effective against this character."
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\racial\vampire_racial.nut
    // context: vampire_racial.q.create.m.Name
    {
        en = "Bloodthirsty Curse"
        es = "Maldición sanguinaria"
    }
    // context: vampire_racial.q.create.m.Description
    {
        en = "Strikes against enemy hitpoints restore your health by an amount equal to the damage dealt."
        es = ""
    }
    // context: vampire_racial.q.getTooltip.text
    {
        en = "Immune to bleeding, poison and stuns."
        es = ""
    }
    // context: vampire_racial.q.getTooltip.text
    {
        en = "Always has [color=%negative%]0%[/color] chance to survive being struck down."
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\special\double_grip.nut
    // context: double_grip.q.getTooltip.ret.push().text
    {
        // text = "+[color=%positive%]" + cof + "%[/color] Damage"
        mode = "pattern"
        en = "+[color=%positive%]<cof>%[/color] Damage"
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\traits\huge_trait.nut
    // context: huge_trait.q.getTooltip.tooltip.push().text
    {
        en = "Weapons with extra Fatigue build-up on skills have no penalty for this character"
        es = ""
    }
    // context: huge_trait.q.getTooltip.tooltip.push().text
    {
        en = "Weapons with extra Fatigue build-up on skills have this penalty reduced by [color=%positive%]-3[/color]"
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\traits\oath_of_fortification_trait.nut
    // context: oath_of_fortification_trait.q.getTooltip.tooltip.text
    {
        en = "The 'Shield Wall' shield skill has grants an additional [color=%positive%]+10[/color] Melee Defense and [color=%positive%]+10[/color] Ranged Defense."
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\traits\oath_of_honor_trait.nut
    // context: oath_of_honor_trait.q.getTooltip.tooltip.text
    {
        en = "Starts combat at Confident morale if permitted by mood. When you are at Confident morale, gain [color=%positive%]+20%[/color] resolve."
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\traits\oath_of_sacrifice_trait.nut
    // context: oath_of_sacrifice_trait.q.getTooltip.tooltip.text
    {
        en = "Is not paid any wage. And the threshold to sustain injuries on getting hit is increased by [color=%positive%]20%[/color]"
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\traits\oath_of_valor_trait.nut
    // context: oath_of_valor_trait.q.getTooltip.tooltip.text
    {
        en = "Will not flee in battle. while all attributes debuff cause by low morale will be [color=%positive%]halved[/color]"
        es = ""
    }
    // FILE: mod_sellswords\hooks\skills\traits\oath_of_wrath_trait.nut
    // context: oath_of_wrath_trait.q.getTooltip.tooltip.text
    {
        en = "[color=%negative%]-5[/color] Ranged Defense"
        es = "[color=%negative%]-5[/color] de Defensa a distancia"
    }
    // FILE: mod_sellswords\hooks\skills\traits\old_trait.nut
    // context: old_trait.q.getTooltip.ret.push().text
    {
        en = "[color=%negative%]-15%[/color] Melee Damage"
        es = ""
    }
    // FILE: mod_sellswords\hooks\ui\screens\tooltip\tooltip_events.nut
    // en = "Experience"
    // en base_es
    // context: tooltip_events.o.general_queryUIElementTooltipData.text
    {
        en = "Characters gain experience as they or their allies slay enemies in battles. If a character has accumulated sufficient experience, they'll level up and be able to increase attributes and pick a perk that grants a unique bonus.\n\nBeyond the 11th character level, main characters gain a perk every two levels, and supporting characters gain a perk every five levels."
        es = ""
    }
    // en = "Level"
    // en base_es
    // context: tooltip_events.o.general_queryUIElementTooltipData.text
    {
        en = "The character's level measures experience in battle. Characters rise in levels as they gain experience and are able to increase their attributes and gain perks that make them better at the mercenary profession.\n\nBeyond the 11th character level, main characters gain a perk every two levels, and supporting characters gain a perk every five levels."
        es = ""
    }
    // context: tooltip_events.o.general_queryUIElementTooltipData.text
    {
        en = "This character is currently in the fighting line. Click to toggle character into reserves status. (Hotkey 'S', 'A' and 'D' to cycle bros)"
        es = "Este personaje está en la línea de batalla. Haz clic para pasarlo a la reserva. (Teclas 'S', 'A' y 'D' para pasar de un hermano a otro)"
    }
    // context: tooltip_events.o.general_queryUIElementTooltipData.text
    {
        en = "This character is currently in reserves. Click to toggle character into the fighting line. While in reserves, character will eat and drink more supplies, and only participate in combat if company is under attack. (Hotkey 'S', 'A' and 'D' to cycle bros)"
        es = "Este personaje está en la reserva. Haz clic para pasarlo a la línea de batalla. Mientras esté en la reserva, el personaje consumirá más provisiones y solo participará en combate si atacan a la compañía. (Teclas 'S', 'A' y 'D' para pasar de un hermano a otro)"
    }
    // en = "Arena"
    // en = "The arena offers an opportunity to earn gold and fame in fights that are to the death, and in front of crowds that cheer for the most gruesome manner in which lives are dispatched."
    // en base_es
    // en = "No more matches take place here today. Come back tomorrow!"
    // en base_es
    // en = "You cannot fight in the arena while contracted to do other work"
    // en base_es
    // en = "You need at least 5 empty inventory slots to fight in the ongoing tournament"
    // en base_es
    // en = "You need at least 3 empty inventory slots to fight in the arena"
    // en base_es
    // context: tooltip_events.o.general_queryUIElementTooltipData.ret.push().text
    {
        // text = "Available fights: " + availableArenaFights + "/" + maximumFights
        mode = "pattern"
        en = "Available fights: <availableArenaFights>/<maximumFights>"
        es = ""
    }
    // context: tooltip_events.o.general_queryUIElementTooltipData.fightTimerTooltip.text
    {
        en = "New fight in "
        es = ""
    }
    // context: tooltip_events.o.general_queryUIElementTooltipData
    {
        // fightTimerTooltip.text += arenaBuilding.getDaysUntilNextFight() + " day";
        mode = "pattern"
        en = "<arenaBuilding.getDaysUntilNextFight()> day"
        es = ""
    }
    // context: tooltip_events.o.general_queryUIElementTooltipData
    {
        en = "s"
        es = ""
    }
    // context: tooltip_events.o.general_queryUIElementTooltipData
    {
        en = " and "
        es = ""
    }
    // context: tooltip_events.o.general_queryUIElementTooltipData
    {
        // fightTimerTooltip.text += arenaBuilding.getHoursUntilNextFight() + " hours";
        mode = "pattern"
        en = "<arenaBuilding.getHoursUntilNextFight()> hours"
        es = ""
    }
    // FILE: scripts\!mods_preload\mod_sellswords.nut
    // context: ::Mod_Sellswords.Name
    {
        en = "Sellswords Updated"
        es = "Sellswords Updated"
    }
    // en = "Student"
    // en base_es
    // en = "General"
    // en base_es
    // context: ::Mod_Sellswords.HooksMod.queue().settingSellswordsEnable.page.addEnumSetting()
    {
        en = "Enabled until destroyed"
        es = ""
    }
    // context: ::Mod_Sellswords.HooksMod.queue().settingSellswordsEnable.page.addEnumSetting()
    {
        en = "Enabled"
        es = "Activado"
    }
    // context: ::Mod_Sellswords.HooksMod.queue().settingSellswordsEnable.page.addEnumSetting()
    {
        en = "Disabled"
        es = "Desactivado"
    }
    // context: ::Mod_Sellswords.HooksMod.queue().settingSellswordsEnable.page.addEnumSetting()
    {
        en = "Enable hostile Sellswords"
        es = ""
    }
    // context: ::Mod_Sellswords.HooksMod.queue().settingSellswordsEnable.page.addEnumSetting()
    {
        en = "Enabled - there will be roaming groups of hostile Sellsword companies,\n\nEnabled until destroyed - there will be roaming groups of hostile Sellsword companies, but these parties will stop spawning once you defeat the Legendary Company Tower location,\n\nDisabled - standard non-hostile mercenary parties will spawn."
        es = ""
    }
    // context: ::Mod_Sellswords.HooksMod.queue().settingSellswordStrengthMultiplier.page.addRangeSetting()
    {
        en = "Sellsword Strength Multiplier %"
        es = ""
    }
    // context: ::Mod_Sellswords.HooksMod.queue().settingSellswordStrengthMultiplier.page.addRangeSetting()
    {
        en = "Affects the CR rating of the hostile SS faction, only affects new spawns, not existing parties."
        es = ""
    }
    // context: ::Mod_Sellswords.HooksMod.queue().settingEnableHostileSequences.page.addBooleanSetting()
    {
        en = "Enable Hostile Sequences"
        es = ""
    }
    // context: ::Mod_Sellswords.HooksMod.queue().settingEnableHostileSequences.page.addBooleanSetting()
    {
        en = "When enabled, enemies have a low chance to roll with Sequences. If they do, then they also have a chance to drop whichever one they obtain."
        es = ""
    }
    // context: ::Mod_Sellswords.HooksMod.queue().settingSellswordsPerk.page.addEnumSetting()
    {
        en = "Back to Basics"
        es = "Volver a lo básico"
    }
    // en = "Backstabber"
    // en base_es
    // context: ::Mod_Sellswords.HooksMod.queue().settingSellswordsPerk.page.addEnumSetting()
    {
        en = "Berserker"
        es = "Berserker"
    }
    // en = "Dodge"
    // en base_es
    // context: ::Mod_Sellswords.HooksMod.queue().settingSellswordsPerk.page.addEnumSetting()
    {
        en = "Escape Artist"
        es = "Escapista"
    }
    // en = "Footwork"
    // en base_es
    // en = "Fortified Mind"
    // en base_es
    // context: ::Mod_Sellswords.HooksMod.queue().settingSellswordsPerk.page.addEnumSetting()
    {
        en = "Mind Over Body"
        es = ""
    }
    // en = "Nine Lives"
    // en base_es
    // en = "Pathfinder"
    // en base_es
    // en = "Quick Hands"
    // en base_es
    // en = "Rotation"
    // en base_es
    // en = "Steel Brow"
    // en base_es
    // context: ::Mod_Sellswords.HooksMod.queue().settingSellswordsPerk.page.addEnumSetting()
    {
        en = "Thrives in Chaos"
        es = ""
    }
    // en = "Underdog"
    // en base_es
    // context: ::Mod_Sellswords.HooksMod.queue().settingSellswordsPerk.page.addEnumSetting()
    {
        en = "Sellsword Scenario Perk"
        es = ""
    }
    // context: ::Mod_Sellswords.HooksMod.queue().settingSellswordsPerk.page.addEnumSetting()
    {
        en = "Choose a company perk to be added when you recruit a bro for the Sellswords Scenario.\n\nStudent by default."
        es = ""
    }
    // FILE: scripts\ai\tactical\behaviors\ai_spawn_ghost_fragment.nut
    // context: ai_spawn_ghost_fragment.::inherit().onExecute.fragment.setName()
    {
        // fragment.setName(_entity.getName() + "\'s Fragment");
        mode = "pattern"
        en = "<_entity.getName()>'s Fragment"
        es = ""
    }
    // FILE: scripts\contracts\contracts\destroy_rebellions_contract.nut
    // context: destroy_rebellions_contract.create.m.Name
    {
        en = "Destroy Rebellions"
        es = "Destruye las rebeliones"
    }
    // context: destroy_rebellions_contract.create.m.DescriptionTemplates
    {
        // "Tensions rise in %s. A formidable rebel leader has emerged, spreading chaos and defiance in his wake.",
        mode = "pattern"
        en = "Tensions rise in %s. A formidable rebel leader has emerged, spreading chaos and defiance in his wake."
        es = ""
    }
    // context: destroy_rebellions_contract.create.m.DescriptionTemplates
    {
        // "From the heart of %s emerges a rebel leader, determined to overthrow the existing order and claim power.",
        mode = "pattern"
        en = "From the heart of %s emerges a rebel leader, determined to overthrow the existing order and claim power."
        es = ""
    }
    // context: destroy_rebellions_contract.create.m.DescriptionTemplates
    {
        // "Behold, the rise of a rebel leader in %s, his defiance unmatched, his cause unstoppable!",
        mode = "pattern"
        en = "Behold, the rise of a rebel leader in %s, his defiance unmatched, his cause unstoppable!"
        es = ""
    }
    // context: destroy_rebellions_contract.create.m.DescriptionTemplates
    {
        // "The streets of %s are ablaze with rebellion, led by a fierce leader whose resolve is unchallenged and strength unmatched!",
        mode = "pattern"
        en = "The streets of %s are ablaze with rebellion, led by a fierce leader whose resolve is unchallenged and strength unmatched!"
        es = ""
    }
    // context: destroy_rebellions_contract.create.m.DescriptionTemplates
    {
        // "The oppressed people of %s rally under the banner of their new leader, a rebel of unmatched determination.",
        mode = "pattern"
        en = "The oppressed people of %s rally under the banner of their new leader, a rebel of unmatched determination."
        es = ""
    }
    // context: destroy_rebellions_contract.create.m.DescriptionTemplates
    {
        // "A powerful rebel leader rises in %s, his rule marked by defiance and the promise of change."
        mode = "pattern"
        en = "A powerful rebel leader rises in %s, his rule marked by defiance and the promise of change."
        es = ""
    }
    // en = "Offer"
    // context: destroy_rebellions_contract.createStates.m.States.push().start.Contract.m.BulletpointsObjectives
    {
        en = "Beat down the uprising of the rebellions at %townname% and its outskirts"
        es = ""
    }
    // context: destroy_rebellions_contract.createStates.m.States.push().end.party.f.spawnEntity()
    {
        en = "Rebellions"
        es = ""
    }
    // context: destroy_rebellions_contract.createStates.m.States.push().end.party.setDescription()
    {
        en = "A group of outlaws, trying to overthrow the noble house."
        es = ""
    }
    // en = "Running"
    // en = "Militia1"
    // en = "Return to <home:str>"
    // en base_es
    // en = "Failure1"
    // en = "Negotiations"
    // en base_es
    // context: destroy_rebellions_contract.createScreens.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_63.png[/img]{%employer%'s sitting in his chair with pursed lips. He's twirling a dagger, the tip gouging a divot into his desk, and the air is more tense than usual. You're blocked from getting anywhere near him and his underlings by large iron bars that have descended from the ceiling. They converse among themselves, nodding occasionally, before handing a servant a scroll. You watch as the servant rushes to you. He hands it over and then recites its contents from memory.%SPEECH_ON%A large group of rebels is assembling to take over %townname%. A savage so strong and vicious that he threatens to lead a bandit horde. After which, I suspect the leader of them will want to expand on his realm. Considerable crowns are available for the man or men who can crush this band of upstarts.%SPEECH_OFF%}"
        es = ""
    }
    // en = "\x7bWhat is %townname% prepared to pay for their safety? | This should be worth a good amount of crowns to you, right?\x7d"
    // en base_es
    // en = "Negotiation"
    // en = "\x7bI'm afraid you're on your own. | We have more important matters to settle. | I wish you luck, but we'll not be part of this.\x7d"
    // en base_es
    // en = "Near %townname%"
    // en base_es
    // context: destroy_rebellions_contract.createScreens.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_36.png[/img]The rebellions are in sight! Prepare for battle and protect the town!"
        es = ""
    }
    // en = "To arms!"
    // en base_es
    // context: destroy_rebellions_contract.createScreens.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_22.png[/img]{The fighting is over and the men idle in a welcome respite. %employer% will be waiting for you back in town. | With the battle over, you survey the corpses littering the field. It is a gruesome sight, yet for some reason, it fills you with joy. The ghastly hills of dead only remind you of the bastards you've yet to rid this horrid world of. People like %employer% should come and see it, but he won't, so you'll have to go and see him instead. | Flesh and bone are scattered across the field, hardly discernible from one owner to the next. Black buzzards cycle overhead, halos of chevron shadows rippling over the dead, the birds waiting for the mourners to clear out. %randombrother% comes to your side and asks if they should start the return trip to %employer%. You leave the sight of the battlefield behind and nod. | A peaceful sort of ruin is made of the dead. Like it was their natural state, stiffened and at a permanent loss, and their whole life was but a fleeting fit of an accident finally come to an end. %randombrother% comes up and asks if you're alright. You're not sure, to be honest, and simply answer that it is time to go see %employer%. | Misshapen men and crooked corpses litter the ground, for battle gives the dead no sovereignty over how one comes to a final rest. The bodiless heads look at most peace, for in battle no man or beast has time to truly hack a neck away, it only comes by the quickest and sharpest of blade swings. A part of you hopes to go with such instant finality, but another part hopes you get the chance to take your killer down with you.\n\n %randombrother% comes to your side and asks for orders. You turn away from the field and tell the %companyname% to get ready to return to %employer%.}"
        es = ""
    }
    // en = "We head back to the townhall!"
    // en base_es
    // en = "[img]gfx/ui/events/event_30.png[/img]Smoke fills the air, smoke and the caustic smell of burning wood, burning livelihoods. %townname%'s folk put all their hopes into hiring the %companyname%, a fatal mistake."
    // en base_es
    // en = "That didn't go as planned..."
    // en base_es
    // en = "At %townname%"
    // en base_es
    // context: destroy_rebellions_contract.createScreens.m.Screens.push().Text
    {
        // Text = "[img]gfx/ui/events/event_78.png[/img]{A troop of noble soldiers arrives. Their leading knight tips his helmet.%SPEECH_ON%When they told me to come out this way to aide a sellsword, I said they can go shit that command out their arse. But you know what convinced me? Knowing it was the %companyname%. You\'ve reputation, and I\'ve men to spare for this fight.%SPEECH_OFF%Judging by their equipment, they\'d be best used as a screening force to perhaps draw away elements of the oncoming enemy force. That, or perhaps it\'d be best to just fold them into the company, bolstering your ranks where you\'re already strongest.\n[color=" + this.Const.UI.Color.NegativeValue + "][u]Warning:[/u] [/color]Make sure the sum of your fighting roster and allies is less than 27, or the game will crash.}",
        mode = "pattern"
        en = "[img]gfx/ui/events/event_78.png[/img]{A troop of noble soldiers arrives. Their leading knight tips his helmet.%SPEECH_ON%When they told me to come out this way to aide a sellsword, I said they can go shit that command out their arse. But you know what convinced me? Knowing it was the %companyname%. You've reputation, and I've men to spare for this fight.%SPEECH_OFF%Judging by their equipment, they'd be best used as a screening force to perhaps draw away elements of the oncoming enemy force. That, or perhaps it'd be best to just fold them into the company, bolstering your ranks where you're already strongest.\n[color=<this.Const.UI.Color.NegativeValue>][u]Warning:[/u] [/color]Make sure the sum of your fighting roster and allies is less than 27, or the game will crash.}"
        es = ""
    }
    // context: destroy_rebellions_contract.createScreens.m.Screens.push().Options.Text
    {
        en = "A typical standing army will easily handle it."
        es = ""
    }
    // context: destroy_rebellions_contract.createScreens.m.Screens.push().Options.Text
    {
        en = "Ranged fire support will provide overwhelming combat power."
        es = ""
    }
    // context: destroy_rebellions_contract.createScreens.m.Screens.push().Options.Text
    {
        en = "Those strongest soldiers will help us break through their frontline."
        es = ""
    }
    // context: destroy_rebellions_contract.createScreens.m.Screens.push().Options.Text
    {
        en = "Bodyguards are enough."
        es = ""
    }
    // en = "On your return..."
    // en base_es
    // context: destroy_rebellions_contract.createScreens.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_04.png[/img]{You return to %employer% looking rightfully smug.%SPEECH_ON%Work's done.%SPEECH_OFF%He nods, tipping a goblet of wine but not necessarily offering it.%SPEECH_ON%Yes. The town is eternally grateful for your help. They are also... monetarily grateful.%SPEECH_OFF%The man gestures toward the corner of the room. You see a satchel of crowns there.%SPEECH_ON%%reward% crowns, just as we agreed. Thanks again, sellsword.%SPEECH_OFF% | %employer% welcomes your return with a glass of wine.%SPEECH_ON%Drink up, sellsword, you've earned it.%SPEECH_OFF%It tastes... particular. Haughty, if that could be a flavor. Your employer swings around his desk, taking a gleefully happy seat.%SPEECH_ON%You managed to protect the town just as you promised! I am most impressed.%SPEECH_OFF%He nods, tipping his goblet toward a wooden chest.%SPEECH_ON%MOST impressed.%SPEECH_OFF%You open the chest to find a bevy of golden crowns. | %employer% welcomes you into his room.%SPEECH_ON%I watched from my window, you know? Saw it all. Well, most of it. The good parts, I suppose.%SPEECH_OFF%You raise an eyebrow.%SPEECH_ON%Oh, don't give me that look. I don't feel bad for enjoying what I saw. We're alive, right? Us, the good guys.%SPEECH_OFF%The other eyebrow goes up.%SPEECH_ON%Well... anyway, your payment, as promised.%SPEECH_OFF%The man hands over a chest of %reward% crowns. | When you return to %employer%, you find his room almost packed up, everything ready to move and go. You raise a bit of humorous concern.%SPEECH_ON%Getting ready to go somewhere?%SPEECH_OFF%The man's settled into his chair.%SPEECH_ON%I had my doubts, sellsword. Can you blame me? For what it's worth, you shouldn't doubt my ability to pay.%SPEECH_OFF%He gestures across his desk. On the corner is a satchel, lumpy and bulbous with coins.%SPEECH_ON%%reward% crowns, as promised.%SPEECH_OFF% | %employer% rises from his chair when you enter. He bows, somewhat incredulously, but also earnestly. He tips his head toward the window where the din of happy peasants murmurs.%SPEECH_ON%You hear that? You've earned that, mercenary. The people here love you now.%SPEECH_OFF%You nod, but the love of the common man is not what brought you here.%SPEECH_ON%What else have I earned?%SPEECH_OFF%%employer% smiles.%SPEECH_ON%A man on point. I bet that's what gives you your... edge. Of course, you've also earned this.%SPEECH_OFF%He heaves a wooden chest onto his desk and unlatches it. The shine of gold crowns warms your heart. | %employer%'s staring out his window when you enter. He's almost in a dream state, head bent low to his hand. You interrupt his thoughts.%SPEECH_ON%Thinking of me?%SPEECH_OFF%The man chuckles and playfully clutches his chest.%SPEECH_ON%You are truly the man of my dreams, mercenary.%SPEECH_OFF%He crosses the room and takes a chest from the bookshelf. He unlatches it as he sets it on the table. A glorious pile of gold crowns stares you in the face. %employer% grins.%SPEECH_ON%Now who is dreaming?%SPEECH_OFF% | %employer%'s at his desk when you enter.%SPEECH_ON%I saw a good deal of it. The killing, the dying.%SPEECH_OFF%You take a seat.%SPEECH_ON%Hope you enjoyed the show. Viewing ain't free, though.%SPEECH_OFF%The man nods, taking a satchel and handing it over.%SPEECH_ON%I'd pay for an encore, but I'm not sure %townname% wants that.%SPEECH_OFF%}"
        es = ""
    }
    // en = "\x7bThe %companyname% will make good use of this. | Payment for a hard day's work.\x7d"
    // en base_es
    // context: destroy_rebellions_contract.createScreens.m.Screens.push().Options.getResult.World.FactionManager.getFaction(this.Contract.getFaction()).addPlayerRelation()
    {
        // this.World.FactionManager.getFaction(this.Contract.getFaction()).addPlayerRelation(this.Const.World.Assets.RelationNobleContractSuccess, "Defended " + this.Flags.get("ObjectiveName") + " against rebellions");
        mode = "pattern"
        en = "Defended <this.Flags.get(ObjectiveName)> against rebellions"
        es = ""
    }
    // en = "You gain <v:val_tag> Crowns"
    // en base_es
    // context: destroy_rebellions_contract.createScreens.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_30.png[/img]{%employer% welcomes your return with a point out his window.%SPEECH_ON%You see that? There, in the distance.%SPEECH_OFF%You join his side. He asks.%SPEECH_ON%What is it that you see?%SPEECH_OFF%There's smoke on the horizon. You let him know that's what you see.%SPEECH_ON%Right, smoke. I didn't hire you to let the brigands make smoke, understand? Of course... most of the town is still upright...%SPEECH_OFF%He heaves a satchel into your chest.%SPEECH_ON%Good work, sellsword. Just... not good enough.%SPEECH_OFF% | You return to %employer%, who looks a mix of happy and sad, somewhere between drunk and sober. This is not the look you want to see.%SPEECH_ON%You did well, sellsword. Word has it you laid those brigands utterly flat. Word also has it that they burned parts of our outskirts.%SPEECH_OFF%You nod. No point in lying about what can't be hidden.%SPEECH_ON%You'll be getting paid, but you have to understand that it takes money to rebuild those areas. Obviously, the crowns for that will be coming out of your pay...%SPEECH_OFF% | %employer%'s slouched in his seat when you return.%SPEECH_ON%Most in %townname% are happy, but a few are not. Can you guess which ones aren't?%SPEECH_OFF%The brigands did manage to destroy a few parts of the outskirts, but this was a rhetorical question.%SPEECH_ON%I need funds to help rebuild the territories those marauders managed to get their hands on. I'm sure you understand, then, why you'll be receiving less pay...%SPEECH_OFF%You shrug. It is what it is. | %employer%'s at his bookshelf. He takes a book, spinning around and opening it all in one move. He lays it across his table.%SPEECH_ON%There's numbers there. I'm sure you can't read them, but here's what they say: the brigands managed to destroy parts of this town, and now I need crowns to help rebuild. Unfortunately, I don't have that many crowns on hand to do this. I'm sure you understand this predicament.%SPEECH_OFF%You nod and state the obvious.%SPEECH_ON%It's coming out of my pay.%SPEECH_OFF%The man nods and slides an open hand across his desk, drawing your attention to a satchel. There's no point in arguing about pay. You take the sack and make your leave.}"
        es = ""
    }
    // en = "\x7bThat's just half of what we agreed to! | It is what it is...\x7d"
    // en base_es
    // context: destroy_rebellions_contract.createScreens.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_30.png[/img]{When you enter %employer%'s room, he tells you to close the door behind you. Just as the latch clicks, he slams you with a stream of obscenities that you couldn't hope to keep track of. Calming down, his voice - and language - return to some level of normalcy.%SPEECH_ON%Every bit of our outskirts was destroyed. What exactly did you think I was paying you for? Get out of here.%SPEECH_OFF% | %employer% is slamming back goblets of wine when you enter. There's the din of angry peasants squalling outside his window.%SPEECH_ON%Hear that? They'll have my head if I pay you, sellsword. You had one job, one job! Protect this town. And you couldn't do it. So now you can do one thing for free: get the hell out of my sight.%SPEECH_OFF% | %employer% clasps his hands over his desk.%SPEECH_ON%What exactly are you expecting to get here? I'm surprised you returned at all. Half the town is on fire and the other half is already ash. I didn't hire you to produce smoke and desolation, sellsword. Get the hell out of here.%SPEECH_OFF% | When you return to %employer%, he's holding a mug of ale. His hand is shaking. His face is red.%SPEECH_ON%It's taking everything in me to not throw this in your face right now.%SPEECH_OFF%Just in case, he finishes the drink in one big gulp and slams it on his desk.%SPEECH_ON%This town expected you to protect them. Instead, the brigands swarmed the outskirts like they were taking a goddamn leisure trip! I'm not in the business of giving marauders a good time, sellsword. Get the farkin' hell out of here!%SPEECH_OFF%}"
        es = ""
    }
    // context: destroy_rebellions_contract.createScreens.m.Screens.push().Options.Text
    {
        en = "{We should have asked for more payment in advance... | Damnit!}"
        es = ""
    }
    // context: destroy_rebellions_contract.createScreens.m.Screens.push().Options.getResult.World.FactionManager.getFaction(this.Contract.getFaction()).addPlayerRelation()
    {
        // this.World.FactionManager.getFaction(this.Contract.getFaction()).addPlayerRelation(this.Const.World.Assets.RelationNobleContractFail, "Failed to defend " + this.Flags.get("ObjectiveName") + " against rebellions");
        mode = "pattern"
        en = "Failed to defend <this.Flags.get(ObjectiveName)> against rebellions"
        es = ""
    }
    // en = "reward"
    // FILE: scripts\contracts\contracts\explore_treasures_contract.nut
    // context: explore_treasures_contract.create.m.Name
    {
        en = "Recover Lost Treasures"
        es = "Recupera los tesoros perdidos"
    }
    // context: explore_treasures_contract.create.m.DescriptionTemplates
    {
        // "An ancient idol, sacred to %s, has been stolen. Its recovery promises untold rewards, including a famed item!",
        mode = "pattern"
        en = "An ancient idol, sacred to %s, has been stolen. Its recovery promises untold rewards, including a famed item!"
        es = ""
    }
    // context: explore_treasures_contract.create.m.DescriptionTemplates
    {
        en = "From the depths of an enemy camp comes a quest to retrieve a lost idol, with the promise of a famed item as your reward."
        es = ""
    }
    // context: explore_treasures_contract.create.m.DescriptionTemplates
    {
        en = "Behold, the call to recover a revered idol from an enemy camp, with a famed item waiting for the hero who succeeds!"
        es = ""
    }
    // context: explore_treasures_contract.create.m.DescriptionTemplates
    {
        // "The people of %s seek a champion to reclaim their sacred idol, offering a famed item as a reward for its return.",
        mode = "pattern"
        en = "The people of %s seek a champion to reclaim their sacred idol, offering a famed item as a reward for its return."
        es = ""
    }
    // context: explore_treasures_contract.create.m.DescriptionTemplates
    {
        en = "A revered idol, lost to the ages, must be recovered from an enemy camp. The reward: a famed item of great renown."
        es = ""
    }
    // context: explore_treasures_contract.create.m.DescriptionTemplates
    {
        // "An ancient idol has been taken from %s, and its recovery will be handsomely rewarded with a famed item."
        mode = "pattern"
        en = "An ancient idol has been taken from %s, and its recovery will be handsomely rewarded with a famed item."
        es = ""
    }
    // context: explore_treasures_contract.createStates.m.States.push().start.Contract.m.BulletpointsObjectives
    {
        en = "Go and explore %location%, you'll get a famed %prizetype% called %prizename% as a bonus"
        es = ""
    }
    // context: explore_treasures_contract.createStates.m.States.push().onDestinationAttacked.p.CombatID
    {
        en = "BHattack"
        es = ""
    }
    // context: explore_treasures_contract.createScreens.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_92.png[/img]%employer% welcomes you and walks you toward the town's square. There's a group of peasants milling about, but when they see you coming, they shape up and start talking as though they'd been expecting you all day. They mostly talk in descriptors:\nTall as any man!\nArmour like you'd never seen before!\nSpears as sharp as a peddler's tongue!\n\nYou hold your hand up and ask what it is they are talking about.\n%employer% laughs.%SPEECH_ON%The men here say they saw something out in a spot by the name of %location%. Naturally, they weren't out there for no reason. They were looking for something called %item%, a relic dear to the town that was stolen by savages, and through it we pray for food and shelter.%SPEECH_OFF%One of the peasants speaks up.%SPEECH_ON%And we was lookin' fer it at his behest!%SPEECH_OFF%%employer% nods.%SPEECH_ON%Of course. And where they failed, perhaps you can succeed? Retrieve this relic for me and you'll be paid quite well for your services. Hmmmm, let's see. From the reports of the townsfolk, they saw a statue bearing %prizename% while they were scouting. I assume that will provide motivation enough for your assistance?%SPEECH_OFF%}"
        es = ""
    }
    // context: explore_treasures_contract.createScreens.m.Screens.push().Options.Text
    {
        en = "{Maybe it is. | What is %townname% prepared to pay for their idol back? | Let's talk money.}"
        es = ""
    }
    // en = "\x7bNot interested. | We have more important matters to settle. | I wish you luck, but we'll not be part of this.\x7d"
    // en base_es
    // en = "Approaching"
    // en = "As you approach..."
    // en base_es
    // context: explore_treasures_contract.createScreens.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_113.png[/img]{You've found the barbarian village and a series of cairns that lead toward it. The stones are stacked in the shapes of men, and at the top of each cairn rests a freshly hewn human head. %randombrother% nods.%SPEECH_ON%I wonder if they believe doing that gets them closer to their gods.%SPEECH_OFF%You suspect you have another way to get them closer to their gods: by killing them all. It's time to plan a way of attack. | You find the barbarian village and just to its outskirts lies a round stone in the snow. It's so large the entire company could lay foot-to-head and still not stretch across its middle. Runes have been carved into its outer rim, long divots that are caked with dried blood. In the center of the slab is a small square rise with a curve to hold the neck. %randombrother% spits.%SPEECH_ON%Looks like a sacrificial square, er, circle.%SPEECH_OFF%Looking around, you wonder aloud where they put the bodies. The sellsword shrugs.%SPEECH_ON%Dunno. Probably ate 'em.%SPEECH_OFF%It wouldn't surprise you if they did. You stare at the village and ponder attacking or waiting. | The barbarian village lies just a little ways away. It's a nomadic scene, tents surrounded by ad hoc smithy sites and tarped wagons for granaries. You get the feeling that they are not long for any particular part of the world. %randombrother% laughs.%SPEECH_ON%Look at that one. He's shittin'. What a fucker.%SPEECH_OFF%Indeed, one of the savages is squatting while talking to his fellow villagers. It is almost a metaphor in and of itself for catching the entire encampment with their pants down. | The village of savages is surprisingly not the hellscape you expected. Aside from the flayed corpse hanging upside down from a wooden holy totem, it looks like any other place with ordinary folks. Aside from the heavy set clothes and every individual carrying an axe or sword of some kind. All quite normal. There's a guy chopping a corpse's legs off and feeding them to pigs, but you'll see that just about anywhere. %randombrother% nods.%SPEECH_ON%Well, we're ready to attack. Just give the word, captain.%SPEECH_OFF% | You find the barbarian village squatting in the snowy wastes. It couldn't have been there long: it's mostly tents and the tops of them don't carry much snow. They must set up for a time then get back on the road, either to keep hunts fresh or to avoid the retribution of those they raid. What a shame they've failed to do the latter. You ready the company for action. | You find the village of savages. Though, from first glance, they look an ordinary sort. Men, women, children. There's a blacksmith, a tanner, a one-eyed guy making arrows, and a huge executioner disemboweling corpses and washing the offal scum on a donkey. That one. That one reminds you of why you're here. | You find the barbarian village. The savages are in the midst of some religious ritual. An elderly man with a tortoise shell necklace has his fist up the decapitated and shaved head. He's letting the blood run down his forearm where children take horsehair brushes and sweep up the 'paint' and go to run it against a wooden holy totem that stands a good ten feet high. The primitives watch and chant in a tongue totally foreign to you. %randombrother% whispers as though out of respect for the ritual moreso than fear of them hearing.%SPEECH_ON%Well. I say we go on down there and make an introduction, yeah?%SPEECH_OFF% | You find the barbarians moseying about their village. It's mostly tents and impromptu snow houses. Elderly women sit in a circle weaving baskets and younger women are making arrows while throwing glances at the burly men walking around. The men themselves pretend they don't care, but you know a peacock in action when you see it. There are also children hurrying to and fro this task or that. And just outside the village stand a series of wooden stakes impaling naked corpses from anus to mouth, and their chest cavities have been spread apart like butterfly wings and the insides draped down like loosened embroidering.%SPEECH_ON%Horrid.%SPEECH_OFF%%randombrother% says. You nod. It is, but that's why you're here.}"
        es = ""
    }
    // en = "Prepare to attack."
    // en base_es
    // context: explore_treasures_contract.createScreens.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_133.png[/img]{With the help of local bounty hunters, all damned enemies have been slain to the last. With the %item% in hand, you figure you might as well grab the %prizename%. %randombrother% goes and does it, carefully freeing the statue of the piece. Once the metal wriggles free, the man pauses, readied to get clobbered if the statue were to jump to life. Instead, nothing happens. He nervously laughs.%SPEECH_ON%E-easy-peasy!%SPEECH_OFF%As relief spreads over the men, you tell them to get ready to return to %employer%.}"
        es = ""
    }
    // en = "Farewell, king."
    // en base_es
    // en = "Near %townname%..."
    // en base_es
    // en = "[img]gfx/ui/events/event_04.png[/img]\x7b%employer% welcomes your entrance with applause.%SPEECH_ON%My scouts tracked your company to the north and to its, dare I say, inevitable success! Splendid work murdering those savages. Surely this will make them think twice about venturing down here again!%SPEECH_OFF%The man pays you what you're owed. | You enter %employer%'s room and find him slackened into his chair. He's watching a naked woman saunter from one side of the room to the other. Shaking his head, he talks to you while not taking his eyes from the show.%SPEECH_ON%My scouts have already told me of your doings. Said you put it to the barbarians like they'd done their wrongs against you personally. I like that. I like the lack of restraint. Wish more of my own men had it.%SPEECH_OFF%A servant, previously unseen, quickly marches across the room. He's got a red candle atop his head and a chest of crowns in his hands. You take your pay and leave the room as quick as you can. | You find %employer% and a group of armored men standing around a table. A barbarian's corpse is on it. The flesh is greyed, but the body's musculature and grit has not yet been decayed. They ask if you truly fought men of this sort. You cut to the chase and ask for your pay. %employer% claps and shows you off to the group.%SPEECH_ON%Gentlemen, this is the sort of man I want in my ranks! Unfearful and always focused.%SPEECH_OFF%One of the nobles spits and says something you don't hear. You ask him to speak up if he's something to say, but %employer% rushes forward, chest of crowns in hand, and sends you on your way. | Finding %employer% proves a little difficult, a hunt that ends in a seemingly abandoned barn. You see him standing before a dead barbarian, the corpse hanging from the rafters by his legs like a fisherman's haul. The body has been burned, mutilated, and all else. %employer% crouches and washes his hands in a bucket.%SPEECH_ON%I've to say, sellsword, you killing a whole number of these savages is most impressive. This one here lasted a good long while. Took to the pain like he was gonna pay it forward to me tenfold. But he never did. Did you?%SPEECH_OFF%The man gently slaps the barbarian's face and the chains clink as the body gently twists. %employer% nods.%SPEECH_ON%A servant outside will have your pay. A job well done, sellsword.%SPEECH_OFF% | You find %employer% and a group of men overseeing the defense of %townname%, no doubt preparing themselves for whatever attack may come next. Judging by the appearance of the men, their ambitions of survival will meet a reality far more cruel than they are ready for. But you keep that to yourself. %employer% thanks you for a job well done and pays you what is owed. | A few denizens of %townname% see your return with horrified confusion, mistaking you for the savages that they'd come to know. Windows are shuttered, doors slammed closed, children hurried away, and a few braver souls step out with pitchforks. %employer% hurries out of his abode and sets them straight, explaining you are the heroes of the tale, that you went north and annihilated the savages, burned their village, and scattered them to the wastes. Windows swing wide and doors creak open and the children return to their play. Just when you think order has returned, an old woman snarls.%SPEECH_ON%A sellsword is just a savage by another name!%SPEECH_OFF%Sighing, you tell %employer% to pay what is owed. | %employer% is studying a few scrolls. He's also penning notes into them and crossing others out. Looking up, he explains that he's putting you into the records as a 'hero who went to the wastes' and 'slaughtered the savages in a fashion most proper and southernly.' He asks you to remind him what your name is. You ask him to pay you what you're owed. | %employer% is in the company of a group of sobbing women. He's consoling them and when you enter he stands and points you out to them.%SPEECH_ON%Behold! The man who has slain those who murdered your husbands!%SPEECH_OFF%The women wail and clamber to you, one after the other, and you know what to do besides nod sternly and stoically. %employer% is the last of the crowd to find you, a chest of crowns in his arm and a wry smile on his lips. You take your pay and the man returns to the women.%SPEECH_ON%There there, fine ladies, the world will see a new dawn. Please, come with me. Does anyone want wine?%SPEECH_OFF% | %employer% welcomes you with open arms. You decline a hug and ask for your pay. He returns to his desk.%SPEECH_ON%I wasn't trying to hug you, sellsword.%SPEECH_OFF%He taps the chest rather despondently.%SPEECH_ON%But you did a good job slaughtering those savages. I've a number of scouts who reported it as a 'splendid time' you had out there. You've earned this.%SPEECH_OFF%He pushes the chest across the desk and you take it at arm's length, meeting a slight bit of resistance as he holds onto it. You hurriedly leave the room without looking at him again. | You have a hard time finding %employer%, eventually finding him halfway down a well shaft plugging a hole with a stone slab. He shouts up to you.%SPEECH_ON%Ah, the sellsword. Hoist me up, men!%SPEECH_OFF%A pulley system draws up the plank upon which he sits. He swings his legs off and rests them on the rim of the wellhead.%SPEECH_ON%Our mason was killed by a donkey so I thought I'd lend a hand myself. Nothing like a little dirty work to get a good man up in the morn'.%SPEECH_OFF%He slaps your chest with his glove, it leaves a powdered outline. He nods and fetches a servant to go get your pay.%SPEECH_ON%A job well done, sellsword. Very, very well done. Heh.%SPEECH_OFF%You don't humor him. | %employer% is found giving a speech to a crowd of peasants. He describes an unnamed force of southerners that headed north and annihilated the savage scum. At no point are you or the %companyname% named. When he's done, the mob of peons cheer and clap and flowers are thrown and a general state of festivity takes over. %employer% seeks you out and shakes your hand while pushing a chest of crowns toward you.%SPEECH_ON%I wish I could call you the hero to these fine folk, but mercenaries are not seen in the best of light.%SPEECH_OFF%You wrap your hands around the payment and lean forward.%SPEECH_ON%All I want is the pay. Have fun out there, %employer%.%SPEECH_OFF% | You find %employer% attending a funeral ceremony. They're burning a pyre weighed with three corpses and what may possibly be a fourth, smaller one. Possibly a whole family. %employer% says a few kind words and then sets the woodwork ablaze. A servant surprises you with a chest of crowns.%SPEECH_ON%%employer% does not wish to be bothered. Here is your pay, sellsword. Please count if you do not trust it is all there.%SPEECH_OFF%\x7d"
    // en base_es
    // en = "Crowns well deserved."
    // en base_es
    // en = "Procured an artifact important for the war effort"
    // en base_es
    // en = "You gain <v:val_tag> Crowns"
    // en base_es
    // en = "prizename"
    // en = "prizetype"
    // en = "location"
    // en = "item"
    // en = "direction"
    // FILE: scripts\contracts\contracts\purge_infection_contract.nut
    // context: purge_infection_contract.create.m.Name
    {
        en = "Purge Infection"
        es = "Purga la infección"
    }
    // context: purge_infection_contract.create.logDebug()
    {
        // this.logDebug("------raze_attached_location_contract getAttachedLocations's nunm: " + s.getAttachedLocations().len());
        mode = "pattern"
        en = "------raze_attached_location_contract getAttachedLocations's nunm: <s.getAttachedLocations().len()>"
        es = ""
    }
    // context: purge_infection_contract.create.m.DescriptionTemplates
    {
        // "The dead rise in %s, spreading fear and chaos. Purge the undead and restore peace to the town.",
        mode = "pattern"
        en = "The dead rise in %s, spreading fear and chaos. Purge the undead and restore peace to the town."
        es = ""
    }
    // context: purge_infection_contract.create.m.DescriptionTemplates
    {
        // "From the town of %s emerges a threat of the undead. Cleanse the area and reclaim the town.",
        mode = "pattern"
        en = "From the town of %s emerges a threat of the undead. Cleanse the area and reclaim the town."
        es = ""
    }
    // context: purge_infection_contract.create.m.DescriptionTemplates
    {
        // "Behold, the rise of the undead in %s. Your mission: to eradicate this unholy menace and bring safety.",
        mode = "pattern"
        en = "Behold, the rise of the undead in %s. Your mission: to eradicate this unholy menace and bring safety."
        es = ""
    }
    // context: purge_infection_contract.create.m.DescriptionTemplates
    {
        // "The streets of %s are overrun with the undead. A sellsword is needed to purge this blight and restore order.",
        mode = "pattern"
        en = "The streets of %s are overrun with the undead. A sellsword is needed to purge this blight and restore order."
        es = ""
    }
    // context: purge_infection_contract.create.m.DescriptionTemplates
    {
        // "The restless dead have emerged in %s, spreading terror. Rid the town of these horrors and bring peace.",
        mode = "pattern"
        en = "The restless dead have emerged in %s, spreading terror. Rid the town of these horrors and bring peace."
        es = ""
    }
    // context: purge_infection_contract.create.m.DescriptionTemplates
    {
        // "An undead horde threatens %s. Your task: to eliminate the undead and ensure the safety of its people."
        mode = "pattern"
        en = "An undead horde threatens %s. Your task: to eliminate the undead and ensure the safety of its people."
        es = ""
    }
    // context: purge_infection_contract.createStates.m.States.push().start.Contract.m.BulletpointsObjectives
    {
        // "Purge the scourge at " + this.Flags.get("DestinationName") + " near " + this.Flags.get("SettlementName"),
        mode = "pattern"
        en = "Purge the scourge at <this.Flags.get(DestinationName)> near <this.Flags.get(SettlementName)>"
        es = ""
    }
    // context: purge_infection_contract.createStates.m.States.push().start.Contract.m.BulletpointsObjectives
    {
        en = "Do not let any necromancers escape"
        es = ""
    }
    // en = "Done"
    // context: purge_infection_contract.createStates.m.States.push().onDestinationAttacked.p.CombatID
    {
        en = "PURGEEE"
        es = ""
    }
    // context: purge_infection_contract.createScreens.m.Screens.push().Text
    {
        // Text = "[img]gfx/ui/events/event_31.png[/img]{%employer% throws back his silken sleeves and cracks his knuckles.%SPEECH_ON%Just weeks ago, an extremely vile threat arose in the form of a plague. To our horror, my cabinet discovered that the plague was not merely an illness but a way of turning innocent townsfolk into undead creatures. The fallen have been resurrected en masse by a local clique of Necromancers.%SPEECH_OFF%You nod, as a sellsword is often hired to deal with difficult things. The man continues.%SPEECH_ON%Some of my men were sent to the town of %settlementname% for an investigation. The grain there had been tampered with, and without an influx of new food and a quarantine, the people of %settlementname% will all soon become infected. %noblehousename% is sorry for this, but we must do anything we can to prevent further harm to our House.\n\n What I need you to do is burn them all, especially those despicable necromancers, the puppeteers behind this insidious plot, along with any infected who continue to spread this plague. To end the assault by these monsters, I will also send along two experienced Paladins with you. These are strong men, experienced against the \'undead\', but unfortunately, two men won\'t be enough here. There\'ll be a large satchel of crowns waiting for you right here if you go there and help them. What do you say, hm?%SPEECH_OFF%}",
        mode = "pattern"
        en = "[img]gfx/ui/events/event_31.png[/img]{%employer% throws back his silken sleeves and cracks his knuckles.%SPEECH_ON%Just weeks ago, an extremely vile threat arose in the form of a plague. To our horror, my cabinet discovered that the plague was not merely an illness but a way of turning innocent townsfolk into undead creatures. The fallen have been resurrected en masse by a local clique of Necromancers.%SPEECH_OFF%You nod, as a sellsword is often hired to deal with difficult things. The man continues.%SPEECH_ON%Some of my men were sent to the town of %settlementname% for an investigation. The grain there had been tampered with, and without an influx of new food and a quarantine, the people of %settlementname% will all soon become infected. %noblehousename% is sorry for this, but we must do anything we can to prevent further harm to our House.\n\n What I need you to do is burn them all, especially those despicable necromancers, the puppeteers behind this insidious plot, along with any infected who continue to spread this plague. To end the assault by these monsters, I will also send along two experienced Paladins with you. These are strong men, experienced against the 'undead', but unfortunately, two men won't be enough here. There'll be a large satchel of crowns waiting for you right here if you go there and help them. What do you say, hm?%SPEECH_OFF%}"
        es = ""
    }
    // context: purge_infection_contract.createScreens.m.Screens.push().Options.Text
    {
        en = "{Let's talk money. | How many crowns are we talking about? | What will the pay be? | For the right price, anything can be done.}"
        es = ""
    }
    // context: purge_infection_contract.createScreens.m.Screens.push().Options.Text
    {
        en = "{That's not our line of work. | That's not for the %companyname%.| We don't deal with the Undead.}"
        es = ""
    }
    // context: purge_infection_contract.createScreens.m.Screens.push().Text
    {
        // Text = "[img]gfx/ui/events/event_02.png[/img]{Approaching %settlementname%, %randombrother% suddenly calls out from the front.%SPEECH_ON%Sir, hurry!%SPEECH_OFF%You rush over to him and look ahead. The town is absolutely surrounded by a pale sea of bobbing, moaning undead! The %companyname% will have to cut through them to get inside. \nA man jogs toward the %companyname%. He\'s holding one of his arms and a crown of blood runs down his head. He yells out.%SPEECH_ON%Go, go away! There\'s nothing for you here but horrors!%SPEECH_OFF%%randombrother% throws the stranger to the ground and draws a weapon to keep him there. You stay the mercenary\'s hand as you look ahead; %settlementname% is already surrounded by a large number of the undead. The %companyname% needs to act fast! \nRounding a pathway, you\'re brought to a sudden stop. Near you, a few of the cold, pale undead linger, oddly outcast from the horde. %randombrother% remarks that there are a couple of warm-blooded figures clad in black among these outliers; it seems you\'ve found your target. \nWith the horde of undead already pushing in from outside %settlementname%\'s walls, and the heads of the militia peeking over the defenses, you leave them to defend the town while you make your way over to the Necromancers. \nDrawing out your sword, you command the %companyname% to battle!}",
        mode = "pattern"
        en = "[img]gfx/ui/events/event_02.png[/img]{Approaching %settlementname%, %randombrother% suddenly calls out from the front.%SPEECH_ON%Sir, hurry!%SPEECH_OFF%You rush over to him and look ahead. The town is absolutely surrounded by a pale sea of bobbing, moaning undead! The %companyname% will have to cut through them to get inside. \nA man jogs toward the %companyname%. He's holding one of his arms and a crown of blood runs down his head. He yells out.%SPEECH_ON%Go, go away! There's nothing for you here but horrors!%SPEECH_OFF%%randombrother% throws the stranger to the ground and draws a weapon to keep him there. You stay the mercenary's hand as you look ahead; %settlementname% is already surrounded by a large number of the undead. The %companyname% needs to act fast! \nRounding a pathway, you're brought to a sudden stop. Near you, a few of the cold, pale undead linger, oddly outcast from the horde. %randombrother% remarks that there are a couple of warm-blooded figures clad in black among these outliers; it seems you've found your target. \nWith the horde of undead already pushing in from outside %settlementname%'s walls, and the heads of the militia peeking over the defenses, you leave them to defend the town while you make your way over to the Necromancers. \nDrawing out your sword, you command the %companyname% to battle!}"
        es = ""
    }
    // context: purge_infection_contract.createScreens.m.Screens.push().Text
    {
        // Text = "[img]gfx/ui/events/event_46.png[/img]{You stare over the battlefield. It is littered with the dead, the dying, the undying, and the dying undead. Men, of the living, breathing sort, march through the muck, finishing off anything that remotely resembles a walking corpse. With the fight over and the town saved, %employer% should now be expecting you. | The battle is over and the town is saved. Time to return to %employer% for a hell of a payday. | %settlementname% resembles a flooded graveyard more than any town you know. Corpses, new and old, are washed out across the earth, blood and moldy filth pooled about each. The stench reminds you of a dead dog you found alongside a creek, bones dripping with decomposition, the body being fed upon by crawfish and maggots.\n\nThe relentless attacks have finally ceased; %settlementname% seems safe for now. %employer% should be expecting you and you\'ve no reason to stay in this horrid place any longer. | Well, the town is saved. The peasants step about the battlefield with long sticks, poking the earth like pelicans prodding over a pool of the most dangerous waters. %randombrother% comes over, cleaning the sludge off his blade, and asks if it is time to return to %employer%. You nod. The sooner you can get back for your pay, the better. | The battle is over. Among the dead are peasants and militiamen, each attended by survivors who\'ve come to cloak the bodies with sobbing silhouettes. As for the dead undead, well, nobody cares. Those bodies lay as though they came with no purpose and yet departed with thorough destruction of whatever they touched. The sight of their corpses, and the chaotic nothingness they represent, is infuriating. Not wanting to be around a second longer, you inform the men to get ready to return to %employer%. | You and the %companyname% stand victorious. The town and its people will survive, for now, and you can return to %employer% for your pay. | The lieutenant of the guard thanks you for saving the town. You mention that the only reason you\'re here is because someone paid you. He shrugs.%SPEECH_ON%I thank the rains I\'ve no command over; I\'ll thank you mercenary whether you like it or not.%SPEECH_OFF% | The battle is over and, thankfully, won. Undead bodies spill over the earth in such disarray that they hardly look any different than they did shambling and shuffling just hours ago. But the more recently expired share no such cosmic despondence. Wailing women and confused children attend to them. You look away from the scene, ordering the %companyname% to prepare its return to %employer%. | A dead man is at your feet and beside him is an undead corpse. It\'s the strangest of sights, for they are equally put out of this world, but there\'s life yet in the man. The breath of a recent memory. You saw him swinging to the very end. A noble way for a fighter to go. This corpse, though? What of it? You\'ll remember it tearing a man\'s throat out with its bare teeth. Maybe the corpse had a time beyond that moment, when it had a family, a time when it was but a kind man doing good in this world. But a throat-ripping monstrosity is all it is now. All it will be remembered as.\n\nThe relentless attacks on %settlementname% have finally ceased, and so you hurry to collect the company and prepare a return to %employer% in %townname%. A good payday is better than another moment of looking at this shite. | What is a dead man? What if a dead man was killed twice over? And what of a dead man killed thrice over? Unfortunate. Misfortunate. And a joke.\n\n You walk the battlefield collecting the men of the %companyname%. The town of %settlementname% is saved for now, and so it\'s time for you to get back to %employer% in %townname% for a well-earned payday. | %randombrother% wipes his forehead with a cloth, leaving behind a disgusting smear of pale liquid.%SPEECH_ON%Shite, what is that? Is that brain? Sir, would you please?%SPEECH_OFF%You help the man clean himself off. He stands back, arms wide. He\'s still absolutely covered in blood, guts, and things which may forever be left unknown.%SPEECH_ON%How do I look?%SPEECH_OFF%His grin winks out of the murk like a rind of the moon through a pale sky. You refuse to answer and just tell him to go get the men. With %settlementname% saved for now, %employer% will be expecting the company back in %townname%, and the company should be expecting a well-earned payday. | %randombrother% comes to your side, together the two of you overlooking the battlefield. Already you can see the families of the dead coming out to find their lost ones. Their wailing is sharp, humanly pitched, a disturbingly welcome respite from the growling, moaning despondence of the undead. The mercenary claps you on the shoulder.%SPEECH_ON%I\'ll go and collect the men so we can get on back to %townname% and collect our pay.%SPEECH_OFF% | You watch as women shuffle about the battlefield, holding their dresses up like wetted fowl steering clear of a pond\'s murk. Of course, once they find what they\'re looking for, they drop all regard for cleanliness and drop into the filth, wailing and howling, covering themselves in the very horrors which had dispatched their fathers and husbands with infuriating indifference.\n\n %randombrother% joins your side.%SPEECH_ON%Sir, the attacks have ceased and the men are ready to return to %townname%. Just give the word.%SPEECH_OFF% | The lieutenant of the guard comes to your side and shakes your hand. Drying blood cracks and crumbles as you shake. He puts his fists to his hips and nods at the scene.%SPEECH_ON%You did well, sellsword, and we could not have done it without you. I\'d like to offer you more as thanks, but this town needs all the resources it has to rebuild. I do hope that %employer% pays you all that you are worth.%SPEECH_OFF%You hope so, too.}",
        mode = "pattern"
        en = "[img]gfx/ui/events/event_46.png[/img]{You stare over the battlefield. It is littered with the dead, the dying, the undying, and the dying undead. Men, of the living, breathing sort, march through the muck, finishing off anything that remotely resembles a walking corpse. With the fight over and the town saved, %employer% should now be expecting you. | The battle is over and the town is saved. Time to return to %employer% for a hell of a payday. | %settlementname% resembles a flooded graveyard more than any town you know. Corpses, new and old, are washed out across the earth, blood and moldy filth pooled about each. The stench reminds you of a dead dog you found alongside a creek, bones dripping with decomposition, the body being fed upon by crawfish and maggots.\n\nThe relentless attacks have finally ceased; %settlementname% seems safe for now. %employer% should be expecting you and you've no reason to stay in this horrid place any longer. | Well, the town is saved. The peasants step about the battlefield with long sticks, poking the earth like pelicans prodding over a pool of the most dangerous waters. %randombrother% comes over, cleaning the sludge off his blade, and asks if it is time to return to %employer%. You nod. The sooner you can get back for your pay, the better. | The battle is over. Among the dead are peasants and militiamen, each attended by survivors who've come to cloak the bodies with sobbing silhouettes. As for the dead undead, well, nobody cares. Those bodies lay as though they came with no purpose and yet departed with thorough destruction of whatever they touched. The sight of their corpses, and the chaotic nothingness they represent, is infuriating. Not wanting to be around a second longer, you inform the men to get ready to return to %employer%. | You and the %companyname% stand victorious. The town and its people will survive, for now, and you can return to %employer% for your pay. | The lieutenant of the guard thanks you for saving the town. You mention that the only reason you're here is because someone paid you. He shrugs.%SPEECH_ON%I thank the rains I've no command over; I'll thank you mercenary whether you like it or not.%SPEECH_OFF% | The battle is over and, thankfully, won. Undead bodies spill over the earth in such disarray that they hardly look any different than they did shambling and shuffling just hours ago. But the more recently expired share no such cosmic despondence. Wailing women and confused children attend to them. You look away from the scene, ordering the %companyname% to prepare its return to %employer%. | A dead man is at your feet and beside him is an undead corpse. It's the strangest of sights, for they are equally put out of this world, but there's life yet in the man. The breath of a recent memory. You saw him swinging to the very end. A noble way for a fighter to go. This corpse, though? What of it? You'll remember it tearing a man's throat out with its bare teeth. Maybe the corpse had a time beyond that moment, when it had a family, a time when it was but a kind man doing good in this world. But a throat-ripping monstrosity is all it is now. All it will be remembered as.\n\nThe relentless attacks on %settlementname% have finally ceased, and so you hurry to collect the company and prepare a return to %employer% in %townname%. A good payday is better than another moment of looking at this shite. | What is a dead man? What if a dead man was killed twice over? And what of a dead man killed thrice over? Unfortunate. Misfortunate. And a joke.\n\n You walk the battlefield collecting the men of the %companyname%. The town of %settlementname% is saved for now, and so it's time for you to get back to %employer% in %townname% for a well-earned payday. | %randombrother% wipes his forehead with a cloth, leaving behind a disgusting smear of pale liquid.%SPEECH_ON%Shite, what is that? Is that brain? Sir, would you please?%SPEECH_OFF%You help the man clean himself off. He stands back, arms wide. He's still absolutely covered in blood, guts, and things which may forever be left unknown.%SPEECH_ON%How do I look?%SPEECH_OFF%His grin winks out of the murk like a rind of the moon through a pale sky. You refuse to answer and just tell him to go get the men. With %settlementname% saved for now, %employer% will be expecting the company back in %townname%, and the company should be expecting a well-earned payday. | %randombrother% comes to your side, together the two of you overlooking the battlefield. Already you can see the families of the dead coming out to find their lost ones. Their wailing is sharp, humanly pitched, a disturbingly welcome respite from the growling, moaning despondence of the undead. The mercenary claps you on the shoulder.%SPEECH_ON%I'll go and collect the men so we can get on back to %townname% and collect our pay.%SPEECH_OFF% | You watch as women shuffle about the battlefield, holding their dresses up like wetted fowl steering clear of a pond's murk. Of course, once they find what they're looking for, they drop all regard for cleanliness and drop into the filth, wailing and howling, covering themselves in the very horrors which had dispatched their fathers and husbands with infuriating indifference.\n\n %randombrother% joins your side.%SPEECH_ON%Sir, the attacks have ceased and the men are ready to return to %townname%. Just give the word.%SPEECH_OFF% | The lieutenant of the guard comes to your side and shakes your hand. Drying blood cracks and crumbles as you shake. He puts his fists to his hips and nods at the scene.%SPEECH_ON%You did well, sellsword, and we could not have done it without you. I'd like to offer you more as thanks, but this town needs all the resources it has to rebuild. I do hope that %employer% pays you all that you are worth.%SPEECH_OFF%You hope so, too.}"
        es = ""
    }
    // en = "We're done here."
    // en base_es
    // context: purge_infection_contract.createScreens.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_56.png[/img]{You enter %townname% and find %employer% looking over a balcony. He calls to you just as a guard slams a satchel of crowns into your arms .%SPEECH_ON%Sellsword! So glad to have you back! My little birds have already told me much of your doings. I hope you spend those crowns well!%SPEECH_OFF%Before you can say anything, the man spins and leaves. The guard who handed you the crowns is already gone as well. Peasants walk around you like a signpost pointing to places they'll never go. | You find %employer% slapping and kicking a child around, eventually punting him into the dirt with a swift boot to the chest. Seeing you, the nobleman wipes the sweat from his brow and explains himself.%SPEECH_ON%This doesn't concern you.%SPEECH_OFF%The kid is tilting on hands and knees, one hand to his belly, the other drawing blood from his leaking nose. Gradually, he gets to his feet, wavering there, blinkered eyes blinking crimson. A servant comes by and starts dabbing water over him, but the nobleman grabs the cloth and tosses it aside .%SPEECH_ON%You think he'll learn that way. If you want to help someone, help this sellsword. He is owed %reward_completion% crowns. Snap snap.%SPEECH_OFF%The servant nods and quickly leaves. You stay awhile, watching the beating continue. The kid doesn't cry or call out for there is a learned expectation in this punishment. A few minutes pass when the servant suddenly reappears, satchel in hand. He hands it to you and whispers an earnest suggestion that you make your leave. | %employer% is stooped over his table, arms tented long and stiff, his head drooped low as he stares at a dead crow.%SPEECH_ON%Found this raven in my bed this morning. Just lying there. Dead. Do you 've any idea what that means?%SPEECH_OFF%You suggest that it was, perhaps, a joke. The nobleman scoffs.%SPEECH_ON%Nay. I think this has to do with you, sellsword. You did well in saving that town, but perhaps it was not meant to be saved. Maybe that is what this bird represents. Maybe the dead shall come for me next as I have left Death itself unpaid.%SPEECH_OFF%You use this statement to slowly segue into the issue of your own pay. Despite his wild ravings, the nobleman does momentarily get his wits together to pay you your %reward_completion% crowns. | %employer% is listening to a group of scribes, somehow arranged in order of age and seniority. The youth of the group stay quiet, the only noise out of them is the scribbling of their quill pens. The elders argue amongst themselves, using volume just as much as reason and rationality. This seems a common sight nowadays, no doubt the dead climbing out of their graves being of some concern to men of philosophical takes. Regardless, you belch loudly to introduce yourself, shattering their conversation with disgusting aplomb. %employer% laughs and waves you in.%SPEECH_ON%Ah, sellsword! The man who gets things done, come to talk with the men who simply yap?%SPEECH_OFF%You shake your head and tell him you're only there for the pay. The nobleman nods.%SPEECH_ON%Of course. You did well in saving that town. I've heard much of your heroics. %reward_completion% crowns await you there in the corner.%SPEECH_OFF%You walk across the room, your boots filling the suddenly hollow room with quiet claps of leather on stone. The scribes twist to watch you, murmuring amongst themselves. You pick a satchel up, hearing the chink of crowns shift around with a most welcomed weight. You quietly leave, though the second the door closes behind you the scribes erupt with arguing once again. | %employer% is found with a few women beside him. They're telling him of their lost fathers, husbands, and brothers. He nods, attentively, though occasionally sparing a moment to glance at the bosom of the youngest girl.%SPEECH_ON%Yes, yes of course. Absolutely horrible. Horrible! Hold on one moment. Sellsword!%SPEECH_OFF%He waves you in. The women part as you make your entrance. The youngest gal looks you up and down, quickly wiping tears from her eyes and does a little bit of youthful primping. The nobleman sees this and glances between you and her .%SPEECH_ON%Ahem, yes, uh, your crowns are in the corner. You must go. Now. I've things to attend to.%SPEECH_OFF%He stands and points toward your %reward_completion% crowns, and in one swift motion takes the lady by the hand.%SPEECH_ON%Now, young backstress, you said your husband is dead and you've no one left in this life? Absolutely no one at all?%SPEECH_OFF% | Dogs chew up something in the path. Whatever it was, it once had life, bones and organs which have long since grown pale and rotten, though the mongrel's rabid eating would suggest it might as well be a slab of steak. %employer% greets you, attentive guards at his side.%SPEECH_ON%My birds tell me the town was saved. You've done well, mercenary, better than I had thought you would. Your pay, as agreed upon.%SPEECH_OFF%He hands you a satchel of %reward_completion% crowns. The dogs pause, turning their heads toward you with flesh swinging from their teeth, narrow black eyes staring with an emptiness that reflects their hunger. The guards lower their spears and the dogs, somehow interpreting this correctly, slowly turn back to their dinner. | %employer% is found sitting low in his chair. He despondently waves you into the room.%SPEECH_ON%I've horrid news. My seer says I've brought a curse upon my land and my people. That's why the dead rise again.%SPEECH_OFF%You shrug and kindly state that the seer is full of shite. The nobleman shrugs.%SPEECH_ON%I sure hope so. What was it we agreed upon, %reward_completion% crowns?%SPEECH_OFF%You're tempted to say you agreed to more, but dare not cross a man who is so superstitious. When you answer, he smiles warmly at your accurate response.%SPEECH_ON%Good call, sellsword. You passed that test. I may be going mad, but I'm not one to trifle with. %SPEECH_OFF%You ask if your honesty will be rewarded. The man raises an eyebrow.%SPEECH_ON%Your head is on your shoulders, is it not?%SPEECH_OFF%Point taken. | %employer% is found on his balcony. You join him, though guards stand very nearby, eyeing you carefully. The man waves his arm to the town which lies beneath him.%SPEECH_ON%I know you did not save this town directly but, in a way, I think you did. Stopping the undead anywhere is as good as stopping them here. Would you agree?%SPEECH_OFF%The man punctuates the question with a satchel of %reward_completion% crowns. You take the pay and nod. He nods back.%SPEECH_ON%Glad you agree for we may yet need your services again.%SPEECH_OFF% | You step into %employer%'s darkened room. There are rugs over the windows and most of the candles are not lit. All the light flickers beside a scribe standing with a candelabra, his fire-red face grinning behind the candles like a little devil holding a trident. He glances at you and quietly sets the candles down. As he steps back, it is as though he were falling into a black pool, his disembodied face slowly dipping into the darkness. He's still there, breathing slightly, rustling his cloak, but you've nought a part of him to see. %employer% waves you in.%SPEECH_ON%Sellsword! By the old gods, you did well in saving that town!%SPEECH_OFF%You step forward, glancing at the darkness which shifts around, some of it shadow, some of it man. %employer% hands you a satchel. A scattering of candlelit coins shimmers across its open top.%SPEECH_ON%%reward_completion% crowns, as agreed upon. Now, please, depart. I have more to study, and even more to learn.%SPEECH_OFF%You take your pay and slowly leave. As the door closes, you see the scribe reemerge like a gaunt spectre, bony hands reaching for the light once more. | %employer% is found in his study. Guards stand at all the corners and a scribe quietly goes around the shelves, pulling scrolls and putting them back with equal earnestness and disappointment. You're quickly waved in and just as quickly paid by the nobleman.%SPEECH_ON%Good job, sellsword. You're already a hero in some parts of these lands. Hell, maybe you'll end up in one of these scrolls, forever remembered.%SPEECH_OFF%You hear the scribe scoff. %employer% waves toward the door.%SPEECH_ON%Please? I've immense things to study, and so little time to do it.%SPEECH_OFF% | You enter %employer%'s room to find the man deep in his chair. Peasants argue on either side of him, pointing and accusing.%SPEECH_ON%This man is a murderer!%SPEECH_OFF%The defendant scoffs.%SPEECH_ON%Murderer? What happened was an accident! I thought he was one of them undead fellers!%SPEECH_OFF%The other man scoffs this time.%SPEECH_ON%Undead? He was merely drunk!%SPEECH_OFF%Tempers rise.%SPEECH_ON%Well, I heard growling! Or grunting.%SPEECH_OFF%Your employer despondently waves you in.%SPEECH_ON%Sellsword, good job on saving that town. Your pay.%SPEECH_OFF%He pushes a satchel of %reward_completion% crowns across the table. The peasants pause, staring at the coins wink out of its open top. You take the satchel, pretending that it weighs far too much for you.%SPEECH_ON%Oof, so heavy it is! You sirs have a good day.%SPEECH_OFF% | %employer% welcomes you into his room.%SPEECH_ON%My little birds tell me of the town being saved. You did well, mercenary, well enough in a world that's become so dark. Your pay of %reward_completion% crowns, as agreed upon.%SPEECH_OFF% | %employer% is standing outside, staring toward a graveyard that has gathered quite a few residents since your last visit. He hands you a satchel of %reward_completion% crowns.%SPEECH_ON%You did well, mercenary. Word of your doings has spread across the land. One success won't save us all, but it puts us on the right path. If we are to win this damned war with the dead, we need as much spirit and hope we can muster.%SPEECH_OFF%Taking your pay, you add that sellswords need as many crowns as possible. You know, to keep their 'spirits' high. The nobleman grins.%SPEECH_ON%I'm being sanctimonious, not philanthropic. Get on out of here.%SPEECH_OFF% | %employer%'s guards take you into his room. He's got a few scrolls unwound all around him. Broken quill pens litter his table as though someone had splattered a bird there.%SPEECH_ON%Sellsword! Tis good to see the man of the hour, the day, the week! You did well in saving that town.%SPEECH_OFF%He throws you a satchel of %reward_completion% crowns.%SPEECH_ON%One victory to keep a town alive, one victory to keep the hopes of the people alive. I should pay you more. I mean, I won't, but I should.%SPEECH_OFF%You glumly take your pay, nodding back and responding.%SPEECH_ON%Well, it's the thought that counts.%SPEECH_OFF%The nobleman snaps his fingers.%SPEECH_ON%Exactly!%SPEECH_OFF% | You find %employer% slunk deep in his chair with an even deeper frown. His clothes wink with shiny opulence and the candelabras look worth more than the servants holding them. The gaudy grouch despondently waves you in. He speaks slowly and sarcastically.%SPEECH_ON%One victory for man. One more victory to carry us to the next day. Mmm, thank you sellsword.%SPEECH_OFF%You slowly step forward, the servants glancing at you with fearful eyes. You take your pay and step back. %employer% waves you away now.%SPEECH_ON%Begone. I hope to see you again, lest you are of ill-shape and of dead body, then it would be a shame. Then again, that's how we're all going to end up, isn't it?%SPEECH_OFF%You say nothing and make your leave. It appears the war against the unending undead has worn on the nobleman.}"
        es = ""
    }
    // en = "\x7bHonest pay for honest work. | Crowns is crowns.\x7d"
    // en base_es
    // context: purge_infection_contract.createScreens.m.Screens.push().Options.getResult.World.FactionManager.getFaction(this.Contract.getFaction()).addPlayerRelation()
    {
        en = "Purged the infection"
        es = ""
    }
    // en = "You gain <v:val_tag> Crowns"
    // en base_es
    // context: purge_infection_contract.createScreens.m.Screens.push().Text
    {
        // Text = "[img]gfx/ui/events/event_56.png[/img]{The undead were too many and you had to retreat. Unfortunately, a whole town doesn\'t have such liberties and so %settlementname% was completely overrun. You didn\'t stick around to see what became of its citizens, though it doesn\'t take a genius to guess. | The %companyname% has been defeated in the field by the hordes of undead. In the wake of your failure, %settlementname% is quickly overrun. A mass of peasants run from the town and those too slow are added to the sea of shambling corpses. | You failed to hold back the undead! The corpses slowly shuffle beyond the walls of %settlementname% and eat and kill all that they come across. As you flee the field, you see the lieutenant of the militia shuffling alongside the horde of corpses.}",
        mode = "pattern"
        en = "[img]gfx/ui/events/event_56.png[/img]{The undead were too many and you had to retreat. Unfortunately, a whole town doesn't have such liberties and so %settlementname% was completely overrun. You didn't stick around to see what became of its citizens, though it doesn't take a genius to guess. | The %companyname% has been defeated in the field by the hordes of undead. In the wake of your failure, %settlementname% is quickly overrun. A mass of peasants run from the town and those too slow are added to the sea of shambling corpses. | You failed to hold back the undead! The corpses slowly shuffle beyond the walls of %settlementname% and eat and kill all that they come across. As you flee the field, you see the lieutenant of the militia shuffling alongside the horde of corpses.}"
        es = ""
    }
    // en = "They won't be welcoming us in %settlementname%..."
    // en base_es
    // context: purge_infection_contract.createScreens.m.Screens.push().Options.getResult.World.FactionManager.getFaction(this.Contract.getFaction()).addPlayerRelation()
    {
        en = "Failed to purge the infection"
        es = ""
    }
    // en = "settlementname"
    // en = "noblehousename"
    // FILE: scripts\encounters\events\cr_anatomist_recruit_encounter.nut
    // en = "A"
    // en = "Anatomist"
    // en base_es
    // context: cr_anatomist_recruit_encounter.createScreens.m.Screens.push().Text
    {
        // Text = "[img]gfx/ui/events/event_184.png[/img]{Your company arrives at %settlement% after a long and grueling journey. Seeking respite for mind and feet, you and your men head towards the local tavern, hoping for a warm meal and perhaps some news or a new contract. As the night wears on and the ale flows freely, your attention is drawn to a peculiar figure seated alone in the corner, surrounded by books and scrolls.\n\nThe %person_anatomist% is meticulously scribbling notes, occasionally pausing to take a sip from %their_anatomist% mug. %Their_anatomist% attire, though travel-worn, hints at a scholarly background. The strange collection of vials and anatomical diagrams laid out before %them_anatomist% further piques your curiosity. You approach %them_anatomist%, and %they_anatomist% looks up, eyes gleaming with a mixture of enthusiasm and exhaustion.%SPEECH_ON%Ah, a sellsword company, I presume? A fortunate encounter, indeed! You see, I am %anatomist%, an Anatomist, a seeker of knowledge in the realm of flesh and bone. My research requires specimens—fresh ones—and your line of work, well, it seems to provide ample opportunity for that, does it not?%SPEECH_OFF%}",
        mode = "pattern"
        en = "[img]gfx/ui/events/event_184.png[/img]{Your company arrives at %settlement% after a long and grueling journey. Seeking respite for mind and feet, you and your men head towards the local tavern, hoping for a warm meal and perhaps some news or a new contract. As the night wears on and the ale flows freely, your attention is drawn to a peculiar figure seated alone in the corner, surrounded by books and scrolls.\n\nThe %person_anatomist% is meticulously scribbling notes, occasionally pausing to take a sip from %their_anatomist% mug. %Their_anatomist% attire, though travel-worn, hints at a scholarly background. The strange collection of vials and anatomical diagrams laid out before %them_anatomist% further piques your curiosity. You approach %them_anatomist%, and %they_anatomist% looks up, eyes gleaming with a mixture of enthusiasm and exhaustion.%SPEECH_ON%Ah, a sellsword company, I presume? A fortunate encounter, indeed! You see, I am %anatomist%, an Anatomist, a seeker of knowledge in the realm of flesh and bone. My research requires specimens—fresh ones—and your line of work, well, it seems to provide ample opportunity for that, does it not?%SPEECH_OFF%}"
        es = ""
    }
    // context: cr_anatomist_recruit_encounter.createScreens.m.Screens.push().Options.Text
    {
        en = "We could do that, but what's in it for us?"
        es = ""
    }
    // en = "B"
    // context: cr_anatomist_recruit_encounter.createScreens.m.Screens.push().Options.Text
    {
        en = "We've no time for your experiments."
        es = ""
    }
    // en = "D"
    // context: cr_anatomist_recruit_encounter.createScreens.m.Screens.push().start._event.m.Dude.getBackground().m.RawDescription
    {
        en = "{You encountered %name% in a tavern. %They%'s a former physician whose obsession with the secrets of life and death has driven %them% to study the fallen in search of new-found knowledge. As an outcast, %they% sought to join your company, offering %their% unusual expertise to both enhance your men and discover the vulnerabilities of your enemies through macabre research.}"
        es = ""
    }
    // context: cr_anatomist_recruit_encounter.createScreens.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_184.png[/img]{The anatomist’s eyes light up, and %they_anatomist% leans in closer, %their_anatomist% voice lowering conspiratorially. %SPEECH_ON%Ah, I see you're a man of pragmatism. Good, good! Allow me to elaborate. My work is not just about study and research; it's about application. With my knowledge, I can help your men recover faster from wounds that would otherwise fester and cripple them. My concoctions, derived from the very essence of life and death, can bolster your fighters' resilience in ways you've never imagined.%SPEECH_OFF%%They_anatomist% glances around the tavern, ensuring no one is eavesdropping, before continuing. %SPEECH_ON%And there's more. You see, the things I discover on the battlefield—diseases, poisons, and even the strange humors that animate the dead—they can be harnessed, turned into tools of war. With my help, your company could gain the edge it needs to turn the tide of any battle.%SPEECH_OFF%%They_anatomist% leans back, a sly smile forming on %their_anatomist% lips. %SPEECH_ON%Of course, there is a price. I will require the bodies of your fallen foes, untouched and fresh. In exchange, I offer not just my services as a healer, but access to knowledge that few others possess. Knowledge that could make your company legendary.%SPEECH_OFF%}"
        es = ""
    }
    // context: cr_anatomist_recruit_encounter.createScreens.m.Screens.push().Options.Text
    {
        en = "Fark it, come on then."
        es = ""
    }
    // en = "C"
    // context: cr_anatomist_recruit_encounter.createScreens.m.Screens.push().Options.Text
    {
        en = "We're not keen on dragging a scholar into battle."
        es = ""
    }
    // context: cr_anatomist_recruit_encounter.createScreens.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_184.png[/img]{The anatomist grins widely and nods.%SPEECH_ON%Excellent! You won't regret this decision, Captain. Together, we shall unlock secrets that will make your enemies tremble!%SPEECH_OFF%}"
        es = ""
    }
    // context: cr_anatomist_recruit_encounter.createScreens.m.Screens.push().Options.Text
    {
        en = "I'm sure we will..."
        es = ""
    }
    // context: cr_anatomist_recruit_encounter.createScreens.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_184.png[/img]{The anatomist sighs, %their_anatomist% shoulders slumping slightly.%SPEECH_ON%A shame, truly. But I understand. Some paths are not meant for everyone.%SPEECH_OFF%%They_anatomist% returns to %their_anatomist% notes and you head back over to the company, hoping to get at least another couple drinks in before you retire for the night.}"
        es = ""
    }
    // context: cr_anatomist_recruit_encounter.createScreens.m.Screens.push().Options.Text
    {
        en = "What a proper farkin' weirdo..."
        es = ""
    }
    // en = "anatomist"
    // FILE: scripts\entity\tactical\enemies\crDeathknight.nut
    // en = "Headless <name:str>"
    // en base_es
    // FILE: scripts\entity\tactical\enemies\crGoblinRider01.nut
    // en = "wolf"
    // en = "injury"
    // en = "A Wolf"
    // en base_es
    // en = "Corpse"
    // FILE: scripts\entity\tactical\enemies\crGoblinwarrior.nut
    // en = "background"
    // en = "quiver"
    // en = "shaft"
    // en = "dirt"
    // FILE: scripts\entity\tactical\enemies\crNecromancer.nut
    // context: crNecromancer.create.m.Flags.add()
    {
        en = "Necro"
        es = ""
    }
    // FILE: scripts\entity\tactical\enemies\crOrcGrunt.nut
    // context: crOrcGrunt.onDeath.corpse.CorpseName
    {
        en = "An Orc Grunt"
        es = ""
    }
    // FILE: scripts\entity\tactical\enemies\crOrcPackleader.nut
    // context: crOrcPackleader.onDeath.corpse.CorpseName
    {
        en = "An Orc Packleader"
        es = ""
    }
    // FILE: scripts\entity\tactical\enemies\crOrcPillager.nut
    // en = "An Orc Warrior"
    // en base_es
    // FILE: scripts\entity\tactical\enemies\crOrcVanguard.nut
    // context: crOrcVanguard.onDeath.corpse.CorpseName
    {
        en = "An Orc Slaughterer"
        es = ""
    }
    // FILE: scripts\entity\tactical\enemies\crOrcWarlock.nut
    // context: crOrcWarlock.onDeath.corpse.CorpseName
    {
        en = "The Orc Warlock"
        es = ""
    }
    // FILE: scripts\entity\tactical\enemies\dryad_lindy.nut
    // context: dryad_lindy.setFaction.m.Tail.m.Name
    {
        // this.m.Tail.m.Name = this.m.Name + "\'s tail";
        mode = "pattern"
        en = "<this.m.Name>'s tail"
        es = ""
    }
    // FILE: scripts\entity\tactical\enemies\dryad_lindy_tail.nut
    // context: dryad_lindy_tail.m.Name
    {
        en = "Avatar tail"
        es = "Cola del avatar"
    }
    // en = "<actor:str_tag>'s natural armor is hit for [b]<dmg:int>[/b] damage"
    // en base_es
    // en = "Suffered an injury"
    // en base_es
    // en = "<actor:str_tag>'s <part:str> is hit for [b]<dmg:int>[/b] damage and suffers <injury:str>!"
    // en base_es
    // en = "<actor:str_tag>'s <part:str> is hit for [b]<dmg:int>[/b] damage"
    // en base_es
    // FILE: scripts\entity\tactical\enemies\ghost_praetorian_boss.nut
    // context: ghost_praetorian_boss.::inherit().create.m.Name
    {
        en = "Kriegsgeist"
        es = "Kriegsgeist"
    }
    // context: ghost_praetorian_boss.::inherit().onDamageReceived.::Tactical.EventLog.logEx()
    {
        // ::Tactical.EventLog.logEx(::Const.UI.getColorizedEntityName(this) + " remains unharmed!");
        mode = "pattern"
        en = "<::Const.UI.getColorizedEntityName(this)> remains unharmed!"
        es = ""
    }
    // FILE: scripts\entity\tactical\enemies\ghost_praetorian_boss_fragment.nut
    // context: ghost_praetorian_boss_fragment.::inherit().onDeath.::Tactical.EventLog.log()
    {
        // ::Tactical.EventLog.log("A Horrific Scream echoes in " + ::Const.UI.getColorizedEntityName(_killer) + "\'s head");
        mode = "pattern"
        en = "A Horrific Scream echoes in <::Const.UI.getColorizedEntityName(_killer)>'s head"
        es = ""
    }
    // FILE: scripts\entity\tactical\ghost_player.nut
    // context: ghost_player.create.m.Flags.add()
    {
        en = "undead"
        es = "no muertos"
    }
    // context: ghost_player.setDemonHoundAttributes.m.Flags.add()
    {
        en = "skeleton"
        es = ""
    }
    // context: ghost_player.setBansheeAttributes.m.Flags.add()
    {
        en = "ghost"
        es = ""
    }
    // FILE: scripts\entity\tactical\humans\crAbjectfighter.nut
    // context: crAbjectfighter.create.m.Flags.add()
    {
        en = "slave"
        es = ""
    }
    // FILE: scripts\entity\tactical\humans\crBanditleaderwolf.nut
    // en = "randomname"
    // en = "randomtown"
    // FILE: scripts\entity\tactical\humans\crPaladin_guest.nut
    // en = "the Pious"
    // en base_es
    // en = "the Scholar"
    // en base_es
    // en = "the Preacher"
    // en base_es
    // en = "the Devoted"
    // en base_es
    // en = "the Quiet"
    // en base_es
    // en = "the Calm"
    // en base_es
    // context: crPaladin_guest.onInit.Titles
    {
        en = "of the Light"
        es = ""
    }
    // en = "the Wise"
    // en base_es
    // en = "the Faithful"
    // en base_es
    // en = "the Paladin"
    // en base_es
    // context: crPaladin_guest.onInit.Titles
    {
        en = "the Lightbringer"
        es = ""
    }
    // FILE: scripts\entity\tactical\humans\crSergeant_guest.nut
    // en = "the Sergeant"
    // en base_es
    // FILE: scripts\entity\tactical\necro_zombie_dog.nut
    // context: necro_zombie_dog.m.Name
    {
        en = "Raised Hound"
        es = "Sabueso alzado"
    }
    // FILE: scripts\entity\tactical\undead_player.nut
    // context: undead_player.kill.logDebug()
    {
        // this.logDebug(this.getName() + " has fallen and can\'t get up.");
        mode = "pattern"
        en = "<this.getName()> has fallen and can't get up."
        es = ""
    }
    // en = "<this.getName()> has died."
    // en = "<killer:str_tag> has killed <victim:str_tag>"
    // en base_es
    // en = "<actor:str_tag> has died"
    // en base_es
    // en = "<killer:str_tag> has struck down <victim:str_tag>"
    // en base_es
    // context: undead_player.kill.Tactical.EventLog.logEx()
    {
        // this.Tactical.EventLog.logEx(this.Const.UI.getColorizedEntityName(this) + " has fallen and can\'t get up");
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(this)> has fallen and can't get up"
        es = ""
    }
    // en = "<actor:str> died in battle"
    // en base_es
    // en = "Devoured by a Nachzehrer"
    // en base_es
    // en = "Devoured by a Kraken"
    // en base_es
    // en = "Committed Suicide"
    // en base_es
    // en = "Killed in battle"
    // en base_es
    // en = "Beheaded"
    // en base_es
    // en = "Disemboweled"
    // en base_es
    // en = "Gutted"
    // en base_es
    // context: undead_player.onDeath.killedBy
    {
        // killedBy = killedBy + (" by " + _killer.getKilledName());
        mode = "pattern"
        en = "<killedBy> by <_killer.getKilledName()>"
        es = ""
    }
    // context: undead_player.onResurrected.bro.improveMood()
    {
        // bro.improveMood(0.5, this.getName() + " resurrected in battle");
        mode = "pattern"
        en = "<this.getName()> resurrected in battle"
        es = ""
    }
    // context: undead_player.setVampireAttributes.m.Flags.add()
    {
        en = "vampire"
        es = ""
    }
    // FILE: scripts\entity\world\locations\crbandit_camp_location.nut
    // context: crbandit_camp_location.getDescription
    {
        en = "A reinforced encampment built on a ruin castle, where usually a large group of outlaws are assembled by a notorious bandit warlord."
        es = ""
    }
    // FILE: scripts\entity\world\locations\crbandit_ruins_location.nut
    // context: crbandit_ruins_location.getDescription
    {
        en = "A once proud fortress now lying in ruins, a once bullied peasant now compelled vicious desperado."
        es = ""
    }
    // FILE: scripts\entity\world\locations\crorc_fortress_location.nut
    // en = "A mighty fortress made from massive iron wood logs and covered in tribal paintings of war. The bloodthirsty shouts of orcs echoing behind the walls can be heard from afar."
    // en base_es
    // en = "Fortress of the Warlord"
    // en base_es
    // FILE: scripts\entity\world\locations\crss_camp_location.nut
    // context: crss_camp_location.getDescription
    {
        en = "A magnificent tower blending into the surroundings without lacking coordination."
        es = ""
    }
    // context: crss_camp_location.onSpawned.m.Name
    {
        // this.m.Name = this.Const.Strings.MercenaryCompanyNames[this.Math.rand(0, this.Const.Strings.MercenaryCompanyNames.len() - 1)] + "’s Tower";
        mode = "pattern"
        en = "<this.Const.Strings.MercenaryCompanyNames[this.Math.rand(0, this.Const.Strings.MercenaryCompanyNames.len()-1)]>’s Tower"
        es = ""
    }
    // FILE: scripts\entity\world\locations\dryad_tree_location.nut
    // context: dryad_tree_location.::inherit().getDescription
    {
        en = "An immensely tall ash tree. You can see things climbing between the giant branches as you gaze from afar."
        es = ""
    }
    // context: dryad_tree_location.::inherit().create.m.Name
    {
        en = "Yggdrasil"
        es = "Yggdrasil"
    }
    // FILE: scripts\entity\world\locations\kriegsgeist_location.nut
    // context: kriegsgeist_location.::inherit().getDescription
    {
        en = "A broken down stronghold, one which wraps you in a bone-deep chill when you gaze upon it."
        es = ""
    }
    // context: kriegsgeist_location.::inherit().create.m.Name
    {
        en = "Kriegsgeist: Castle of Ghastly Screams"
        es = ""
    }
    // FILE: scripts\events\events\cr_companion_event.nut
    // context: cr_companion_event.create.m.Title
    {
        en = "Like minds and simple hearts"
        es = "Mentes afines y corazones sencillos"
    }
    // context: cr_companion_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_127.png[/img]{A figure comes into sight, sitting on a low rock and carefully sharpening their weapon and patching any holes in their armour. Strangely enough, they speak first.%SPEECH_ON%I'm %recruit%, and there's talk across the land of you runnin' around looking to prove 'urself%SPEECH_OFF%Your hand steadily crawls towards your weapon but the stranger takes note of this.%SPEECH_ON%No — not like that. In fact, im interesting in joining. The arenas in the south only have so many things to kill and the north can be...somewhat empty at times.%SPEECH_OFF%}"
        es = ""
    }
    // en = "You might as well join us."
    // en base_es
    // en = "No, thanks, we're good."
    // en base_es
    // context: cr_companion_event.create.m.Screens.push().start.bag.m.Name
    {
        // bag.m.Name = _event.m.Dude.getNameOnly() + "\'s Bag";
        mode = "pattern"
        en = "<_event.m.Dude.getNameOnly()>'s Bag"
        es = ""
    }
    // en = "recruit"
    // FILE: scripts\events\events\cr_swordsambiton_event_1.nut
    // en = "Along the way..."
    // en base_es
    // context: cr_swordsambiton_event_1.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_86.png[/img]Broken walls and jagged stumps are everywhere, the ground is covered with bloodstained weapons and mutilated bodies that vanishing in the far distance.\nExperience tells you that a group of men ambushed and attacked another force, and from the fallen banners and insignia the attacked force was not large in number, or even very small in comparison, but surprisingly they seemed to be very resilient and caused a lot of trouble and damage to the other side. You don't know if it was because of their bravery or well trained coordination, or both, that made them fight so hard, but unfortunately, they were outnumbered, and seemed to be fighting and retreating..."
        es = ""
    }
    // en = "Let's follow these footprints."
    // en base_es
    // en = "Attack"
    // en = "This doesn't concern us."
    // en base_es
    // context: cr_swordsambiton_event_1.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_50.png[/img]You follow the gradually weakening signs of battle sites and fading trail cautiously, it does not take much time to reach the end.\nApparently the attacker's side of the force has completely surrounded the attacked force, only to see that although just one person fighting alone, the weapon in his hand is exceptionally sharp, wielding like dragon flying or snake dancing, as if the weapon has a soul or mind of its own. However like an arrow at the end of its flight, under the frenzied and vigorous attack more and more mistake happens, interspersed with occasional vicious tricks - and probably unable to ward off any more, finally his defense is completely crushed, immediately followed by the death.\n\nWho by his mien seemed the leader of the party brandishes the trophy taken from the hands of the dead, a subtle and unparalleled sword, which is exactly what you are looking for. Just as you are about to give orders when the opposite side also found you with greedy and bloodthirsty, indicate that a fierce fight is inevitable."
        es = ""
    }
    // en = "Charge!"
    // en base_es
    // FILE: scripts\events\events\cr_swordsambiton_event_2.nut
    // context: cr_swordsambiton_event_2.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_135.png[/img]You follow the gradually weakening signs of battle sites and fading trail cautiously, it does not take much time to reach the end.\nApparently the attacker's side of the force has completely surrounded the attacked force, only to see that although just one person fighting alone, the weapon in his hand is exceptionally sharp, wielding like dragon flying or snake dancing, as if the weapon has a soul or mind of its own. However like an arrow at the end of its flight, under the frenzied and vigorous attack more and more mistake happens, interspersed with occasional vicious tricks - and probably unable to ward off any more, finally his defense is completely crushed, immediately followed by the death.\n\nWho by his mien seemed the leader of the party brandishes the trophy taken from the hands of the dead, a subtle and unparalleled sword, which is exactly what you are looking for. Just as you are about to give orders when the opposite side also found you with greedy and bloodthirsty, indicate that a fierce fight is inevitable."
        es = ""
    }
    // FILE: scripts\events\events\cr_swordsambiton_event_3.nut
    // context: cr_swordsambiton_event_3.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_73.png[/img]You follow the gradually weakening signs of battle sites and fading trail cautiously, it does not take much time to reach the end.\nApparently the attacker's side of the force has completely surrounded the attacked force, only to see that although just one person fighting alone, the weapon in his hand is exceptionally sharp, wielding like dragon flying or snake dancing, as if the weapon has a soul or mind of its own. However like an arrow at the end of its flight, under the frenzied and vigorous attack more and more mistake happens, interspersed with occasional vicious tricks - and probably unable to ward off any more, finally his defense is completely crushed, immediately followed by the death.\n\nWho by his mien seemed the leader of the party brandishes the trophy taken from the hands of the dead, a subtle and unparalleled sword, which is exactly what you are looking for. Just as you are about to give orders when the opposite side also found you with greedy and bloodthirsty, indicate that a fierce fight is inevitable."
        es = ""
    }
    // FILE: scripts\events\events\cr_swordsambiton_event_4.nut
    // context: cr_swordsambiton_event_4.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_67.png[/img]You follow the gradually weakening signs of battle sites and fading trail cautiously, it does not take much time to reach the end.\nApparently the attacker's side of the force has completely surrounded the attacked force, only to see that although just one person fighting alone, the weapon in his hand is exceptionally sharp, wielding like dragon flying or snake dancing, as if the weapon has a soul or mind of its own. However like an arrow at the end of its flight, under the frenzied and vigorous attack more and more mistake happens, interspersed with occasional vicious tricks - and probably unable to ward off any more, finally his defense is completely crushed, immediately followed by the death.\n\nWho by his mien seemed the leader of the party brandishes the trophy taken from the hands of the dead, a subtle and unparalleled sword, which is exactly what you are looking for. Just as you are about to give orders when the opposite side also found you with greedy and bloodthirsty, indicate that a fierce fight is inevitable."
        es = ""
    }
    // FILE: scripts\events\events\cr_swordsambiton_event_5.nut
    // context: cr_swordsambiton_event_5.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_07.png[/img]You follow the gradually weakening signs of battle sites and fading trail cautiously, it does not take much time to reach the end.\nApparently the attacker's side of the force has completely surrounded the attacked force, only to see that although just one person fighting alone, the weapon in his hand is exceptionally sharp, wielding like dragon flying or snake dancing, as if the weapon has a soul or mind of its own. However like an arrow at the end of its flight, under the frenzied and vigorous attack more and more mistake happens, interspersed with occasional vicious tricks - and probably unable to ward off any more, finally his defense is completely crushed, immediately followed by the death.\n\nWho by his mien seemed the leader of the party brandishes the trophy taken from the hands of the dead, a subtle and unparalleled sword, which is exactly what you are looking for. Just as you are about to give orders when the opposite side also found you with greedy and bloodthirsty, indicate that a fierce fight is inevitable."
        es = ""
    }
    // FILE: scripts\events\events\cr_swordsambiton_event_6.nut
    // context: cr_swordsambiton_event_6.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_156.png[/img]You follow the gradually weakening signs of battle sites and fading trail cautiously, it does not take much time to reach the end.\nApparently the attacker's side of the force has completely surrounded the attacked force, only to see that although just one person fighting alone, the weapon in his hand is exceptionally sharp, wielding like dragon flying or snake dancing, as if the weapon has a soul or mind of its own. However like an arrow at the end of its flight, under the frenzied and vigorous attack more and more mistake happens, interspersed with occasional vicious tricks - and probably unable to ward off any more, finally his defense is completely crushed, immediately followed by the death.\n\nWho by his mien seemed the leader of the party brandishes the trophy taken from the hands of the dead, a subtle and unparalleled sword, which is exactly what you are looking for. Just as you are about to give orders when the opposite side also found you with greedy and bloodthirsty, indicate that a fierce fight is inevitable."
        es = ""
    }
    // FILE: scripts\events\events\cr_swordsambiton_event_7.nut
    // context: cr_swordsambiton_event_7.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_165.png[/img]You follow the gradually weakening signs of battle sites and fading trail cautiously, it does not take much time to reach the end.\nApparently the attacker's side of the force has completely surrounded the attacked force, only to see that although just one person fighting alone, the weapon in his hand is exceptionally sharp, wielding like dragon flying or snake dancing, as if the weapon has a soul or mind of its own. However like an arrow at the end of its flight, under the frenzied and vigorous attack more and more mistake happens, interspersed with occasional vicious tricks - and probably unable to ward off any more, finally his defense is completely crushed, immediately followed by the death.\n\nWho by his mien seemed the leader of the party brandishes the trophy taken from the hands of the dead, a subtle and unparalleled sword, which is exactly what you are looking for. Just as you are about to give orders when the opposite side also found you with greedy and bloodthirsty, indicate that a fierce fight is inevitable."
        es = ""
    }
    // FILE: scripts\events\events\cr_volunteer_event.nut
    // en = "Nobles"
    // en = "[img]gfx/ui/events/event_53.png[/img]\x7bThe surviving man scrambles away from you. He's muttering something. You can't hear it, but the language is clear nonetheless: he knows who you are, and what you are. | The battle over, you find one survivor in the field. He's a little scraped up but could be of use. | %SPEECH_ON%Slaving shit, do your worst.%SPEECH_OFF%Despite being the last man standing, the northerner's still got some fight in him. He may do well in the %companyname%. | You find the last man standing, hurt but alive. He's a northerner and would look good in chains. Perhaps fetch a solid price in the south, or serve as fodder on the frontlines? | The northern troop has been cut down to its last, a pale man who seems to not dwell long in defeat.%SPEECH_ON%Southern shits, your 'Gilder' can suck my balls. C'mon, give me a weapon, I'll show you how a northerner dies!%SPEECH_OFF%You can't help but like his gusto. Instead of serving worms in the grave, perhaps he could serve the company as one of the indebted?\x7d"
    // en base_es
    // en = "Take him as an indebted to the Gilder so that he may earn his salvation."
    // en base_es
    // en = "Lost a battle and was taken a captive"
    // en base_es
    // en = "We have no use for him."
    // en base_es
    // en = "Formerly a soldier loyal to noble lords, his company was slaughtered by your men and %name% was taken as an indebted. It didn't take much to break his spirit and force him to fight for you."
    // en base_es
    // FILE: scripts\events\events\crorc_fortress_destroyed_event.nut
    // context: crorc_fortress_destroyed_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_32.png[/img]{The warlord is right where he should be: dead on the ground. It looks surprisingly at peace given the amount of terror and chaos it put on this earth. You and %randombrother% look at the orc warlord's corpse. Flies are already busying themselves on its tongue, farking one another and spreading their plague. The mercenary looks at you and laughs.%SPEECH_ON%Is that the end you see for yourself, a bunch of insects doing the business on your goddam face?%SPEECH_OFF%You shrug and answer.%SPEECH_ON%It's a long ways away from dying while wrapped in a blanket and surrounded by family, that's for sure.%SPEECH_OFF%You slap the sellsword on the chest.%SPEECH_ON%C'mon, enough of that talk. Let's get back to the nearest town and have a nice drink.%SPEECH_OFF%}"
        es = ""
    }
    // en = "Still, we prevailed."
    // en base_es
    // FILE: scripts\events\events\dlc6\location\sunken_library_necro_event.nut
    // context: sunken_library_necro_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_173.png[/img]{After spending what felt like an eternity exploring the farthest corners of the world in search of hidden knowledge and ancient secrets, you finally return to the sunken library buried deep within the desert sands.\n\nAs you approach the weathered ruins of the ancient building, memories of the time away flood your mind, a tapestry of experiences woven from the threads of countless insights and discoveries. Yet, despite the wealth of knowledge you've amassed during your travels, a sense of anticipation grips your skeletal form as you draw closer to your long-abandoned home.\n\nWith each step, the shifting sands whisper tales of the secrets that lie buried beneath the desert's surface, guiding you back to the heart of this hidden sanctuary.\n\nStanding before the weathered walls of the library, a sense of homecoming washes over you, your untiring form pulsing with renewed vigor at the prospect of delving once more into the depths of this cherished repository of knowledge. But that's a trap, and the knowledge you've gained while away has proven that. Although, you suppose that since you're here already you could stock up on some more supplies.}"
        es = ""
    }
    // context: sunken_library_necro_event.create.m.Screens.push().Options.Text
    {
        en = "More scrolls couldn't hurt."
        es = ""
    }
    // context: sunken_library_necro_event.create.m.Screens.push().Options.getResult
    {
        en = "Scrolls"
        es = ""
    }
    // context: sunken_library_necro_event.create.m.Screens.push().Options.Text
    {
        en = "Some leftover arms for the guards maybe."
        es = ""
    }
    // context: sunken_library_necro_event.create.m.Screens.push().Options.getResult
    {
        en = "Gear"
        es = ""
    }
    // context: sunken_library_necro_event.create.m.Screens.push().Options.Text
    {
        en = "Could always use another servant."
        es = ""
    }
    // en = "Recruit"
    // context: sunken_library_necro_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_161.png[/img]{Before departing from the ancient structure once more, you make your way through the dimly lit corridors of the sunken library, your skeletal form moving effortlessly through the sand and dusty air. Keen eyes scan the shelves lined with crumbling tomes and weathered scrolls, each one a treasure trove of forgotten knowledge waiting to be uncovered.\n\nWith a practiced hand, you pluck several scrolls from their resting places, their ancient parchment crackling softly beneath your touch. Each scroll is a fragment of history, a piece of the puzzle that you've dedicated your existence to unraveling. As they get added to your collection, a sense of satisfaction wash over you, knowing that these scrolls will soon reveal their secrets.\n\nArms laden with extra reading material, you turn to leave the sunken library behind once more, mind already racing with thoughts of the information that awaits beyond these weathered walls. But as you take those final steps towards the exit, you cast one last glance over your shoulder, a silent promise to return again one day and continue the quest for knowledge in the place you call home.}"
        es = ""
    }
    // context: sunken_library_necro_event.create.m.Screens.push().Options.Text
    {
        en = "{These will go nicely with the rest.}"
        es = ""
    }
    // context: sunken_library_necro_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_161.png[/img]{Before venturing forth from the ancient structure, you make a detour to the armory tucked away in the depths of the sunken library. Though your pursuits lie in the realm of knowledge and magic, you are no stranger to the perils of the world beyond, and intimately know the importance of being prepared for whatever challenges may arise.\n\nMoving with a sense of purpose, you survey the racks of weapons and suits of armor that line the walls of the armory, their surfaces gleaming faintly in the dim light. Your gaze lingers on a finely crafted sword, its blade etched with ancient words of power, and a suit of armour adorned with intricate designs that speak of battles long since past.\n\nCalling over one of your retinue, you select the runed sword and a sturdy suit of armour that will provide your guards with both protection and mobility for the journey ahead. With weapons and armour secured, your make way to the exit of the armoury, footsteps echoing softly against the stone floors. Stepping out into the dusty corridors of the ancient library once more, you are filled with a renewed sense of purpose, ready to embark on the next chapter of your pursuit for knowledge.}"
        es = ""
    }
    // context: sunken_library_necro_event.create.m.Screens.push().Options.Text
    {
        en = "{They better appreciate this...}"
        es = ""
    }
    // context: sunken_library_necro_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_161.png[/img]{Before setting out from the sunken library, you make your way to the chambers where your loyal servants await your command. Among them, you seek out one whose skills will prove invaluable on your journey into the unknown, a steadfast companion to accompany your quest for knowledge.\n\nYou survey the ranks of loyal servants with a thoughtful gaze, each one reliable and ready to face the dangers of the realm above. Among them, you find a servant whose unwavering loyalty and dedication set them apart from the rest, a guardian whose presence will bring you comfort on the long road ahead.\n\nWith a gesture of acknowledgment, you beckon %dude% to your side, their eyes alight with anticipation at the prospect of serving you once more. As they fall into step, you make your way to the exit of the chambers, footsteps echoing softly against the stone floors. Stepping out into the dusty corridors of the ancient library once more, you feel ready to face whatever challenges may come our way as another one of your servants joins your ever-growing retinue.}"
        es = ""
    }
    // context: sunken_library_necro_event.create.m.Screens.push().Options.Text
    {
        en = "{Now get to work!}"
        es = ""
    }
    // en = "dude"
    // FILE: scripts\events\events\dryad_tree_enter_event.nut
    // context: dryad_tree_enter_event.::inherit().create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/legend_heartwood.png[/img]{The company gather at the edge of the ancient forest, the dim glow of torches casting eerie shadows among the trees. The air is thick with tension, each sellsword's face set with a grim determination.%SPEECH_ON%We've lost too many to them%SPEECH_OFF% %randombrother% mutters, tightening the grip on their weapon.%SPEECH_ON%These farkers won't stop until every village is overrun by their cursed roots.%SPEECH_OFF%You nod in agreement. The World Tree is their heart, their source of power. If we burn it, we end this war for good. The forests will never be safe as long as it stands.\n\nA whisper of wind rustled the leaves, almost as if the forest itself was listening.\n\n%randombrother% approaches you.%SPEECH_ON%Cap'n? Are you sure about this?%SPEECH_OFF%}"
        es = ""
    }
    // context: dryad_tree_enter_event.::inherit().create.m.Screens.push().Options.Text
    {
        en = "Burn it all down!"
        es = ""
    }
    // context: dryad_tree_enter_event.::inherit().create.m.Screens.push().Options.getResult
    {
        en = "Enter"
        es = ""
    }
    // context: dryad_tree_enter_event.::inherit().create.m.Screens.push().Options.Text
    {
        en = "Let's come back once we're stronger."
        es = ""
    }
    // context: dryad_tree_enter_event.::inherit().create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/legend_heartwood_ritual.png[/img]{You push deeper into the heart of the forest, the glow of your torches barely piercing the thick fog. The ancient trees tower ominously, twisted branches forming an almost impenetrable barrier above.\n\nAs you approach the World Tree, a sense of unease settls over the group, the silence of the forest growing heavier with each step.%SPEECH_ON%Stay sharp%SPEECH_OFF%You whisper, voice tense.%SPEECH_ON%They know we're here.%SPEECH_OFF%As if by command, the forest starts to comes alive. From every direction, the Dryads emerge. Silent, ethereal figures stepping out from the trees as if they were one with the wood itself.\n\n%companyname% find themselves surrounded, the eerie eyes of your enemies glowing with an ancient fury. The smell of the air, thick with the scent of sap and earth. The rustling of leaves. The flickering of torches against the tree. You start to tighten your grip around your weapon as the first wave of Dryads lumber forward.}"
        es = ""
    }
    // en = "Fight for your lives! Fight like you've never fought before!"
    // en base_es
    // en = "Defeat"
    // en base_es
    // context: dryad_tree_enter_event.::inherit().create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/legend_heartwood_dead.png[/img]{The forest was eerily quiet after the battle. The company, bloodied and weary, stand among the fallen dryads, their breath heavy in the stillness. The remains of the World Tree looming over them, its ancient bark now scarred, broken by the clash.\n\nFrom the shadows of the trees, a lone dryad emerged, moving slowly, almost hesitantly. Their form delicate, eyes wide with confusion and sorrow. They seem lost, as if the violence had shattered something within them. %randombro%, still gripping their sword, steps forward cautiously. %SPEECH_ON%What do you want?%SPEECH_OFF% they demand, though their voice lacks the earlier bravado.\n\nThe dryad didn't respond immediately. Instead they look around at the destruction, their gaze lingering on the bodies of their fallen kin. Finally, they met the sellsword's eyes, expression one of deep sadness.%SPEECH_ON%Why?%SPEECH_OFF%They quietly mutter, their gravelly voice barely audible.%SPEECH_ON%Why have you done this?%SPEECH_OFF%The sellswords exchanged uneasy glances, their earlier resolve wavering in the face of their grief. The dryad takes another step forward, posture unthreatening but filled with a profound sense of loss.%SPEECH_ON%We were only trying to protect our home. Our lives. And now? Now there is nothing left to protect.%SPEECH_OFF%Their words hang in the air, heavy with the weight of the devastation that had been wrought. The sellswords of %companyname%, victorious but hollow, only stand in silence, their triumph now tinged with the bitter taste of regret.}"
        es = ""
    }
    // context: dryad_tree_enter_event.::inherit().create.m.Screens.push().Options.Text
    {
        en = "You can continue your fight alongside us."
        es = ""
    }
    // context: dryad_tree_enter_event.::inherit().create.m.Screens.push().Options.Text
    {
        en = "You can burn with the rest of them!"
        es = ""
    }
    // en = "Deny"
    // en = "Perhaps one day..."
    // en base_es
    // context: dryad_tree_enter_event.::inherit().create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/legend_heartwood_dead.png[/img]The sellswords, recognizing something in the Dryad's sorrowful plea, sheath their weapons. You step forward and extended a hand.%SPEECH_ON%You fought bravely,%SPEECH_OFF% You say, voice softer now.%SPEECH_ON%If you truly have nothing left here, come with us. The world outside this forest is harsh, but if your mission is to rid the world of man then there's no-one better to work with.%SPEECH_OFF%The Dryad looks up, their eyes searching your face. They see no malice, no bloodlust, only a weary soul trying to survive, much like them.\n\nAfter a moment's hesitation, they placed their hand in yours, the touch cool and delicate, like the leaves that once surrounded them."
        es = ""
    }
    // en = "Welcome to the company."
    // en base_es
    // en = "the Lost"
    // en base_es
    // context: dryad_tree_enter_event.::inherit().create.m.Screens.push().start._event.m.Dude.getBackground().m.RawDescription
    {
        en = "%name% was once a guardian of the sacred world tree Yggdrasil, deeply connected to the natural world and tasked with protecting the forest from invaders.\nThey lived in harmony with the other Dryads, using their abilities to heal the land and maintain the delicate balance of nature. However, after witnessing the destruction of their home and the loss of their kin, they found themselves at a crossroads.\nTorn between their duty to the forest and a growing curiosity about the human world, they eventually chose to join the company, hoping to understand your ways and perhaps find a new purpose beyond the confines of the forest."
        es = ""
    }
    // context: dryad_tree_enter_event.::inherit().create.m.Screens.push().start._event.m.Title
    {
        en = "It's time to leave."
        es = ""
    }
    // context: dryad_tree_enter_event.::inherit().create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/legend_heartwood_dead.png[/img]You don't think the Dryad should be left to roam the land, but you do set it free nonetheless.\n\nNo sooner than you shout the command does the company leap into action, resulting in the Dryad's swift demise. Better to leave nothing left, lest they somehow return down the road."
        es = ""
    }
    // FILE: scripts\events\events\kriegsgeist_castle_enter_event.nut
    // context: kriegsgeist_castle_enter_event.::inherit().create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_99.png[/img]{Standing before you, the stronghold of a forgotten past. From rumors, there is great treasures inside this ruins of a castle, untouched by treasure hunters as none of them return alive or are still sane of mind.\n\nYou used to think such tales were nonsense but now you've finally reached here, the chilling air, the dreadful feeling in your gut, the thought of being watched by something. It's as true as the rumors said, making you grow ever more anxious, a sentiment you're sure most of the company shares.\n\n%randombrother% approaches you.%SPEECH_ON%Cap'n? Why again must we enter this damned place? Surely nothing good can come from us tresspassing.%SPEECH_OFF%}"
        es = ""
    }
    // context: kriegsgeist_castle_enter_event.::inherit().create.m.Screens.push().Options.Text
    {
        en = "Be that as it may, we're going in. Get ready for anything."
        es = ""
    }
    // context: kriegsgeist_castle_enter_event.::inherit().create.m.Screens.push().Options.Text
    {
        en = "Aye, let's not disturb what rests here just yet."
        es = ""
    }
    // context: kriegsgeist_castle_enter_event.::inherit().create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_57.png[/img]{You enter the keep, keeping your wits about you as the company carefully advances through these hallowed grounds. You glance around as you approach a giant castle in the centre of the keep.%SPEECH_ON%Hey %randombrother%, open the doors.%SPEECH_OFF% You hear them muttering something about a 'being a farkin' chicken', but you sure-as-shit aren't about to open them yourself.\n\nAs they push open the massive, time-worn doors of the keep, the groan of rusted hinges echoes through the cold, dark surroundings. The company enters, air thick with what is certainly the passage of centuries and you swear you can hear the faint whispers of long-dead souls as you navigate the men through the ancient halls.\n\nUpon entering what you can only imagine was once a beautiful courtyard, you spot a figure ahead. Its giant spectral form draped in an ancient armor, and as it turns in welcome, their glowing eyes lock onto yours. In its hands, the prize of the keep, the entire reason you're here, a glowing halberd forged from a forgotten age wielded with a deadly intent.%SPEECH_ON%Trespassers, you shouldn't have come here. Now you'll pay for such foolishness with your lives!%SPEECH_OFF%}"
        es = ""
    }
    // context: kriegsgeist_castle_enter_event.::inherit().create.m.Screens.push().Options.Text
    {
        en = "Time to earn those crowns! Men, get into positions!"
        es = ""
    }
    // context: kriegsgeist_castle_enter_event.::inherit().create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_99.png[/img]{As the dust settles and the echoes of battle fade, the once formidable specter lies vanquished, its cursed armor shattered and the ancient halberd now in your hands. The air grows still, as if the very walls of the keep recognize your triumph.\n\nThough many of the company bear wounds, there is a palpable sense of relief. The treasure of Kriegsgeist Castle is now yours, but at what cost? Only time will tell if the true prize was worth the bloodshed.}"
        es = ""
    }
    // context: kriegsgeist_castle_enter_event.::inherit().create.m.Screens.push().Options.Text
    {
        en = "We survived, and are stronger for it."
        es = ""
    }
    // context: kriegsgeist_castle_enter_event.::inherit().create.m.Screens.push().start.List.push().text
    {
        en = "You gain [color=#456ca0]Specter's Requiem[/color]"
        es = ""
    }
    // context: kriegsgeist_castle_enter_event.::inherit().create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_99.png[/img]The cold grip of defeat tightens as the last of your company falls, their bodies claimed by the haunted grounds of Kriegsgeist Castle. The spectral warrior looms over your broken form, its hollow laughter echoing through the desolate halls. The ancient halberd gleams in the gloom, untouched and unclaimed. Perhaps one day, another will be bold enough to challenge this cursed place—but today, it belongs to the dead."
        es = ""
    }
    // FILE: scripts\events\events\legend_tournament_enter_event.nut
    // context: legend_tournament_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/legend_tournament.png[/img]{ You approach a large metal door set into a huge defensive wall. There is clearly only one way in. A guard calls down from the battlements %SPEECH_ON%Here for the tournament? Never heard of you. Prove yourselves in the southern arena before you tread these hallowed grounds.%SPEECH_OFF%}"
        es = "[img]gfx/ui/events/legend_tournament.png[/img]{ Te acercas a una gran puerta de metal encastrada en una enorme muralla defensiva. Está claro que solo hay una forma de entrar. Un guardia te grita desde las almenas %SPEECH_ON%¿Vienen al torneo? Nunca he oído hablar de ustedes. Demuestren su valía en la arena del sur antes de pisar este suelo sagrado.%SPEECH_OFF%}"
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Options.Text
    {
        en = "We must head to the arena."
        es = "Debemos ir a la arena."
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/legend_tournament.png[/img]{ You approach a large metal door set into a huge defensive wall. There is clearly only one way in. A guard calls down from the battlements gesturing towards your arena veteran %SPEECH_ON%Hail %veteran%! I heard of your performance in the arena, but who are these welps with you? Your party will need at least three veterans before we can let you in to the grand tournament. Teach them your ways and come back, we look forward to seeing you in the tourney. %SPEECH_OFF%}"
        es = ""
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Options.Text
    {
        en = "We must return to the arena."
        es = "Debemos volver a la arena."
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/legend_tournament.png[/img]{ You approach the huge defensive wall, the metal door opens without a guard in sight. As you pass through the gates a round of trumpets call out, and a voice echoes. %SPEECH_ON%Welcome %companyname% to the grand tournament!%SPEECH_OFF% A scattered round of applause follows the announcement and you head into the entrance hall.}"
        es = "[img]gfx/ui/events/legend_tournament.png[/img]{ Te acercas a la enorme muralla defensiva y la puerta de metal se abre sin que haya un guardia a la vista. Al cruzar las puertas suena una salva de trompetas y resuena una voz. %SPEECH_ON%¡Bienvenidos al gran torneo, %companyname%!%SPEECH_OFF% Al anuncio le siguen unos aplausos dispersos y te diriges al vestíbulo.}"
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Options.Text
    {
        en = "The welcome we deserve."
        es = "La bienvenida que merecemos."
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Text
    {
        // Text = "[img]gfx/ui/events/legend_tournament.png[/img]{On the other side of the hall a door opens and a confident woman strides up to you. The trumpets sound again and a voice announces Artemisia, marshal of the grand tournament. She carries herself with the bearing of a fighter, wearing a gambeson, a full scabbard and a welcoming smile. %SPEECH_ON%Good to see the renowned %companyname%, I am glad to see you have joined us among the ranks of the greatest fighters. Have you come for bragging rights, or coin? No matter, you shall find both here%SPEECH_OFF% She leads you to a window that looks down on a large grassy arena where rich patrons watch on as warriors are sparring with one another. %SPEECH_ON%We have three events to compete in today, a Show Match against a specific foe of your choosing, The Gauntlet against endless waves of humans, or The Grand Melee against a mix of all foes. Would you like to compete today? %SPEECH_OFF%} | Current Difficulty:" + crdifficulty,
        mode = "pattern"
        en = "[img]gfx/ui/events/legend_tournament.png[/img]{On the other side of the hall a door opens and a confident woman strides up to you. The trumpets sound again and a voice announces Artemisia, marshal of the grand tournament. She carries herself with the bearing of a fighter, wearing a gambeson, a full scabbard and a welcoming smile. %SPEECH_ON%Good to see the renowned %companyname%, I am glad to see you have joined us among the ranks of the greatest fighters. Have you come for bragging rights, or coin? No matter, you shall find both here%SPEECH_OFF% She leads you to a window that looks down on a large grassy arena where rich patrons watch on as warriors are sparring with one another. %SPEECH_ON%We have three events to compete in today, a Show Match against a specific foe of your choosing, The Gauntlet against endless waves of humans, or The Grand Melee against a mix of all foes. Would you like to compete today? %SPEECH_OFF%} | Current Difficulty:<crdifficulty>"
        es = ""
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Options.Text
    {
        en = "Tell me of the Grand Melee."
        es = "Háblame de la Gran Refriega."
    }
    // en = "E"
    // context: legend_tournament_enter_event.create.m.Screens.push().Options.Text
    {
        en = "Tell me of the Gauntlet."
        es = "Háblame de la Ordalía."
    }
    // en = "H"
    // context: legend_tournament_enter_event.create.m.Screens.push().Options.Text
    {
        en = "I'm interested in a Show Match."
        es = "Me interesa un combate de exhibición."
    }
    // en = "I"
    // context: legend_tournament_enter_event.create.m.Screens.push().Options.Text
    {
        en = "Increase Difficulty."
        es = ""
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Options.getResult
    {
        en = "D99"
        es = ""
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Options.Text
    {
        en = "Decrease Difficulty."
        es = ""
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Options.getResult
    {
        en = "D98"
        es = ""
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Options.Text
    {
        en = "Actually, I'm not...."
        es = "La verdad es que no..."
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/legend_tournament.png[/img]{Increase Difficulty.}"
        es = ""
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Options.Text
    {
        en = "Confirm."
        es = ""
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/legend_tournament.png[/img]{Decrease Difficulty.}"
        es = ""
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().ID
    {
        en = "D2"
        es = ""
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/legend_tournament.png[/img]{You return to the main hall and find Artemesia talking with a ground of foreign fighters while they watch a bout of the Grand Melee through the viewing windows.  She sees you return, asks her leave from the fighters and greets you with a smile. %SPEECH_ON% So the %companyname% is not satisfied with mere Show Matches. I thought I saw a spark of something more in you. Which will it be, the Grand Melee or the Gauntlet?%SPEECH_OFF%}"
        es = ""
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Options.Text
    {
        en = "Sorry, I am looking for the way out."
        es = "Perdona, estoy buscando la salida."
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/legend_tournament.png[/img]{Artemisia smiles and excitedly recites the rules of the Grand Melee %SPEECH_ON%These are the mandated rules of the Grand Melee, \n\n 1. Your company will fight round after round, against both humans and beasts of all kinds, without combat rules.  \n\n 2. The prize begins at 1000 crowns. With each battle, the difficulty will increase and the prize will double. \n\n 3. You may keep any loot you find after the battle.%SPEECH_OFF%She smiles again, with genuine interest. %SPEECH_ON%This is the most glorious of the tournament events and I am delighted to personally watch your performance.%SPEECH_OFF%}"
        es = "[img]gfx/ui/events/legend_tournament.png[/img]{Artemisia sonríe y recita con entusiasmo las reglas de la Gran Refriega %SPEECH_ON%Estas son las reglas obligatorias de la Gran Refriega: \n\n 1. Tu compañía luchará ronda tras ronda contra humanos y bestias de toda clase, sin reglas de combate.  \n\n 2. El premio empieza en 1000 coronas. Con cada batalla, la dificultad aumentará y el premio se duplicará. \n\n 3. Puedes quedarte con todo el botín que encuentres después de la batalla.%SPEECH_OFF%Vuelve a sonreír, con genuino interés. %SPEECH_ON%Esta es la más gloriosa de las pruebas del torneo y será un placer presenciar en persona tu actuación.%SPEECH_OFF%}"
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Options.Text
    {
        en = "The Grand Melee is for us, let's begin at once"
        es = "La Gran Refriega es lo nuestro, empecemos ya"
    }
    // en = "F"
    // context: legend_tournament_enter_event.create.m.Screens.push().Options.getResult._event.registerToShowAfterCombat()
    {
        en = "null"
        es = ""
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Options.Text
    {
        en = "Tell me of the Gauntlet instead"
        es = "Mejor háblame de la Ordalía"
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Options.Text
    {
        en = "What can you tell me of the Show Matches"
        es = "¿Qué me puedes contar de los combates de exhibición?"
    }
    // en = "J"
    // context: legend_tournament_enter_event.create.m.Screens.push().Options.Text
    {
        en = "Actually, I'm not..."
        es = "La verdad es que no..."
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/legend_tournament.png[/img]{After the battle you fall back to a private antechamber off the main tourney grounds. Artemisia congratulates you on a round well fought and offers you a choice to keep going with the Melee or take your prize.}"
        es = "[img]gfx/ui/events/legend_tournament.png[/img]{Después de la batalla te retiras a una antecámara privada junto al campo principal del torneo. Artemisia te felicita por una ronda bien luchada y te da a elegir entre seguir en la Refriega o llevarte tu premio.}"
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Options.Text
    {
        en = "Another round"
        es = "Otra ronda"
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Options.Text
    {
        en = "That is enough"
        es = "Es suficiente"
    }
    // en = "G"
    // context: legend_tournament_enter_event.create.m.Screens.push().ID
    {
        en = "F2"
        es = ""
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/legend_tournament.png[/img]{After the battle you are led to the warrior hall where you are congratulated by the other warriors. A tournament official congratulates you on a round well fought and offers you a choice to keep going with the Gauntlet or take your prize}"
        es = "[img]gfx/ui/events/legend_tournament.png[/img]{Después de la batalla te llevan a la sala de los guerreros, donde los demás guerreros te felicitan. Un oficial del torneo te felicita por una ronda bien luchada y te da a elegir entre seguir en la Ordalía o llevarte tu premio}"
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Options.getResult
    {
        en = "G2"
        es = ""
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_04.png[/img]{Having completed the Melee you are led as champions from the field. Artemisia personally brings you a chest full of your rewards and walks you out to the door. %SPEECH_ON%What an excellent performance, I do hope we see you again soon! Take your rest well weary warrior, you have earned your place in these halls.%SPEECH_OFF%}"
        es = "[img]gfx/ui/events/event_04.png[/img]{Tras completar la Refriega, te sacan del campo como campeones. Artemisia en persona te trae un cofre lleno de recompensas y te acompaña hasta la puerta. %SPEECH_ON%¡Qué actuación tan excelente! ¡Espero que volvamos a verte pronto! Descansa bien tras tanta fatiga; te has ganado tu lugar en estas salas.%SPEECH_OFF%}"
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Options.Text
    {
        en = "Fare well"
        es = "Que te vaya bien"
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().start.List.push().text
    {
        // text = payment + " crowns as reward"
        mode = "pattern"
        en = "<payment> crowns as reward"
        es = ""
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_04.png[/img]{Having completed the Gauntlet you are led through the main hall. Artemisia throws you a bag of coins. %SPEECH_ON%Well fought! I hope we see you in the tournament again, though I imagine you need some rest after that performance. %SPEECH_OFF%}"
        es = "[img]gfx/ui/events/event_04.png[/img]{Tras completar la Ordalía, te conducen a través del vestíbulo principal. Artemisia te lanza una bolsa de monedas. %SPEECH_ON%¡Bien luchado! Espero volver a verlos en el torneo, aunque imagino que necesitan descansar después de semejante actuación. %SPEECH_OFF%}"
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().ID
    {
        en = "G3"
        es = ""
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_04.png[/img]{The attendant guides you to a tournament official who checks a large ledger of fight results.  %SPEECH_ON% Ah yes, here you are. The %companyname%, took part in a small Show Match. Here is your reward.%SPEECH_OFF% The official hands a pouch to you, and the attendant leads you back out through the main door of the tournament.}"
        es = "[img]gfx/ui/events/event_04.png[/img]{El asistente te guía hasta un oficial del torneo, que consulta un gran libro de registro con los resultados de los combates.  %SPEECH_ON% Ah, sí, aquí están. %companyname%, participó en un pequeño combate de exhibición. Aquí tienen su recompensa.%SPEECH_OFF% El oficial te entrega una bolsa y el asistente te acompaña de vuelta a la salida por la puerta principal del torneo.}"
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/legend_tournament.png[/img]{Artemisia sighs a little before repeating a speech she has clearly given many times %SPEECH_ON%The rules of the Gauntlet are simple, \n\n 1. Fight as many battles in a row as you can. \n\n 2. You will fight a mix of human competitors from across the lands without combat rules. \n\n 2. The prize begins at 250 crowns, each battle the difficulty will increase and the prize will double.%SPEECH_OFF%}"
        es = ""
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Options.Text
    {
        en = "Lets begin the Gauntlet"
        es = "Empecemos la Ordalía"
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Options.Text
    {
        en = "Tell me of the Grand Melee instead."
        es = "Mejor háblame de la Gran Refriega."
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Options.Text
    {
        en = "Perhaps just a Show Match."
        es = "Quizá solo un combate de exhibición."
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/legend_tournament.png[/img]{Artemisia nods at your choice, though you detect some disapointment. %SPEECH_ON%Show Matches are our most basic format, \n\n 1. Fight as many battles in a row as you can.  \n\n  2. Each round you choose what kind of enemy you'll fight against \n\n 3. The prize begins at 100 crowns, each battle the difficulty will increase and the prize will double. \n\n 4. No looting.%SPEECH_OFF%}"
        es = "[img]gfx/ui/events/legend_tournament.png[/img]{Artemisia asiente ante tu elección, aunque notas cierta decepción. %SPEECH_ON%Los combates de exhibición son nuestro formato más básico: \n\n 1. Libra tantas batallas seguidas como puedas.  \n\n  2. En cada ronda eliges contra qué tipo de enemigo lucharás \n\n 3. El premio empieza en 100 coronas; con cada batalla, la dificultad aumentará y el premio se duplicará. \n\n 4. No hay saqueo.%SPEECH_OFF%}"
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Options.Text
    {
        en = "Sounds easy, I'm in"
        es = "Parece fácil, me apunto"
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Options.Text
    {
        en = "Sounds too predictable, tell me of the Gauntlet instead."
        es = "Suena demasiado previsible; mejor háblame de la Ordalía."
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Options.Text
    {
        en = "Sounds far too boring, tell me of the Grand Melee instead."
        es = "Suena aburridísimo; mejor háblame de la Gran Refriega."
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Options.Text
    {
        en = "I think we might need to leave and prepare."
        es = "Creo que deberíamos irnos a prepararnos."
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/legend_tournament.png[/img]{Artemisia leads you to one of the smaller tournament fields, she seems distracted or perhaps a little bored.%SPEECH_ON%Good luck with your show, I must return to the Grand Melee, I will leave you in the capable hands of an attendent.%SPEECH_OFF% She turns quickly and heads back to the grand hall towards the cheering crowds. An attendant had been standing so still by the wall you had not noticed them, they step forward with the neutral expression of one long wearied by a repeatitive task and asks very matter of factly.%SPEECH_ON%Which enemy would you like to fight?%SPEECH_OFF%}"
        es = "[img]gfx/ui/events/legend_tournament.png[/img]{Artemisia te conduce a uno de los campos más pequeños del torneo; parece distraída, o quizá un poco aburrida.%SPEECH_ON%Suerte con su exhibición. Debo volver a la Gran Refriega; los dejo en las capaces manos de un asistente.%SPEECH_OFF% Se da la vuelta con rapidez y regresa al gran salón, hacia el griterío del público. Junto a la pared había un asistente tan quieto que no habías reparado en su presencia; da un paso al frente con la expresión neutra de quien lleva mucho tiempo harto de una tarea repetitiva y pregunta sin rodeos.%SPEECH_ON%¿Contra qué enemigo les gustaría luchar?%SPEECH_OFF%}"
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Options.Text
    {
        en = "Let me pick."
        es = "Déjame elegir."
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Options.getResult
    {
        en = "J2"
        es = ""
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Options.Text
    {
        en = "Just choose for me."
        es = "Elige tú por mí."
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Options.getResult._event.registerToShowAfterCombat()
    {
        en = "J3"
        es = ""
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Options.Text
    {
        en = "I'd prefer to return to Artemisia."
        es = "Prefiero volver con Artemisia."
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/legend_tournament.png[/img]{The attendant is unphased by your decision and merely repeats %SPEECH_ON%Which enemy would you like to fight?%SPEECH_OFF%}"
        es = "[img]gfx/ui/events/legend_tournament.png[/img]{Tu decisión no inmuta al asistente, que se limita a repetir %SPEECH_ON%¿Contra qué enemigo les gustaría luchar?%SPEECH_OFF%}"
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Options.Text
    {
        en = "Greenskins"
        es = "Pieles verdes"
    }
    // en = "K"
    // context: legend_tournament_enter_event.create.m.Screens.push().Options.Text
    {
        en = "The Undead"
        es = "Los no muertos"
    }
    // en = "L"
    // context: legend_tournament_enter_event.create.m.Screens.push().Options.Text
    {
        en = "Beasts"
        es = "Bestias"
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Options.getResult
    {
        en = "M"
        es = ""
    }
    // en = "Humans"
    // context: legend_tournament_enter_event.create.m.Screens.push().Options.getResult
    {
        en = "N"
        es = ""
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Options.Text
    {
        en = "I'd prefer to return to Artemisia"
        es = "Prefiero volver con Artemisia"
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/legend_tournament.png[/img]{After the match you are led back to a small room, the attendant asks if you'd like another Show Match or receive your reward.}"
        es = "[img]gfx/ui/events/legend_tournament.png[/img]{Después del combate te llevan de vuelta a una pequeña sala, donde el asistente te pregunta si quieres otro combate de exhibición o recibir tu recompensa.}"
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Options.Text
    {
        en = "Let me pick"
        es = "Déjame elegir"
    }
    // en = "P"
    // context: legend_tournament_enter_event.create.m.Screens.push().Options.Text
    {
        en = "Just choose for me"
        es = "Elige tú por mí"
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Options.Text
    {
        en = "We're done here"
        es = "Aquí hemos terminado"
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/legend_tournament.png[/img]{The attendant appears unmoved by your choice. %SPEECH_ON%Very good, any preference to the kind of Greenskins?%SPEECH_OFF%}"
        es = "[img]gfx/ui/events/legend_tournament.png[/img]{El asistente no parece inmutarse ante tu elección. %SPEECH_ON%Muy bien, ¿alguna preferencia en cuanto al tipo de Pieles verdes?%SPEECH_OFF%}"
    }
    // en = "Goblins"
    // en base_es
    // en = "Berserkers"
    // context: legend_tournament_enter_event.create.m.Screens.push().Options.Text
    {
        en = "Warriors"
        es = "Guerreros"
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Options.Text
    {
        en = "You decide, any will do"
        es = "Decide tú, cualquiera vale"
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Options.Text
    {
        en = "On second thought, perhaps not Greenskins"
        es = "Pensándolo mejor, quizá Pieles verdes no"
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/legend_tournament.png[/img]{The attendant does not react to your ghoulish request. %SPEECH_ON%Very good, any preference to the kind of abomination?%SPEECH_OFF%}"
        es = "[img]gfx/ui/events/legend_tournament.png[/img]{El asistente no reacciona ante tu macabra petición. %SPEECH_ON%Muy bien, ¿alguna preferencia en cuanto al tipo de abominación?%SPEECH_OFF%}"
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Options.Text
    {
        en = "Ancient Legions"
        es = "Legiones antiguas"
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Options.Text
    {
        en = "The Embalmed"
        es = "Los embalsamados"
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Options.Text
    {
        en = "Perhaps not the undead"
        es = "Quizá los no muertos no"
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/legend_tournament.png[/img]{The attendant does not skip a beat. %SPEECH_ON%Very well, what kind of of beast?%SPEECH_OFF%}"
        es = "[img]gfx/ui/events/legend_tournament.png[/img]{El asistente no titubea ni un instante. %SPEECH_ON%Muy bien, ¿qué tipo de bestia?%SPEECH_OFF%}"
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Options.Text
    {
        en = "An unhold"
        es = "Un unhold"
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Options.Text
    {
        en = "A spider"
        es = "Una araña"
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Options.Text
    {
        en = "A wolf"
        es = "Un lobo"
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Options.Text
    {
        en = "A wyrm"
        es = "Una sierpe"
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Options.Text
    {
        en = "Perhaps not a beast"
        es = "Quizá una bestia no"
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/legend_tournament.png[/img]{The attendant barely moves. %SPEECH_ON%Not a problem, any preference to which humans you fight?%SPEECH_OFF%}"
        es = "[img]gfx/ui/events/legend_tournament.png[/img]{El asistente apenas se mueve. %SPEECH_ON%No hay problema, ¿alguna preferencia en cuanto a contra qué humanos luchar?%SPEECH_OFF%}"
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Options.Text
    {
        en = "Civilised folk"
        es = "Gente civilizada"
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Options.getResult
    {
        en = "O"
        es = ""
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Options.Text
    {
        en = "Outlaws"
        es = "Proscritos"
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Options.Text
    {
        en = "You decide"
        es = "Decide tú"
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Options.Text
    {
        en = "On second thought, perhaps something else"
        es = "Pensándolo mejor, quizá otra cosa"
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/legend_tournament.png[/img]{The attendant barely moves %SPEECH_ON%Not a problem, any preference to which humans you fight?%SPEECH_OFF%}"
        es = "[img]gfx/ui/events/legend_tournament.png[/img]{El asistente apenas se mueve %SPEECH_ON%No hay problema, ¿alguna preferencia en cuanto a contra qué humanos luchar?%SPEECH_OFF%}"
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Options.Text
    {
        en = "A Noble House"
        es = "Una casa noble"
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Options.Text
    {
        en = "A City State"
        es = "Una ciudad-estado"
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Options.Text
    {
        en = "Military"
        es = ""
    }
    // en = "Civilians"
    // context: legend_tournament_enter_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/legend_tournament.png[/img]{The attendant shifts slightly but says nothing. %SPEECH_ON%Not a problem, any preference to the kind of Outlaw?%SPEECH_OFF%}"
        es = "[img]gfx/ui/events/legend_tournament.png[/img]{El asistente se mueve ligeramente, pero no dice nada. %SPEECH_ON%No hay problema, ¿alguna preferencia en cuanto al tipo de forajido?%SPEECH_OFF%}"
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Options.Text
    {
        en = "A Bandit Gang"
        es = "Una banda de salteadores"
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Options.Text
    {
        en = "A Barbarian Tribe"
        es = "Una tribu bárbara"
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Options.Text
    {
        en = "A Nomad Tribe"
        es = "Una tribu nómada"
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Options.Text
    {
        en = "Northern Chosens"
        es = ""
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Options.Text
    {
        en = "Central Chosens"
        es = ""
    }
    // context: legend_tournament_enter_event.create.m.Screens.push().Options.Text
    {
        en = "Sountern Chosens"
        es = ""
    }
    // context: legend_tournament_enter_event.selectFight.p.CombatID
    {
        en = "Legend Tournament"
        es = ""
    }
    // en = "veteran"
    // FILE: scripts\events\events\necro_lorekeeper_intro_event.nut
    // context: necro_lorekeeper_intro_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_173.png[/img]{For centuries, the presence of the Lorekeeper had haunted the desolate halls of their sunken library. First, bound by its lust for knowledge, and then to guard their treasured tomes. Yet, as the shadows lengthened and the whispers of the dead grew louder, a malevolent force stirred within the heart of the buried repository. \n\nDriven by an insatiable hunger for knowledge and fueled by the dark energies that pulsed within their undead form, the Lorekeeper's once dormant spirit awakened with a newfound purpose. No longer content to linger in their sandy tomb, they fixed their spectral gaze upon the wealth of knowledge awaiting beyond their previous confines. \n\nEmerging from the sunken remains of the library, the Lorekeeper gathered their loyal servants to its side. Initially assigned to carrying the most important of its literary treasures, they also signalled the start of an army of undead, soon to march upon the world of the living. \n\nWith each step they took, the ground darkened beneath their feet, and the air grew thick with the stench of decay. As the sun set on the horizon and darkness descended upon the land, the stage was set for a campaign that would determine the fate of both the living and the dead. \n\nThe Lorekeeper's reign of terror had begun, and the world soon understand the power that once lay dormant under the sandy dunes of the south.}"
        es = ""
    }
    // context: necro_lorekeeper_intro_event.create.m.Screens.push().Options.Text
    {
        en = "Time to 'aquire' some new reading material..."
        es = ""
    }
    // context: necro_lorekeeper_intro_event.onPrepare.m.Title
    {
        en = "A Wealth of Knowledge Awaits"
        es = ""
    }
    // FILE: scripts\events\events\necro_recruit_undead_event.nut
    // context: necro_recruit_undead_event.create.m.Title
    {
        en = "Well What Do We Have Here"
        es = ""
    }
    // context: necro_recruit_undead_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_29.png[/img]As you walk along the road, {you can't help but notice a shifting figure moving out of the corner of your eye. | a small shape darting in and out of your vision. | a lumbering mass traipsing through the field.} On closer inspection it seems a member of the undead has lost their way - just as a sheep jumps the paddock and wanderers aimlessly before being stolen or killed.\n\n It is hard to say where this one came from, perhaps a {nearby battlefield | mass grave | far off place | raided farmstead | shallow ditch | shallow grave}. Either way, they would make a good addition to %companyname% to bolster your horde."
        es = "[img]gfx/ui/events/event_29.png[/img]Mientras avanzas por el camino, {no puedes evitar fijarte en una figura que se mueve por el rabillo del ojo. | ves una pequeña silueta que entra y sale de tu campo de visión. | divisas una masa pesada que avanza a trompicones por el campo.} Al mirar más de cerca, parece que un no muerto se ha extraviado, igual que una oveja que salta el cercado y vaga sin rumbo hasta que la roban o la matan.\n\n Es difícil saber de dónde ha salido, quizá de {un campo de batalla cercano | una fosa común | algún lugar lejano | una granja saqueada | una zanja poco profunda | una tumba poco profunda}. Sea como sea, sería una buena incorporación para %companyname% y reforzaría tu horda."
    }
    // context: necro_recruit_undead_event.create.m.Screens.push().Options.Text
    {
        en = "I shall call you... %joiner%!"
        es = "Te llamaré... ¡%joiner%!"
    }
    // context: necro_recruit_undead_event.create.m.Screens.push().Options.Text
    {
        en = "Leave it to wander."
        es = "Que siga vagando."
    }
    // en = "joiner"
    // FILE: scripts\events\events\sellswords_intro_event.nut
    // context: sellswords_intro_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_80.png[/img] The crisp morning breeze fills your lungs as dawn breaks on the horizon, marking the beginning of a new chapter in your life.\n\nAfter years of fighting in the blood-soaked fields for scant rewards, you've finally amassed enough crowns to forge your own mercenary company. With you stand %bro1%, %bro2%, and %bro3%, battle-hardened companions who you've shared many a battlefield with, and with them you'll share many more. Now, as their commander, you lead the %companyname%.\n\nAs you journey across these lands, your first task is to bolster your ranks. In the towns and villages, you'll find many eager recruits, though most are untested in the ways of war. Whether driven by desperation or the allure of quick riches, many will not survive their first battle. Yet, do not let this dishearten you. This is the life of a mercenary, and in every village, there are always new souls ready to embrace the dangers and opportunities of this brutal profession.\n\nThese are perilous times. Bandits and marauders lie in wait along the roads, wild beasts haunt the shadowy forests, and orcish hordes stir restlessly on the fringes of civilization. Whispers of dark magic circulate, telling of the dead rising from their graves. But where there is danger, there is also opportunity. Whether you take on contracts in the towns and cities or venture out on your own to plunder and explore, there is no shortage of ways to earn a fortune.\n\nYour men await your command, ready to live and die under the banner of the %companyname%."
        es = ""
    }
    // context: sellswords_intro_event.create.m.Screens.push().Options.Text
    {
        en = "Onwards!"
        es = "¡Adelante!"
    }
    // en = "The <this.World.Assets.getName()>"
    // en = "bro1"
    // context: sellswords_intro_event.onPrepareVariables._vars.push()
    {
        en = "bro2"
        es = ""
    }
    // context: sellswords_intro_event.onPrepareVariables._vars.push()
    {
        en = "bro3"
        es = ""
    }
    // FILE: scripts\events\events\special\crcheck_difficulty_event.nut
    // context: crcheck_difficulty_event.create.m.Title
    {
        en = "Difficulty Customization"
        es = ""
    }
    // context: crcheck_difficulty_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_64.png[/img]This is a periodical event, which procs every 50 days, the aim of which is to help you adjust the difficulty of the game on the fly.\n\nThis event does not change your selected difficulty and instead adjusts your party strength (combat rating) resulting in enemy parties being easier or harder depending on the multiplier.\n\nThe difficulty adjustment is determined by the most recent choice."
        es = ""
    }
    // context: crcheck_difficulty_event.create.m.Screens.push().Options.Text
    {
        en = "I'm ready to pick my difficulty."
        es = ""
    }
    // context: crcheck_difficulty_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_64.png[/img]Again, just to reiterate, this event does not change your selected COMBAT difficulty that you picked at the start of the game, it only adjusts your party strength. The difficulty adjustment is determined by the most recent choice.\n\nThe mod is balanced around the Normal rating of 85%, for best results I'd recommend you keep it on that. That being said, the option to change it on the fly is here for that specific reason. If you're finding the game too easy or too hard, feel free to adjust the enemy scaling.[/p]"
        es = ""
    }
    // context: crcheck_difficulty_event.create.m.Screens.push().Options.Text
    {
        en = "Beginner (55%)"
        es = ""
    }
    // en = "D1"
    // context: crcheck_difficulty_event.create.m.Screens.push().Options.Text
    {
        en = "Easy (70%)"
        es = ""
    }
    // context: crcheck_difficulty_event.create.m.Screens.push().Options.Text
    {
        en = "Normal (85%, default)"
        es = ""
    }
    // context: crcheck_difficulty_event.create.m.Screens.push().Options.getResult
    {
        en = "D3"
        es = ""
    }
    // context: crcheck_difficulty_event.create.m.Screens.push().Options.Text
    {
        en = "Hard (100%)"
        es = ""
    }
    // context: crcheck_difficulty_event.create.m.Screens.push().Options.getResult
    {
        en = "D4"
        es = ""
    }
    // context: crcheck_difficulty_event.create.m.Screens.push().Options.Text
    {
        en = "Extreme (115%)"
        es = ""
    }
    // context: crcheck_difficulty_event.create.m.Screens.push().Options.getResult
    {
        en = "D5"
        es = ""
    }
    // context: crcheck_difficulty_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_24.png[/img]Beginner difficulty set.\n\nWe forge our path through steel and sweat, earning honor with every battle."
        es = ""
    }
    // context: crcheck_difficulty_event.create.m.Screens.push().Options.Text
    {
        en = "Let's continue our journey."
        es = ""
    }
    // en = "<actor:str> gains <v:val_tag> Max Fatigue"
    // en base_es
    // en = "<actor:str> gains <v:val_tag> Initiative"
    // en base_es
    // en = "<actor:str> gains <v:val_tag> Hitpoints"
    // en base_es
    // en = "<actor:str> gains <v:val_tag> Resolve"
    // en base_es
    // context: crcheck_difficulty_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_24.png[/img]Easy difficulty set.\n\nWhen the world turns against us, we stand firm, united by our resolve and our blades."
        es = ""
    }
    // context: crcheck_difficulty_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_24.png[/img]Normal difficulty set.\n\nIn every contract, we find purpose; in every victory, we find glory."
        es = ""
    }
    // context: crcheck_difficulty_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_24.png[/img]Hard difficulty set.\n\nOur strength is not just in our swords, but in the bonds we share as comrades."
        es = ""
    }
    // context: crcheck_difficulty_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_24.png[/img]Extreme difficulty set.\n\nWe live by the sword, but our legacy is written in the legends we leave behind."
        es = ""
    }
    // FILE: scripts\events\events\ssu_dryad_event.nut
    // context: ssu_dryad_event.create.m.Title
    {
        en = "The Awakening"
        es = ""
    }
    // context: ssu_dryad_event.create.m.Screens.push().Text
    {
        en = "[img]gfx/ui/events/event_128.png[/img]For countless generations, the Heartwoods have stood as a haven of untamed nature, protected by the Dryads who dwell within its ancient groves. But the peace of the forest is under siege. Human settlements spread like wildfire, their axes and torches cutting deeper into the heart of the woodland with each passing day. Sacred trees are felled to fuel their forges, and once-pristine streams are polluted by their heedless ways.\n\nThe Dryads have long held their wrath in check, hoping that humans would come to respect the natural order. But patience has given way to fury. The forest stirs, and its guardians rise with it. Warriors from a time long past—each Dryad prepares to defend their ancestral home from the encroaching invaders.\n\nThis is no longer a time for silent protection. The balance of the land has been shattered, and the Dryads will no longer allow the desecration of their sacred home. The invaders will be driven back, their settlements reduced to ruins, and the forest will be restored to its former glory. With the ancient power of nature at their command, the Dryads will fight to reclaim what is rightfully theirs."
        es = ""
    }
    // context: ssu_dryad_event.create.m.Screens.push().Options.Text
    {
        en = "Time to get to work!"
        es = ""
    }
    // en = "home"
    // FILE: scripts\items\accessory\militia_armband_item.nut
    // context: militia_armband_item.create.m.Name
    {
        en = "Militia Armband"
        es = "Brazalete de la milicia"
    }
    // context: militia_armband_item.create.m.Description
    {
        en = "A crimson armband signaling membership for militias incapable of requisitioning proper uniforms."
        es = ""
    }
    // en = "image"
    // FILE: scripts\items\ammo\forest_heart_ammo.nut
    // en = "Heart of the Forest"
    // en base_es
    // context: forest_heart_ammo.create.m.Description
    {
        en = "The life and soul of the forest, used for casting Dryad magic. Is automatically refilled after each battle if you have enough ammunition."
        es = ""
    }
    // context: forest_heart_ammo.getTooltip.result.push().text
    {
        // text = "Contains enough power for [color=%positive%]" + this.m.Ammo + "[/color] uses"
        mode = "pattern"
        en = "Contains enough power for [color=%positive%]<this.m.Ammo>[/color] uses"
        es = ""
    }
    // context: forest_heart_ammo.getTooltip.result.push().text
    {
        en = "[color=%negative%]Is dull and useless[/color]"
        es = ""
    }
    // FILE: scripts\items\ammo\quiver_of_bleeding_arrows.nut
    // context: quiver_of_bleeding_arrows.create.m.Name
    {
        en = "Quiver of Serrated Arrows"
        es = "Carcaj de flechas dentadas"
    }
    // context: quiver_of_bleeding_arrows.create.m.Description
    {
        en = "A quiver of arrows, with arrowheads made of sharp serrated metal.\nIt will cause targets to gain a stacking bleed debuff, causing 10 damage per stack for 2 turns.\nEach ammo refilled costs thrice as much compared to conventional ammunition.\nIs automatically refilled after each battle if you have enough ammunition."
        es = ""
    }
    // context: quiver_of_bleeding_arrows.getTooltip.result.push().text
    {
        // text = "Contains [color=%positive%]" + this.m.Ammo + "[/color] arrows"
        mode = "pattern"
        en = "Contains [color=%positive%]<this.m.Ammo>[/color] arrows"
        es = ""
    }
    // context: quiver_of_bleeding_arrows.getTooltip.result.push().text
    {
        en = "[color=%negative%]Is empty and useless[/color]"
        es = "[color=%negative%]Está vacío y es inútil[/color]"
    }
    // FILE: scripts\items\ammo\quiver_of_bleeding_bolts.nut
    // context: quiver_of_bleeding_bolts.create.m.Name
    {
        en = "Quiver of Serrated Bolts"
        es = "Carcaj de virotes dentados"
    }
    // context: quiver_of_bleeding_bolts.create.m.Description
    {
        en = "A quiver of bolts with arrowheads made of sharp serrated metal.\nIt will cause targets to gain a stacking bleed debuff, causing 10 damage per stack for 2 turns.\nEach ammo refilled costs thrice as much compared to conventional ammunition.\nIs automatically refilled after each battle if you have enough ammunition."
        es = ""
    }
    // context: quiver_of_bleeding_bolts.getTooltip.result.push().text
    {
        // text = "Contains [color=%positive%]" + this.m.Ammo + "[/color] bolts"
        mode = "pattern"
        en = "Contains [color=%positive%]<this.m.Ammo>[/color] bolts"
        es = ""
    }
    // FILE: scripts\items\ammo\quiver_of_fire_arrows.nut
    // context: quiver_of_fire_arrows.create.m.Name
    {
        en = "Quiver of Fire Arrows"
        es = "Carcaj de flechas de fuego"
    }
    // context: quiver_of_fire_arrows.create.m.Description
    {
        en = "A quiver of arrows with a oiled tip and a sparker on the rim.\nIt will inflict an additional 50% of damage as fire damage and ignite the ground the target stands on for 2 turns, does extra damage against undead and trees.\nCan cause fire related injuries.\nEach ammo refilled costs thrice as much compared to conventional ammunition.\nIs automatically refilled after each battle if you have enough ammunition."
        es = ""
    }
    // FILE: scripts\items\ammo\quiver_of_fire_bolts.nut
    // context: quiver_of_fire_bolts.create.m.Name
    {
        en = "Quiver of Fire Bolts"
        es = "Carcaj de virotes de fuego"
    }
    // context: quiver_of_fire_bolts.create.m.Description
    {
        en = "A quiver of bolts with a oiled tip and a sparker on the rim.\nIt will inflict an additional 50% of damage as fire damage and ignite the ground the target stands on for 2 turns, does extra damage against undead and trees.\nCan cause fire related injuries.\nEach ammo refilled costs thrice as much compared to conventional ammunition.\nIs automatically refilled after each battle if you have enough ammunition."
        es = ""
    }
    // FILE: scripts\items\ammo\quiver_of_freezing_arrows.nut
    // context: quiver_of_freezing_arrows.create.m.Name
    {
        en = "Quiver of Freezing Arrows"
        es = "Carcaj de flechas congelantes"
    }
    // context: quiver_of_freezing_arrows.create.m.Description
    {
        en = "A quiver of arrows, the heads of which are tipped by the Ebonice of the North.\nIt will chill targets for up to two turns, reducing their action points by 3 and initiative by 30.\nEach ammo refilled costs thrice as much compared to conventional ammunition.\nIs automatically refilled after each battle if you have enough ammunition."
        es = ""
    }
    // FILE: scripts\items\ammo\quiver_of_freezing_bolts.nut
    // context: quiver_of_freezing_bolts.create.m.Name
    {
        en = "Quiver of Freezing bolts"
        es = "Carcaj de virotes congelantes"
    }
    // context: quiver_of_freezing_bolts.create.m.Description
    {
        en = "A quiver of bolts, the heads of which are tipped by the Ebonice of the North.\nIt will chill targets for up to two turns, reducing their action points by 3 and initiative by 30.\nEach ammo refilled costs thrice as much compared to conventional ammunition.\nIs automatically refilled after each battle if you have enough ammunition."
        es = ""
    }
    // FILE: scripts\items\ammo\quiver_of_phantom_arrows.nut
    // context: quiver_of_phantom_arrows.create.m.Name
    {
        en = "Quiver of Phantom Arrows"
        es = "Carcaj de flechas fantasma"
    }
    // context: quiver_of_phantom_arrows.create.m.Description
    {
        en = "A quiver of quietly humming ghostly arrows. You can't see these translucent arrows clearly, with them constantly flickering in and out of your vision as you gaze upon them. What you can clearly see however is the power that they contain.\nFires 2 additional phantom arrows, their damage is based on how many consecutive hits you've performed.\nEach ammo refilled costs thrice as much compared to conventional ammunition.\nIs automatically refilled after each battle if you have enough ammunition."
        es = ""
    }
    // FILE: scripts\items\ammo\quiver_of_phantom_bolts.nut
    // context: quiver_of_phantom_bolts.create.m.Name
    {
        en = "Quiver of Phantom Bolts"
        es = "Carcaj de virotes fantasma"
    }
    // context: quiver_of_phantom_bolts.create.m.Description
    {
        en = "A quiver of quietly humming ghostly bolts. You can't see these translucent bolts clearly, with them constantly flickering in and out of your vision as you gaze upon them. What you can clearly see however is the power that they contain.\nFires 2 additional phantom bolts, their damage is based on how many consecutive hits you've performed.\nEach ammo refilled costs thrice as much compared to conventional ammunition.\nIs automatically refilled after each battle if you have enough ammunition."
        es = ""
    }
    // FILE: scripts\items\ammo\quiver_of_poisoned_arrows.nut
    // context: quiver_of_poisoned_arrows.create.m.Name
    {
        en = "Quiver of Poisoned Arrows"
        es = "Carcaj de flechas envenenadas"
    }
    // context: quiver_of_poisoned_arrows.create.m.Description
    {
        en = "A quiver of arrows, taken from the corpse of a dead Goblin.\nIt contains a liquid filling the bottom of the quiver to quickly apply the Goblin's poison to inserted arrows, the poison lasts for 3 turns.\nEach ammo refilled costs thrice as much compared to conventional ammunition.\nIs automatically refilled after each battle if you have enough ammunition."
        es = ""
    }
    // FILE: scripts\items\ammo\quiver_of_poisoned_bolts.nut
    // context: quiver_of_poisoned_bolts.create.m.Name
    {
        en = "Quiver of Poisoned Bolts"
        es = "Carcaj de virotes envenenados"
    }
    // context: quiver_of_poisoned_bolts.create.m.Description
    {
        en = "A quiver of bolts, taken from the corpse of a dead Goblin.\nIt contains a liquid filling the bottom of the quiver to quickly apply the Goblin's poison to inserted bolts, the poison lasts for 3 turns.\nEach ammo refilled costs thrice as much compared to conventional ammunition.\nIs automatically refilled after each battle if you have enough ammunition."
        es = ""
    }
    // FILE: scripts\items\armor\greenskins\cr_orc_berserker_light_armor.nut
    // en = "Trophy Bones"
    // en base_es
    // FILE: scripts\items\armor\greenskins\cr_orc_berserker_medium_armor.nut
    // en = "Bone Armor"
    // en base_es
    // FILE: scripts\items\armor\greenskins\cr_orc_grunt_heavy_armor.nut
    // en = "Metal Plated Hide Armor"
    // en base_es
    // FILE: scripts\items\armor\greenskins\cr_orc_grunt_light_armor.nut
    // en = "Hide Armor"
    // en base_es
    // FILE: scripts\items\armor\greenskins\cr_orc_packleader_heavy_armor.nut
    // en = "Looted Plate Armor"
    // en base_es
    // FILE: scripts\items\armor\greenskins\cr_orc_packleader_light_armor.nut
    // en = "Looted Scale Armor"
    // en base_es
    // FILE: scripts\items\armor\greenskins\cr_orc_packleader_medium_armor.nut
    // en = "Looted Reinforced Mail"
    // en base_es
    // FILE: scripts\items\armor\guerdan_armor.nut
    // en = "Heavy Armor"
    // en base_es
    // FILE: scripts\items\helmets\cr_helmet_orc_bear_head_helm.nut
    // en = "Helmet"
    // en base_es
    // FILE: scripts\items\helmets\cr_helmet_orc_faceplate_helm.nut
    // en = "Metal Plated Helmet"
    // en base_es
    // FILE: scripts\items\helmets\cr_helmet_orc_packleader_heavy_helm.nut
    // en = "Metal Plate Helmet"
    // en base_es
    // FILE: scripts\items\helmets\cr_helmet_orc_packleader_medium_helm.nut
    // en = "Looted Kettle Hat"
    // en base_es
    // FILE: scripts\items\legend_armor\armor_upgrades\dryad_pauldrons_archer.nut
    // context: dryad_pauldrons_archer.create.m.Name
    {
        en = "Greenwood Archer's Pauldrons"
        es = "Espaldares de arquero del bosque verde"
    }
    // context: dryad_pauldrons_archer.create.m.Description
    {
        en = "Tough yet flexible wooden pauldrons. Whatever magic was used to craft them seems to have lingered, slowly regrowing them when damaged."
        es = ""
    }
    // context: dryad_pauldrons_archer.getTooltip.result.push().text
    {
        en = "Repairs [color=%positive%]5[/color] armour each turn"
        es = ""
    }
    // context: dryad_pauldrons_archer.onTurnStart.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorized(this.m.Name, "#1e468f") + " repaired for " + bodyAdded + " points");
        mode = "pattern"
        en = "<this.Const.UI.getColorized(this.m.Name, #1e468f)> repaired for <bodyAdded> points"
        es = ""
    }
    // FILE: scripts\items\legend_armor\armor_upgrades\dryad_pauldrons_grunt.nut
    // context: dryad_pauldrons_grunt.create.m.Name
    {
        en = "Greenwood Pauldrons"
        es = "Espaldares del bosque verde"
    }
    // FILE: scripts\items\legend_armor\armor_upgrades\dryad_pauldrons_shaman.nut
    // context: dryad_pauldrons_shaman.create.m.Name
    {
        en = "Greenwood Shaman Pauldrons"
        es = "Espaldares de chamán del bosque verde"
    }
    // FILE: scripts\items\legend_armor\armor_upgrades\dryad_pauldrons_tamer.nut
    // context: dryad_pauldrons_tamer.create.m.Name
    {
        en = "Greenwood Tamer's Pauldrons"
        es = "Espaldares de domador del bosque verde"
    }
    // FILE: scripts\items\legend_armor\armor_upgrades\dryad_pauldrons_warrior.nut
    // context: dryad_pauldrons_warrior.create.m.Name
    {
        en = "Greenwood Warrior's Pauldrons"
        es = "Espaldares de guerrero del bosque verde"
    }
    // FILE: scripts\items\legend_armor\chain\cr_armor_hauberk_sleevless_named.nut
    // en = "Mercenary Coat"
    // en base_es
    // en = "Sellsword's Hide"
    // en base_es
    // en = "Layered Armor"
    // en base_es
    // en = "Plated Coat"
    // en base_es
    // context: cr_armor_hauberk_sleevless_named.create.m.Description
    {
        en = "Truly fit for a knight, this sleevless mail hauberk is made from the highest quality materials and boasts precious decorations and ornaments."
        es = ""
    }
    // context: cr_armor_hauberk_sleevless_named.create.m.ArmorDescription
    {
        en = "Includes a sleevless mail hauberk made from the highest quality materials and boasts precious decorations and ornaments."
        es = ""
    }
    // FILE: scripts\items\legend_armor\chain\dryad_chain_archer.nut
    // context: dryad_chain_archer.create.m.Name
    {
        en = "Greenwood Archer's Gorget"
        es = "Gola de arquero del bosque verde"
    }
    // context: dryad_chain_archer.create.m.Description
    {
        en = "A thick wooden gorget. Whatever magic was used to craft it seems to have lingered, slowly regrowing the armour when damaged."
        es = ""
    }
    // FILE: scripts\items\legend_armor\chain\dryad_chain_grunt.nut
    // context: dryad_chain_grunt.create.m.Name
    {
        en = "Greenwood Gorget"
        es = "Gola del bosque verde"
    }
    // FILE: scripts\items\legend_armor\chain\dryad_chain_shaman.nut
    // context: dryad_chain_shaman.create.m.Name
    {
        en = "Greenwood Shaman's Gorget"
        es = "Gola de chamán del bosque verde"
    }
    // FILE: scripts\items\legend_armor\chain\dryad_chain_tamer.nut
    // context: dryad_chain_tamer.create.m.Name
    {
        en = "Greenwood Tamer's Gorget"
        es = "Gola de domador del bosque verde"
    }
    // FILE: scripts\items\legend_armor\chain\dryad_chain_warrior.nut
    // context: dryad_chain_warrior.create.m.Name
    {
        en = "Greenwood Warrior's Gorget"
        es = "Gola de guerrero del bosque verde"
    }
    // FILE: scripts\items\legend_armor\cloak\dryad_cloak_archer.nut
    // context: dryad_cloak_archer.create.m.Name
    {
        en = "Greenwood Archer's Cloak"
        es = "Capa de arquero del bosque verde"
    }
    // context: dryad_cloak_archer.create.m.Description
    {
        en = "A magnificent growth of plants which feels as tough as it is intimiating to your enemies. Whatever magic was used to craft it seems to have lingered, slowly regrowing the armour when damaged."
        es = ""
    }
    // FILE: scripts\items\legend_armor\cloak\dryad_cloak_grunt.nut
    // context: dryad_cloak_grunt.create.m.Name
    {
        en = "Greenwood Cloak"
        es = "Capa del bosque verde"
    }
    // FILE: scripts\items\legend_armor\cloak\dryad_cloak_shaman.nut
    // context: dryad_cloak_shaman.create.m.Name
    {
        en = "Greenwood Shaman Cloak"
        es = "Capa de chamán del bosque verde"
    }
    // FILE: scripts\items\legend_armor\cloak\dryad_cloak_tamer.nut
    // context: dryad_cloak_tamer.create.m.Name
    {
        en = "Greenwood Tamer's Cloak"
        es = "Capa de domador del bosque verde"
    }
    // FILE: scripts\items\legend_armor\cloak\dryad_cloak_warrior.nut
    // context: dryad_cloak_warrior.create.m.Name
    {
        en = "Greenwood Warrior Cloak"
        es = "Capa de guerrero del bosque verde"
    }
    // FILE: scripts\items\legend_armor\cloak\necro_embalmbed_soldier_body.nut
    // context: necro_embalmbed_soldier_body.create.m.Name
    {
        en = "Ancient Southern Plate"
        es = "Placa sureña antigua"
    }
    // context: necro_embalmbed_soldier_body.create.m.Description
    {
        en = "An ancient piece of armor, designed to protect the torso from attacks. While the protection offered isn't perfect, the armor is just as much of an art piece as it is a defensive tool."
        es = ""
    }
    // context: necro_embalmbed_soldier_body.create.m.ArmorDescription
    {
        en = "An ancient piece of armor, designed to protect the torso from attacks."
        es = ""
    }
    // FILE: scripts\items\legend_armor\cloak\necro_lorekeeper_body.nut
    // context: necro_lorekeeper_body.::inherit().create.m.Name
    {
        en = "Lorekeeper's Shawl"
        es = "Chal del Cronista"
    }
    // context: necro_lorekeeper_body.::inherit().create.m.Description
    {
        en = "An ancient, but well-crafted, shawl with intricate decorations. This ceremonial cloak was required to be worn at all times by the acting head librarian."
        es = ""
    }
    // context: necro_lorekeeper_body.::inherit().create.m.ArmorDescription
    {
        en = "A ancient cloak offers extra protection"
        es = ""
    }
    // context: necro_lorekeeper_body.::inherit().onArmorTooltip._result.extend().text
    {
        en = "Makes enemies more likely to attack you"
        es = "Aumenta la probabilidad de que los enemigos te ataquen"
    }
    // en = "Grants immunity to being stunned"
    // en base_es
    // FILE: scripts\items\legend_armor\cloth\dryad_cloth.nut
    // context: dryad_cloth.create.m.Name
    {
        en = "Dryad Gown"
        es = "Vestido de dríada"
    }
    // context: dryad_cloth.create.m.Description
    {
        en = "A long and soft gown, magically woven from long leaves. Whatever magic was used to craft it seems to have lingered, slowly regrowing it when damaged."
        es = ""
    }
    // FILE: scripts\items\legend_armor\plate\cr_adorned_heavy_plate.nut
    // context: cr_adorned_heavy_plate.create.m.Name
    {
        en = "Adorned Heavy Plate"
        es = "Placas pesadas adornadas"
    }
    // en = "A heavy chainmail hauberk worn under a thick riveted jacket and reinforced with vambraces. Adorned with trophies and lovingly maintained despite its extensive use, this is the armor of a true questing knight."
    // en base_es
    // context: cr_adorned_heavy_plate.create.m.ArmorDescription
    {
        en = "Includes a heavy chainmail hauberk worn under a thick riveted jacket and reinforced with vambraces. Adorned with trophies and lovingly maintained despite its extensive use, this is the armor of a true questing knight."
        es = ""
    }
    // FILE: scripts\items\legend_armor\plate\cr_adorned_mail_shirt.nut
    // context: cr_adorned_mail_shirt.create.m.Name
    {
        en = "Adorned Harness"
        es = "Arnés adornado"
    }
    // en = "A heavy mail shirt covered by a quilted surcoat. An impressive and well-maintained piece, adorned with trophies and holy symbols."
    // en base_es
    // context: cr_adorned_mail_shirt.create.m.ArmorDescription
    {
        en = "Includes a heavy mail shirt covered by a quilted surcoat. An impressive and well-maintained piece, adorned with trophies and holy symbols."
        es = ""
    }
    // FILE: scripts\items\legend_armor\plate\cr_adorned_warriors_plate.nut
    // context: cr_adorned_warriors_plate.create.m.Name
    {
        en = "Adorned Warrior's Plate"
        es = "Placas de guerrero adornadas"
    }
    // en = "A long mail shirt covered by a riveted leather gambeson. Heavily worn from extensive use, but adorned with relics and well-maintained."
    // en base_es
    // context: cr_adorned_warriors_plate.create.m.ArmorDescription
    {
        en = "Includes a long mail shirt covered by a riveted leather gambeson. Heavily worn from extensive use, but adorned with relics and well-maintained."
        es = ""
    }
    // FILE: scripts\items\legend_armor\plate\cr_emperors_armor.nut
    // en = "The Emperor's Armor"
    // en base_es
    // en = "A shining armor once worn by the emperor of an age long past, made from the most woundrous of materials, imbued with mystical energies. Light reflects easily off the polished armor, turning the wearer into a shimmering figure of light during the day."
    // en base_es
    // context: cr_emperors_armor.onArmorTooltip._result.push().text
    {
        en = "At the start of your turn, apply the Dazed status effect to all nearby enemies"
        es = "Al comienzo de tu turno, aplica el efecto de estado Atontado a todos los enemigos cercanos"
    }
    // FILE: scripts\items\legend_armor\plate\cr_ijirok_armor.nut
    // en = "Armor of the Ijirok"
    // en base_es
    // en = "Once a barbarian armor broken in battle, this piece has been bathed in the blood of the legendary Ijirok. Powers beyond your understanding mended it whole again, and will likewise mend any wounds of the wearer as well."
    // en base_es
    // context: cr_ijirok_armor.getTooltip.result.push().text
    {
        en = "Heals [color=%positive%]10[/color] hitpoints of the wearer each turn"
        es = "Cura [color=%positive%]10[/color] puntos de vida al portador cada turno"
    }
    // FILE: scripts\items\legend_armor\plate\cr_leather_lamellar_harness_heavy_rotten.nut
    // context: cr_leather_lamellar_harness_heavy_rotten.create.m.Name
    {
        en = "Decayed Lamellar Harness"
        es = "Arnés laminar deteriorado"
    }
    // context: cr_leather_lamellar_harness_heavy_rotten.create.m.Description
    {
        en = "This lamellar harness made of thick overlapping metal plates is worn and parts have come lose or are missing. It still offers very good protection if you don't mind the smell."
        es = ""
    }
    // context: cr_leather_lamellar_harness_heavy_rotten.create.m.ArmorDescription
    {
        en = "Includes worn and smelly heavy armor made of thick overlapping metal plates that cover most of the upper body."
        es = ""
    }
    // FILE: scripts\items\legend_armor\plate\cr_leather_lamellar_heavy_rotten.nut
    // context: cr_leather_lamellar_heavy_rotten.create.m.Name
    {
        en = "Decayed Heavy Lamellar Armor"
        es = "Armadura laminar pesada deteriorada"
    }
    // context: cr_leather_lamellar_heavy_rotten.create.m.Description
    {
        en = "A heavy lamellar armor that covers most parts of the body with thick that is worn and decayed."
        es = ""
    }
    // context: cr_leather_lamellar_heavy_rotten.create.m.ArmorDescription
    {
        en = "Includes a heavy lamellar armor of decaying plated steel."
        es = ""
    }
    // FILE: scripts\items\legend_armor\plate\cr_lindwurm_armor.nut
    // context: cr_lindwurm_armor.create.m.Name
    {
        en = "Lindwurm Scaled Armour"
        es = "Armadura de escamas de lindwurm"
    }
    // en = "The sturdy scales of a fierce Lindwurm sewn together ontop a heavy chainmail. Not only is it a trophy to a great hunter, but it also deflects the fiercest of blows, and the shimmering scales remain untouched by any corroding Lindwurm blood."
    // en base_es
    // en = "Unaffected by acidic Lindwurm blood"
    // en base_es
    // FILE: scripts\items\legend_armor\plate\cr_mountain_armor.nut
    // context: cr_mountain_armor.create.m.Name
    {
        en = "Mountain Armour"
        es = "Armadura de montaña"
    }
    // context: cr_mountain_armor.create.m.Description
    {
        en = "Armor crafted from the skin and bones of a mighty rock unhold, the beast may be dead, but it continues to mend itself even after death."
        es = ""
    }
    // context: cr_mountain_armor.onArmorTooltip._result.push().text
    {
        en = "Repairs [color=%positive%]10%[/color] of its armor each turn"
        es = "Repara un [color=%positive%]10%[/color] de su armadura cada turno"
    }
    // en = "<actor:str_tag> heals for <hp:int> points"
    // en base_es
    // FILE: scripts\items\legend_armor\plate\cr_named_heraldic_mail.nut
    // context: cr_named_heraldic_mail.create.m.NameList
    {
        en = "Heraldic Plate"
        es = ""
    }
    // en = "Splendor"
    // en base_es
    // en = "Grandiosity"
    // en base_es
    // en = "Pageantry"
    // en base_es
    // en = "Swank"
    // en base_es
    // en = "Duty"
    // en base_es
    // en = "Honor"
    // en base_es
    // context: cr_named_heraldic_mail.create.m.NameList
    {
        en = "Noble Plate"
        es = ""
    }
    // context: cr_named_heraldic_mail.create.m.Description
    {
        en = "Truly fit for a knight, this plate coat is made from the highest quality materials and boasts precious decorations and ornaments."
        es = ""
    }
    // FILE: scripts\items\legend_armor\plate\cr_named_lindwurm_armor.nut
    // en = "Lindwurm Scales"
    // en base_es
    // en = "Dragon's Hide"
    // en base_es
    // en = "Lizard's Coat"
    // en base_es
    // en = "Lindwurm Harness"
    // en base_es
    // en = "Lindwurm Coat"
    // en base_es
    // en = "Wurmscales"
    // en base_es
    // en = "Coat of the Lindwurm"
    // en base_es
    // FILE: scripts\items\legend_armor\plate\cr_named_mountain_armor.nut
    // context: cr_named_mountain_armor.create.m.NameList
    {
        en = "Titan Coat"
        es = "Cota de titán"
    }
    // context: cr_named_mountain_armor.create.m.NameList
    {
        en = "Mountain Hide"
        es = "Piel de montaña"
    }
    // context: cr_named_mountain_armor.create.m.NameList
    {
        en = "Giant's Coat"
        es = "Cota del gigante"
    }
    // context: cr_named_mountain_armor.create.m.NameList
    {
        en = "Earthquake Harness"
        es = "Arnés del terremoto"
    }
    // context: cr_named_mountain_armor.create.m.NameList
    {
        en = "Landslide Coat"
        es = "Cota del derrumbe"
    }
    // context: cr_named_mountain_armor.create.m.NameList
    {
        en = "Boulder Plates"
        es = "Placas de peñasco"
    }
    // context: cr_named_mountain_armor.create.m.NameList
    {
        en = "Coat of the Mountain"
        es = "Cota de la montaña"
    }
    // FILE: scripts\items\legend_armor\plate\cr_named_noble_mail_armor.nut
    // en = "Reinforced Mail"
    // en base_es
    // en = "Nightcloak"
    // en base_es
    // en = "Noble Mail"
    // en base_es
    // en = "Fencing Mail"
    // en base_es
    // en = "This piece of light mail armor was once the personal item of a well known fencing master. It is as light as a tunic, but protects all vital body parts."
    // en base_es
    // FILE: scripts\items\legend_armor\plate\cr_named_plated_mail_hauberk.nut
    // en = "Harness"
    // en base_es
    // en = "Ward"
    // en base_es
    // en = "Defense"
    // en base_es
    // en = "Barrier"
    // en base_es
    // en = "Plate Armor"
    // en base_es
    // en = "Plated Vest"
    // en base_es
    // en = "Lifesaver"
    // en base_es
    // en = "A thick mail hauberk combined with sturdy metal plates. This armor will protect its wearer even in the fiercest of battles."
    // en base_es
    // FILE: scripts\items\legend_armor\plate\cr_named_sellswords_armor.nut
    // en = "This piece of layered armor belonged to a famed mercenary once. Its high resilience and flexibility make it a remarkable piece of craftsmanship. And it even comes with extra pockets!"
    // en base_es
    // FILE: scripts\items\legend_armor\plate\cr_named_skin_armor.nut
    // context: cr_named_skin_armor.create.m.NameList
    {
        en = "Skin Suit"
        es = "Traje de piel"
    }
    // context: cr_named_skin_armor.create.m.NameList
    {
        en = "Ghoulish Bastion"
        es = "Bastión macabro"
    }
    // context: cr_named_skin_armor.create.m.NameList
    {
        en = "Flayed Bulwark"
        es = "Baluarte desollado"
    }
    // context: cr_named_skin_armor.create.m.Description
    {
        en = "This disgusting design is made by nailing metal pieces to layers of flesh taken from skin ghouls. It smells awful, is quite heavy, and feels as if it is healing itself on to your body."
        es = ""
    }
    // context: cr_named_skin_armor.onArmorTooltip._result.push().text
    {
        en = "Heals [color=%positive%]10%[/color] of the hitpoints of the wearer each turn"
        es = "Cura cada turno el [color=%positive%]10%[/color] de los Puntos de vida de quien la lleva"
    }
    // FILE: scripts\items\legend_armor\plate\cr_skin_armor.nut
    // context: cr_skin_armor.create.m.Name
    {
        en = "Skin Ghoul Armour"
        es = "Armadura de necrófago desollado"
    }
    // FILE: scripts\items\legend_armor\plate\dryad_plate_archer.nut
    // context: dryad_plate_archer.create.m.Name
    {
        en = "Greenwood Archer's Breastplate"
        es = "Coraza de arquero del bosque verde"
    }
    // context: dryad_plate_archer.create.m.Description
    {
        en = "A rigid breastplate made from incredibly tough wood. Whatever magic was used to craft it seems to have lingered, slowly regrowing the armour when damaged."
        es = ""
    }
    // FILE: scripts\items\legend_armor\plate\dryad_plate_grunt.nut
    // context: dryad_plate_grunt.create.m.Name
    {
        en = "Greenwood Breastplate"
        es = "Coraza del bosque verde"
    }
    // FILE: scripts\items\legend_armor\plate\dryad_plate_shaman.nut
    // context: dryad_plate_shaman.create.m.Name
    {
        en = "Greenwood Shaman's Breastplate"
        es = "Coraza de chamán del bosque verde"
    }
    // FILE: scripts\items\legend_armor\plate\dryad_plate_tamer.nut
    // context: dryad_plate_tamer.create.m.Name
    {
        en = "Greenwood Tamer's Breastplate"
        es = "Coraza de domador del bosque verde"
    }
    // FILE: scripts\items\legend_armor\plate\dryad_plate_warrior.nut
    // context: dryad_plate_warrior.create.m.Name
    {
        en = "Greenwood Warrior's Breastplate"
        es = "Coraza de guerrero del bosque verde"
    }
    // FILE: scripts\items\legend_armor\tabard\cr_horn_tabard.nut
    // en = "Horn Plate"
    // en base_es
    // en = "These segments of horn plate are made from one of the hardest yet flexible materials nature has to offer. Worn over common armor, they can help to deflect incoming blows."
    // en base_es
    // en = "Segments of horn plate provide additional protection."
    // en base_es
    // context: cr_horn_tabard.onArmorTooltip._result.push().text
    {
        en = "Reduces any melee damage to the body by [color=%negative%]-10%[/color]"
        es = ""
    }
    // FILE: scripts\items\legend_armor\tabard\necro_embalmbed_priest_body.nut
    // context: necro_embalmbed_priest_body.create.m.Name
    {
        en = "Ancient Priest Garb"
        es = "Atuendo de sacerdote ancestral"
    }
    // context: necro_embalmbed_priest_body.create.m.Description
    {
        en = "An ancient dressing for the priests of a civilisation long past. The priests that would wear this were often the centrepiece of horrific ritualistic sacrifice, offering their body and soul on an grim altar to appease their ancient Gods."
        es = ""
    }
    // context: necro_embalmbed_priest_body.create.m.ArmorDescription
    {
        en = "An ancient dressing for the priests of a civilisation long past."
        es = ""
    }
    // FILE: scripts\items\legend_helmets\helm\cr_adorned_closed_flat_top_with_mail.nut
    // en = "Adorned Closed Flat Top"
    // en base_es
    // en = "A closed helmet with complete faceguard and mail to protect the neck. Heavily worn from extensive use, but adorned with relics and well-maintained."
    // en base_es
    // FILE: scripts\items\legend_helmets\helm\cr_adorned_full_helm.nut
    // context: cr_adorned_full_helm.create.m.Name
    {
        en = "Dumet Full Helm"
        es = "Yelmo completo de Dumet"
    }
    // context: cr_adorned_full_helm.create.m.Description
    {
        en = "A closed metal helm made by heterogeneous alloy to extend its tractility with breathing holes, this is the helmet of a true questing knight."
        es = ""
    }
    // FILE: scripts\items\legend_helmets\helm\cr_death_knight_great_helm.nut
    // context: cr_death_knight_great_helm.create.m.Name
    {
        en = "Death Knight's Great Helm"
        es = "Gran yelmo del caballero de la muerte"
    }
    // context: cr_death_knight_great_helm.create.m.Description
    {
        en = "Death Knight's Great Helm."
        es = ""
    }
    // FILE: scripts\items\legend_helmets\helm\cr_emperors_countenance.nut
    // en = "The Emperor's Countenance"
    // en base_es
    // en = "A golden helmet and facemask, showing the visage of an emperor from an age long past, imbued with mystical energies. When you hold it into the light, it almost looks as if the face were moving and making expressions of disgust."
    // en base_es
    // context: cr_emperors_countenance.onArmorTooltip._result.push().text
    {
        en = "Reflects [color=%positive%]25%[/color] of damage taken in melee back to the attacker"
        es = "Devuelve al atacante el [color=%positive%]25%[/color] del daño recibido cuerpo a cuerpo"
    }
    // FILE: scripts\items\legend_helmets\helm\cr_helmet_orc_bear_head_helm.nut
    // context: cr_helmet_orc_bear_head_helm.create.m.Name
    {
        en = "Orc Bear Helm"
        es = "Yelmo de oso orco"
    }
    // context: cr_helmet_orc_bear_head_helm.create.m.Description
    {
        en = "The distinctive helm made from a dead bear."
        es = ""
    }
    // FILE: scripts\items\legend_helmets\helm\cr_helmet_orc_bone_helm.nut
    // context: cr_helmet_orc_bone_helm.create.m.Name
    {
        en = "Orc Looted Bone Helm"
        es = "Yelmo de hueso saqueado orco"
    }
    // context: cr_helmet_orc_bone_helm.create.m.Description
    {
        en = "An orc helm made from looted bones, patched and forged together."
        es = ""
    }
    // FILE: scripts\items\legend_helmets\helm\cr_helmet_orc_faceplate_helm.nut
    // context: cr_helmet_orc_faceplate_helm.create.m.Name
    {
        en = "Orc Nasal Mask"
        es = "Máscara nasal orca"
    }
    // context: cr_helmet_orc_faceplate_helm.create.m.Description
    {
        en = "An orc helm made of a looted nasal helm."
        es = ""
    }
    // FILE: scripts\items\legend_helmets\helm\cr_ijirok_helmet.nut
    // en = "Helmet of the Ijirok"
    // en base_es
    // en = "Once a barbarian helmet broken in battle, this piece has been bathed in the blood of the legendary Ijirok. Powers beyond your understanding mended it whole again, and will likewise mend any wounds of the wearer as well."
    // en base_es
    // FILE: scripts\items\legend_helmets\helm\cr_knightly_fullhelm.nut
    // context: cr_knightly_fullhelm.create.m.Name
    {
        en = "Greenskin Killer Fullhelm"
        es = "Yelmo completo de cazador de pieles verdes"
    }
    // context: cr_knightly_fullhelm.create.m.Description
    {
        en = "An embellished helm of a knight with a beautiful design that melds both aesthetics and practicality. The visage is something that strikes fear into the heart of Goblins for they are aware of what a hunter looks like."
        es = ""
    }
    // context: cr_knightly_fullhelm.onArmorTooltip._result.push().text
    {
        en = "User deals [color=%positive%]20%[/color] more damage to Goblins"
        es = ""
    }
    // FILE: scripts\items\legend_helmets\helm\cr_lindwurm_helmet.nut
    // en = "This helmet must have once belonged to a daring and skilled hunter for it is covered in the scales of a dreaded Lindwurm. Not only do the scales deflect blows and hits, but they also remain unscathed by the acidic Lindwurm blood."
    // en base_es
    // context: cr_lindwurm_helmet.create.m.Name
    {
        en = "Lindwurm Scaled Helmet"
        es = "Yelmo de escamas de lindwurm"
    }
    // FILE: scripts\items\legend_helmets\helm\cr_mountain_helmet.nut
    // context: cr_mountain_helmet.create.m.Description
    {
        en = "A helmet crafted from the skin and skull of a mighty rock unhold, the beast may be dead, but it continues to mend itself even after death"
        es = "Un casco elaborado con la piel y el cráneo de un poderoso trol de roca; puede que la bestia esté muerta, pero sigue regenerándose incluso después de muerta"
    }
    // context: cr_mountain_helmet.create.m.Name
    {
        en = "Helmet of the Mountain"
        es = "Yelmo de la Montaña"
    }
    // context: cr_mountain_helmet.onArmorTooltip.result.push().text
    {
        en = "Restores 15% helmet armor each turn"
        es = ""
    }
    // en = "<actor:str_tag> heals for <hp:int> points"
    // en base_es
    // FILE: scripts\items\legend_helmets\helm\cr_named_conic_helmet.nut
    // en = "Conic Feathered Helmet"
    // en base_es
    // en = "Iron Mask"
    // en base_es
    // en = "Warlord's Helm"
    // en base_es
    // en = "Iron Visage"
    // en base_es
    // en = "Steel Countenance"
    // en base_es
    // context: cr_named_conic_helmet.create.m.Description
    {
        en = "This conic helmet has often an attached faceguard attached and finely fitted scales to protect the neck."
        es = ""
    }
    // FILE: scripts\items\legend_helmets\helm\cr_named_lindwurm_helmet.nut
    // en = "Lindwurm's Head"
    // en base_es
    // en = "Lizard Headpiece"
    // en base_es
    // en = "Dragon's Dome"
    // en base_es
    // en = "Lindwurm Ward"
    // en base_es
    // en = "Wurmscale Helmet"
    // en base_es
    // en = "Lindwurm Mask"
    // en base_es
    // FILE: scripts\items\legend_helmets\helm\cr_named_mountain_helmet.nut
    // context: cr_named_mountain_helmet.create.m.NameList
    {
        en = "Mountain's Head"
        es = "Cabeza de la montaña"
    }
    // context: cr_named_mountain_helmet.create.m.NameList
    {
        en = "Mountain Peak"
        es = "Pico de la montaña"
    }
    // context: cr_named_mountain_helmet.create.m.NameList
    {
        en = "Peak's Dome"
        es = "Cúpula del pico"
    }
    // context: cr_named_mountain_helmet.create.m.NameList
    {
        en = "Crest's Ward"
        es = "Amparo de la cresta"
    }
    // context: cr_named_mountain_helmet.create.m.NameList
    {
        en = "Boulder Helmet"
        es = "Casco de peñasco"
    }
    // context: cr_named_mountain_helmet.create.m.NameList
    {
        en = "Mountain Mask"
        es = "Máscara de la montaña"
    }
    // FILE: scripts\items\legend_helmets\helm\cr_named_nordic_helmet.nut
    // en = "Sea Raider Helmet"
    // en base_es
    // en = "Owl Helmet"
    // en base_es
    // en = "Decorated Nordic Helmet"
    // en base_es
    // en = "Chieftain Helmet"
    // en base_es
    // en = "Engraved Nordic Helmet"
    // en base_es
    // en = "Nordic Noble Helmet"
    // en base_es
    // en = "This nordic helmet with faceguard is extraordinarly crafted, and as protective as it is impressive looking."
    // en base_es
    // FILE: scripts\items\legend_helmets\helm\cr_named_red_and_gold_band_helmet.nut
    // en = "Splinted Helmet"
    // en base_es
    // en = "Segmented Helmet"
    // en base_es
    // en = "Crown of the Sand King"
    // en base_es
    // en = "Blazing Dome"
    // en base_es
    // en = "Nomad's Crown"
    // en base_es
    // en = "Splinted Feathered Helmet"
    // en base_es
    // en = "This southern style helmet is not only richly decorated, but also well balanced and made from extremely high quality metals."
    // en base_es
    // FILE: scripts\items\legend_helmets\helm\cr_named_steppe_helmet_with_mail.nut
    // en = "Steppe Helmet"
    // en base_es
    // en = "Decorated Nasal Helmet"
    // en base_es
    // en = "Headdress Helmet"
    // en base_es
    // en = "Horsehair Helmet"
    // en base_es
    // en = "A masterfully crafted helmet in the fashion of the steppe folks. Decorated with gold applications and equipped with additional cheek guards."
    // en base_es
    // FILE: scripts\items\legend_helmets\helm\dryad_helm_archer.nut
    // context: dryad_helm_archer.create.m.Name
    {
        en = "Dryad Archer's Helm"
        es = "Yelmo de arquero dríada"
    }
    // context: dryad_helm_archer.create.m.Description
    {
        en = "A sturdy wooden helm, pilfered from the corpse of a Dryad. For some reason it seems to slowly stitch itself back together when damaged."
        es = ""
    }
    // context: dryad_helm_archer.onArmorTooltip._result.push().text
    {
        en = "Repairs [color=%positive%]10[/color] armour each turn"
        es = ""
    }
    // context: dryad_helm_archer.onTurnStart.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorized(this.m.Name, "#1e468f") + " repaired for " + headAdded + " points");
        mode = "pattern"
        en = "<this.Const.UI.getColorized(this.m.Name, #1e468f)> repaired for <headAdded> points"
        es = ""
    }
    // FILE: scripts\items\legend_helmets\helm\dryad_helm_shaman.nut
    // context: dryad_helm_shaman.create.m.Name
    {
        en = "Dryad Shaman Helm"
        es = "Yelmo de chamán dríada"
    }
    // FILE: scripts\items\legend_helmets\helm\dryad_helm_tamer.nut
    // context: dryad_helm_tamer.create.m.Name
    {
        en = "Dryad Tamer's Helm"
        es = "Yelmo de domador dríada"
    }
    // FILE: scripts\items\legend_helmets\helm\dryad_helm_warrior.nut
    // context: dryad_helm_warrior.create.m.Name
    {
        en = "Dryad Warrior's Helm"
        es = "Yelmo de guerrero dríada"
    }
    // FILE: scripts\items\legend_helmets\helmets\crfemaleknight_helmet.nut
    // context: crfemaleknight_helmet.create.m.Name
    {
        en = "Chain Hood"
        es = "Capucha de malla"
    }
    // context: crfemaleknight_helmet.create.m.Description
    {
        en = "A sturdy chain hood of military grade"
        es = ""
    }
    // FILE: scripts\items\legend_helmets\helmets\crknight_faction_helm_enclave_great_helm_late.nut
    // context: crknight_faction_helm_enclave_great_helm_late.create.m.Name
    {
        en = "Bevor"
        es = "Babera"
    }
    // context: crknight_faction_helm_enclave_great_helm_late.create.m.Description
    {
        en = "A solid metal bevor."
        es = ""
    }
    // FILE: scripts\items\legend_helmets\hood\dryad_horns.nut
    // context: dryad_horns.create.m.Name
    {
        en = "Dryad Horns"
        es = "Cuernos de dríada"
    }
    // context: dryad_horns.create.m.Description
    {
        en = "Long protruding horns grown from the head of a Dryad."
        es = ""
    }
    // FILE: scripts\items\legend_helmets\top\cr_helmet_ancient_beard_mask.nut
    // context: cr_helmet_ancient_beard_mask.create.m.Name
    {
        en = "Ancient Bearded Mask"
        es = "Máscara barbada antigua"
    }
    // context: cr_helmet_ancient_beard_mask.create.m.Description
    {
        en = "Bearded Mask of an ancient honor guard."
        es = ""
    }
    // FILE: scripts\items\legend_helmets\top\cr_helmet_ancient_mask.nut
    // context: cr_helmet_ancient_mask.create.m.Name
    {
        en = "Ancient Mask"
        es = "Máscara antigua"
    }
    // context: cr_helmet_ancient_mask.create.m.Description
    {
        en = "A masked helm of an ancient honor guard."
        es = ""
    }
    // FILE: scripts\items\legend_helmets\top\cr_named_mask.nut
    // context: cr_named_mask.create.m.Description
    {
        en = "An exquisit metal faceplate in the shape of a faceguard resembles a fearsome warrior that is about to strike his enemy."
        es = ""
    }
    // FILE: scripts\items\legend_helmets\top\legend_helmet_barbarian_berserker.nut
    // context: legend_helmet_barbarian_berserker.create.m.Name
    {
        en = "Northern Berserker Band"
        es = "Banda de berserker norteño"
    }
    // context: legend_helmet_barbarian_berserker.create.m.Description
    {
        en = "A sturdy yet decorative eye-covering worn by berserkers of the northern tribes."
        es = ""
    }
    // FILE: scripts\items\legend_helmets\vanity\cr_adorned_closed_flat_top_with_mail_vanity.nut
    // context: cr_adorned_closed_flat_top_with_mail_vanity.create.m.Name
    {
        en = "Adorned Hood"
        es = "Capucha adornada"
    }
    // context: cr_adorned_closed_flat_top_with_mail_vanity.create.m.Description
    {
        en = "Heavily worn from extensive use, but adorned with relics and well-maintained."
        es = ""
    }
    // FILE: scripts\items\legend_helmets\vanity\cr_adorned_heavy_vanity.nut
    // context: cr_adorned_heavy_vanity.create.m.Name
    {
        en = "Relic Ornament"
        es = "Ornamento de reliquia"
    }
    // context: cr_adorned_heavy_vanity.create.m.Description
    {
        en = "Adorned with relics and lovingly maintained despite its extensive use, this is the helmet of a true questing knight."
        es = ""
    }
    // FILE: scripts\items\legend_helmets\vanity\cr_death_knight_vanity.nut
    // context: cr_death_knight_vanity.create.m.Name
    {
        en = "Decayed Goddess Helmet Ornament"
        es = "Ornamento de yelmo de la diosa deteriorado"
    }
    // context: cr_death_knight_vanity.create.m.Description
    {
        en = "Decayed ornament top of the goddess."
        es = ""
    }
    // FILE: scripts\items\legend_helmets\vanity\cr_southern_wrap_vanity.nut
    // context: cr_southern_wrap_vanity.create.m.Name
    {
        en = "Southern Wrap"
        es = "Envoltura sureña"
    }
    // context: cr_southern_wrap_vanity.create.m.Description
    {
        en = "A well craft southern wrap."
        es = ""
    }
    // FILE: scripts\items\legend_helmets\vanity\dryad_mask.nut
    // context: dryad_mask.create.m.Name
    {
        en = "Dryad's Mask"
        es = "Máscara de dríada"
    }
    // context: dryad_mask.create.m.Description
    {
        en = "A sturdy wooden mask, pilfered from the corpse of a living tree. For some reason it seems to slowly stitch itself back together when damaged."
        es = ""
    }
    // FILE: scripts\items\legend_helmets\vanity\hyena_helm.nut
    // context: hyena_helm.create.m.Name
    {
        en = "Hyena Helm"
        es = "Yelmo de hiena"
    }
    // context: hyena_helm.create.m.Description
    {
        en = "An impressive hyena head covering."
        es = ""
    }
    // context: hyena_helm.getTooltip.result.push().text
    {
        en = "[color=%positive%]+10[/color] Initiative"
        es = "[color=%positive%]+10[/color] de Iniciativa"
    }
    // FILE: scripts\items\legend_helmets\vanity\necro_lorekeeper_head.nut
    // context: necro_lorekeeper_head.::inherit().create.m.Name
    {
        en = "Lorekeeper's Headpiece"
        es = "Tocado del Cronista"
    }
    // context: necro_lorekeeper_head.::inherit().create.m.Description
    {
        en = "An ancient, but well-crafted, headpiece with intricate decorations. This ceremonial headdress was required to be worn at all times by the acting head librarian."
        es = ""
    }
    // context: necro_lorekeeper_head.::inherit().create.m.ArmorDescription
    {
        en = "A Headpiece from ancient time offers both physical and mental protection."
        es = ""
    }
    // en = "Allows the wearer to see at night and negates any penalties due to nighttime."
    // en base_es
    // en = "Doubles your Resolve if defending against fear and mind control abilities"
    // en base_es
    // FILE: scripts\items\misc\anatomist\alp_sequence_item.nut
    // context: alp_sequence_item.create.m.Name
    {
        en = "Sequence: Alp\nStrain - Sleeper"
        es = ""
    }
    // context: alp_sequence_item.create.m.Description
    {
        en = "This draft, the result of intensive study into the so-called 'Third Eye' of the Alp, allows whomever drinks it to see through the night as if it were day, see into the minds of others, and torment them with nightmares!\nBlurry vision and hallucinations are expected while the body acclimates.\n\nYou can drink potions of the same sequence without serious consequences, but you will still have to deal with the side-effects."
        es = ""
    }
    // context: alp_sequence_item.getTooltip.result.push().text
    {
        // text = "Enhanced Eye Rods: Not affected by nighttime penalties" + "\n[color=%positive%]+1[/color] Vision"
        en = "Enhanced Eye Rods: Not affected by nighttime penalties\n[color=%positive%]+1[/color] Vision"
        es = ""
    }
    // context: alp_sequence_item.getTooltip.result.push().text
    {
        // text = "This character takes between [color=%positive%]25%[/color] and [color=%positive%]50%[/color] less damage from piercing attacks, such as those from bows or spears" + "\n[color=%positive%]+10[/color] Hitpoints"
        en = "This character takes between [color=%positive%]25%[/color] and [color=%positive%]50%[/color] less damage from piercing attacks, such as those from bows or spears\n[color=%positive%]+10[/color] Hitpoints"
        es = ""
    }
    // en = "Right-click or drag onto the currently selected character in order to drink. This item will be consumed in the process."
    // en base_es
    // context: alp_sequence_item.getTooltip.result.push().text
    {
        en = "Heavily mutates the body. Long periods of sickness are expected."
        es = ""
    }
    // context: alp_sequence_item.getTooltip.result.push().text
    {
        en = "WARNING: Aligning yourself to more than one sequence can cause serious health complications such as death."
        es = ""
    }
    // FILE: scripts\items\misc\anatomist\demon_alp_sequence_item.nut
    // context: demon_alp_sequence_item.create.m.Name
    {
        en = "Sequence: Alp\nStrain - Demon"
        es = ""
    }
    // context: demon_alp_sequence_item.create.m.Description
    {
        en = "This concoction, borne from research into the legendary Demon Alp, further improves the qualities given in the previous Strain.\n\nYou can drink potions of the same sequence without serious consequences, but you will still have to deal with the side-effects."
        es = ""
    }
    // context: demon_alp_sequence_item.getTooltip.result.push().text
    {
        en = "Horrify: Blare out a piercing, unworldly sound that is more than likely to distress anyone unfortunate enough to hear it."
        es = ""
    }
    // context: demon_alp_sequence_item.getTooltip.result.push().text
    {
        en = "Levitate: Float above the ground."
        es = ""
    }
    // FILE: scripts\items\misc\anatomist\direwolf_sequence_item.nut
    // context: direwolf_sequence_item.create.m.Name
    {
        en = "Sequence: Direwolf\nStrain - Alpha"
        es = ""
    }
    // context: direwolf_sequence_item.create.m.Description
    {
        en = "This humoural concoction, borne from research into the dreaded Direwolf, will turn even the clumsiest oaf into an elite, lithe warrior.\n Gain the ability to gracefully move with the tides of battle long after lesser men succumb to fatigue!\nMild akathisia after consuming is normal, if not expected.\n\nYou can drink potions of the same sequence without serious consequences, but you will still have to deal with the side-effects."
        es = ""
    }
    // context: direwolf_sequence_item.getTooltip.result.push().text
    {
        en = "Direwolf: This character counts as a Direwolf in skill checks."
        es = ""
    }
    // context: direwolf_sequence_item.getTooltip.result.push().text
    {
        // text = "Elasticized Sinew: Attacks that miss have [color=%positive%]50%[/color] of their Fatigue cost refunded" + "\n[color=%positive%]+10[/color] Fatigue."
        en = "Elasticized Sinew: Attacks that miss have [color=%positive%]50%[/color] of their Fatigue cost refunded\n[color=%positive%]+10[/color] Fatigue."
        es = ""
    }
    // context: direwolf_sequence_item.getTooltip.result.push().text
    {
        en = "Adrenaline Gland: Gain additional flat damage based on missing Hitpoints.\n[color=%positive%]50%[/color] of missing Hitpoints on Legendary, and [color=%positive%]25%[/color] on other difficulties."
        es = ""
    }
    // context: direwolf_sequence_item.onUse.::Mod_Sellswords.checkSequence()
    {
        en = "werewolf"
        es = ""
    }
    // FILE: scripts\items\misc\anatomist\goblin_sequence_item.nut
    // context: goblin_sequence_item.create.m.Name
    {
        en = "Sequence: Goblin\nStrain - Grubby-Fingers"
        es = ""
    }
    // context: goblin_sequence_item.create.m.Description
    {
        en = "Equal parts terrifying and annoying, the uncanny marksmanship of goblins has long been thought unattainable by ordinary, self-respecting humans. With this wondrous concoction, however, the discerning warrior can harness some of that latent skill and obtain the celerity inherent in these greenskins.\nSome noted effects include loss of height and possible kleptomanic tendencies.\n\nUnfortunately, the anatomist says that this race is too feeble to develop a higher strain variant, so consumption of this Sequence may limit future growth.\n\nYou can drink potions of the same sequence without serious consequences, but you will still have to deal with the side-effects."
        es = ""
    }
    // context: goblin_sequence_item.getTooltip.result.push().text
    {
        en = "Shrinks you."
        es = ""
    }
    // context: goblin_sequence_item.getTooltip.result.push().text
    {
        // text = "Reactive Leg Muscles: The AP cost of Rotation and Footwork is reduced to [color=%positive%]2[/color] and the Fatigue costs are reduced by [color=%positive%]50%[/color]. Does not stack with other reductions." + "\n[color=%positive%]+10[/color] Initiative"
        en = "Reactive Leg Muscles: The AP cost of Rotation and Footwork is reduced to [color=%positive%]2[/color] and the Fatigue costs are reduced by [color=%positive%]50%[/color]. Does not stack with other reductions.\n[color=%positive%]+10[/color] Initiative"
        es = ""
    }
    // context: goblin_sequence_item.getTooltip.result.push().text
    {
        // text = "Mutated Cornea: An additional [color=%positive%]5%[/color] of damage ignores armor when using bows or crossbows\n" + "[color=%positive%]+10[/color] Ranged Skill"  + "\n[color=%positive%]+10[/color] Ranged Defense"
        en = "Mutated Cornea: An additional [color=%positive%]5%[/color] of damage ignores armor when using bows or crossbows\n[color=%positive%]+10[/color] Ranged Skill\n[color=%positive%]+10[/color] Ranged Defense"
        es = ""
    }
    // en = "goblin"
    // FILE: scripts\items\misc\anatomist\greenwood_schrat_sequence_item.nut
    // context: greenwood_schrat_sequence_item.create.m.Name
    {
        en = "Sequence: Schrat\nStrain - Greenwood"
        es = ""
    }
    // context: greenwood_schrat_sequence_item.create.m.Description
    {
        en = "From research on the legendary Greenwood Schrat, this potion improves upon the symbiotic relationship formed in the previous strain.\nNow the imbiber can grow roots and branches out of their body to attack.\n\nYou can drink potions of the same sequence without serious consequences, but you will still have to deal with the side-effects."
        es = ""
    }
    // context: greenwood_schrat_sequence_item.getTooltip.result.push().text
    {
        en = "Symbiotic Seeds: When taking damage more than or equal to 15% of your health, birth a minature schrat from your blood and surroundings to help you in combat."
        es = ""
    }
    // context: greenwood_schrat_sequence_item.getTooltip.result.push().text
    {
        en = "Bark-skin: Allows the user to grow a wooden shield from their sap-like blood."
        es = ""
    }
    // FILE: scripts\items\misc\anatomist\lindwurm_sequence_item.nut
    // context: lindwurm_sequence_item.create.m.Name
    {
        en = "Sequence: Lindwurm\nStrain - Acidity"
        es = ""
    }
    // context: lindwurm_sequence_item.create.m.Description
    {
        en = "Feel your blood boil! Or, more to the point, don't! With this tincture, the burning blood of a lindwurm will flow through your decidedly human veins, with the lucky subject none the wiser. Until they start bleeding, of course.\nFortunately, the Lindwurm is already a creature of exceptional lineage, and as a result, imbimbing this potion will perfect your puny physique!\n\nYou can drink potions of the same sequence without serious consequences, but you will still have to deal with the side-effects."
        es = ""
    }
    // context: lindwurm_sequence_item.getTooltip.result.push().text
    {
        en = "Descendant of Dragons: Perfects your physique, removing any negative physical traits and adding positive ones.\nGrants [color=%positive%]+15[/color] Hitpoints and makes all attacks deal [color=%positive%]+15%[/color] more damage."
        es = ""
    }
    // context: lindwurm_sequence_item.getTooltip.result.push().text
    {
        en = "Caustic Blood: This character's blood burns with acid, damaging adjacent attackers whenever they deal hitpoint damage."
        es = ""
    }
    // context: lindwurm_sequence_item.onUse.::Mod_Sellswords.checkSequence()
    {
        en = "wurm"
        es = ""
    }
    // FILE: scripts\items\misc\anatomist\nachzehrer_sequence_item.nut
    // context: nachzehrer_sequence_item.create.m.Name
    {
        en = "Sequence: Ghoul\nStrain - Glutton"
        es = ""
    }
    // context: nachzehrer_sequence_item.create.m.Description
    {
        en = "If one divorces the horror of the act from its utility, there are few phenomena more marvelous in nature than the Nachzehrer's ability to recover by eating the flesh of the recently deceased. No longer! Now man himself may partake in such a feast!\nThis potion also allows the drinker to gain the speed and wild frenzy of the Nachzehrer.\nDespite a few incidents in which townsfolk have run screaming from rabid, naked men devouring their family pets, the Anatomist assures you that this tincture is perfectly safe for consumption.\n\nYou can drink potions of the same sequence without serious consequences, but you will still have to deal with the side-effects."
        es = ""
    }
    // context: nachzehrer_sequence_item.getTooltip.result.push().text
    {
        en = "Rapid Tissue Growth: Reduces the time it takes to heal from any injury by one day, down to a mininum of one day.\nGrants [color=%positive%]+10[/color] Initiative."
        es = ""
    }
    // context: nachzehrer_sequence_item.getTooltip.result.push().text
    {
        en = "Gruesome Feast: Taste of the forbidden flesh. Devour a recently departed corpse to gain strength and restore your own health by [color=%positive%]50[/color] "
        es = ""
    }
    // context: nachzehrer_sequence_item.onUse.::Mod_Sellswords.checkSequence()
    {
        en = "ghoul"
        es = ""
    }
    // FILE: scripts\items\misc\anatomist\necrosavant_lord_sequence_item.nut
    // context: necrosavant_lord_sequence_item.create.m.Name
    {
        en = "Sequence: Vampyre\nStrain - Lord"
        es = ""
    }
    // context: necrosavant_lord_sequence_item.create.m.Description
    {
        en = "This concoction, borne from research into the legendary necrosavant lord, further improves the qualities given in the sequence 9 potion, Vampire. \n\nYou can drink potions of the same sequence without serious consequences, but you will still have to deal with the sickness."
        es = ""
    }
    // context: necrosavant_lord_sequence_item.getTooltip.result.push().text
    {
        // text = "Necrosavant Lord: Improves effects of parasitic blood to 25%."+ "\n[color=%positive%]+20[/color] Hitpoints." + "\n[color=%positive%]+10[/color] Melee Skill."
        en = "Necrosavant Lord: Improves effects of parasitic blood to 25%.\n[color=%positive%]+20[/color] Hitpoints.\n[color=%positive%]+10[/color] Melee Skill."
        es = ""
    }
    // context: necrosavant_lord_sequence_item.getTooltip.result.push().text
    {
        en = "Darkflight: Disapparate from your current location and reappear up to 6 tiles away."
        es = ""
    }
    // context: necrosavant_lord_sequence_item.getTooltip.result.push().text
    {
        // text = "Synapse Blockage: Morale cannot be reduced below Steady\n" + "[color=%positive%]+10[/color] Resolve."
        en = "Synapse Blockage: Morale cannot be reduced below Steady\n[color=%positive%]+10[/color] Resolve."
        es = ""
    }
    // context: necrosavant_lord_sequence_item.getTooltip.result.push().text
    {
        en = "Mutated Circulatory System: Immune to poison effects, including those of Webknechts and Goblins."
        es = ""
    }
    // FILE: scripts\items\misc\anatomist\necrosavant_sequence_item.nut
    // context: necrosavant_sequence_item.create.m.Name
    {
        en = "Sequence: Vampyre\nStrain - Bloodletter"
        es = ""
    }
    // context: necrosavant_sequence_item.create.m.Description
    {
        en = "Whoever drinks this incredible potion, produced with the ash of a Necrosavant, will find themselves in possession of the miraculous healing powers of the undead creatures!\nIt does not grant the extended lifespan associated with the abominations, however - quite the opposite, in fact. This may be considered a feature should the imbiber get a bit too comfortable drinking blood.\nConsumers have remarked effects that feel similar to immortality and their bodies regressing in age, although from the associated cost, you're not entirely sure if it's worth it.\n\nYou can drink potions of the same sequence without serious consequences, but you will still have to deal with the side-effects."
        es = ""
    }
    // context: necrosavant_sequence_item.getTooltip.result.push().text
    {
        // text = "Parasitic Blood: Heal [color=%positive%]15%[/color] of hitpoint damage inflicted on adjacent enemies that have blood" + "\n[color=%positive%]+10[/color] Hitpoints." + "\n[color=%positive%]+5[/color] Melee Skill."
        en = "Parasitic Blood: Heal [color=%positive%]15%[/color] of hitpoint damage inflicted on adjacent enemies that have blood\n[color=%positive%]+10[/color] Hitpoints.\n[color=%positive%]+5[/color] Melee Skill."
        es = ""
    }
    // context: necrosavant_sequence_item.getTooltip.result.push().text
    {
        en = "Nine Lives: Once per battle, upon receiving a killing blow, survive instead with a few hitpoints left and have all damage over time effects cured. Also grants a one in nine chance to survive a fatal blow with an injury."
        es = ""
    }
    // FILE: scripts\items\misc\anatomist\orc_sequence_item.nut
    // context: orc_sequence_item.create.m.Name
    {
        en = "Sequence: Orc\nStrain - Unga-Bunga"
        es = ""
    }
    // context: orc_sequence_item.create.m.Description
    {
        en = "Many Generals have wished that Orcs might be cowed, for if one could control the greenskins and direct their strength with the intellect of man, they would surely control an unstoppable force.\nWith this, such fantasies are within reach!\nWhen you asked the Anatomist about side-effects, they assured you that the constant drooling and excessive violent tendencies that were reported are the norm for sellswords anyway.\n\nYou can drink potions of the same sequence without serious consequences, but you will still have to deal with the side-effects."
        es = ""
    }
    // context: orc_sequence_item.getTooltip.result.push().text
    {
        en = "Induces major growth."
        es = ""
    }
    // context: orc_sequence_item.getTooltip.result.push().text
    {
        en = "Shock Absorbant Wrists: Attacks do [color=%positive%]+10%[/color] additional damage."
        es = ""
    }
    // context: orc_sequence_item.getTooltip.result.push().text
    {
        // text = "Sensory Redundancy: [color=%positive%]33%[/color] chance to resist the Dazed, Staggered, Stunned, Distracted, and Withered status effects." + "\nGrants [color=%positive%]+10[/color] Hitpoints."
        en = "Sensory Redundancy: [color=%positive%]33%[/color] chance to resist the Dazed, Staggered, Stunned, Distracted, and Withered status effects.\nGrants [color=%positive%]+10[/color] Hitpoints."
        es = ""
    }
    // context: orc_sequence_item.getTooltip.result.push().text
    {
        en = "Colossus: Hitpoints are increased by [color=%positive%]25%[/color], which also reduces the chance to sustain debilitating injuries when being hit."
        es = ""
    }
    // context: orc_sequence_item.onUse.::Mod_Sellswords.checkSequence()
    {
        en = "orc"
        es = ""
    }
    // FILE: scripts\items\misc\anatomist\orc_warlord_sequence_item.nut
    // context: orc_warlord_sequence_item.create.m.Name
    {
        en = "Sequence: Orc\nStrain - Warlord"
        es = ""
    }
    // context: orc_warlord_sequence_item.create.m.Description
    {
        en = "Borne from the study of the renowned Orc Warlord, this potion improves upon that of the previous strain, allowing one to wield heavy orc weapons with ease as well as letting an orc's rage flow through one's veins.\n\nYou can drink potions of the same sequence without serious consequences, but you will still have to deal with the side-effects."
        es = ""
    }
    // context: orc_warlord_sequence_item.getTooltip.result.push().text
    {
        // text = "Warlord: Improves upon the effects of the strain.\n[color=%positive%]+15[/color]% Damage" + "\n[color=%positive%]+10[/color] Hitpoints"
        en = "Warlord: Improves upon the effects of the strain.\n[color=%positive%]+15[/color]% Damage\n[color=%positive%]+10[/color] Hitpoints"
        es = ""
    }
    // context: orc_warlord_sequence_item.getTooltip.result.push().text
    {
        en = "Hyperactive Glands: This character gains two stacks of Rage each time they take hitpoint damage, and loses one stack at the end of each turn. Rage improves damage reduction and other combat stats."
        es = ""
    }
    // FILE: scripts\items\misc\anatomist\redback_sequence_item.nut
    // context: redback_sequence_item.create.m.Name
    {
        en = "Sequence: Spider\nStrain - Redback"
        es = ""
    }
    // context: redback_sequence_item.create.m.Description
    {
        en = "It turns out that the majority of the strength that came from this genus was contained within the legendary Redback.\nWith future research into the species, this potion improves upon the poison of the previous strain, allowing the drinker to poison their enemies with Redback poison instead of the inferior Webnecht.\nThe ability to spew forth webs from your mouth sounds fine in concept, but you wonder if the addition of insects to your diet is a worthy trade-off.\n\nYou can drink potions of the same sequence without serious consequences, but you will still have to deal with the side-effects."
        es = ""
    }
    // context: redback_sequence_item.getTooltip.result.push().text
    {
        en = "Venom Glands: Piercing or cutting attacks poison the target with Redback poison."
        es = ""
    }
    // context: redback_sequence_item.getTooltip.result.push().text
    {
        en = "Spider-Man: Spit webs at your foes to trap them."
        es = ""
    }
    // context: redback_sequence_item.getTooltip.result.push().text
    {
        // text = "Mutated Circulatory System: Immune to poison effects, including those of Webknechts and Goblins." + "\nGrants [color=%positive%]+30[/color] Initiative and [color=%positive%]+15[/color] Melee Skill."
        en = "Mutated Circulatory System: Immune to poison effects, including those of Webknechts and Goblins.\nGrants [color=%positive%]+30[/color] Initiative and [color=%positive%]+15[/color] Melee Skill."
        es = ""
    }
    // FILE: scripts\items\misc\anatomist\rock_unhold_sequence_item.nut
    // context: rock_unhold_sequence_item.create.m.Name
    {
        en = "Sequence: Unhold\nStrain - Mountain"
        es = ""
    }
    // context: rock_unhold_sequence_item.create.m.Description
    {
        en = "From research on the legendary Rock Unhold of the mountains, this potion improves upon the previous strain, granting the drinker increased regeneration and creating natural armor on their body that regenerates.\n The Anatomist tells you that at this stage, the additional growths are impossible to remove, and if you haven't already, a drafted will is advised.\n\nYou can drink potions of the same sequence without serious consequences, but you will still have to deal with the side-effects."
        es = ""
    }
    // context: rock_unhold_sequence_item.getTooltip.result.push().text
    {
        en = "Hyper-Accelerated Growths: Heals [color=%positive%]10[/color] Hitpoints each turn. Cannot heal if poisoned."
        es = ""
    }
    // context: rock_unhold_sequence_item.getTooltip.result.push().text
    {
        en = "Thick Skinned: Heals [color=%positive%]20[/color] head and body armor each turn.  Cannot heal if poisoned."
        es = ""
    }
    // context: rock_unhold_sequence_item.getTooltip.result.push().text
    {
        // text = "Sensory Redundancy: [color=%positive%]33%[/color] chance to resist the Dazed, Staggered, Stunned, Distracted, and Withered status effects" + "\n[color=%positive%]+10[/color] Hitpoints."
        en = "Sensory Redundancy: [color=%positive%]33%[/color] chance to resist the Dazed, Staggered, Stunned, Distracted, and Withered status effects\n[color=%positive%]+10[/color] Hitpoints."
        es = ""
    }
    // FILE: scripts\items\misc\anatomist\schrat_sequence_item.nut
    // context: schrat_sequence_item.create.m.Name
    {
        en = "Sequence: Schrat\nStrain - Barkskin"
        es = ""
    }
    // context: schrat_sequence_item.create.m.Description
    {
        en = "One of the more obscure creatures in these lands. Though this race has lost much of it's former glory, they are still derived from the legendary tree of wisdom.\nThis potion grants the drinker the properties of a Schrat as well as a glimpse into the machinations of their mind.\nCommon side-effects include seasonal depression, excessive thirst, and uncontrollable itching of the skin.\n\nYou can drink potions of the same sequence without serious consequences, but you will still have to deal with the side-effects."
        es = ""
    }
    // context: schrat_sequence_item.getTooltip.result.push().text
    {
        en = "Grants you deep wisdom."
        es = ""
    }
    // context: schrat_sequence_item.getTooltip.result.push().text
    {
        en = "Wooden Carapace: Greatly reduces any form of piercing damage, but take double damage from fire."
        es = ""
    }
    // context: schrat_sequence_item.getTooltip.result.push().text
    {
        en = "Rooted Fundementals: Immune to being knocked back or grabbed."
        es = ""
    }
    // FILE: scripts\items\misc\anatomist\serpent_sequence_item.nut
    // context: serpent_sequence_item.create.m.Name
    {
        en = "Sequence: Snake\nStrain - Ssssss"
        es = ""
    }
    // context: serpent_sequence_item.create.m.Description
    {
        en = "A quite interesting potion, according to the anatomist who made it. Although this species currently cannot support a higher Strain, this potion confers upon the drinker the ability to produce poison from the pores of their skin, as well as various immunities to other types of poisons.\nThey also have developed the survival instinct of a snake and gain excellent pattern recognition skills.\nVarious side-effects have been documented, which include, but are not limited to; developing a forked tongue, an uncontrollable desire to sway with music, and excessive wriggling in your sleep.\n\nYou can drink potions of the same sequence without serious consequences, but you will still have to deal with the side-effects."
        es = ""
    }
    // context: serpent_sequence_item.getTooltip.result.push().text
    {
        en = "Venom Glands: Piercing or Cutting attacks that connect will poison the target."
        es = ""
    }
    // context: serpent_sequence_item.getTooltip.result.push().text
    {
        en = "Mutated Circulatory System: Immune to poison effects, including those of Webknechts and Goblins.\nGrants [color=%positive%]+15[/color] Initiative and [color=%positive%]+5[/color] Melee Skill."
        es = ""
    }
    // FILE: scripts\items\misc\anatomist\skin_ghoul_sequence_item.nut
    // context: skin_ghoul_sequence_item.create.m.Name
    {
        en = "Sequence: Ghoul\nStrain - Skin-Flayer"
        es = ""
    }
    // context: skin_ghoul_sequence_item.create.m.Description
    {
        en = "From research on the legendary Skin Ghoul, this potion grants the drinker minor regeneration, as well as improving the properties of the previous potion.\nThe drinker seems to have gained an unusual sense for blood and every strike they make causes vicious bleeding.\n\nYou can drink potions of the same sequence without serious consequences, but you will still have to deal with the side-effects."
        es = ""
    }
    // context: skin_ghoul_sequence_item.getTooltip.result.push().text
    {
        en = "Hyperactive Cell Growth: Heals [color=%positive%]5[/color] hitpoints each turn. Cannot heal if poisoned."
        es = ""
    }
    // context: skin_ghoul_sequence_item.getTooltip.result.push().text
    {
        en = "Subdermal Clotting: Damage received from the Bleeding status effect is reduced by [color=%negative%]50%[/color].\nGrants [color=%negative%]+10[/color] Hitpoints."
        es = ""
    }
    // context: skin_ghoul_sequence_item.getTooltip.result.push().text
    {
        en = "Lacerate: Lust for blood courses through your veins, and each attack rips and tears with a ferocity unmatched. Cause minor but long lasting bleeding on any target you deal direct health damage to with any weapon. This effect stacks."
        es = ""
    }
    // FILE: scripts\items\misc\anatomist\stollwurm_sequence_item.nut
    // context: stollwurm_sequence_item.create.m.Name
    {
        en = "Sequence: Lindwurm\nStrain - Stoll"
        es = ""
    }
    // context: stollwurm_sequence_item.create.m.Description
    {
        en = "This potion further improves upon the previous strain. In addition to further improving the physique of the drinker, they mutate organs that allow them to better take blows and negative ailments.\n\nYou can drink potions of the same sequence without serious consequences, but you will still have to deal with the side-effects."
        es = ""
    }
    // context: stollwurm_sequence_item.getTooltip.result.push().text
    {
        en = "Sensory Redundancy: [color=%positive%]33%[/color] chance to resist the Dazed, Staggered, Stunned, Distracted, and Withered status effects"
        es = ""
    }
    // context: stollwurm_sequence_item.getTooltip.result.push().text
    {
        en = "Reactive Muscle Tissue: This character accumulates no Fatigue from enemy attacks, whether they hit or miss"
        es = ""
    }
    // FILE: scripts\items\misc\anatomist\unhold_sequence_item.nut
    // context: unhold_sequence_item.create.m.Name
    {
        en = "Sequence: Unhold\nStrain - Giant"
        es = ""
    }
    // context: unhold_sequence_item.create.m.Description
    {
        en = "This potion will grant near immortality and power to whomever drinks it! That's right, just like the dreaded Unhold, any lucky enough to consume this will have their wounds close mere moments after opening!\nTake it!\nQuickly!\nDon't think, act!\nNOTE: Any sudden lumps or otherwise unknown growths are to be removed as soon as possible. Please confer with your local Anatomist for more details.\n\nYou can drink potions of the same sequence without serious consequences, but you will still have to deal with the side-effects."
        es = ""
    }
    // context: unhold_sequence_item.getTooltip.result.push().text
    {
        en = "Accelerated... Growths?: Heals [color=%positive%]5[/color] Hitpoints each turn. Cannot heal if poisoned."
        es = ""
    }
    // context: unhold_sequence_item.getTooltip.result.push().text
    {
        // text = "Thick Skull: The threshold to sustain injuries from getting hit is increased by [color=%positive%]33%[/color]." + "\n[color=%positive%]+10[/color] Hitpoints."
        en = "Thick Skull: The threshold to sustain injuries from getting hit is increased by [color=%positive%]33%[/color].\n[color=%positive%]+10[/color] Hitpoints."
        es = ""
    }
    // context: unhold_sequence_item.getTooltip.result.push().text
    {
        en = "Muscularity: Put your full weight into every blow! Gain a percentage of your current Hitpoints as additional minimum and maximum damage, up to a cap of 50."
        es = ""
    }
    // FILE: scripts\items\misc\anatomist\webknecht_sequence_item.nut
    // context: webknecht_sequence_item.create.m.Name
    {
        en = "Sequence: Spider\nStrain - Weaver"
        es = ""
    }
    // context: webknecht_sequence_item.create.m.Description
    {
        en = "As any experienced beast hunter could tell you, what makes the overgrown arachnids known as Webknechts truly fearsome is their vicious poison. Imbimbing this potion grants the drinker the venom glands of a Webknecht, the ability to resist various poisons, and nightvision.\nThe Anatomist remarked that it was odd that this potion only granted minor enhancements. Was he missing something? Where was the power of this species concentrated?\n\nYou can drink potions of the same sequence without serious consequences, but you will still have to deal with the side-effects."
        es = ""
    }
    // context: webknecht_sequence_item.getTooltip.result.push().text
    {
        en = "Venom Glands: Piercing or cutting attacks poison the target."
        es = ""
    }
    // context: webknecht_sequence_item.getTooltip.result.push().text
    {
        // text = "Enhanced Eye Rods: Not affected by nighttime penalties." + "\nGrants [color=%positive%]+1[/color] Vision."
        en = "Enhanced Eye Rods: Not affected by nighttime penalties.\nGrants [color=%positive%]+1[/color] Vision."
        es = ""
    }
    // FILE: scripts\items\misc\anatomist\white_direwolf_sequence_item.nut
    // context: white_direwolf_sequence_item.create.m.Name
    {
        en = "Sequence: Direwolf\nStrain - White"
        es = ""
    }
    // context: white_direwolf_sequence_item.create.m.Description
    {
        en = "This concoction, borne from research into the legendary White Direwolf, further improves the qualities given in the previous variant.\n\nYou can drink potions of the same sequence without serious consequences, but you will still have to deal with the side-effects."
        es = ""
    }
    // context: white_direwolf_sequence_item.getTooltip.result.push().text
    {
        // text = "White Wolf: Improves the qualities of the direwolf." + "\n[color=%positive%]+10[/color] Hitpoints" + "\n[color=%positive%]+10[/color] Fatigue" + "\n[color=%positive%]+10[/color] Initiative" + "\n[color=%positive%]+5[/color] Melee Attack" + "\n[color=%positive%]+5[/color] Melee Defense"
        en = "White Wolf: Improves the qualities of the direwolf.\n[color=%positive%]+10[/color] Hitpoints\n[color=%positive%]+10[/color] Fatigue\n[color=%positive%]+10[/color] Initiative\n[color=%positive%]+5[/color] Melee Attack\n[color=%positive%]+5[/color] Melee Defense"
        es = ""
    }
    // context: white_direwolf_sequence_item.getTooltip.result.push().text
    {
        en = "Howl: Let loose a howl, boosting the morale of all allied direwolves within 6 tiles."
        es = ""
    }
    // FILE: scripts\items\misc\cr_pack.nut
    // context: cr_pack.create.m.Name
    {
        en = "Balanced Rucksack"
        es = "Mochila equilibrada"
    }
    // context: cr_pack.create.m.Description
    {
        en = "A backpack worn by journeying sellswords, which allows easily reachable weapons and tools should their travels demand it."
        es = ""
    }
    // context: cr_pack.getTooltip.result.push().text
    {
        en = "Grants the user [color=%positive%]+2[/color] bag slots"
        es = ""
    }
    // context: cr_pack.getTooltip.result.push().text
    {
        en = "Has no effect if the user has the Bags and Belts perk"
        es = ""
    }
    // FILE: scripts\items\misc\necro_skeleton_potion.nut
    // context: necro_skeleton_potion.create.m.Name
    {
        en = "Undead Transformation Potion: Skeleton"
        es = "Poción de transformación en no muerto: Esqueleto"
    }
    // context: necro_skeleton_potion.create.m.Description
    {
        en = "This foul concoction is a glistening, viscous liquid that reeks of decay. Upon consumption, the drinker's flesh begins to wither and fall away, revealing a skeletal form underneath. The transformation is both painful and permanent, turning the imbiber into an undead skeleton bound to the whims of dark magic."
        es = ""
    }
    // context: necro_skeleton_potion.getTooltip.result.push().text
    {
        en = "Skeletise: Your flesh sloughs off until there's nothing left but bone. Transforms the user into a [color=%negative%]SKELETON[/color]."
        es = ""
    }
    // FILE: scripts\items\misc\necro_zombie_potion.nut
    // context: necro_zombie_potion.create.m.Name
    {
        en = "Undead Transformation Potion: Zombie"
        es = "Poción de transformación en no muerto: Zombi"
    }
    // context: necro_zombie_potion.create.m.Description
    {
        en = "This thick, putrid elixir has an odor reminiscent of rot and death. When consumed, the drinker's flesh decays rapidly, their body becoming a grotesque, shambling corpse. This transformation grants the imbiber the relentless endurance and primal strength of an undead, but at the cost of a never-ending hunger for living flesh and the loss of all reason."
        es = ""
    }
    // context: necro_zombie_potion.getTooltip.result.push().text
    {
        en = "Zombify: Your flesh rots and decays, granting unnatural vitality but a constant hunger for flesh. Transforms the user into a [color=%negative%]ZOMBIE[/color]."
        es = ""
    }
    // FILE: scripts\items\misc\ssu_ap_potion_item.nut
    // context: ssu_ap_potion_item.create.m.Name
    {
        en = "Elixir of Potency"
        es = "Elixir de potencia"
    }
    // context: ssu_ap_potion_item.create.m.Description
    {
        en = "Few people have heard about this legendary potion, and fewer still would be capable enough to craft it.\nCreated from using the rarest of ingredients, it pushes the abilities of any who imbibe to their upmost limits."
        es = ""
    }
    // context: ssu_ap_potion_item.getTooltip.result.push().text
    {
        en = "Gain [color=%positive%]+1[/color] Action Point.\nPermanently."
        es = ""
    }
    // FILE: scripts\items\spawns\zombie_dog.nut
    // context: zombie_dog.create.m.Name
    {
        en = "Canine Carrion"
        es = "Carroña canina"
    }
    // context: zombie_dog.create.m.Description
    {
        en = "A heap of canine offal; limbs, skin, and gore, all salvaged from mans best friend, the perfect medium for your grim work. Requires constant preservation as the encroaching rot threatens to stall your efforts."
        es = ""
    }
    // FILE: scripts\items\supplies\banquet_item.nut
    // context: banquet_item.create.m.Name
    {
        en = "Excellent Banquet"
        es = "Banquete excelente"
    }
    // context: banquet_item.create.m.Description
    {
        en = "Provisions. A meal that is well prepared and greatly enjoyed. The ideal provision to take with you on long journeys and expeditions. Can be eaten in battle to increase all of your combat attributes, based on amount of the food. Will be used as provisions if left in the company stash."
        es = ""
    }
    // FILE: scripts\items\supplies\salad_item.nut
    // context: salad_item.create.m.Name
    {
        en = "Salad"
        es = "Ensalada"
    }
    // context: salad_item.create.m.Description
    {
        en = "Provisions. Food mixtures either arranged on a plate or tossed and served with a moist dressing, usually consisting of greens. Can be eaten in battle to provide up to 5 healing and fatigue recovery over ten turns, based on the amount remaining. Will be used as provisions if left in the company stash."
        es = ""
    }
    // FILE: scripts\items\tools\acid_flask_item_02.nut
    // context: acid_flask_item_02.create.m.Name
    {
        en = "Stollwurm's Acid Flask"
        es = "Frasco de ácido de stollwurm"
    }
    // context: acid_flask_item_02.create.m.Description
    {
        en = "A flask filled with the concentrate of a Stollwurm's acidic blood. It is highly corrosive to many materials and burns through armor quickly and is more robust than normal acid flasks. Can be thrown at short ranges. If the company has Alchemy Tools, this item is refilled after each battle, consuming 30 ammunition per use."
        es = ""
    }
    // en = "Worn in Offhand"
    // en base_es
    // context: acid_flask_item_02.getTooltip.result.extend().text
    {
        // text = "Range of [color=%positive%]" + this.m.RangeMax + "[/color] tiles"
        mode = "pattern"
        en = "Range of [color=%positive%]<this.m.RangeMax>[/color] tiles"
        es = ""
    }
    // context: acid_flask_item_02.getTooltip.result.extend().text
    {
        en = "Reduces the target's armor by [color=%damage%]25%[/color] each turn for 3 turns"
        es = ""
    }
    // context: acid_flask_item_02.getTooltip.result.extend().text
    {
        en = "Has a [color=%damage%]33%[/color] chance to hit bystanders at the same or lower height level as well"
        es = "Tiene además un [color=%damage%]33%[/color] de probabilidad de alcanzar a quienes estén cerca a la misma altura o más abajo"
    }
    // context: acid_flask_item_02.getTooltip.result.extend().text
    {
        // text = "Lasts for at least [color=%positive%]" + 2 + "[/color] turns"
        mode = "pattern"
        en = "Lasts for at least [color=%positive%]<2>[/color] turns"
        es = ""
    }
    // context: acid_flask_item_02.getTooltip.result.push().text
    {
        en = "Cannot be refilled after battle, because this company has no Alchemy Tools"
        es = "No se puede rellenar tras la batalla porque esta compañía no tiene Herramientas de alquimia"
    }
    // en = "Acid Flask"
    // en base_es
    // context: acid_flask_item_02.setAmmo.m.Name
    {
        en = "Stollwurm's Acid Flask (Used)"
        es = "Frasco de ácido de stollwurm (usado)"
    }
    // context: acid_flask_item_02.setAmmo.m.Description
    {
        en = "A spent and shattered flask. If the company has \"Alchemy Tools\", this item is refilled after each battle, consuming 30 ammunition per use."
        es = "Un frasco vacío y hecho añicos. Si la compañía tiene \"Herramientas de alquimia\", este objeto se rellena después de cada batalla, consumiendo 30 de munición por uso."
    }
    // FILE: scripts\items\weapons\advancedfirelance.nut
    // context: advancedfirelance.create.m.Name
    {
        en = "Advanced Fire Lance"
        es = "Lanza de fuego avanzada"
    }
    // context: advancedfirelance.create.m.Description
    {
        en = "An experimental two-handed spear of southern design with multiple explosive charges that will spew fire over two tiles when ignited. This more advanced design can be used up to 3 times per battle and is automatically refilled after."
        es = ""
    }
    // context: advancedfirelance.setAmmo.m.Name
    {
        en = "Advanced Fire Lance (Spent)"
        es = "Lanza de fuego avanzada (Gastada)"
    }
    // FILE: scripts\items\weapons\barbarians\crbarbarian_hammer.nut
    // en = "Two-Handed Skull Hammer"
    // en base_es
    // en = "Hammer, Two-Handed"
    // en base_es
    // FILE: scripts\items\weapons\barbarians\crbarbarian_mace.nut
    // context: crbarbarian_mace.create.m.Name
    {
        en = "Horn Decorated Mace"
        es = "Maza decorada con cuernos"
    }
    // context: crbarbarian_mace.create.m.Description
    {
        en = "A huge club fitted with skulls and horns, showing primitive but cruel prowess. Receiving a blow from this weapon will leave anyone dazed and gasping for air, no matter their armor."
        es = ""
    }
    // en = "Mace, Two-Handed"
    // en base_es
    // FILE: scripts\items\weapons\barbarians\twinaxes_t1.nut
    // context: twinaxes_t1.create.m.Name
    {
        en = "Twinned Crude Axes"
        es = "Hachas toscas gemelas"
    }
    // context: twinaxes_t1.create.m.Description
    {
        en = "A unique way of northern fighting, maybe holding these two rusty axes in each hand is a good idea? It seemed effective enough when used against you."
        es = ""
    }
    // en = "Axe, Two-Handed"
    // en base_es
    // context: twinaxes_t1.create.m.ArmamentIcon
    {
        en = "yemanrenshuangfu3"
        es = ""
    }
    // FILE: scripts\items\weapons\barbarians\twinaxes_t2.nut
    // context: twinaxes_t2.create.m.Name
    {
        en = "Twinned Barbarian Axes"
        es = "Hachas bárbaras gemelas"
    }
    // context: twinaxes_t2.create.m.ArmamentIcon
    {
        en = "yemanrenshuangfu2"
        es = ""
    }
    // FILE: scripts\items\weapons\barbarians\twinaxes_t3.nut
    // context: twinaxes_t3.create.m.Name
    {
        en = "Fiery War Axes"
        es = "Hachas de guerra ardientes"
    }
    // FILE: scripts\items\weapons\barbarians\twincleavers_t1.nut
    // context: twincleavers_t1.create.m.Name
    {
        en = "Twinned Crude Cleavers"
        es = "Cuchillas toscas gemelas"
    }
    // context: twincleavers_t1.create.m.Description
    {
        en = "A unique way of northern fighting, maybe holding these two rusty cleavers in each hand is a good idea? It seemed effective enough when used against you."
        es = ""
    }
    // en = "Cleaver, Two-Handed"
    // en base_es
    // context: twincleavers_t1.create.m.ArmamentIcon
    {
        en = "yemanrenshuangkandao02"
        es = ""
    }
    // FILE: scripts\items\weapons\barbarians\twincleavers_t2.nut
    // context: twincleavers_t2.create.m.Name
    {
        en = "Twinned Barbarian Cleavers"
        es = "Cuchillas bárbaras gemelas"
    }
    // context: twincleavers_t2.create.m.ArmamentIcon
    {
        en = "yemanrenshuangkandao"
        es = ""
    }
    // FILE: scripts\items\weapons\crlongaxe.nut
    // context: crlongaxe.create.m.Name
    {
        en = "Refined Longaxe"
        es = "Hachalarga refinada"
    }
    // en = "A relatively thin blade on a very long shaft used for devastating cutting attacks over some distance, and to render shields unusable from behind the frontline."
    // en base_es
    // context: crlongaxe.create.m.ArmamentIcon
    {
        en = "crlongaxe"
        es = ""
    }
    // FILE: scripts\items\weapons\crpolehammer.nut
    // context: crpolehammer.create.m.Name
    {
        en = "Refined Polehammer"
        es = "Martillo enastado refinado"
    }
    // en = "A warhammer mounted on a long pole, used against armored targets over some distance and from behind the frontline."
    // en base_es
    // context: crpolehammer.create.m.ArmamentIcon
    {
        en = "crpolehammer"
        es = ""
    }
    // FILE: scripts\items\weapons\crpolemace.nut
    // context: crpolemace.create.m.Name
    {
        en = "Refined Polemace"
        es = "Maza enastada refinada"
    }
    // en = "A long mace that can be used to deliver stunning blows over a distance."
    // en base_es
    // context: crpolemace.create.m.ArmamentIcon
    {
        en = "crpolemace"
        es = ""
    }
    // FILE: scripts\items\weapons\crranged_flail.nut
    // context: crranged_flail.create.m.Name
    {
        en = "Refined Pole Flail"
        es = "Mayal de asta refinado"
    }
    // context: crranged_flail.create.m.Description
    {
        en = "A separate striking head attached to a pole by a chain. A rather unpredictable weapon, but useful to strike over or around shield cover."
        es = "Una cabeza contundente unida a un asta mediante una cadena. Un arma bastante impredecible, pero útil para atacar por encima o alrededor de la cobertura del escudo."
    }
    // FILE: scripts\items\weapons\crswordlance.nut
    // context: crswordlance.create.m.Name
    {
        en = "Refined Swordlance"
        es = "Hoja enastada refinada"
    }
    // en = "A long pole attached to a sharp curved blade, used to deliver deep sweeping strikes over some distance."
    // en base_es
    // en = "Polearm, Two-Handed"
    // en base_es
    // context: crswordlance.create.m.ArmamentIcon
    {
        en = "crswordlance"
        es = ""
    }
    // FILE: scripts\items\weapons\dryad\dryad_bow.nut
    // context: dryad_bow.create.m.Name
    {
        en = "Dryad Bow"
        es = "Arco de dríada"
    }
    // context: dryad_bow.create.m.Description
    {
        en = "This hardwood bow, crafted by the skilled hands of the Dryads, is a masterpiece of natural artistry. The bowstring, unique to the Heartwoods, is woven from the finest threads of spider silk."
        es = ""
    }
    // context: dryad_bow.getTooltip.result.push().text
    {
        en = "Slowly repairs [color=%positive%]5[/color] durability each turn."
        es = ""
    }
    // FILE: scripts\items\weapons\dryad\dryad_cleaver.nut
    // context: dryad_cleaver.create.m.Name
    {
        en = "Dryad Antler Whip"
        es = "Látigo de asta de dríada"
    }
    // context: dryad_cleaver.create.m.Description
    {
        en = "A very unique style of whip crafted from an antler and a heart of oak. Unwieldy and blunt, but still dangerous."
        es = ""
    }
    // FILE: scripts\items\weapons\dryad\dryad_flail.nut
    // context: dryad_flail.create.m.Name
    {
        en = "Dryad's Thorned Flail"
        es = "Mayal espinoso de dríada"
    }
    // context: dryad_flail.create.m.Description
    {
        en = "This two-handed flail crafted by Dryads is a weapon of nature's fury, its long wooden handle entwined with living vines and covered in razor-sharp thorns. When swung in battle, the flail not only delivers crushing blows but also tears through flesh with its barbed spikes"
        es = ""
    }
    // FILE: scripts\items\weapons\dryad\dryad_spear.nut
    // context: dryad_spear.create.m.Name
    {
        en = "Dryad Spear"
        es = "Lanza de dríada"
    }
    // context: dryad_spear.create.m.Description
    {
        en = "A short yet sturdy glaive, crafted from Heartwood by the Dryads. Despite its appearance, the end of the blade holds a dangerously sharp edge."
        es = ""
    }
    // FILE: scripts\items\weapons\dryad\dryad_staff.nut
    // context: dryad_staff.create.m.Name
    {
        en = "Dryad Staff"
        es = "Bastón de dríada"
    }
    // context: dryad_staff.create.m.Description
    {
        en = "A sturdy staff crafted by Dryads from their sacred Heartwood. When exposed to blood, the mystical properties of these staves reveal themselves."
        es = ""
    }
    // FILE: scripts\items\weapons\greenskins\cr_goblin_axe.nut
    // context: cr_goblin_axe.create.m.Name
    {
        en = "Raider Axe"
        es = "Hacha de asaltante"
    }
    // context: cr_goblin_axe.create.m.Description
    {
        en = "A cruel and crude axe forged en masse by goblin hordes."
        es = ""
    }
    // context: cr_goblin_axe.getTooltip.ret.push().text
    {
        en = "Melee attacks cost [color=%positive%]-1[/color] Action Point"
        es = ""
    }
    // FILE: scripts\items\weapons\greenskins\cr_orc_mace.nut
    // context: cr_orc_mace.create.m.Name
    {
        en = "Spiked Mace"
        es = "Maza con púas"
    }
    // context: cr_orc_mace.create.m.Description
    {
        en = "A wooden shaft fitted with a skull for good measure, used to deliver a combination of blunt-force and puncturing blows. Not well suited for human hands."
        es = ""
    }
    // en = "Mace, One-Handed"
    // en base_es
    // FILE: scripts\items\weapons\greenskins\cr_orc_spear.nut
    // context: cr_orc_spear.create.m.Name
    {
        en = "Flakes"
        es = "Esquirlas"
    }
    // context: cr_orc_spear.create.m.Description
    {
        en = "A rough yet sturdy patchwork spear used by Orc Young. Not well suited for human hands."
        es = ""
    }
    // en = "Spear, One-Handed"
    // en base_es
    // FILE: scripts\items\weapons\greenskins\cr_orc_staff.nut
    // context: cr_orc_staff.create.m.Name
    {
        en = "Orc Bone Stave"
        es = "Bastón de hueso orco"
    }
    // context: cr_orc_staff.create.m.Description
    {
        en = "A strange ritualistic bone tipped staff used by the spiritualists of the Orcs. Despite being made from mundane materials, you swear you can feel something otherworldly about it."
        es = ""
    }
    // FILE: scripts\items\weapons\greenskins\cr_orc_sword.nut
    // context: cr_orc_sword.create.m.Name
    {
        en = "Unhold Gutter"
        es = "Destripatroles"
    }
    // context: cr_orc_sword.create.m.Description
    {
        en = "A huge two-handed blade with a rough, jagged edge. The Orcs use this for carving through giants. Not well suited for human hands."
        es = ""
    }
    // FILE: scripts\items\weapons\heavy_mining_pick.nut
    // context: heavy_mining_pick.create.m.Name
    {
        en = "Two-Handed Miners Pickaxe"
        es = "Pico de minero a dos manos"
    }
    // context: heavy_mining_pick.create.m.Description
    {
        en = "A heavy metal mining pick, used with both hands to crush troublesome rocks. It's now being put to use crushing men and their soft metal armor instead."
        es = ""
    }
    // FILE: scripts\items\weapons\legend_heavy_goedendag.nut
    // context: legend_heavy_goedendag.create.m.Name
    {
        en = "Lucerne Hammer"
        es = "Martillo de Lucerna"
    }
    // context: legend_heavy_goedendag.create.m.Description
    {
        en = "A military grade metal-reinforced hammer with a spike at the top. Can be used to thrust at the enemy, or pummel them into submission."
        es = ""
    }
    // FILE: scripts\items\weapons\named\cr_named_orc_hammer_2h.nut
    // context: cr_named_orc_hammer_2h.create.m.Description
    {
        en = "A massive crude hammer with a head fashioned from a chunk of solid iron. Too heavy to be used effectively by the average human."
        es = "Un enorme martillo tosco con una cabeza hecha de un trozo de hierro macizo. Demasiado pesado para ser utilizado eficazmente por un humano promedio."
    }
    // FILE: scripts\items\weapons\named\cr_named_orc_mace_2h.nut
    // context: cr_named_orc_mace_2h.create.m.Description
    {
        en = "Almost a whole bronze statue uprooted, haphazardly reinforced with protruding iron rivets. Too heavy to be used effectively by the average human."
        es = ""
    }
    // FILE: scripts\items\weapons\named\cr_named_orc_sword_1h.nut
    // context: cr_named_orc_sword_1h.create.m.Description
    {
        en = "A huge one-handed blade with a rough, jagged edge. The Orcs use this for carving through fresh meat. Not well suited for human hands."
        es = ""
    }
    // FILE: scripts\items\weapons\named\cr_named_orc_sword_2h.nut
    // context: cr_named_orc_sword_2h.create.m.Description
    {
        en = "A massive, crudely sharpened shard of metal that makes up for its stunted length through sheer weight. Too heavy to be used effectively by the average human."
        es = ""
    }
    // FILE: scripts\items\weapons\named\legend_named_bastardsword.nut
    // context: legend_named_bastardsword.create.m.Description
    {
        en = "This longsword is a true masterpiece, with a blade that is both flexible yet extremely durable."
        es = ""
    }
    // FILE: scripts\items\weapons\named\named_broken_axe.nut
    // context: named_broken_axe.create.m.Name
    {
        en = "Teeth of Ruin"
        es = "Dientes de la ruina"
    }
    // context: named_broken_axe.create.m.Description
    {
        en = "A large sharp axe, serrated with teeth which cause horrific wounds. Checking its edge almost cost you your thumb."
        es = ""
    }
    // context: named_broken_axe.create.m.ArmamentIcon
    {
        en = "juchifu"
        es = ""
    }
    // FILE: scripts\items\weapons\named\named_broken_cleaver.nut
    // context: named_broken_cleaver.create.m.Name
    {
        en = "Tribal's Honour"
        es = "Honor tribal"
    }
    // context: named_broken_cleaver.create.m.Description
    {
        en = "A heavy savage cleaver, worn and beaten, but made of some strange kind of incredibly heavy and durable metal which appears to have prolonged the weapons life long past its counterparts. It is capable of destroying all who stand against you with just the sheer weight alone."
        es = ""
    }
    // context: named_broken_cleaver.create.m.Categories
    {
        en = "Cleaver, Axe, Two-Handed"
        es = ""
    }
    // context: named_broken_cleaver.create.m.ArmamentIcon
    {
        en = "canpodajian2"
        es = ""
    }
    // FILE: scripts\items\weapons\named\named_broken_sword.nut
    // context: named_broken_sword.create.m.Name
    {
        en = "The Broken Savage"
        es = "El Salvaje Roto"
    }
    // context: named_broken_sword.create.m.Description
    {
        en = "A heavy savage sword, worn and beaten, but made of some strange kind of incredibly heavy and durable metal which appears to have prolonged the weapons life long past its counterparts. It is capable of destroying all who stand against you with just the sheer weight alone."
        es = ""
    }
    // context: named_broken_sword.create.m.Categories
    {
        en = "Sword, Mace, Hammer, Axe, Two-Handed"
        es = ""
    }
    // context: named_broken_sword.create.m.ArmamentIcon
    {
        en = "canpodajian"
        es = ""
    }
    // FILE: scripts\items\weapons\named\named_fan_axe.nut
    // context: named_fan_axe.create.m.Name
    {
        en = "Golden Dawn"
        es = "Alba dorada"
    }
    // context: named_fan_axe.create.m.Description
    {
        en = "A long, two-handed axe that doubles as a very heavy fan"
        es = "Un hacha larga a dos manos que también sirve de abanico muy pesado"
    }
    // FILE: scripts\items\weapons\named\named_katar.nut
    // context: named_katar.create.m.Description
    {
        en = "An exquisitely crafted H-shaped horizontal blade sitting above the knuckles. Has a thickened tip that is particularily effective at piercing armor but its construction prevents it from being gripped with two hands."
        es = ""
    }
    // en = "<bowyer:str>'s <name:str>"
    // en base_es
    // en = "<bowyer:str>'s <name:str>"
    // en base_es
    // FILE: scripts\items\weapons\named\named_northern_sling.nut
    // context: named_northern_sling.create.m.Description
    {
        en = "A sling adapted by the nothern houses for warfare. It features a bigger pouch for heavier rocks, but trades off precision for damage and range. With rocks being everywhere it will never run out of ammunition."
        es = ""
    }
    // FILE: scripts\items\weapons\named\named_sling.nut
    // en = "A leather sling on a metal-reinforced staff, used to hurl stones at the enemy. With stones abundant everywhere, it will never run out of ammunition."
    // en base_es
    // FILE: scripts\items\weapons\named\named_spontoon.nut
    // context: named_spontoon.create.m.Description
    {
        en = "Some spontoon-style axes which used the same shaped blades mounted on the side of the weapon with a shorter handle, it's a huge and heavy battle spear with amazing power."
        es = ""
    }
    // context: named_spontoon.onEquip.thrust.m.Overlay
    {
        en = "jinweapon02_01"
        es = ""
    }
    // context: named_spontoon.onEquip.jab.m.Overlay
    {
        en = "jinweapon19_01"
        es = ""
    }
    // context: named_spontoon.onEquip.crstrike.m.Overlay
    {
        en = "jinweapon02_02"
        es = ""
    }
    // FILE: scripts\items\weapons\named\named_staff.nut
    // context: named_staff.create.m.Name
    {
        en = "Grimwar's Staff"
        es = "Bastón de Grimwar"
    }
    // context: named_staff.create.m.Description
    {
        en = "A sturdy staff with a crystal ball on its tip, it catches the light in mysterious ways."
        es = ""
    }
    // FILE: scripts\items\weapons\named\named_twinaxes.nut
    // context: named_twinaxes.create.m.Name
    {
        en = "Fang of Malice"
        es = "Colmillo de la malicia"
    }
    // context: named_twinaxes.create.m.Description
    {
        en = "A unique way of northern fighting, maybe holding these two axes in each hand is a good idea? These masterfully crafted axes come as a set, and were apparently an heirloom of the last Barbarian King."
        es = ""
    }
    // context: named_twinaxes.create.m.ArmamentIcon
    {
        en = "yemanrenshuangfu"
        es = ""
    }
    // FILE: scripts\items\weapons\named\named_twincleavers.nut
    // en = "Fury"
    // en base_es
    // context: named_twincleavers.create.m.Description
    {
        en = "A unique way of northern fighting, maybe holding these two cleavers in each hand is a good idea? These masterfully crafted cleavers come as a set, and were apparently an heirloom of the last Barbarian King."
        es = ""
    }
    // FILE: scripts\items\weapons\necro_lorekeeper_book.nut
    // en = "The Black Book"
    // en base_es
    // en = "An old and eerie looking tome with a fleshen cover. Its pages are filled with inscrutable writing and mysterious drawings that you can't begin to understand. The longer you look at the book, the more uneasy it makes you feel. Perhaps someone with more knowledge in ancient languages could make some sense of it."
    // en base_es
    // context: necro_lorekeeper_book.::inherit().getTooltip.result.insert().text
    {
        en = "Contains forbidden knowledge that only those well versed in languages of the past can make use of"
        es = ""
    }
    // FILE: scripts\items\weapons\special\ssu_legendary_axe.nut
    // context: ssu_legendary_axe.::inherit().create.m.Name
    {
        en = "[color=#456ca0]Winter's Touch, the Ijirok's Remembrance[/color]"
        es = ""
    }
    // context: ssu_legendary_axe.::inherit().create.m.Description
    {
        en = "One of the seven legendary weapons,\n[color=#456ca0]Winter's Touch[/color] is the embodiment of death's cold embrace.\nCreated from the frozen lake of the Hunting Grounds, the bitterly cold ice this blade has growing from it never seems to melt."
        es = ""
    }
    // context: ssu_legendary_axe.::inherit().getTooltip.result.push().text
    {
        en = "One of the seven [color=#456ca0]Legendary[/color] weapons."
        es = ""
    }
    // context: ssu_legendary_axe.::inherit().getTooltip.result.push().text
    {
        en = "Inflicts the [color=%positive%]Chilled[/color] status effect on hit."
        es = ""
    }
    // context: ssu_legendary_axe.::inherit().getTooltip.result.push().text
    {
        en = "Inflicts the [color=%positive%]Staggered[/color] status effect on hit."
        es = ""
    }
    // FILE: scripts\items\weapons\special\ssu_legendary_cleaver.nut
    // context: ssu_legendary_cleaver.::inherit().create.m.Name
    {
        en = "[color=#456ca0]Bloodfang Twinblades[/color]"
        es = ""
    }
    // context: ssu_legendary_cleaver.::inherit().create.m.Description
    {
        en = "One of the seven legendary weapons,\n[color=#456ca0]Bloodfang Twinblades[/color] gleam with a sinister light, their edges serrated like the fangs they were crafted from.\nIndividually, they are lifeless, but when united, they pulse with a thirst for blood, their true power unleashed in a symphony of blood, bone, and steel.\nThe blades can cut through the toughest armor, leaving behind wounds that never fully heal."
        es = ""
    }
    // context: ssu_legendary_cleaver.::inherit().getTooltip.result.push().text
    {
        en = "When [color=%negative%]Bloodied[/color], grants the user [color=%positive%]20%[/color] additional damage dealt and recieved."
        es = ""
    }
    // context: ssu_legendary_cleaver.::inherit().getTooltip.result.push().text
    {
        en = "When attacking enemies that bleed, heals the player equal to the damage inflicted."
        es = ""
    }
    // context: ssu_legendary_cleaver.::inherit().getTooltip.result.push().text
    {
        en = "Bleeds inflicted with this weapon are permanent."
        es = ""
    }
    // FILE: scripts\items\weapons\special\ssu_legendary_dagger.nut
    // context: ssu_legendary_dagger.create.m.Name
    {
        en = "[color=#456ca0]Obsidian Dagger[/color]"
        es = ""
    }
    // context: ssu_legendary_dagger.create.m.Description
    {
        en = "One of the seven legendary weapons,\nthe [color=#456ca0]Obsidian Dagger[/color] was given to you by a witch after tempering it with your blood.\nReflections in its glass seem to move on their own, but this is clearly a trick of the eye.\nVery curiously, however, blood never seems to dry if it rests upon the obsidian."
        es = ""
    }
    // context: ssu_legendary_dagger.getTooltip.result.push().text
    {
        en = "Inflicts the [color=%positive%]Withered[/color] status effect on hit."
        es = ""
    }
    // context: ssu_legendary_dagger.getTooltip.result.push().text
    {
        en = "Resurrects any human killed with it as a Wiederganger fighting for you."
        es = ""
    }
    // FILE: scripts\items\weapons\special\ssu_legendary_hammer.nut
    // context: ssu_legendary_hammer.::inherit().create.m.Name
    {
        en = "[color=#679d5e]Nature's Judgement[/color]"
        es = ""
    }
    // context: ssu_legendary_hammer.::inherit().create.m.Description
    {
        en = "One of the seven legendary weapons,\n[color=#679d5e]Nature's Judgement[/color] is forged from the heartwood of the oldest living tree in the forest and imbued with the essence of nature itself.\nIts construction is entwined with living roots and mystical runes that glow with green light. The sheer force its blows can bring will shatter flesh and steel alike."
        es = ""
    }
    // context: ssu_legendary_hammer.::inherit().getTooltip.result.push().text
    {
        en = "When swung, this weapon unleashes a powerful shockwave to all enemies in adjacent tiles to the target."
        es = ""
    }
    // context: ssu_legendary_hammer.::inherit().getTooltip.result.push().text
    {
        en = "Inflicts the [color=%positive%]Rooted[/color] status effect on hit."
        es = ""
    }
    // context: ssu_legendary_hammer.::inherit().getTooltip.result.push().text
    {
        en = "Slowly repairs [color=%positive%]+10[/color] durability per turn."
        es = ""
    }
    // FILE: scripts\items\weapons\special\ssu_legendary_spear.nut
    // context: ssu_legendary_spear.::inherit().create.m.Name
    {
        en = "[color=#456ca0]Specter's Requiem[/color]"
        es = ""
    }
    // context: ssu_legendary_spear.::inherit().create.m.Description
    {
        en = "One of the seven legendary weapons,\n[color=#456ca0]Specter's Requiem[/color] emits a low, mournful wail that echoes through the air when swung, freezing the blood of any nearby foes. Said to be wielded by a forgotten warrior cursed to eternal unrest, this weapon can phase through armor and shields, leaving only ghostly wounds that fester in the soul of those unfortunate enough to face against the wielder."
        es = ""
    }
    // context: ssu_legendary_spear.::inherit().create.m.Categories
    {
        en = "Spear, Polearm, Two-Handed"
        es = ""
    }
    // context: ssu_legendary_spear.::inherit().getTooltip.result.push().text
    {
        en = "Attacks from this weapon [color=%negative%]ignore[/color] armor."
        es = ""
    }
    // FILE: scripts\items\weapons\special\ssu_legendary_sword.nut
    // context: ssu_legendary_sword.::inherit().create.m.Name
    {
        en = "[color=#456ca0]Reproach of the Old Gods[/color]"
        es = ""
    }
    // context: ssu_legendary_sword.::inherit().create.m.Description
    {
        en = "One of the seven legendary weapons,\n[color=#456ca0]Reproach of the Old Gods[/color] bends purples and oranges until it seemingly carries twilight itself in its fuller.\nHeld to the touch, one cannot tell if they are being burned or chilled. Magic or well-crafted, whatever the weapon is it vibrates as though it were fighting off power immense and you need only swing it to find the steel's true charge."
        es = ""
    }
    // en = "Sword, Two-Handed"
    // en base_es
    // context: ssu_legendary_sword.::inherit().getTooltip.result.push().text
    {
        en = "Inflicts an additional [color=%positive%]15%[/color] damage that ignores armor, and chains, on up to three targets."
        es = ""
    }
    // FILE: scripts\items\weapons\spontoon01.nut
    // context: spontoon01.create.m.Name
    {
        en = "Short Spear"
        es = "Lanza corta"
    }
    // context: spontoon01.create.m.Description
    {
        en = "A simple pike with a short shaft. Can be used for striking and blocking, while its suitable length is designed to concentrate the force of a punch and thrust at enemies."
        es = ""
    }
    // FILE: scripts\items\weapons\spontoon02.nut
    // context: spontoon02.create.m.Name
    {
        en = "Spontoon"
        es = "Espontón"
    }
    // context: spontoon02.create.m.Description
    {
        en = "A pair of blades or lugs on each side, giving the weapon the look of a military fork. Can be used for striking and blocking, while its suitable length is designed to concentrate the force of a punch and thrust at enemies."
        es = ""
    }
    // context: spontoon02.onEquip.thrust.m.Overlay
    {
        en = "jinweapon18_01"
        es = ""
    }
    // context: spontoon02.onEquip.strike.m.Overlay
    {
        en = "jinweapon18_02"
        es = ""
    }
    // FILE: scripts\items\weapons\spontoon03.nut
    // context: spontoon03.create.m.Name
    {
        en = "Heavy Halberd"
        es = "Alabarda pesada"
    }
    // context: spontoon03.create.m.Description
    {
        en = "A half-pike featured a more elaborate head than the typical pike. Can be used to thrust at the enemy, or pummel them into submission."
        es = ""
    }
    // context: spontoon03.onEquip.thrust.m.Overlay
    {
        en = "jinweapon12_01"
        es = ""
    }
    // FILE: scripts\items\weapons\ssu_kriegsmesser.nut
    // en = "Kriegsmesser"
    // en base_es
    // context: ssu_kriegsmesser.create.m.Description
    {
        en = "Messer are characterized by their single-edged blades. The blade is certainly brutally efficient in cutting, but the simple design has also a subtlety that is easily overlooked."
        es = ""
    }
    // FILE: scripts\scenarios\world\lone_wolf_easy_scenario.nut
    // context: lone_wolf_easy_scenario.create.m.Name
    {
        en = "Not So Lone Wolf"
        es = "Lobo no tan solitario"
    }
    // context: lone_wolf_easy_scenario.create.m.Description
    {
        en = "[p=c][img]gfx/ui/events/event_35.png[/img][/p][p]You have been traveling for a long time, taking part in tourneys and sparring with young nobles. A hedge knight as tall as a tree, you never needed anybody for long. Is it true still?\n\n[color=#bcad8c]Lone Wolf:[/color] Start with a single experienced hedge knight and great equipment but low funds.\n[color=#bcad8c]Elite Few:[/color] Only hire top talents, if PTR is used, everyone begins with Personal Armor.\n[color=#bcad8c]Avatar:[/color] If your lone wolf dies, the campaign ends.\n[color=#bcad8c]of the Same Mind:[/color] Encounter other champions through events to join your cause.[/p]"
        es = ""
    }
    // en = "the Lone Wolf"
    // en base_es
    // FILE: scripts\scenarios\world\necro_lorekeeper_scenario.nut
    // en = "The Lorekeeper"
    // en base_es
    // context: necro_lorekeeper_scenario.create.m.Description
    {
        en = "[p=c][img]gfx/ui/events/event_173.png[/img][/p][p] After what felt like an eternity dedicated to research, you finally feel ready to unleash the fruits of your labour upon the living!\n\n[color=#bcad8c]Ancient Loyalties:[/color] Start with the Lorekeeper and two reliable servants. If the Lorekeeper dies, the binds are broken and the journey ends.\n[color=#bcad8c]Grim Companions:[/color] Undead can be found and bound to your will, while mortals wither away from your dark magic. Cultists, Gravediggers, Graverobbers, Anatomists, and Necromancers will flock to join you but other backgrounds cost 30% more to recruit and maintain. Cannot hire pious backgrounds.\n[color=#bcad8c]Terrible reputation:[/color] Recruits cannot hate the undead, relationships are poor with all factions and degrade slowly each day. Undead are passive towards you, and will steadily return to neutral if relations turn negative.[/p]"
        es = ""
    }
    // context: necro_lorekeeper_scenario.onSpawnAssets.bro.setTitle()
    {
        en = "the Lorekeeper"
        es = ""
    }
    // context: necro_lorekeeper_scenario.onSpawnPlayer.n.addPlayerRelation()
    {
        en = "Wary of necromancers"
        es = "Recela de los nigromantes"
    }
    // context: necro_lorekeeper_scenario.onSpawnPlayer.n.addPlayerRelation()
    {
        en = "To whom it may concern, my nuts hang"
        es = "A quien pueda interesar: me cuelgan los huevos"
    }
    // context: necro_lorekeeper_scenario.onGenerateBro.bro.improveMood()
    {
        en = "I feel strange...but in a good way!"
        es = ""
    }
    // context: necro_lorekeeper_scenario.onGenerateBro.bro.worsenMood()
    {
        en = "Is terrified for their life"
        es = ""
    }
    // FILE: scripts\scenarios\world\sellswords_scenario.nut
    // context: sellswords_scenario.create.m.Description.format()
    {
        // this.m.Description = format("[p=c][img]gfx/ui/events/event_113.png[/img][/p][p]Most sellswords were from the upper classes, third sons with little hope of marriage or a home. They were trained in arms, and given their first set of armor, but then sent out to earn their own way. The best became part of an established Lord's menie, the worst died, the in-betweens bounced from pillar to post with the occasional bout of outlawry or perils.\n[color=#bcad8c]Versatile and Circumspect:[/color] Everyone in your company begins with [color=#008060]%s[/color] (check mod config).\n[color=#bcad8c]Mercenary:[/color] All your recruits will have 20%% higher daily wages.\n[color=#bcad8c]Lifelong Allies:[/color] If all three of your starting men should die, the campaign ends.[/p]", perk);
        mode = "pattern"
        en = "[p=c][img]gfx/ui/events/event_113.png[/img][/p][p]Most sellswords were from the upper classes, third sons with little hope of marriage or a home. They were trained in arms, and given their first set of armor, but then sent out to earn their own way. The best became part of an established Lord's menie, the worst died, the in-betweens bounced from pillar to post with the occasional bout of outlawry or perils.\n[color=#bcad8c]Versatile and Circumspect:[/color] Everyone in your company begins with [color=#008060]<perk>[/color] (check mod config).\n[color=#bcad8c]Mercenary:[/color] All your recruits will have 20%% higher daily wages.\n[color=#bcad8c]Lifelong Allies:[/color] If all three of your starting men should die, the campaign ends.[/p]"
        es = ""
    }
    // context: sellswords_scenario.onSpawnAssets.bro.improveMood()
    {
        en = "A brand new day"
        es = ""
    }
    // FILE: scripts\scenarios\world\ssu_dryad_scenario.nut
    // context: ssu_dryad_scenario.create.m.Name
    {
        en = "Dryad"
        es = "Dríada"
    }
    // context: ssu_dryad_scenario.create.m.Description
    {
        en = "[p=c][img]gfx/ui/events/legend_heartwood.png[/img][/p][p]The Dryads of the wild woods are wary of humans, prefering the company of the fauna and flora that surrounds them. \n\n[color=#bcad8c]Woodborne:[/color] Can cast Dryad magic, summoning woodland beings and imbuing allies with power.\n[color=#bcad8c]Heart of the Forest:[/color] Start the game with a Forest Heart, use this to attune yourself to that of the Greenwoods.\n[color=#bcad8c]Solitary:[/color] The Dryad hates nearly all humans, refusing to recruit anybody except wildlings, herbalists, beast tamers and other practictioners of wild magic.\n[color=#bcad8c]Avatar:[/color] If your Dryad dies, its game over.[/p]"
        es = ""
    }
    // context: ssu_dryad_scenario.onSpawnAssets.bros[0].getBackground().m.RawDescription
    {
        en = "%name% has only ever known the heartwoods, the world of man is strange and disgusting."
        es = ""
    }
    // FILE: scripts\skills\actives\banner_wave.nut
    // context: banner_wave.create.m.Name
    {
        en = "Emblem of Valor"
        es = "Emblema del valor"
    }
    // context: banner_wave.create.m.Description
    {
        en = "As the banner billows in the wind, it serves as a beacon of inspiration for allies, granting them temporary AP."
        es = ""
    }
    // context: banner_wave.getTooltip.ret.text
    {
        en = "Grants all allied units within 8 tiles [color=%positive%]1[/color] additional Action Point for their next turn."
        es = ""
    }
    // FILE: scripts\skills\actives\break_free_skill.nut
    // en = "Break Free"
    // en base_es
    // en = "Use everything at your disposal to free yourself from what is holding you in place. Hack, slash, cut or gnaw at it if need be!"
    // en base_es
    // context: break_free_skill.getTooltip.tooltip.text
    {
        // text = "Has a [color=%positive%]" + this.getChance() + "%[/color] chance to succeed, based on Melee Skill. Each failed attempt will increase the chance to succeed for subsequent attempts."
        mode = "pattern"
        en = "Has a [color=%positive%]<this.getChance()>%[/color] chance to succeed, based on Melee Skill. Each failed attempt will increase the chance to succeed for subsequent attempts."
        es = ""
    }
    // context: break_free_skill.getTooltip.tooltip.push().text
    {
        en = "Net Mastery makes this signficantly easier"
        es = "Dominio de la Red lo hace considerablemente más fácil"
    }
    // context: break_free_skill.getTooltip.tooltip.push().text
    {
        en = "Escape Artist makes this signficantly easier"
        es = ""
    }
    // context: break_free_skill.onUse.Tactical.EventLog.logEx()
    {
        // this.Tactical.EventLog.logEx(this.Const.UI.getColorizedEntityName(_user) + " effortlessly breaks free (Chance: " + toHit + ", Rolled: " + rolled + ")");
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(_user)> effortlessly breaks free (Chance: <toHit>, Rolled: <rolled>)"
        es = ""
    }
    // en = "<actor:str_tag> breaks free (Chance: <chance:int>, Rolled: <rolled:int>)"
    // en base_es
    // en = "<actor:str_tag> fails to break free (Chance: <chance:int>, Rolled: <rolled:int>)"
    // en base_es
    // FILE: scripts\skills\actives\canpodajian_01.nut
    // context: canpodajian_01.create.m.Name
    {
        en = "Epee sweep"
        es = "Barrido de estoque"
    }
    // context: canpodajian_01.create.m.Description
    {
        en = "It's not sharp at all, but you might not feel so good if it hits you."
        es = ""
    }
    // context: canpodajian_01.create.m.KilledString
    {
        en = "Swiped to death"
        es = ""
    }
    // context: canpodajian_01.getTooltip.ret.push().text
    {
        en = "Has a [color=%positive%]50%[/color] chance to stun on a hit"
        es = ""
    }
    // context: canpodajian_01.getTooltip.ret.push().text
    {
        en = "Has a [color=%positive%]50%[/color] chance to staggered on a hit"
        es = ""
    }
    // context: canpodajian_01.onUse.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(_user) + " has stunned " + this.Const.UI.getColorizedEntityName(_targetTile.getEntity()) + " for two turns");
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(_user)> has stunned <this.Const.UI.getColorizedEntityName(_targetTile.getEntity())> for two turns"
        es = ""
    }
    // context: canpodajian_01.onUse.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(_user) + " has staggered " + this.Const.UI.getColorizedEntityName(_targetTile.getEntity()) + " for one turn");
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(_user)> has staggered <this.Const.UI.getColorizedEntityName(_targetTile.getEntity())> for one turn"
        es = ""
    }
    // FILE: scripts\skills\actives\cr_clarity_skill.nut
    // context: cr_clarity_skill.create.m.Name
    {
        en = "Clarify"
        es = "Lucidez"
    }
    // context: cr_clarity_skill.create.m.Description
    {
        en = "A well honed mind can perceive more in each instant, making time appear slower in key instants of need."
        es = ""
    }
    // FILE: scripts\skills\actives\cr_delay.nut
    // context: cr_delay.create.m.Name
    {
        en = "Delay"
        es = "Demora"
    }
    // en = "Switch places with another character directly adjacent, provided neither the target is stunned or rooted, nor the character using the skill is. Rotate the battle line to keep fresh troops in front!"
    // en base_es
    // context: cr_delay.getTooltip.ret.push().text
    {
        en = "[color=%negative%]Can not be used while rooted[/color]"
        es = "[color=%negative%]No se puede usar mientras se está inmovilizado[/color]"
    }
    // FILE: scripts\skills\actives\cr_hook_skill.nut
    // en = "Hook"
    // en = "A target 2 tiles away is hooked and pulled close if there is space. Anyone hit will be staggered and lose initiative. A target can not be pulled up a level of height, but may take damage if it is pulled down several levels of height at once. Shieldwall, Spearwall and Riposte will be canceled for a successfully hooked-in target. A rooted target can not be hooked."
    // en base_es
    // context: cr_hook_skill.getTooltip.ret.push().text
    {
        en = "Has [color=%positive%]+10%[/color] chance to hit"
        es = "Tiene un [color=%positive%]+10%[/color] de probabilidad de acierto"
    }
    // en = "<user:str_tag> hooks in <entity:str_tag>"
    // en base_es
    // FILE: scripts\skills\actives\cr_overwhelm_attack.nut
    // context: cr_overwhelm_attack.create.m.Name
    {
        en = "Quick Feint"
        es = "Finta rápida"
    }
    // context: cr_overwhelm_attack.create.m.Description
    {
        en = "Use a subtle feint to give yourself a strategic edge in combat by keeping adversaries off guard. Can be used every other turn."
        es = ""
    }
    // context: cr_overwhelm_attack.getTooltip.ret.push().text
    {
        en = "Can affect up to 4 adjacent targets"
        es = ""
    }
    // context: cr_overwhelm_attack.getTooltip.ret.push().text
    {
        en = "Inflicts the 'Overwhelmed' debuff to all enemies hit by the attack"
        es = ""
    }
    // FILE: scripts\skills\actives\crcleave.nut
    // context: crcleave.create.m.Name
    {
        en = "Rend Flesh"
        es = "Desgarrar carne"
    }
    // en = "A brute force cleaving attack that can inflict bleeding wounds if there is no armor absorbing the blow and if the target is able to bleed at all."
    // en base_es
    // context: crcleave.create.m.KilledString
    {
        en = "Rent"
        es = ""
    }
    // context: crcleave.getTooltip.ret.push().text
    {
        // text = "Inflicts additional stacking [color=%damage%]" + dmg + "[/color] bleeding damage per turn, for 2 turns"
        mode = "pattern"
        en = "Inflicts additional stacking [color=%damage%]<dmg>[/color] bleeding damage per turn, for 2 turns"
        es = ""
    }
    // FILE: scripts\skills\actives\crcudgel_skill.nut
    // context: crcudgel_skill.create.m.Name
    {
        en = "False Swipe"
        es = "Barrida falsa"
    }
    // en = "A slow overhead strike performed with full force to cudgel a target to pulp. Anyone hit with a blow like this will be dazed and gasping for air, unable to put full force behind their blows for two turns."
    // en base_es
    // context: crcudgel_skill.getTooltip.ret.push().text
    {
        en = "Inflicts [color=%damage%]100%[/color] more damage against armor and ignores additional [color=%damage%]33%[/color] armor, but [color=%damage%]33%[/color] less to hitpoints."
        es = ""
    }
    // FILE: scripts\skills\actives\crdecapitate.nut
    // context: crdecapitate.create.m.Name
    {
        en = "Rive"
        es = "Hender"
    }
    // en = "A devastating blow aimed to decapitate the target on the spot. Does more damage to hitpoints, the more the target is already wounded. Killing the target will always decapitate it, if at all possible."
    // en base_es
    // context: crdecapitate.getTooltip.ret.push().text
    {
        // text = "Inflicts [color=%damage%]" + damage_regular_min + "[/color] - [color=%damage%]" + damage_regular_max * 2 + "[/color] damage depending on how wounded the target already is, of which [color=%damage%]0[/color] - [color=%damage%]" + damage_direct_max + "[/color] can ignore armor"
        mode = "pattern"
        en = "Inflicts [color=%damage%]<damage_regular_min>[/color] - [color=%damage%]<damage_regular_max*2>[/color] damage depending on how wounded the target already is, of which [color=%damage%]0[/color] - [color=%damage%]<damage_direct_max>[/color] can ignore armor"
        es = ""
    }
    // context: crdecapitate.getTooltip.ret.push().text
    {
        // text = "Inflicts [color=%damage%]" + damage_Armor_min + "[/color] - [color=%damage%]" + damage_Armor_max + "[/color] damage to armor"
        mode = "pattern"
        en = "Inflicts [color=%damage%]<damage_Armor_min>[/color] - [color=%damage%]<damage_Armor_max>[/color] damage to armor"
        es = ""
    }
    // context: crdecapitate.getTooltip.ret.push().text
    {
        en = "Deal [color=%damage%]20%[/color] more damage per level of difference between your and your target's Morale as long as your Morale is higher than that of your target."
        es = ""
    }
    // FILE: scripts\skills\actives\crrapidmarch_skill.nut
    // context: crrapidmarch_skill.getTooltip.ret.text
    {
        en = "Grant a nearby ally 'Rapid March' effect, reduced his Action Point cost for movement by [color=%positive%]1[/color] for each tile, but the Fatigue cost is doubled."
        es = ""
    }
    // FILE: scripts\skills\actives\crstaff_sweep.nut
    // context: crstaff_sweep.create.m.Name
    {
        en = "Sweep"
        es = "Barrido"
    }
    // context: crstaff_sweep.create.m.Description
    {
        en = "Sweep your staff along the floor to make your enemies lose their balance!"
        es = ""
    }
    // en = "Can hit up to 3 targets"
    // en base_es
    // context: crstaff_sweep.getTooltip.ret.push().text
    {
        en = "Has [color=%negative%]-5%[/color] chance to hit"
        es = "Tiene un [color=%negative%]-5%[/color] de probabilidad de acierto"
    }
    // en = "<actor:str_tag> struck a blow that leaves <victim:str_tag> dazed"
    // en base_es
    // FILE: scripts\skills\actives\crstamina_skill.nut
    // context: crstamina_skill.create.m.Name
    {
        en = "Unceasing Mysteries"
        es = "Misterios incesantes"
    }
    // context: crstamina_skill.create.m.Description
    {
        en = "The Grail ripped the Thunderskin from flesh. The Heart is the Blood's Drum, and here is its secret doctrine..."
        es = ""
    }
    // context: crstamina_skill.getTooltip.ret.text
    {
        // text = "Gain [color=%positive%]+" + this.m.time + "[/color] action point"
        mode = "pattern"
        en = "Gain [color=%positive%]+<this.m.time>[/color] action point"
        es = ""
    }
    // context: crstamina_skill.getTooltip.ret.text
    {
        en = "Will gain [color=%positive%]1[/color] more action point and cost [color=%negative%]5[/color] more fatigue each time you use it."
        es = ""
    }
    // FILE: scripts\skills\actives\crstrike.nut
    // en = "Strike"
    // en base_es
    // en = "A sweeping strike in a wide arc that hits three adjacent tiles in counter-clockwise order over some distance. Be careful around your own men unless you want to relieve your payroll!"
    // en base_es
    // context: crstrike.create.m.Overlay
    {
        en = "jinweapon12_02"
        es = ""
    }
    // en = "Can hit up to 2 targets"
    // en base_es
    // FILE: scripts\skills\actives\crwhip.nut
    // en = "Whip"
    // en base_es
    // FILE: scripts\skills\actives\earth_hammer_smite_skill.nut
    // context: earth_hammer_smite_skill.create.m.Name
    {
        en = "Nature's Wrath"
        es = "Ira de la Naturaleza"
    }
    // context: earth_hammer_smite_skill.create.m.Description
    {
        en = "A powerful overhead strike performed with full force to smash a target and their surroundings to bits. Anyone hit will be staggered and lose initiative."
        es = ""
    }
    // en = "Crushed"
    // en base_es
    // context: earth_hammer_smite_skill.getTooltip.ret.push().text
    {
        en = "Has a [color=%positive%]100%[/color] chance to stagger on a hit."
        es = ""
    }
    // context: earth_hammer_smite_skill.getTooltip.ret.push().text
    {
        en = "Unleashes a powerful shockwave on hit to all enemies in adjacent tiles to the target."
        es = ""
    }
    // en = "uproot"
    // FILE: scripts\skills\actives\forest_blessing.nut
    // context: forest_blessing.create.m.Name
    {
        en = "Blessings of the Forest"
        es = "Bendiciones del bosque"
    }
    // context: forest_blessing.create.m.Description
    {
        en = "Instill a target with the power of the Forest's Heart for two turns, granting them additional damage and combat ability. Can not be used while engaged in melee."
        es = ""
    }
    // context: forest_blessing.getTooltip.ret.push().text
    {
        // text = "Has a range of [color=%positive%]" + this.m.MaxRange + "[/color], can only target damaged units."
        mode = "pattern"
        en = "Has a range of [color=%positive%]<this.m.MaxRange>[/color], can only target damaged units."
        es = ""
    }
    // context: forest_blessing.getTooltip.ret.push().text
    {
        en = "[color=%positive%]+25%[/color] Damage"
        es = "[color=%positive%]+25%[/color] Daño"
    }
    // context: forest_blessing.getTooltip.ret.push().text
    {
        en = "[color=%positive%]+15[/color] Melee Skill"
        es = ""
    }
    // context: forest_blessing.getTooltip.ret.push().text
    {
        en = "[color=%positive%]+15[/color] Ranged Skill"
        es = ""
    }
    // context: forest_blessing.getTooltip.ret.push().text
    {
        en = "[color=%positive%]+15[/color] Melee Defense"
        es = ""
    }
    // context: forest_blessing.getTooltip.ret.push().text
    {
        en = "[color=%positive%]+15[/color] Ranged Defense"
        es = ""
    }
    // context: forest_blessing.getTooltip.ret.push().text
    {
        // text = "Has [color=%positive%]" + ammo + "[/color] charges left"
        mode = "pattern"
        en = "Has [color=%positive%]<ammo>[/color] charges left"
        es = ""
    }
    // context: forest_blessing.getTooltip.ret.push().text
    {
        en = "[color=%negative%]Needs a heart filled with power equipped[/color]"
        es = ""
    }
    // FILE: scripts\skills\actives\ghost_collect_fragment_skill.nut
    // context: ghost_collect_fragment_skill.::inherit().onUse.::Tactical.EventLog.logEx()
    {
        // ::Tactical.EventLog.logEx(::Const.UI.getColorizedEntityName(_user) + "\'s fragments return to itself");
        mode = "pattern"
        en = "<::Const.UI.getColorizedEntityName(_user)>'s fragments return to itself"
        es = ""
    }
    // FILE: scripts\skills\actives\howl_player.nut
    // context: howl_player.create.m.Name
    {
        en = "Howl"
        es = "Aullido"
    }
    // context: howl_player.create.m.Description
    {
        en = "Let loose a howl, boosting the morale of all allied direwolves within 6 tiles."
        es = ""
    }
    // FILE: scripts\skills\actives\jab.nut
    // context: jab.create.m.Name
    {
        en = "Jab"
        es = "Golpe rápido"
    }
    // context: jab.create.m.Description
    {
        en = "A full forced prong performed for maximum reach rather than force that can hit two tiles in a straight line."
        es = ""
    }
    // en = "Impaled"
    // en base_es
    // context: jab.create.m.Overlay
    {
        en = "jinweapon19_02"
        es = ""
    }
    // FILE: scripts\skills\actives\mod_banshee_scream.nut
    // context: mod_banshee_scream.create.m.Name
    {
        en = "Banshee Scream"
        es = "Grito de banshee"
    }
    // context: mod_banshee_scream.create.m.Description
    {
        en = "Unleash a piercing, otherworldly sound that is bound to scar anyone unfortunate enough to hear it."
        es = ""
    }
    // context: mod_banshee_scream.getTooltip.ret.extend().text
    {
        // text = "Inflicts [color=%damage%]" + damage_regular_min + "[/color] - [color=%damage%]" + damage_regular_max + "[/color] damage that ignores armor"
        mode = "pattern"
        en = "Inflicts [color=%damage%]<damage_regular_min>[/color] - [color=%damage%]<damage_regular_max>[/color] damage that ignores armor"
        es = ""
    }
    // context: mod_banshee_scream.getTooltip.ret.extend().text
    {
        en = "Damage is reduced by target's [color=%negative%]Resolve[/color]"
        es = ""
    }
    // context: mod_banshee_scream.getTooltip.ret.extend().text
    {
        en = "Has a chance to inflict [color=%negative%]Horrified[/color] effect"
        es = ""
    }
    // context: mod_banshee_scream.onUse.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(_user) + " uses Banshee Scream");
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(_user)> uses Banshee Scream"
        es = ""
    }
    // en = "<actor:str_tag> is horrified"
    // en base_es
    // FILE: scripts\skills\actives\mod_ghost_depossess.nut
    // context: mod_ghost_depossess.create.m.Name
    {
        en = "Depossess"
        es = "Desposeer"
    }
    // context: mod_ghost_depossess.create.m.Description
    {
        en = "Leave your victim's body."
        es = ""
    }
    // context: mod_ghost_depossess.create.m.Overlay
    {
        en = "scry"
        es = ""
    }
    // FILE: scripts\skills\actives\mod_ghost_phase_through.nut
    // context: mod_ghost_phase_through.create.m.Description
    {
        en = "Flying in a straight line, move up to 3 tiles away, dealing damage to any enemies you pass through. Has a 50% chance to apply the 'Distracted' effect."
        es = ""
    }
    // context: mod_ghost_phase_through.getTooltip.ret.extend().text
    {
        en = "Deal damage to any entity you have passed through"
        es = ""
    }
    // FILE: scripts\skills\actives\mod_ghost_possess.nut
    // context: mod_ghost_possess.create.m.Name
    {
        en = "Possess"
        es = "Poseer"
    }
    // context: mod_ghost_possess.create.m.Description
    {
        en = "Take control of a living creature."
        es = ""
    }
    // context: mod_ghost_possess.onDelayedEffect.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(_user) + " vanishes");
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(_user)> vanishes"
        es = ""
    }
    // en = "<actor:str_tag> has rallied"
    // en base_es
    // FILE: scripts\skills\actives\mod_horrific_scream.nut
    // en = "Horrific Scream"
    // en base_es
    // context: mod_horrific_scream.create.m.Description
    {
        en = "Unleash a haunting, ethereal wail that is sure to strike fear into the hearts of all who hear it."
        es = ""
    }
    // en = "<actor:str_tag> uses Horrific Scream"
    // en base_es
    // FILE: scripts\skills\actives\mod_insect_breath.nut
    // context: mod_insect_breath.create.m.Name
    {
        en = "Insects Breath"
        es = "Aliento de insectos"
    }
    // context: mod_insect_breath.create.m.Description
    {
        en = "Exhale a swarm of malevolent insects, enveloping your foes in a torrential cloud of biting and stinging creatures."
        es = ""
    }
    // context: mod_insect_breath.getTooltip.ret.push().text
    {
        en = "[color=%negative%]Can only be used once per battle[/color]"
        es = ""
    }
    // FILE: scripts\skills\actives\mod_raise_all_undead.nut
    // context: mod_raise_all_undead.::inherit().create.m.Name
    {
        en = "The Danse Macabre"
        es = "La danza macabra"
    }
    // context: mod_raise_all_undead.::inherit().create.m.Description
    {
        en = "Witness the darkest depths of necromantic power. Unleash a wave of unholy energy that reanimates all suitable corpses."
        es = ""
    }
    // context: mod_raise_all_undead.::inherit().getTooltip.ret.push().text
    {
        en = "Has an [color=%positive%]unlimited[/color] range."
        es = ""
    }
    // context: mod_raise_all_undead.::inherit().getTooltip.ret.push().text
    {
        en = "Raises all suitable corpses on the map as a Wiederganger, lasts until the end of combat."
        es = ""
    }
    // context: mod_raise_all_undead.::inherit().getTooltip.ret.push().text
    {
        en = "[color=%negative%]Can only be used once per battle.[/color]"
        es = ""
    }
    // context: mod_raise_all_undead.::inherit().getTooltip.ret.push().text
    {
        en = "[color=%negative%]Has been spent[/color]."
        es = ""
    }
    // context: mod_raise_all_undead.::inherit().getTooltip.ret.push().text
    {
        // text = "There is [color=%positive%]" + count + "[/color] corpse available for resurrection"
        mode = "pattern"
        en = "There is [color=%positive%]<count>[/color] corpse available for resurrection"
        es = ""
    }
    // context: mod_raise_all_undead.::inherit().getTooltip.ret.push().text
    {
        // text = "There are [color=%positive%]" + count + "[/color] corpses available for resurrection"
        mode = "pattern"
        en = "There are [color=%positive%]<count>[/color] corpses available for resurrection"
        es = ""
    }
    // context: mod_raise_all_undead.::inherit().getTooltip.ret.push().text
    {
        en = "[color=%negative%]There is currently no suitable corpse on the map[/color]"
        es = ""
    }
    // context: mod_raise_all_undead.::inherit().onUse.::Tactical.EventLog.log()
    {
        // ::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(_user) + " has reanimated the fallen!");
        mode = "pattern"
        en = "<::Const.UI.getColorizedEntityName(_user)> has reanimated the fallen!"
        es = ""
    }
    // FILE: scripts\skills\actives\mod_summon_skeleton.nut
    // context: mod_summon_skeleton.create.m.Name
    {
        en = "Reanimate Skeleton"
        es = "Reanimar esqueleto"
    }
    // context: mod_summon_skeleton.create.m.Description
    {
        en = "Use blood magic to re-animate one of your bone piles, and send it marching into the enemy. Takes a toll on the users mental state as they try and drag a spirit from the afterlife to inhabit the remains."
        es = ""
    }
    // context: mod_summon_skeleton.getTooltip.ret.extend().text
    {
        en = "The strength of the reanimated corpse scales based on the current resolve of the caster."
        es = ""
    }
    // context: mod_summon_skeleton.getTooltip.ret.extend().text
    {
        en = "Each successive cast makes it harder for the user to drag another soul from the ethereal plane."
        es = ""
    }
    // context: mod_summon_skeleton.getTooltip.ret.extend().text
    {
        // text = "There are " + this.getNumberOfSpawnsAvailable() + " spawns available in your inventory"
        mode = "pattern"
        en = "There are <this.getNumberOfSpawnsAvailable()> spawns available in your inventory"
        es = ""
    }
    // context: mod_summon_skeleton.getTooltip.ret.extend().text
    {
        en = "Will reanimate a strengthened undead."
        es = ""
    }
    // context: mod_summon_skeleton.getTooltip.ret.extend().text
    {
        en = "Will reanimate a regular undead."
        es = ""
    }
    // context: mod_summon_skeleton.getTooltip.ret.extend().text
    {
        en = "Will reanimate a weakened undead."
        es = ""
    }
    // context: mod_summon_skeleton.onUse.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(actor) + " suffered [color=%negative%]backlash[/color] from the summoning ritual");
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(actor)> suffered [color=%negative%]backlash[/color] from the summoning ritual"
        es = ""
    }
    // FILE: scripts\skills\actives\mod_summon_zombie.nut
    // context: mod_summon_zombie.create.m.Name
    {
        en = "Reanimate Zombie"
        es = "Reanimar zombi"
    }
    // context: mod_summon_zombie.create.m.Description
    {
        en = "Use blood magic to re-animate a fashioned corpse, and send it stumbling into the enemy. Takes a toll on the users mental state as they try and drag a spirit from the afterlife to inhabit the corpse."
        es = ""
    }
    // FILE: scripts\skills\actives\mod_summon_zombie_dog.nut
    // context: mod_summon_zombie_dog.create.m.Name
    {
        en = "Reanimate Hound"
        es = "Reanimar sabueso"
    }
    // context: mod_summon_zombie_dog.create.m.Description
    {
        en = "Use blood magic to re-animate one of your canid corpses, and send it towards the enemy flank. Takes a toll on the users mental state as they try and drag a spirit from the afterlife to inhabit the remains."
        es = ""
    }
    // context: mod_summon_zombie_dog.getTooltip.ret.extend().text
    {
        en = "Will reanimate an undead hound."
        es = ""
    }
    // FILE: scripts\skills\actives\natural_regrowth.nut
    // context: natural_regrowth.create.m.Description
    {
        en = "Heals a friendly unit, removing all fresh injuries and healing up to 60 health per use. Can not be used while engaged in melee."
        es = ""
    }
    // context: natural_regrowth.getTooltip.ret.push().text
    {
        en = "You can heal up to [color=%positive%]60[/color] hitpoints."
        es = ""
    }
    // FILE: scripts\skills\actives\prepare_hook_skill.nut
    // context: prepare_hook_skill.create.m.Name
    {
        en = "Wind Up"
        es = "Tomar impulso"
    }
    // context: prepare_hook_skill.create.m.Description
    {
        en = "Evaluate your enemy, preparing your next attack to push them back"
        es = ""
    }
    // context: prepare_hook_skill.getTooltip.ret.text
    {
        en = "The next attack will push the enemy back and baffle them if it connects"
        es = ""
    }
    // FILE: scripts\skills\actives\puncture_low.nut
    // en = "Puncture"
    // en base_es
    // en = "A well-placed attack at the opponent armor's weakspots. Ignores all armor but is harder to hit with and can not land critical hits for additional damage, nor inflict additional damage with double grip."
    // en base_es
    // en = "Stabbed"
    // en base_es
    // context: puncture_low.getTooltip.ret.extend().text
    {
        en = "Hit chance determined by your targets fatigue, 0% if they are fresh and 100% if they are exhausted. If your target is dazed or parried hitchance is increased by +10%.  If they are stunned or netted you gain +25%. If they are grappled, sleeping, or fleeing you gain +50%. Dagger mastery doubles your chance to hit. These bonuses stack up to 100%.  "
        es = ""
    }
    // FILE: scripts\skills\actives\serrated_axe.nut
    // en = "Execute"
    // en base_es
    // context: serrated_axe.create.m.Description
    {
        en = "Use the serrated teeth to slash at an enemy mercilessly, leaving the victim bleeding profusely. Bleed damage is affected by Axe Mastery."
        es = ""
    }
    // en = "Ripped to shreds"
    // en base_es
    // context: serrated_axe.getTooltip.ret.push().text
    {
        en = "Deal [color=%damage%]15%[/color] more damage per stack against bleeding targets."
        es = ""
    }
    // FILE: scripts\skills\actives\ssu_bone_cleaver_flurry.nut
    // context: ssu_bone_cleaver_flurry.create.m.Name
    {
        en = "Mince"
        es = "Picar"
    }
    // context: ssu_bone_cleaver_flurry.create.m.Description
    {
        en = "A continuous flurry of blows so oppressive that it will send anything that survives reeling."
        es = ""
    }
    // en = "Cleaved"
    // en base_es
    // context: ssu_bone_cleaver_flurry.getTooltip.ret.extend().text
    {
        en = "Will make five separate strikes for [color=%negative%]50%[/color] of the weapon's damage each."
        es = ""
    }
    // context: ssu_bone_cleaver_flurry.getTooltip.ret.extend().text
    {
        en = "Has a higher than normal chance to cause fatalities."
        es = ""
    }
    // context: ssu_bone_cleaver_flurry.getTooltip.ret.push().text
    {
        // text = "Inflicts additional stacking [color=%damage%]" + dmg + "[/color] bleeding damage per turn."
        mode = "pattern"
        en = "Inflicts additional stacking [color=%damage%]<dmg>[/color] bleeding damage per turn."
        es = ""
    }
    // FILE: scripts\skills\actives\ssu_bone_cleaver_slash.nut
    // context: ssu_bone_cleaver_slash.create.m.Description
    {
        en = "A brute force cleaving attack that can inflict devastating bleeding wounds, provided no armour is absorbing the blow."
        es = ""
    }
    // FILE: scripts\skills\actives\ssu_bone_cleaver_swing.nut
    // en = "Swing"
    // en base_es
    // context: ssu_bone_cleaver_swing.create.m.Description
    {
        en = "Swinging the weapons in a wide arc that hits three adjacent tiles in counter-clockwise order. Be careful around your own men unless you want to relieve your payroll!"
        es = ""
    }
    // context: ssu_bone_cleaver_swing.getTooltip.ret.push().text
    {
        en = "Will make two separate strikes for [color=%negative%]65%[/color] of the weapon's damage each"
        es = ""
    }
    // context: ssu_bone_cleaver_swing.onTargetHit.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(_targetEntity) + " is bleeding");
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(_targetEntity)> is bleeding"
        es = ""
    }
    // FILE: scripts\skills\actives\ssu_ghost_spear_strike.nut
    // context: ssu_ghost_spear_strike.create.m.Name
    {
        en = "Wailing Strike"
        es = "Golpe del lamento"
    }
    // context: ssu_ghost_spear_strike.create.m.Description
    {
        en = "A slow overhead strike performed with full force. Due to the nature of the weapon used, it strikes directly at the soul of the enemy."
        es = ""
    }
    // context: ssu_ghost_spear_strike.create.m.KilledString
    {
        en = "Chopped"
        es = "Troceado"
    }
    // FILE: scripts\skills\actives\summon_dryad_lindy.nut
    // context: summon_dryad_lindy.create.m.Description
    {
        en = "Summons a wood-bound leviathan. Needs a free nearby tile to spawn in. Can not be used while engaged in melee."
        es = ""
    }
    // context: summon_dryad_lindy.getTooltip.ret.push().text
    {
        en = "Summons a Woodland Leviathan"
        es = ""
    }
    // context: summon_dryad_lindy.getTooltip.ret.push().text
    {
        en = "Costs 5 Forest Heart charges"
        es = ""
    }
    // FILE: scripts\skills\actives\summon_dryad_snake.nut
    // context: summon_dryad_snake.create.m.Description
    {
        en = "Summons a wood-bound serpent. Needs a free nearby tile to spawn in. Can not be used while engaged in melee."
        es = ""
    }
    // context: summon_dryad_snake.getTooltip.ret.push().text
    {
        en = "Summons a Woodland Serpent"
        es = ""
    }
    // context: summon_dryad_snake.getTooltip.ret.push().text
    {
        en = "Costs 1 Forest Heart charge"
        es = ""
    }
    // FILE: scripts\skills\actives\summon_dryad_unhold.nut
    // context: summon_dryad_unhold.create.m.Description
    {
        en = "Summons a woodland protector. Needs a free nearby tile to spawn in. Can not be used while engaged in melee."
        es = ""
    }
    // context: summon_dryad_unhold.getTooltip.ret.push().text
    {
        en = "Summons a Woodland Protector"
        es = ""
    }
    // context: summon_dryad_unhold.getTooltip.ret.push().text
    {
        en = "Costs 3 Forest Heart charges"
        es = ""
    }
    // FILE: scripts\skills\actives\summon_dryad_wolf.nut
    // context: summon_dryad_wolf.create.m.Description
    {
        en = "Summons a wood-bound wolf. Needs a free nearby tile to spawn in. Can not be used while engaged in melee."
        es = ""
    }
    // context: summon_dryad_wolf.getTooltip.ret.push().text
    {
        en = "Summons a Woodland Wolf"
        es = ""
    }
    // FILE: scripts\skills\actives\throw_acid_flask_02.nut
    // en = "Throw Acid Flask"
    // en base_es
    // en = "Throw a flask of acid towards a target, where it will shatter and spray its contents. The acid will slowly corrode away any armor of those hit - friend and foe alike."
    // en base_es
    // context: throw_acid_flask_02.getTooltip.ret.push().text
    {
        // text = "Has [color=%positive%]" + ammo + "[/color] use left"
        mode = "pattern"
        en = "Has [color=%positive%]<ammo>[/color] use left"
        es = ""
    }
    // context: throw_acid_flask_02.getTooltip.ret.push().text
    {
        en = "[color=%negative%]Has been used[/color]"
        es = "[color=%negative%]Ya se ha usado[/color]"
    }
    // FILE: scripts\skills\actives\throw_acid_flask_focus.nut
    // context: throw_acid_flask_focus.create.m.Name
    {
        en = "Targeted Throw Acid Flask"
        es = "Arrojar frasco de ácido con puntería"
    }
    // context: throw_acid_flask_focus.getTooltip.ret.push().text
    {
        en = "Reduces the target's armor by [color=%damage%]30%[/color] each turn for 3 turns."
        es = ""
    }
    // FILE: scripts\skills\actives\throw_acid_flask_focus_02.nut
    // context: throw_acid_flask_focus_02.getTooltip.ret.push().text
    {
        en = "Reduces the target's armor by [color=%damage%]37.5%[/color] each turn for 3 turns."
        es = ""
    }
    // FILE: scripts\skills\actives\throw_acid_flask_pro.nut
    // context: throw_acid_flask_pro.getTooltip.ret.push().text
    {
        en = "Reduces the target's armor by [color=%damage%]20%[/color] each turn for 3 turns."
        es = "Reduce la armadura del objetivo un [color=%damage%]20%[/color] cada turno por [color=%damage%]3[/color] turnos."
    }
    // context: throw_acid_flask_pro.getTooltip.ret.push().text
    {
        en = "Has a [color=%damage%]50%[/color] chance to hit bystanders at the same or lower height level as well."
        es = ""
    }
    // FILE: scripts\skills\actives\throw_acid_flask_pro_02.nut
    // context: throw_acid_flask_pro_02.getTooltip.ret.push().text
    {
        en = "Reduces the target's armor by [color=%damage%]25%[/color] each turn for 3 turns."
        es = ""
    }
    // context: throw_acid_flask_pro_02.getTooltip.ret.push().text
    {
        // text = "Last for at least [color=%positive%]" + 2 + "[/color] turns"
        mode = "pattern"
        en = "Last for at least [color=%positive%]<2>[/color] turns"
        es = ""
    }
    // FILE: scripts\skills\actives\throw_holy_water_focus.nut
    // context: throw_holy_water_focus.create.m.Name
    {
        en = "Targeted Throw Blessed Water"
        es = "Arrojar agua bendita con puntería"
    }
    // en = "Throw a flask of blessed water towards a target, where it will shatter and spray its contents. The blessed water will burn the undead, but will not affect other targets."
    // en base_es
    // context: throw_holy_water_focus.getTooltip.ret.push().text
    {
        en = "Inflicts at least [color=%damage%]30[/color] damage to hitpoints for [color=%damage%]3[/color] turns, all of which ignores armor"
        es = ""
    }
    // en = "Only affects undead targets"
    // en base_es
    // context: throw_holy_water_focus.getTooltip.ret.push().text
    {
        // text = "Has [color=%positive%]" + ammo + "[/color] bottle of holy water left"
        mode = "pattern"
        en = "Has [color=%positive%]<ammo>[/color] bottle of holy water left"
        es = ""
    }
    // context: throw_holy_water_focus.getTooltip.ret.push().text
    {
        en = "[color=%negative%]No bottles of holy water left[/color]"
        es = ""
    }
    // FILE: scripts\skills\actives\throw_holy_water_pro.nut
    // en = "Throw Blessed Water"
    // en base_es
    // context: throw_holy_water_pro.getTooltip.ret.push().text
    {
        en = "Inflicts at least [color=%damage%]20[/color] damage to hitpoints for [color=%damage%]3[/color] turns, all of which ignores armor"
        es = ""
    }
    // FILE: scripts\skills\actives\throw_net_free.nut
    // context: throw_net_free.create.m.Name
    {
        en = "Throw Portable Net"
        es = "Lanzar red portátil"
    }
    // context: throw_net_free.create.m.Description
    {
        en = "Throw a net on your target in order to prevent them from moving or defending themself effectively."
        es = "Lanza una red a tu objetivo para evitar que se mueva o se defienda eficazmente."
    }
    // context: throw_net_free.getTooltip.ret.extend().text
    {
        en = "Some targets can never be caught or ensnared"
        es = "Algunos objetivos nunca pueden ser atrapados ni enredados"
    }
    // context: throw_net_free.getTooltip.ret.extend().text
    {
        en = "Can be used once per battle"
        es = ""
    }
    // FILE: scripts\skills\actives\ttaunt.nut
    // en = "Taunt"
    // en base_es
    // en = "You fight like a cow! Taunt a single opponent into attacking this character instead of taking defensive actions or attacking another, potentially more vulnerable target."
    // en base_es
    // en = "Force the target to engage and attack this character, if possible, on their next turn. Note that targets will still adhere to their group strategy, and may not blindly charge forward."
    // en base_es
    // FILE: scripts\skills\actives\twinaxes_1.nut
    // context: twinaxes_1.create.m.Name
    {
        en = "Hack"
        es = "Hachazo"
    }
    // context: twinaxes_1.create.m.Description
    {
        en = "Continuous chopping attack that bears full force on any target."
        es = ""
    }
    // context: twinaxes_1.create.m.KilledString
    {
        en = "Hacked"
        es = ""
    }
    // context: twinaxes_1.getTooltip.ret.extend().text
    {
        // text = "Will make [color=%positive%]" + hc + "[/color] separate strikes for [color=%positive%]" + hd + "%[/color] of the weapon\'s damage each"
        mode = "pattern"
        en = "Will make [color=%positive%]<hc>[/color] separate strikes for [color=%positive%]<hd>%[/color] of the weapon's damage each"
        es = ""
    }
    // context: twinaxes_1.getTooltip.ret.extend().text
    {
        en = "Inflicts additional [color=%positive%]35%[/color] damage on a hit to the head"
        es = ""
    }
    // FILE: scripts\skills\actives\twinaxes_2.nut
    // en = "Swinging the weapon in a wide arc that hits three adjacent tiles in counter-clockwise order. Be careful around your own men unless you want to relieve your payroll!"
    // en base_es
    // FILE: scripts\skills\actives\twincleavers_2.nut
    // context: twincleavers_2.getTooltip.ret.extend().text
    {
        en = "Will make five separate strikes for 50% of the weapon's damage each"
        es = ""
    }
    // context: twincleavers_2.getTooltip.ret.extend().text
    {
        en = "Has a higher than normal chance to cause fatalities"
        es = ""
    }
    // FILE: scripts\skills\actives\zcr_charge.nut
    // en = "Charge"
    // context: zcr_charge.create.m.Description
    {
        en = "Charge at an enemy up to 2 tiles away, attacking them in the process."
        es = "Carga contra un enemigo situado a hasta [color=#135213]2[/color] casillas de distancia y lo ataca de paso."
    }
    // en = "<actor:str_tag> charges and is repelled"
    // en base_es
    // context: zcr_charge.onTeleportDone.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(_entity) + " charges and tramples " + this.Const.UI.getColorizedEntityName(victim));
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(_entity)> charges and tramples <this.Const.UI.getColorizedEntityName(victim)>"
        es = ""
    }
    // en = "<actor:str_tag> charges and stuns <victim:str_tag>"
    // en base_es
    // context: zcr_charge.onTeleportDone.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(_entity) + " charges and staggers " + this.Const.UI.getColorizedEntityName(victim));
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(_entity)> charges and staggers <this.Const.UI.getColorizedEntityName(victim)>"
        es = ""
    }
    // en = "<actor:str_tag> charges"
    // en base_es
    // FILE: scripts\skills\backgrounds\crsellsword_background.nut
    // context: crsellsword_background.create.m.Name
    {
        en = "Veteran Sellsword"
        es = "Mercenario veterano"
    }
    // en = "Sellswords are expensive, but a life of warfare has forged them into skilled fighters."
    // en base_es
    // en = "%name% the sellsword left the %companyname% and started his own mercenary company. As far as you know, it's a very successful venture and he often buddies up with the men of the %companyname% to work together."
    // en base_es
    // en = "%name% left the %companyname% and started his own competing company. The two companies clashed on opposite sides of a battle between nobles. The sellsword died when a mercenary from the %companyname% stove his head in with a hedge knight's helmet."
    // en base_es
    // en = "\x7b%fullname%'s worked as a sellsword since his father handed down his equipment. | %fullname% can't remember a time when he wasn't a sword for hire. | As a mercenary, %fullname% has never had to look long for work. | The literate talk about letting loose the dogs of war. %fullname% is one such hound. | In war, there is death and profit. %fullname% causes the former to earn the latter. | There has never been a better time for mercenaries like %name% to earn a crown or two. | After his wife ran off with his children, an angry %name% made a steady career as a nasty sellsword. | A decade ago %name% lost everything in a fire. He's been working as a sellsword ever since. | %name% always had the mind for violence and has pursued a long career as a sellsword. | Once dirt poor, %name% has earned a very tidy sum over the years as a sellsword. | %fullname% prefers to keep for himself whence he came, but his reputation as a sword for hire speaks for itself.\x7d \x7bWell experienced, he has traveled in the company of many outfits in his time. | Military campaigns are but notches in his belt. | From work as a lord's bodyguard to being an enforcer for a skeevy merchant, %name% has seen it all. | He once made a living off slaying the wild beasts that encroach on human settlements. | With a grim grin, he boasts he has slain all manner of living creatures. | Through plenty of use, the mercenary has learned a thing or two about weapons you didn't even know existed. | The sellsword is counting how many he has slain to this day and he appears to not be stopping any time soon. | With a sword and shield in hand, the mercenary appears to do what he does best for a living.\x7d \x7bThe man is no stranger to the fields of battle. | The man is no stranger to the cruelties of war. | He is used to the harsh realities of mercenary life. | He is said to be a reliable cog in any shield wall. | Some say he can hold a battle line as well as an oak tree. | Rumors abound that the man enjoys the sight of blood. | Without shame, he takes an uneasy pleasure in the misery of others on the battlefield. | Strangely, he seldom joins others around the campfire, instead keeping to himself. | The man loves to tell a good tale about how he killed this thing or that. | Given a chance, the man is quick to showcase a wide variety of fighting styles.\x7d \x7bAs long as you have the coin, %name% is yours to command. | A true mercenary, %name% will fight anyone for the right price. | Displaying some fine swordsmanship, %name% says he can run any man through. | With but a hint of a nod, %name% agrees to join you if you have the crowns. | Excited for an opportunity to earn coin, %name% knocks his mug on the table.\x7d"
    // en base_es
    // FILE: scripts\skills\backgrounds\necro_ancient_auxiliary.nut
    // en = "Ancient Auxiliary"
    // en base_es
    // context: necro_ancient_auxiliary.create.m.BackgroundDescription
    {
        en = "A reanimated ancient soldier, its bones weathered by the passage of time yet still bearing the marks of formidable skill. Clad in remnants of rusted armor and wielding a tarnished blade, this skeletal auxiliary remains a haunting reminder of battles long past."
        es = ""
    }
    // context: necro_ancient_auxiliary.create.m.GoodEnding
    {
        en = "As the battle's tumult waned, %name%, once a mere vessel for darkness, found itself infused with the essence of valor and purpose. With a resolute heart beating in its empty chest, it laid down their ancient arms, a testament to the transformative power of courage and redemption. Amidst the fading echoes of conflict, %name% stood as a sentinel of hope, its hollow gaze now alight with the gentle flicker of peace, a beacon guiding lost souls towards a brighter dawn. And so, in the annals of legend, the tale of %name% was not one of eternal damnation, but a saga of triumph over the shadows, where even the darkest of beings could find solace in the embrace of light."
        es = ""
    }
    // context: necro_ancient_auxiliary.create.m.BadEnding
    {
        en = "With its last breath rattling through its ancient bones, %name% collapsed amidst the battlefield's desolation. Its empty sockets stared skyward, filled not with the light of redemption, but with the eternal darkness of failure. Forgotten by history, it became yet another grim reminder of the futility of defiance against the tides of fate, lost to the annals of time as little more than a whisper in the wind."
        es = ""
    }
    // context: necro_ancient_auxiliary.onBuildDescription
    {
        en = "{Where %name% orginally comes from is a mystery - their orginal name has been lost to time or washed away on an ancient gravestone far, far away. | Who this creature one was matters little. They serve and obey. That is all that matters. | This one is marked with cuts and nail marks, and still surprisingly fresh. | Come rain, snow or sandstorm %name% happily goes where they please. A truely free soul in a world of toil and dispair. If the world had more people like %name%, it would be a much better place. | This one is marked with stab wounds and cuts across their whole body. Many of which seem ancient in origin. | %name% is marked with wounds, many of which are fatal but have been carefully stitched shut or cauterized - suggesting that at some point, someone cared for this poor fark after death. Who the caretaker was will forever be a mystery however. | This one seems a little older than most, with barely any forms of battle damage across its carcass. Maybe this one died in a peaceful manner? Such things are rare in this world. | This one bares little evidence of a violent death, save for the noose marks around its throat. | With the rampant war and famile across the land, corpses like %name% turn up in droves these days. Mass graves remain uncovered, graveyards barely watched over. Perfect marketplaces to hone the dark arts. | The war of many names created a treaure trove of unliving recruits for necromancers. %name% is one such product of the conflict, seeminly a little more astute and reactive to orders than the average corpse - not that expectations are set very high or anything... | This one was bound and thrown into a river, however the main cause of death seems to be the dozens of arrows pocked across its body. The work of poachers, bored brigands or a vengeful feud come to an end.}{ Don't let the exterior fool you, when fresh game is involved %name% acts with sudden alacrity unbecoming their form. | The presence of anything living will drive this animal into a frenzy, no matter the size. | This corpse also comes with a small satchel of rusted coins, which are going to waste in their current state. You are sure it won't miss them anyway... | %name% lazily swings a rusted shortsword around as they plod aimlessly. | %name% is a fitting name, don't you think? It captures the struggle of this creature well. | While undead, these creatures are more like wild animals than brutal killers. | You poke %name% on what remains of its arm. It turns to look at you, then moves past you to chase a stray dog. You like this one. | %name% is still covered in clods of earth, sand and what else. This also gives you an idea... | The lifeless stare still takes some getting used to. The harder you look the more it feels like something is still in there. Something still human...} {You wonder how long it would take to teach this corpse to best a knight in battle. On second thoughts you aren't sure if you have that much time. | A victim of violence, %name% seems eager to continue the cycle of suffering. Perfect. | While clumsy, this create will make a fine addition to any collector looking to bulk out their macabre hobby. | You get the impression %name% would've been an interesting person to know when they were alive. Oh well. | A victim of murder, lyncing or witchcraft, maybe %name% was just in the wrong place at the wrong time? | %name% almost seems to enjoy their new existance in unlife. | After all, who needs tiring muscles, decent pay and moments of sheer panic? Not this one. | Weathered and beaten, this one will make a fine addition to the collection. | Sometimes you feel guilty to treat these creatures as personal servants.} {Despite everything, the body is willing and the flesh is weak. But you get the impression this won't be a problem. | You jokingly hand the corpse a contract, and it looks at the parchment with some familiarity... | While cheap labour, you really hope you don't need to scrub out any armour it might end up wearing. | You push %name% and it manages to stay standing, which is more impressive than it sounds by walking corpse standards. | But with sharp teeth like that, who needs weapons? | %name% drops to their knees and attempts to eat the critters crawling in the dirt. This will be a long and fruitful relationship. | If anything, %name% will make a decent pack mule for all the things you don't want to carry. | The poor thing looks hungry. | On second thought, maybe %name% isn't memorable enough. Surely you can do better...'}"
        es = ""
    }
    // FILE: scripts\skills\backgrounds\necro_ancient_honour_guard.nut
    // context: necro_ancient_honour_guard.create.m.Name
    {
        en = "Ancient Honour Guard"
        es = "Guardia de honor ancestral"
    }
    // context: necro_ancient_honour_guard.create.m.BackgroundDescription
    {
        en = "Though lacking in durability, this skeleton champion compensates with agility and precision, darting through the fray with an otherworldly grace. Its movements are fluid yet purposeful, guided by the instincts of a warrior long honed in the crucible of conflict."
        es = ""
    }
    // context: necro_ancient_honour_guard.create.m.GoodEnding
    {
        en = "As the final echoes of battle faded into the night, %name% stood amidst the carnage, its bones weary yet unbroken. No longer a puppet to the whims of darkness, but a guardian of the fractured realm it once sought to conquer. With a solemn reverence, it laid down its weapons, a silent oath sworn to never again sow the seeds of chaos. As dawn kissed the horizon with hues of hope, %name% took its final bow, not in defeat, but in the quiet victory of a soul reborn. And so, in the tapestry of legends, the tale of %name% shall endure not as a harbinger of fear, but as a testament to the boundless potential of redemption—a reminder that even the coldest of hearts can thaw beneath the warmth of forgiveness."
        es = ""
    }
    // context: necro_ancient_honour_guard.create.m.BadEnding
    {
        en = "In the dying embers of twilight, %name%, consumed by the darkness that once fueled its existence, succumbed to the allure of power. With malevolent glee, it unleashed unspeakable horrors upon the land, its skeletal visage twisted into a mockery of its former self. The realm, now ensnared in the grip of eternal night, trembled beneath the weight of its tyranny, as the once-heroic figure became a harbinger of despair, forever damned to roam the shadows as a grim specter of destruction."
        es = ""
    }
    // FILE: scripts\skills\backgrounds\necro_ancient_legionary.nut
    // en = "Ancient Legionary"
    // en base_es
    // context: necro_ancient_legionary.create.m.BackgroundDescription
    {
        en = "The skeleton of a long dead warrior. Though its form lacks the flesh and sinew of the living, its combat prowess is unmatched, a testament to the discipline and training of its former life."
        es = ""
    }
    // context: necro_ancient_legionary.create.m.GoodEnding
    {
        en = "In the hushed aftermath of battle, the once-ferocious %name% found itself standing amidst the remnants of chaos, its bones now adorned not with the stains of blood, but with the grace of newfound purpose. With each clatter of its skeletal frame, it echoed a melody of redemption, a symphony of resilience rising from the ashes of strife. As the sun dipped below the horizon, casting its golden hues upon the scarred landscape, %name% knelt, its bony fingers gently tracing the earth. In that moment of quiet reflection, it vowed not to be defined by its past of darkness, but to embrace a future illuminated by the guiding light of honor and compassion. And so, with each step forward, %name% embarked on a journey not of conquest, but of healing—a testament to the enduring power of redemption in a world where even the bleakest souls can find their way home."
        es = ""
    }
    // context: necro_ancient_legionary.create.m.BadEnding
    {
        en = "Time went on, unending as it is for those that are no longer bound to the mortal coil. Eventually %name% found themselves victim to a holy crusade, aimed at those uniquely afflicted with undeath. As the battle's fury reached its crescendo, %name% fought on with reckless abandon, heedless of the toll exacted upon its brittle form. With each strike, bone shattered and splintered, until it lay broken and defeated upon the blood-soaked earth. Its demise served as a grim testament to the folly of pride, a cautionary tale etched in the crimson stains of hubris, destined to be recounted by future generations as a warning against the arrogance of the fallen."
        es = ""
    }
    // FILE: scripts\skills\backgrounds\necro_banshee.nut
    // context: necro_banshee.create.m.Name
    {
        en = "Winselmutter"
        es = "Winselmutter"
    }
    // context: necro_banshee.create.m.BackgroundDescription
    {
        en = "Winselmutters are spectral entities, known for their mournful wails and chilling presence. With flowing hair and pale features, they are said to appear near places of impending death or to herald the passing of individuals from prominent families. Legends speak of their supernatural abilities to foresee tragedy and lament the departure of souls from the mortal realm, their haunting cries echoing through the night as omens of impending doom."
        es = ""
    }
    // context: necro_banshee.create.m.GoodEnding
    {
        en = "Having embraced the light of forgiveness, %name% found solace in letting go of its earthly attachments and embracing the peace of the afterlife. Through acts of redemption and reconciliation, it resolved the unfinished business that tethered it to the mortal realm, allowing its spirit to ascend to a higher plane of existence. As it faded into the radiant glow of transcendence, %name% left behind a legacy of healing and forgiveness, a testament to the power of love and redemption to conquer even the darkest shadows."
        es = ""
    }
    // context: necro_banshee.create.m.BadEnding
    {
        en = "Freed from the confines of its mortal coil, %name% wandered aimlessly through the ethereal plane, its essence consumed by bitterness and rage. Unable to find peace in the afterlife, it became a vengeful spirit, wreaking havoc upon the living in a futile attempt to assuage its own suffering. As its spectral form grew ever more twisted by the darkness that consumed it, %name%'s existence became a tragic tale of unending torment, a warning to all who would dare defy the natural order of life and death."
        es = ""
    }
    // context: necro_banshee.onBuildDescription
    {
        en = "{Once a lost soul wandering the misty realms between worlds, %name% now serves as a spectral sentinel, forever bound to this earthly plane by an ancient curse. | The true identity of %name% remains shrouded in the whispers of the beyond, lost amidst the echoes of forgotten tombs and forgotten lives. | This ethereal entity bears the scars of a violent demise, its spectral form forever haunted by the echoes of its untimely end. | Despite its otherworldly nature, %name% moves with an eerie grace, its ghostly form gliding silently through the shadows. | In the realm of the living, %name% is a silent watcher, its ghostly presence barely perceptible as it drifts through the mortal world. | Beneath its translucent veil, %name% harbors a boundless hunger, its spectral essence yearning for the warmth of life that it can never again possess.}{ Though death has claimed its mortal frame, %name% lingers on, an ethereal remnant of a life long past. | Trapped between realms, %name% exists in a state of perpetual unrest, forever tormented by the memories of its former existence. | In death, %name% has become a harbinger of whispers and shadows, a spectral guardian of secrets lost to the sands of time. | From the shadowy depths of forgotten crypts, %name% emerges as a specter of the night, its form bound to this world by ancient sorceries. | Lost to the annals of history, %name% drifts through the veil between worlds, a ghostly remnant of a bygone era. | In the darkness of the tomb, %name% found its eternal rest disturbed, condemned to wander the mortal realm as a restless spirit.}{ Though its corporeal form may have faded, %name% endures as a spectral wraith, its ethereal presence haunting the desolate halls of its final resting place. | In death, %name% has become an echo of the past, a ghostly apparition doomed to forever roam the earth in search of peace. | Bound by the chains of its own sorrow, %name% wanders the haunted corridors of the world, a ghostly visage forever trapped in the grip of its own torment. | Driven by a thirst for vengeance or perhaps a longing for closure, %name% roams the earth as a restless spirit, its ethereal form a testament to the fragility of mortal life. | In the stillness of the night, %name% walks among the living, a ghostly presence that lingers on the edge of perception, a whisper in the darkness. | Though it may be forgotten by the passage of time, %name% endures as a spectral guardian, its silent vigil a testament to the enduring power of the human spirit. | Once a soul lost to the depths of the underworld, %name% now wanders the mortal realm as a spectral remnant of its former self. | Forgotten by time, %name% exists as a shadowy echo of the past, its ethereal form a haunting reminder of lives long gone. | In death, %name% found neither rest nor solace, condemned to wander the earth as a restless spirit bound by the chains of its own sorrow.}{ Drifting through the veil between worlds, %name% is a silent watcher, its ghostly form a fleeting glimpse of a world beyond mortal comprehension. | Haunted by the memories of its former existence, %name% exists in a state of perpetual unrest, its ethereal presence a haunting reminder of the fragility of life. | In the darkness of the night, %name% walks among the living, a ghostly apparition that lingers on the edge of perception, a whisper in the wind. | Though its mortal form may have perished, %name% endures as a spectral guardian, its ethereal vigil a testament to the enduring power of the human spirit. | Bound by the chains of its own sorrow, %name% wanders the earth as a restless spirit, its ghostly presence a reminder of the depths of despair. | In death, %name% has become a harbinger of whispers and shadows, a silent watcher condemned to roam the earth for all eternity.}"
        es = ""
    }
    // FILE: scripts\skills\backgrounds\necro_embalmbed_priest.nut
    // context: necro_embalmbed_priest.create.m.Name
    {
        en = "Embalmed Priest"
        es = "Sacerdote embalsamado"
    }
    // context: necro_embalmbed_priest.create.m.BackgroundDescription
    {
        en = "Within the shadowed confines of a long-forgotten temple lay a resplendant figure, its decrepit form draped in tattered vestments and jewellery of a bygone era. The humming of dreadful magics swirl around this spectral figure, though before it can be brought to bear against you, words of power roll of your tongue. Now, your magic has bound its soul to your will, the previous consciousness fading into obscurity like the dimming embers of a forgotten flame."
        es = ""
    }
    // context: necro_embalmbed_priest.create.m.GoodEnding
    {
        en = "As the desert winds whisper tales of forgotten kings and lost tombs, %name% stands sentinel amidst the sands, its form bathed in the golden glow of redemption. With each passing moment, it sheds the shackles of its cursed existence, emerging not as a harbinger of dread, but as a guardian of ancient wisdom and protector of sacred lands. In the annals of time, %name%'s legacy endures not as a curse to be feared, but as a beacon of hope—a reminder that even in death, the spark of life and love can never truly be extinguished."
        es = ""
    }
    // context: necro_embalmbed_priest.create.m.BadEnding
    {
        en = "%name% continues to wander to a world it no longer recognizes—a realm devoid of the reverence it once commanded. Cursed to wander the earth as a specter of vengeance, it unleashes its wrath upon unsuspecting travelers, sowing chaos and despair with each step. Forever bound by the chains of its own bitterness, %name%'s legacy is one of sorrow and regret, a cautionary tale of the dangers of clinging to the past at the expense of embracing the present."
        es = ""
    }
    // context: necro_embalmbed_priest.getTooltip.ret.text
    {
        en = "Curses the attacker on death"
        es = ""
    }
    // FILE: scripts\skills\backgrounds\necro_embalmbed_slave.nut
    // context: necro_embalmbed_slave.create.m.Name
    {
        en = "Embalmed Slave"
        es = "Esclavo embalsamado"
    }
    // context: necro_embalmbed_slave.create.m.BackgroundDescription
    {
        en = "A preserved corpse created using long lost methodology. There are rumours about a terrible curse come their final rest, hopefully that's all they are."
        es = ""
    }
    // context: necro_embalmbed_slave.create.m.GoodEnding
    {
        en = "Amidst the crumbling ruins of a forgotten empire, %name% awakens from its slumber, its eyes alight with the fire of ancient knowledge long suppressed. With each step forward, it carries not the weight of curses past, but the wisdom of centuries untold, a beacon guiding lost souls towards the path of enlightenment. In the tapestry of history, %name%'s story is not one of lamentation, but of triumph—a testament to the resilience of the human spirit to rise from the ashes of oblivion and illuminate the world with the light of understanding."
        es = ""
    }
    // context: necro_embalmbed_slave.create.m.BadEnding
    {
        en = "Freed from its age-old slumber, %name% continues on with a hunger that knows no bounds—a craving not for sustenance, but for the souls of the living. With each victim claimed, it grows stronger, its withered form pulsating with unholy energy. As terror grips the land, %name%'s name becomes synonymous with fear, its reign of terror casting a shadow over the sands of time for eternity, a grim reminder of the consequences of tampering with forces beyond mortal comprehension."
        es = ""
    }
    // FILE: scripts\skills\backgrounds\necro_embalmbed_soldier.nut
    // context: necro_embalmbed_soldier.create.m.Name
    {
        en = "Embalmed Soldier"
        es = "Soldado embalsamado"
    }
    // context: necro_embalmbed_soldier.create.m.BackgroundDescription
    {
        en = "Guarding the sacred tombs of antiquity are the rank and file of the Embalmed, their skeletal forms enshrouded in the remnants of ancient armor and wielding weapons long since dulled by time. Legends weave tales of a malevolent curse that lingers upon these spectral sentinels, cursing any who dare defy their eternal vigil."
        es = ""
    }
    // context: necro_embalmbed_soldier.create.m.GoodEnding
    {
        en = "As the sands of time settle, %name%, once bound by curses and forgotten by the world, finds redemption in the embrace of light. With each bandage unwound, revealing not the decay of flesh, but the radiance of a soul reborn, it steps forth from the shadows of the tomb into the dawn of a new era. No longer a relic of a bygone age, but a guardian of wisdom and keeper of secrets, %name%'s journey transcends the confines of mortality, a testament to the enduring power of the human spirit to defy the ravages of time and find eternal peace."
        es = ""
    }
    // context: necro_embalmbed_soldier.create.m.BadEnding
    {
        en = "Awoken from its eternal rest by your hands, %name% continued on with a thirst for vengeance burning in its ancient heart. With curses whispered upon the winds, it stalks the descendants of those who disturbed its tomb, wreaking havoc upon their lives with cruel and merciless intent. In the end, %name%'s wrath knews no bounds, leaving naught but devastation in its wake—a grim testament to the dangers of awakening the wrath of the dead and the folly of tampering with forces beyond mortal ken."
        es = ""
    }
    // FILE: scripts\skills\backgrounds\necro_fallen_hero.nut
    // context: necro_fallen_hero.create.m.BackgroundDescription
    {
        en = "Once a valiant knight sworn to defend their house, Fallen Heroes are victim to a dark magic that twisted their noble spirit into something unholy. Bound by your will, it now roams the land clad in tarnished armor, a haunting echo of its former self. Though memories of its past life linger in the recesses of its decayed mind, the reanimated knight is driven by an insatiable hunger for flesh, forever torn between its lingering sense of duty and the primal urges now given."
        es = ""
    }
    // context: necro_fallen_hero.create.m.GoodEnding
    {
        en = "Despite its cursed existence, %name% found redemption in an unexpected act of heroism. In a pivotal moment of clarity, memories of its former life as a noble knight flooded back, stirring a long-forgotten sense of duty and honor. With newfound purpose, %name% valiantly defended a village besieged by Greenskins, laying down its undead life to protect the innocent. In the aftermath, its soul found peace, released from the shackles of undeath as a reward for its selfless sacrifice."
        es = ""
    }
    // context: necro_fallen_hero.create.m.BadEnding
    {
        en = "Consumed by the insatiable hunger that gnawed at its rotting flesh, %name% descended further into darkness, its once-glorious armor now tarnished by decay and despair. With each passing day, its mind grew more clouded, driven solely by the primal urge to feed on the living. In a twisted parody of its former chivalry, %name% became a terror on the battlefield, slaughtering indiscriminately in a futile attempt to satiate its endless hunger. Hunted by those it once swore to protect, %name% met its end in a blaze of glory, its legacy forever tainted by the darkness that consumed it."
        es = ""
    }
    // FILE: scripts\skills\backgrounds\necro_ghost.nut
    // en = "Geist"
    // en base_es
    // context: necro_ghost.create.m.BackgroundDescription
    {
        en = "Lingering between the realms of the living and the dead, Geists are spirits bound to the mortal realm by unfinished business or unresolved emotions. Often appearing as ethereal apparitions, they retain a connection to the world they once inhabited, haunting the places of their past or the individuals tied to their fate."
        es = ""
    }
    // context: necro_ghost.create.m.GoodEnding
    {
        en = "Guided by the gentle whispers of benevolent spirits, %name% embarked on a journey of self-discovery and enlightenment. Through acts of kindness and compassion, it learned to transcend the pain of its past and embrace the boundless possibilities of the afterlife. As it ascended to a realm of eternal peace and serenity, %name% became a beacon of hope for lost souls, offering guidance and solace to those who still wandered the mortal realm. In the annals of eternity, its presence shone as a testament to the enduring power of love and compassion to overcome the trials of existence."
        es = ""
    }
    // context: necro_ghost.create.m.BadEnding
    {
        en = "Trapped in a realm between the living and the dead, %name% lingers in eternal torment, its spectral form twisted by the weight of unresolved anguish. Haunting the halls of its former abode, it became a malevolent force, feeding off the fear it instills in the hearts of the living. As its presence grew more malevolent with each passing day, %name%'s legacy became one of perpetual despair, a grim reminder of the dangers of lingering in the realm of the living long after one's time has passed."
        es = ""
    }
    // FILE: scripts\skills\backgrounds\necro_lorekeeper.nut
    // en = "Lorekeeper"
    // context: necro_lorekeeper.create.m.BackgroundDescription
    {
        en = "Once a respected librarian in a grand archive of knowledge, the Lorekeeper's existence was forever changed by a dark and ancient curse. In life, they were known for their insatiable thirst for knowledge and their unwavering dedication to preserving the accumulated wisdom of ages past. However, their obsession with forbidden tomes and arcane secrets led them down a path of no return."
        es = ""
    }
    // context: necro_lorekeeper.create.m.GoodEnding
    {
        en = "Driven by their insatiable thirst for forbidden knowledge, %name% delved deeper into the darkest recesses of their buried library, relentlessly seeking to uncover the secrets of ultimate power. They became consumed by their obsession, heedless of the slippery slope that they were heading down. In their reckless pursuit, the Lorekeeper unwittingly stumbled upon a forbidden ritual hidden within the depths of the library's archives. Blinded by ambition, %name% attempted to harness the dark power, believing it would grant them the mastery they so desperately sought over undeath."
        es = ""
    }
    // context: necro_lorekeeper.create.m.BadEnding
    {
        en = "In a climactic battle, %name% fought valiantly against those it swore to destroy, but they were ultimately overwhelmed by the sheer power of the opposing force. In their final moments, they made a desperate sacrifice, consuming themselves and the malevolent force within, hoping to at least destroy those allied against them. As the dust settled and the echoes of battle faded, %name% was nowhere to be seen, their body turned to dust. The price of their hubris. Though their name may fade into obscurity, the eventual end served as a warning to future generations of the dangers that come with unchecked ambition and the pursuit of forbidden knowledge."
        es = ""
    }
    // context: necro_lorekeeper.getTooltip.ret.text
    {
        en = "[color=%positive%]+25%[/color] Experience Gain"
        es = ""
    }
    // context: necro_lorekeeper.getTooltip.ret.text
    {
        en = "Makes an Ancient Scroll every 10 days if your stash has space"
        es = ""
    }
    // context: necro_lorekeeper.getTooltip.ret.text
    {
        en = "Summon Screaming Skulls at the start of each turn. The amount summoned is equal to [color=%positive%]25%[/color] of your level."
        es = ""
    }
    // context: necro_lorekeeper.getTooltip.ret.text
    {
        en = "The Screaming Skulls gain Hitpoints equal to the Lorekeeper's Resolve and deal damage on death equal to [color=%positive%]60-80%[/color] of their current Hitpoints."
        es = ""
    }
    // context: necro_lorekeeper.onBuildDescription
    {
        en = "{Once a respected librarian in a grand archive of knowledge, %name%'s existence was forever changed by a dark and ancient curse. In life, they were known for their insatiable thirst for knowledge and their unwavering dedication to preserving the accumulated wisdom of ages past. However, their obsession with forbidden tomes and arcane secrets led them down a path of no return.}"
        es = ""
    }
    // FILE: scripts\skills\backgrounds\necro_necrosavant.nut
    // en = "Necrosavant"
    // en base_es
    // context: necro_necrosavant.create.m.BackgroundDescription
    {
        en = "In the forbidden depths of ancient tombs and cursed crypts, lurks the necrosavant, a dark and sinister entity born from the forbidden arts of necromancy. Once a mortal practitioner of dark magic, the necrosavant embraced the forbidden knowledge of raising the dead, seeking to defy the natural order and wield power over life and death itself. Through dark rituals and unholy pacts, it became an undead abomination that only survives by feasting on the blood of the living."
        es = ""
    }
    // context: necro_necrosavant.create.m.GoodEnding
    {
        en = "After years of delving into dark magic and necromancy, %name% found redemption in a moment of clarity and remorse. Faced with the consequences of its twisted ambitions and the suffering it had caused, the necrosavant renounced its dark practices and sought to atone for its sins. Through acts of selflessness and compassion, it used its remaining powers to undo the harm it had wrought, restoring balance to the forces of life and death. In the end, the necrosavant sacrificed its own existence to ensure that no more harm would come from its dark arts, leaving behind a legacy of redemption and forgiveness."
        es = ""
    }
    // context: necro_necrosavant.create.m.BadEnding
    {
        en = "Consumed by their insatiable thirst for blood, %name% descended further into darkness, heedless of the destruction it left in its wake. With each soul it ate and every corpse they devoured, its twisted ambitions grew ever more depraved, leaving a trail of death and despair in its wake. As their influence spread, %name% became a feared tyrant, ruling over a kingdom of the undead with an iron fist. In the end, %name%'s lust for power consumed it entirely, leaving behind nothing but a desolate wasteland where only darkness reigned supreme."
        es = ""
    }
    // en = "the Brutal"
    // en base_es
    // context: necro_necrosavant.create.m.Titles
    {
        en = "the Gruesome"
        es = "el Espantoso"
    }
    // en = "the Bloody"
    // en base_es
    // context: necro_necrosavant.create.m.Titles
    {
        en = "the Vile"
        es = "el Vil"
    }
    // context: necro_necrosavant.create.m.Titles
    {
        en = "The Leech"
        es = "La Sanguijuela"
    }
    // context: necro_necrosavant.create.m.Titles
    {
        en = "the Bat"
        es = "el Murciélago"
    }
    // context: necro_necrosavant.onBuildDescription
    {
        en = "{Clothed in strange black robes, %name% appears to be more of an ambassador of the dark than a man of flesh and blood. | A curious fellow, %name% carries a slumped posture, as if he is weighted by otherworldly knowledge. | %name%'s face is hidden well inside the dark of his cowl, a crescent of yellow teeth the only notion that a man dwells within. | Not much is known about %name%, but strange rumors of sorcery and dark arts follow him. | Wherever animals mysteriously begin to die, %name% makes an appearance. | The brooches on %name%'s cloak seem to swirl and dance like midnight in a jug. | %name%'s hands are rare to see, only coming out as if to portray the feelings of his face which lies hidden deep in his hood. | %name%'s eyes could be mistaken for a cat's one day and for a blind man's the next.} {Little is known about whence he came. | From where he hails is but a mystery to most. | Some say he traveled deep into the northern foothills, returning with unspoken knowledge. | Ostensibly, the dark arts are his heritage, or so he puts on. | The man's past is kept from all. Maybe it's just uninteresting, or maybe just the opposite. | One rumor of the man says he traveled the land as a magician. | Rumors of magic surround the man, though some incredulous cynics are hardly impressed. | One rumor is that he was a conman, and another is that he's a sorcerer. You're not sure which you prefer. | With rumors of dark arts being practiced once more, the man's magical proclamation just might be true. | Some say he eats toads for breakfast and black cats for dinner.} {You ask %name% a lot of questions, but through some handwaves and nods, you realize you have forgotten his answers. Or did you ask the questions at all? | %name% produces a dove from his sleeve. An old trick that fancies no one - until it turns in the air, returning to him as a crow. | %name% has shown the ability to shoot smoke from his mouth. It's not fire, but it's close, and has people talking in hushed tones. | %name% floats a gold coin into the air. An amazing display that leaves the man too tired to attempt it again. | Predictions of the weather are common, but %name% is unusually accurate with his own. | %name% asks to read your palms. You decline. His presence alone is as close as you're willing to go. | %name% suggests that the stars are a roadmap to another world. He seems to know a lot about the heavens above. | %name% suggests that the heavens above are in fact just endless streams of beings, continuing on for eons. What a jest! | %name% points to one star in the sky and seems to suggest that is where he came from. You don't ask for a clarification on the matter.}"
        es = "{Vestido con extrañas túnicas negras, %name% parece más un embajador de la oscuridad que un hombre de carne y hueso. | Un tipo curioso: %name% camina encorvado, como si lo agobiara un saber de otro mundo. | El rostro de %name% queda bien oculto en la oscuridad de su capucha; una media luna de dientes amarillos es el único indicio de que dentro habita un hombre. | No se sabe mucho de %name%, pero lo siguen extraños rumores de brujería y artes oscuras. | Allí donde los animales empiezan a morir misteriosamente, aparece %name%. | Los broches de la capa de %name% parecen arremolinarse y danzar como la medianoche en una jarra. | Rara vez se ven las manos de %name%, que solo asoman como para expresar los sentimientos de su rostro, oculto en lo hondo de la capucha. | Los ojos de %name% podrían pasar por los de un gato un día y por los de un ciego al siguiente.} {Poco se sabe de su procedencia. | De dónde viene es un misterio para casi todos. | Hay quien dice que se adentró en las estribaciones del norte y regresó con conocimientos indecibles. | Supuestamente, las artes oscuras le vienen de familia, o eso aparenta. | El pasado de este hombre es un secreto para todos. Quizá sea simplemente aburrido, o quizá todo lo contrario. | Según un rumor, recorrió estas tierras como mago. | Lo rodean rumores de magia, aunque a algunos cínicos incrédulos no les impresionan en absoluto. | Un rumor dice que era un estafador, y otro, que es un hechicero. No sabes cuál prefieres. | Con los rumores de que vuelven a practicarse las artes oscuras, puede que las proclamas mágicas de este hombre sean ciertas. | Dicen que desayuna sapos y cena gatos negros.} {Le haces a %name% muchas preguntas, pero entre gestos de la mano y asentimientos te das cuenta de que has olvidado sus respuestas. ¿O acaso llegaste a preguntar? | %name% saca una paloma de la manga. Un viejo truco que no impresiona a nadie... hasta que da la vuelta en el aire y regresa a él convertida en cuervo. | %name% ha demostrado que es capaz de echar humo por la boca. No es fuego, pero se le acerca, y la gente lo comenta en voz baja. | %name% hace flotar una moneda de oro en el aire. Una exhibición asombrosa que lo deja demasiado agotado para intentarla de nuevo. | Las predicciones del tiempo son comunes, pero las de %name% son inusualmente certeras. | %name% pide leerte las palmas de las manos. Te niegas. Con su mera presencia ya tienes bastante cercanía. | %name% sugiere que las estrellas son un mapa de caminos hacia otro mundo. Parece saber mucho de los cielos. | %name% sugiere que los cielos son en realidad interminables corrientes de seres que se suceden durante eones. ¡Qué ocurrencia! | %name% señala una estrella del cielo y parece dar a entender que viene de allí. No le pides que lo aclare.}"
    }
    // FILE: scripts\skills\backgrounds\necro_skeledog.nut
    // context: necro_skeledog.create.m.Name
    {
        en = "Höllenhund"
        es = "Höllenhund"
    }
    // context: necro_skeledog.create.m.BackgroundDescription
    {
        en = "In the outskirts of unfortunate villages prowls the Höllenhund. Its skeletal frame, adorned with remnants of decaying flesh and jagged bone, exudes an aura of malevolence and dread. With glowing eyes that pierce through the shadows, it traverses the nearby surroundings, ever vigilant in its hunt for lost souls and wayward spirits. It's definitely a good boy!"
        es = ""
    }
    // context: necro_skeledog.create.m.GoodEnding
    {
        en = "In the heart of a nearby battlesite, %name%, found redemption in an unexpected act of compassion. Moved by the plight of a lost soul, it offered guidance and protection, leading the wayward spirit towards the light of salvation. As %name% escorted the soul to its final rest, a profound sense of peace washed over it, dispelling the darkness and illuminating the path to redemption. Transformed by its selfless act, %name% was granted absolution, its spectral form fading into the ether as it found peace in the knowledge that it had helped a soul find its way home."
        es = ""
    }
    // context: necro_skeledog.create.m.BadEnding
    {
        en = "Consumed by the darkness inside it's soul, %name% succumbed to the allure of those primal instincts, becoming a relentless predator of lost souls and wayward spirits. With each passing moment, its hunger for power grew insatiable, driving it to unleash chaos and destruction upon the realm. As %name%'s reign of terror spread, fear gripped the hearts of all who dwelled in the country, their cries of anguish echoing through the shadows as they fell prey to the relentless hunter. In the end, the %name% became a malevolent force of darkness, forever condemned to roam the world as a harbinger of doom and despair."
        es = ""
    }
    // context: necro_skeledog.onBuildDescription
    {
        en = "{Where %name% originally comes from is a mystery - their orginal name has been lost to time or washed away on an ancient gravestone far, far away. | Who this creature one was matters little. They serve and obey. That is all that matters. | This one is marked with cuts and nail marks, and still surprisingly fresh. | Come rain, snow or sandstorm %name% happily goes where they please. A truely free soul in a world of toil and dispair. If the world had more people like %name%, it would be a much better place. | This one is marked with stab wounds and cuts across their whole body. Many of which seem ancient in origin. | %name% is marked with wounds, many of which are fatal but have been carefully stitched shut or cauterized - suggesting that at some point, someone cared for this poor fark after death. Who the caretaker was will forever be a mystery however. | This one seems a little older than most, with barely any forms of battle damage across its carcass. Maybe this one died in a peaceful manner? Such things are rare in this world. | This one bares little evidence of a violent death, save for the noose marks around its throat. | With the rampant war and famile across the land, corpses like %name% turn up in droves these days. Mass graves remain uncovered, graveyards barely watched over. Perfect marketplaces to hone the dark arts. | The war of many names created a treaure trove of unliving recruits for necromancers. %name% is one such product of the conflict, seeminly a little more astute and reactive to orders than the average corpse - not that expectations are set very high or anything... | This one was bound and thrown into a river, however the main cause of death seems to be the dozens of arrows pocked across its body. The work of poachers, bored brigands or a vengeful feud come to an end.}{ Don't let the exterior fool you, when fresh game is involved %name% acts with sudden alacrity unbecoming their form. | The presence of anything living will drive this animal into a frenzy, no matter the size. | This corpse also comes with a small satchel of rusted coins, which are going to waste in their current state. You are sure it won't miss them anyway... | %name% lazily swings a rusted shortsword around as they plod aimlessly. | %name% is a fitting name, don't you think? It captures the struggle of this creature well. | While undead, these creatures are more like wild animals than brutal killers. | You poke %name% on what remains of its arm. It turns to look at you, then moves past you to chase a stray dog. You like this one. | %name% is still covered in clods of earth, sand and what else. This also gives you an idea... | The lifeless stare still takes some getting used to. The harder you look the more it feels like something is still in there. Something still human...} {You wonder how long it would take to teach this corpse to best a knight in battle. On second thoughts you aren't sure if you have that much time. | A victim of violence, %name% seems eager to continue the cycle of suffering. Perfect. | While clumsy, this create will make a fine addition to any collector looking to bulk out their macabre hobby. | You get the impression %name% would've been an interesting person to know when they were alive. Oh well. | A victim of murder, lyncing or witchcraft, maybe %name% was just in the wrong place at the wrong time? | %name% almost seems to enjoy their new existance in unlife. | After all, who needs tiring muscles, decent pay and moments of sheer panic? Not this one. | Weathered and beaten, this one will make a fine addition to the collection. | Sometimes you feel guilty to treat these creatures as personal servants.} {Despite everything, the body is willing and the flesh is weak. But you get the impression this won't be a problem. | You jokingly hand the corpse a contract, and it looks at the parchment with some familiarity... | While cheap labour, you really hope you don't need to scrub out any armour it might end up wearing. | You push %name% and it manages to stay standing, which is more impressive than it sounds by walking corpse standards. | But with sharp teeth like that, who needs weapons? | %name% drops to their knees and attempts to eat the critters crawling in the dirt. This will be a long and fruitful relationship. | If anything, %name% will make a decent pack mule for all the things you don't want to carry. | The poor thing looks hungry. | On second thought, maybe %name% isn't memorable enough. Surely you can do better...'}"
        es = ""
    }
    // FILE: scripts\skills\backgrounds\necro_zombie.nut
    // context: necro_zombie.create.m.BackgroundDescription
    {
        en = "A corpse in varying forms of decay. While slow on the uptake, it makes for a frightning opponent to most. You can also pick any name you like!"
        es = ""
    }
    // context: necro_zombie.create.m.GoodEnding
    {
        en = "Despite its undead nature, %name% experienced a flicker of humanity amidst the decay and despair. Through a series of unlikely events, it formed a connection with a compassionate individual who saw beyond its rotting exterior. Through patience and kindness, this person helped %name% regain fragments of its former self, reminding it of the warmth of friendship and the value of empathy. In time, the zombie's violent urges waned, replaced by a sense of purpose and belonging. Together with its newfound friend, %name% embarked on a journey of redemption, seeking to make amends for the harm it caused in its mindless state."
        es = ""
    }
    // context: necro_zombie.create.m.BadEnding
    {
        en = "There is no beginning or end for %name%. Like any feral animal, they simply wander around—occasionally following hordes of like-minded dead, continually being adopted by new masters, slain, only to rise again and wander some more. %name% repeats this cycle until one day the blow will be fatal. Is this a curse or a blessing? To cheat death in such a manner, many would kill for. But %name% does not care. There is only hunger."
        es = ""
    }
    // FILE: scripts\skills\backgrounds\ssu_dryad_archer_background.nut
    // context: ssu_dryad_archer_background.::inherit().create.m.Name
    {
        en = "Dryad Archer"
        es = "Arquero dríada"
    }
    // context: ssu_dryad_archer_background.::inherit().onBuildDescription
    {
        en = "{%fullname% has roamed the ancient forests for centuries, guarding its secrets and punishing those who defile it. | %fullname% remembers the first sprouting of trees, the bloom of the first flowers, and has vowed to protect them ever since. | With a spirit attuned to the earth and wisdom ancient as the stars, %fullname% has long watched over the Heartwoods. | The forests speak through %fullname%, their whispers guiding every step and decision. | %fullname% is one with the Heartwoods, and to cross paths with them is to face the wrath of nature itself. | As a guardian of the Heartwoods, %fullname% ensures that the balance is maintained, no matter the cost. | Long ago, %fullname% took up the mantle of protector, a duty carried out with unwavering resolve. | %fullname% was born of the Heartwoods, their soul intertwined with every leaf and branch. | %fullname% has seen countless seasons come and go, always ensuring the cycle of life continues. | To disturb the forest is to disturb %fullname%, and that is a mistake few live to repeat.} {With each passing season, %name% grows stronger, learning the ways of nature's wrath. | Having witnessed countless trespassers fall to the forest's fury, %name% knows the woods like no other. | %name% has honed their skills with nature's gifts, their power rivaled by none. | The whispers of the trees guide %name%'s every move, making them a formidable ally or a terrifying foe. | With a touch, %name% can command the very essence of the forest to do their bidding. | Few can stand against the might of %name% when the forest itself rises to their call. | Each step %name% takes is calculated, guided by centuries of knowledge. | %name%'s connection to the earth grants them power and insight beyond mortal comprehension. | To face %name% is to face the very soul of the forest itself. | With every rustling leaf and creaking branch, %name% grows more attuned to the world around them.} {The forest has taught %name% to be both fierce and wise in equal measure. | %name% is no stranger to the cycle of life and death, having seen it unfold for eons. | Their resolve is as unyielding as the ancient trees they protect. | Some say %name% can communicate with the very essence of the forest, guiding it to their will. | %name% is a sentinel of nature, ever-watchful and ever-ready to strike down those who threaten the balance. | Tales of %name%'s deeds echo through the woods, a reminder of the forest's fury. | %name% carries the wisdom of the ages, using it to protect and preserve the sanctity of nature. | The forest's creatures rally to %name%'s side, their loyalty born of mutual respect and ancient bonds. | In battle, %name% is a force of nature, their strikes swift and unrelenting.} {For those who respect the forest, %name% offers their protection and guidance. | %name% fights not for gold, but to preserve the sanctity of nature itself. | With a calm nod, %name% agrees to lend their strength to those who share their cause. | Ready to defend the ancient woods, %name% rises to the challenge, eager to uphold the balance. | For the promise of a safer world, %name% is prepared to strike down any who threaten the Heartwoods.}"
        es = ""
    }
    // FILE: scripts\skills\backgrounds\ssu_dryad_avatar_background.nut
    // context: ssu_dryad_avatar_background.::inherit().create.m.Name
    {
        en = "Dryad Avatar"
        es = "Avatar dríada"
    }
    // context: ssu_dryad_avatar_background.::inherit().create.m.Titles
    {
        en = "the Dryad"
        es = ""
    }
    // FILE: scripts\skills\backgrounds\ssu_dryad_warrior_background.nut
    // context: ssu_dryad_warrior_background.::inherit().create.m.Name
    {
        en = "Dryad Warrior"
        es = "Guerrero dríada"
    }
    // FILE: scripts\skills\effects\acid_effect_strong.nut
    // en = "Sprayed with Acid"
    // en base_es
    // context: acid_effect_strong.getDescription
    {
        // return "This character\'s armor has been sprayed with a Stollwurm\'s acidic blood, which is now slowly eating away at it for another [color=%negative%]" + this.m.TurnsLeft + "[/color] turn(s).";
        mode = "pattern"
        en = "This character's armor has been sprayed with a Stollwurm's acidic blood, which is now slowly eating away at it for another [color=%negative%]<this.m.TurnsLeft>[/color] turn(s)."
        es = ""
    }
    // context: acid_effect_strong.getTooltip.ret.push().text
    {
        en = "[color=%negative%]25%[/color] of head armor is lost each turn"
        es = ""
    }
    // context: acid_effect_strong.getTooltip.ret.push().text
    {
        en = "[color=%negative%]25%[/color] of body armor is lost each turn"
        es = ""
    }
    // en = "<actor:str_tag>'s body has been sprayed with acid"
    // en base_es
    // FILE: scripts\skills\effects\adrenaline_consequntial_effect.nut
    // context: adrenaline_consequntial_effect.getDescription
    {
        en = "Go, go, go! This character has an adrenaline rush and will present destructive power."
        es = ""
    }
    // context: adrenaline_consequntial_effect.getTooltip.text
    {
        en = "[color=%positive%] +5 [/color] Melee Skill"
        es = ""
    }
    // context: adrenaline_consequntial_effect.getTooltip.text
    {
        en = "[color=%positive%] +5% [/color] Damage"
        es = ""
    }
    // context: adrenaline_consequntial_effect.getTooltip.text
    {
        en = "[color=%positive%]6[/color] Fatigue Recovery"
        es = ""
    }
    // context: adrenaline_consequntial_effect.getTooltip.text
    {
        en = "Makes enemies [color=%positive%]25%[/color] more likely to target you"
        es = ""
    }
    // FILE: scripts\skills\effects\bleeding_arrows_effect.nut
    // context: bleeding_arrows_effect.getTooltip.ret.extend().text
    {
        en = "Inflicts a bleed on the target that does 10 damage per turn, for 2 turns"
        es = ""
    }
    // FILE: scripts\skills\effects\cr_bag_effect.nut
    // context: cr_bag_effect.create.m.Name
    {
        en = "Portabal Bag"
        es = "Bolsa portátil"
    }
    // FILE: scripts\skills\effects\cr_bandage_effect.nut
    // context: cr_bandage_effect.create.m.Name
    {
        en = "Bandaged"
        es = "Vendado"
    }
    // FILE: scripts\skills\effects\cr_clarity_effect.nut
    // context: cr_clarity_effect.create.m.Name
    {
        en = "Clarity"
        es = "Claridad"
    }
    // context: cr_clarity_effect.getTooltip.tooltip.push().text
    {
        // text = "[color=%positive%]+" + 2 + "[/color] Action Points"
        mode = "pattern"
        en = "[color=%positive%]+<2>[/color] Action Points"
        es = ""
    }
    // context: cr_clarity_effect.getTooltip.tooltip.push().text
    {
        // text = "[color=%positive%]+" + 1 + "[/color] Action Point"
        mode = "pattern"
        en = "[color=%positive%]+<1>[/color] Action Point"
        es = ""
    }
    // FILE: scripts\skills\effects\cr_consecrated_effect.nut
    // context: cr_consecrated_effect.create.m.Name
    {
        en = "Consecrated"
        es = "Consagrado"
    }
    // context: cr_consecrated_effect.create.m.Description
    {
        en = "This character is being consecrated by holy light"
        es = ""
    }
    // context: cr_consecrated_effect.getTooltip.ret.push().text
    {
        // text = "Loses any immunity to injuries for [color=%negative%]" + this.m.TurnsLeft + "[/color] more turns."
        mode = "pattern"
        en = "Loses any immunity to injuries for [color=%negative%]<this.m.TurnsLeft>[/color] more turns."
        es = ""
    }
    // FILE: scripts\skills\effects\cr_delay_buff_effect.nut
    // context: cr_delay_buff_effect.create.m.Description
    {
        en = "This character has afforded the ability to mass fires more effectively."
        es = ""
    }
    // context: cr_delay_buff_effect.getTooltip.tooltip.push().text
    {
        // text = "[color=%positive%]+" + this.m.MeleeSkillminus + "[/color] Melee Skill"
        mode = "pattern"
        en = "[color=%positive%]+<this.m.MeleeSkillminus>[/color] Melee Skill"
        es = ""
    }
    // context: cr_delay_buff_effect.getTooltip.tooltip.push().text
    {
        // text = "[color=%positive%]+" + this.m.RangedSkillminus + "[/color] Ranged Skill"
        mode = "pattern"
        en = "[color=%positive%]+<this.m.RangedSkillminus>[/color] Ranged Skill"
        es = ""
    }
    // context: cr_delay_buff_effect.getTooltip.tooltip.push().text
    {
        // text = "[color=%positive%]+" + this.m.MeleeDefenseminus + "[/color] Melee Defense"
        mode = "pattern"
        en = "[color=%positive%]+<this.m.MeleeDefenseminus>[/color] Melee Defense"
        es = ""
    }
    // context: cr_delay_buff_effect.getTooltip.tooltip.push().text
    {
        // text = "[color=%positive%]+" + this.m.RangedDefenseminus + "[/color] Ranged Defense"
        mode = "pattern"
        en = "[color=%positive%]+<this.m.RangedDefenseminus>[/color] Ranged Defense"
        es = ""
    }
    // FILE: scripts\skills\effects\cr_delay_debuff_effect.nut
    // context: cr_delay_debuff_effect.create.m.Description
    {
        en = "Time may be needed so this character can regain the initiative by going on the offense. This time is often necessary to set the conditions logistically for the offensive."
        es = ""
    }
    // context: cr_delay_debuff_effect.getTooltip.tooltip.push().text
    {
        // text = "[color=%negative%]-" + this.m.MeleeSkillminus + "[/color] Melee Skill"
        mode = "pattern"
        en = "[color=%negative%]-<this.m.MeleeSkillminus>[/color] Melee Skill"
        es = ""
    }
    // context: cr_delay_debuff_effect.getTooltip.tooltip.push().text
    {
        // text = "[color=%negative%]-" + this.m.RangedSkillminus + "[/color] Ranged Skill"
        mode = "pattern"
        en = "[color=%negative%]-<this.m.RangedSkillminus>[/color] Ranged Skill"
        es = ""
    }
    // context: cr_delay_debuff_effect.getTooltip.tooltip.push().text
    {
        // text = "[color=%negative%]-" + this.m.MeleeDefenseminus + "[/color] Melee Defense"
        mode = "pattern"
        en = "[color=%negative%]-<this.m.MeleeDefenseminus>[/color] Melee Defense"
        es = ""
    }
    // context: cr_delay_debuff_effect.getTooltip.tooltip.push().text
    {
        // text = "[color=%negative%]-" + this.m.RangedDefenseminus + "[/color] Ranged Defense"
        mode = "pattern"
        en = "[color=%negative%]-<this.m.RangedDefenseminus>[/color] Ranged Defense"
        es = ""
    }
    // FILE: scripts\skills\effects\cr_fragile_effect.nut
    // en = "Fragile"
    // en base_es
    // context: cr_fragile_effect.create.m.Description
    {
        en = "This character is fragile cause after reciving an attack to his weakness."
        es = ""
    }
    // context: cr_fragile_effect.getTooltip.tooltip.push().text
    {
        en = "[color=%negative%]-20%[/color] Melee Defense"
        es = ""
    }
    // context: cr_fragile_effect.getTooltip.tooltip.push().text
    {
        en = "[color=%negative%]-20%[/color] Ranged Defense"
        es = ""
    }
    // context: cr_fragile_effect.getTooltip.tooltip.push().text
    {
        en = "[color=%negative%]-20%[/color] Resolve"
        es = ""
    }
    // FILE: scripts\skills\effects\cr_houndmaster_effect.nut
    // context: cr_houndmaster_effect.create.m.Name
    {
        en = "Well Trianed Hound"
        es = "Sabueso bien adiestrado"
    }
    // FILE: scripts\skills\effects\cr_smackdown_effect.nut
    // context: cr_smackdown_effect.create.m.Name
    {
        en = "Smacked Down"
        es = "Tumbado de un golpe"
    }
    // FILE: scripts\skills\effects\cr_sword_butcher_effect.nut
    // context: cr_sword_butcher_effect.create.m.Name
    {
        en = "Hidden Effect"
        es = "Efecto oculto"
    }
    // FILE: scripts\skills\effects\crancientpraetoriani_potion_effect.nut
    // context: crancientpraetoriani_potion_effect.create.m.Name
    {
        en = "Thick Skin"
        es = "Piel gruesa"
    }
    // en = "This character's skin and subdermal tissue has mutated and will rapidly stitch itself back together. The effect is most pronounced on small puncture wounds, where the flesh can seal the wound from all directions evenly."
    // en base_es
    // context: crancientpraetoriani_potion_effect.getTooltip.ret.text
    {
        en = "Is immune to bleeding"
        es = ""
    }
    // en = "Further mutations will cause a longer period of sickness"
    // en base_es
    // FILE: scripts\skills\effects\crbear_potion_effect.nut
    // context: crbear_potion_effect.create.m.Name
    {
        en = "the Relentless Storm"
        es = ""
    }
    // en = "This character's body has mutated to grow at an unnatural pace. In battle, this causes their wounds to close and heal within moments. Outside of battle, it causes unseemly growths, an unquenchable thirst, and disgustingly long finger nails. You once saw them lacerate both arms with a meat cleaver, screeching maniacally that it was 'the only way to keep it in check'. Odd."
    // en base_es
    // context: crbear_potion_effect.getTooltip.ret.text
    {
        en = "Is immune to Baffled"
        es = ""
    }
    // FILE: scripts\skills\effects\crbolstered_effect.nut
    // context: crbolstered_effect.create.m.Name
    {
        en = "Bolstered"
        es = "Reforzado"
    }
    // context: crbolstered_effect.create.m.Description
    {
        en = "This character is feeling bolstered thanks to an adjacent Guardian's support."
        es = ""
    }
    // context: crbolstered_effect.getTooltip.text
    {
        // text = "[color=%positive%]+" + this.m.crBonus + "[/color] Initiative"
        mode = "pattern"
        en = "[color=%positive%]+<this.m.crBonus>[/color] Initiative"
        es = ""
    }
    // context: crbolstered_effect.getTooltip.text
    {
        // text = "[color=%positive%]+" + this.m.crBonus + "[/color] Melee Defense"
        mode = "pattern"
        en = "[color=%positive%]+<this.m.crBonus>[/color] Melee Defense"
        es = ""
    }
    // context: crbolstered_effect.getTooltip.text
    {
        // text = "[color=%positive%]+" + this.m.crBonus + "[/color] Ranged Defense"
        mode = "pattern"
        en = "[color=%positive%]+<this.m.crBonus>[/color] Ranged Defense"
        es = ""
    }
    // FILE: scripts\skills\effects\crbone_plating_effect.nut
    // en = "Bone Plating"
    // en base_es
    // context: crbone_plating_effect.getDescription
    {
        en = "Absorbs half of the first hit which doesn't ignore armor"
        es = ""
    }
    // context: crbone_plating_effect.onBeforeDamageReceived.Tactical.EventLog.logEx()
    {
        en = "Damage reduced by Bone Plating"
        es = ""
    }
    // FILE: scripts\skills\effects\crbonebreaker_effect.nut
    // context: crbonebreaker_effect.create.m.Name
    {
        en = "Fractured"
        es = "Fracturado"
    }
    // en = "<name:str> (x<n:int>)"
    // en base_es
    // context: crbonebreaker_effect.getTooltip.tooltip.push().text
    {
        // text = "[color=%negative%]-" + this.m.Count * 8 + "%[/color] Max Hitpoints"
        mode = "pattern"
        en = "[color=%negative%]-<this.m.Count*8>%[/color] Max Hitpoints"
        es = ""
    }
    // FILE: scripts\skills\effects\crdemonalp_potion_effect.nut
    // context: crdemonalp_potion_effect.create.m.Name
    {
        en = "The Third eye"
        es = "El tercer ojo"
    }
    // en = "This character's eyes have mutated to respond faster and more drastically to low light environments. As a result, they have night vision nearly on par with their sight during the day."
    // en base_es
    // context: crdemonalp_potion_effect.getTooltip.ret.text
    {
        en = "Not affected by being surrounded"
        es = ""
    }
    // FILE: scripts\skills\effects\crdemonhound_potion_effect.nut
    // context: crdemonhound_potion_effect.create.m.Name
    {
        en = "Death Inducement"
        es = "Inducción mortal"
    }
    // en = "This character is able to secrete a substance that vibrates rapidly when stimulated. When applied to weapons, this creates a strong kinetic force that aids in armor penetration."
    // en base_es
    // context: crdemonhound_potion_effect.getTooltip.ret.text
    {
        en = "[color=%positive%]+3[/color] Fatigue Recovery per turn"
        es = ""
    }
    // FILE: scripts\skills\effects\crdistracted_effect.nut
    // en = "Distracted"
    // en base_es
    // context: crdistracted_effect.getDescription
    {
        // return "This character was on the receiving end of a dirty trick. Distracted for [color=%negative%]" + this.m.Count + "[/color] stack(s), they are slower to react and have a harder time landing clean strikes.";
        mode = "pattern"
        en = "This character was on the receiving end of a dirty trick. Distracted for [color=%negative%]<this.m.Count>[/color] stack(s), they are slower to react and have a harder time landing clean strikes."
        es = ""
    }
    // context: crdistracted_effect.getTooltip.text
    {
        // text = "[color=%negative%]-" + this.m.ValidStack + "%[/color] Damage"
        mode = "pattern"
        en = "[color=%negative%]-<this.m.ValidStack>%[/color] Damage"
        es = ""
    }
    // context: crdistracted_effect.getTooltip.text
    {
        // text = "[color=%negative%]-" + this.m.ValidStack + "%[/color] Initiative"
        mode = "pattern"
        en = "[color=%negative%]-<this.m.ValidStack>%[/color] Initiative"
        es = ""
    }
    // en = "<actor:str_tag> regained his focus thanks to his unnatural physiology"
    // en base_es
    // FILE: scripts\skills\effects\crfallenbetrayer_potion_effect.nut
    // context: crfallenbetrayer_potion_effect.create.m.Name
    {
        en = "Serum of Resentment"
        es = "Suero del rencor"
    }
    // en = "This character's body reacts to physical trauma, secreting a calciferous substance that causes their muscles to reflexively sieze and contract at points of impact to minimize muscle damage."
    // en base_es
    // context: crfallenbetrayer_potion_effect.getTooltip.ret.text
    {
        en = "Fatigue damage inflicted from successful hits is increased by [color=%positive%]50%[/color]"
        es = ""
    }
    // FILE: scripts\skills\effects\crfearsome_effect.nut
    // context: crfearsome_effect.create.m.Name
    {
        en = "The Dread"
        es = "El pavor"
    }
    // context: crfearsome_effect.create.m.Description
    {
        en = "This character has killed an enemy recently and looks dreaded. Hitting a target will greatly demoralize him. Missing the attack will waste the effect."
        es = ""
    }
    // context: crfearsome_effect.getTooltip.text
    {
        en = "Hitting a target will greatly demoralize him. Missing the attack will waste the effect."
        es = ""
    }
    // FILE: scripts\skills\effects\crFoB_effect.nut
    // context: crFoB_effect.create.m.Name
    {
        en = "Malicious Wound"
        es = "Herida maliciosa"
    }
    // context: crFoB_effect.getTooltip.text
    {
        en = "This character is bleeding profusely from recently dirty tricks or severe piercing wounds."
        es = ""
    }
    // context: crFoB_effect.getTooltip.text
    {
        // text = "The threshold to receive injury is lowerd by [color=%negative%]" + this.m.Count * 7 + "%[/color]"
        mode = "pattern"
        en = "The threshold to receive injury is lowerd by [color=%negative%]<this.m.Count*7>%[/color]"
        es = ""
    }
    // context: crFoB_effect.getTooltip.text
    {
        // text = "[color=%negative%]-" + this.m.Count * 7 + "%[/color] Resolve"
        mode = "pattern"
        en = "[color=%negative%]-<this.m.Count*7>%[/color] Resolve"
        es = ""
    }
    // FILE: scripts\skills\effects\crgreenschrat_potion_effect.nut
    // context: crgreenschrat_potion_effect.create.m.Name
    {
        en = "Mutated Brawny Muscles"
        es = "Músculos fornidos mutados"
    }
    // en = "This character's legs have mutated to respond much more rapidly and powerfully to external force. As a practical matter, they can maintain their center of balance and respond to nearly any attempt to push them back or uproot them."
    // en base_es
    // context: crgreenschrat_potion_effect.getTooltip.ret.text
    {
        en = "Is not affected by fresh injuries"
        es = ""
    }
    // FILE: scripts\skills\effects\crleaderhexe_potion_effect.nut
    // context: crleaderhexe_potion_effect.create.m.Name
    {
        en = "Uplifting Touch"
        es = "Toque alentador"
    }
    // en = "There's something different about this character. Physically they seem unchanged, yet somehow a sense of dread precedes them. Any harm that they endure, on or off the battlefield, seems to affect another nearby. Useful in a fight, annoying in camp, and surely isolating in every day society."
    // en base_es
    // en = "Re-roll every failed morale check for a second chance"
    // en base_es
    // FILE: scripts\skills\effects\crmeleeskill_effect.nut
    // context: crmeleeskill_effect.onRemoved.Tactical.EventLog.logEx()
    {
        // this.Tactical.EventLog.logEx(this.Const.UI.getColorizedEntityName(this.m.Inflicter) + " uses a feinted " + this.m.InflictedSkill.getName() + " and hits " + this.Const.UI.getColorizedEntityName(actor) + " (Chance: " + this.Math.min(95, this.Math.max(5, chance_to_hit)) + ", Rolled: " + rolled + ")");
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(this.m.Inflicter)> uses a feinted <this.m.InflictedSkill.getName()> and hits <this.Const.UI.getColorizedEntityName(actor)> (Chance: <this.Math.min(95, this.Math.max(5, chance_to_hit))>, Rolled: <rolled>)"
        es = ""
    }
    // context: crmeleeskill_effect.onRemoved.Tactical.EventLog.logEx()
    {
        // this.Tactical.EventLog.logEx(this.Const.UI.getColorizedEntityName(this.m.Inflicter) + " uses a feinted " + this.m.InflictedSkill.getName() + " and misses " + this.Const.UI.getColorizedEntityName(actor) + " (Chance: " + this.Math.min(95, this.Math.max(5, chance_to_hit)) + ", Rolled: " + rolled + ")");
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(this.m.Inflicter)> uses a feinted <this.m.InflictedSkill.getName()> and misses <this.Const.UI.getColorizedEntityName(actor)> (Chance: <this.Math.min(95, this.Math.max(5, chance_to_hit))>, Rolled: <rolled>)"
        es = ""
    }
    // FILE: scripts\skills\effects\crnecrosavantlord_potion_effect.nut
    // context: crnecrosavantlord_potion_effect.create.m.Name
    {
        en = "Dustmourn Coating"
        es = "Recubrimiento de polvo fúnebre"
    }
    // en = "This character's body has the incredible ability to incorporate different blood types - or indeed, blood from entirely different creatures - into itself. This grants them remarkable healing via absorption of blood through skin pores (or more dramatically by drinking it directly)."
    // en base_es
    // context: crnecrosavantlord_potion_effect.getTooltip.ret.text
    {
        en = "Ignore Zone of Control(ZOC) if hitpoints are below [color=%negative%]50%[/color]"
        es = ""
    }
    // FILE: scripts\skills\effects\crorcbehemoth_potion_effect.nut
    // context: crorcbehemoth_potion_effect.create.m.Name
    {
        en = "Unchained Fury"
        es = "Furia desatada"
    }
    // en = "This character's limbic system has been altered with an additional substance that allows them to sustain particularly strenuous anaerobic activity for longer. Their skin seems vaguely greener than you remember, too, but you're sure that's a coincidence."
    // en base_es
    // context: crorcbehemoth_potion_effect.getTooltip.ret.text
    {
        en = "The Fatigue cost of the Adrenaline skill is reduced by [color=%positive%]60%[/color]"
        es = ""
    }
    // FILE: scripts\skills\effects\crorcelite_potion_effect.nut
    // context: crorcelite_potion_effect.create.m.Name
    {
        en = "Brutal Savage"
        es = "Salvaje brutal"
    }
    // context: crorcelite_potion_effect.getTooltip.ret.text
    {
        en = "The penalty to Maximum Fatigue and Initiative from equipped items in your head, body, mainhand and offhand slots is reduced by [color=%positive%]20%[/color]"
        es = ""
    }
    // FILE: scripts\skills\effects\crrapidmarch_effect.nut
    // context: crrapidmarch_effect.getTooltip.tooltip.push().text
    {
        en = "Action Point cost for movement is reduced by [color=%positive%]1[/color] for each tile, but the Fatigue cost is doubled."
        es = ""
    }
    // FILE: scripts\skills\effects\crReachadvantage_effect.nut
    // context: crReachadvantage_effect.getDescription
    {
        en = "This character is using the superior reach of their weapon to keep nearby opponents at bay."
        es = ""
    }
    // FILE: scripts\skills\effects\crreadbackwebknecht_potion_effect.nut
    // context: crreadbackwebknecht_potion_effect.create.m.Name
    {
        en = "Hyper-Mutated Circulatory System"
        es = "Sistema circulatorio hipermutado"
    }
    // en = "This character's body has mutated and propagates poisons and other hazardous substances through the bloodstream much more slowly, allowing them to be disposed of without serious health effects. Curiously, this doesn't seem to affect their ability to get drunk."
    // en base_es
    // context: crreadbackwebknecht_potion_effect.getTooltip.ret.text
    {
        en = "Attacks always apply redback poison, dealing 55 damage over 10 turns"
        es = ""
    }
    // FILE: scripts\skills\effects\crrockunhold_potion_effect.nut
    // context: crrockunhold_potion_effect.create.m.Name
    {
        en = "Titan's Power"
        es = "Poder del titán"
    }
    // context: crrockunhold_potion_effect.getTooltip.ret.text
    {
        en = "Head and Body armor is increased by [color=%positive%]15%[/color]"
        es = ""
    }
    // FILE: scripts\skills\effects\crskinnachzehrer_potion_effect.nut
    // context: crskinnachzehrer_potion_effect.create.m.Name
    {
        en = "Malice Unguis"
        es = "Garra de malicia"
    }
    // en = "This character's body has mutated to regrow skin and muscle tissue much more quickly than normal. Deep injuries heal much faster than normal as a result. They also seem to have developed a strong taste for red meat, but that's probably unrelated."
    // en base_es
    // context: crskinnachzehrer_potion_effect.getTooltip.ret.text
    {
        en = "Lowers the threshold to inflict injuries by [color=%negative%]40%[/color] for both melee and ranged attacks"
        es = ""
    }
    // FILE: scripts\skills\effects\crstollwurm_potion_effect.nut
    // context: crstollwurm_potion_effect.create.m.Name
    {
        en = "Thorny Dragonhide"
        es = "Piel de dragón espinosa"
    }
    // en = "This character's blood is highly pressurized and burns upon prolonged exposure to air. Attackers who break skin will find themselves unpleasantly surprised by the resultant spray."
    // en base_es
    // context: crstollwurm_potion_effect.getTooltip.ret.text
    {
        en = "Is immune to Stun"
        es = ""
    }
    // FILE: scripts\skills\effects\crwhipped_effect.nut
    // context: crwhipped_effect.create.m.Name
    {
        en = "Motivated!!!"
        es = "¡¡¡Motivado!!!"
    }
    // en = "This character just received a hurtful reminder of what they need to do for their masters. It will last for another <turnsleft:int> round(s)."
    // en base_es
    // context: crwhipped_effect.getTooltip.text
    {
        en = "[color=%positive%]+5[/color] Melee Skill"
        es = "[color=%positive%]+5[/color] de Habilidad cuerpo a cuerpo"
    }
    // context: crwhipped_effect.getTooltip.text
    {
        en = "[color=%positive%]+5[/color] Ranged Skill"
        es = "[color=%positive%]+5[/color] Habilidad a distancia"
    }
    // context: crwhipped_effect.getTooltip.text
    {
        en = "[color=%positive%]+15[/color] Resolve"
        es = "[color=%positive%]+15[/color] Resolución"
    }
    // context: crwhipped_effect.getTooltip.text
    {
        en = "[color=%positive%]+15[/color] Initiative"
        es = ""
    }
    // context: crwhipped_effect.getTooltip.text
    {
        en = "[color=%positive%]+5[/color] Melee Defense"
        es = ""
    }
    // context: crwhipped_effect.getTooltip.text
    {
        en = "[color=%positive%]+5[/color] Ranged Defense"
        es = "[color=%positive%]+5[/color] de Defensa a distancia"
    }
    // FILE: scripts\skills\effects\crwhitedirewolf_potion_effect.nut
    // context: crwhitedirewolf_potion_effect.create.m.Name
    {
        en = "Unflagging Energy"
        es = "Energía infatigable"
    }
    // en = "This character's muscles have mutated and respond differently to movement impulses. It is much less fatiguing to interrupt or stop mid-motion as a consequence, making it much easier to recover from errant or blocked attacks."
    // en base_es
    // context: crwhitedirewolf_potion_effect.getTooltip.ret.text
    {
        en = "Is immune to Overwhelmed"
        es = ""
    }
    // FILE: scripts\skills\effects\crzombieswordmaster_potion_effect.nut
    // context: crzombieswordmaster_potion_effect.create.m.Name
    {
        en = "Unabated Beat"
        es = "Latido implacable"
    }
    // context: crzombieswordmaster_potion_effect.getTooltip.ret.text
    {
        en = "Initiative is no longer reduced by accumulated Fatigue"
        es = ""
    }
    // FILE: scripts\skills\effects\fake_bleeding_effect.nut
    // en = "Bleeding"
    // en base_es
    // en = "Bled to death"
    // en base_es
    // FILE: scripts\skills\effects\fangxuezhe_effect.nut
    // context: fangxuezhe_effect.create.m.Name
    {
        en = "Hemorrhoea"
        es = "Hemorragia"
    }
    // FILE: scripts\skills\effects\flaming_arrows_effect.nut
    // context: flaming_arrows_effect.getTooltip.ret.extend().text
    {
        en = "Inflicts additional fire damage based on 50% weapon damage, ignites ground beneath the target"
        es = ""
    }
    // en = "fire"
    // en = "Fire rages here, melting armor and flesh alike"
    // en base_es
    // FILE: scripts\skills\effects\forest_blessing_effect.nut
    // context: forest_blessing_effect.create.m.Name
    {
        en = "Blessed"
        es = "Bendecido"
    }
    // context: forest_blessing_effect.getDescription
    {
        // return "You have been blessed with power for [color=%positive%]" + this.m.TurnsLeft + "[/color] more turn(s).";
        mode = "pattern"
        en = "You have been blessed with power for [color=%positive%]<this.m.TurnsLeft>[/color] more turn(s)."
        es = ""
    }
    // FILE: scripts\skills\effects\freezing_arrows_effect.nut
    // context: freezing_arrows_effect.getTooltip.ret.extend().text
    {
        en = "Inflicts chill on targets for up to 2 turns, reducing their action points by 3 and initiative by 30."
        es = ""
    }
    // context: freezing_arrows_effect.onTargetHit.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(_targetEntity) + " is chilled");
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(_targetEntity)> is chilled"
        es = ""
    }
    // FILE: scripts\skills\effects\hook_prepared_effect.nut
    // context: hook_prepared_effect.create.m.Name
    {
        en = "Prepared to inflict a knockback"
        es = ""
    }
    // context: hook_prepared_effect.getDescription
    {
        en = "This character is preparing an attack to inflict strong blow that pushes the target back and baffles them if it connects."
        es = ""
    }
    // FILE: scripts\skills\effects\legend_heartwood_sap_effect.nut
    // context: legend_heartwood_sap_effect.create.m.Name
    {
        en = "Heartwood Shielded"
        es = "Protegido por el duramen"
    }
    // context: legend_heartwood_sap_effect.getDescription
    {
        en = "This character has gathered all their physical strength and willpower to become indomitable"
        es = ""
    }
    // context: legend_heartwood_sap_effect.getTooltip.text
    {
        en = "Only receive [color=%positive%]50%[/color] of any damage"
        es = "Solo recibe el [color=%positive%]50%[/color] de cualquier daño"
    }
    // en = "Immune to being stunned"
    // en base_es
    // en = "Immune to being knocked back or grabbed"
    // en base_es
    // context: legend_heartwood_sap_effect.getTooltip.text
    {
        // text = "Skills build [color=%negative%]+" + 100 + "%[/color] Fatigue"
        mode = "pattern"
        en = "Skills build [color=%negative%]+<100>%[/color] Fatigue"
        es = ""
    }
    // FILE: scripts\skills\effects\legend_holding_the_line.nut
    // context: legend_holding_the_line.create.m.Name
    {
        en = "Holding the line"
        es = "Manteniendo la línea"
    }
    // context: legend_holding_the_line.create.m.Description
    {
        en = "You can hold! An inspirational leader has encouraged this character to defend."
        es = ""
    }
    // context: legend_holding_the_line.getTooltip.ret.text
    {
        // text = "[color=%positive%]+" + 10 + "[/color] Melee Defense"
        mode = "pattern"
        en = "[color=%positive%]+<10>[/color] Melee Defense"
        es = ""
    }
    // context: legend_holding_the_line.getTooltip.ret.text
    {
        // text = "[color=%positive%]+" + 10 + "[/color] Ranged Defense"
        mode = "pattern"
        en = "[color=%positive%]+<10>[/color] Ranged Defense"
        es = ""
    }
    // context: legend_holding_the_line.getTooltip.ret.text
    {
        // text = "[color=%positive%]+" + 10 + "[/color] Resolve"
        mode = "pattern"
        en = "[color=%positive%]+<10>[/color] Resolve"
        es = ""
    }
    // FILE: scripts\skills\effects\legend_steps_guided_temp.nut
    // context: legend_steps_guided_temp.create.m.Name
    {
        en = "Steps guided"
        es = "Pasos guiados"
    }
    // context: legend_steps_guided_temp.create.m.Description
    {
        en = "This character has been granted pathfinder by a talented ranger"
        es = ""
    }
    // FILE: scripts\skills\effects\lorekeeper_skull_spawn_effect.nut
    // en = "Screaming Skulls"
    // en base_es
    // context: lorekeeper_skull_spawn_effect.create.m.Description
    {
        en = "Using the power of the Black Book, at the start of each turn, the user summons Screaming Skulls equal to a third of the %their% level up to a maximum of 4 skulls."
        es = ""
    }
    // context: lorekeeper_skull_spawn_effect.onTurnStart.::Tactical.EventLog.log()
    {
        // ::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(actor) + " has summoned Screaming Skulls!");
        mode = "pattern"
        en = "<::Const.UI.getColorizedEntityName(actor)> has summoned Screaming Skulls!"
        es = ""
    }
    // FILE: scripts\skills\effects\mod_ghost_possessed_effect.nut
    // context: mod_ghost_possessed_effect.getName
    {
        // return this.m.Name + " by " + this.Const.UI.getColorizedEntityName(this.m.Possessor);
        mode = "pattern"
        en = "<this.m.Name> by <this.Const.UI.getColorizedEntityName(this.m.Possessor)>"
        es = ""
    }
    // en = "Possessed"
    // en base_es
    // context: mod_ghost_possessed_effect.getDescription
    {
        // return "This character has been possessed, and no longer has any control over their actions and is a puppet that has no choice but to obey a master. Wears off in [color=%negative%]" + this.m.TurnsLeft + "[/color] turn(s).";
        mode = "pattern"
        en = "This character has been possessed, and no longer has any control over their actions and is a puppet that has no choice but to obey a master. Wears off in [color=%negative%]<this.m.TurnsLeft>[/color] turn(s)."
        es = ""
    }
    // context: mod_ghost_possessed_effect.onTurnStart.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(this.m.Possessor) + " has been banished out of " + this.Const.UI.getColorizedEntityName(actor) + "\'s body");
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(this.m.Possessor)> has been banished out of <this.Const.UI.getColorizedEntityName(actor)>'s body"
        es = ""
    }
    // context: mod_ghost_possessed_effect.onDamageReceived.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(this.m.Possessor) + " has been banished out of " + this.Const.UI.getColorizedEntityName(this.getContainer().getActor()) + "\'s body");
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(this.m.Possessor)> has been banished out of <this.Const.UI.getColorizedEntityName(this.getContainer().getActor())>'s body"
        es = ""
    }
    // FILE: scripts\skills\effects\mod_ghost_possessed_player_effect.nut
    // context: mod_ghost_possessed_player_effect.getDescription
    {
        en = "This character has been possessed, and no longer has any control over their actions and is a puppet that has no choice but to follow your will."
        es = ""
    }
    // context: mod_ghost_possessed_player_effect.onTurnStart.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(this.m.Possessor) + " has been expelled out of " + this.Const.UI.getColorizedEntityName(actor) + "\'s body");
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(this.m.Possessor)> has been expelled out of <this.Const.UI.getColorizedEntityName(actor)>'s body"
        es = ""
    }
    // context: mod_ghost_possessed_player_effect.onDamageReceived.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(this.m.Possessor) + " has been expelled out of " + this.Const.UI.getColorizedEntityName(this.getContainer().getActor()) + "\'s body");
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(this.m.Possessor)> has been expelled out of <this.Const.UI.getColorizedEntityName(this.getContainer().getActor())>'s body"
        es = ""
    }
    // FILE: scripts\skills\effects\phantom_strike_effect.nut
    // context: phantom_strike_effect.getDescription
    {
        // return "This charater has accumulated [color=%positive%]" + this.m.PhantomStacks + "[/color] charges for Phantom Strike";
        mode = "pattern"
        en = "This charater has accumulated [color=%positive%]<this.m.PhantomStacks>[/color] charges for Phantom Strike"
        es = ""
    }
    // context: phantom_strike_effect.onTargetHit.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(this.getContainer().getActor()) + " has connected with a phantom strike!");
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(this.getContainer().getActor())> has connected with a phantom strike!"
        es = ""
    }
    // FILE: scripts\skills\effects\player_levitate.nut
    // context: player_levitate.create.m.Name
    {
        en = "Levitating"
        es = "Levitando"
    }
    // context: player_levitate.create.m.Description
    {
        en = "This character is hovering just above the ground, able to move freely across all terrain"
        es = ""
    }
    // FILE: scripts\skills\effects\ptr_armor_fatigue_recovery_effect.nut
    // context: ptr_armor_fatigue_recovery_effect.create.m.Name
    {
        en = "Encumbrance"
        es = "Sobrecarga"
    }
    // context: ptr_armor_fatigue_recovery_effect.create.m.Description
    {
        en = "This character's armor's weight is reducing %their% Fatigue Recovery and Flexibility, in exchange for better protection"
        es = ""
    }
    // context: ptr_armor_fatigue_recovery_effect.getTooltip.ret.text
    {
        // text = "Reduces all damage that ignores armor by [color=%positive%]" + dr + "%[/color]."
        mode = "pattern"
        en = "Reduces all damage that ignores armor by [color=%positive%]<dr>%[/color]."
        es = ""
    }
    // context: ptr_armor_fatigue_recovery_effect.getTooltip.ret.push().text
    {
        // text = "[color=%negative%]-" + fc + "[/color] Fatigue Recovery per turn."
        mode = "pattern"
        en = "[color=%negative%]-<fc>[/color] Fatigue Recovery per turn."
        es = ""
    }
    // context: ptr_armor_fatigue_recovery_effect.getTooltip.ret.push().text
    {
        // text = "[color=%negative%]-" +  fc + "[/color] Melee Skill."
        mode = "pattern"
        en = "[color=%negative%]-<fc>[/color] Melee Skill."
        es = ""
    }
    // context: ptr_armor_fatigue_recovery_effect.getTooltip.ret.push().text
    {
        // text = "[color=%negative%]-" +  (3 * fc) + "[/color] Ranged Skill."
        mode = "pattern"
        en = "[color=%negative%]-<3*fc>[/color] Ranged Skill."
        es = ""
    }
    // context: ptr_armor_fatigue_recovery_effect.getTooltip.ret.push().text
    {
        // text = "[color=%negative%]-" + fc + "[/color] Melee Defense."
        mode = "pattern"
        en = "[color=%negative%]-<fc>[/color] Melee Defense."
        es = ""
    }
    // context: ptr_armor_fatigue_recovery_effect.getTooltip.ret.push().text
    {
        // text = "[color=%negative%]-" + (3 * fc) + "[/color] Ranged Defense."
        mode = "pattern"
        en = "[color=%negative%]-<3*fc>[/color] Ranged Defense."
        es = ""
    }
    // FILE: scripts\skills\effects\ptr_exhausted_effect_severe.nut
    // en = "Exhausted"
    // en base_es
    // context: ptr_exhausted_effect_severe.create.m.Description
    {
        en = "This character is exhasuted after a particularly intense turn. This effect will expire at three turns."
        es = ""
    }
    // context: ptr_exhausted_effect_severe.getTooltip.tooltip.extend().text
    {
        // text = "[color=%negative%]-" + this.m.DamageReductionPercentage * var + "%[/color] Damage inflicted"
        mode = "pattern"
        en = "[color=%negative%]-<this.m.DamageReductionPercentage*var>%[/color] Damage inflicted"
        es = ""
    }
    // context: ptr_exhausted_effect_severe.getTooltip.tooltip.extend().text
    {
        // text = "Skills build [color=%negative%]+" + this.m.FatigueBuiltIncrease * var + "%[/color] Fatigue"
        mode = "pattern"
        en = "Skills build [color=%negative%]+<this.m.FatigueBuiltIncrease*var>%[/color] Fatigue"
        es = ""
    }
    // context: ptr_exhausted_effect_severe.getTooltip.tooltip.extend().text
    {
        // text = "Will start the turn with [color=%negative%]-" + this.m.StartingAPMalus * var + "%[/color] Action Points"
        mode = "pattern"
        en = "Will start the turn with [color=%negative%]-<this.m.StartingAPMalus*var>%[/color] Action Points"
        es = ""
    }
    // FILE: scripts\skills\effects\ptr_fresh_and_furious_effect.nut
    // context: ptr_fresh_and_furious_effect.create.m.Name
    {
        en = "Fresh and Furious(old)"
        es = "Fresco y furioso (antiguo)"
    }
    // context: ptr_fresh_and_furious_effect.create.m.Description
    {
        en = "This character hits exceptionally hard when not fatigued."
        es = ""
    }
    // context: ptr_fresh_and_furious_effect.getTooltip.tooltip.push().text
    {
        // text = "[color=%positive%]+" + this.getBonus() + "%[/color] Damage Dealt"
        mode = "pattern"
        en = "[color=%positive%]+<this.getBonus()>%[/color] Damage Dealt"
        es = ""
    }
    // FILE: scripts\skills\effects\ssu_bone_cleaver_effect.nut
    // en = "<actor:str_tag> heals for <hp:int> points"
    // en base_es
    // FILE: scripts\skills\effects\ssu_earth_hammer_effect.nut
    // context: ssu_earth_hammer_effect.onTargetHit.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(_targetEntity) + " is rooted");
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(_targetEntity)> is rooted"
        es = ""
    }
    // FILE: scripts\skills\effects\ssu_obsidian_dagger_effect.nut
    // context: ssu_obsidian_dagger_effect.onTargetHit.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(_targetEntity) + " is withered");
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(_targetEntity)> is withered"
        es = ""
    }
    // FILE: scripts\skills\effects\true_possessed_undead_effect.nut
    // context: true_possessed_undead_effect.create.m.Name
    {
        en = "Masterfully Possessed"
        es = "Poseído magistralmente"
    }
    // FILE: scripts\skills\effects\true_possessing_undead_effect.nut
    // en = "Possessing Undead"
    // en base_es
    // en = "<actor:str_tag> lost concentration"
    // en base_es
    // FILE: scripts\skills\effects\valor_effect.nut
    // context: valor_effect.create.m.Name
    {
        en = "Inspired"
        es = "Inspirado"
    }
    // context: valor_effect.create.m.Description
    {
        en = "I can do this for the company! This character has been inspired by just the right words, and is ready to go to his limits and beyond."
        es = ""
    }
    // FILE: scripts\skills\effects_world\croath_effect.nut
    // en = "Determined"
    // en base_es
    // context: croath_effect.create.m.Description
    {
        en = "You're now filled with DETERMINATION!"
        es = ""
    }
    // context: croath_effect.getTooltip.ret.text
    {
        en = "[color=%positive%]+15%[/color] Initiative"
        es = ""
    }
    // context: croath_effect.getTooltip.ret.text
    {
        en = "[color=%positive%]+15%[/color] Resolve"
        es = "[color=%positive%]+15%[/color] Resolución"
    }
    // context: croath_effect.getTooltip.ret.text
    {
        en = "[color=%positive%]+5%[/color] damage"
        es = ""
    }
    // FILE: scripts\skills\injury_permanent\missing_head_injury.nut
    // context: missing_head_injury.create.m.Name
    {
        en = "Missing Head"
        es = "Cabeza faltante"
    }
    // context: missing_head_injury.create.m.Description
    {
        en = "Uh-oh! Looks like someone wasn't listening when we told the men of the company to 'keep their heads'. Missing a head will prevent this character from wearing helmets, biting... or speaking."
        es = ""
    }
    // FILE: scripts\skills\injury_permanent\weakened_post_resurrected.nut
    // context: weakened_post_resurrected.create.m.Name
    {
        en = "Resurrected"
        es = "Resucitado"
    }
    // context: weakened_post_resurrected.create.m.Description
    {
        en = "Resurrection has weaken this character. The more this character is brought back to life the worsen the effect."
        es = ""
    }
    // context: weakened_post_resurrected.getDescription
    {
        // return this.m.Description + ". Have been resurrected [color=%negative%]" + this.m.ResurrectedTimes + "[/color] time" + (this.m.ResurrectedTimes > 1 ? "s." : ".");
        mode = "pattern"
        en = "<this.m.Description>. Have been resurrected [color=%negative%]<this.m.ResurrectedTimes>[/color] times."
        es = ""
    }
    // context: weakened_post_resurrected.getDescription
    {
        // return this.m.Description + ". Have been resurrected [color=%negative%]" + this.m.ResurrectedTimes + "[/color] time" + (this.m.ResurrectedTimes > 1 ? "s." : ".");
        mode = "pattern"
        en = "<this.m.Description>. Have been resurrected [color=%negative%]<this.m.ResurrectedTimes>[/color] time."
        es = ""
    }
    // en = "Hitpoints"
    // en base_es
    // en = "Resolve"
    // en base_es
    // en = "Fatigue"
    // en base_es
    // en = "Initiative"
    // en base_es
    // en = "Melee Skill"
    // en base_es
    // en = "Melee Defense"
    // en base_es
    // en = "Ranged Skill"
    // en base_es
    // en = "Ranged Defense"
    // en base_es
    // context: weakened_post_resurrected.getStackTooltipInfo.icons
    {
        en = "health"
        es = ""
    }
    // context: weakened_post_resurrected.getStackTooltipInfo.icons
    {
        en = "bravery"
        es = ""
    }
    // context: weakened_post_resurrected.getStackTooltipInfo.icons
    {
        en = "fatigue"
        es = ""
    }
    // context: weakened_post_resurrected.getStackTooltipInfo.icons
    {
        en = "initiative"
        es = ""
    }
    // FILE: scripts\skills\perks\perk_armor_mastery_cloth.nut
    // context: perk_armor_mastery_cloth.onTeleportDone.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(_entity) + " sprints and is repelled");
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(_entity)> sprints and is repelled"
        es = ""
    }
    // context: perk_armor_mastery_cloth.onTeleportDone.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(_entity) + " sprints");
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(_entity)> sprints"
        es = ""
    }
    // FILE: scripts\skills\perks\perk_armor_mastery_light.nut
    // context: perk_armor_mastery_light.getTooltip.tooltip.push().text
    {
        // text = "Builds up only [color=%positive%]" + fm + "%[/color] fatigue"
        mode = "pattern"
        en = "Builds up only [color=%positive%]<fm>%[/color] fatigue"
        es = ""
    }
    // context: perk_armor_mastery_light.getTooltip.tooltip.push().text
    {
        en = "[color=%negative%]This character's body and head armor are too heavy[/color]"
        es = ""
    }
    // FILE: scripts\skills\perks\perk_armor_mastery_medium.nut
    // context: perk_armor_mastery_medium.getTooltip.tooltip.push().text
    {
        // text = "additional [color=%positive%]+" + bonus + "[/color] Fatigue Recovery"
        mode = "pattern"
        en = "additional [color=%positive%]+<bonus>[/color] Fatigue Recovery"
        es = ""
    }
    // context: perk_armor_mastery_medium.getTooltip.tooltip.push().text
    {
        // text = "[color=%positive%]+" + bonus + "[/color] Ranged Defense"
        mode = "pattern"
        en = "[color=%positive%]+<bonus>[/color] Ranged Defense"
        es = ""
    }
    // context: perk_armor_mastery_medium.getTooltip.tooltip.push().text
    {
        en = "This character's armor is too light or too heavy or their Initiative is too low to receive any bonus from this perk"
        es = ""
    }
    // FILE: scripts\skills\perks\perk_crAnchor.nut
    // context: perk_crAnchor.create.m.Description
    {
        en = "This character has not moved yet and can take %their% time to get a better aim for ranged attacks."
        es = ""
    }
    // context: perk_crAnchor.getTooltip.tooltip.push().text
    {
        // text = "[color=%positive%]+" + this.getBonus() + "[/color] Melee Skill and Melee Defense"
        mode = "pattern"
        en = "[color=%positive%]+<this.getBonus()>[/color] Melee Skill and Melee Defense"
        es = ""
    }
    // FILE: scripts\skills\perks\perk_crBattlerhaposdy.nut
    // en = "<name:str> (x<n:int>)"
    // en base_es
    // context: perk_crBattlerhaposdy.getTooltip.tooltip.push().text
    {
        // text = "[color=%positive%]+" + this.getSkillBonus() + "[/color] Melee Skill and Ranged Skill"
        mode = "pattern"
        en = "[color=%positive%]+<this.getSkillBonus()>[/color] Melee Skill and Ranged Skill"
        es = ""
    }
    // context: perk_crBattlerhaposdy.getTooltip.tooltip.push().text
    {
        // text = "[color=%positive%]+" + this.getSkillBonus() + "[/color] Initiative"
        mode = "pattern"
        en = "[color=%positive%]+<this.getSkillBonus()>[/color] Initiative"
        es = ""
    }
    // context: perk_crBattlerhaposdy.getTooltip.tooltip.push().text
    {
        // text = "[color=%positive%]+" + APBonus + "[/color] Action Point(s)"
        mode = "pattern"
        en = "[color=%positive%]+<APBonus>[/color] Action Point(s)"
        es = ""
    }
    // FILE: scripts\skills\perks\perk_crBlockmaster.nut
    // context: perk_crBlockmaster.create.m.Description
    {
        en = "You are poised to block enemies' melee attack"
        es = ""
    }
    // context: perk_crBlockmaster.onBeforeDamageReceived.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(this.getContainer().getActor()) + " blocks the attack reducing [color=%negative%]" + bonus + "%[/color] damage!");
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(this.getContainer().getActor())> blocks the attack reducing [color=%negative%]<bonus>%[/color] damage!"
        es = ""
    }
    // FILE: scripts\skills\perks\perk_crhitpoints.nut
    // context: perk_crhitpoints.getTooltip.tooltip.push().text
    {
        // text = "Receives only [color=%positive%]" + currentPercent + "%[/color] of any damage"
        mode = "pattern"
        en = "Receives only [color=%positive%]<currentPercent>%[/color] of any damage"
        es = ""
    }
    // FILE: scripts\skills\perks\perk_crHonorheritage.nut
    // context: perk_crHonorheritage.onTurnEnd.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(getContainer().getActor()) + "\'s increases morale due to Honor Heritage");
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(getContainer().getActor())>'s increases morale due to Honor Heritage"
        es = ""
    }
    // FILE: scripts\skills\perks\perk_crinitiative.nut
    // context: perk_crinitiative.getTooltip.tooltip.push().text
    {
        // text = "Use [color=%positive%]" + ini + "[/color] Initiative for determining turn order"
        mode = "pattern"
        en = "Use [color=%positive%]<ini>[/color] Initiative for determining turn order"
        es = ""
    }
    // FILE: scripts\skills\perks\perk_crIronsideweak.nut
    // context: perk_crIronsideweak.getDescription
    {
        // return "This character gains [color=%positive%]" + bonus + "%[/color] damage reduction because of adjacent opponents.";
        mode = "pattern"
        en = "This character gains [color=%positive%]<bonus>%[/color] damage reduction because of adjacent opponents."
        es = ""
    }
    // FILE: scripts\skills\perks\perk_crReachadvantage.nut
    // context: perk_crReachadvantage.create.m.Description
    {
        en = "This character is using the superior reach of their melee weapon to keep opponents at bay."
        es = ""
    }
    // context: perk_crReachadvantage.getTooltip.tooltip.push().text
    {
        en = "Has a reach advantage"
        es = ""
    }
    // context: perk_crReachadvantage.getTooltip.tooltip.push().text
    {
        // text = "Gains [color=%positive%]+" + mk + "[/color] melee defense against " + opponent.getName()
        mode = "pattern"
        en = "Gains [color=%positive%]+<mk>[/color] melee defense against <opponent.getName()>"
        es = ""
    }
    // FILE: scripts\skills\perks\perk_crSignaturemove.nut
    // context: perk_crSignaturemove.getTooltip.tooltip.push().text
    {
        en = "Your next attack will build up less fatigue"
        es = ""
    }
    // context: perk_crSignaturemove.getTooltip.tooltip.push().text
    {
        en = "Your next attack will deal more Melee Damage"
        es = ""
    }
    // context: perk_crSignaturemove.getTooltip.tooltip.push().text
    {
        en = "Your next attack will deal more Melee Damage and has a higher hitchance"
        es = ""
    }
    // FILE: scripts\skills\perks\perk_crTiC.nut
    // context: perk_crTiC.getTooltip.tooltip.push().text
    {
        // text = "[color=%positive%]+" + 5 * count + "[/color] Melee Skill"
        mode = "pattern"
        en = "[color=%positive%]+<5*count>[/color] Melee Skill"
        es = ""
    }
    // context: perk_crTiC.getTooltip.tooltip.push().text
    {
        // text = "[color=%positive%]+" + 5 * InjuriesNum + "[/color] Melee Defense"
        mode = "pattern"
        en = "[color=%positive%]+<5*InjuriesNum>[/color] Melee Defense"
        es = ""
    }
    // context: perk_crTiC.getTooltip.tooltip.push().text
    {
        // text = "[color=%positive%]+" + 5 * InjuriesNum + "[/color] Ranged Defense"
        mode = "pattern"
        en = "[color=%positive%]+<5*InjuriesNum>[/color] Ranged Defense"
        es = ""
    }
    // context: perk_crTiC.getTooltip.tooltip.push().text
    {
        // text = "[color=%positive%]+" + 5 * currentHPPercent + "[/color] Resolve"
        mode = "pattern"
        en = "[color=%positive%]+<5*currentHPPercent>[/color] Resolve"
        es = ""
    }
    // context: perk_crTiC.getTooltip.tooltip.push().text
    {
        // text = "[color=%positive%]+" + 5 * currentFATPercent + "[/color] Initiative"
        mode = "pattern"
        en = "[color=%positive%]+<5*currentFATPercent>[/color] Initiative"
        es = ""
    }
    // context: perk_crTiC.getTooltip.tooltip.push().text
    {
        // text = "[color=%positive%]+" + 15 + "%[/color] Damage"
        mode = "pattern"
        en = "[color=%positive%]+<15>%[/color] Damage"
        es = ""
    }
    // context: perk_crTiC.getTooltip.tooltip.push().text
    {
        // text = "[color=%positive%]+" + 15 + "%[/color] Damage reduction"
        mode = "pattern"
        en = "[color=%positive%]+<15>%[/color] Damage reduction"
        es = ""
    }
    // FILE: scripts\skills\perks\perk_crTrumpcard.nut
    // context: perk_crTrumpcard.getTooltip.tooltip.push().text
    {
        en = "Distract them"
        es = ""
    }
    // context: perk_crTrumpcard.getTooltip.tooltip.push().text
    {
        // text = "Have already distracted " + opponent.getName()
        mode = "pattern"
        en = "Have already distracted <opponent.getName()>"
        es = ""
    }
    // FILE: scripts\skills\perks\perk_ghost_soul_eater.nut
    // context: perk_ghost_soul_eater.onTargetKilled.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(actor) + " feasts on the soul of " + this.Const.UI.getColorizedEntityName(_targetEntity));
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(actor)> feasts on the soul of <this.Const.UI.getColorizedEntityName(_targetEntity)>"
        es = ""
    }
    // FILE: scripts\skills\perks\perk_zombie_feasting_bite.nut
    // en = "<actor:str_tag> heals for <hp:int> points"
    // en base_es
    // FILE: scripts\skills\racial\direwolf_player_racial.nut
    // en = "Direwolf"
    // en base_es
    // context: direwolf_player_racial.create.m.Description
    {
        en = "This character counts as a Direwolf in skill checks, and gains the Direwolf racial trait which is increasing damage in proportion to missing health."
        es = ""
    }
    // context: direwolf_player_racial.getTooltip.ret.text
    {
        // text = "Attacks do [color=%negative%]" + additionalDamage + "[/color] more damage"
        mode = "pattern"
        en = "Attacks do [color=%negative%]<additionalDamage>[/color] more damage"
        es = ""
    }
    // context: direwolf_player_racial.getTooltip.ret.push().text
    {
        // text = "+[color=%positive%]" + 10 + "[/color] Hitpoints"
        mode = "pattern"
        en = "+[color=%positive%]<10>[/color] Hitpoints"
        es = ""
    }
    // context: direwolf_player_racial.getTooltip.ret.push().text
    {
        // text = "+[color=%positive%]" + 10 + "[/color] Fatigue"
        mode = "pattern"
        en = "+[color=%positive%]<10>[/color] Fatigue"
        es = ""
    }
    // context: direwolf_player_racial.getTooltip.ret.push().text
    {
        // text = "+[color=%positive%]" + 10 + "[/color] Initiative"
        mode = "pattern"
        en = "+[color=%positive%]<10>[/color] Initiative"
        es = ""
    }
    // context: direwolf_player_racial.getTooltip.ret.push().text
    {
        // text = "+[color=%positive%]" + 5 + "[/color] Melee Skill"
        mode = "pattern"
        en = "+[color=%positive%]<5>[/color] Melee Skill"
        es = ""
    }
    // context: direwolf_player_racial.getTooltip.ret.push().text
    {
        // text = "+[color=%positive%]" + 5 + "[/color] Melee Defense"
        mode = "pattern"
        en = "+[color=%positive%]<5>[/color] Melee Defense"
        es = ""
    }
    // FILE: scripts\skills\racial\fallen_hero_racial.nut
    // en = "Champion"
    // en base_es
    // FILE: scripts\skills\racial\ghastly_touch_racial.nut
    // en = "<actor:str_tag> withers"
    // en base_es
    // FILE: scripts\skills\traits\dryad_thorns_trait.nut
    // en = "Thorns"
    // en base_es
    // context: dryad_thorns_trait.onDamageReceived.Tactical.EventLog.log()
    {
        // this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(this.getContainer().getActor()) + " reflected " + reflectedDamage + " damage back to " + this.Const.UI.getColorizedEntityName(_attacker) + " due to their thorns");
        mode = "pattern"
        en = "<this.Const.UI.getColorizedEntityName(this.getContainer().getActor())> reflected <reflectedDamage> damage back to <this.Const.UI.getColorizedEntityName(_attacker)> due to their thorns"
        es = ""
    }
    // Textos que SSU compone a trozos con += y que el extractor solo ve por
    // piezas. Los añade el pack, con la frase entera tal como sale en partida.
    // FILE: mod_sellswords\hooks\ui\screens\tooltip\tooltip_events.nut
    // context: el temporizador de la arena (tooltip del edificio)
    {
        mode = "pattern"
        en = "New fight in <d:int> day and <h:int> hours"
        es = "Nuevo combate en <d> día y <h> horas"
    }
    {
        mode = "pattern"
        en = "New fight in <d:int> days and <h:int> hours"
        es = "Nuevo combate en <d> días y <h> horas"
    }
    {
        mode = "pattern"
        en = "New fight in <h:int> hours"
        es = "Nuevo combate en <h> horas"
    }
    // FILE: mod_sellswords\hooks\skills\perks\perk_legend_muscularity.nut
    // context: getUnactivatedPerkTooltipHints, con daga (una línea) y con el resto de armas (dos)
    {
        mode = "pattern"
        en = "Bonus damage based on current Hitpoints and equipped Weapon:\n• At most [color=%positive%]<a:int>[/color] (<ap:int> AP or less)"
        es = "Daño adicional según los Puntos de vida actuales y el arma equipada:\n• Como máximo [color=%positive%]<a>[/color] (<ap> PA o menos)"
    }
    {
        mode = "pattern"
        en = "Bonus damage based on current Hitpoints and equipped Weapon:\n• At most [color=%positive%]<a:int>[/color] (5 AP or less)\n• At least [color=%positive%]<b:int>[/color] (6 AP or more)"
        es = "Daño adicional según los Puntos de vida actuales y el arma equipada:\n• Como máximo [color=%positive%]<a>[/color] (5 PA o menos)\n• Como mínimo [color=%positive%]<b>[/color] (6 PA o más)"
    }
    // FILE: scripts\skills\effects\ptr_armor_fatigue_recovery_effect.nut
    // context: getName, con el peso y la espera
    {
        mode = "pattern"
        en = "Encumbrance[color=%negative%] (<w:val>[/color]  [color=%positive%]<t:int>[/color][color=%negative%])[/color]"
        es = "Sobrecarga[color=%negative%] (<w>[/color]  [color=%positive%]<t>[/color][color=%negative%])[/color]"
    }
]
::Rosetta.add(rosetta, pairs);
