local addonName, ns = ...

-- Icon path shared by the AddOn menu and Map Pins
ns.ICON_PATH = "Interface\\AddOns\\" .. addonName .. "\\DecorIcon.png"

--[[
    Supported Entry Fields:
    - x, y     : Normalized map coordinates (0 - 100)
    - name     : Vendor NPC Name
    - note     : Subzone or specific shop description
    - currency : Currency required (displayed in tooltip)
    - faction  : "Alliance" or "Horde" (only displays on matching faction characters)
    - class    : "MAGE", "HUNTER", "PALADIN", etc. (only displays on matching class characters)
    - race     : "NightElf", "DarkIronDwarf", etc. (optional note/filter)
    - covenant : "KYRIAN", "NECROLORD", "NIGHTFAE", "VENTHYR" (only shows if that is your active covenant)
    - timewalking : "CLASSIC","TBC","WOTLK","CATA","MOP","WOD","LEGION","BFA","SL","DF" (only shows during that Timewalking week) -- put these in ns.TimewalkingVendorData below
]]

ns.VendorData = {
    ---------------------------------------------------------------------------
    -- CLASSIC: EASTERN KINGDOMS & CAPITALS
    ---------------------------------------------------------------------------
    [84] = { -- Stormwind City
        { x = 48.6, y = 68.8, name = "Tuuran", note = "Trading Post Decor", currency = "Trader's Tender", faction = "Alliance" },
        { x = 77.8, y = 66.0, name = "Riica", note = "Old Town - PvP & BG Decor Specialist", currency = "Honor", faction = "Alliance" },
        { x = 67.6, y = 72.8, name = "Captain Lancy Revshon", note = "Trade District - Stormwind Quartermaster", currency = "Gold", faction = "Alliance" },
        { x = 52.4, y = 67.6, name = "Second Chair Pawdo", note = "Brawler's Guild Decor", currency = "Gold", faction = "Alliance" },
    },
    [87] = { -- Ironforge
        { x = 55.4, y = 47.8, name = "Captain Stonehelm", note = "The Great Forge - Ironforge Quartermaster", currency = "Gold", faction = "Alliance" },
        { x = 25.0, y = 42.0, name = "Dedric Sleetshaper", note = "The Commons - Dark Iron Dwarf Decor", currency = "Gold", faction = "Alliance" },
    },
    [90] = { -- Undercity
        { x = 63.6, y = 48.8, name = "Captain Donald Adams", note = "Trade Quarter (Next to Flight Master)", currency = "Gold", faction = "Horde" },
    },
    [19] = { -- Blasted Lands
        { x = 45.8, y = 88.6, name = "Maurice Essman", note = "Surwich", currency = "Gold", faction = "Alliance" },
    },
    [21] = { -- Silverpine Forest
        { x = 44.0, y = 39.8, name = "Edwin Harly", note = "The Sepulcher", currency = "Gold", faction = "Horde" },
    },
    [32] = { -- Searing Gorge
        { x = 38.6, y = 28.6, name = "Master Smith Burninate", note = "Thorium Point", currency = "Gold" },
    },
    [36] = { -- Burning Steppes
        { x = 46.8, y = 44.6, name = "Hoddruc Bladebender", note = "Chiselgrip", currency = "Gold" },
    },
    [47] = { -- Duskwood
        { x = 20.2, y = 58.2, name = "Wilkinson", note = "Raven Hill", currency = "Gold", faction = "Alliance" },
    },
    [48] = { -- Loch Modan
        { x = 35.6, y = 49.0, name = "Drac Roughcut", note = "Thelsamar Inn", currency = "Gold", faction = "Alliance" },
    },
    [50] = { -- Northern Stranglethorn
        { x = 43.6, y = 23.0, name = "Jaquilina Dramet", note = "Nesingwary's Expedition", currency = "Gold" },
    },
    [217] = { -- Ruins of Gilneas
        { x = 65.2, y = 47.2, name = "Samantha Buckley", note = "Gilneas City", currency = "Gold", faction = "Alliance" },
    },
    [241] = { -- Twilight Highlands
        { x = 49.6, y = 29.6, name = "Breana Bitterbrand", note = "Thundermar", currency = "Gold", faction = "Alliance" },
        { x = 79.2, y = 76.6, name = "Brundall Chiselgut", note = "Metal Trader", currency = "Gold" },
        { x = 77.3, y = 53.2, name = "Kuldar Steeltooth", note = "Metal Trader", currency = "Gold" },
    },

    ---------------------------------------------------------------------------
    -- CLASSIC: KALIMDOR & CAPITALS
    ---------------------------------------------------------------------------
    [85] = { -- Orgrimmar
        { x = 48.4, y = 81.0, name = "Gabbi", note = "Trading Post Decor", currency = "Trader's Tender", faction = "Horde" },
        { x = 38.8, y = 72.0, name = "Joruh", note = "Hall of Legends - PvP & BG Decor Specialist", currency = "Honor", faction = "Horde" },
        { x = 57.0, y = 53.6, name = "Second Chair Pawdo", note = "Brawler's Guild Decor", currency = "Gold", faction = "Horde" },
    },
    [88] = { -- Thunder Bluff
        { x = 46.6, y = 50.6, name = "Brave Tuho", note = "Thunder Bluff Quartermaster (at Flight Master)", currency = "Gold", faction = "Horde" },
    },
    [89] = { -- Darnassus
        { x = 37.0, y = 47.8, name = "Lord Candren", note = "Village Portal - Gilneas/Darnassus Decor", currency = "Gold", faction = "Alliance" },
    },
    [70] = { -- Dustwallow Marsh
        { x = 41.8, y = 74.0, name = "Axel", note = "Mudsprocket", currency = "Gold" },
    },
    [77] = { -- Felwood
        { x = 61.6, y = 25.8, name = "Willard Harrington", note = "Talonbranch Glade", currency = "Gold", faction = "Alliance" },
    },

    ---------------------------------------------------------------------------
    -- WRATH OF THE LICH KING
    ---------------------------------------------------------------------------
    [114] = { -- Borean Tundra
        { x = 43.0, y = 13.8, name = "Ahlurglgr", note = "Winterfin Retreat", currency = "Clams / Gold" },
    },
    [116] = { -- Grizzly Hills
        { x = 32.4, y = 60.0, name = "Woodsman Drake", note = "Amberpine Lodge", currency = "Gold", faction = "Alliance" },
    },
    [119] = { -- Sholazar Basin
        { x = 26.8, y = 59.2, name = "Purser Boulian", note = "Nesingwary Base Camp", currency = "Gold" },
    },

    ---------------------------------------------------------------------------
    -- MISTS OF PANDARIA
    ---------------------------------------------------------------------------
    [376] = { -- Valley of the Four Winds
        { x = 53.2, y = 51.6, name = "Gina Mudclaw", note = "Halfhill - Tillers Quartermaster", currency = "Gold" },
    },
    [379] = { -- Kun-Lai Summit
        { x = 57.2, y = 61.0, name = "Brother Furtrim", note = "One Keg", currency = "Gold" },
    },
    [390] = { -- Vale of Eternal Blossoms
        { x = 82.8, y = 30.4, name = "Lali the Assistant", note = "Mogu'shan Palace - Lorewalking Decor", currency = "Gold" },
        { x = 82.2, y = 29.4, name = "Tan Shin Tiao", note = "Mogu'shan Palace - Lorewalkers Quartermaster", currency = "Gold" },
        { x = 84.2, y = 62.8, name = "Jaluu the Generous", note = "Golden Lotus QM (Shrine of Seven Stars)", currency = "Gold", faction = "Alliance" },
        { x = 63.0, y = 22.0, name = "Jaluu the Generous", note = "Golden Lotus QM (Shrine of Two Moons)", currency = "Gold", faction = "Horde" },
    },

    ---------------------------------------------------------------------------
    -- WARLORDS OF DRAENOR
    ---------------------------------------------------------------------------
    [535] = { -- Talador
        { x = 70.4, y = 57.4, name = "Duskcaller Erthix", note = "Talador Decor Vendor", currency = "Apexis Crystals / Gold" },
    },
    [539] = { -- Shadowmoon Valley (Draenor)
        { x = 59.0, y = 26.4, name = "Draenei Furnishings Merchant", note = "Elodor", currency = "Garrison Resources / Gold", faction = "Alliance" },
        { x = 45.7, y = 26.5, name = "Mokarg", note = "Exile's Rise - Decor & Blacksmith Supplies", currency = "Garrison Resources" },
    },
    [542] = { -- Spires of Arak
        { x = 46.6, y = 45.0, name = "Ruuan the Seer", note = "Arakkoa Outcasts Quartermaster", currency = "Apexis Crystals / Gold" },
    },
    [582] = { -- Lunarfall (Alliance Garrison)
        { x = 38.2, y = 32.0, name = "Sergeant Crowler", note = "Garrison Quartermaster", currency = "Garrison Resources", faction = "Alliance" },
        { x = 51.2, y = 42.0, name = "Maybell Maclure-Stonefield", note = "Requires Level 1 Barn", currency = "Gold / Resources", faction = "Alliance" },
    },
    [590] = { -- Frostwall (Horde Garrison)
        { x = 45.0, y = 47.2, name = "Sergeant Grimjaw", note = "Garrison Quartermaster", currency = "Garrison Resources", faction = "Horde" },
    },
    [622] = { -- Stormshield (Ashran)
        { x = 46.4, y = 74.6, name = "Vindicator Nuurem", note = "Council of Exarchs Quartermaster", currency = "Gold / Apexis", faction = "Alliance" },
        { x = 41.6, y = 59.6, name = "Trader Caerel", note = "Stormshield Decor Trader", currency = "Gold", faction = "Alliance" },
    },

    ---------------------------------------------------------------------------
    -- LEGION (ZONES & DALARAN)
    ---------------------------------------------------------------------------
    [627] = { -- Dalaran (Broken Isles)
        { x = 43.6, y = 49.2, name = "Rasil Fireborne", note = "Dalaran Decor Vendor", currency = "Order Resources / Gold" },
        { x = 67.0, y = 33.0, name = "Halenthos Brightstride", note = "Horde Inn (Sunreaver's Sanctuary)", currency = "Gold", faction = "Horde" },
        { x = 43.9, y = 46.6, name = "Jepetto Joybuzz", note = "Toymaker", currency = "Order Resources" },
        { x = 38.1, y = 41.5, name = "Sellemental", note = "Postmaster's Office (entrance 33.2, 31.7; needs achievement)", currency = "Order Resources" },
    },
    [630] = { -- Azsuna
        { x = 47.8, y = 23.2, name = "Berazus", note = "Leyhollow", currency = "Order Resources / Gold" },
    },
    [641] = { -- Val'sharah
        { x = 54.2, y = 72.4, name = "Selfira Ambergrove", note = "Lorlathil - Dreamweavers Quartermaster", currency = "Order Resources / Gold" },
        { x = 42.0, y = 59.4, name = "Corbin Branbell", note = "Bradensbrook", currency = "Gold" },
        { x = 60.0, y = 84.8, name = "Myria Glenbrook", note = "Lightsong", currency = "Gold" },
    },
    [650] = { -- Highmountain
        { x = 41.6, y = 10.6, name = "Crafty Palu", note = "Shipwreck Cove", currency = "Gold" },
    },
    [652] = { -- Thunder Totem
        { x = 56.0, y = 78.0, name = "Torv Dubstomp", note = "Bottom Floor", currency = "Order Resources / Gold" },
    },
    [680] = { -- Suramar
        { x = 49.6, y = 62.8, name = "Jocenna", note = "Concourse of Destiny", currency = "Ancient Mana / Gold" },
        { x = 34.8, y = 48.1, name = "First Arcanist Thalyssra", note = "Shal'Aran - Nightfallen Quartermaster", currency = "Ancient Mana / Order Resources" },
        { x = 26.2, y = 32.2, name = "Sileas Duskvine", note = "Irongrove Retreat", currency = "Ancient Mana / Gold" },
        { x = 50.8, y = 77.8, name = "Sundries Merchant", note = "Suramar City - Ancient Mana Goods", currency = "Ancient Mana" },
        { x = 45.6, y = 69.2, name = "Mynde", note = "Suramar Stepping Stone (50) & Stepping Stone Set (125)", currency = "Ancient Mana" },
    },
    [940] = { -- The Vindicaar (Argus / Eredath)
        { x = 68.2, y = 56.9, name = "Toraan the Revered", note = "Argussian Reach Quartermaster (Vindicaar)", currency = "Veiled Argunite / Gold" },
    },

    ---------------------------------------------------------------------------
    -- LEGION CLASS ORDER HALLS (Strictly Filtered by Logged-in Character's Class!)
    ---------------------------------------------------------------------------
    [647] = { -- Acherus: The Ebon Hold (Death Knight)
        { x = 44.6, y = 39.6, name = "Quartermaster Ozorg", note = "Death Knight Order Hall", currency = "Order Resources", class = "DEATHKNIGHT" },
    },
    [720] = { -- The Fel Hammer / Mardum (Demon Hunter)
        { x = 58.8, y = 43.4, name = "Falara Nightsong", note = "Demon Hunter Order Hall", currency = "Order Resources", class = "DEMONHUNTER" },
    },
    [747] = { -- The Dreamgrove (Druid)
        { x = 40.4, y = 21.4, name = "Amurra Thistledew", note = "Druid Order Hall", currency = "Order Resources", class = "DRUID" },
        { x = 61.6, y = 35.6, name = "Skysea Wanderer", note = "Druid Order Hall - Decor Specialist", currency = "Order Resources", class = "DRUID" },
    },
    [739] = { -- Trueshot Lodge (Hunter)
        { x = 45.6, y = 48.0, name = "Outfitter Reynolds", note = "Hunter Order Hall", currency = "Order Resources", class = "HUNTER" },
    },
    [735] = { -- Hall of the Guardian (Mage)
        { x = 45.6, y = 56.4, name = "Jackson Watkins", note = "Mage Order Hall", currency = "Order Resources", class = "MAGE" },
    },
    [709] = { -- The Wandering Isle / Temple of Five Dawns (Monk)
        { x = 50.6, y = 59.0, name = "Caydori Brightstar", note = "Monk Order Hall", currency = "Order Resources", class = "MONK" },
    },
    [23] = { -- Sanctum of Light (Paladin)
        { x = 75.6, y = 49.1, name = "Eadric the Pure", note = "Paladin Order Hall (Sanctum of Light)", currency = "Order Resources", class = "PALADIN" },
    },
    [702] = { -- Netherlight Temple (Priest)
        { x = 40.2, y = 25.6, name = "Meridelle Lightspark", note = "Priest Order Hall", currency = "Order Resources", class = "PRIEST" },
    },
    [626] = { -- The Hall of Shadows (Rogue)
        { x = 27.6, y = 35.6, name = "Kelsey Steelspark", note = "Rogue Order Hall (Dalaran Underbelly)", currency = "Order Resources", class = "ROGUE" },
    },
    [726] = { -- The Maelstrom / Heart of Azeroth (Shaman)
        { x = 30.6, y = 60.6, name = "Flamesmith Lanying", note = "Shaman Order Hall", currency = "Order Resources", class = "SHAMAN" },
    },
    [717] = { -- Dreadscar Rift (Warlock)
        { x = 58.6, y = 33.6, name = "Gigi Gigavoid", note = "Warlock Order Hall", currency = "Order Resources", class = "WARLOCK" },
    },
    [695] = { -- Skyhold (Warrior)
        { x = 56.8, y = 25.4, name = "Quartermaster Durnolf", note = "Warrior Order Hall", currency = "Order Resources", class = "WARRIOR" },
    },

    ---------------------------------------------------------------------------
    -- BATTLE FOR AZEROTH
    ---------------------------------------------------------------------------
    [1161] = { -- Boralus
        { x = 70.8, y = 15.8, name = "Pearl Barlow", note = "Boralus Harbor", currency = "War Resources", faction = "Alliance" },
        { x = 67.6, y = 21.8, name = "Provisioner Fray", note = "Proudmoore Admiralty Emissary", currency = "War Resources", faction = "Alliance" },
    },
    [895] = { -- Tiragarde Sound
        { x = 53.4, y = 31.2, name = "Delphine", note = "Norwington Estate", currency = "War Resources / Gold", faction = "Alliance" },
    },
    [942] = { -- Stormsong Valley
        { x = 59.4, y = 69.6, name = "Caspian", note = "Brennadam", currency = "War Resources / Gold", faction = "Alliance" },
    },
    [1165] = { -- Dazar'alor
        { x = 36.0, y = 61.0, name = "T'lama", note = "The Great Seal", currency = "War Resources", faction = "Horde" },
        { x = 51.2, y = 95.2, name = "Provisioner Mukra", note = "Port of Zandalar", currency = "War Resources / Honorbound Service Medal", faction = "Horde" },
        { x = 42.1, y = 35.3, name = "Ayan'wu", note = "Terrace of Crafters - Botanist & Decor", currency = "War Resources", faction = "Horde" },
    },
    [862] = { -- Zuldazar
        { x = 58.0, y = 62.6, name = "Arcanist Peroleth", note = "Port of Zandalar", currency = "War Resources", faction = "Horde" },
    },
    [863] = { -- Nazmir
        { x = 39.0, y = 79.4, name = "Provisioner Lija", note = "Zul'jan Ruins - Talanji's Expedition", currency = "War Resources", faction = "Horde" },
    },
    [1462] = { -- Mechagon
        { x = 73.6, y = 36.6, name = "Stolen Royal Vendorbot", note = "Rustbolt", currency = "Spare Parts / Gold" },
    },

    ---------------------------------------------------------------------------
    -- SHADOWLANDS
    ---------------------------------------------------------------------------
    [1543] = { -- The Maw
        { x = 46.8, y = 41.6, name = "Ve'nari", note = "Ve'nari's Refuge", currency = "Stygia" },
    },
    [1670] = { -- Oribos
        { x = 61.7, y = 72.2, name = "Acquirer Ta'gosh", note = "Ring of Fates - Curiosity Vendor (Broker decor)", currency = "Reservoir Anima" },
    },

    -- Covenant sanctum vendors (Patch 12.1.5). Entries with `covenant` only
    -- show on characters whose active covenant matches.
    [1533] = { -- Bastion (Elysian Hold - Kyrian)
        { x = 52.2, y = 47.1, name = "Adjunct Nikos", note = "Elysian Hold - Ascended Quartermaster", currency = "Reservoir Anima", covenant = "KYRIAN" },
        { x = 52.4, y = 47.1, name = "Curator Ilaros", note = "Elysian Hold - Kyrian Decor Specialist", currency = "Reservoir Anima", covenant = "KYRIAN" },
    },
    [1536] = { -- Maldraxxus (Seat of the Primus - Necrolord)
        { x = 50.8, y = 53.4, name = "Nalcorn Talsen", note = "Seat of the Primus - Undying Army Quartermaster", currency = "Reservoir Anima", covenant = "NECROLORD" },
        { x = 50.8, y = 53.4, name = "Collector Xorik", note = "Seat of the Primus - Necrolord Decor Specialist", currency = "Reservoir Anima", covenant = "NECROLORD" },
    },
    [1565] = { -- Ardenweald (Heart of the Forest - Night Fae)
        { x = 48.5, y = 50.4, name = "Aithlyn", note = "Heart of the Forest - Wild Hunt Quartermaster", currency = "Reservoir Anima", covenant = "NIGHTFAE" },
        { x = 48.9, y = 53.1, name = "Lunelle", note = "Heart of the Forest - Night Fae Decor Specialist", currency = "Reservoir Anima", covenant = "NIGHTFAE" },
    },
    [1525] = { -- Revendreth (Darkhaven is a public hub, so no covenant filter)
        { x = 61.3, y = 63.8, name = "Mistress Mihaela", note = "Darkhaven - Court of Harvesters Quartermaster", currency = "Reservoir Anima" },
        { x = 61.9, y = 63.8, name = "Verayn", note = "Darkhaven (upstairs) - Venthyr Decor Specialist", currency = "Reservoir Anima" },
        { x = 73.1, y = 52.6, name = "Mumples", note = "Revendreth-themed plants, hedges & trees (19 decor)", currency = "Reservoir Anima" },
    },

    ---------------------------------------------------------------------------
    -- DRAGONFLIGHT
    ---------------------------------------------------------------------------
    [2112] = { -- Valdrakken
        { x = 58.6, y = 57.6, name = "Evantkis", note = "Valdrakken Bank", currency = "Dragon Isles Supplies" },
        { x = 71.8, y = 49.6, name = "Silvrath", note = "The Parting Glass Inn", currency = "Dragon Isles Supplies / Gold" },
        { x = 25.6, y = 33.8, name = "Tethalash", note = "Obsidian Enclave - Dracthyr Decor", currency = "Dragon Isles Supplies" },
        { x = 36.6, y = 50.6, name = "Provisioner Thom", note = "The Obsidian Enclave", currency = "Dragon Isles Supplies" },
    },
    [2022] = { -- The Waking Shores
        { x = 61.8, y = 73.8, name = "Lifecaller Tzadrak", note = "Ruby Life Pools", currency = "Dragon Isles Supplies" },
        { x = 60.3, y = 71.9, name = "Kskeiton", note = "Ruby Lifeshrine (wanders)", currency = "Dragon Isles Supplies" },
        { x = 25.2, y = 55.8, name = "Lorena Belle", note = "Obsidian Throne - Wrathion's Quartermaster", currency = "Dragon Isles Supplies" },
        { x = 26.6, y = 62.4, name = "Atticus Belle", note = "Obsidian Throne - Wrathion Asst. QM", currency = "Dragon Isles Supplies" },
        { x = 24.6, y = 56.8, name = "Samia Inkling", note = "Obsidian Throne - Sabellian's Quartermaster", currency = "Dragon Isles Supplies" },
        { x = 27.6, y = 56.2, name = "Xaldrass", note = "Obsidian Throne - Asst. Quartermaster", currency = "Dragon Isles Supplies" },
        { x = 47.8, y = 82.0, name = "Rae'ana", note = "Dragonscale Basecamp", currency = "Dragon Isles Supplies" },
    },
    [2024] = { -- The Azure Span
        { x = 46.2, y = 40.8, name = "Provisioner Aristta", note = "Research Camp", currency = "Mysterious Fragments / Supplies" },
    },
    [2025] = { -- Thaldraszus
        { x = 52.2, y = 80.8, name = "Ironus Coldsteel", note = "The Chronosmith's Forge", currency = "Dragon Isles Supplies / Gold" },
    },
    [2151] = { -- The Forbidden Reach
        { x = 35.2, y = 56.8, name = "Jolinth", note = "Morqut Islet", currency = "Elemental Overflow" },
    },
    [2239] = { -- Amirdrassil / Bel'ameth
        { x = 48.2, y = 53.6, name = "Ellandrieth", note = "Bel'ameth (Night Elf Decor)", currency = "Dragon Isles Supplies / Gold" },
        { x = 46.6, y = 70.6, name = "Moon Priestess Lasara", note = "Amirdrassil", currency = "Dragon Isles Supplies", faction = "Alliance" },
    },

    ---------------------------------------------------------------------------
    -- THE WAR WITHIN (Khaz Algar, Undermine & K'aresh)
    ---------------------------------------------------------------------------
    [2339] = { -- Dornogal
        { x = 54.6, y = 57.2, name = "Garnett", note = "Lower Forgegrounds - Earthen Decor", currency = "Resonance Crystals" },
        { x = 57.0, y = 60.6, name = "Jorid", note = "Forgegrounds - Earthen Decor", currency = "Resonance Crystals" },
        { x = 39.2, y = 24.4, name = "Auditor Balwurz", note = "Foundation Hall - Council of Dornogal", currency = "Resonance Crystals" },
        { x = 52.8, y = 68.0, name = "Second Chair Pawdo", note = "Brawler's Guild Decor", currency = "Resonance Crystals / Gold" },
    },
    [2248] = { -- Isle of Dorn
        { x = 42.0, y = 73.0, name = "Cinnabar", note = "Freywold Village - Earthen Decor", currency = "Resonance Crystals" },
    },
    [2214] = { -- The Ringing Deeps
        { x = 43.2, y = 32.8, name = "Chert", note = "Gundargaz", currency = "Resonance Crystals" },
        { x = 43.4, y = 33.2, name = "Gabbun", note = "Gundargaz", currency = "Resonance Crystals" },
    },
    [2215] = { -- Hallowfall
        { x = 42.8, y = 55.8, name = "Nalina Ironsong", note = "Mereldar Inn - Arathi Decor", currency = "Resonance Crystals" },
    },
    [2213] = { -- City of Threads (Azj-Kahet)
        { x = 50.2, y = 31.4, name = "Thripps", note = "Lower City Armaments", currency = "kej" },
    },
    [2346] = { -- Undermine
        { x = 43.2, y = 50.6, name = "Stacks Topskimmer", note = "Incontinental Hotel", currency = "Resonance Crystals / Gold" },
        { x = 63.2, y = 16.8, name = "Boatswain Hardee", note = "Blackwater Quartermaster", currency = "Resonance Crystals" },
        { x = 27.2, y = 72.4, name = "Lab Assistant Laszly", note = "Steamwheedle Quartermaster", currency = "Resonance Crystals" },
        { x = 39.0, y = 22.0, name = "Rocco Razzboom", note = "Bilgewater Quartermaster", currency = "Resonance Crystals" },
        { x = 53.2, y = 72.6, name = "Shredz the Scrapper", note = "Venture Quartermaster", currency = "Resonance Crystals" },
    },
    [2472] = { -- Tazavesh, the Veiled Market (K'aresh / Manaforge Omega)
        { x = 43.2, y = 35.2, name = "Ta'sam", note = "Outside Tazarest (Manaforge Omega)", currency = "Resonance Crystals" },
    },

    ---------------------------------------------------------------------------
    -- PLAYER HOUSING NEIGHBORHOODS (Patch 12.1.7)
    ---------------------------------------------------------------------------
    [2352] = { -- Founder's Point
        { x = 56.3, y = 41.3, name = "Torm Swindel", note = "Theatre Decor Specialist (near stage)", currency = "Community Coupons" },
        { x = 54.4, y = 32.8, name = "Holly Twinklebright", note = "Holiday Vendor", currency = "Gold" },
        { x = 54.4, y = 32.8, name = "Burlee Jinglepocket", note = "Winter Veil Decor Specialist (from Dec 15) - verify coords", currency = "Enchanted Snowflake" },
        { x = 52.2, y = 37.8, name = "Balen Starfinder", note = "Decor Vendor", currency = "Gold" },
        { x = 52.0, y = 38.5, name = "Devin Slatesmith", note = "Decor Vendor", currency = "Gold" },
    },
    [2351] = { -- Razorwind Shores
        { x = 41.4, y = 79.2, name = "Zin'nin", note = "Scorchsong Isle - Theatre Decor Specialist", currency = "Community Coupons" },
        { x = 52.4, y = 54.2, name = "Jolli Maxiboom", note = "Holiday Vendor", currency = "Gold" },
        { x = 52.4, y = 54.4, name = "Roz Copperpinch", note = "Winter Veil Decor Specialist (from Dec 15)", currency = "Enchanted Snowflake" },
        { x = 53.6, y = 58.6, name = "Jehzar Starfall", note = "The Common - Decor Vendor", currency = "Gold" },
        { x = 54.0, y = 58.8, name = "Merki", note = "The Common - Decor Vendor", currency = "Gold" },
    },

    ---------------------------------------------------------------------------
    -- MIDNIGHT (Quel'Thalas, Zul'Aman, Harandar & Voidstorm)
    ---------------------------------------------------------------------------
    [2393] = { -- Silvermoon City (Midnight Hub)
        { x = 44.2, y = 62.6, name = "Corlen Hordralin", note = "The Bazaar - Silvermoon Decor", currency = "Voidlight Marl / Gold" },
        { x = 44.0, y = 62.6, name = "Hestia Forlath", note = "Ever Painting - Painter's Cushions", currency = "150 Gold" },
        { x = 51.0, y = 56.4, name = "Dennia Silvertongue", note = "Midnight Epic Edition Decor Copies", currency = "Gold" },
        { x = 50.6, y = 56.2, name = "Nael Silvertongue", note = "Silvermoon Decor Vendor", currency = "Voidlight Marl / Gold" },
        { x = 52.4, y = 78.8, name = "Telemancer Astrandis", note = "Delves Decor Vendor", currency = "Undercoin / Voidlight Marl" },
        { x = 31.6, y = 76.8, name = "Disguised Decor Duel Vendor", note = "Falconwing Square - Decor Duels Decor", currency = "Voidlight Marl" },
        -- Profession Shop Sign Vendors (5 Gold each)
        -- Hidden from the vendor until the matching achievement (100 Midnight skill) is earned; vendor sells extra copies
        { x = 47.0, y = 51.8, name = "Melaris", note = "Midnight Alchemist's Shop Sign (requires achievement: Alchemizing at Midnight)", currency = "5 Gold" },
        { x = 43.6, y = 51.6, name = "Eriden", note = "Midnight Blacksmith's Shop Sign (requires achievement: Blacksmithing at Midnight)", currency = "5 Gold" },
        { x = 56.2, y = 69.8, name = "Quelis", note = "Midnight Cook's Shop Sign (requires achievement: Cooking at Midnight)", currency = "5 Gold" },
        { x = 47.8, y = 53.6, name = "Lyna", note = "Midnight Enchanter's Shop Sign (requires achievement: Enchanting at Midnight)", currency = "5 Gold" },
        { x = 43.6, y = 53.8, name = "Yatheon", note = "Midnight Engineer's Shop Sign (requires achievement: Engineering at Midnight)", currency = "5 Gold" },
        { x = 48.2, y = 51.6, name = "Irodalmin", note = "Midnight Herbalist's Shop Sign (requires achievement: Herbalism at Midnight)", currency = "5 Gold" },
        { x = 43.0, y = 56.0, name = "Zaralda", note = "Midnight Leatherworker's Shop Sign (requires achievement: Leatherworking at Midnight)", currency = "5 Gold" },
        { x = 46.8, y = 51.6, name = "Lelorian", note = "Midnight Scribe's Shop Sign (requires achievement: Inscribing at Midnight)", currency = "5 Gold" },
        { x = 43.2, y = 55.6, name = "Rendron", note = "Midnight Skinner's Shop Sign (requires achievement: Skinning at Midnight)", currency = "5 Gold" },
        { x = 48.2, y = 54.2, name = "Deynna", note = "Midnight Tailor's Shop Sign (requires achievement: Tailoring at Midnight)", currency = "5 Gold" },
    },
    [2395] = { -- Eversong Woods (Midnight)
        { x = 43.2, y = 47.5, name = "Sathren Azuredawn", note = "Voidlight Marl Decor Vendor", currency = "Voidlight Marl" },
        { x = 55.8, y = 65.8, name = "Construct Ali'a", note = "Remnant of Anguish Decor Vendor", currency = "Remnant of Anguish" },
    },
    [2437] = { -- Zul'Aman (Midnight Zone ID 2437)
        { x = 46.0, y = 66.0, name = "Tajaka Sawtusk", note = "Amani Decor Vendor", currency = "Voidlight Marl" },
    },
    [2413] = { -- Harandar
        { x = 53.0, y = 50.8, name = "Maku", note = "Harandar Decor Vendor", currency = "Voidlight Marl" },
    },
    [2405] = { -- Voidstorm
        { x = 52.6, y = 72.8, name = "Void Researcher Aemely", note = "Voidstorm Decor Vendor", currency = "Voidlight Marl" },
    },
}
    -------------------------------------------------------------------------------
    -- TIMEWALKING VENDORS
    -- Kept in their own table so a city can appear here AND in ns.VendorData
    -- (a Lua table can't repeat a key). Each entry only shows during its
    -- expansion's Timewalking week (see Timewalking.lua).
    -------------------------------------------------------------------------------
ns.TimewalkingVendorData = {
    ---------------------------------------------------------------------------
    -- CLASSIC & CATACLYSM (Stormwind / Orgrimmar)
    ---------------------------------------------------------------------------
    [84] = { -- Stormwind City
        { x = 56.2, y = 19.6, name = "Bobadormu", note = "Classic Timewalking Vendor", currency = "Timewarped Badge", faction = "Alliance", timewalking = "CLASSIC" },
        { x = 76.0, y = 17.6, name = "Kiatke", note = "Cataclysm Timewalking Vendor", currency = "Timewarped Badge", faction = "Alliance", timewalking = "CATA" },
    },
    [85] = { -- Orgrimmar
        { x = 52.8, y = 83.8, name = "Bobadormu", note = "Classic Timewalking Vendor", currency = "Timewarped Badge", faction = "Horde", timewalking = "CLASSIC" },
        { x = 52.0, y = 41.6, name = "Kiatke", note = "Cataclysm Timewalking Vendor", currency = "Timewarped Badge", faction = "Horde", timewalking = "CATA" },
    },

    ---------------------------------------------------------------------------
    -- THE BURNING CRUSADE
    ---------------------------------------------------------------------------
    [111] = { -- Shattrath City
        { x = 54.6, y = 39.6, name = "Cupri", note = "Terrace of Light - TBC Timewalking Vendor", currency = "Timewarped Badge", timewalking = "TBC" },
    },

    ---------------------------------------------------------------------------
    -- WRATH OF THE LICH KING
    ---------------------------------------------------------------------------
    [125] = { -- Dalaran (Northrend)
        { x = 51.0, y = 47.6, name = "Auzin", note = "Runeweaver Square - Wrath Timewalking Vendor", currency = "Timewarped Badge", timewalking = "WOTLK" },
    },

    ---------------------------------------------------------------------------
    -- MISTS OF PANDARIA
    ---------------------------------------------------------------------------
    [554] = { -- Timeless Isle
        { x = 43.0, y = 55.6, name = "Mistweaver Xia", note = "Celestial Court - MoP Timewalking Vendor", currency = "Timewarped Badge", timewalking = "MOP" },
    },

    ---------------------------------------------------------------------------
    -- WARLORDS OF DRAENOR
    ---------------------------------------------------------------------------
    [622] = { -- Stormshield (Ashran)
        { x = 37.0, y = 73.0, name = "Tempra", note = "Outside Hero's Rest Inn - WoD Timewalking Vendor", currency = "Timewarped Badge", faction = "Alliance", timewalking = "WOD" },
    },
    [624] = { -- Warspear (Ashran)
        { x = 42.8, y = 54.8, name = "Kronnus", note = "Western Warspear - WoD Timewalking Vendor", currency = "Timewarped Badge", faction = "Horde", timewalking = "WOD" },
    },

    ---------------------------------------------------------------------------
    -- LEGION
    ---------------------------------------------------------------------------
    [627] = { -- Dalaran (Broken Isles)
        { x = 68.5, y = 48.6, name = "Aridormi", note = "Krasus' Landing - Legion Timewalking Vendor", currency = "Timewarped Badge", timewalking = "LEGION" },
    },

    ---------------------------------------------------------------------------
    -- BATTLE FOR AZEROTH
    ---------------------------------------------------------------------------
    [1161] = { -- Boralus
        { x = 70.8, y = 17.0, name = "Churbro", note = "BfA Timewalking Vendor", currency = "Timewarped Badge", faction = "Alliance", timewalking = "BFA" },
    },
    [1165] = { -- Dazar'alor
        { x = 46.0, y = 94.8, name = "Churbro", note = "BfA Timewalking Vendor", currency = "Timewarped Badge", faction = "Horde", timewalking = "BFA" },
    },

    ---------------------------------------------------------------------------
    -- SHADOWLANDS
    ---------------------------------------------------------------------------
    [1670] = { -- Oribos
        { x = 56.2, y = 64.1, name = "Collector Ta'steld", note = "Ring of Fates - Shadowlands Timewalking Vendor", currency = "Timewarped Badge", timewalking = "SL" },
    },

    ---------------------------------------------------------------------------
    -- DRAGONFLIGHT
    ---------------------------------------------------------------------------
    [2112] = { -- Valdrakken
        { x = 81.6, y = 47.0, name = "Xydan", note = "Bronze Enclave - Dragonflight Timewalking Vendor", currency = "Timewarped Badge", timewalking = "DF" },
    },
}
