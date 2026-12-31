-- Recipes that somebody sells: the profession and skill each needs, and who stands where. From the open CMaNGOS classic database (GPL-3.0),
-- with positions turned into map percent, and only where a second source agrees.
-- Left out: sellers who walk or come only on holidays, and recipes that ask for a reputation or a specialization.

local ADDON, ns = ...

ns.RecipeList = {
	-- [item] = { profession, skill, true when the seller has only a few }
	items = {
		[728] = { "Cooking", 75 }, -- Recipe: Westfall Stew
		[2697] = { "Cooking", 50 }, -- Recipe: Goretusk Liver Pie
		[2698] = { "Cooking", 85 }, -- Recipe: Cooked Crab Claw
		[2699] = { "Cooking", 100 }, -- Recipe: Redridge Goulash
		[2700] = { "Cooking", 110 }, -- Recipe: Succulent Pork Ribs
		[2701] = { "Cooking", 100 }, -- Recipe: Seasoned Wolf Kabob
		[2889] = { "Cooking", 25 }, -- Recipe: Beer Basted Boar Ribs
		[3678] = { "Cooking", 80 }, -- Recipe: Crocolisk Steak
		[3679] = { "Cooking", 60 }, -- Recipe: Blood Sausage
		[3680] = { "Cooking", 90 }, -- Recipe: Murloc Fin Soup
		[3681] = { "Cooking", 120 }, -- Recipe: Crocolisk Gumbo
		[3682] = { "Cooking", 130 }, -- Recipe: Curiously Tasty Omelet
		[3683] = { "Cooking", 110 }, -- Recipe: Gooey Spider Cake
		[3734] = { "Cooking", 110 }, -- Recipe: Big Bear Steak
		[3735] = { "Cooking", 125 }, -- Recipe: Hot Lion Chops
		[4355] = { "Tailoring", 200, true }, -- Pattern: Icy Cloak
		[4609] = { "Cooking", 175 }, -- Recipe: Barbecued Buzzard Wing
		[5483] = { "Cooking", 20 }, -- Recipe: Scorpid Surprise
		[5484] = { "Cooking", 35 }, -- Recipe: Roasted Kodo Meat
		[5485] = { "Cooking", 50 }, -- Recipe: Fillet of Frenzy
		[5486] = { "Cooking", 50 }, -- Recipe: Strider Stew
		[5488] = { "Cooking", 100 }, -- Recipe: Crispy Lizard Tail
		[5489] = { "Cooking", 110 }, -- Recipe: Lean Venison
		[5528] = { "Cooking", 90 }, -- Recipe: Clam Chowder
		[5640] = { "Alchemy", 60, true }, -- Recipe: Rage Potion
		[5642] = { "Alchemy", 150, true }, -- Recipe: Free Action Potion
		[5643] = { "Alchemy", 175, true }, -- Recipe: Great Rage Potion
		[5771] = { "Tailoring", 70, true }, -- Pattern: Red Linen Bag
		[5772] = { "Tailoring", 115, true }, -- Pattern: Red Woolen Bag
		[5786] = { "Leatherworking", 90, true }, -- Pattern: Murloc Scale Belt
		[5787] = { "Leatherworking", 95, true }, -- Pattern: Murloc Scale Breastplate
		[5788] = { "Leatherworking", 170, true }, -- Pattern: Thick Murloc Armor
		[5789] = { "Leatherworking", 190, true }, -- Pattern: Murloc Scale Bracers
		[5973] = { "Leatherworking", 170, true }, -- Pattern: Barbaric Leggings
		[6039] = { "Cooking", 175 }, -- Recipe: Giant Clam Scorcho
		[6047] = { "Blacksmithing", 190, true }, -- Plans: Golden Scale Coif
		[6053] = { "Alchemy", 100, true }, -- Recipe: Holy Protection Potion
		[6054] = { "Alchemy", 135, true }, -- Recipe: Shadow Protection Potion
		[6055] = { "Alchemy", 165, true }, -- Recipe: Fire Protection Potion
		[6056] = { "Alchemy", 190, true }, -- Recipe: Frost Protection Potion
		[6057] = { "Alchemy", 190, true }, -- Recipe: Nature Protection Potion
		[6068] = { "Alchemy", 165, true }, -- Recipe: Shadow Oil
		[6270] = { "Tailoring", 55, true }, -- Pattern: Blue Linen Vest
		[6272] = { "Tailoring", 70, true }, -- Pattern: Blue Linen Robe
		[6274] = { "Tailoring", 100, true }, -- Pattern: Blue Overalls
		[6275] = { "Tailoring", 115, true }, -- Pattern: Greater Adept's Robe
		[6325] = { "Cooking", 1 }, -- Recipe: Brilliant Smallfish
		[6326] = { "Cooking", 1 }, -- Recipe: Slitherskin Mackerel
		[6328] = { "Cooking", 50 }, -- Recipe: Longjaw Mud Snapper
		[6329] = { "Cooking", 50 }, -- Recipe: Loch Frenzy Delight
		[6330] = { "Cooking", 100 }, -- Recipe: Bristle Whisker Catfish
		[6342] = { "Enchanting", 20, true }, -- Formula: Enchant Chest - Minor Mana
		[6346] = { "Enchanting", 80, true }, -- Formula: Enchant Chest - Lesser Mana
		[6349] = { "Enchanting", 100, true }, -- Formula: Enchant 2H Weapon - Lesser Intellect
		[6368] = { "Cooking", 50 }, -- Recipe: Rainbow Fin Albacore
		[6369] = { "Cooking", 175 }, -- Recipe: Rockscale Cod
		[6377] = { "Enchanting", 125, true }, -- Formula: Enchant Boots - Minor Agility
		[6401] = { "Tailoring", 155, true }, -- Pattern: Dark Silk Shirt
		[6474] = { "Leatherworking", 90, true }, -- Pattern: Deviate Scale Cloak
		[6475] = { "Leatherworking", 105, true }, -- Pattern: Deviate Scale Gloves
		[6892] = { "Cooking", 40 }, -- Recipe: Smoked Bear Meat
		[7087] = { "Tailoring", 180, true }, -- Pattern: Crimson Silk Cloak
		[7088] = { "Tailoring", 205, true }, -- Pattern: Crimson Silk Robe
		[7089] = { "Tailoring", 175, true }, -- Pattern: Azure Silk Cloak
		[7114] = { "Tailoring", 145, true }, -- Pattern: Azure Silk Gloves
		[7289] = { "Leatherworking", 100, true }, -- Pattern: Black Whelp Cloak
		[7290] = { "Leatherworking", 120, true }, -- Pattern: Red Whelp Gloves
		[7361] = { "Leatherworking", 135, true }, -- Pattern: Herbalist's Gloves
		[7451] = { "Leatherworking", 190, true }, -- Pattern: Green Whelp Bracers
		[7560] = { "Engineering", 125, true }, -- Schematic: Gnomish Universal Remote
		[7561] = { "Engineering", 165, true }, -- Schematic: Goblin Jumper Cables
		[7613] = { "Leatherworking", 155, true }, -- Pattern: Green Leather Armor
		[7742] = { "Engineering", 200, true }, -- Schematic: Gnomish Cloaking Device
		[7995] = { "Blacksmithing", 215, true }, -- Plans: Mithril Scale Bracers
		[8030] = { "Blacksmithing", 255 }, -- Plans: Ebon Shiv
		[8385] = { "Leatherworking", 205, true }, -- Pattern: Turtle Scale Gloves
		[8409] = { "Leatherworking", 210, true }, -- Pattern: Nightscape Shoulders
		[9300] = { "Alchemy", 250, true }, -- Recipe: Elixir of Demonslaying
		[9301] = { "Alchemy", 250, true }, -- Recipe: Elixir of Shadow Power
		[9302] = { "Alchemy", 245, true }, -- Recipe: Ghost Dye
		[9303] = { "Alchemy", 225 }, -- Recipe: Philosopher's Stone
		[9304] = { "Alchemy", 225 }, -- Recipe: Transmute Iron to Gold
		[9305] = { "Alchemy", 225, true }, -- Recipe: Transmute Mithril to Truesilver
		[10311] = { "Tailoring", 220, true }, -- Pattern: Orange Martial Shirt
		[10314] = { "Tailoring", 230, true }, -- Pattern: Lavender Mageweave Shirt
		[10317] = { "Tailoring", 235, true }, -- Pattern: Pink Mageweave Shirt
		[10318] = { "Tailoring", 240, true }, -- Pattern: Admiral's Hat
		[10321] = { "Tailoring", 240, true }, -- Pattern: Tuxedo Shirt
		[10323] = { "Tailoring", 245, true }, -- Pattern: Tuxedo Pants
		[10325] = { "Tailoring", 250, true }, -- Pattern: White Wedding Dress
		[10326] = { "Tailoring", 250, true }, -- Pattern: Tuxedo Jacket
		[10602] = { "Engineering", 210, true }, -- Schematic: Deadly Scope
		[10607] = { "Engineering", 230, true }, -- Schematic: Deepdive Helmet
		[10609] = { "Engineering", 250, true }, -- Schematic: Mithril Mechanical Dragonling
		[10728] = { "Tailoring", 200, true }, -- Pattern: Black Swashbuckler's Shirt
		[10858] = { "Blacksmithing", 155, true }, -- Plans: Solid Iron Maul
		[11039] = { "Enchanting", 110, true }, -- Formula: Enchant Cloak - Minor Agility
		[11101] = { "Enchanting", 140, true }, -- Formula: Enchant Bracer - Lesser Strength
		[11163] = { "Enchanting", 170, true }, -- Formula: Enchant Bracer - Lesser Deflection
		[11223] = { "Enchanting", 235, true }, -- Formula: Enchant Bracer - Deflection
		[12162] = { "Blacksmithing", 160, true }, -- Plans: Hardened Iron Shortsword
		[12163] = { "Blacksmithing", 180, true }, -- Plans: Moonsteel Broadsword
		[12164] = { "Blacksmithing", 185, true }, -- Plans: Massive Iron Axe
		[12226] = { "Cooking", 1 }, -- Recipe: Crispy Bat Wing
		[12228] = { "Cooking", 175 }, -- Recipe: Roast Raptor
		[12229] = { "Cooking", 175 }, -- Recipe: Hot Wolf Ribs
		[12231] = { "Cooking", 175 }, -- Recipe: Jungle Stew
		[12232] = { "Cooking", 175 }, -- Recipe: Carrion Surprise
		[12233] = { "Cooking", 175 }, -- Recipe: Mystery Stew
		[12239] = { "Cooking", 200 }, -- Recipe: Dragonbreath Chili
		[12240] = { "Cooking", 200 }, -- Recipe: Heavy Kodo Stew
		[12819] = { "Blacksmithing", 275 }, -- Plans: Ornate Thorium Handaxe
		[12823] = { "Blacksmithing", 280 }, -- Plans: Huge Thorium Battleaxe
		[12958] = { "Alchemy", 275 }, -- Recipe: Transmute Arcanite
		[13287] = { "Leatherworking", 165, true }, -- Pattern: Raptor Hide Harness
		[13288] = { "Leatherworking", 165, true }, -- Pattern: Raptor Hide Belt
		[13308] = { "Engineering", 155, true }, -- Schematic: Ice Deflector
		[13309] = { "Engineering", 120, true }, -- Schematic: Lovingly Crafted Boomstick
		[13310] = { "Engineering", 180, true }, -- Schematic: Accurate Scope
		[13311] = { "Engineering", 200, true }, -- Schematic: Mechanical Dragonling
		[13477] = { "Alchemy", 260, true }, -- Recipe: Superior Mana Potion
		[13478] = { "Alchemy", 265, true }, -- Recipe: Elixir of Superior Defense
		[13480] = { "Alchemy", 275, true }, -- Recipe: Major Healing Potion
		[13485] = { "Alchemy", 275, true }, -- Recipe: Transmute Water to Air
		[13501] = { "Alchemy", 295 }, -- Recipe: Major Mana Potion
		[13939] = { "Cooking", 225 }, -- Recipe: Spotted Yellowtail
		[13940] = { "Cooking", 225 }, -- Recipe: Cooked Glossy Mightfish
		[13941] = { "Cooking", 225 }, -- Recipe: Filet of Redgill
		[13942] = { "Cooking", 240 }, -- Recipe: Grilled Squid
		[13943] = { "Cooking", 240 }, -- Recipe: Hot Smoked Bass
		[13945] = { "Cooking", 250 }, -- Recipe: Nightfin Soup
		[13946] = { "Cooking", 250 }, -- Recipe: Poached Sunscale Salmon
		[13947] = { "Cooking", 275 }, -- Recipe: Lobster Stew
		[13948] = { "Cooking", 275 }, -- Recipe: Mightfish Steak
		[13949] = { "Cooking", 275 }, -- Recipe: Baked Salmon
		[14468] = { "Tailoring", 260, true }, -- Pattern: Runecloth Bag
		[14469] = { "Tailoring", 260, true }, -- Pattern: Runecloth Robe
		[14472] = { "Tailoring", 265, true }, -- Pattern: Runecloth Cloak
		[14481] = { "Tailoring", 275, true }, -- Pattern: Runecloth Gloves
		[14483] = { "Tailoring", 275, true }, -- Pattern: Felcloth Pants
		[14488] = { "Tailoring", 280, true }, -- Pattern: Runecloth Boots
		[14526] = { "Tailoring", 250 }, -- Pattern: Mooncloth
		[14627] = { "Tailoring", 135, true }, -- Pattern: Bright Yellow Shirt
		[14630] = { "Tailoring", 165, true }, -- Pattern: Enchanter's Cowl
		[14634] = { "Alchemy", 200, true }, -- Recipe: Frost Oil
		[14635] = { "Leatherworking", 185, true }, -- Pattern: Gem-studded Leather Belt
		[14639] = { "Engineering", 140, true }, -- Schematic: Minor Recombobulator
		[15724] = { "Leatherworking", 255, true }, -- Pattern: Heavy Scorpid Bracers
		[15725] = { "Leatherworking", 260, true }, -- Pattern: Wicked Leather Gauntlets
		[15756] = { "Leatherworking", 290, true }, -- Pattern: Runic Leather Headband
		[15762] = { "Leatherworking", 295, true }, -- Pattern: Heavy Scorpid Helm
		[16041] = { "Engineering", 260, true }, -- Schematic: Thorium Grenade
		[16042] = { "Engineering", 260, true }, -- Schematic: Thorium Widget
		[16046] = { "Engineering", 275, true }, -- Schematic: Masterwork Target Dummy
		[16047] = { "Engineering", 275, true }, -- Schematic: Thorium Tube
		[16050] = { "Engineering", 285, true }, -- Schematic: Delicate Arcanite Converter
		[16072] = { "Cooking", 125 }, -- Expert Cookbook
		[16083] = { "Fishing", 125 }, -- Expert Fishing - The Bass and You
		[16084] = { "First Aid", 125 }, -- Expert First Aid - Under Wraps
		[16110] = { "Cooking", 225 }, -- Recipe: Monster Omelet
		[16111] = { "Cooking", 225 }, -- Recipe: Spiced Chili Crab
		[16112] = { "First Aid", 180 }, -- Manual: Heavy Silk Bandage
		[16113] = { "First Aid", 210 }, -- Manual: Mageweave Bandage
		[16217] = { "Enchanting", 265, true }, -- Formula: Enchant Shield - Greater Stamina
		[16221] = { "Enchanting", 275, true }, -- Formula: Enchant Chest - Major Health
		[16224] = { "Enchanting", 285, true }, -- Formula: Enchant Cloak - Superior Defense
		[16243] = { "Enchanting", 290, true }, -- Formula: Runed Arcanite Rod
		[16767] = { "Cooking", 225, true }, -- Recipe: Undermine Clam Chowder
		[17062] = { "Cooking", 175 }, -- Recipe: Mithril Head Trout
		[18046] = { "Cooking", 225 }, -- Recipe: Tender Wolf Steak
		[18160] = { "Cooking", 60 }, -- Recipe: Thistle Tea
		[18239] = { "Leatherworking", 200, true }, -- Pattern: Shadowskin Gloves
		[18647] = { "Engineering", 150, true }, -- Schematic: Red Firework
		[18648] = { "Engineering", 150, true }, -- Schematic: Green Firework
		[18649] = { "Engineering", 150, true }, -- Schematic: Blue Firework
		[18650] = { "Engineering", 200, true }, -- Schematic: EZ-Thro Dynamite II
		[18651] = { "Engineering", 260, true }, -- Schematic: Truesilver Transformer
		[18652] = { "Engineering", 260, true }, -- Schematic: Gyrofreeze Ice Reflector
		[18656] = { "Engineering", 275, true }, -- Schematic: Powerful Seaforium Charge
		[18731] = { "Leatherworking", 150, true }, -- Pattern: Heavy Leather Ball
		[18949] = { "Leatherworking", 155, true }, -- Pattern: Barbaric Bracers
		[19027] = { "Engineering", 250 }, -- Schematic: Snake Burst Firework
		[20075] = { "Cooking", 150 }, -- Recipe: Heavy Crocolisk Stew
		[20576] = { "Leatherworking", 100, true }, -- Pattern: Black Whelp Tunic
		[20752] = { "Enchanting", 150 }, -- Formula: Minor Mana Oil
		[20753] = { "Enchanting", 200 }, -- Formula: Lesser Wizard Oil
		[20754] = { "Enchanting", 250 }, -- Formula: Lesser Mana Oil
		[20755] = { "Enchanting", 275 }, -- Formula: Wizard Oil
		[20758] = { "Enchanting", 45 }, -- Formula: Minor Wizard Oil
		[21099] = { "Cooking", 80 }, -- Recipe: Smoked Sagefish
		[21219] = { "Cooking", 175 }, -- Recipe: Sagefish Delight
		[21358] = { "Tailoring", 260 }, -- Pattern: Soul Pouch
		[22307] = { "Tailoring", 225 }, -- Pattern: Enchanted Mageweave Pouch
		[22308] = { "Tailoring", 275 }, -- Pattern: Enchanted Runecloth Bag
	},
	-- { name, side, map, x, y, items }
	sellers = {
		{ "Grimtak", "Horde", 1411, 51.13, 42.63, { 5483 } },
		{ "Zansoa", "Horde", 1411, 56.06, 73.39, { 6326, 6368 } },
		{ "Harn Longcast", "Horde", 1412, 46.67, 59.12, { 6325, 6328 } },
		{ "Wunna Darkmane", "Horde", 1412, 45.56, 61.73, { 5484 } },
		{ "Gagsprocket", "Both", 1413, 62.64, 36.27, { 14639, 18648 } },
		{ "Hula'mahi", "Horde", 1413, 51.39, 30.20, { 6053 } },
		{ "Kalldan Felmoon", "Both", 1413, 45.89, 35.70, { 6474, 6475 } },
		{ "Kiknikle", "Both", 1413, 41.79, 38.69, { 5772 } },
		{ "Kilxx", "Both", 1413, 62.77, 38.24, { 6330, 6368 } },
		{ "Ranik", "Both", 1413, 61.93, 38.70, { 5640, 6272 } },
		{ "Tarban Hearthgrain", "Horde", 1413, 55.16, 32.08, { 21099, 21219 } },
		{ "Tari'qa", "Horde", 1413, 51.68, 30.04, { 5486, 5488 } },
		{ "Wrahk", "Horde", 1413, 52.25, 31.69, { 5772, 6272 } },
		{ "Yonada", "Horde", 1413, 45.01, 59.33, { 5772 } },
		{ "Zargh", "Horde", 1413, 52.62, 29.84, { 3735 } },
		{ "Bro'kin", "Both", 1416, 38.24, 38.87, { 14634 } },
		{ "Rizz Loosebolt", "Both", 1416, 47.30, 35.16, { 13308 } },
		{ "Smudge Thunderwood", "Both", 1416, 86.12, 79.58, { 18160 } },
		{ "Zan Shivsproket", "Both", 1416, 85.95, 79.96, { 7742 } },
		{ "Androd Fadran", "Alliance", 1417, 45.08, 46.83, { 13288 } },
		{ "Deneb Walker", "Alliance", 1417, 26.97, 58.83, { 16084, 16112, 16113 } },
		{ "Drovnar Strongbrew", "Alliance", 1417, 46.32, 47.04, { 6056 } },
		{ "Hammon Karwn", "Alliance", 1417, 46.49, 47.41, { 5973, 12228 } },
		{ "Jannos Ironwill", "Alliance", 1417, 45.98, 47.72, { 10858 } },
		{ "Jun'ha", "Horde", 1417, 72.69, 36.45, { 7089 } },
		{ "Keena", "Horde", 1417, 74.09, 32.73, { 3682, 5973, 11163, 12228 } },
		{ "Narj Deepslice", "Alliance", 1417, 45.54, 47.61, { 4609 } },
		{ "Tunkk", "Horde", 1417, 74.84, 34.59, { 13287 } },
		{ "Jazzrik", "Both", 1418, 42.47, 52.50, { 10858 } },
		{ "Nina Lightbrew", "Alliance", 1419, 66.87, 18.24, { 9300 } },
		{ "Abigail Shiel", "Horde", 1420, 61.03, 52.37, { 12226 } },
		{ "Constance Brisboise", "Horde", 1420, 52.60, 55.77, { 6270 } },
		{ "Martine Tramblay", "Horde", 1420, 65.86, 59.64, { 6325, 6326 } },
		{ "Werg Thickblade", "Horde", 1420, 83.30, 69.72, { 15725 } },
		{ "Andrew Hilbert", "Horde", 1421, 43.22, 40.66, { 5771, 5786, 5787, 6272, 6892 } },
		{ "Killian Sanatha", "Horde", 1421, 33.00, 17.85, { 6328, 6368 } },
		{ "Leo Sarn", "Horde", 1421, 53.89, 82.21, { 6342, 20752, 20753, 20758, 22307 } },
		{ "Lilly", "Horde", 1421, 43.02, 50.82, { 6342, 6346, 20752, 20753, 20758, 22307 } },
		{ "Leonard Porter", "Alliance", 1422, 43.08, 84.31, { 15725 } },
		{ "Magnus Frostwake", "Both", 1422, 68.12, 77.57, { 8030, 12819, 12823, 13485, 13501 } },
		{ "Jase Farlane", "Both", 1423, 70.87, 48.06, { 15756 } },
		{ "Christoph Jeffcoat", "Horde", 1424, 62.29, 19.04, { 5788, 6054 } },
		{ "Derak Nightfall", "Horde", 1424, 63.09, 19.41, { 6330, 21099, 21219 } },
		{ "George Candarte", "Horde", 1424, 92.02, 38.23, { 7613 } },
		{ "Lindea Rabonne", "Alliance", 1424, 50.63, 60.95, { 6330, 6369, 17062 } },
		{ "Mallen Swain", "Horde", 1424, 61.90, 20.98, { 6274, 6401 } },
		{ "Micha Yance", "Alliance", 1424, 48.94, 55.03, { 4355, 5788, 11163, 21099, 21219 } },
		{ "Nandar Branson", "Alliance", 1424, 50.93, 57.10, { 6055 } },
		{ "Harggan", "Alliance", 1425, 13.42, 44.14, { 7995 } },
		{ "Nioma", "Alliance", 1425, 13.30, 43.37, { 8409 } },
		{ "Otho Moji'ko", "Horde", 1425, 79.38, 79.08, { 21099, 21219 } },
		{ "Ruppo Zipcoil", "Both", 1425, 34.33, 37.76, { 10609 } },
		{ "Truk Wildbeard", "Alliance", 1425, 14.36, 42.31, { 18046 } },
		{ "Gretta Ganter", "Alliance", 1426, 31.53, 44.65, { 6325 } },
		{ "Namdo Bizzfizzle", "Alliance", 1426, 21.86, 31.86, { 14639 } },
		{ "Yuka Screwspigot", "Both", 1428, 66.06, 21.95, { 10602 } },
		{ "Drake Lindgren", "Alliance", 1429, 83.31, 66.69, { 6272 } },
		{ "Tharynn Bouden", "Alliance", 1429, 41.82, 67.16, { 6270, 6325, 6328 } },
		{ "Bliztik", "Both", 1431, 18.04, 54.36, { 6068 } },
		{ "Danielle Zipstitch", "Alliance", 1431, 75.87, 45.56, { 14627 } },
		{ "Kzixx", "Both", 1431, 81.82, 19.77, { 6053, 7561 } },
		{ "Sheri Zipstitch", "Alliance", 1431, 75.68, 45.57, { 6275, 6401 } },
		{ "Drac Roughcut", "Alliance", 1432, 35.57, 49.15, { 6892 } },
		{ "Khara Deepwater", "Alliance", 1432, 40.28, 39.28, { 6325, 6328, 6329 } },
		{ "Rann Flamespinner", "Alliance", 1432, 35.95, 45.87, { 5772, 6275 } },
		{ "Xandar Goodbeard", "Alliance", 1432, 82.47, 63.35, { 5640, 6053 } },
		{ "Amy Davenport", "Alliance", 1433, 24.04, 47.32, { 5772, 20576 } },
		{ "Clyde Ranthal", "Alliance", 1433, 83.93, 70.87, { 7289 } },
		{ "Gloria Femmel", "Alliance", 1433, 21.55, 43.48, { 21099, 21219 } },
		{ "Blixrez Goodstitch", "Both", 1434, 28.25, 77.54, { 5788, 5789 } },
		{ "Corporal Bluth", "Alliance", 1434, 37.96, 2.99, { 12228, 12231 } },
		{ "Cowardly Crosby", "Both", 1434, 27.00, 82.48, { 10318 } },
		{ "Crazk Sparks", "Both", 1434, 28.36, 76.66, { 18648 } },
		{ "Glyx Brewright", "Both", 1434, 28.14, 78.11, { 6056, 6057 } },
		{ "Gnaz Blunderflame", "Both", 1434, 50.98, 35.21, { 13311 } },
		{ "Jaquilina Dramet", "Both", 1434, 35.75, 10.66, { 12164 } },
		{ "Jutak", "Both", 1434, 27.46, 77.55, { 12162 } },
		{ "Kelsey Yance", "Both", 1434, 28.23, 74.34, { 6039, 6369, 13940, 13941, 13943, 17062, 21099, 21219 } },
		{ "Knaz Blunderflame", "Both", 1434, 51.05, 35.23, { 10602 } },
		{ "Mazk Snipeshot", "Both", 1434, 28.50, 75.12, { 13310, 18651 } },
		{ "Narkk", "Both", 1434, 28.13, 74.42, { 10728 } },
		{ "Nerrist", "Horde", 1434, 32.70, 29.23, { 3682, 12228, 12231 } },
		{ "Old Man Heming", "Both", 1434, 27.42, 77.16, { 16083 } },
		{ "Rikqiz", "Both", 1434, 28.49, 76.05, { 14635, 18239 } },
		{ "Uthok", "Horde", 1434, 31.55, 27.95, { 16111 } },
		{ "Vharr", "Horde", 1434, 32.36, 27.95, { 12164 } },
		{ "Xizk Goodstitch", "Both", 1434, 28.71, 76.89, { 7087, 14630 } },
		{ "Zarena Cromwind", "Both", 1434, 28.34, 75.46, { 12163 } },
		{ "Banalash", "Horde", 1435, 44.77, 56.63, { 11223, 12232, 16111 } },
		{ "Gharash", "Horde", 1435, 45.46, 51.41, { 7995 } },
		{ "Rartar", "Horde", 1435, 45.39, 56.87, { 9300 } },
		{ "Defias Profiteer", "Both", 1436, 43.47, 66.76, { 5640 } },
		{ "Gina MacGregor", "Alliance", 1436, 57.64, 54.05, { 5771, 5786, 5787, 6274 } },
		{ "Kriggon Talsone", "Alliance", 1436, 36.23, 90.18, { 5528, 6326, 6368, 16111 } },
		{ "Fradd Swiftgear", "Alliance", 1437, 26.40, 25.76, { 13309, 14639 } },
		{ "Jennabink Powerseam", "Alliance", 1437, 8.12, 55.84, { 5772, 6275 } },
		{ "Stuart Fleming", "Alliance", 1437, 8.02, 58.35, { 6368, 6369, 17062 } },
		{ "Wenna Silkbeard", "Alliance", 1437, 25.61, 25.80, { 7114, 7290, 7613 } },
		{ "Nessa Shadowsong", "Alliance", 1438, 56.26, 92.44, { 6326, 6368 } },
		{ "Nyoma", "Alliance", 1438, 57.19, 61.26, { 6325, 6328, 21099, 21219 } },
		{ "Heldan Galesong", "Alliance", 1439, 36.97, 56.35, { 5528, 6368, 6369, 17062 } },
		{ "Laird", "Alliance", 1439, 36.77, 44.28, { 5485 } },
		{ "Mavralyn", "Alliance", 1439, 37.00, 41.20, { 5786, 5787 } },
		{ "Valdaron", "Alliance", 1439, 38.15, 40.60, { 5771, 5772, 6270 } },
		{ "Dalria", "Alliance", 1440, 35.12, 52.12, { 11039, 11101 } },
		{ "Harklan Moongrove", "Alliance", 1440, 50.84, 67.00, { 6054 } },
		{ "Harlown Darkweave", "Alliance", 1440, 18.23, 60.04, { 7361 } },
		{ "Lardan", "Alliance", 1440, 34.79, 49.84, { 5973 } },
		{ "Shandrina", "Alliance", 1440, 49.48, 67.09, { 16072 } },
		{ "Ulthaan", "Alliance", 1440, 50.01, 66.64, { 3734, 5489 } },
		{ "Wik'Tar", "Horde", 1440, 11.71, 34.10, { 6369, 17062 } },
		{ "Jandia", "Horde", 1441, 46.21, 51.51, { 5973 } },
		{ "Jinky Twizzlefixxit", "Both", 1441, 77.68, 77.90, { 7560, 13309 } },
		{ "Montarr", "Horde", 1441, 45.15, 50.79, { 6068 } },
		{ "Jeeda", "Horde", 1442, 47.61, 61.59, { 6055 } },
		{ "Kulwia", "Horde", 1442, 45.39, 59.33, { 11039, 11101 } },
		{ "Veenix", "Both", 1442, 58.22, 51.74, { 7561 } },
		{ "Janet Hommers", "Alliance", 1443, 66.19, 6.57, { 12233, 12240 } },
		{ "Kireena", "Horde", 1443, 50.98, 53.55, { 7114, 12232, 12240 } },
		{ "Muuran", "Horde", 1443, 55.59, 56.50, { 10858 } },
		{ "Wulan", "Horde", 1443, 26.17, 69.65, { 6369, 16072, 17062, 21099, 21219 } },
		{ "Brienna Starglow", "Alliance", 1444, 88.96, 45.95, { 7089 } },
		{ "Bronk", "Horde", 1444, 76.06, 43.28, { 6057, 9302 } },
		{ "Jangdor Swiftstrider", "Horde", 1444, 74.43, 42.91, { 7451, 8385, 8409 } },
		{ "Logannas", "Alliance", 1444, 32.67, 44.03, { 6057, 9302 } },
		{ "Pratt McGrubben", "Alliance", 1444, 30.63, 42.71, { 7451, 8385 } },
		{ "Sheendra Tallgrass", "Horde", 1444, 74.49, 42.73, { 12229, 13947, 13948, 13949 } },
		{ "Vivianna", "Alliance", 1444, 31.30, 43.46, { 12229, 13947, 13948, 13949 } },
		{ "Zorbin Fandazzle", "Both", 1444, 44.81, 43.42, { 19027 } },
		{ "Balai Lok'Wein", "Horde", 1445, 36.49, 30.36, { 16084, 16112, 16113 } },
		{ "Ghok'kah", "Horde", 1445, 35.15, 30.83, { 4355 } },
		{ "Helenia Olden", "Alliance", 1445, 66.44, 51.46, { 5789, 12228, 12233, 12239 } },
		{ "Ogg'marr", "Horde", 1445, 36.70, 30.97, { 12228, 12232, 12239, 20075 } },
		{ "Alchemist Pestlezugg", "Both", 1446, 50.89, 26.96, { 6057, 9303, 9304, 9305, 12958 } },
		{ "Blizrik Buckshot", "Both", 1446, 50.74, 27.53, { 18650 } },
		{ "Dirge Quikcleave", "Both", 1446, 52.63, 28.11, { 18046 } },
		{ "Gikkix", "Both", 1446, 66.64, 22.08, { 13939, 13942, 13945, 13946 } },
		{ "Innkeeper Fizzgrimble", "Both", 1446, 52.51, 27.91, { 18046 } },
		{ "Jabbey", "Both", 1446, 67.01, 21.99, { 16767 } },
		{ "Krinkle Goodsteel", "Both", 1446, 51.46, 28.81, { 6047 } },
		{ "Vizzklick", "Both", 1446, 51.01, 27.36, { 7088, 21358 } },
		{ "Jubie Gadgetspring", "Both", 1447, 45.28, 90.95, { 10607 } },
		{ "Bale", "Horde", 1448, 34.75, 53.23, { 16110 } },
		{ "Malygen", "Alliance", 1448, 62.32, 25.64, { 16110 } },
		{ "Darnall", "Both", 1450, 51.47, 33.25, { 14469, 14472, 14488 } },
		{ "Lorelae Wintersong", "Both", 1450, 48.24, 40.14, { 14483, 16224, 16243 } },
		{ "Kania", "Both", 1451, 51.97, 39.70, { 6342, 20752, 20753, 20754, 20755, 20758, 22307, 22308 } },
		{ "Zannok Hidepiercer", "Both", 1451, 82.00, 17.74, { 15724, 15762 } },
		{ "Evie Whirlbrew", "Both", 1452, 60.75, 37.78, { 13480 } },
		{ "Himmik", "Both", 1452, 61.33, 39.16, { 16110 } },
		{ "Qia", "Both", 1452, 61.20, 37.21, { 14468, 14481, 14526, 16221 } },
		{ "Xizzer Fizzbolt", "Both", 1452, 60.80, 38.60, { 16046, 16047, 16050, 18652, 18656 } },
		{ "Alexandra Bolero", "Alliance", 1453, 53.14, 81.76, { 6274, 10325 } },
		{ "Catherine Leland", "Alliance", 1453, 55.09, 69.76, { 6325, 6330, 6368 } },
		{ "Darian Singh", "Alliance", 1453, 42.44, 76.93, { 18649 } },
		{ "Erika Tate", "Alliance", 1453, 78.53, 52.88, { 21099, 21219 } },
		{ "Jessara Cordell", "Alliance", 1453, 52.80, 74.26, { 6342, 20752, 20753, 20758, 22307 } },
		{ "Kaita Deepforge", "Alliance", 1453, 63.26, 37.74, { 12162 } },
		{ "Kendor Kabonka", "Alliance", 1453, 77.47, 52.69, { 728, 2697, 2698, 2699, 2700, 2701, 2889, 3678, 3679, 3680, 3681, 3682, 3683 } },
		{ "Maria Lumere", "Alliance", 1453, 55.89, 85.63, { 9301 } },
		{ "Borya", "Horde", 1454, 63.08, 51.45, { 5772, 6270, 6274, 10314, 10317 } },
		{ "Hagrus", "Horde", 1454, 45.99, 45.68, { 5640, 5643 } },
		{ "Kithas", "Horde", 1454, 53.88, 38.02, { 6342, 6346, 6349, 20752, 20753, 20758, 22307 } },
		{ "Kor'geld", "Horde", 1454, 56.05, 34.12, { 5642, 13478 } },
		{ "Shankys", "Horde", 1454, 69.99, 29.77, { 6368, 6369, 17062 } },
		{ "Sovik", "Horde", 1454, 75.49, 25.36, { 18647 } },
		{ "Sumi", "Horde", 1454, 82.60, 23.96, { 12162 } },
		{ "Tamar", "Horde", 1454, 63.05, 45.53, { 18731 } },
		{ "Xen'to", "Horde", 1454, 57.57, 52.90, { 21099, 21219 } },
		{ "Bombus Finespindle", "Alliance", 1455, 39.62, 34.49, { 18731 } },
		{ "Emrul Riknussun", "Alliance", 1455, 59.88, 37.37, { 21099, 21219 } },
		{ "Gearcutter Cogspinner", "Alliance", 1455, 67.84, 42.50, { 7560, 16041, 16042, 18649 } },
		{ "Outfitter Eric", "Alliance", 1455, 43.37, 29.31, { 10314, 10317, 10321, 10323, 10326 } },
		{ "Soolie Berryfizz", "Alliance", 1455, 66.23, 54.52, { 5642, 13478 } },
		{ "Tansy Puddlefizz", "Alliance", 1455, 48.18, 6.51, { 6326, 6328, 6369, 17062 } },
		{ "Tilli Thistlefuzz", "Alliance", 1455, 61.03, 44.00, { 6342, 6349, 20752, 20753, 20758, 22307 } },
		{ "Mahu", "Horde", 1456, 43.80, 45.12, { 5771, 5772, 10311, 10325 } },
		{ "Naal Mistrunner", "Horde", 1456, 50.99, 52.45, { 6328, 6330, 21099, 21219 } },
		{ "Nata Dawnstrider", "Horde", 1456, 44.99, 38.75, { 6342, 6349, 6377, 20752, 20753, 20758, 22307 } },
		{ "Sewa Mistrunner", "Horde", 1456, 55.79, 47.02, { 6325, 6330 } },
		{ "Elynna", "Alliance", 1457, 64.58, 21.58, { 6272, 6275, 10311 } },
		{ "Fyldan", "Alliance", 1457, 48.53, 21.60, { 21099, 21219 } },
		{ "Mythrin'dir", "Alliance", 1457, 60.96, 17.67, { 11223, 16217 } },
		{ "Saenorion", "Alliance", 1457, 63.69, 22.28, { 7451, 18949 } },
		{ "Ulthir", "Alliance", 1457, 55.84, 24.47, { 5642, 5643, 13477 } },
		{ "Vaean", "Alliance", 1457, 58.57, 14.72, { 6342, 20752, 20753, 20758, 22307 } },
		{ "Algernon", "Horde", 1458, 51.71, 74.67, { 9301, 13477 } },
		{ "Daniel Bartlett", "Horde", 1458, 64.05, 37.37, { 16217 } },
		{ "Joseph Moore", "Horde", 1458, 70.07, 58.44, { 18949 } },
		{ "Lizbeth Cromwell", "Horde", 1458, 81.04, 30.75, { 6325, 6328, 6369, 17062 } },
		{ "Millie Gregorian", "Horde", 1458, 70.59, 30.14, { 5772, 6275, 10321, 10323, 10326 } },
		{ "Ronald Burch", "Horde", 1458, 62.31, 43.09, { 6330, 6368, 21099, 21219 } },
		{ "Thaddeus Webb", "Horde", 1458, 62.38, 60.98, { 6342, 20752, 20753, 20758, 22307 } },
	},
}
