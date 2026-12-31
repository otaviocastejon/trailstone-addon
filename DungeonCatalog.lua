-- Remaining Forever dungeon catalog. Quest IDs, NPC roles, and coordinates are public Forever facts.
-- Pickup notes stay original to Trailstone.

local ADDON, ns = ...

local Dungeons = ns.Dungeons

local extra = {
	{
		id = "banethil",
		name = "Ban'ethil Barrow Den",
		icon = "Interface\\Icons\\INV_Misc_MonsterClaw_04",
		minLevel = 8,
		maxLevel = 12,
		side = "Alliance",
		mapId = 1438,
		x = 44.40,
		y = 57.75,
		place = "Teldrassil, west of Dolanaar",
		quests = {
			{
				id = 483, name = "The Relics of Wakening", minLevel = 9, side = "Alliance",
				start = { mapId = 1438, x = 55.90, y = 57.30, npc = "Athridas Bearmantle" },
				chain = {
					{ id = 475, name = "A Troubling Breeze", mapId = 1438, x = 55.90, y = 57.30, npc = "Athridas Bearmantle", turnin = { mapId = 1438, x = 66.30, y = 58.50, npc = "Gaerolas Talvethren" } },
					{ id = 476, name = "Gnarlpine Corruption", mapId = 1438, x = 66.30, y = 58.50, npc = "Gaerolas Talvethren", turnin = { mapId = 1438, x = 55.90, y = 57.30, npc = "Athridas Bearmantle" } },
				},
			},
			{
				id = 2541, name = "The Sleeping Druid", minLevel = 8, side = "Alliance",
				inside = true,
				tip = "Oben Rageclaw waits inside Ban'ethil Barrow Den.",
			},
			{
				id = 2561, name = "Druid of the Claw", minLevel = 10, side = "Alliance",
				inside = true,
				tip = "This opens after The Sleeping Druid, still inside the den.",
			},
			{
				id = 99053, name = "Escaping Ban'ethil", minLevel = 10, side = "Alliance",
				inside = true,
				tip = "Sentinel Lynessa Duskblossom waits on the lower floor of the den.",
			},
		},
	},
	{
		id = "excavation",
		name = "Excavation Site: Wetlands",
		icon = "Interface\\Icons\\INV_Misc_Shovel_01",
		minLevel = 24,
		maxLevel = 29,
		mapId = 1437,
		x = 48.10,
		y = 56.50,
		place = "Wetlands, hill above Whelgar's excavation",
		quests = {
			{
				id = 98815, name = "Highland Hides", minLevel = 24, side = "Alliance",
				start = { mapId = 1437, x = 8.55, y = 55.78, npc = "James Halloran" },
				chain = {
					{ id = 484, name = "Young Crocolisk Skins", mapId = 1437, x = 8.55, y = 55.78, npc = "James Halloran", work = { mapId = 1437, x = 18.00, y = 40.00, note = "Collect the crocolisk skins around Menethil, then return to James Halloran." } },
				},
			},
			{
				id = 95772, name = "Songblade Search", minLevel = 24, side = "Alliance",
				start = { mapId = 1433, x = 25.67, y = 46.65, npc = "Dorin Songblade" },
			},
			{
				id = 95795, name = "Fallen in the Fen", minLevel = 24, side = "Alliance",
				inside = true,
				tip = "Daewyn Songblade lies in a tent at the orc camp. Take the news back to Lakeshire.",
			},
			{
				id = 95646, name = "Horrors in the Highland", minLevel = 24, side = "Alliance",
				start = { mapId = 1437, x = 56.39, y = 40.32, npc = "Rethiel the Greenwarden" },
			},
			{
				id = 95647, name = "Lost in the Thicket Things", minLevel = 24, side = "Alliance",
				start = { mapId = 1437, x = 11.86, y = 58.75, npc = "Caitlin Grassman" },
				chain = {
					{ id = 95737, name = "Seeking Caitlin", mapId = 1440, x = 35.00, y = 48.60, npc = "Llana", turnin = { mapId = 1437, x = 11.86, y = 58.75, npc = "Caitlin Grassman" } },
				},
			},
			{
				id = 95810, name = "Lost Relic Carry", minLevel = 24, side = "Alliance",
				drop = true,
				tip = "The Titan Relic drops from the Relic Guardian. Take it to Prospector Whelgar.",
			},
			{
				id = 95697, name = "Changing Tastes", minLevel = 24, side = "Horde",
				start = { mapId = 1454, x = 57.40, y = 53.40, npc = "Borstan" },
			},
			{
				id = 95682, name = "Open the Maw", minLevel = 24, side = "Horde",
				start = { mapId = 1437, x = 51.40, y = 59.20, npc = "Deathstalker Agent" },
				chain = {
					{ id = 95663, name = "Dragonmaw Rumors", mapId = 1417, x = 74.00, y = 36.00, npc = "Zaruk", turnin = { mapId = 1437, x = 51.40, y = 59.20, npc = "Deathstalker Agent" } },
				},
			},
			{
				id = 95664, name = "Elder Knowledge", minLevel = 24, side = "Horde",
				drop = true,
				tip = "The Titan Relic drops from the Relic Guardian. Take it to Elder Rise in Thunder Bluff.",
			},
		},
	},
	{
		id = "dalaran",
		name = "City of Dalaran",
		icon = "Interface\\Icons\\INV_Misc_Book_09",
		minLevel = 28,
		maxLevel = 33,
		mapId = 1421,
		x = 69.30,
		y = 45.60,
		place = "Silverpine Forest, Dalaran sewer grate",
		quests = {
			{
				id = 96986, name = "The Grave Knight", minLevel = 24, side = "Horde",
				start = { mapId = 1424, x = 62.60, y = 20.60, npc = "Melisara" },
			},
			{
				id = 96988, name = "Source of Power", minLevel = 24, side = "Horde",
				start = { mapId = 1458, x = 46.40, y = 74.30, npc = "Doctor Martin Felben" },
			},
			{
				id = 96987, name = "Opportunistic Education", minLevel = 24, side = "Horde",
				inside = true,
				tip = "Rexxie Copperclutch waits just inside the sewers, to the right of the entrance.",
			},
			{
				id = 96984, name = "Heart of Disruption", minLevel = 24, side = "Horde",
				start = { mapId = 1421, x = 68.50, y = 45.20, npc = "Image of Archmage Modera" },
				chain = {
					{ id = 544, name = "Prison Break In", mapId = 1424, x = 62.00, y = 21.00, npc = "Magus Wordeen Voidglare", work = { mapId = 1416, x = 20.00, y = 85.00, note = "Recover the bloodstone pieces at Lordamere Internment Camp, then return to Tarren Mill." } },
					{ id = 92434, name = "Blood in the Streets", mapId = 1424, x = 62.00, y = 21.00, npc = "Magus Wordeen Voidglare", turnin = { mapId = 1421, x = 68.50, y = 45.20, npc = "Image of Archmage Modera" } },
				},
			},
			{
				id = 92489, name = "Power Overwhelming", minLevel = 24, side = "Alliance",
				start = { mapId = 1453, x = 48.90, y = 87.70, npc = "High Sorcerer Andromath" },
			},
			{
				id = 92456, name = "A Green Sample", minLevel = 24, side = "Alliance",
				start = { mapId = 1453, x = 31.40, y = 63.00, npc = "Shylamiir" },
			},
			{
				id = 92457, name = "Starving Arcane", minLevel = 24, side = "Alliance",
				start = { mapId = 1421, x = 68.50, y = 45.20, npc = "Image of Archmage Modera" },
				chain = {
					{ id = 92432, name = "An Alarming Request", mapId = 1424, x = 48.30, y = 60.10, npc = "Emissary Jacques", turnin = { mapId = 1421, x = 68.50, y = 45.20, npc = "Image of Archmage Modera" } },
				},
			},
			{
				id = 92458, name = "Heart of Disruption", minLevel = 24, side = "Alliance",
				start = { mapId = 1421, x = 68.50, y = 45.20, npc = "Image of Archmage Modera" },
				chain = {
					{ id = 92432, name = "An Alarming Request", mapId = 1424, x = 48.30, y = 60.10, npc = "Emissary Jacques", turnin = { mapId = 1421, x = 68.50, y = 45.20, npc = "Image of Archmage Modera" } },
				},
			},
		},
	},
	{
		id = "smgy",
		name = "Scarlet Monastery: Graveyard",
		icon = "Interface\\Icons\\INV_Misc_Bone_HumanSkull_01",
		minLevel = 28,
		maxLevel = 38,
		mapId = 1420,
		x = 83.50,
		y = 32.00,
		place = "Tirisfal Glades, Scarlet Monastery",
		quests = {
			{
				id = 1051, name = "Vorrel's Revenge", minLevel = 25,
				inside = true,
				tip = "Vorrel Sengutz is held in the Graveyard wing.",
			},
			{
				id = 1048, name = "Into The Scarlet Monastery", minLevel = 33, side = "Horde",
				start = { mapId = 1458, x = 56.20, y = 92.20, npc = "Varimathras" },
			},
			{
				id = 1113, name = "Hearts of Zeal", minLevel = 30, side = "Horde",
				start = { mapId = 1458, x = 48.60, y = 69.60, npc = "Master Apothecary Faranell" },
				chain = {
					{ id = 1109, name = "Going, Going, Guano!", mapId = 1458, x = 48.60, y = 69.60, npc = "Master Apothecary Faranell", work = { mapId = 1413, x = 42.60, y = 88.50, note = "Finish Going, Going, Guano! in Razorfen Kraul, then ask Faranell for Hearts of Zeal." } },
				},
			},
			{
				id = 1053, name = "In the Name of the Light", minLevel = 34, side = "Alliance",
				start = { mapId = 1424, x = 51.00, y = 58.00, npc = "Raleigh the Devout" },
			},
		},
	},
	{
		id = "gnomer",
		name = "Gnomeregan",
		icon = "Interface\\Icons\\INV_Gizmo_01",
		minLevel = 29,
		maxLevel = 38,
		mapId = 1426,
		x = 30.50,
		y = 36.30,
		place = "Dun Morogh, Gnomeregan",
		quests = {
			{
				id = 2922, name = "Save Techbot's Brain!", minLevel = 20, side = "Alliance",
				start = { mapId = 1455, x = 69.00, y = 50.00, npc = "Tinkmaster Overspark" },
			},
			{
				id = 2928, name = "Gyrodrillmatic Excavationators", minLevel = 20, side = "Alliance",
				start = { mapId = 1453, x = 62.63, y = 34.11, npc = "Shoni the Shilent" },
			},
			{
				id = 2924, name = "Essential Artificials", minLevel = 24, side = "Alliance",
				start = { mapId = 1455, x = 67.92, y = 46.10, npc = "Klockmort Spannerspan" },
			},
			{
				id = 2930, name = "Data Rescue", minLevel = 25, side = "Alliance",
				start = { mapId = 1455, x = 69.00, y = 48.00, npc = "Master Mechanic Castpipe" },
			},
			{
				id = 2929, name = "The Grand Betrayal", minLevel = 25, side = "Alliance",
				start = { mapId = 1455, x = 68.00, y = 49.00, npc = "High Tinker Mekkatorque" },
			},
			{
				id = 2926, name = "Gnogaine", minLevel = 20, side = "Alliance",
				start = { mapId = 1426, x = 45.00, y = 49.00, npc = "Ozzie Togglevolt" },
			},
			{
				id = 2962, name = "The Only Cure is More Green Glow", minLevel = 20, side = "Alliance",
				start = { mapId = 1426, x = 45.00, y = 49.00, npc = "Ozzie Togglevolt" },
				chain = {
					{ id = 2926, name = "Gnogaine", mapId = 1426, x = 45.00, y = 49.00, npc = "Ozzie Togglevolt" },
				},
			},
			{
				id = 2841, name = "Rig Wars", minLevel = 25, side = "Horde",
				start = { mapId = 1454, x = 76.00, y = 25.00, npc = "Nogg" },
			},
			{
				id = 2843, name = "Gnomer-gooooone!", minLevel = 20, side = "Horde",
				start = { mapId = 1434, x = 27.00, y = 77.00, npc = "Scooty" },
				chain = {
					{ id = 2841, name = "Rig Wars", mapId = 1454, x = 76.00, y = 25.00, npc = "Nogg" },
					{ id = 2842, name = "Chief Engineer Scooty", mapId = 1454, x = 76.00, y = 25.00, npc = "Sovik", turnin = { mapId = 1434, x = 27.00, y = 77.00, npc = "Scooty" } },
				},
			},
			{
				id = 2951, name = "The Sparklematic 5200!", minLevel = 25,
				inside = true,
				tip = "The Sparklematic 5200 inside Gnomeregan takes a grime-encrusted object.",
			},
			{
				id = 2904, name = "A Fine Mess", minLevel = 20,
				inside = true,
				tip = "Kernobee waits in the room to the right of the Clean Room.",
			},
			{
				id = 2945, name = "Grime-Encrusted Ring", minLevel = 28,
				drop = true,
				tip = "The grime-encrusted ring drops inside Gnomeregan and starts Return of the Ring.",
			},
		},
	},
	{
		id = "smlib",
		name = "Scarlet Monastery: Library",
		icon = "Interface\\Icons\\INV_Misc_Book_11",
		minLevel = 29,
		maxLevel = 39,
		mapId = 1420,
		x = 83.50,
		y = 32.00,
		place = "Tirisfal Glades, Scarlet Monastery",
		quests = {
			{
				id = 1049, name = "Compendium of the Fallen", minLevel = 28, side = "Horde",
				start = { mapId = 1456, x = 34.40, y = 46.87, npc = "Sage Truthseeker" },
			},
			{
				id = 1160, name = "Test of Lore", minLevel = 26, side = "Horde",
				start = { mapId = 1458, x = 57.80, y = 65.40, npc = "Parqual Fintallas" },
			},
			{
				id = 1050, name = "Mythology of the Titans", minLevel = 28, side = "Alliance",
				start = { mapId = 1455, x = 75.00, y = 12.00, npc = "Librarian Mae Paledust" },
			},
			{
				id = 96800, name = "Past Due", minLevel = 30, side = "Alliance",
				start = { mapId = 1416, x = 9.70, y = 62.20, npc = "Magus Olvek" },
			},
			{
				id = 96257, name = "A Good Trade", minLevel = 30, side = "Horde",
				inside = true,
				tip = "This Horde library trade starts inside the Scarlet Monastery. The Lost Magic of the Runemasters sits with Doan.",
			},
			{
				id = 1951, name = "Rituals of Power", minLevel = 30, class = "mage",
				start = { mapId = 1441, x = 78.00, y = 75.00, npc = "Magus Tirth" },
			},
			{
				id = 1048, name = "Into The Scarlet Monastery", minLevel = 33, side = "Horde",
				start = { mapId = 1458, x = 56.20, y = 92.20, npc = "Varimathras" },
			},
			{
				id = 1053, name = "In the Name of the Light", minLevel = 34, side = "Alliance",
				start = { mapId = 1424, x = 51.00, y = 58.00, npc = "Raleigh the Devout" },
			},
		},
	},
	{
		id = "rfk",
		name = "Razorfen Kraul",
		icon = "Interface\\Icons\\INV_Misc_MonsterFang_01",
		minLevel = 30,
		maxLevel = 40,
		mapId = 1413,
		x = 42.60,
		y = 88.50,
		place = "Southern Barrens, Razorfen Kraul",
		quests = {
			{
				id = 1221, name = "Blueleaf Tubers", minLevel = 20,
				start = { mapId = 1413, x = 62.00, y = 37.00, npc = "Mebok Mizzyrix" },
			},
			{
				id = 1144, name = "Willix the Importer", minLevel = 22,
				inside = true,
				tip = "Willix the Importer waits in a tent near the last boss.",
			},
			{
				id = 1142, name = "Mortality Wanes", minLevel = 25, side = "Alliance",
				inside = true,
				tip = "Heralath Fallowbrook lies near Charlga Razorflank.",
			},
			{
				id = 1101, name = "The Crone of the Kraul", minLevel = 29, side = "Alliance",
				start = { mapId = 1444, x = 89.60, y = 46.60, npc = "Falfindel Waywarder" },
				chain = {
					{ id = 1100, name = "Lonebrow's Journal", mapId = 1441, x = 31.30, y = 28.10, npc = "Henrig Lonebrow's Journal", drop = true, turnin = { mapId = 1444, x = 89.60, y = 46.60, npc = "Falfindel Waywarder" }, work = { mapId = 1441, x = 31.30, y = 28.10, note = "Loot Henrig Lonebrow's Journal at the Great Lift, then take it to Falfindel Waywarder in Feralas." } },
				},
			},
			{
				id = 1102, name = "A Vengeful Fate", minLevel = 29, side = "Horde",
				start = { mapId = 1456, x = 35.97, y = 59.92, npc = "Auld Stonespire" },
			},
			{
				id = 1109, name = "Going, Going, Guano!", minLevel = 30, side = "Horde",
				start = { mapId = 1458, x = 48.60, y = 69.60, npc = "Master Apothecary Faranell" },
			},
			{
				id = 6522, name = "An Unholy Alliance", minLevel = 28, side = "Horde",
				drop = true,
				tip = "The Small Scroll drops from Charlga Razorflank. Take it to Varimathras in the Undercity.",
			},
		},
	},
	{
		id = "smarm",
		name = "Scarlet Monastery: Armory",
		icon = "Interface\\Icons\\INV_Sword_27",
		minLevel = 32,
		maxLevel = 42,
		mapId = 1420,
		x = 83.50,
		y = 32.00,
		place = "Tirisfal Glades, Scarlet Monastery",
		quests = {
			{
				id = 1048, name = "Into The Scarlet Monastery", minLevel = 33, side = "Horde",
				start = { mapId = 1458, x = 56.20, y = 92.20, npc = "Varimathras" },
			},
			{
				id = 1113, name = "Hearts of Zeal", minLevel = 30, side = "Horde",
				start = { mapId = 1458, x = 48.60, y = 69.60, npc = "Master Apothecary Faranell" },
			},
			{
				id = 1053, name = "In the Name of the Light", minLevel = 34, side = "Alliance",
				start = { mapId = 1424, x = 51.00, y = 58.00, npc = "Raleigh the Devout" },
			},
		},
	},
	{
		id = "drowned",
		name = "The Drowned City",
		icon = "Interface\\Icons\\INV_Misc_Head_Troll_01",
		minLevel = 35,
		maxLevel = 42,
		mapId = 1434,
		x = 21.40,
		y = 27.90,
		place = "Stranglethorn Vale, underwater west of Grom'gol",
		quests = {
			{
				id = 95775, name = "The Drowned City", minLevel = 30, side = "Horde",
				start = { mapId = 1434, x = 32.20, y = 27.80, npc = "Kin'weelay" },
			},
			{
				id = 95776, name = "The Only Good Brinescale...", minLevel = 30, side = "Horde",
				start = { mapId = 1434, x = 32.20, y = 28.80, npc = "Commander Aggro'gosh" },
			},
			{
				id = 96774, name = "Ancient Gurubashi Idol", minLevel = 30, side = "Horde",
				start = { mapId = 1412, x = 32.50, y = 20.60, npc = "Mazu'kon" },
			},
			{
				id = 95788, name = "Magics of the Drowned City", minLevel = 30, side = "Alliance",
				start = { mapId = 1424, x = 50.60, y = 57.00, npc = "Loremaster Dibbs" },
			},
			{
				id = 95787, name = "Take Two With Water", minLevel = 30, side = "Alliance",
				start = { mapId = 1424, x = 50.60, y = 57.00, npc = "Loremaster Dibbs" },
			},
			{
				id = 97130, name = "Ancient Gurubashi Secrets", minLevel = 34, side = "Alliance",
				start = { mapId = 1416, x = 15.30, y = 73.90, npc = "Archmage Timear" },
			},
			{
				id = 95789, name = "Shady Saltseers", minLevel = 34,
				start = { mapId = 1434, x = 27.00, y = 77.20, npc = "Krazek" },
			},
			{
				id = 95791, name = "The Saltseer Captain", minLevel = 34,
				start = { mapId = 1434, x = 27.00, y = 77.20, npc = "Krazek" },
			},
		},
	},
	{
		id = "smcath",
		name = "Scarlet Monastery: Cathedral",
		icon = "Interface\\Icons\\INV_Misc_Book_07",
		minLevel = 35,
		maxLevel = 45,
		mapId = 1420,
		x = 83.50,
		y = 32.00,
		place = "Tirisfal Glades, Scarlet Monastery",
		quests = {
			{
				id = 1048, name = "Into The Scarlet Monastery", minLevel = 33, side = "Horde",
				start = { mapId = 1458, x = 56.20, y = 92.20, npc = "Varimathras" },
			},
			{
				id = 1113, name = "Hearts of Zeal", minLevel = 30, side = "Horde",
				start = { mapId = 1458, x = 48.60, y = 69.60, npc = "Master Apothecary Faranell" },
			},
			{
				id = 1053, name = "In the Name of the Light", minLevel = 34, side = "Alliance",
				start = { mapId = 1424, x = 51.00, y = 58.00, npc = "Raleigh the Devout" },
			},
		},
	},
	{
		id = "kroldok",
		name = "Krol'dok Stronghold",
		icon = "Interface\\Icons\\INV_Misc_Head_Orc_01",
		minLevel = 40,
		maxLevel = 45,
		mapId = 2548,
		x = 37.50,
		y = 37.50,
		place = "Riverglades, hills above Sunnyglade",
		quests = {
			{
				id = 94982, name = "Eye of Mugg", minLevel = 40, side = "Alliance",
				start = { mapId = 2548, x = 66.60, y = 81.00, npc = "Demar Brant" },
			},
			{
				id = 94984, name = "Tome of Twilight", minLevel = 39, side = "Alliance",
				start = { mapId = 2548, x = 66.60, y = 81.00, npc = "Ashe Amberhall" },
			},
			{
				id = 94983, name = "Twilight Mementos", minLevel = 38, side = "Alliance",
				start = { mapId = 2548, x = 30.60, y = 49.00, npc = "Sergeant Riftan" },
			},
			{
				id = 96771, name = "Vengeance of the Highborne", minLevel = 37, side = "Alliance",
				start = { mapId = 1416, x = 17.80, y = 66.00, npc = "Ranath Nightstride" },
			},
			{
				id = 94968, name = "Eye of Mugg", minLevel = 40, side = "Horde",
				start = { mapId = 2548, x = 59.40, y = 45.60, npc = "Krom'rosh" },
			},
			{
				id = 94972, name = "Tome of Twilight", minLevel = 39, side = "Horde",
				start = { mapId = 2548, x = 59.40, y = 44.00, npc = "Tran'gul" },
			},
			{
				id = 94975, name = "A Token of Vengeance", minLevel = 38, side = "Horde",
				start = { mapId = 2548, x = 33.40, y = 38.00, npc = "Da'grosh" },
			},
			{
				id = 94980, name = "Krol'dok Moulding", minLevel = 38, side = "Alliance",
				drop = true,
				tip = "The moulding drops from Tunk inside Krol'dok Stronghold.",
			},
			{
				id = 94973, name = "Krol'dok Moulding", minLevel = 38, side = "Horde",
				drop = true,
				tip = "The moulding drops from Tunk inside Krol'dok Stronghold.",
			},
			{
				id = 94969, name = "Krol'dok No More!", minLevel = 40, side = "Alliance",
				inside = true,
				tip = "This escort starts inside Krol'dok Stronghold.",
			},
			{
				id = 95056, name = "Krol'dok No More!", minLevel = 40, side = "Horde",
				inside = true,
				tip = "This escort starts inside Krol'dok Stronghold.",
			},
		},
	},
	{
		id = "rfd",
		name = "Razorfen Downs",
		icon = "Interface\\Icons\\INV_Misc_Bone_01",
		minLevel = 40,
		maxLevel = 50,
		mapId = 1413,
		x = 50.00,
		y = 92.00,
		place = "Southern Barrens, Razorfen Downs",
		quests = {
			{
				id = 6626, name = "A Host of Evil", minLevel = 28,
				start = { mapId = 1413, x = 49.00, y = 95.00, npc = "Myriam Moonsinger" },
			},
			{
				id = 3523, name = "Scourge of the Downs", minLevel = 32,
				inside = true,
				tip = "Belnistrasz waits in the Murder Pens. Finish this before the escort.",
			},
			{
				id = 3525, name = "Extinguishing the Idol", minLevel = 32,
				inside = true,
				tip = "Belnistrasz offers the escort after Scourge of the Downs.",
			},
			{
				id = 3636, name = "Bring the Light", minLevel = 39, side = "Alliance",
				start = { mapId = 1453, x = 51.00, y = 46.00, npc = "Archbishop Benedictus" },
			},
			{
				id = 96773, name = "The Coldbringer's Eye", minLevel = 34, side = "Alliance",
				start = { mapId = 1416, x = 15.40, y = 73.80, npc = "Archmage Lan'dalock" },
			},
			{
				id = 3341, name = "Bring the End", minLevel = 37, side = "Horde",
				start = { mapId = 1458, x = 74.00, y = 33.00, npc = "Andrew Brownell" },
			},
			{
				id = 6521, name = "An Unholy Alliance", minLevel = 28, side = "Horde",
				start = { mapId = 1458, x = 56.50, y = 92.60, npc = "Varimathras" },
				chain = {
					{ id = 6522, name = "An Unholy Alliance", mapId = 1413, x = 42.60, y = 88.50, npc = "Small Scroll", drop = true, turnin = { mapId = 1458, x = 56.50, y = 92.60, npc = "Varimathras" }, work = { mapId = 1413, x = 42.60, y = 88.50, note = "Loot the Small Scroll from Charlga in Razorfen Kraul, then take it to Varimathras." } },
				},
			},
			{
				id = 97196, name = "The Coldbringer's Eye", minLevel = 34, side = "Horde",
				start = { mapId = 1412, x = 34.60, y = 23.00, npc = "Sutara Plainstalker" },
			},
		},
	},
	{
		id = "uldaman",
		name = "Uldaman",
		icon = "Interface\\Icons\\INV_Misc_Rune_01",
		minLevel = 42,
		maxLevel = 52,
		mapId = 1418,
		x = 42.60,
		y = 10.80,
		place = "Badlands, northern Uldaman",
		quests = {
			{
				id = 2418, name = "Power Stones", minLevel = 30,
				start = { mapId = 1418, x = 42.39, y = 52.93, npc = "Rigglefuzz" },
			},
			{
				id = 709, name = "Solution to Doom", minLevel = 30,
				start = { mapId = 1418, x = 51.00, y = 76.00, npc = "Theldurin the Lost" },
			},
			{
				id = 2398, name = "The Lost Dwarves", minLevel = 35, side = "Alliance",
				start = { mapId = 1455, x = 75.00, y = 12.00, npc = "Prospector Stormpike" },
			},
			{
				id = 2240, name = "The Hidden Chamber", minLevel = 35, side = "Alliance",
				inside = true,
				tip = "Baelog's journal inside Uldaman opens the hidden chamber after The Lost Dwarves.",
			},
			{
				id = 1956, name = "Power in Uldaman", minLevel = 35, class = "mage",
				start = { mapId = 1445, x = 46.00, y = 57.00, npc = "Tabetha" },
			},
			{
				id = 1360, name = "Reclaimed Treasures", minLevel = 33, side = "Alliance",
				start = { mapId = 1455, x = 74.00, y = 9.00, npc = "Krom Stoutarm" },
			},
			{
				id = 1139, name = "The Lost Tablets of Will", minLevel = 30, side = "Alliance",
				start = { mapId = 1455, x = 77.00, y = 9.00, npc = "Advisor Belgrum" },
				chain = {
					{ id = 720, name = "A Sign of Hope", mapId = 1418, x = 53.00, y = 34.00, npc = "Crumpled Map", drop = true, turnin = { mapId = 1418, x = 53.40, y = 43.40, npc = "Prospector Ryedol" }, work = { mapId = 1418, x = 53.00, y = 34.00, note = "Loot the crumpled map in the Badlands, then take it to Prospector Ryedol." } },
					{ id = 721, name = "A Sign of Hope", mapId = 1418, x = 53.40, y = 43.40, npc = "Prospector Ryedol", turnin = { mapId = 1418, x = 37.90, y = 10.59, npc = "Hammertoe Grez" } },
					{ id = 722, name = "Amulet of Secrets", mapId = 1418, x = 37.90, y = 10.59, npc = "Hammertoe Grez", work = { mapId = 1418, x = 42.60, y = 10.80, note = "Recover Hammertoe's amulet from Magregan Deepshadow outside Uldaman." } },
					{ id = 762, name = "An Ambassador of Evil", mapId = 1455, x = 77.50, y = 11.80, npc = "Historian Karnik", work = { mapId = 1418, x = 42.10, y = 28.90, note = "Finish the Ironforge threat chain, then kill Ambassador Infernus at Angor Fortress." }, turnin = { mapId = 1455, x = 77.00, y = 9.00, npc = "Advisor Belgrum" } },
				},
			},
			{
				id = 704, name = "Agmond's Fate", minLevel = 30, side = "Alliance",
				start = { mapId = 1432, x = 65.93, y = 65.62, npc = "Prospector Ironband" },
			},
			{
				id = 17, name = "Uldaman Reagent Run", minLevel = 36, side = "Alliance",
				start = { mapId = 1432, x = 37.00, y = 49.00, npc = "Ghak Healtouch" },
			},
			{
				id = 2342, name = "Reclaimed Treasures", minLevel = 33, side = "Horde",
				start = { mapId = 1458, x = 62.00, y = 48.00, npc = "Patrick Garrett" },
			},
			{
				id = 2202, name = "Uldaman Reagent Run", minLevel = 36, side = "Horde",
				start = { mapId = 1418, x = 3.00, y = 46.00, npc = "Jarkal Mossmeld" },
			},
			{
				id = 2283, name = "Necklace Recovery", minLevel = 37, side = "Horde",
				start = { mapId = 1454, x = 59.50, y = 36.60, npc = "Dran Droffers" },
				tip = "Dran Droffers wants a necklace found inside Uldaman.",
			},
			{
				id = 2198, name = "The Shattered Necklace", minLevel = 37, side = "Alliance",
				drop = true,
				tip = "The shattered necklace drops from Shadowforge dwarves outside Uldaman.",
			},
			{
				id = 2278, name = "The Platinum Discs", minLevel = 40,
				inside = true,
				tip = "The Discs of Norgannon sit in the chamber after Archaedas.",
			},
		},
	},
	{
		id = "zf",
		name = "Zul'Farrak",
		icon = "Interface\\Icons\\INV_Misc_Head_Troll_02",
		minLevel = 44,
		maxLevel = 54,
		mapId = 1446,
		x = 39.50,
		y = 21.30,
		place = "Tanaris, Zul'Farrak",
		quests = {
			{
				id = 2768, name = "Divino-matic Rod", minLevel = 40,
				start = { mapId = 1446, x = 52.00, y = 28.00, npc = "Chief Engineer Bilgewhizzle" },
			},
			{
				id = 2865, name = "Scarab Shells", minLevel = 40,
				start = { mapId = 1446, x = 51.00, y = 26.00, npc = "Tran'rek" },
			},
			{
				id = 3042, name = "Troll Temper", minLevel = 40,
				start = { mapId = 1446, x = 51.00, y = 28.00, npc = "Trenton Lighthammer" },
			},
			{
				id = 2846, name = "Tiara of the Deep", minLevel = 40,
				start = { mapId = 1445, x = 46.00, y = 57.00, npc = "Tabetha" },
			},
			{
				id = 2770, name = "Gahz'rilla", minLevel = 40,
				start = { mapId = 1441, x = 78.00, y = 77.00, npc = "Wizzle Brassbolts" },
			},
			{
				id = 3527, name = "The Prophecy of Mosh'aru", minLevel = 40,
				start = { mapId = 1446, x = 67.00, y = 22.00, npc = "Yeh'kinya" },
			},
			{
				id = 2936, name = "The Spider God", minLevel = 40, side = "Horde",
				start = { mapId = 1411, x = 56.00, y = 74.00, npc = "Master Gadrin" },
			},
			{
				id = 96775, name = "Zum'rah's Head", minLevel = 42, side = "Horde",
				start = { mapId = 1412, x = 32.50, y = 20.60, npc = "Mazu'kon" },
			},
			{
				id = 2991, name = "Nekrum's Medallion", minLevel = 40, side = "Alliance",
				start = { mapId = 1419, x = 66.90, y = 19.47, npc = "Thadius Grimshade" },
			},
			{
				id = 96770, name = "The Witch Doctor's Head", minLevel = 39, side = "Alliance",
				start = { mapId = 1416, x = 15.40, y = 73.80, npc = "Archmage Lan'dalock" },
			},
		},
	},
	{
		id = "marawicked",
		name = "Maraudon: Wicked Grotto",
		icon = "Interface\\Icons\\Spell_Nature_NatureTouchGrow",
		minLevel = 45,
		maxLevel = 53,
		mapId = 1443,
		x = 29.20,
		y = 62.50,
		place = "Desolace, purple path inside Maraudon",
		quests = {
			{
				id = 7028, name = "Twisted Evils", minLevel = 41,
				start = { mapId = 1443, x = 62.00, y = 39.00, npc = "Willow" },
			},
			{
				id = 7067, name = "The Pariah's Instructions", minLevel = 39,
				start = { mapId = 1443, x = 50.42, y = 86.65, npc = "Centaur Pariah" },
			},
			{
				id = 7044, name = "Legends of Maraudon", minLevel = 41,
				inside = true,
				tip = "Cavindra waits outside the inner instance. The Celebrian Diamond comes from Lord Vyletongue on this purple path.",
			},
			{
				id = 93404, name = "Rot and Regret", minLevel = 35,
				start = { mapId = 2652, x = 69.60, y = 71.80, npc = "Woodwyrd" },
			},
			{
				id = 7068, name = "Shadowshard Fragments", minLevel = 39, side = "Horde",
				start = { mapId = 1454, x = 39.00, y = 86.00, npc = "Uthel'nay" },
			},
			{
				id = 7029, name = "Vyletongue Corruption", minLevel = 41, side = "Horde",
				start = { mapId = 1443, x = 23.00, y = 70.00, npc = "Vark Battlescar" },
			},
			{
				id = 7064, name = "Corruption of Earth and Seed", minLevel = 45, side = "Horde",
				start = { mapId = 1443, x = 26.87, y = 77.67, npc = "Selendra" },
			},
			{
				id = 96776, name = "An'she's Radiance", minLevel = 43, side = "Horde",
				start = { mapId = 1412, x = 32.60, y = 24.00, npc = "Olana Brighthoof" },
			},
			{
				id = 7070, name = "Shadowshard Fragments", minLevel = 39, side = "Alliance",
				start = { mapId = 1445, x = 66.00, y = 49.00, npc = "Archmage Tervosh" },
			},
			{
				id = 7041, name = "Vyletongue Corruption", minLevel = 41, side = "Alliance",
				start = { mapId = 1443, x = 68.50, y = 8.88, npc = "Talendria" },
			},
			{
				id = 7065, name = "Corruption of Earth and Seed", minLevel = 45, side = "Alliance",
				start = { mapId = 1443, x = 63.83, y = 10.67, npc = "Keeper Marandis" },
			},
		},
	},
	{
		id = "marafoul",
		name = "Maraudon: Foulspore Cavern",
		icon = "Interface\\Icons\\Spell_Nature_NatureTouchGrow",
		minLevel = 45,
		maxLevel = 53,
		mapId = 1443,
		x = 29.20,
		y = 62.50,
		place = "Desolace, orange path inside Maraudon",
		quests = {
			{
				id = 7028, name = "Twisted Evils", minLevel = 41,
				start = { mapId = 1443, x = 62.00, y = 39.00, npc = "Willow" },
			},
			{
				id = 7067, name = "The Pariah's Instructions", minLevel = 39,
				start = { mapId = 1443, x = 50.42, y = 86.65, npc = "Centaur Pariah" },
			},
			{
				id = 7044, name = "Legends of Maraudon", minLevel = 41,
				inside = true,
				tip = "Cavindra waits outside the inner instance. The Celebrian Rod comes from Noxxion on this orange path.",
			},
			{
				id = 93404, name = "Rot and Regret", minLevel = 35,
				start = { mapId = 2652, x = 69.60, y = 71.80, npc = "Woodwyrd" },
			},
			{
				id = 7068, name = "Shadowshard Fragments", minLevel = 39, side = "Horde",
				start = { mapId = 1454, x = 39.00, y = 86.00, npc = "Uthel'nay" },
			},
			{
				id = 7064, name = "Corruption of Earth and Seed", minLevel = 45, side = "Horde",
				start = { mapId = 1443, x = 26.87, y = 77.67, npc = "Selendra" },
			},
			{
				id = 96776, name = "An'she's Radiance", minLevel = 43, side = "Horde",
				start = { mapId = 1412, x = 32.60, y = 24.00, npc = "Olana Brighthoof" },
			},
			{
				id = 7070, name = "Shadowshard Fragments", minLevel = 39, side = "Alliance",
				start = { mapId = 1445, x = 66.00, y = 49.00, npc = "Archmage Tervosh" },
			},
			{
				id = 7065, name = "Corruption of Earth and Seed", minLevel = 45, side = "Alliance",
				start = { mapId = 1443, x = 63.83, y = 10.67, npc = "Keeper Marandis" },
			},
		},
	},
	{
		id = "marafalls",
		name = "Maraudon: Earth Song Falls",
		icon = "Interface\\Icons\\Spell_Nature_NatureTouchGrow",
		minLevel = 48,
		maxLevel = 57,
		mapId = 1443,
		x = 29.20,
		y = 62.50,
		place = "Desolace, inner Maraudon past Celebras",
		quests = {
			{
				id = 7028, name = "Twisted Evils", minLevel = 41,
				start = { mapId = 1443, x = 62.00, y = 39.00, npc = "Willow" },
			},
			{
				id = 7044, name = "Legends of Maraudon", minLevel = 41,
				inside = true,
				tip = "Cavindra waits outside the inner instance. Both outer wings feed this chain.",
			},
			{
				id = 7046, name = "The Scepter of Celebras", minLevel = 41,
				inside = true,
				tip = "Celebras the Redeemed offers this after Legends of Maraudon.",
			},
			{
				id = 7066, name = "Seed of Life", minLevel = 39,
				inside = true,
				tip = "Zaetar's spirit appears after Princess Theradras falls.",
			},
			{
				id = 7064, name = "Corruption of Earth and Seed", minLevel = 45, side = "Horde",
				start = { mapId = 1443, x = 26.87, y = 77.67, npc = "Selendra" },
			},
			{
				id = 96776, name = "An'she's Radiance", minLevel = 43, side = "Horde",
				start = { mapId = 1412, x = 32.60, y = 24.00, npc = "Olana Brighthoof" },
			},
			{
				id = 7065, name = "Corruption of Earth and Seed", minLevel = 45, side = "Alliance",
				start = { mapId = 1443, x = 63.83, y = 10.67, npc = "Keeper Marandis" },
			},
		},
	},
	{
		id = "alcaz",
		name = "Alcaz Prison",
		icon = "Interface\\Icons\\INV_Misc_Key_03",
		minLevel = 48,
		maxLevel = 53,
		mapId = 1445,
		x = 75.30,
		y = 14.10,
		place = "Dustwallow Marsh, Alcaz Island keep",
		quests = {
			{
				id = 96335, name = "The Man in the Iron Chains", minLevel = 48,
				inside = true,
				tip = "Mason Connery appears after the last boss if The Questioner is still alive.",
			},
			{
				id = 96381, name = "A Bit of Wet Work", minLevel = 48, side = "Alliance",
				start = { mapId = 1445, x = 63.40, y = 42.40, npc = "Sully McCleary" },
			},
			{
				id = 95262, name = "The Secret Prison", minLevel = 48, side = "Alliance",
				start = { mapId = 1445, x = 63.40, y = 42.40, npc = "Sully McCleary" },
			},
			{
				id = 96772, name = "The Dragon's Journal", minLevel = 46, side = "Alliance",
				start = { mapId = 1416, x = 15.40, y = 73.80, npc = "Archmage Lan'dalock" },
			},
			{
				id = 95309, name = "No Orc Left Behind", minLevel = 48, side = "Horde",
				start = { mapId = 1445, x = 70.30, y = 19.10, npc = "Sergeant Ulka" },
			},
			{
				id = 96332, name = "A Little Payback", minLevel = 48, side = "Horde",
				start = { mapId = 1445, x = 70.30, y = 19.10, npc = "Sergeant Ulka" },
			},
			{
				id = 96334, name = "Blood Red Bandanas", minLevel = 48, side = "Horde",
				start = { mapId = 1445, x = 70.30, y = 19.10, npc = "Sergeant Ulka" },
			},
		},
	},
	{
		id = "st",
		name = "Sunken Temple",
		icon = "Interface\\Icons\\INV_Misc_Head_Dragon_Green",
		minLevel = 50,
		maxLevel = 60,
		mapId = 1435,
		x = 69.60,
		y = 53.20,
		place = "Swamp of Sorrows, Temple of Atal'Hakkar",
		quests = {
			{
				id = 1446, name = "Jammal'an the Prophet", minLevel = 38,
				start = { mapId = 1425, x = 33.00, y = 75.00, npc = "Atal'ai Exile" },
			},
			{
				id = 3528, name = "The God Hakkar", minLevel = 40,
				start = { mapId = 1446, x = 67.00, y = 22.00, npc = "Yeh'kinya" },
			},
			{
				id = 3446, name = "Into the Depths", minLevel = 46, side = "Horde",
				start = { mapId = 1446, x = 52.70, y = 45.90, npc = "Marvon Rivetseeker" },
				chain = {
					{ id = 3380, name = "The Sunken Temple", mapId = 1444, x = 74.40, y = 43.40, npc = "Witch Doctor Uzer'i", turnin = { mapId = 1446, x = 52.70, y = 45.90, npc = "Marvon Rivetseeker" } },
					{ id = 3444, name = "The Stone Circle", mapId = 1446, x = 52.70, y = 45.90, npc = "Marvon Rivetseeker", work = { mapId = 1413, x = 62.00, y = 38.00, note = "Recover Marvon's stone circle from his chest in Ratchet, then return to Tanaris." } },
				},
			},
			{
				id = 3446, name = "Into the Depths", minLevel = 46, side = "Alliance",
				start = { mapId = 1446, x = 52.70, y = 45.90, npc = "Marvon Rivetseeker" },
				chain = {
					{ id = 3445, name = "The Sunken Temple", mapId = 1444, x = 31.80, y = 45.60, npc = "Angelas Moonbreeze", turnin = { mapId = 1446, x = 52.70, y = 45.90, npc = "Marvon Rivetseeker" } },
					{ id = 3444, name = "The Stone Circle", mapId = 1446, x = 52.70, y = 45.90, npc = "Marvon Rivetseeker", work = { mapId = 1413, x = 62.00, y = 38.00, note = "Recover Marvon's stone circle from his chest in Ratchet, then return to Tanaris." } },
				},
			},
			{
				id = 3447, name = "Secret of the Circle", minLevel = 46, side = "Horde",
				start = { mapId = 1446, x = 52.70, y = 45.90, npc = "Marvon Rivetseeker" },
				chain = {
					{ id = 3380, name = "The Sunken Temple", mapId = 1444, x = 74.40, y = 43.40, npc = "Witch Doctor Uzer'i", turnin = { mapId = 1446, x = 52.70, y = 45.90, npc = "Marvon Rivetseeker" } },
					{ id = 3444, name = "The Stone Circle", mapId = 1446, x = 52.70, y = 45.90, npc = "Marvon Rivetseeker" },
				},
			},
			{
				id = 3447, name = "Secret of the Circle", minLevel = 46, side = "Alliance",
				start = { mapId = 1446, x = 52.70, y = 45.90, npc = "Marvon Rivetseeker" },
				chain = {
					{ id = 3445, name = "The Sunken Temple", mapId = 1444, x = 31.80, y = 45.60, npc = "Angelas Moonbreeze", turnin = { mapId = 1446, x = 52.70, y = 45.90, npc = "Marvon Rivetseeker" } },
					{ id = 3444, name = "The Stone Circle", mapId = 1446, x = 52.70, y = 45.90, npc = "Marvon Rivetseeker" },
				},
			},
			{
				id = 3373, name = "The Essence of Eranikus", minLevel = 48,
				drop = true,
				tip = "The essence drops from the Shade of Eranikus.",
			},
			{
				id = 1445, name = "The Temple of Atal'Hakkar", minLevel = 38, side = "Horde",
				start = { mapId = 1435, x = 47.93, y = 54.78, npc = "Fel'zerul" },
			},
			{
				id = 1475, name = "Into The Temple of Atal'Hakkar", minLevel = 38, side = "Alliance",
				start = { mapId = 1453, x = 69.45, y = 40.40, npc = "Brohann Caskbelly" },
			},
		},
	},
	{
		id = "brd",
		name = "Blackrock Depths",
		icon = "Interface\\Icons\\INV_Misc_Head_Dwarf_01",
		minLevel = 52,
		maxLevel = 60,
		mapId = 1427,
		x = 27.10,
		y = 72.50,
		place = "Searing Gorge, Blackrock Mountain",
		quests = {
			{
				id = 4136, name = "Ribbly Screwspigot", minLevel = 48,
				start = { mapId = 1428, x = 66.00, y = 21.00, npc = "Yuka Screwspigot" },
			},
			{
				id = 4123, name = "The Heart of the Mountain", minLevel = 50,
				start = { mapId = 1428, x = 65.00, y = 23.00, npc = "Maxwort Uberglint" },
			},
			{
				id = 3801, name = "Dark Iron Legacy", minLevel = 48,
				start = { mapId = 1428, x = 29.00, y = 28.90, npc = "Franclorn Forgewright" },
			},
			{
				id = 4201, name = "The Love Potion", minLevel = 50,
				inside = true,
				tip = "Mistress Nagmara offers this in the Grim Guzzler.",
			},
			{
				id = 4024, name = "A Taste of Flame", minLevel = 52,
				start = { mapId = 1428, x = 95.00, y = 31.00, npc = "Cyrus Therepentous" },
			},
			{
				id = 4081, name = "KILL ON SIGHT: Dark Iron Dwarves", minLevel = 48, side = "Horde",
				start = { mapId = 1418, x = 4.00, y = 47.00, npc = "Wanted poster" },
			},
			{
				id = 4134, name = "Lost Thunderbrew Recipe", minLevel = 50, side = "Horde",
				start = { mapId = 1418, x = 3.00, y = 48.00, npc = "Shadowmage Vivian Lagrave" },
			},
			{
				id = 3907, name = "Disharmony of Fire", minLevel = 48, side = "Horde",
				start = { mapId = 1418, x = 3.60, y = 48.00, npc = "Thunderheart" },
			},
			{
				id = 3981, name = "Commander Gor'shak", minLevel = 48, side = "Horde",
				start = { mapId = 1418, x = 6.00, y = 47.00, npc = "Galamav the Marksman" },
			},
			{
				id = 4132, name = "Operation: Death to Angerforge", minLevel = 52, side = "Horde",
				start = { mapId = 1418, x = 6.00, y = 47.00, npc = "Warlord Goretooth" },
			},
			{
				id = 4003, name = "The Royal Rescue", minLevel = 48, side = "Horde",
				start = { mapId = 1454, x = 32.00, y = 38.00, npc = "Thrall" },
			},
			{
				id = 4263, name = "Incendius!", minLevel = 48, side = "Alliance",
				start = { mapId = 1428, x = 85.00, y = 70.00, npc = "Jalinda Sprig" },
			},
			{
				id = 4286, name = "The Good Stuff", minLevel = 50, side = "Alliance",
				start = { mapId = 1428, x = 84.00, y = 68.00, npc = "Oralius" },
			},
			{
				id = 4126, name = "Hurley Blackbreath", minLevel = 50, side = "Alliance",
				start = { mapId = 1426, x = 46.00, y = 52.00, npc = "Ragnar Thunderbrew" },
			},
			{
				id = 4341, name = "Kharan Mighthammer", minLevel = 50, side = "Alliance",
				start = { mapId = 1455, x = 39.00, y = 56.00, npc = "King Magni Bronzebeard" },
			},
			{
				id = 4241, name = "Marshal Windsor", minLevel = 48, side = "Alliance",
				start = { mapId = 1428, x = 84.74, y = 69.02, npc = "Marshal Maxwell" },
			},
			{
				id = 4322, name = "Jail Break!", minLevel = 50, side = "Alliance",
				inside = true,
				tip = "Marshal Windsor offers this from his cell after the Alliance rescue chain.",
			},
		},
	},
	{
		id = "blackmaw",
		name = "Blackmaw Hold",
		icon = "Interface\\Icons\\Ability_Hunter_Pet_Bear",
		minLevel = 55,
		maxLevel = 60,
		mapId = 1447,
		x = 38.70,
		y = 33.40,
		place = "Azshara, furbolg tunnel west of Timbermaw",
		quests = {
			{
				id = 97327, name = "Blackmaw Pouches", minLevel = 55,
				start = { mapId = 1447, x = 42.00, y = 38.80, npc = "Ekkal" },
			},
			{
				id = 92066, name = "The Twin Bears", minLevel = 47,
				start = { mapId = 1447, x = 41.40, y = 20.00, npc = "Lorekeeper Nok" },
			},
			{
				id = 92069, name = "Claws That Rend, Tusks that Gore", minLevel = 45,
				start = { mapId = 1447, x = 42.40, y = 42.70, npc = "Ogtinc" },
			},
			{
				id = 92067, name = "Feeding Time!", minLevel = 45,
				inside = true,
				tip = "The Flesh-Eating Lasher inside Blackmaw Hold takes fel-tainted flesh.",
			},
			{
				id = 92065, name = "Blackmaw Reclamation", minLevel = 47,
				start = { mapId = 1447, x = 42.40, y = 20.20, npc = "Gatekeeper Rageroar" },
			},
			{
				id = 92070, name = "A Lost Memento", minLevel = 47,
				drop = true,
				tip = "The feathered charm necklace drops inside Blackmaw Hold.",
			},
			{
				id = 92344, name = "Get to the Roots of It", minLevel = 45, side = "Alliance",
				start = { mapId = 1457, x = 35.00, y = 8.00, npc = "Mathrengyl Bearwalker" },
			},
			{
				id = 97173, name = "Blackmaw Magic", minLevel = 52, side = "Alliance",
				start = { mapId = 1416, x = 15.30, y = 73.90, npc = "Archmage Timear" },
			},
			{
				id = 92343, name = "Get to the Roots of It", minLevel = 45, side = "Horde",
				start = { mapId = 1456, x = 75.70, y = 31.00, npc = "Nara Wildmane" },
			},
			{
				id = 97198, name = "Blackmaw Magic", minLevel = 52, side = "Horde",
				start = { mapId = 1412, x = 33.40, y = 22.60, npc = "Muln Earthfury" },
			},
		},
	},
	{
		id = "lbrs",
		name = "Lower Blackrock Spire",
		icon = "Interface\\Icons\\INV_Misc_Head_Orc_01",
		minLevel = 55,
		maxLevel = 60,
		mapId = 1428,
		x = 33.20,
		y = 24.90,
		place = "Burning Steppes, Blackrock Spire",
		quests = {
			{
				id = 4862, name = "En-Ay-Es-Tee-Why", minLevel = 55,
				start = { mapId = 1428, x = 65.89, y = 21.92, npc = "Kibler" },
			},
			{
				id = 4729, name = "Kibler's Exotic Pets", minLevel = 55,
				start = { mapId = 1428, x = 65.89, y = 21.92, npc = "Kibler" },
			},
			{
				id = 4866, name = "Mother's Milk", minLevel = 55,
				start = { mapId = 1428, x = 65.00, y = 23.00, npc = "Ragged John" },
			},
			{
				id = 4867, name = "Urok Doomhowl", minLevel = 55,
				inside = true,
				tip = "Warosh patrols near the start of Lower Blackrock Spire.",
			},
			{
				id = 4742, name = "Seal of Ascension", minLevel = 57,
				inside = true,
				tip = "Find the Scarshield Infiltrator inside. The unadorned seal and the three gemstones drop there too.",
			},
			{
				id = 4788, name = "The Final Tablets", minLevel = 40,
				start = { mapId = 1446, x = 66.00, y = 24.00, npc = "Prospector Ironboot" },
			},
			{
				id = 4724, name = "The Pack Mistress", minLevel = 55, side = "Horde",
				start = { mapId = 1418, x = 6.00, y = 47.00, npc = "Galamav the Marksman" },
			},
			{
				id = 4981, name = "Operative Bijou", minLevel = 55, side = "Horde",
				start = { mapId = 1418, x = 5.88, y = 47.63, npc = "Lexlort" },
			},
			{
				id = 4903, name = "Warlord's Command", minLevel = 55, side = "Horde",
				start = { mapId = 1418, x = 5.00, y = 47.00, npc = "Warlord Goretooth" },
			},
			{
				id = 4701, name = "Put Her Down", minLevel = 55, side = "Alliance",
				start = { mapId = 1428, x = 85.00, y = 69.00, npc = "Helendis Riverhorn" },
			},
			{
				id = 5081, name = "Maxwell's Mission", minLevel = 55, side = "Alliance",
				start = { mapId = 1428, x = 84.74, y = 69.02, npc = "Marshal Maxwell" },
			},
			{
				id = 5089, name = "General Drakkisath's Command", minLevel = 55, side = "Alliance",
				drop = true,
				tip = "The command letter drops from Overlord Wyrmthalak. Take it to Marshal Maxwell.",
			},
		},
	},
	{
		id = "shaper",
		name = "The Shaper's Terrace",
		icon = "Interface\\Icons\\INV_Misc_Gem_Diamond_01",
		minLevel = 58,
		maxLevel = 60,
		mapId = 1449,
		x = 48.10,
		y = 6.10,
		place = "Un'Goro Crater, above Marshal's Refuge",
		quests = {
			{
				id = 95924, name = "Panic at the Digsite", minLevel = 55, side = "Alliance",
				start = { mapId = 1455, x = 71.40, y = 16.00, npc = "Curator Thorius" },
			},
			{
				id = 95925, name = "Mapping the Way Forward", minLevel = 55, side = "Alliance",
				start = { mapId = 1455, x = 71.40, y = 16.00, npc = "Curator Thorius" },
			},
			{
				id = 95790, name = "Digestible Research", minLevel = 55, side = "Alliance",
				drop = true,
				tip = "The torn field journal sits at the abandoned camp just inside the terrace.",
			},
			{
				id = 95928, name = "Crystalline Elements", minLevel = 55, side = "Horde",
				start = { mapId = 1412, x = 34.90, y = 22.00, npc = "Mayena Earthseeker" },
			},
			{
				id = 97049, name = "Essence of Seeping Slimes", minLevel = 55, side = "Horde",
				start = { mapId = 1458, x = 47.30, y = 72.40, npc = "Chemist Fuely" },
			},
			{
				id = 95926, name = "The Dark Crystal", minLevel = 55, side = "Horde",
				start = { mapId = 1458, x = 49.30, y = 69.90, npc = "Master Apothecary Faranell" },
			},
		},
	},
	{
		id = "ubrs",
		name = "Upper Blackrock Spire",
		icon = "Interface\\Icons\\INV_Misc_Head_Dragon_Black",
		minLevel = 58,
		maxLevel = 60,
		mapId = 1428,
		x = 33.20,
		y = 24.90,
		place = "Burning Steppes, Blackrock Spire",
		quests = {
			{
				id = 4735, name = "Egg Collection", minLevel = 57,
				start = { mapId = 1428, x = 65.24, y = 24.00, npc = "Tinkee Steamboil" },
				chain = {
					{ id = 4734, name = "Egg Freezing", mapId = 1428, x = 65.24, y = 24.00, npc = "Tinkee Steamboil" },
				},
			},
			{
				id = 5160, name = "The Matron Protectorate", minLevel = 57,
				inside = true,
				tip = "Awbee waits on a ledge after Blackhand.",
			},
			{
				id = 7761, name = "Blackhand's Command", minLevel = 55,
				drop = true,
				tip = "Blackhand's Command drops from the Scarshield Quartermaster.",
			},
			{
				id = 4768, name = "The Darkstone Tablet", minLevel = 57, side = "Horde",
				start = { mapId = 1418, x = 3.00, y = 48.00, npc = "Shadowmage Vivian Lagrave" },
			},
			{
				id = 4974, name = "For The Horde!", minLevel = 55, side = "Horde",
				start = { mapId = 1454, x = 31.80, y = 37.80, npc = "Thrall" },
				chain = {
					{ id = 4903, name = "Warlord's Command", mapId = 1418, x = 5.00, y = 47.00, npc = "Warlord Goretooth" },
				},
			},
			{
				id = 4764, name = "Doomrigger's Clasp", minLevel = 57, side = "Alliance",
				start = { mapId = 1428, x = 84.00, y = 69.00, npc = "Mayara Brightwing" },
			},
			{
				id = 5102, name = "General Drakkisath's Demise", minLevel = 55, side = "Alliance",
				start = { mapId = 1428, x = 84.74, y = 69.02, npc = "Marshal Maxwell" },
			},
		},
	},
	{
		id = "dme",
		name = "Dire Maul East",
		icon = "Interface\\Icons\\INV_Misc_Head_Elf_01",
		minLevel = 55,
		maxLevel = 60,
		mapId = 1444,
		x = 64.80,
		y = 30.20,
		place = "Feralas, Warpwood Quarter",
		quests = {
			{
				id = 7441, name = "Pusillin and the Elder Azj'Tordin", minLevel = 54,
				start = { mapId = 1444, x = 76.00, y = 37.00, npc = "Azj'Tordin" },
			},
			{
				id = 5526, name = "Shards of the Felvine", minLevel = 56,
				start = { mapId = 1450, x = 51.60, y = 44.80, npc = "Rabine Saturna" },
				chain = {
					{ id = 5527, name = "A Reliquary of Purity", mapId = 1450, x = 51.60, y = 44.80, npc = "Rabine Saturna", work = { mapId = 1451, x = 63.00, y = 50.00, note = "Find the Reliquary of Purity in Southwind Village in Silithus, then return it to Rabine Saturna." } },
				},
			},
			{
				id = 7463, name = "Arcane Refreshment", minLevel = 60, class = "mage",
				inside = true,
				tip = "Lorekeeper Lydros in the Athenaeum wants Hydrospawn's essence from the East wing.",
			},
			{
				id = 7489, name = "Lethtendris's Web", minLevel = 54, side = "Horde",
				start = { mapId = 1444, x = 76.00, y = 43.00, npc = "Talo Thornhoof" },
			},
			{
				id = 7488, name = "Lethtendris's Web", minLevel = 54, side = "Alliance",
				start = { mapId = 1444, x = 30.00, y = 46.00, npc = "Latronicus Moonspear" },
			},
		},
	},
	{
		id = "dmw",
		name = "Dire Maul West",
		icon = "Interface\\Icons\\INV_Misc_Head_Elf_01",
		minLevel = 55,
		maxLevel = 60,
		mapId = 1444,
		x = 60.30,
		y = 30.20,
		place = "Feralas, Capital Gardens. Crescent Key from East",
		quests = {
			{
				id = 7461, name = "The Madness Within", minLevel = 56,
				inside = true,
				tip = "The Shen'dralar Ancient waits on the second floor of Dire Maul West.",
			},
			{
				id = 7507, name = "Nostro's Compendium", minLevel = 60,
				drop = true,
				tip = "The compendium starts from a dusty tome in the West wing library. Take it to Lorekeeper Lydros.",
			},
		},
	},
	{
		id = "dmn",
		name = "Dire Maul North",
		icon = "Interface\\Icons\\INV_Misc_Head_Elf_01",
		minLevel = 55,
		maxLevel = 60,
		mapId = 1444,
		x = 62.50,
		y = 24.90,
		place = "Feralas, Gordok Commons. Crescent Key from East",
		quests = {
			{
				id = 5525, name = "Free Knot!", minLevel = 56,
				inside = true,
				tip = "Knot Thimblejack waits in Dire Maul North.",
			},
			{
				id = 5518, name = "The Gordok Ogre Suit", minLevel = 56,
				inside = true,
				tip = "Knot Thimblejack also wants the cloth, leather, threads, and ogre tannin for the suit.",
			},
			{
				id = 5528, name = "The Gordok Taste Test", minLevel = 56,
				inside = true,
				tip = "Stomper Kreeg offers this after a tribute run that leaves him alive.",
			},
			{
				id = 7703, name = "Unfinished Gordok Business", minLevel = 56,
				inside = true,
				tip = "Captain Kromcrush offers this after a tribute run. The gauntlet sits behind Prince Tortheldrin in the West wing.",
			},
			{
				id = 7481, name = "Elven Legends", minLevel = 54, side = "Horde",
				start = { mapId = 1444, x = 74.40, y = 44.00, npc = "Sage Korolusk" },
			},
			{
				id = 7482, name = "Elven Legends", minLevel = 54, side = "Alliance",
				start = { mapId = 1444, x = 31.00, y = 43.00, npc = "Scholar Runethorn" },
			},
		},
	},
	{
		id = "scholo",
		name = "Scholomance",
		icon = "Interface\\Icons\\INV_Misc_Book_06",
		minLevel = 58,
		maxLevel = 60,
		mapId = 1422,
		x = 69.70,
		y = 73.40,
		place = "Western Plaguelands, Caer Darrow",
		quests = {
			{
				id = 5382, name = "Doctor Theolen Krastinov, the Butcher", minLevel = 55,
				start = { mapId = 1422, x = 70.00, y = 73.00, npc = "Eva Sarkhoff" },
			},
			{
				id = 5383, name = "Krastinov's Bag of Horrors", minLevel = 55,
				start = { mapId = 1422, x = 70.00, y = 73.00, npc = "Eva Sarkhoff" },
				chain = {
					{ id = 5382, name = "Doctor Theolen Krastinov, the Butcher", mapId = 1422, x = 70.00, y = 73.00, npc = "Eva Sarkhoff" },
				},
			},
			{
				id = 5384, name = "Kirtonos the Herald", minLevel = 55,
				start = { mapId = 1422, x = 70.00, y = 73.00, npc = "Eva Sarkhoff" },
				chain = {
					{ id = 5383, name = "Krastinov's Bag of Horrors", mapId = 1422, x = 70.00, y = 73.00, npc = "Eva Sarkhoff" },
				},
			},
			{
				id = 4771, name = "Dawn's Gambit", minLevel = 57,
				start = { mapId = 1423, x = 71.66, y = 49.94, npc = "Betina Bigglezink" },
			},
			{
				id = 5529, name = "Plagued Hatchlings", minLevel = 55,
				start = { mapId = 1423, x = 71.66, y = 49.94, npc = "Betina Bigglezink" },
			},
			{
				id = 5466, name = "The Lich, Ras Frostwhisper", minLevel = 57,
				start = { mapId = 1422, x = 70.00, y = 74.00, npc = "Magistrate Marduke" },
			},
			{
				id = 5341, name = "Barov Family Fortune", minLevel = 52, side = "Horde",
				start = { mapId = 1420, x = 83.00, y = 71.00, npc = "Alexi Barov" },
			},
			{
				id = 5343, name = "Barov Family Fortune", minLevel = 52, side = "Alliance",
				start = { mapId = 1422, x = 43.00, y = 83.00, npc = "Weldon Barov" },
			},
		},
	},
	{
		id = "stratlive",
		name = "Stratholme Live",
		icon = "Interface\\Icons\\INV_Misc_Head_Scourge_01",
		minLevel = 58,
		maxLevel = 60,
		mapId = 1423,
		x = 26.50,
		y = 10.40,
		place = "Eastern Plaguelands, Stratholme main gate",
		quests = {
			{
				id = 5214, name = "The Great Ezra Grimm", minLevel = 55,
				start = { mapId = 1423, x = 70.88, y = 48.43, npc = "Smokey LaRue" },
			},
			{
				id = 5251, name = "The Archivist", minLevel = 55,
				start = { mapId = 1423, x = 71.63, y = 50.09, npc = "Duke Nicholas Zverenhoff" },
			},
			{
				id = 5282, name = "The Restless Souls", minLevel = 55,
				start = { mapId = 1423, x = 11.36, y = 26.60, npc = "Egan" },
			},
			{
				id = 5262, name = "The Truth Comes Crashing Down", minLevel = 55,
				drop = true,
				tip = "The head of Balnazzar starts this after The Archivist.",
			},
			{
				id = 5848, name = "Of Love and Family", minLevel = 52,
				start = { mapId = 1422, x = 65.00, y = 75.00, npc = "Artist Renfray" },
			},
		},
	},
	{
		id = "stratud",
		name = "Stratholme Undead",
		icon = "Interface\\Icons\\INV_Misc_Head_Scourge_01",
		minLevel = 58,
		maxLevel = 60,
		mapId = 1423,
		x = 41.50,
		y = 17.70,
		place = "Eastern Plaguelands, Stratholme service gate",
		quests = {
			{
				id = 5243, name = "Houses of the Holy", minLevel = 55,
				start = { mapId = 1423, x = 71.89, y = 48.29, npc = "Leonid Barthalomew the Revered" },
			},
			{
				id = 5212, name = "The Flesh Does Not Lie", minLevel = 55,
				start = { mapId = 1423, x = 71.66, y = 49.94, npc = "Betina Bigglezink" },
			},
			{
				id = 5213, name = "The Active Agent", minLevel = 55,
				start = { mapId = 1423, x = 71.66, y = 49.94, npc = "Betina Bigglezink" },
				chain = {
					{ id = 5212, name = "The Flesh Does Not Lie", mapId = 1423, x = 71.66, y = 49.94, npc = "Betina Bigglezink" },
				},
			},
			{
				id = 5122, name = "The Medallion of Faith", minLevel = 55,
				inside = true,
				tip = "Aurius waits in the chapel at the start of the undead side.",
			},
			{
				id = 5125, name = "Aurius' Reckoning", minLevel = 55,
				inside = true,
				tip = "Aurius offers this after The Medallion of Faith, then returns during the Baron fight.",
			},
			{
				id = 5263, name = "Above and Beyond", minLevel = 55,
				start = { mapId = 1423, x = 71.63, y = 50.09, npc = "Duke Nicholas Zverenhoff" },
				chain = {
					{ id = 5251, name = "The Archivist", mapId = 1423, x = 71.63, y = 50.09, npc = "Duke Nicholas Zverenhoff" },
					{ id = 5262, name = "The Truth Comes Crashing Down", mapId = 1423, x = 26.50, y = 10.40, npc = "Head of Balnazzar", drop = true, work = { mapId = 1423, x = 26.50, y = 10.40, note = "Finish The Archivist on the Live side, then loot Balnazzar's head and turn it in." } },
				},
			},
			{
				id = 5463, name = "Menethil's Gift", minLevel = 57,
				start = { mapId = 1423, x = 71.89, y = 48.29, npc = "Leonid Barthalomew the Revered" },
				chain = {
					{ id = 5462, name = "The Dying, Ras Frostwhisper", mapId = 1422, x = 70.00, y = 74.00, npc = "Magistrate Marduke", turnin = { mapId = 1423, x = 71.89, y = 48.29, npc = "Leonid Barthalomew the Revered" } },
				},
			},
			{
				id = 6163, name = "Ramstein", minLevel = 56, side = "Horde",
				start = { mapId = 1423, x = 22.23, y = 63.51, npc = "Nathanos Blightcaller" },
			},
			{
				id = 8945, name = "Dead Man's Plea", minLevel = 58,
				start = { mapId = 1423, x = 26.11, y = 11.30, npc = "Anthion Harmon" },
			},
		},
	},
}

local notes = {
	[483] = { about = "Athridas Bearmantle in Dolanaar wants the four relics from the chests inside Ban'ethil. Gnarlpine Corruption comes first." },
	[2541] = { about = "Oben Rageclaw inside Ban'ethil wants a shaman voodoo charm from the Gnarlpine." },
	[2561] = { about = "After the charm is studied, Oben asks you to free his body deeper in the den." },
	[99053] = { about = "Sentinel Lynessa Duskblossom is trapped on the lower floor. Walk her out to the road." },
	[98815] = { about = "James Halloran in Menethil wants thicket raptor hides from the Wetlands excavation. Finish Young Crocolisk Skins first." },
	[95772] = { about = "Dorin Songblade in Lakeshire wants word of his brother inside the excavation." },
	[95795] = { about = "Daewyn Songblade lies in a tent inside the excavation. Take the news back to Dorin in Lakeshire." },
	[95646] = { about = "Rethiel the Greenwarden wants the Highland Horror's root core from the excavation." },
	[95647] = { about = "Caitlin Grassman in Menethil wants news of Ardin inside the excavation." },
	[95810] = { about = "The Titan Relic from the last excavation boss goes to Prospector Whelgar." },
	[95697] = { about = "Borstan in Orgrimmar wants thicket raptor meat from the Wetlands excavation." },
	[95682] = { about = "The Deathstalker Agent in the Wetlands hills wants the Dragonmaw cleared from the excavation." },
	[95664] = { about = "The Titan Relic from the last excavation boss goes to Elder Rise in Thunder Bluff." },
	[96986] = { about = "Melisara in Tarren Mill wants Atrexis the Grave Knight killed in the City of Dalaran." },
	[96988] = { about = "Doctor Martin Felben in the Undercity wants cracked sentry cores from Dalaran." },
	[96987] = { about = "Rexxie Copperclutch inside the Dalaran sewers wants a tome from the city libraries." },
	[96984] = { about = "Modera's image outside Dalaran gives the sewer key. The Arcane Mote goes to Tarren Mill." },
	[92489] = { about = "High Sorcerer Andromath in Stormwind wants the mana elemental in Dalaran killed." },
	[92456] = { about = "Shylamiir in Stormwind wants a fel-infused blossom from the City of Dalaran." },
	[92457] = { about = "Modera's image wants the stray arcane remnants in Dalaran culled. An Alarming Request comes first." },
	[92458] = { about = "Modera's image gives the sewer key after An Alarming Request. Return the Arcane Mote to her." },
	[1051] = { about = "Vorrel Sengutz in the Graveyard wing wants his wedding ring recovered." },
	[1048] = { about = "Varimathras in the Undercity wants the Scarlet leaders inside the monastery killed." },
	[1113] = { about = "Faranell wants hearts of zeal from the monastery. Going, Going, Guano! comes first." },
	[1053] = { about = "Raleigh the Devout in Southshore wants the Scarlet leadership broken." },
	[2922] = { about = "Tinkmaster Overspark in Ironforge wants Techbot's brain from Gnomeregan." },
	[2928] = { about = "Shoni the Shilent in Stormwind wants the excavation machines silenced in Gnomeregan." },
	[2924] = { about = "Klockmort Spannerspan in Ironforge wants the artificial parts from Gnomeregan." },
	[2930] = { about = "Master Mechanic Castpipe in Ironforge wants the punch cards from Gnomeregan." },
	[2929] = { about = "High Tinker Mekkatorque wants Thermaplugg stopped in Gnomeregan." },
	[2926] = { about = "Ozzie Togglevolt in Kharanos wants the irradiated samples for Gnogaine." },
	[2962] = { about = "Ozzie wants more green glow after Gnogaine is finished." },
	[2841] = { about = "Nogg in Orgrimmar wants the Gnomeregan rigs wrecked." },
	[2843] = { about = "Scooty in Booty Bay finishes the Horde Gnomeregan lead-in and opens the teleporter." },
	[2951] = { about = "The Sparklematic 5200 inside Gnomeregan takes a grime-encrusted object." },
	[2904] = { about = "Kernobee needs an escort out of Gnomeregan." },
	[2945] = { about = "The grime-encrusted ring starts Return of the Ring after you leave Gnomeregan." },
	[1049] = { about = "Sage Truthseeker in Thunder Bluff wants the fallen's compendium from the Library wing." },
	[1160] = { about = "Parqual Fintallas in the Undercity wants the undead threat book from the Library. The Test of Faith chain comes first." },
	[1050] = { about = "Librarian Mae Paledust in Ironforge wants Mythology of the Titans from the Library." },
	[96800] = { about = "Magus Olvek in Dalaran wants a borrowed tome returned from the Scarlet Library." },
	[96257] = { about = "A Horde library trade inside the monastery wants The Lost Magic of the Runemasters from Doan." },
	[1951] = { about = "Magus Tirth in Thousand Needles wants Rituals of Power from the Library. This is mage work." },
	[1221] = { about = "Mebok Mizzyrix in Ratchet wants blueleaf tubers from Razorfen Kraul. Take the snufflenose kit beside him." },
	[1144] = { about = "Willix the Importer needs an escort out of Razorfen Kraul." },
	[1142] = { about = "Heralath Fallowbrook inside Razorfen Kraul wants Treshala's pendant." },
	[1101] = { about = "Falfindel Waywarder in Feralas wants Charlga's medallion. Lonebrow's Journal comes first." },
	[1102] = { about = "Auld Stonespire in Thunder Bluff wants Charlga Razorflank's heart." },
	[1109] = { about = "Faranell in the Undercity wants kraul guano from the bats past Ramtusk." },
	[6522] = { about = "The Small Scroll from Charlga starts An Unholy Alliance. Take it to Varimathras." },
	[95775] = { about = "Kin'weelay in Grom'gol wants rubbings of the I'lalai tablets in the Drowned City." },
	[95776] = { about = "Commander Aggro'gosh in Grom'gol wants Var'Taka killed in the Drowned City." },
	[96774] = { about = "Mazu'kon in Mulgore wants the Gurubashi idol from Deathless Marrow." },
	[95788] = { about = "Loremaster Dibbs in Southshore wants I'lalai fetishes from the Drowned City." },
	[95787] = { about = "Loremaster Dibbs also wants the I'lalai tablet rubbings." },
	[97130] = { about = "Archmage Timear in Dalaran wants the Gurubashi idol from the Drowned City." },
	[95789] = { about = "Krazek in Booty Bay wants voodoo artifacts from the Saltseer pirates." },
	[95791] = { about = "Krazek wants Captain Dreadrise and his coroners killed." },
	[94982] = { about = "Demar Brant at Farholde Keep wants proof that Mugg fell in Krol'dok Stronghold." },
	[94984] = { about = "Ashe Amberhall at Farholde Keep wants the Tome of Twilight from Krol'dok." },
	[94983] = { about = "Sergeant Riftan at Twilight's Shroud wants cultist bangles from Krol'dok." },
	[96771] = { about = "Ranath Nightstride in Dalaran wants vengeance carried into Krol'dok Stronghold." },
	[94968] = { about = "Krom'rosh in Rom'gar wants proof that Mugg fell in Krol'dok Stronghold." },
	[94972] = { about = "Tran'gul in Rom'gar wants the Tome of Twilight from Krol'dok." },
	[94975] = { about = "Da'grosh outside Krol'dok wants a token of vengeance from the stronghold." },
	[94980] = { about = "The Alliance moulding drops from Tunk inside Krol'dok and opens the key work." },
	[94973] = { about = "The Horde moulding drops from Tunk inside Krol'dok and opens the key work." },
	[94969] = { about = "The Alliance escort out of Krol'dok Stronghold starts inside the dungeon." },
	[95056] = { about = "The Horde escort out of Krol'dok Stronghold starts inside the dungeon." },
	[6626] = { about = "Myriam Moonsinger outside Razorfen Downs wants the Death's Head work started." },
	[3523] = { about = "Belnistrasz in the Murder Pens wants the scourge of the Downs broken." },
	[3525] = { about = "After the pens are clear, Belnistrasz asks the group to escort him to the idol." },
	[3636] = { about = "Archbishop Benedictus in Stormwind wants Amnennar the Coldbringer killed." },
	[96773] = { about = "Archmage Lan'dalock in Dalaran wants the Coldbringer's Eye from Razorfen Downs." },
	[3341] = { about = "Andrew Brownell in the Undercity wants Amnennar the Coldbringer killed." },
	[6521] = { about = "Varimathras sends you to Razorfen Downs after the Kraul scroll is delivered." },
	[97196] = { about = "Sutara Plainstalker in Mulgore wants the Coldbringer's Eye from Razorfen Downs." },
	[2418] = { about = "Rigglefuzz in the Badlands wants the power stones from Uldaman." },
	[709] = { about = "Theldurin the Lost wants the Uldaman doom solved." },
	[2398] = { about = "Prospector Stormpike in Ironforge wants the lost dwarves found in Uldaman." },
	[1360] = { about = "Krom Stoutarm in Ironforge wants the reclaimed treasures from Uldaman." },
	[1139] = { about = "Advisor Belgrum wants the Tablet of Will. The Sign of Hope chain starts from a crumpled map in the Badlands." },
	[2240] = { about = "Baelog's journal inside Uldaman opens the hidden chamber after The Lost Dwarves." },
	[1956] = { about = "Tabetha in Dustwallow wants an obsidian power source from Uldaman. This is mage work." },
	[704] = { about = "Prospector Ironband in Loch Modan wants Agmond's fate learned in Uldaman." },
	[17] = { about = "Ghak Healtouch in Thelsamar wants the Uldaman reagent run finished." },
	[2342] = { about = "Patrick Garrett in the Undercity wants the reclaimed treasures from Uldaman." },
	[2202] = { about = "Jarkal Mossmeld in Kargath wants the Uldaman reagent run finished." },
	[2283] = { about = "Dran Droffers in Orgrimmar sends you to find a necklace lost inside Uldaman. It starts the Horde jewelry chain." },
	[2198] = { about = "The shattered necklace starts the Alliance Uldaman jewelry chain." },
	[2278] = { about = "The Platinum Discs wait in the chamber after Archaedas." },
	[2768] = { about = "Bilgewhizzle in Gadgetzan wants the divino-matic rod from Zul'Farrak." },
	[2865] = { about = "Tran'rek in Gadgetzan wants scarab shells from Zul'Farrak." },
	[3042] = { about = "Trenton Lighthammer in Gadgetzan wants troll temper from the Zul'Farrak cauldrons." },
	[2846] = { about = "Tabetha in Dustwallow wants the tiara of the deep from Zul'Farrak." },
	[2770] = { about = "Wizzle Brassbolts wants Gahz'rilla. One runner needs the mallet from the Hinterlands." },
	[3527] = { about = "Yeh'kinya in Steamwheedle Port wants the Mosh'aru tablets from Zul'Farrak." },
	[2936] = { about = "Master Gadrin in Sen'jin wants the spider god egg from Zul'Farrak." },
	[96775] = { about = "Mazu'kon in Mulgore wants Zum'rah's head from Zul'Farrak." },
	[2991] = { about = "Thadius Grimshade in Nethergarde wants Nekrum's medallion from Zul'Farrak." },
	[96770] = { about = "Archmage Lan'dalock in Dalaran wants Zum'rah's head from Zul'Farrak." },
	[7028] = { about = "Willow in Desolace wants the twisted evils of Maraudon ended." },
	[7067] = { about = "The Centaur Pariah in southern Desolace starts the Maraudon chosen path." },
	[7044] = { about = "Cavindra on the orange side of Maraudon tells the legends that open the inner path." },
	[7046] = { about = "Celebras the Redeemed offers the scepter after the legends are heard." },
	[7066] = { about = "Zaetar's spirit appears after Theradras falls and offers the seed of life." },
	[93404] = { about = "Woodwyrd in Shen'dralas wants Earth Song water from Maraudon to quiet a burning spirit." },
	[7068] = { about = "Uthel'nay in Orgrimmar wants shadowshard fragments from Maraudon." },
	[7029] = { about = "Vark Battlescar in Shadowprey wants Vyletongue's corruption stopped." },
	[7064] = { about = "Selendra south of Shadowprey wants the earth and seed corruption ended." },
	[96776] = { about = "Olana Brighthoof in Mulgore wants An'she's Radiance from Maraudon." },
	[7070] = { about = "Archmage Tervosh in Theramore wants shadowshard fragments from Maraudon." },
	[7041] = { about = "Talendria in Nijel's Point wants Vyletongue's corruption stopped." },
	[7065] = { about = "Keeper Marandis in Nijel's Point wants the earth and seed corruption ended." },
	[96335] = { about = "Mason Connery appears after the last Alcaz boss if The Questioner still lives." },
	[96381] = { about = "Sully McCleary outside Theramore wants the naga tide in Alcaz Prison broken." },
	[95262] = { about = "Sully McCleary wants the secret of Alcaz Prison and the missing king learned." },
	[96772] = { about = "Archmage Lan'dalock in Dalaran wants Zarla's journal from Alcaz Prison." },
	[95309] = { about = "Sergeant Ulka on Alcaz Island wants Commander Folkar found in the prison." },
	[96332] = { about = "Sergeant Ulka wants the naga tide in Alcaz Prison broken." },
	[96334] = { about = "Sergeant Ulka wants blood-red bandanas from the prison guards, then Eitrigg in Orgrimmar." },
	[1446] = { about = "The Atal'ai Exile in the Hinterlands wants Jammal'an the Prophet killed." },
	[3528] = { about = "Yeh'kinya wants the god Hakkar faced in the Sunken Temple." },
	[3446] = { about = "Marvon Rivetseeker in Tanaris wants the temple depths searched. The Sunken Temple lead-in and The Stone Circle come first." },
	[3447] = { about = "Marvon also wants the secret of the circle from the Sunken Temple." },
	[3373] = { about = "The essence of Eranikus drops from the shade in the Sunken Temple." },
	[1445] = { about = "Fel'zerul in Stonard wants the Temple of Atal'Hakkar entered. The Pool of Tears chain comes first." },
	[1475] = { about = "Brohann Caskbelly in Stormwind wants the temple entered. The search chain comes first." },
	[4136] = { about = "Yuka Screwspigot in Flame Crest wants Ribbly stopped in Blackrock Depths." },
	[4123] = { about = "Maxwort Uberglint in Flame Crest wants the heart of the mountain from Blackrock Depths." },
	[3801] = { about = "Franclorn Forgewright's spirit offers the Shadowforge key work. He is visible while you are a ghost." },
	[4201] = { about = "Mistress Nagmara in the Grim Guzzler offers the love potion work." },
	[4024] = { about = "Cyrus Therepentous wants a taste of flame. The long chain starts much earlier." },
	[4081] = { about = "The Kargath wanted poster starts the Horde Dark Iron kill work." },
	[4134] = { about = "Vivian Lagrave in Kargath wants the lost Thunderbrew recipe from Blackrock Depths." },
	[3907] = { about = "Thunderheart in Kargath wants the fire disharmony settled in Blackrock Depths." },
	[3981] = { about = "Galamav the Marksman wants Commander Gor'shak found in the Depths." },
	[4132] = { about = "Warlord Goretooth wants Angerforge killed. The Kargath kill chain comes first." },
	[4003] = { about = "Thrall wants the princess rescued from Blackrock Depths." },
	[4263] = { about = "Jalinda Sprig at Morgan's Vigil wants Incendius killed. Overmaster Pyron comes first." },
	[4286] = { about = "Oralius at Morgan's Vigil wants the good stuff from Blackrock Depths." },
	[4126] = { about = "Ragnar Thunderbrew in Kharanos wants Hurley Blackbreath brought down." },
	[4341] = { about = "King Magni wants Kharan Mighthammer found in Blackrock Depths." },
	[4241] = { about = "Marshal Maxwell wants Marshal Windsor found. The Burning Steppes chain comes first." },
	[4322] = { about = "Marshal Windsor offers Jail Break from his cell after the Alliance rescue chain." },
	[97327] = { about = "Ekkal near Eldarath wants Blackmaw pouches from the hold." },
	[92066] = { about = "Lorekeeper Nok wants the twin bear totems from Blackmaw Hold. Timbermaw standing helps." },
	[92069] = { about = "Ogtinc in Azshara wants the claws and tusks of the two hold beasts." },
	[92067] = { about = "The Flesh-Eating Lasher inside Blackmaw Hold takes fel-tainted flesh." },
	[92065] = { about = "Gatekeeper Rageroar wants Varrox Bleakhoof killed in Blackmaw Hold." },
	[92070] = { about = "The feathered charm necklace starts a return to its owner in Azshara." },
	[92344] = { about = "Mathrengyl Bearwalker in Darnassus wants Nordrassil root caps from Blackmaw Hold." },
	[97173] = { about = "Archmage Timear in Dalaran wants a Blackmaw ritual totem." },
	[92343] = { about = "Nara Wildmane in Thunder Bluff wants Nordrassil root caps from Blackmaw Hold." },
	[97198] = { about = "Muln Earthfury in Mulgore wants a Blackmaw ritual totem." },
	[4862] = { about = "Kibler in Flame Crest wants the spider eggs from Lower Blackrock Spire." },
	[4729] = { about = "Kibler also wants the exotic pets from Lower Blackrock Spire." },
	[4866] = { about = "Ragged John in Flame Crest wants mother spider milk from the Spire." },
	[4867] = { about = "Warosh inside Lower Blackrock Spire wants Urok Doomhowl summoned and killed." },
	[4742] = { about = "The Seal of Ascension is built from drops in Lower Blackrock Spire and opens the upper door." },
	[4788] = { about = "Prospector Ironboot wants the final tablets. The Tanaris tablet chain comes first." },
	[4724] = { about = "Galamav the Marksman wants the Spire pack mistress killed." },
	[4981] = { about = "Lexlort in Kargath wants Operative Bijou found in Lower Blackrock Spire." },
	[4903] = { about = "Warlord Goretooth wants the Spire warlords killed." },
	[4701] = { about = "Helendis Riverhorn at Morgan's Vigil wants the Spire pack mistress killed." },
	[5081] = { about = "Marshal Maxwell wants the Lower Spire command finished." },
	[5089] = { about = "The command letter from Wyrmthalak goes to Marshal Maxwell and opens the upper spire work." },
	[95924] = { about = "Curator Thorius in Ironforge wants the digsite raptors cleared from Shaper's Terrace." },
	[95925] = { about = "Curator Thorius also wants the terrace landmarks mapped with the kit he gives you." },
	[95790] = { about = "The torn field journal at the terrace camp starts Digestible Research." },
	[95928] = { about = "Mayena Earthseeker in Mulgore wants the four terrace crystals." },
	[97049] = { about = "Chemist Fuely in the Undercity wants seeping slime essence from Shaper's Terrace." },
	[95926] = { about = "Faranell wants a drained fragment from the Achromatic Crystal." },
	[4735] = { about = "Tinkee Steamboil wants eggs from Upper Blackrock Spire. Egg Freezing comes first." },
	[5160] = { about = "Awbee offers The Matron Protectorate after Blackhand falls." },
	[7761] = { about = "Blackhand's Command drops on the way through Blackrock Mountain." },
	[4768] = { about = "Vivian Lagrave wants the Darkstone Tablet from Upper Blackrock Spire." },
	[4974] = { about = "Thrall wants Rend Blackhand killed. Warlord's Command comes first." },
	[4764] = { about = "Mayara Brightwing wants Doomrigger's Clasp from Upper Blackrock Spire." },
	[5102] = { about = "Marshal Maxwell wants General Drakkisath killed." },
	[7441] = { about = "Azj'Tordin at Lariss Pavilion wants Pusillin chased through Dire Maul East." },
	[5526] = { about = "Rabine Saturna in Moonglade wants a sealed Felvine shard from Alzzin in Dire Maul East. A Reliquary of Purity comes first." },
	[5527] = { about = "Rabine Saturna in Moonglade wants the Reliquary of Purity from Southwind Village in Silithus." },
	[7463] = { about = "Lorekeeper Lydros in the Athenaeum wants Hydrospawn's essence from Dire Maul East. Mages only." },
	[5525] = { about = "Knot Thimblejack in Dire Maul North needs a gordok shackle key." },
	[5518] = { about = "Knot Thimblejack in Dire Maul North wants the materials for a short-lived ogre suit." },
	[5528] = { about = "After a tribute run, Stomper Kreeg in Dire Maul North offers the Gordok taste test." },
	[7703] = { about = "Captain Kromcrush in Dire Maul North wants the Gauntlet of Gordok Might from Prince Tortheldrin in the West wing." },
	[7461] = { about = "The Shen'dralar Ancient in Dire Maul West wants the madness inside ended." },
	[7507] = { about = "A dusty tome in the West wing library starts Nostro's Compendium. Take the book to Lorekeeper Lydros." },
	[7489] = { about = "Talo Thornhoof in Camp Mojache wants Lethtendris's web from Dire Maul East." },
	[7481] = { about = "Sage Korolusk in Camp Mojache wants the Elven Legends book from Dire Maul North." },
	[7488] = { about = "Latronicus Moonspear at Feathermoon wants Lethtendris's web from Dire Maul East." },
	[7482] = { about = "Scholar Runethorn at Feathermoon wants the Elven Legends book from Dire Maul North." },
	[5382] = { about = "Eva Sarkhoff at Caer Darrow wants the Butcher killed in Scholomance." },
	[5383] = { about = "Eva Sarkhoff wants Krastinov's bag after the Butcher falls." },
	[5384] = { about = "Eva later sends you to summon Kirtonos with the spectral essence." },
	[4771] = { about = "Betina Bigglezink at Light's Hope wants Dawn's Gambit finished in Scholomance." },
	[5529] = { about = "Betina Bigglezink at Light's Hope wants the plagued hatchlings in Scholomance killed." },
	[5466] = { about = "Magistrate Marduke wants Ras Frostwhisper killed. Wear the spectral essence to see him." },
	[5341] = { about = "Alexi Barov at the Bulwark wants the Barov deeds from Scholomance." },
	[5343] = { about = "Weldon Barov at Chillwind Camp wants the Barov deeds from Scholomance." },
	[5214] = { about = "Smokey LaRue at Light's Hope wants Ezra Grimm's tobacco from Stratholme." },
	[5251] = { about = "Duke Nicholas Zverenhoff wants the Stratholme archives recovered." },
	[5282] = { about = "Egan in Terrordale wants the restless souls of Stratholme laid down." },
	[5262] = { about = "The head of Balnazzar starts The Truth Comes Crashing Down after The Archivist." },
	[5213] = { about = "Betina Bigglezink wants the active agent after The Flesh Does Not Lie." },
	[5243] = { about = "Leonid Barthalomew wants the holy water work finished in Stratholme." },
	[5212] = { about = "Betina Bigglezink wants flesh samples from Stratholme." },
	[5122] = { about = "Aurius in the Stratholme chapel starts The Medallion of Faith." },
	[5125] = { about = "After the medallion is returned, Aurius asks you to stand with him when Baron Rivendare falls." },
	[5263] = { about = "Duke Nicholas Zverenhoff wants Baron Rivendare's head after the Live-side Archivist chain." },
	[5463] = { about = "Leonid Barthalomew wants the keepsake placed on the unholy ground in Baron Rivendare's room. The Ras Frostwhisper chain comes first." },
	[5848] = { about = "Artist Renfray at Caer Darrow wants the keepsakes from Stratholme. The long chain comes first." },
	[6163] = { about = "Nathanos Blightcaller wants Ramstein the Gorger killed. The Marris chain comes first." },
	[8945] = { about = "Anthion Harmon outside Stratholme offers Dead Man's Plea after the long Naxxramas lead-in." },
}

for i = 1, #extra do
	Dungeons.list[#Dungeons.list + 1] = extra[i]
end

for id, note in pairs(notes) do
	Dungeons.notes[id] = note
end

table.sort(Dungeons.list, function(a, b)
	local amin = a.minLevel or 1
	local bmin = b.minLevel or 1
	if amin ~= bmin then
		return amin < bmin
	end
	return (a.name or "") < (b.name or "")
end)
