-- Dungeon quest catalog and pickup journeys. Quest IDs, NPC roles, and coordinates are public Forever facts.

local ADDON, ns = ...

ns.Dungeons = {}
local Dungeons = ns.Dungeons
local L = ns.L
local Compat = ns.Compat

local function playerFaction()
	local faction = Compat.Call(UnitFactionGroup, "player")
	return type(faction) == "string" and faction or ""
end

local function playerClass()
	local _, class = Compat.Call(UnitClass, "player")
	return type(class) == "string" and class:lower() or ""
end

local function matchesSide(side)
	if not side or side == "" or side == "Both" then
		return true
	end
	return playerFaction() == side
end

local function matchesClass(className)
	if not className or className == "" then
		return true
	end
	return playerClass() == className:lower()
end

local function playerRace()
	local race = Compat.PlayerRace and Compat.PlayerRace()
	return type(race) == "string" and race or ""
end

local function matchesRace(raceName)
	if not raceName or raceName == "" then
		return true
	end
	local wanted = raceName:lower():gsub("%s+", "")
	if wanted == "undead" then
		wanted = "scourge"
	end
	return playerRace() == wanted
end

local function questDone(questId)
	return ns.Quest:IsTurnedIn(questId)
end

local function questHeld(questId)
	return ns.Quest:IsOnQuest(questId)
end

local function questReady(questId)
	return ns.Quest:IsReadyToTurnIn(questId)
end

-- Pickup spots and chain steps. Notes stay original to Trailstone.
Dungeons.list = {
	{
		id = "rfc",
		name = "Ragefire Chasm",
		icon = "Interface\\Icons\\Spell_Fire_Fire",
		minLevel = 13,
		maxLevel = 18,
		side = "Horde",
		mapId = 1454,
		x = 52.60,
		y = 49.00,
		place = "Orgrimmar, Cleft of Shadow",
		quests = {
			{
				id = 5761, name = "Slaying the Beast", minLevel = 9, side = "Horde",
				start = { mapId = 1454, x = 49.60, y = 50.40, npc = "Neeru Fireblade" },
			},
			{
				id = 5725, name = "The Power to Destroy...", minLevel = 9, side = "Horde",
				start = { mapId = 1458, x = 56.20, y = 92.20, npc = "Varimathras" },
			},
			{
				id = 5723, name = "Testing an Enemy's Strength", minLevel = 9, side = "Horde",
				start = { mapId = 1456, x = 70.14, y = 29.52, npc = "Rahauro" },
			},
			{
				id = 5722, name = "Searching for the Lost Satchel", minLevel = 9, side = "Horde",
				linked = true,
				start = { mapId = 1456, x = 70.14, y = 29.52, npc = "Rahauro" },
			},
			{
				id = 5724, name = "Returning the Lost Satchel", minLevel = 9, side = "Horde",
				inside = true,
				linked = true,
				tip = "Maur Grimtotem's body inside Ragefire Chasm gives this.",
			},
			{
				id = 5728, name = "Hidden Enemies", minLevel = 9, side = "Horde",
				start = { mapId = 1454, x = 31.80, y = 37.80, npc = "Thrall" },
				chain = {
					{ id = 5726, name = "Hidden Enemies", mapId = 1454, x = 31.80, y = 37.80, npc = "Thrall", work = { mapId = 1411, x = 51.61, y = 10.15, also = { { x = 42.01, y = 26.57 } }, note = "Kill the Burning Blade in Skull Rock or Thunder Ridge until the lieutenant's insignia drops." } },
					{ id = 5727, name = "Hidden Enemies", mapId = 1454, x = 31.80, y = 37.80, npc = "Thrall", work = { mapId = 1454, x = 49.60, y = 50.40, action = "quest", speak = true, note = "Speak with Neeru Fireblade in the Cleft of Shadow." }, turnin = { mapId = 1454, x = 31.80, y = 37.80, npc = "Thrall" } },
				},
			},
		},
	},
	{
		id = "thanes",
		name = "Hall of Thanes",
		icon = "Interface\\Icons\\INV_Hammer_09",
		minLevel = 13,
		maxLevel = 18,
		side = "Alliance",
		mapId = 1455,
		x = 32.60,
		y = 48.60,
		place = "Ironforge, Old Ironforge",
		quests = {
			{
				id = 96403, name = "Important Heirlooms", minLevel = 10,
				start = { mapId = 1455, x = 32.60, y = 44.60, npc = "Thom Filch" },
			},
			{
				id = 96394, name = "The Restless Dead", minLevel = 10, side = "Alliance",
				start = { mapId = 1455, x = 33.60, y = 48.60, npc = "Afadra Dunwall" },
			},
			{
				id = 96393, name = "Old Ironforge Incursion", minLevel = 9, side = "Alliance",
				start = { mapId = 1426, x = 64.80, y = 58.40, npc = "Earthseer Farsen" },
				chain = {
					{
						id = 96391, name = "Underground Map",
						mapId = 1426, x = 77.64, y = 61.51, npc = "Dark Iron Map",
						drop = true,
						turnin = { mapId = 1426, x = 64.80, y = 58.40, npc = "Earthseer Farsen" },
						work = { mapId = 1426, x = 77.64, y = 61.51, note = "Loot the Dark Iron Map from the spies at Helm's Bed Lake." },
					},
				},
			},
			{
				id = 98423, name = "The Treaty of Understanding", minLevel = 9, side = "Alliance",
				drop = true,
				tip = "The treaty tablet sits in a vault past the last Hall of Thanes boss.",
			},
			{
				id = 96395, name = "An Ancient Grudge", minLevel = 10,
				inside = true,
				tip = "The Ghostly Attendant offers this inside the Hall of Thanes.",
			},
		},
	},
	{
		id = "lordaeron",
		name = "Ruins of Lordaeron",
		icon = "Interface\\Icons\\INV_Misc_Bone_HumanSkull_01",
		minLevel = 15,
		maxLevel = 20,
		mapId = 1420,
		x = 63.40,
		y = 67.40,
		place = "Tirisfal Glades, above Undercity",
		quests = {
			{
				id = 92422, name = "The Wrath of Rath'mael", minLevel = 15, side = "Horde",
				start = { mapId = 1420, x = 65.25, y = 60.20, npc = "Deathguard Kristof" },
				chain = {
					{ id = 356, name = "Rear Guard Patrol", mapId = 1420, x = 65.50, y = 60.20, npc = "Deathguard Linnea", work = { mapId = 1420, x = 76.00, y = 61.40, action = "kill", note = "Clear the Scourge around Balnir Farmstead." } },
					{ id = 99156, name = "Rear Guard Patrol", mapId = 1420, x = 65.50, y = 60.20, npc = "Deathguard Linnea", work = { mapId = 1420, x = 82.67, y = 44.69, note = "Find Riptear near Venomweb Vale with a group." } },
				},
			},
			{
				id = 92401, name = "A Frightened Request", minLevel = 15, side = "Horde",
				start = { mapId = 1421, x = 44.60, y = 42.80, npc = "Tabitha Heartweaver" },
			},
			{
				id = 92421, name = "Light's Justice", minLevel = 15, side = "Horde",
				start = { mapId = 1458, x = 57.80, y = 89.80, npc = "Morbin Lightbane" },
			},
			{
				id = 95216, name = "The New Plague", minLevel = 15, side = "Horde",
				start = { mapId = 1458, x = 46.60, y = 71.80, npc = "Theodore Griffs" },
				chain = {
					{ id = 447, name = "A Recipe For Death", mapId = 1421, x = 42.80, y = 40.80, npc = "Apothecary Renferrel", work = { mapId = 1421, x = 35.20, y = 9.60, names = "Skittering Blood, Grizzled Bear Heart", also = { { x = 37.68, y = 16.62, names = "Skittering Blood, Grizzled Bear Heart" } }, note = "Collect the bear hearts and spider blood in northern Silverpine." }, turnin = { mapId = 1458, x = 48.80, y = 69.30, npc = "Master Apothecary Faranell" } },
					{ id = 450, name = "A Recipe For Death", mapId = 1458, x = 48.80, y = 69.30, npc = "Master Apothecary Faranell", work = { mapId = 1421, x = 43.00, y = 73.00, note = "Loot Berard's journal from the inn in Pyrewood Village." }, turnin = { mapId = 1421, x = 42.80, y = 40.80, npc = "Apothecary Renferrel" } },
					{ id = 451, name = "A Recipe For Death", mapId = 1421, x = 42.80, y = 40.80, npc = "Apothecary Renferrel", work = { mapId = 1421, x = 70.50, y = 35.10, names = "Lake Skulker Moss, Hardened Tumor", also = { { x = 76.70, y = 23.41, names = "Lake Creeper Moss, Hardened Tumor" } }, note = "Take both kinds of moss and a hardened tumor from the creatures on the lake islands and shores." }, turnin = { mapId = 1458, x = 48.80, y = 69.30, npc = "Master Apothecary Faranell" } },
				},
			},
			{
				id = 97288, name = "Unending Torment", minLevel = 15, side = "Horde",
				drop = true,
				tip = "This starts from a drop off The Baron in King's Alley.",
			},
			{
				id = 95204, name = "Crest of Lordaeron", minLevel = 15, side = "Horde",
				drop = true,
				tip = "The crest is an item pickup inside the ruins.",
			},
			{
				id = 95189, name = "Crest of Lordaeron", minLevel = 15, side = "Alliance",
				drop = true,
				tip = "The crest is an item pickup inside the ruins.",
			},
			{
				id = 95250, name = "Abominable Creatures", minLevel = 15, side = "Alliance",
				inside = true,
				tip = "Captain Truman offers this at the dungeon entrance.",
			},
			{
				id = 95195, name = "Bloodied Insignia", minLevel = 15, side = "Alliance",
				drop = true,
				tip = "The insignia drops from undead inside the ruins.",
			},
			{
				id = 92415, name = "Remember That I Love You", minLevel = 15, side = "Alliance",
				drop = true,
				tip = "The keepsake sits near Rath'mael inside the ruins.",
			},
		},
	},
	{
		id = "wc",
		name = "Wailing Caverns",
		icon = "Interface\\Icons\\INV_Misc_Head_Dragon_Green",
		minLevel = 15,
		maxLevel = 25,
		mapId = 1413,
		x = 46.00,
		y = 36.40,
		place = "The Barrens, west of the Crossroads",
		quests = {
			{
				id = 962, name = "Serpentbloom", minLevel = 14, side = "Horde",
				start = { mapId = 1456, x = 22.81, y = 20.89, npc = "Apothecary Zamah" },
			},
			{
				id = 1491, name = "Smart Drinks", minLevel = 13,
				start = { mapId = 1413, x = 62.37, y = 37.62, npc = "Mebok Mizzyrix" },
				chain = {
					{ id = 865, name = "Raptor Horns", mapId = 1413, x = 62.37, y = 37.62, npc = "Mebok Mizzyrix", work = { mapId = 1413, x = 57.40, y = 52.00, note = "Collect raptor horns around the Raptor Grounds." } },
				},
			},
			{
				id = 959, name = "Trouble at the Docks", minLevel = 14,
				start = { mapId = 1413, x = 63.09, y = 37.61, npc = "Crane Operator Bigglefuzz" },
			},
			{
				id = 1486, name = "Deviate Hides", minLevel = 13,
				start = { mapId = 1413, x = 45.99, y = 35.66, npc = "Nalpak" },
			},
			{
				id = 1487, name = "Deviate Eradication", minLevel = 15,
				start = { mapId = 1413, x = 46.01, y = 35.74, npc = "Ebru" },
			},
			{
				id = 6981, name = "The Glowing Shard", minLevel = 15,
				drop = true,
				tip = "The shard drops from Mutanus after the Naralex event.",
			},
			{
				id = 914, name = "Leaders of the Fang", minLevel = 11, side = "Horde",
				start = { mapId = 1456, x = 75.65, y = 31.61, npc = "Nara Wildmane" },
				chain = {
					{ id = 886, name = "The Barrens Oases", mapId = 1456, x = 78.50, y = 28.60, npc = "Arch Druid Hamuul Runetotem", turnin = { mapId = 1413, x = 52.26, y = 31.93, npc = "Tonga Runetotem" } },
					{ id = 870, name = "The Forgotten Pools", mapId = 1413, x = 52.26, y = 31.93, npc = "Tonga Runetotem", work = { mapId = 1413, x = 45.00, y = 22.40, action = "quest", note = "Search the Forgotten Pools northwest of the Crossroads." } },
					{ id = 877, name = "The Stagnant Oasis", mapId = 1413, x = 52.26, y = 31.93, npc = "Tonga Runetotem", work = { mapId = 1413, x = 55.60, y = 42.70, action = "quest", note = "Place Tonga's seeds in the fissure of the Stagnant Oasis." } },
					{ id = 880, name = "Altered Beings", mapId = 1413, x = 52.26, y = 31.93, npc = "Tonga Runetotem", work = { mapId = 1413, x = 55.60, y = 42.70, also = { { x = 46.10, y = 38.85 } }, note = "Kill snapjaws at the Stagnant Oasis or the Lushwater Oasis for their altered shells." } },
					{ id = 1489, name = "Hamuul Runetotem", mapId = 1413, x = 52.26, y = 31.93, npc = "Tonga Runetotem", turnin = { mapId = 1456, x = 78.50, y = 28.60, npc = "Arch Druid Hamuul Runetotem" } },
					{ id = 1490, name = "Nara Wildmane", mapId = 1456, x = 78.50, y = 28.60, npc = "Arch Druid Hamuul Runetotem", turnin = { mapId = 1456, x = 75.65, y = 31.61, npc = "Nara Wildmane" } },
				},
			},
		},
	},
	{
		id = "deadmines",
		name = "The Deadmines",
		icon = "Interface\\Icons\\INV_Pick_02",
		minLevel = 18,
		maxLevel = 23,
		side = "Alliance",
		mapId = 1436,
		x = 42.50,
		y = 71.70,
		place = "Westfall, Moonbrook",
		quests = {
			{
				id = 168, name = "Collecting Memories", minLevel = 14, side = "Alliance",
				start = { mapId = 1453, x = 70.31, y = 40.82, npc = "Wilder Thistlenettle" },
			},
			{
				id = 167, name = "Oh Brother...", minLevel = 15, side = "Alliance",
				start = { mapId = 1453, x = 70.31, y = 40.82, npc = "Wilder Thistlenettle" },
			},
			{
				id = 2040, name = "Underground Assault", minLevel = 15, side = "Alliance",
				start = { mapId = 1453, x = 62.63, y = 34.11, npc = "Shoni the Shilent" },
			},
			{
				id = 214, name = "Red Silk Bandanas", minLevel = 14, side = "Alliance",
				start = { mapId = 1436, x = 56.67, y = 47.35, npc = "Scout Riell" },
				chain = {
					{ id = 65, name = "The Defias Brotherhood", mapId = 1436, x = 56.33, y = 47.52, npc = "Gryan Stoutmantle", turnin = { mapId = 1433, x = 21.39, y = 45.35, npc = "Wiley the Black" } },
					{ id = 132, name = "The Defias Brotherhood", mapId = 1433, x = 21.39, y = 45.35, npc = "Wiley the Black", turnin = { mapId = 1436, x = 56.33, y = 47.52, npc = "Gryan Stoutmantle" } },
					{ id = 135, name = "The Defias Brotherhood", mapId = 1436, x = 56.33, y = 47.52, npc = "Gryan Stoutmantle", turnin = { mapId = 1453, x = 78.31, y = 70.74, npc = "Master Mathias Shaw" } },
					{ id = 141, name = "The Defias Brotherhood", mapId = 1453, x = 78.31, y = 70.74, npc = "Master Mathias Shaw", turnin = { mapId = 1436, x = 56.33, y = 47.52, npc = "Gryan Stoutmantle" } },
					{ id = 142, name = "The Defias Brotherhood", mapId = 1436, x = 56.33, y = 47.52, npc = "Gryan Stoutmantle", work = { mapId = 1436, x = 45.10, y = 69.30, note = "Kill the Defias Messenger near Moonbrook and take his message." }, turnin = { mapId = 1436, x = 56.33, y = 47.52, npc = "Gryan Stoutmantle" } },
					{ id = 155, name = "The Defias Brotherhood", mapId = 1436, x = 55.60, y = 47.40, npc = "The Defias Traitor", work = { mapId = 1436, x = 43.00, y = 69.30, action = "quest", note = "Escort the Defias traitor through Moonbrook." }, turnin = { mapId = 1436, x = 56.33, y = 47.52, npc = "Gryan Stoutmantle" } },
				},
			},
			{
				id = 166, name = "The Defias Brotherhood", minLevel = 14, side = "Alliance",
				start = { mapId = 1436, x = 56.33, y = 47.52, npc = "Gryan Stoutmantle" },
				chain = {
					{ id = 65, name = "The Defias Brotherhood", mapId = 1436, x = 56.33, y = 47.52, npc = "Gryan Stoutmantle", turnin = { mapId = 1433, x = 21.39, y = 45.35, npc = "Wiley the Black" } },
					{ id = 132, name = "The Defias Brotherhood", mapId = 1433, x = 21.39, y = 45.35, npc = "Wiley the Black", turnin = { mapId = 1436, x = 56.33, y = 47.52, npc = "Gryan Stoutmantle" } },
					{ id = 135, name = "The Defias Brotherhood", mapId = 1436, x = 56.33, y = 47.52, npc = "Gryan Stoutmantle", turnin = { mapId = 1453, x = 78.31, y = 70.74, npc = "Master Mathias Shaw" } },
					{ id = 141, name = "The Defias Brotherhood", mapId = 1453, x = 78.31, y = 70.74, npc = "Master Mathias Shaw", turnin = { mapId = 1436, x = 56.33, y = 47.52, npc = "Gryan Stoutmantle" } },
					{ id = 142, name = "The Defias Brotherhood", mapId = 1436, x = 56.33, y = 47.52, npc = "Gryan Stoutmantle", work = { mapId = 1436, x = 45.10, y = 69.30, note = "Kill the Defias Messenger near Moonbrook and take his message." }, turnin = { mapId = 1436, x = 56.33, y = 47.52, npc = "Gryan Stoutmantle" } },
					{ id = 155, name = "The Defias Brotherhood", mapId = 1436, x = 55.60, y = 47.40, npc = "The Defias Traitor", work = { mapId = 1436, x = 43.00, y = 69.30, action = "quest", note = "Escort the Defias traitor through Moonbrook." }, turnin = { mapId = 1436, x = 56.33, y = 47.52, npc = "Gryan Stoutmantle" } },
				},
			},
			{
				id = 92753, name = "Destruction in Deadmines", minLevel = 9, side = "Alliance",
				start = { mapId = 1436, x = 52.60, y = 53.20, npc = "Alba Fairmoon" },
				chain = {
					{ id = 92742, name = "Testing the Wells", mapId = 1436, x = 52.60, y = 53.20, npc = "Alba Fairmoon", work = { mapId = 1436, x = 46.08, y = 38.14, names = "Molsen Farm Water Sample", also = { { x = 56.62, y = 18.69, names = "Jansen Stead Water Sample" } }, note = "Fill a water sample at the wells of the Molsen Farm and the Jansen Stead." } },
				},
			},
			{
				id = 373, name = "The Unsent Letter", minLevel = 16, side = "Alliance",
				drop = true,
				linked = true,
				tip = "VanCleef drops the letter. It opens the Stockade chain later.",
			},
			{
				id = 95036, name = "A Moon-Kissed Blade", minLevel = 20, side = "Horde", class = "paladin", race = "Scourge",
				start = { mapId = 1421, x = 43.40, y = 41.00, npc = "Lumina Windsinger" },
			},
		},
	},
	{
		id = "sfk",
		name = "Shadowfang Keep",
		icon = "Interface\\Icons\\INV_Misc_Head_Scourge_01",
		minLevel = 22,
		maxLevel = 30,
		mapId = 1421,
		x = 44.80,
		y = 67.80,
		place = "Silverpine Forest, south of the Sepulcher",
		quests = {
			{
				id = 1013, name = "The Book of Ur", minLevel = 16, side = "Horde",
				start = { mapId = 1458, x = 53.00, y = 54.00, npc = "Keeper Bel'dugur" },
			},
			{
				id = 1098, name = "Deathstalkers in Shadowfang", minLevel = 18, side = "Horde",
				start = { mapId = 1421, x = 43.40, y = 40.90, npc = "High Executor Hadrec" },
			},
			{
				id = 1014, name = "Arugal Must Die", minLevel = 18, side = "Horde",
				start = { mapId = 1421, x = 44.20, y = 39.80, npc = "Dalar Dawnweaver" },
			},
			{
				id = 1740, name = "The Orb of Soran'ruk", minLevel = 20, class = "warlock",
				start = { mapId = 1413, x = 49.31, y = 57.21, npc = "Doan Karhan" },
			},
			{
				id = 1654, name = "The Test of Righteousness", minLevel = 20, side = "Alliance", class = "paladin",
				start = { mapId = 1426, x = 52.49, y = 36.92, npc = "Jordan Stilwell" },
			},
		},
	},
	{
		id = "bfd",
		name = "Blackfathom Deeps",
		icon = "Interface\\Icons\\Spell_Nature_Acid_01",
		minLevel = 24,
		maxLevel = 32,
		mapId = 1440,
		x = 14.50,
		y = 14.20,
		place = "Ashenvale, Zoram Strand",
		quests = {
			{
				id = 6563, name = "The Essence of Aku'Mai", minLevel = 17, side = "Horde",
				start = { mapId = 1440, x = 11.60, y = 34.30, npc = "Je'neu Sancrea" },
			},
			{
				id = 6921, name = "Amongst the Ruins", minLevel = 21, side = "Horde",
				start = { mapId = 1440, x = 11.60, y = 34.30, npc = "Je'neu Sancrea" },
			},
			{
				id = 6561, name = "Blackfathom Villainy", minLevel = 18, side = "Horde",
				inside = true,
				tip = "Argent Guard Thaelrid offers this inside Blackfathom Deeps.",
			},
			{
				id = 6565, name = "Allegiance to the Old Gods", minLevel = 17, side = "Horde",
				start = { mapId = 1440, x = 11.60, y = 34.30, npc = "Je'neu Sancrea" },
				chain = {
					{ id = 6564, name = "Allegiance to the Old Gods", mapId = 1440, x = 13.55, y = 12.06, npc = "Damp Note", drop = true, turnin = { mapId = 1440, x = 11.56, y = 34.29, npc = "Je'neu Sancrea" }, work = { mapId = 1440, x = 13.55, y = 12.06, note = "Kill tide priestesses outside Blackfathom Deeps until the Damp Note drops, then use it." } },
				},
				tip = "Bring Je'neu the damp note from a tide priestess first.",
			},
			{
				id = 971, name = "Knowledge in the Deeps", minLevel = 18, side = "Alliance",
				start = { mapId = 1455, x = 50.20, y = 5.70, npc = "Gerrig Bonegrip" },
			},
			{
				id = 1275, name = "Researching the Corruption", minLevel = 18, side = "Alliance",
				start = { mapId = 1439, x = 38.20, y = 43.00, npc = "Gershala Nightwhisper" },
			},
			{
				id = 1199, name = "Twilight Falls", minLevel = 20, side = "Alliance",
				start = { mapId = 1457, x = 55.40, y = 24.30, npc = "Argent Guard Manados" },
			},
			{
				id = 1198, name = "In Search of Thaelrid", minLevel = 18, side = "Alliance",
				linked = true,
				start = { mapId = 1457, x = 55.40, y = 24.30, npc = "Dawnwatcher Shaedlass" },
				tip = "Turn this in to Argent Guard Thaelrid inside Blackfathom Deeps.",
			},
			{
				id = 1200, name = "Blackfathom Villainy", minLevel = 18, side = "Alliance",
				inside = true,
				tip = "Argent Guard Thaelrid offers this inside. In Search of Thaelrid is the outdoor lead-in.",
				chain = {
					{ id = 1198, name = "In Search of Thaelrid", mapId = 1457, x = 55.40, y = 24.30, npc = "Dawnwatcher Shaedlass", work = { mapId = 1440, x = 14.20, y = 14.00, note = "Find Argent Guard Thaelrid inside Blackfathom Deeps and turn in In Search of Thaelrid." }, turnin = { mapId = 1440, x = 14.20, y = 14.00, npc = "Argent Guard Thaelrid" } },
				},
			},
			{
				id = 1740, name = "The Orb of Soran'ruk", minLevel = 20, class = "warlock",
				start = { mapId = 1413, x = 49.31, y = 57.21, npc = "Doan Karhan" },
			},
		},
	},
	{
		id = "stockade",
		name = "The Stockade",
		icon = "Interface\\Icons\\INV_Misc_Key_03",
		minLevel = 22,
		maxLevel = 30,
		side = "Alliance",
		mapId = 1453,
		x = 52.40,
		y = 70.00,
		place = "Stormwind, the Stockade",
		quests = {
			{
				id = 387, name = "Quell the Uprising", minLevel = 22, side = "Alliance",
				start = { mapId = 1453, x = 51.49, y = 69.38, npc = "Warden Thelwater" },
			},
			{
				id = 388, name = "The Color of Blood", minLevel = 22, side = "Alliance",
				start = { mapId = 1453, x = 76.42, y = 63.67, npc = "Nikova Raskol" },
			},
			{
				id = 377, name = "Crime and Punishment", minLevel = 22, side = "Alliance",
				start = { mapId = 1431, x = 72.00, y = 47.80, npc = "Councilman Millstipe" },
			},
			{
				id = 386, name = "What Comes Around...", minLevel = 22, side = "Alliance",
				start = { mapId = 1433, x = 21.30, y = 46.60, npc = "Guard Berton" },
			},
			{
				id = 378, name = "The Fury Runs Deep", minLevel = 22, side = "Alliance",
				start = { mapId = 1437, x = 49.70, y = 18.30, npc = "Motley Garmason" },
				chain = {
					{ id = 303, name = "The Dark Iron War", mapId = 1437, x = 49.70, y = 18.30, npc = "Motley Garmason", work = { mapId = 1437, x = 48.00, y = 18.00, also = { { x = 60.45, y = 24.86 } }, action = "kill", note = "Kill the Dark Iron dwarves in and around Dun Modr." } },
				},
			},
			{
				id = 391, name = "The Stockade Riots", minLevel = 16, side = "Alliance",
				start = { mapId = 1453, x = 51.49, y = 69.38, npc = "Warden Thelwater" },
				chain = {
					{ id = 373, name = "The Unsent Letter", mapId = 1436, x = 42.50, y = 71.70, npc = "An Unsent Letter", drop = true, turnin = { mapId = 1453, x = 57.74, y = 47.86, npc = "Baros Alexston" }, work = { mapId = 1436, x = 42.50, y = 71.70, note = "The letter drops from VanCleef in the Deadmines. Take it to Baros Alexston in Stormwind." } },
					{ id = 389, name = "Bazil Thredd", mapId = 1453, x = 57.74, y = 47.86, npc = "Baros Alexston", turnin = { mapId = 1453, x = 51.49, y = 69.38, npc = "Warden Thelwater" } },
				},
			},
		},
	},
}

-- Who starts each dungeon quest, for the portrait.
Dungeons.givers = {
	[17] = 1470, [166] = 234, [167] = 656, [168] = 656, [214] = 820, [377] = 270, [378] = 1074, [386] = 859,
	[387] = 1719, [388] = 1721, [391] = 1719, [483] = 2078, [704] = 1344, [709] = 2785, [914] = 5770, [959] = 3665,
	[962] = 3419, [971] = 2786, [1013] = 2934, [1014] = 1938, [1048] = 2425, [1049] = 3978, [1050] = 3979, [1051] = 3981,
	[1053] = 3980, [1098] = 1952, [1101] = 4048, [1102] = 4451, [1109] = 2055, [1113] = 2055, [1139] = 2918, [1142] = 4510,
	[1144] = 4508, [1160] = 4488, [1198] = 4786, [1199] = 4784, [1200] = 4787, [1221] = 3446, [1275] = 8997, [1360] = 6294,
	[1445] = 1443, [1446] = 5598, [1475] = 5384, [1486] = 5767, [1487] = 5768, [1491] = 3446, [1654] = 6181, [1740] = 6247,
	[1951] = 6548, [1956] = 6546, [2040] = 6579, [2202] = 6868, [2240] = 6906, [2283] = 6986, [2342] = 5651, [2398] = 1356,
	[2418] = 2817, [2541] = 7317, [2561] = 7317, [2768] = 7407, [2770] = 4453, [2841] = 3412, [2843] = 7853, [2846] = 6546,
	[2865] = 7876, [2904] = 7850, [2922] = 7944, [2924] = 6169, [2926] = 1268, [2928] = 6579, [2929] = 7937, [2930] = 7950,
	[2936] = 3188, [2962] = 1268, [2991] = 8022, [3042] = 7804, [3341] = 2308, [3446] = 7771, [3447] = 7771, [3523] = 8516,
	[3525] = 8516, [3527] = 8579, [3528] = 8579, [3636] = 1284, [3801] = 8888, [3907] = 9084, [3981] = 9081, [4003] = 4949,
	[4024] = 9459, [4123] = 9536, [4126] = 1267, [4132] = 9077, [4134] = 9078, [4136] = 9544, [4201] = 9500, [4241] = 9560,
	[4263] = 9561, [4286] = 9177, [4322] = 9023, [4341] = 2784, [4701] = 9562, [4724] = 9081, [4729] = 10260, [4735] = 10267,
	[4742] = 10299, [4764] = 9565, [4768] = 9078, [4771] = 11035, [4788] = 10460, [4862] = 10260, [4866] = 9563, [4867] = 10799,
	[4903] = 9077, [4974] = 4949, [4981] = 9080, [5081] = 9560, [5102] = 9560, [5122] = 10917, [5125] = 10917, [5160] = 10740,
	[5212] = 11035, [5213] = 11035, [5214] = 11033, [5243] = 11036, [5251] = 11039, [5263] = 11039, [5282] = 11140, [5341] = 11022,
	[5343] = 11023, [5382] = 11216, [5384] = 11216, [5463] = 11036, [5466] = 11286, [5518] = 14338, [5525] = 14338, [5526] = 11801,
	[5528] = 14322, [5529] = 11035, [5722] = 11833, [5723] = 11833, [5724] = 11834, [5725] = 2425, [5728] = 4949, [5761] = 3216,
	[5848] = 11936, [6163] = 11878, [6521] = 2425, [6561] = 4787, [6563] = 12736, [6565] = 12736, [6626] = 12866, [6921] = 12736,
	[7028] = 13656, [7029] = 11823, [7041] = 11715, [7044] = 13697, [7046] = 13716, [7064] = 13699, [7065] = 13698, [7066] = 12238,
	[7067] = 13717, [7068] = 7311, [7070] = 4967, [7441] = 14355, [7461] = 14358, [7463] = 14368, [7481] = 14373, [7482] = 14374,
	[7488] = 7877, [7489] = 7776, [7703] = 14325, [8945] = 16016, [92065] = 236573, [92066] = 249853, [92067] = 249717, [92069] = 8405,
	[92343] = 5770, [92344] = 4217, [92401] = 250686, [92421] = 266484, [92422] = 251001, [92456] = 5502, [92457] = 269127, [92458] = 269127,
	[92489] = 5694, [92753] = 253092, [93404] = 254674, [94968] = 256418, [94972] = 256710, [94975] = 258570, [94982] = 257558, [94983] = 258023,
	[94984] = 257591, [95036] = 259620, [95216] = 11835, [95262] = 260271, [95309] = 260383, [95646] = 1244, [95647] = 1480, [95682] = 13155,
	[95697] = 3368, [95772] = 956, [95775] = 2519, [95776] = 2464, [95787] = 2277, [95788] = 2277, [95789] = 773, [95791] = 773,
	[95795] = 262465, [95924] = 8256, [95925] = 8256, [95926] = 2055, [95928] = 263445, [96332] = 260383, [96334] = 260383, [96335] = 264770,
	[96381] = 260271, [96393] = 264936, [96394] = 264943, [96395] = 265002, [96403] = 265003, [96770] = 20735, [96771] = 268425, [96772] = 20735,
	[96773] = 20735, [96774] = 264074, [96775] = 264074, [96776] = 268557, [96800] = 264265, [96984] = 269127, [96986] = 2278, [96987] = 268743,
	[96988] = 11044, [97049] = 10136, [97130] = 31439, [97173] = 31439, [97196] = 264078, [97198] = 259118, [97327] = 235903, [98815] = 2094,
	[99053] = 275744,
	[95250] = 265701,
}

-- Original Trailstone notes for the dungeon side panel.
Dungeons.notes = {
	[5761] = { about = "Neeru wants Taragaman the Hungerer dead in Ragefire Chasm. Bring the heart back to the Cleft of Shadow." },
	[5725] = { about = "Varimathras in the Undercity asks you to break the Searing Blade inside Ragefire Chasm." },
	[5723] = { about = "Rahauro in Thunder Bluff sends you into Ragefire Chasm to test yourself against the cult there." },
	[5722] = { about = "Rahauro wants Maur Grimtotem's satchel from Ragefire Chasm. This opens the return trip." },
	[5724] = { about = "Find Maur Grimtotem's body inside Ragefire Chasm, then take the satchel back to Rahauro in Thunder Bluff." },
	[5728] = { about = "Thrall wants the Burning Blade threat in Orgrimmar finished. Hidden Enemies is the last step of that chain." },
	[96403] = { about = "Thom Filch in Old Ironforge wants dwarven heirlooms gathered from the Hall of Thanes." },
	[96394] = { about = "Afadra Dunwall asks you to quiet the restless dead inside the Hall of Thanes." },
	[96393] = { about = "Earthseer Farsen in Dun Morogh wants the Dark Iron push in Old Ironforge broken. Finish Underground Map first." },
	[98423] = { about = "The treaty tablet sits in a vault past the last Hall of Thanes boss. Loot it, then take it to Ironforge." },
	[96395] = { npc = "Ghostly Attendant", about = "The Ghostly Attendant inside the Hall of Thanes asks you to settle an old Anvilmar grudge." },
	[92422] = { about = "Deathguard Kristof southeast of Brill wants Rath'mael killed in the Ruins of Lordaeron. Finish the Rear Guard Patrol chain first." },
	[92401] = { about = "Tabitha Heartweaver in Silverpine asks for help tied to the Ruins of Lordaeron." },
	[92421] = { about = "Morbin Lightbane in the Undercity sends you into the Ruins of Lordaeron on Light's Justice." },
	[95216] = { about = "Theodore Griffs in the Undercity wants the new plague work finished. The Recipe for Death chain comes first." },
	[97288] = { about = "Unending Torment starts from a drop off The Baron in King's Alley inside the ruins." },
	[95204] = { about = "The Horde crest is an item pickup inside the Ruins of Lordaeron." },
	[95189] = { about = "The Alliance crest is an item pickup inside the Ruins of Lordaeron." },
	[95250] = { npc = "Captain Truman", about = "Captain Truman at the ruins entrance asks you to cut down the abominations inside." },
	[95195] = { about = "The bloodied insignia drops from undead inside the Ruins of Lordaeron." },
	[92415] = { about = "The keepsake sits near Rath'mael inside the ruins. Loot it, then turn the quest in." },
	[962] = { about = "Apothecary Zamah in Thunder Bluff wants serpentbloom from the Wailing Caverns." },
	[1491] = { about = "Mebok Mizzyrix in Ratchet wants six Wailing Essences from the ectoplasms. Raptor Horns comes first." },
	[959] = { about = "Crane Operator Bigglefuzz at Ratchet wants the Venture Co. trouble in the Wailing Caverns stopped." },
	[1486] = { about = "Nalpak in the small cave above the entrance wants deviate hides from the mutated beasts inside." },
	[1487] = { about = "Ebru in the small cave above the entrance wants four kinds of deviate creatures killed, seven of each." },
	[6981] = { about = "The glowing shard drops from Mutanus after the Naralex event. Take it to Falla Sagewind, on top of the mountain above." },
	[914] = { about = "Nara Wildmane in Thunder Bluff wants the Fang leaders killed. The Barrens oases chain comes first." },
	[168] = { about = "Wilder Thistlenettle in Stormwind wants miners' gear recovered from the Deadmines." },
	[167] = { about = "Wilder Thistlenettle wants news of his brother inside the Deadmines." },
	[2040] = { about = "Shoni the Shilent in Stormwind wants the gnomish silent gear taken into the Deadmines." },
	[214] = { about = "Scout Riell in Westfall wants red silk bandanas from the Defias. The Brotherhood chain comes first." },
	[166] = { about = "Gryan Stoutmantle in Sentinel Hill wants VanCleef stopped. Finish the Defias Brotherhood chain first." },
	[92753] = { about = "Alba Fairmoon in Westfall wants the Deadmines forge broken. Finish her earlier well work first." },
	[373] = { about = "VanCleef drops the unsent letter. It opens the Stockade chain later in Stormwind." },
	[95036] = { about = "Lumina Windsinger in the Sepulcher crypt needs Whitestone Oak Lumber from the goblins in the Deadmines for the paladin blade." },
	[1013] = { about = "Keeper Bel'dugur in the Undercity wants the Book of Ur from Shadowfang Keep." },
	[1098] = { about = "High Executor Hadrec at the Sepulcher wants the deathstalkers' work finished inside Shadowfang Keep." },
	[1014] = { about = "Dalar Dawnweaver at the Sepulcher wants Arugal killed in Shadowfang Keep." },
	[1740] = { about = "Doan Karhan in the Barrens wants the Orb of Soran'ruk. Pieces of it sit in Shadowfang Keep and Blackfathom Deeps." },
	[1654] = { about = "Jordan Stilwell outside Ironforge needs his smithing hammer from the Shadowfang Keep stables. The Tome of Valor chain comes first." },
	[6563] = { about = "Je'neu Sancrea at Zoram Strand wants the essence of Aku'Mai from Blackfathom Deeps." },
	[6921] = { about = "Je'neu Sancrea wants the ruined fathom stone work finished inside Blackfathom Deeps." },
	[6561] = { npc = "Argent Guard Thaelrid", about = "Argent Guard Thaelrid inside Blackfathom Deeps asks Horde adventurers to stop the twilight work." },
	[6565] = { about = "Je'neu Sancrea at Zoram Strand wants Lorgus Jett killed inside Blackfathom Deeps. Bring him the damp note from a tide priestess first." },
	[971] = { about = "Gerrig Bonegrip in Ironforge wants Lorgalis manuscript pages from Blackfathom Deeps." },
	[1275] = { about = "Gershala Nightwhisper in Auberdine wants the corrupted brain stems from Blackfathom Deeps." },
	[1199] = { about = "Argent Guard Manados in Darnassus wants the twilight disciples in Blackfathom Deeps stopped." },
	[1198] = { about = "Dawnwatcher Shaedlass in Darnassus asks you to find Argent Guard Thaelrid inside Blackfathom Deeps." },
	[1200] = { npc = "Argent Guard Thaelrid", about = "Argent Guard Thaelrid inside Blackfathom Deeps asks Alliance adventurers to stop the twilight work. In Search of Thaelrid is the outdoor lead-in." },
	[387] = { about = "Warden Thelwater at the Stockade wants the prison uprising put down." },
	[388] = { about = "Nikova Raskol in Stormwind wants the colored bandanas from the Stockade prisoners." },
	[377] = { about = "Councilman Millstipe in Darkshire wants the Duskwood criminals held in the Stockade dealt with." },
	[386] = { about = "Guard Berton in Lakeshire wants Targorr the Dread brought down in the Stockade." },
	[378] = { about = "Motley Garmason at Dun Modr wants Kam Deepfury killed in the Stockade. Finish The Dark Iron War first." },
	[391] = { about = "Warden Thelwater wants the Stockade riots ended. The Unsent Letter and Bazil Thredd come first." },
}

-- Public Forever reward facts. Live quest APIs still win when they return items.
Dungeons.rewards = {
	[5761] = { money = 800 },
	[5725] = { choices = { 15449, 15450, 15451 }, rep = { { "Undercity", 150 } } },
	[5723] = { money = 700, rep = { { "Thunder Bluff", 100 } } },
	[5722] = {},
	[5724] = { choices = { 15452, 15453, 270003 }, rep = { { "Thunder Bluff", 150 } } },
	[5728] = { money = 800, rep = { { "Orgrimmar", 100 } } },
	[96403] = { money = 700, choices = { 279898, 280096 }, rep = { { "Gadgetzan", 100 } } },
	[96394] = { money = 700, choices = { 279897, 280095 }, rep = { { "Ironforge", 100 } } },
	[96393] = { money = 800, choices = { 279894, 279895, 279896 }, rep = { { "Ironforge", 100 }, { "Gnomeregan Exiles", 100 } } },
	[98423] = { money = 1600, rep = { { "Ironforge", 100 }, { "Gnomeregan Exiles", 100 } } },
	[96395] = { choices = { 279899, 279900 } },
	[92422] = { choices = { 251533, 251534 }, rep = { { "Undercity", 150 } } },
	[92401] = { choices = { 251485, 251486 }, rep = { { "Undercity", 150 } } },
	[92421] = { money = 4500, choices = { 279874, 279875 }, rep = { { "Undercity", 150 } } },
	[95216] = { choices = { 279876, 279877 } },
	[97288] = {},
	[95204] = { choices = { 280567 } },
	[95189] = { choices = { 280567 } },
	[95250] = { choices = { 279864, 279865, 279867 } },
	[95195] = { money = 4500, choices = { 279868, 279869 } },
	[92415] = { rep = { { "Undercity", 150 } } },
	[962] = { money = 2000, choices = { 270008, 270009 }, items = { 10919 }, rep = { { "Undercity", 150 } } },
	[1491] = { money = 1000, rep = { { "Ratchet", 100 } } },
	[959] = { money = 1000, rep = { { "Ratchet", 100 } } },
	[1486] = { money = 1800, items = { 6480 } },
	[1487] = { money = 2500, choices = { 6476, 8071, 6481 } },
	[6981] = {},
	[914] = { choices = { 6505, 6504, 270018 }, rep = { { "Thunder Bluff", 150 } } },
	[168] = { choices = { 2037, 2036, 270007 }, rep = { { "Ironforge", 100 } } },
	[167] = { choices = { 1893, 270012, 270013 }, rep = { { "Ironforge", 100 } } },
	[2040] = { choices = { 7606, 7607, 270015, 270016 }, rep = { { "Stormwind", 100 }, { "Gnomeregan Exiles", 100 } } },
	[214] = { choices = { 2074, 2089, 6094, 270005 }, rep = { { "Stormwind", 100 } } },
	[166] = { choices = { 6087, 2041, 2042 }, rep = { { "Stormwind", 200 } } },
	[92753] = { money = 1000, rep = { { "Stormwind", 100 } } },
	[373] = { money = 700, rep = { { "Stormwind", 50 } } },
	[1013] = { choices = { 6335, 4534, 270030 }, rep = { { "Undercity", 100 } } },
	[1098] = { money = 1800, choices = { 3324, 270023, 270024 }, rep = { { "Undercity", 100 } } },
	[1014] = { items = { 6414 }, rep = { { "Undercity", 200 } } },
	[1740] = { choices = { 6898, 15109 } },
	[6563] = { money = 1400, rep = { { "Darkspear Trolls", 100 }, { "Earthen Ring", 150 } } },
	[6921] = { money = 4500, rep = { { "Darkspear Trolls", 150 }, { "Earthen Ring", 150 } } },
	[6561] = { money = 6500, choices = { 7001, 7002, 270031, 270032 }, rep = { { "Thunder Bluff", 200 }, { "Argent Dawn", 200 } } },
	[6565] = { money = 4000, choices = { 17694, 17695 }, rep = { { "Darkspear Trolls", 150 }, { "Earthen Ring", 150 } } },
	[971] = { items = { 6743 }, rep = { { "Ironforge", 50 } } },
	[1275] = { money = 3500, choices = { 7003, 7004, 270021 }, rep = { { "Darnassus", 150 } } },
	[1199] = { choices = { 6998, 7000 }, items = { 270025 }, rep = { { "Darnassus", 150 }, { "Argent Dawn", 150 } } },
	[1198] = { rep = { { "Darnassus", 150 }, { "Argent Dawn", 150 } } },
	[1200] = { money = 6500, choices = { 7001, 7002, 270031, 270032 }, rep = { { "Darnassus", 200 }, { "Argent Dawn", 200 } } },
	[387] = { money = 4000, rep = { { "Stormwind", 150 } } },
	[388] = { money = 4000, rep = { { "Stormwind", 150 } } },
	[377] = { choices = { 2906, 270029 }, rep = { { "Stormwind", 100 } } },
	[386] = { choices = { 3400, 1317, 270027 }, rep = { { "Stormwind", 100 } } },
	[378] = { choices = { 3562, 1264, 270036 }, rep = { { "Ironforge", 150 } } },
	[391] = { money = 2500, rep = { { "Stormwind", 100 } } },
}

-- Another language: the list says names and places its way.
function Dungeons:Translate()
	for i = 1, #self.list do
		local dungeon = self.list[i]
		dungeon.name = ns:Say(dungeon.name)
		dungeon.place = ns:Say(dungeon.place)
	end
end

function Dungeons:Note(quest)
	return quest and self.notes[quest.id] or nil
end

-- The creature to show for a quest. Items, posters, and machines have none.
function Dungeons:Giver(quest)
	return quest and self.givers[quest.id] or nil
end

function Dungeons:RewardFacts(questId)
	return questId and self.rewards[questId] or nil
end

function Dungeons:GiverName(quest)
	if quest and quest.start and quest.start.npc then
		return quest.start.npc
	end
	local note = self:Note(quest)
	if note and note.npc then
		return note.npc
	end
	if quest and quest.inside then
		return L["Pick up inside the dungeon"]
	end
	if quest and quest.drop then
		return L["Starts from a drop"]
	end
	return L["Quest giver"]
end

function Dungeons:DungeonForQuest(quest)
	if not quest then
		return nil
	end
	for i = 1, #self.list do
		local dungeon = self.list[i]
		for q = 1, #(dungeon.quests or {}) do
			if dungeon.quests[q] == quest or dungeon.quests[q].id == quest.id then
				return dungeon
			end
		end
	end
	return nil
end

function Dungeons:QuestPlace(quest, dungeon)
	if not quest then
		return nil
	end
	dungeon = dungeon or self:DungeonForQuest(quest)
	local start = quest.start
	if start and start.mapId then
		local zone = Compat.MapName and Compat.MapName(start.mapId)
		if zone and start.x and start.y then
			return ("%s  %.1f, %.1f"):format(zone, start.x, start.y)
		end
		return zone
	end
	if quest.drop or quest.inside then
		if dungeon and dungeon.name and dungeon.place and dungeon.place ~= dungeon.name then
			return dungeon.name .. "  ·  " .. dungeon.place
		end
		return dungeon and (dungeon.place or dungeon.name) or nil
	end
	return dungeon and dungeon.place or nil
end

function Dungeons:GiverLine(quest, dungeon)
	local name = self:GiverName(quest)
	local place = self:QuestPlace(quest, dungeon)
	if place and place ~= "" then
		return name .. "  ·  " .. place
	end
	return name
end

function Dungeons:QuestIcon(quest)
	local status = self:QuestStatus(quest)
	if status == "done" then
		return "Interface\\Buttons\\UI-CheckBox-Check"
	end
	if status == "log" then
		return "Interface\\GossipFrame\\ActiveQuestIcon"
	end
	if quest and quest.drop then
		return "Interface\\Icons\\INV_Misc_Bag_10"
	end
	return "Interface\\GossipFrame\\AvailableQuestIcon"
end

function Dungeons:DungeonIcon(dungeon)
	return dungeon and dungeon.icon or "Interface\\Icons\\INV_Misc_Map_01"
end

local dungeonAlias = {
	dm = "dme",
	strat = "stratlive",
	maraudon = "marawicked",
}

function Dungeons:ById(id)
	id = dungeonAlias[id] or id
	for i = 1, #self.list do
		if self.list[i].id == id then
			return self.list[i]
		end
	end
	return nil
end

function Dungeons:QuestVisible(quest)
	if not quest then
		return false
	end
	if not matchesSide(quest.side) then
		return false
	end
	if not matchesClass(quest.class) then
		return false
	end
	if not matchesRace(quest.race) then
		return false
	end
	return true
end

function Dungeons:DungeonVisible(dungeon)
	return dungeon ~= nil
end

function Dungeons:VisibleQuests(dungeon)
	local list = {}
	if not dungeon then
		return list
	end
	for i = 1, #dungeon.quests do
		local quest = dungeon.quests[i]
		if self:QuestVisible(quest) then
			list[#list + 1] = quest
		end
	end
	return list
end

-- Quests still to do for a dungeon at this level, and how many of them are held.
function Dungeons:Count(dungeon)
	local left, held = 0, 0
	local level = ns:PlayerLevel()
	local quests = self:VisibleQuests(dungeon)
	for i = 1, #quests do
		local quest = quests[i]
		if questHeld(quest.id) then
			left, held = left + 1, held + 1
		elseif not ns.Quest:IsDone(quest.id) and level >= (quest.minLevel or 1) then
			left = left + 1
		end
	end
	return left, held
end

-- Every quest this character can do for a dungeon is handed in.
function Dungeons:AllDone(dungeon)
	local quests = self:VisibleQuests(dungeon)
	for i = 1, #quests do
		if not questDone(quests[i].id) then
			return false
		end
	end
	return #quests > 0
end

-- A link of the chain that is itself done in this dungeon, so the rest of the chain comes after a visit.
function Dungeons:OwnLink(dungeon, quest)
	for i = 1, quest.chain and #quest.chain or 0 do
		for q = 1, #dungeon.quests do
			if dungeon.quests[q].id == quest.chain[i].id and not questDone(quest.chain[i].id) then
				return quest.chain[i].id
			end
		end
	end
	return nil
end

-- Something of this quest can be fetched now: the quest itself, or a link of its chain.
function Dungeons:CanFetch(dungeon, quest)
	if self:OwnLink(dungeon, quest) then
		return false
	end
	local gate, _, stop = self:Gate(quest)
	if not gate then
		return quest.start ~= nil or self:ChainPending(quest)
	end
	for i = 1, quest.chain and #quest.chain or 0 do
		if quest.chain[i].id == stop then
			return false
		elseif not questDone(quest.chain[i].id) then
			return true
		end
	end
	return false
end

-- Is there a quest to fetch before going in?
function Dungeons:LeftOutside(dungeon)
	local quests = self:VisibleQuests(dungeon)
	for i = 1, #quests do
		local quest = quests[i]
		if not questDone(quest.id) and not questHeld(quest.id) and self:CanFetch(dungeon, quest) and ns:PlayerLevel() >= (quest.minLevel or 1) then
			return true
		end
	end
	return false
end

function Dungeons:ChainPending(quest)
	if not quest or not quest.chain then
		return false
	end
	for i = 1, #quest.chain do
		if not questDone(quest.chain[i].id) then
			return true
		end
	end
	return false
end

-- What has to be handed in first, when no step of a trip leads there. A dungeon of its own may still hold it.
function Dungeons:Gate(quest)
	local chain = quest.chain or {}
	local own = {}
	for i = 1, #chain + 1 do
		local id = (chain[i] or quest).id
		local needs = not questDone(id) and not questHeld(id) and self.needs[id]
		local open, first = 0, nil
		for n = 1, needs and #needs or 0 do
			if own[needs[n][1]] or questDone(needs[n][1]) then
				open = open + 1
			else
				first = first or needs[n]
			end
		end
		if first and (needs.all or open == 0) then
			return first[1], ns.Quest:Title(first[1]) or first[2], id
		end
		own[id] = true
	end
	return nil
end

function Dungeons:QuestStatus(quest)
	if not quest then
		return "unknown"
	end
	if questDone(quest.id) then
		return "done"
	end
	if questHeld(quest.id) then
		return "log"
	end
	if self:ChainPending(quest) or self:Gate(quest) then
		return "chain"
	end
	if quest.drop or quest.inside then
		return "inside"
	end
	local level = ns:PlayerLevel()
	if quest.minLevel and level < quest.minLevel then
		return "level"
	end
	return "ready"
end

function Dungeons:StatusText(quest)
	local status = self:QuestStatus(quest)
	if status == "done" then
		return L["Done"]
	end
	if status == "log" then
		return L["In log"]
	end
	if status == "chain" then
		return L["Needs chain"]
	end
	if status == "inside" then
		return quest.drop and L["Starts inside"] or L["Pick up inside"]
	end
	if status == "level" then
		return L["Level %d"]:format(quest.minLevel)
	end
	return L["Ready"]
end

function Dungeons:QuestTitle(quest)
	return (ns.Quest:Title(quest.id) or quest.name)
end

function Dungeons:FormatQuestLine(quest)
	local title = self:QuestTitle(quest)
	local status = self:StatusText(quest)
	local part = ((quest.chain and #quest.chain > 0) or quest.linked) and ("  ·  " .. L["Chain"]) or ""
	return title .. part .. "  ·  " .. status
end

local function addLine(lines, text)
	lines[#lines + 1] = text
end

local function place(word, mapId, spot)
	return ("%s %d %.2f %.2f %s"):format(word, mapId, spot.x, spot.y, spot.names or "")
end

local function addStep(lines, step)
	addLine(lines, "step")
	if step.only then
		addLine(lines, "only " .. step.only)
	end
	if step.note then
		addLine(lines, "note " .. step.note)
	end
	if step.tip then
		addLine(lines, "tip " .. step.tip)
	end
	if step.enter then
		addLine(lines, "enter " .. step.enter)
	end
	if step.ready then
		addLine(lines, "ready")
	end
	if step.held then
		addLine(lines, "held")
	end
	if step.after then
		addLine(lines, "after " .. step.after)
	end
	if step.speak then
		addLine(lines, "speak")
	end
	if step.action and step.quest then
		addLine(lines, step.action .. " " .. step.quest)
	elseif step.confirm then
		addLine(lines, "confirm")
	end
	if step.mapId and step.x and step.y then
		addLine(lines, place("goto", step.mapId, step))
		for i = 1, step.also and #step.also or 0 do
			addLine(lines, place("also", step.mapId, step.also[i]))
		end
		for i = 1, step.carry and #step.carry or 0 do
			addLine(lines, "carry " .. step.carry[i])
		end
	end
	addLine(lines, "")
end

-- stop: the link that is not open yet.
local function addChainSteps(self, lines, quest, only, seen, stop)
	if not quest.chain then
		return
	end
	for i = 1, #quest.chain do
		local link = quest.chain[i]
		if link.id == stop then
			return
		end
		if not questDone(link.id) and not (seen and seen[link.id]) then
			if seen then
				seen[link.id] = true
			end
			local turnin = link.turnin or { mapId = link.mapId, x = link.x, y = link.y, npc = link.npc }
			if not questHeld(link.id) then
				if link.drop then
					local spot = link.work or link
					addStep(lines, {
						only = only,
						note = link.work and link.work.note or L["Find the start for %s."]:format(self:QuestTitle(link)),
						tip = L["This chain step starts from a drop or item."],
						confirm = true,
						mapId = spot.mapId,
						x = spot.x,
						y = spot.y,
					})
				else
					addStep(lines, {
						only = only,
						note = L["Take %s from %s."]:format(self:QuestTitle(link), link.npc or L["the quest giver"]),
						tip = L["This is a chain step for %s."]:format(self:QuestTitle(quest)),
						action = "accept",
						quest = link.id,
						mapId = link.mapId,
						x = link.x,
						y = link.y,
					})
				end
			end
			-- Done in another dungeon: the way leads there first.
			local other = not link.work and self:DungeonForQuest(link)
			local work = link.work or other and { action = "quest", mapId = other.mapId, x = other.x, y = other.y, note = L["Finish %s in %s."]:format(self:QuestTitle(link), other.name) }
			-- The text is written once, when the trip starts. A quest taken on the way still counts its own goals,
			-- and one that starts from a drop has been named above.
			if work and not questReady(link.id) and (questHeld(link.id) or not link.drop) then
				addStep(lines, {
					only = only,
					note = work.note,
					tip = L["Finish this chain step before the dungeon quest opens."],
					action = work.action or "collect",
					quest = link.id,
					speak = work.speak,
					mapId = work.mapId,
					x = work.x,
					y = work.y,
					names = work.names,
					also = work.also,
				})
			end
			addStep(lines, {
				only = only,
				note = L["Turn in %s to %s."]:format(self:QuestTitle(link), turnin.npc or L["the quest giver"]),
				action = "turnin",
				quest = link.id,
				mapId = turnin.mapId,
				x = turnin.x,
				y = turnin.y,
			})
		end
	end
end

-- Where a quest is handed in, or nil when that is inside.
function Dungeons:EndOf(quest)
	local place = self.ends[quest.id]
	if place == nil then
		place = quest.start
	end
	return place or nil
end

-- The same by number, for this character.
function Dungeons:IsOpenInside(questId)
	local dungeon = self:DungeonForQuest({ id = questId })
	local quests = self:VisibleQuests(dungeon)
	for i = 1, #quests do
		if quests[i].id == questId then
			return self:StartsInside(quests[i])
		end
	end
	return false
end

-- A quest that can begin once the character is in there.
function Dungeons:StartsInside(quest)
	return self:QuestStatus(quest) == "inside" and ns:PlayerLevel() >= (quest.minLevel or 1)
end

-- The hand-ins outside, each time the nearest to the one before it, from the entrance on.
function Dungeons:HandIns(dungeon)
	local quests = self:VisibleQuests(dungeon)
	local linked, left, sorted = {}, {}, {}
	for i = 1, #quests do
		for l = 1, quests[i].chain and #quests[i].chain or 0 do
			linked[quests[i].chain[l].id] = not self:OwnLink(dungeon, { chain = { quests[i].chain[l] } })
		end
	end
	for i = 1, #quests do
		local place = self:EndOf(quests[i])
		if place and place.mapId and not questDone(quests[i].id) and not linked[quests[i].id] then
			left[#left + 1] = { quest = quests[i], mapId = place.mapId, x = place.x, y = place.y, npc = place.npc }
		end
	end
	local from = dungeon
	while #left > 0 do
		local continent, x, y = Compat.PlaceWorldPos(from.mapId, from.x, from.y)
		local best, bestYards = 1, math.huge
		for i = 1, #left do
			local there, tx, ty = Compat.PlaceWorldPos(left[i].mapId, left[i].x, left[i].y)
			if x and there == continent then
				local yards = (tx - x) ^ 2 + (ty - y) ^ 2
				if yards < bestYards then
					best, bestYards = i, yards
				end
			end
		end
		from = table.remove(left, best)
		sorted[#sorted + 1] = from
	end
	return sorted
end

-- The quests in the order to fetch them: the far ones first, so the way ends at the door.
function Dungeons:FarthestFirst(dungeon, quests)
	local continent, x, y = Compat.PlaceWorldPos(dungeon.mapId, dungeon.x, dungeon.y)
	local list, rank = {}, {}
	for i = 1, #quests do
		local start = quests[i].start
		local there, sx, sy
		if start then
			there, sx, sy = Compat.PlaceWorldPos(start.mapId, start.x, start.y)
		end
		local yards = 0
		if x and there then
			yards = there == continent and math.sqrt((sx - x) ^ 2 + (sy - y) ^ 2) or 100000
		end
		-- Neighbours keep the written order.
		rank[quests[i]] = { math.floor(yards / 300), i }
		list[i] = quests[i]
	end
	table.sort(list, function(a, b)
		if rank[a][1] ~= rank[b][1] then
			return rank[a][1] > rank[b][1]
		end
		return rank[a][2] < rank[b][2]
	end)
	return list
end

-- Held quests that are ready to be handed in outside, and held ones that still need the dungeon.
function Dungeons:Homework(dungeon)
	local ready, open = {}, 0
	local quests = self:VisibleQuests(dungeon)
	for i = 1, #quests do
		local id = quests[i].id
		if questHeld(id) then
			if questReady(id) and self:EndOf(quests[i]) then
				ready[#ready + 1] = id
			else
				open = open + 1
			end
		end
	end
	return ready, open
end

-- Everything brought along is done, so the next thing is to hand it in and not to go in.
function Dungeons:IsFinished(dungeonId)
	local dungeon = self:ById(dungeonId)
	if not dungeon then
		return false
	end
	local ready, open = self:Homework(dungeon)
	return #ready > 0 and open == 0
end

-- The goals of a quest with who holds each thing: "Highly Toxic Strain (Witherfang): 0/1".
function Dungeons:GoalLines(quest)
	local lines = ns.Quest:ObjectiveLines(quest.id) or {}
	for item, holder in pairs(self.goals[quest.id] or {}) do
		local name = holder ~= true and Compat.ItemName(item)
		ns:LoadWords("dungeons")
		holder = ns:Say(holder)
		for i = 1, name and #lines or 0 do
			local from, to = lines[i]:find(name, 1, true)
			if from then
				lines[i] = lines[i]:sub(1, to) .. " (" .. holder .. ")" .. lines[i]:sub(to + 1)
				break
			end
		end
	end
	return lines
end

-- What an open goal asks for: which item of the list it is. The name can be missing until the game has looked it up.
local function itemOf(quest, name, only)
	local single, count = nil, 0
	for item in pairs(Dungeons.goals[quest.id] or {}) do
		local said = Compat.ItemName(item)
		if said and name:find(said, 1, true) then
			return item
		end
		single, count = item, count + 1
	end
	return only and count == 1 and single or nil
end

local ICONS = {
	kill = "Interface\\Icons\\Ability_DualWield",
	loot = "Interface\\Icons\\INV_Misc_Bag_10",
	boss = "Interface\\Icons\\INV_Misc_Bone_HumanSkull_01",
	find = "Interface\\Icons\\INV_Misc_Flower_02",
	take = "Interface\\Icons\\INV_Box_01",
}

-- The entry of a goal that is met outside, and the words for where that is.
local function outsideOf(quest, item)
	for _, place in ipairs(Dungeons.outside[quest.id] or {}) do
		local found = place.item == item
		for i = 1, place.carry and #place.carry or 0 do
			found = found or place.carry[i] == item
		end
		if found then
			return place
		end
	end
	return nil
end

local function whereOut(quest, place, said)
	local dungeon = Dungeons:DungeonForQuest(quest)
	if dungeon and dungeon.mapId ~= place.mapId or place.first then
		return L["In %s: %s"]:format(Compat.MapName(place.mapId) or "?", said)
	end
	return L["Outside the portal: %s"]:format(said)
end

-- One thing to get: picked up, taken from a place, or looted.
local function getLine(quest, item, name)
	local holder = (Dungeons.goals[quest.id] or {})[item]
	if holder == true then
		return L["Find and pick up: %s."]:format(name)
	elseif holder and Dungeons.taken[item] then
		return L["Get %s from %s."]:format(name, holder)
	end
	return holder and L["Kill %s and loot %s."]:format(ns:Say(holder), name) or name .. "."
end

-- A step for each place outside where something of a held quest is met. also: those that are found inside as well.
local function addOutside(self, lines, quests, also)
	ns:LoadWords("dungeons")
	for i = 1, #quests do
		local quest = quests[i]
		for _, out in ipairs(not questDone(quest.id) and not questReady(quest.id) and self.outside[quest.id] or {}) do
			if (out.also or false) == also then
				local step = {
					note = out.note and ns:Say(out.note) or getLine(quest, out.item, Compat.ItemName(out.item) or out.name),
					tip = L["This is for %s."]:format(self:QuestTitle(quest)) .. (also and " " .. L["It is found inside too."] or ""),
					held = true,
					action = out.item and "collect" or "kill",
					quest = quest.id,
					mapId = out.mapId,
					x = out.at[1][1],
					y = out.at[1][2],
					carry = out.carry or out.part and { out.item } or nil,
				}
				for s = 2, #out.at do
					step.also = step.also or {}
					step.also[#step.also + 1] = { x = out.at[s][1], y = out.at[s][2] }
				end
				addStep(lines, step)
			end
		end
	end
end

-- How to do what is still open of a quest: kill, loot from whom, pick up, or take from where. And an icon for it.
-- The third answer: nothing of it is left to do inside.
function Dungeons:HowTo(quest)
	local objectives = ns.Quest.objectives[quest.id] or {}
	local kills, finds, looted, from, rest = {}, {}, {}, {}, {}
	local said, kind = {}, nil
	local outer, inner, more = {}, 0, false
	ns:LoadWords("dungeons")
	for i = 1, #objectives do
		local goal = objectives[i]
		if goal.text and not goal.finished then
			local name, count = ns.Card.SplitObjective(goal.text)
			local item = goal.type ~= "monster" and itemOf(quest, name, #objectives == 1) or nil
			local out = outsideOf(quest, item)
			more = more or out and out.also or false
			if out and not out.also then
				outer[#outer + 1] = whereOut(quest, out, item and getLine(quest, item, name) or name .. " " .. count)
				local holder = item and self.goals[quest.id][item]
				kind = kind or holder == true and "find" or item and self.taken[item] and "take" or goal.type == "monster" and "kill" or holder and not holder:find("^%l") and "boss" or "loot"
			elseif goal.type == "monster" then
				inner = inner + 1
				kills[#kills + 1] = count ~= "" and #objectives > 1 and name .. " " .. count or name
				kind = kind or "kill"
			else
				inner = inner + 1
				local holder = item and self.goals[quest.id][item]
				if holder == true then
					finds[#finds + 1] = name
					kind = kind or "find"
				elseif holder and self.taken[item] then
					said[#said + 1] = L["Get %s from %s."]:format(name, holder)
					kind = kind or "take"
				elseif holder then
					looted[#looted + 1], from[#from + 1] = name, ns:Say(holder)
					kind = kind or holder:find("^%l") and "loot" or not holder:find(",", 1, true) and "boss" or "loot"
				else
					rest[#rest + 1] = name
				end
			end
		end
	end
	if #looted > 0 then
		local same = true
		for i = 2, #from do
			same = same and from[i] == from[1]
		end
		table.insert(said, 1, same and L["Kill %s and loot %s."]:format(from[1], table.concat(looted, ", ")) or L["Kill and loot: %s."]:format(table.concat(from, ", ")))
	end
	if #finds > 0 then
		said[#said + 1] = L["Find and pick up: %s."]:format(table.concat(finds, ", "))
	end
	if #kills > 0 then
		table.insert(said, 1, table.concat(kills, ", ") .. ".")
	end
	if #rest > 0 then
		said[#said + 1] = table.concat(rest, ", ") .. "."
	end
	if more and #said > 0 then
		said[#said + 1] = L["More outside the portal."]
	end
	for i = 1, #outer do
		said[#said + 1] = outer[i]
	end
	return #said > 0 and table.concat(said, " ") or nil, ICONS[kind or "loot"], #outer > 0 and inner == 0
end

-- What to do in there to get a quest: the whole sentence, a few words for a row, and whether its item is in the bags.
function Dungeons:HowToStart(quest)
	local start, title = self.starts[quest.id], self:QuestTitle(quest)
	if not start then
		return L["Pick up inside: %s"]:format(title), title, false
	end
	if start.npc then
		return L["Talk to %s. This starts %s."]:format(start.npc, title), L["Talk to %s"]:format(start.npc), false
	end
	local name = Compat.ItemName(start.item) or start.name
	if ns.Drops:Has(start.item) then
		return L["Use %s from your bags. It starts %s."]:format(name, title), L["Use %s"]:format(name), true
	end
	if start.from then
		return L["Loot %s from %s and use it. It starts %s."]:format(name, start.from, title), L["%s: loot %s"]:format(start.from, name), false, start.hint and L[start.hint] or nil
	end
	local text = (start.any and L["Creatures in here drop %s. Use it. It starts %s."] or L["Find %s and use it. It starts %s."]):format(name, title)
	return text, L["Look for %s"]:format(name), false, start.hint and L[start.hint] or nil
end

-- home: only the hand-ins are wanted, so nothing leads back to the dungeon.
function Dungeons:BuildJourneyText(dungeon, home)
	local lines = {
		"guide " .. L["%s quests"]:format(dungeon.name),
		("level %d %d"):format(dungeon.minLevel or 1, dungeon.maxLevel or 60),
		"",
	}
	local quests = self:VisibleQuests(dungeon)
	local only = nil
	local seen = {}
	local fetch = self:FarthestFirst(dungeon, quests)
	local later, waiting = {}, {}
	local function take(quest, tip, after)
		addStep(lines, {
			only = only,
			note = L["Take %s from %s."]:format(self:QuestTitle(quest), quest.start.npc or L["the quest giver"]),
			tip = tip,
			after = after or quest.chain and quest.chain[#quest.chain].id,
			action = "accept",
			quest = quest.id,
			mapId = quest.start.mapId,
			x = quest.start.x,
			y = quest.start.y,
		})
	end
	for i = 1, #fetch do
		local quest = fetch[i]
		local open = not questDone(quest.id) and not questHeld(quest.id) and ns:PlayerLevel() >= (quest.minLevel or 1)
		local gate, name, stop = nil, nil, nil
		if open then
			gate, name, stop = self:Gate(quest)
		end
		if gate then
			if self:OwnLink(dungeon, { chain = { { id = gate } } }) then
				later[#later + 1] = quest.start and { quest = quest, after = gate } or nil
			else
				addChainSteps(self, lines, quest, only, seen, stop)
				local title = self:QuestTitle(quest)
				waiting[#waiting + 1] = title == name and L["%s needs an earlier quest of the same name."]:format(title) or L["%s opens after %s."]:format(title, name)
			end
		elseif open and self:OwnLink(dungeon, quest) then
			later[#later + 1] = quest.start and { quest = quest } or nil
		elseif open then
			addChainSteps(self, lines, quest, only, seen)
			-- The chain is done by the time the trip gets here, so its last quest is fetched as well.
			if quest.start and not seen[quest.id] then
				seen[quest.id] = true
				take(quest, quest.chain and L["This dungeon quest sits at the end of a chain."] or L["Pick this up before you enter."])
			end
		end
	end

	-- The way in leads past what lies before the portal. What is found on both sides waits until the way out.
	if not home then
		addOutside(self, lines, quests, false)
	end

	local inside = {}
	for i = 1, #quests do
		if self:StartsInside(quests[i]) then
			inside[#inside + 1] = self:QuestTitle(quests[i])
		end
	end
	local tip = dungeon.place and dungeon.place .. "." or ""
	tip = #inside > 0 and tip .. " " .. L["Starts inside: %s."]:format(table.concat(inside, ", ")) or tip
	-- The card has room for two of them. The list of the dungeon names them all.
	if #waiting > 2 then
		waiting = { L["%d quests need an earlier quest. The dungeon list says which."]:format(#waiting) }
	end
	for i = 1, #waiting do
		tip = tip .. " " .. waiting[i]
	end
	addStep(lines, {
		only = only,
		note = (self:AllDone(dungeon) and L["You have done every quest in %s. This is the way to the entrance."] or L["Meet your group at %s."]):format(dungeon.name),
		tip = tip,
		enter = dungeon.id,
		confirm = true,
		mapId = dungeon.mapId,
		x = dungeon.x,
		y = dungeon.y,
	})

	if not home then
		addOutside(self, lines, quests, true)
	end

	local ends = self:HandIns(dungeon)
	for i = 1, #ends do
		addStep(lines, {
			only = only,
			note = L["Turn in %s to %s."]:format(self:QuestTitle(ends[i].quest), ends[i].npc or L["the quest giver"]),
			ready = true,
			action = "turnin",
			quest = ends[i].quest.id,
			mapId = ends[i].mapId,
			x = ends[i].x,
			y = ends[i].y,
		})
	end

	for i = 1, #later do
		take(later[i].quest, L["This dungeon quest sits at the end of a chain."], later[i].after)
	end

	return table.concat(lines, "\n")
end

function ns:RegisterRuntimeGuide(guide)
	assert(type(guide) == "table" and guide.id and guide.text, "Trailstone guide needs id and text")
	local header = self.Parser:ReadHeader(guide.text)
	guide.title = guide.title or header.title or guide.id
	guide.minLevel = guide.minLevel or header.minLevel
	guide.maxLevel = guide.maxLevel or header.maxLevel
	guide.only = guide.only or header.only
	guide.steps = nil
	self.guidesById[guide.id] = guide
end

function Dungeons:RegisterJourney(dungeon, home)
	local id = "dungeon-" .. dungeon.id
	ns:RegisterRuntimeGuide({
		id = id,
		title = L["%s quests"]:format(dungeon.name),
		minLevel = dungeon.minLevel,
		maxLevel = dungeon.maxLevel,
		dungeon = true,
		text = self:BuildJourneyText(dungeon, home),
	})
	return id
end

function Dungeons:RestoreJourney()
	local id = ns.char and ns.char.currentGuideId
	local dungeonId = type(id) == "string" and id:match("^dungeon%-(.+)$")
	if not dungeonId then
		return false
	end
	local dungeon = self:ById(dungeonId)
	if not dungeon then
		return false
	end
	ns.Quest:Scan()
	self:RegisterJourney(dungeon, ns.char.journeyHome)
	if ns.char.manualHold then
		local guide, at = ns:EnsureParsed(ns.guidesById[id]), ns.char.journeyAt or {}
		local byNote, byKey
		for i = 1, #guide.steps do
			byNote = byNote or guide.steps[i].notes[1] == at.note and i
			byKey = byKey or guide.steps[i].key == at.key and i
		end
		ns.char.previewOnly = false
		ns.char.currentStep = 1
		ns.char.currentStep = byNote or byKey or ns:FindSensibleStep(guide)
	end
	return true
end

-- Still at the dungeon, where a last thing before the portal is worth the steps.
local NEAR = 800
local function isNear(dungeon)
	local mapId = Compat.PlayerMap()
	local x, y = Compat.PlayerMapPos(mapId)
	if not x then
		return false
	end
	local here, wx, wy = Compat.WorldPos(mapId, x * 100, y * 100)
	local there, dx, dy = Compat.PlaceWorldPos(dungeon.mapId, dungeon.x, dungeon.y)
	return wx ~= nil and dx ~= nil and here == there and (wx - dx) ^ 2 + (wy - dy) ^ 2 < NEAR ^ 2
end

-- home: the dungeon is behind, only the hand-ins are left.
function Dungeons:StartJourney(dungeonId, home)
	local dungeon = self:ById(dungeonId)
	if not dungeon then
		ns:Print(L["Unknown dungeon."])
		return
	end
	if not self:DungeonVisible(dungeon) then
		ns:Print(L["That dungeon has no quests for this character."])
		return
	end
	ns.Quest:Scan()
	ns.char.journeyHome = home and not isNear(dungeon) or nil
	local id = self:RegisterJourney(dungeon, ns.char.journeyHome)
	local steps = ns:EnsureParsed(ns.guidesById[id]).steps
	for i = 1, #steps do
		if steps[i].enter then
			ns:SetStepConfirmed(steps[i], ns.guidesById[id], home)
		end
	end
	if ns.ClearTrainerNav then
		ns:ClearTrainerNav()
	end
	-- With nothing left but skipped steps, asking for it again means starting over.
	ns:LoadGuide(id, true, ns:RouteState(ns.guidesById[id]).open == 0)
	ns:Print(L["Dungeon journey started: %s"]:format(dungeon.name))
end

function Dungeons:VisibleList()
	local list = {}
	for i = 1, #self.list do
		if self:DungeonVisible(self.list[i]) then
			list[#list + 1] = self.list[i]
		end
	end
	return list
end
