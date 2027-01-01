-- Trainer locations and Take me there navigation.

local ADDON, ns = ...

ns.Trainers = {}
local Trainers = ns.Trainers
local Compat = ns.Compat
local L = ns.L

local LIST = {
	{ name = "Llane Beshere", kind = "class", class = "warrior", faction = "Alliance", mapId = 1429, x = 50.24, y = 42.28, town = "Northshire Abbey" },
	{ name = "Brother Sammuel", kind = "class", class = "paladin", faction = "Alliance", mapId = 1429, x = 50.43, y = 42.12, town = "Northshire Abbey" },
	{ name = "Khelden Bremen", kind = "class", class = "mage", faction = "Alliance", mapId = 1429, x = 49.66, y = 39.40, town = "Northshire Abbey" },
	{ name = "Priestess Anetta", kind = "class", class = "priest", faction = "Alliance", mapId = 1429, x = 49.81, y = 39.49, town = "Northshire Abbey" },
	{ name = "Jorik Kerridan", kind = "class", class = "rogue", faction = "Alliance", mapId = 1429, x = 50.31, y = 39.92, town = "Northshire Abbey" },
	{ name = "Drusilla La Salle", kind = "class", class = "warlock", faction = "Alliance", mapId = 1429, x = 49.87, y = 42.65, town = "Northshire Abbey" },
	{ name = "Lyria Du Lac", kind = "class", class = "warrior", faction = "Alliance", mapId = 1429, x = 41.09, y = 65.77, town = "Goldshire" },
	{ name = "Brother Wilhelm", kind = "class", class = "paladin", faction = "Alliance", mapId = 1429, x = 41.10, y = 66.01, town = "Goldshire" },
	{ name = "Zaldimar Wefhellt", kind = "class", class = "mage", faction = "Alliance", mapId = 1429, x = 43.25, y = 66.19, town = "Goldshire" },
	{ name = "Priestess Josetta", kind = "class", class = "priest", faction = "Alliance", mapId = 1429, x = 43.28, y = 65.72, town = "Goldshire" },
	{ name = "Keryn Sylvius", kind = "class", class = "rogue", faction = "Alliance", mapId = 1429, x = 43.87, y = 65.94, town = "Goldshire" },
	{ name = "Maximillian Crowe", kind = "class", class = "warlock", faction = "Alliance", mapId = 1429, x = 44.39, y = 66.24, town = "Goldshire" },
	{ name = "Smith Argus", kind = "profession", skill = "Blacksmithing", faction = "Alliance", mapId = 1429, x = 41.71, y = 65.55, town = "Goldshire", teaches = 1 },

	{ name = "Wu Shen", kind = "class", class = "warrior", faction = "Alliance", mapId = 1453, x = 80.55, y = 59.87, town = "Stormwind" },
	{ name = "Lord Grayson Shadowbreaker", kind = "class", class = "paladin", faction = "Alliance", mapId = 1453, x = 48.43, y = 50.22, town = "Stormwind" },
	{ name = "Einris Brightspear", kind = "class", class = "hunter", faction = "Alliance", mapId = 1453, x = 67.35, y = 36.25, town = "Stormwind" },
	{ name = "Osborne the Night Man", kind = "class", class = "rogue", faction = "Alliance", mapId = 1453, x = 77.43, y = 65.31, town = "Stormwind" },
	{ name = "Jennea Cannon", kind = "class", class = "mage", faction = "Alliance", mapId = 1453, x = 49.56, y = 85.80, town = "Stormwind" },
	{ name = "Brother Joshua", kind = "class", class = "priest", faction = "Alliance", mapId = 1453, x = 49.50, y = 45.21, town = "Stormwind" },
	{ name = "Ursula Deline", kind = "class", class = "warlock", faction = "Alliance", mapId = 1453, x = 39.89, y = 84.19, town = "Stormwind" },
	{ name = "Therum Deepforge", kind = "profession", skill = "Blacksmithing", faction = "Alliance", mapId = 1453, x = 63.66, y = 37.01, town = "Stormwind", teaches = 2 },
	{ name = "Lilyssia Nightbreeze", kind = "profession", skill = "Alchemy", faction = "Alliance", mapId = 1453, x = 55.66, y = 86.09, town = "Stormwind", teaches = 2 },
	{ name = "Shylamiir", kind = "profession", skill = "Herbalism", faction = "Alliance", mapId = 1453, x = 31.50, y = 62.61, town = "Stormwind" },
	{ name = "Gelman Stonehand", kind = "profession", skill = "Mining", faction = "Alliance", mapId = 1453, x = 59.25, y = 37.83, town = "Stormwind" },
	{ name = "Maris Granger", kind = "profession", skill = "Skinning", faction = "Alliance", mapId = 1453, x = 72.14, y = 62.21, town = "Stormwind" },
	{ name = "Simon Tanner", kind = "profession", skill = "Leatherworking", faction = "Alliance", mapId = 1453, x = 71.69, y = 63.00, town = "Stormwind", teaches = 2 },
	{ name = "Georgio Bolero", kind = "profession", skill = "Tailoring", faction = "Alliance", mapId = 1453, x = 53.08, y = 81.35, town = "Stormwind", teaches = 3 },
	{ name = "Lucan Cordell", kind = "profession", skill = "Enchanting", faction = "Alliance", mapId = 1453, x = 52.90, y = 74.46, town = "Stormwind", teaches = 2 },
	{ name = "Lilliam Sparkspindle", kind = "profession", skill = "Engineering", faction = "Alliance", mapId = 1453, x = 62.09, y = 30.31, town = "Stormwind", teaches = 2 },
	{ name = "Stephen Ryback", kind = "profession", skill = "Cooking", faction = "Alliance", mapId = 1453, x = 78.17, y = 53.10, town = "Stormwind", teaches = 2 },
	{ name = "Shaina Fuller", kind = "profession", skill = "First Aid", faction = "Alliance", mapId = 1453, x = 53.00, y = 44.68, town = "Stormwind", teaches = 2 },
	{ name = "Arnold Leland", kind = "profession", skill = "Fishing", faction = "Alliance", mapId = 1453, x = 54.99, y = 69.65, town = "Stormwind", teaches = 2 },


	{ name = "Dannal Stern", kind = "class", class = "warrior", faction = "Horde", mapId = 1420, x = 32.68, y = 65.56, town = "Deathknell" },
	{ name = "Dark Cleric Duesten", kind = "class", class = "priest", faction = "Horde", mapId = 1420, x = 31.11, y = 66.02, town = "Deathknell" },
	{ name = "Isabella", kind = "class", class = "mage", faction = "Horde", mapId = 1420, x = 30.94, y = 66.06, town = "Deathknell" },
	{ name = "Maximillion", kind = "class", class = "warlock", faction = "Horde", mapId = 1420, x = 30.91, y = 66.34, town = "Deathknell" },
	{ name = "David Trias", kind = "class", class = "rogue", faction = "Horde", mapId = 1420, x = 32.53, y = 65.65, town = "Deathknell" },
	{ name = "Austil de Mon", kind = "class", class = "warrior", faction = "Horde", mapId = 1420, x = 61.85, y = 52.55, town = "Brill" },
	{ name = "Dark Cleric Beryl", kind = "class", class = "priest", faction = "Horde", mapId = 1420, x = 61.57, y = 52.19, town = "Brill" },
	{ name = "Cain Firesong", kind = "class", class = "mage", faction = "Horde", mapId = 1420, x = 61.96, y = 52.47, town = "Brill" },
	{ name = "Rupert Boch", kind = "class", class = "warlock", faction = "Horde", mapId = 1420, x = 61.59, y = 52.40, town = "Brill" },
	{ name = "Marion Call", kind = "class", class = "rogue", faction = "Horde", mapId = 1420, x = 61.75, y = 52.01, town = "Brill" },
	{ name = "Carolai Anise", kind = "profession", skill = "Alchemy", faction = "Horde", mapId = 1420, x = 59.43, y = 52.20, town = "Brill", teaches = 1 },
	{ name = "Faruza", kind = "profession", skill = "Herbalism", faction = "Horde", mapId = 1420, x = 59.50, y = 52.20, town = "Brill" },
	{ name = "Nurse Neela", kind = "profession", skill = "First Aid", faction = "Horde", mapId = 1420, x = 61.80, y = 52.80, town = "Brill", teaches = 2 },
	{ name = "Clyde Kellen", kind = "profession", skill = "Fishing", faction = "Horde", mapId = 1420, x = 67.20, y = 50.80, town = "Brill", teaches = 2 },

	{ name = "Angela Curthas", kind = "class", class = "warrior", faction = "Horde", mapId = 1458, x = 48.32, y = 15.98, town = "Undercity" },
	{ name = "Carolyn Ward", kind = "class", class = "rogue", faction = "Horde", mapId = 1458, x = 83.86, y = 72.06, town = "Undercity" },
	{ name = "Anastasia Hartwell", kind = "class", class = "mage", faction = "Horde", mapId = 1458, x = 85.15, y = 10.05, town = "Undercity" },
	{ name = "Father Lankester", kind = "class", class = "priest", faction = "Horde", mapId = 1458, x = 49.37, y = 15.88, town = "Undercity" },
	{ name = "Kaal Soulreaper", kind = "class", class = "warlock", faction = "Horde", mapId = 1458, x = 86.20, y = 15.90, town = "Undercity" },
	{ name = "James Van Brunt", kind = "profession", skill = "Blacksmithing", faction = "Horde", mapId = 1458, x = 61.26, y = 30.63, town = "Undercity", teaches = 2 },
	{ name = "Doctor Herbert Halsey", kind = "profession", skill = "Alchemy", faction = "Horde", mapId = 1458, x = 47.77, y = 73.34, town = "Undercity", teaches = 3 },
	{ name = "Martha Alliestar", kind = "profession", skill = "Herbalism", faction = "Horde", mapId = 1458, x = 54.00, y = 49.55, town = "Undercity" },
	{ name = "Brom Killian", kind = "profession", skill = "Mining", faction = "Horde", mapId = 1458, x = 56.20, y = 37.20, town = "Undercity" },
	{ name = "Armand Cromwell", kind = "profession", skill = "Fishing", faction = "Horde", mapId = 1458, x = 80.80, y = 31.20, town = "Undercity", teaches = 2 },
	{ name = "Josef Gregorian", kind = "profession", skill = "Tailoring", faction = "Horde", mapId = 1458, x = 70.70, y = 30.20, town = "Undercity", teaches = 3 },
	{ name = "Arthur Moore", kind = "profession", skill = "Leatherworking", faction = "Horde", mapId = 1458, x = 70.18, y = 57.42, town = "Undercity", teaches = 2 },
	{ name = "Lavinia Crowe", kind = "profession", skill = "Enchanting", faction = "Horde", mapId = 1458, x = 62.47, y = 61.80, town = "Undercity", teaches = 2 },

	{ name = "Frang", kind = "class", class = "warrior", faction = "Horde", mapId = 1411, x = 42.90, y = 69.40, town = "Valley of Trials" },
	{ name = "Shikrik", kind = "class", class = "shaman", faction = "Horde", mapId = 1411, x = 42.40, y = 69.00, town = "Valley of Trials" },
	{ name = "Rwag", kind = "class", class = "rogue", faction = "Horde", mapId = 1411, x = 41.30, y = 68.00, town = "Valley of Trials" },
	{ name = "Nartok", kind = "class", class = "warlock", faction = "Horde", mapId = 1411, x = 40.60, y = 68.40, town = "Valley of Trials" },
	{ name = "Ken'jai", kind = "class", class = "priest", faction = "Horde", mapId = 1411, x = 42.40, y = 68.80, town = "Valley of Trials" },
	{ name = "Tarshaw Jaggedscar", kind = "class", class = "warrior", faction = "Horde", mapId = 1411, x = 54.20, y = 42.50, town = "Razor Hill" },
	{ name = "Swart", kind = "class", class = "shaman", faction = "Horde", mapId = 1411, x = 54.40, y = 42.20, town = "Razor Hill" },
	{ name = "Kaplak", kind = "class", class = "rogue", faction = "Horde", mapId = 1411, x = 51.90, y = 43.50, town = "Razor Hill" },
	{ name = "Dhugru Gorelust", kind = "class", class = "warlock", faction = "Horde", mapId = 1411, x = 54.40, y = 41.20, town = "Razor Hill" },
	{ name = "Un'Thuwa", kind = "class", class = "mage", faction = "Horde", mapId = 1411, x = 56.30, y = 75.10, town = "Sen'jin Village" },
	{ name = "Tai'jin", kind = "class", class = "priest", faction = "Horde", mapId = 1411, x = 54.30, y = 42.90, town = "Razor Hill" },
	{ name = "Thotar", kind = "class", class = "hunter", faction = "Horde", mapId = 1411, x = 51.80, y = 43.40, town = "Razor Hill" },
	{ name = "Rawrk", kind = "profession", skill = "First Aid", faction = "Horde", mapId = 1411, x = 54.20, y = 41.60, town = "Razor Hill", teaches = 2 },
	{ name = "Dwukk", kind = "profession", skill = "Blacksmithing", faction = "Horde", mapId = 1411, x = 52.00, y = 40.80, town = "Razor Hill", teaches = 1 },
	{ name = "Miao'zan", kind = "profession", skill = "Alchemy", faction = "Horde", mapId = 1411, x = 55.40, y = 74.10, town = "Sen'jin Village", teaches = 1 },
	{ name = "Mishiki", kind = "profession", skill = "Herbalism", faction = "Horde", mapId = 1411, x = 55.44, y = 75.08, town = "Sen'jin Village" },

	{ name = "Sorek", kind = "class", class = "warrior", faction = "Horde", mapId = 1454, x = 80.20, y = 32.00, town = "Orgrimmar" },
	{ name = "Grezz Ragefist", kind = "class", class = "warrior", faction = "Horde", mapId = 1454, x = 79.80, y = 31.40, town = "Orgrimmar" },
	{ name = "Kardris Dreamseeker", kind = "class", class = "shaman", faction = "Horde", mapId = 1454, x = 38.70, y = 36.00, town = "Orgrimmar" },
	{ name = "Ormok", kind = "class", class = "rogue", faction = "Horde", mapId = 1454, x = 43.90, y = 54.60, town = "Orgrimmar" },
	{ name = "Grol'dar", kind = "class", class = "warlock", faction = "Horde", mapId = 1454, x = 48.00, y = 46.00, town = "Orgrimmar" },
	{ name = "Pephredo", kind = "class", class = "mage", faction = "Horde", mapId = 1454, x = 38.80, y = 85.60, town = "Orgrimmar" },
	{ name = "Ur'kyo", kind = "class", class = "priest", faction = "Horde", mapId = 1454, x = 35.60, y = 87.60, town = "Orgrimmar" },
	{ name = "Ormak Grimshot", kind = "class", class = "hunter", faction = "Horde", mapId = 1454, x = 66.10, y = 18.50, town = "Orgrimmar" },
	{ name = "Saru Steelfury", kind = "profession", skill = "Blacksmithing", faction = "Horde", mapId = 1454, x = 82.20, y = 23.00, town = "Orgrimmar", teaches = 3 },
	{ name = "Yelmak", kind = "profession", skill = "Alchemy", faction = "Horde", mapId = 1454, x = 56.84, y = 33.03, town = "Orgrimmar", teaches = 2 },
	{ name = "Jandi", kind = "profession", skill = "Herbalism", faction = "Horde", mapId = 1454, x = 55.70, y = 39.50, town = "Orgrimmar" },
	{ name = "Makaru", kind = "profession", skill = "Mining", faction = "Horde", mapId = 1454, x = 73.00, y = 26.20, town = "Orgrimmar" },
	{ name = "Thuwd", kind = "profession", skill = "Skinning", faction = "Horde", mapId = 1454, x = 62.40, y = 45.20, town = "Orgrimmar" },
	{ name = "Karolek", kind = "profession", skill = "Leatherworking", faction = "Horde", mapId = 1454, x = 62.81, y = 44.15, town = "Orgrimmar", teaches = 2 },
	{ name = "Magar", kind = "profession", skill = "Tailoring", faction = "Horde", mapId = 1454, x = 63.60, y = 50.00, town = "Orgrimmar", teaches = 2 },
	{ name = "Jhag", kind = "profession", skill = "Enchanting", faction = "Horde", mapId = 1454, x = 53.40, y = 38.50, town = "Orgrimmar", teaches = 1 },
	{ name = "Roxxik", kind = "profession", skill = "Engineering", faction = "Horde", mapId = 1454, x = 76.17, y = 25.17, town = "Orgrimmar", teaches = 3 },
	{ name = "Zamja", kind = "profession", skill = "Cooking", faction = "Horde", mapId = 1454, x = 57.40, y = 53.80, town = "Orgrimmar", teaches = 2 },
	{ name = "Arnok", kind = "profession", skill = "First Aid", faction = "Horde", mapId = 1454, x = 34.20, y = 84.50, town = "Orgrimmar", teaches = 2 },
	{ name = "Lumak", kind = "profession", skill = "Fishing", faction = "Horde", mapId = 1454, x = 69.80, y = 29.20, town = "Orgrimmar", teaches = 2 },

	{ name = "Krunn", kind = "profession", skill = "Mining", faction = "Horde", mapId = 1411, x = 51.81, y = 40.88, town = "Razor Hill" },
	{ name = "Aska Mistrunner", kind = "profession", skill = "Cooking", faction = "Horde", mapId = 1456, x = 50.72, y = 53.11, town = "Thunder Bluff", teaches = 2 },

	{ name = "Archibald Kava", kind = "repair", faction = "Horde", mapId = 1420, x = 32.40, y = 65.60, town = "Deathknell" },
	{ name = "Abe Winters", kind = "repair", faction = "Horde", mapId = 1420, x = 60.20, y = 53.00, town = "Brill" },
	{ name = "Eliza Callen", kind = "repair", faction = "Horde", mapId = 1420, x = 60.40, y = 52.80, town = "Brill" },
	{ name = "Halija Whitestrider", kind = "repair", faction = "Horde", mapId = 1413, x = 52.20, y = 31.80, town = "the Crossroads" },
	{ name = "Sanuye Runetotem", kind = "repair", faction = "Horde", mapId = 1413, x = 45.10, y = 59.00, town = "Camp Taurajo" },
	{ name = "Borand", kind = "repair", faction = "Horde", mapId = 1442, x = 45.20, y = 59.20, town = "Sun Rock Retreat" },
	{ name = "Grazlix", kind = "repair", faction = "Horde", mapId = 1413, x = 62.20, y = 38.40, town = "Ratchet" },
	{ name = "Corina Steele", kind = "repair", faction = "Alliance", mapId = 1429, x = 41.53, y = 65.90, town = "Goldshire" },
	{ name = "Morg Gnarltree", kind = "repair", faction = "Alliance", mapId = 1431, x = 73.80, y = 48.60, town = "Darkshire" },
	{ name = "Kzan Thornslash", kind = "repair", faction = "Horde", mapId = 1411, x = 40.47, y = 68.00, town = "Valley of Trials" },
	{ name = "Uhgar", kind = "repair", faction = "Horde", mapId = 1411, x = 52.02, y = 40.45, town = "Razor Hill" },

	{ name = "Alyissia", kind = "class", class = "warrior", faction = "Alliance", mapId = 1438, x = 59.63, y = 38.45, town = "Shadowglen" },
	{ name = "Ayanna Everstride", kind = "class", class = "hunter", faction = "Alliance", mapId = 1438, x = 58.70, y = 40.50, town = "Shadowglen" },
	{ name = "Frahun Shadewhisper", kind = "class", class = "rogue", faction = "Alliance", mapId = 1438, x = 59.64, y = 38.66, town = "Shadowglen" },
	{ name = "Shanda", kind = "class", class = "priest", faction = "Alliance", mapId = 1438, x = 59.17, y = 40.44, town = "Shadowglen" },
	{ name = "Mardant Strongoak", kind = "class", class = "druid", faction = "Alliance", mapId = 1438, x = 58.63, y = 40.29, town = "Shadowglen" },
	{ name = "Kyra Windblade", kind = "class", class = "warrior", faction = "Alliance", mapId = 1438, x = 56.22, y = 59.20, town = "Dolanaar" },
	{ name = "Dazalar", kind = "class", class = "hunter", faction = "Alliance", mapId = 1438, x = 56.68, y = 59.49, town = "Dolanaar" },
	{ name = "Jannok Breezesong", kind = "class", class = "rogue", faction = "Alliance", mapId = 1438, x = 56.38, y = 60.14, town = "Dolanaar" },
	{ name = "Laurna Morninglight", kind = "class", class = "priest", faction = "Alliance", mapId = 1438, x = 55.56, y = 56.75, town = "Dolanaar" },
	{ name = "Kal", kind = "class", class = "druid", faction = "Alliance", mapId = 1438, x = 55.95, y = 61.57, town = "Dolanaar" },
	{ name = "Malorne Bladeleaf", kind = "profession", skill = "Herbalism", faction = "Alliance", mapId = 1438, x = 57.72, y = 60.64, town = "Dolanaar" },
	{ name = "Byancie", kind = "profession", skill = "First Aid", faction = "Alliance", mapId = 1438, x = 55.29, y = 56.82, town = "Dolanaar", teaches = 2 },
	{ name = "Zarrin", kind = "profession", skill = "Cooking", faction = "Alliance", mapId = 1438, x = 57.12, y = 61.30, town = "Dolanaar", teaches = 2 },
	{ name = "Meri Ironweave", kind = "repair", faction = "Alliance", mapId = 1438, x = 56.29, y = 59.38, town = "Dolanaar" },
	{ name = "Andiss", kind = "repair", faction = "Alliance", mapId = 1438, x = 58.70, y = 39.80, town = "Shadowglen" },
	{ name = "Arias'ta Bladesinger", kind = "class", class = "warrior", faction = "Alliance", mapId = 1457, x = 58.60, y = 35.00, town = "Darnassus" },
	{ name = "Jocaste", kind = "class", class = "hunter", faction = "Alliance", mapId = 1457, x = 40.30, y = 8.80, town = "Darnassus" },
	{ name = "Syurna", kind = "class", class = "rogue", faction = "Alliance", mapId = 1457, x = 36.80, y = 21.70, town = "Darnassus" },
	{ name = "Jandria", kind = "class", class = "priest", faction = "Alliance", mapId = 1457, x = 37.90, y = 82.40, town = "Darnassus" },
	{ name = "Denatharion", kind = "class", class = "druid", faction = "Alliance", mapId = 1457, x = 34.90, y = 7.70, town = "Darnassus" },
	{ name = "Ariyell Skyshadow", kind = "repair", faction = "Alliance", mapId = 1457, x = 58.60, y = 44.40, town = "Darnassus" },
	{ name = "Kurdram Stonehammer", kind = "profession", skill = "Mining", faction = "Alliance", mapId = 1439, x = 38.20, y = 41.00, town = "Auberdine" },
	{ name = "Delfrum Flintbeard", kind = "profession", skill = "Blacksmithing", faction = "Alliance", mapId = 1439, x = 38.20, y = 40.90, town = "Auberdine", teaches = 1 },
	{ name = "Jenna Lemkenilli", kind = "profession", skill = "Engineering", faction = "Alliance", mapId = 1439, x = 38.30, y = 41.10, town = "Auberdine", teaches = 1 },
	{ name = "Grondal Moonbreeze", kind = "profession", skill = "Tailoring", faction = "Alliance", mapId = 1439, x = 38.20, y = 40.50, town = "Auberdine", teaches = 1 },
	{ name = "Harlon Thornguard", kind = "repair", faction = "Alliance", mapId = 1439, x = 37.00, y = 41.30, town = "Auberdine" },

	{ name = "Thran Khorman", kind = "class", class = "warrior", faction = "Alliance", mapId = 1426, x = 28.83, y = 67.24, town = "Anvilmar" },
	{ name = "Bromos Grummner", kind = "class", class = "paladin", faction = "Alliance", mapId = 1426, x = 28.83, y = 68.33, town = "Anvilmar" },
	{ name = "Thorgas Grimson", kind = "class", class = "hunter", faction = "Alliance", mapId = 1426, x = 29.18, y = 67.46, town = "Anvilmar" },
	{ name = "Solm Hargrin", kind = "class", class = "rogue", faction = "Alliance", mapId = 1426, x = 28.37, y = 67.51, town = "Anvilmar" },
	{ name = "Branstock Khalder", kind = "class", class = "priest", faction = "Alliance", mapId = 1426, x = 28.60, y = 66.39, town = "Anvilmar" },
	{ name = "Marryk Nurribit", kind = "class", class = "mage", faction = "Alliance", mapId = 1426, x = 28.71, y = 66.36, town = "Anvilmar" },
	{ name = "Alamar Grimm", kind = "class", class = "warlock", faction = "Alliance", mapId = 1426, x = 28.65, y = 66.14, town = "Anvilmar" },
	{ name = "Granis Swiftaxe", kind = "class", class = "warrior", faction = "Alliance", mapId = 1426, x = 47.36, y = 52.65, town = "Kharanos" },
	{ name = "Azar Stronghammer", kind = "class", class = "paladin", faction = "Alliance", mapId = 1426, x = 47.60, y = 52.07, town = "Kharanos" },
	{ name = "Grif Wildheart", kind = "class", class = "hunter", faction = "Alliance", mapId = 1426, x = 45.81, y = 53.04, town = "Kharanos" },
	{ name = "Hogral Bakkan", kind = "class", class = "rogue", faction = "Alliance", mapId = 1426, x = 47.56, y = 52.61, town = "Kharanos" },
	{ name = "Maxan Anvol", kind = "class", class = "priest", faction = "Alliance", mapId = 1426, x = 47.34, y = 52.19, town = "Kharanos" },
	{ name = "Magis Sparkmantle", kind = "class", class = "mage", faction = "Alliance", mapId = 1426, x = 47.50, y = 52.08, town = "Kharanos" },
	{ name = "Gimrizz Shadowcog", kind = "class", class = "warlock", faction = "Alliance", mapId = 1426, x = 47.33, y = 53.70, town = "Kharanos" },
	{ name = "Tognus Flintfire", kind = "profession", skill = "Blacksmithing", faction = "Alliance", mapId = 1426, x = 45.29, y = 51.91, town = "Kharanos", teaches = 1 },
	{ name = "Gremlock Pilsnor", kind = "profession", skill = "Cooking", faction = "Alliance", mapId = 1426, x = 47.70, y = 52.30, town = "Kharanos", teaches = 2 },
	{ name = "Thamner Pol", kind = "profession", skill = "First Aid", faction = "Alliance", mapId = 1426, x = 47.18, y = 52.61, town = "Kharanos", teaches = 2 },
	{ name = "Dank Drizzlecut", kind = "profession", skill = "Mining", faction = "Alliance", mapId = 1426, x = 69.32, y = 55.46, town = "Kharanos" },
	{ name = "Grundel Harkin", kind = "repair", faction = "Alliance", mapId = 1426, x = 28.79, y = 67.84, town = "Anvilmar" },
	{ name = "Boran Ironclink", kind = "repair", faction = "Alliance", mapId = 1426, x = 45.20, y = 51.80, town = "Kharanos" },
	{ name = "Bilban Tosslespanner", kind = "class", class = "warrior", faction = "Alliance", mapId = 1455, x = 65.90, y = 88.40, town = "Ironforge" },
	{ name = "Beldruk Doombrow", kind = "class", class = "paladin", faction = "Alliance", mapId = 1455, x = 24.50, y = 4.50, town = "Ironforge" },
	{ name = "Daera Brightspear", kind = "class", class = "hunter", faction = "Alliance", mapId = 1455, x = 70.97, y = 89.80, town = "Ironforge" },
	{ name = "Fenthwick", kind = "class", class = "rogue", faction = "Alliance", mapId = 1455, x = 51.50, y = 15.30, town = "Ironforge" },
	{ name = "Bink", kind = "class", class = "mage", faction = "Alliance", mapId = 1455, x = 27.00, y = 8.20, town = "Ironforge" },
	{ name = "Braenna Flintcrag", kind = "class", class = "priest", faction = "Alliance", mapId = 1455, x = 25.00, y = 9.00, town = "Ironforge" },
	{ name = "Briarthorn", kind = "class", class = "warlock", faction = "Alliance", mapId = 1455, x = 50.30, y = 5.70, town = "Ironforge" },
	{ name = "Brock Stoneseeker", kind = "profession", skill = "Mining", faction = "Alliance", mapId = 1432, x = 37.00, y = 47.80, town = "Thelsamar" },
	{ name = "Kali Healtouch", kind = "profession", skill = "Herbalism", faction = "Alliance", mapId = 1432, x = 36.50, y = 48.50, town = "Thelsamar" },
	{ name = "Ghak Healtouch", kind = "profession", skill = "Alchemy", faction = "Alliance", mapId = 1432, x = 37.10, y = 49.40, town = "Thelsamar", teaches = 1 },
	{ name = "Morhan Coppertongue", kind = "repair", faction = "Alliance", mapId = 1432, x = 34.00, y = 46.50, town = "Thelsamar" },

	{ name = "Harutt Thunderhorn", kind = "class", class = "warrior", faction = "Horde", mapId = 1412, x = 43.75, y = 76.72, town = "Camp Narache" },
	{ name = "Lanka Farshot", kind = "class", class = "hunter", faction = "Horde", mapId = 1412, x = 44.00, y = 76.40, town = "Camp Narache" },
	{ name = "Meela Dawnstrider", kind = "class", class = "shaman", faction = "Horde", mapId = 1412, x = 44.59, y = 76.56, town = "Camp Narache" },
	{ name = "Gart Mistrunner", kind = "class", class = "druid", faction = "Horde", mapId = 1412, x = 44.60, y = 76.50, town = "Camp Narache" },
	{ name = "Krang Stonehoof", kind = "class", class = "warrior", faction = "Horde", mapId = 1412, x = 48.35, y = 63.74, town = "Bloodhoof Village" },
	{ name = "Yaw Sharpmane", kind = "class", class = "hunter", faction = "Horde", mapId = 1412, x = 46.90, y = 59.60, town = "Bloodhoof Village" },
	{ name = "Narm Skychaser", kind = "class", class = "shaman", faction = "Horde", mapId = 1412, x = 47.40, y = 62.54, town = "Bloodhoof Village" },
	{ name = "Gennia Runetotem", kind = "class", class = "druid", faction = "Horde", mapId = 1412, x = 47.50, y = 63.00, town = "Bloodhoof Village" },
	{ name = "Pyall Silentstride", kind = "profession", skill = "Cooking", faction = "Horde", mapId = 1412, x = 44.90, y = 61.70, town = "Bloodhoof Village", teaches = 2 },
	{ name = "Vira Younghoof", kind = "profession", skill = "First Aid", faction = "Horde", mapId = 1412, x = 46.10, y = 64.00, town = "Bloodhoof Village", teaches = 2 },
	{ name = "Uthan Stillwater", kind = "profession", skill = "Fishing", faction = "Horde", mapId = 1412, x = 44.20, y = 63.80, town = "Bloodhoof Village", teaches = 2 },
	{ name = "Varia Hardhide", kind = "repair", faction = "Horde", mapId = 1412, x = 43.86, y = 77.65, town = "Camp Narache" },
	{ name = "Harant Ironbrace", kind = "repair", faction = "Horde", mapId = 1412, x = 45.30, y = 62.20, town = "Bloodhoof Village" },
	{ name = "Xai'ander", kind = "repair", faction = "Alliance", mapId = 1440, x = 35.80, y = 52.00, town = "Astranaar" },
	{ name = "Burkrum", kind = "repair", faction = "Horde", mapId = 1440, x = 73.50, y = 60.30, town = "Splintertree Post" },
	{ name = "Brak Durnad", kind = "repair", faction = "Alliance", mapId = 1437, x = 11.40, y = 59.70, town = "Menethil Harbor" },
	{ name = "Starn", kind = "repair", faction = "Horde", mapId = 1441, x = 44.90, y = 50.60, town = "Freewind Post" },
	{ name = "Ott", kind = "repair", faction = "Horde", mapId = 1424, x = 60.40, y = 26.00, town = "Tarren Mill" },
	{ name = "Robert Aebischer", kind = "repair", faction = "Alliance", mapId = 1424, x = 51.20, y = 57.00, town = "Southshore" },
	{ name = "Destin Thriceforged", kind = "repair", faction = "Both", mapId = 2521, x = 43.40, y = 23.60, town = "Thendal Village" },
	{ name = "Tephri Thriceforged", kind = "repair", faction = "Both", mapId = 2521, x = 44.80, y = 44.20, town = "Shen'dar Village" },
	{ name = "Aedi Thriceforged", kind = "repair", faction = "Both", mapId = 2521, x = 44.80, y = 44.40, town = "Shen'dar Village" },
	{ name = "Railee Thriceforged", kind = "repair", faction = "Both", mapId = 2521, x = 59.00, y = 75.40, town = "Valanaar" },
	{ name = "Belann Windwood", kind = "repair", faction = "Both", mapId = 2521, x = 62.90, y = 77.40, town = "Valanaar" },
	{ name = "William MacGregor", kind = "repair", faction = "Alliance", mapId = 1436, x = 57.70, y = 53.90, town = "Sentinel Hill" },
	{ name = "Sebastian Meloche", kind = "repair", faction = "Horde", mapId = 1421, x = 43.30, y = 41.30, town = "the Sepulcher" },
	{ name = "Gunther Weller", kind = "repair", faction = "Alliance", mapId = 1453, x = 64.20, y = 68.60, town = "Stormwind" },
	{ name = "Thurgrum Deepforge", kind = "repair", faction = "Alliance", mapId = 1455, x = 51.70, y = 42.80, town = "Ironforge" },
	{ name = "Urtharo", kind = "repair", faction = "Horde", mapId = 1454, x = 47.60, y = 68.40, town = "Orgrimmar" },
	{ name = "Gordon Wendham", kind = "repair", faction = "Horde", mapId = 1458, x = 61.50, y = 41.80, town = "Undercity" },
	{ name = "Hewa", kind = "repair", faction = "Horde", mapId = 1456, x = 45.60, y = 56.60, town = "Thunder Bluff" },
	{ name = "Krakk", kind = "repair", faction = "Horde", mapId = 1434, x = 32.60, y = 27.90, town = "Grom'gol" },
	{ name = "Jaquilina Dramet", kind = "repair", faction = "Alliance", mapId = 1434, x = 35.75, y = 10.66, town = "Nesingwary's Expedition" },
	{ name = "Zarena Cromwind", kind = "repair", faction = "Both", mapId = 1434, x = 28.40, y = 75.40, town = "Booty Bay" },
	{ name = "Jannos Ironwill", kind = "repair", faction = "Alliance", mapId = 1417, x = 46.00, y = 47.70, town = "Refuge Pointe" },
	{ name = "Mu'uta", kind = "repair", faction = "Horde", mapId = 1417, x = 72.50, y = 33.40, town = "Hammerfall" },
	{ name = "Hans Weston", kind = "repair", faction = "Alliance", mapId = 1445, x = 64.60, y = 50.40, town = "Theramore" },
	{ name = "Krak", kind = "repair", faction = "Horde", mapId = 1445, x = 36.40, y = 30.90, town = "Brackenwall Village" },
	{ name = "Sranda", kind = "repair", faction = "Horde", mapId = 1418, x = 2.90, y = 47.40, town = "Kargath" },
	{ name = "Jazzrik", kind = "repair", faction = "Both", mapId = 1418, x = 42.50, y = 52.70, town = "Rigglefuzz" },
	{ name = "Maxton Strang", kind = "repair", faction = "Alliance", mapId = 1443, x = 67.90, y = 8.30, town = "Nijel's Point" },
	{ name = "Dulciea Frostmoon", kind = "repair", faction = "Alliance", mapId = 1444, x = 30.79, y = 43.15, town = "Feathermoon Stronghold" },
	{ name = "Cawind Trueaim", kind = "repair", faction = "Horde", mapId = 1444, x = 74.94, y = 45.71, town = "Camp Mojache" },
	{ name = "Krinkle Goodsteel", kind = "repair", faction = "Both", mapId = 1446, x = 51.50, y = 28.70, town = "Gadgetzan" },
	{ name = "Harggan", kind = "repair", faction = "Alliance", mapId = 1425, x = 13.42, y = 44.14, town = "Aerie Peak" },
	{ name = "Smith Slagtree", kind = "repair", faction = "Horde", mapId = 1425, x = 77.30, y = 80.00, town = "Revantusk Village" },
	{ name = "Thralosh", kind = "repair", faction = "Horde", mapId = 1435, x = 45.10, y = 51.50, town = "Stonard" },
	{ name = "Paige Armstrong", kind = "repair", faction = "Alliance", mapId = 2548, x = 64.30, y = 82.00, town = "Farholde Keep" },
	{ name = "Kreza Darkthorn", kind = "repair", faction = "Horde", mapId = 2548, x = 59.90, y = 46.00, town = "Rog'mar" },
	{ name = "Brinna Valanaar", kind = "repair", faction = "Alliance", mapId = 1447, x = 12.00, y = 78.40, town = "Talrendis Point" },
	{ name = "Gruul Darkblade", kind = "repair", faction = "Horde", mapId = 1447, x = 22.20, y = 51.10, town = "Valormok" },
	{ name = "Felder Stover", kind = "repair", faction = "Alliance", mapId = 1428, x = 85.20, y = 68.40, town = "Morgan's Vigil" },
	{ name = "Yuka Screwspigot", kind = "repair", faction = "Both", mapId = 1428, x = 66.10, y = 22.00, town = "Flame Crest" },
	{ name = "Master Smith Burninate", kind = "repair", faction = "Both", mapId = 1427, x = 38.60, y = 28.60, town = "Thorium Point" },
	{ name = "Graw Cornerstone", kind = "repair", faction = "Alliance", mapId = 1427, x = 41.50, y = 75.00, town = "Nilith's camp" },
	{ name = "Wixxrak", kind = "repair", faction = "Both", mapId = 1452, x = 61.70, y = 38.00, town = "Everlook" },
	{ name = "Trigg Ironhand", kind = "repair", faction = "Alliance", mapId = 2482, x = 15.80, y = 50.70, town = "Elderwild" },
	{ name = "Chagrak Hammerstrike", kind = "repair", faction = "Horde", mapId = 2482, x = 13.70, y = 52.50, town = "Elderwild" },
	{ name = "Toron Rockhoof", kind = "repair", faction = "Both", mapId = 2482, x = 68.90, y = 47.30, town = "Summit of Eternity" },
	{ name = "Gibbert", kind = "repair", faction = "Both", mapId = 1449, x = 44.10, y = 7.20, town = "Marshal's Refuge" },
	{ name = "Craftsman Wilhelm", kind = "repair", faction = "Both", mapId = 1423, x = 71.20, y = 49.90, town = "Light's Hope Chapel" },

	{ name = "Ker Ragetotem", kind = "class", class = "warrior", faction = "Horde", mapId = 1456, x = 57.80, y = 85.40, town = "Thunder Bluff" },
	{ name = "Holt Thunderhorn", kind = "class", class = "hunter", faction = "Horde", mapId = 1456, x = 57.20, y = 89.60, town = "Thunder Bluff" },
	{ name = "Beram Skychaser", kind = "class", class = "shaman", faction = "Horde", mapId = 1456, x = 22.20, y = 19.00, town = "Thunder Bluff" },
	{ name = "Turak Runetotem", kind = "class", class = "druid", faction = "Horde", mapId = 1456, x = 76.40, y = 27.40, town = "Thunder Bluff" },
	{ name = "Archmage Shymm", kind = "class", class = "mage", faction = "Horde", mapId = 1456, x = 22.60, y = 14.80, town = "Thunder Bluff" },
	{ name = "Father Cobb", kind = "class", class = "priest", faction = "Horde", mapId = 1456, x = 25.60, y = 21.00, town = "Thunder Bluff" },
	{ name = "Alodan the Hopeful", kind = "class", class = "paladin", faction = "Horde", mapId = 1456, x = 25.20, y = 14.40, town = "Thunder Bluff" },

	{ name = "Blademaster Ren", kind = "class", class = "warrior", faction = "Both", mapId = 2521, x = 43.60, y = 24.20, town = "Thendal Village" },
	{ name = "Tai'ree Farsight", kind = "class", class = "hunter", faction = "Both", mapId = 2521, x = 42.40, y = 23.60, town = "Thendal Village" },
	{ name = "Windshaper Boro", kind = "class", class = "shaman", faction = "Both", mapId = 2521, x = 42.80, y = 23.60, town = "Thendal Village" },
	{ name = "Xyton Silverwind", kind = "class", class = "druid", faction = "Both", mapId = 2521, x = 41.60, y = 23.40, town = "Thendal Village" },
	{ name = "Dorii Brightwhisper", kind = "class", class = "mage", faction = "Both", mapId = 2521, x = 41.60, y = 23.60, town = "Thendal Village" },
	{ name = "Akeri Duskblade", kind = "class", class = "rogue", faction = "Both", mapId = 2521, x = 43.60, y = 24.20, town = "Thendal Village" },
	{ name = "Corsan Earthrazer", kind = "class", class = "warrior", faction = "Both", mapId = 2521, x = 44.80, y = 45.20, town = "Shen'dar Village" },
	{ name = "Elayaa Easewind", kind = "class", class = "hunter", faction = "Both", mapId = 2521, x = 45.20, y = 44.20, town = "Shen'dar Village" },
	{ name = "Aarnor Galestrike", kind = "class", class = "shaman", faction = "Both", mapId = 2521, x = 43.60, y = 44.80, town = "Shen'dar Village" },
	{ name = "Naeluna Swiftmend", kind = "class", class = "druid", faction = "Both", mapId = 2521, x = 45.20, y = 44.20, town = "Shen'dar Village" },
	{ name = "Shenaan Spellwind", kind = "class", class = "mage", faction = "Both", mapId = 2521, x = 45.00, y = 45.80, town = "Shen'dar Village" },
	{ name = "Miriaan Mistblade", kind = "class", class = "rogue", faction = "Both", mapId = 2521, x = 43.20, y = 43.20, town = "Shen'dar Village" },
	{ name = "Seena Skybreaker", kind = "class", class = "warrior", faction = "Both", mapId = 2521, x = 59.80, y = 72.80, town = "Valanaar" },
	{ name = "Quel'ana Quickgale", kind = "class", class = "hunter", faction = "Both", mapId = 2521, x = 59.60, y = 72.60, town = "Valanaar" },
	{ name = "Sessaria Skystride", kind = "class", class = "shaman", faction = "Both", mapId = 2521, x = 58.20, y = 78.60, town = "Valanaar" },
	{ name = "Lotheluum Starbreeze", kind = "class", class = "druid", faction = "Both", mapId = 2521, x = 64.00, y = 75.00, town = "Valanaar" },
	{ name = "Anathamaas Aetherwind", kind = "class", class = "mage", faction = "Both", mapId = 2521, x = 65.80, y = 80.40, town = "Valanaar" },
	{ name = "Eltheen Nightbreeze", kind = "class", class = "rogue", faction = "Both", mapId = 2521, x = 59.80, y = 72.60, town = "Valanaar" },

	{ name = "Jen'shan", kind = "class", class = "hunter", faction = "Horde", mapId = 1411, x = 42.84, y = 69.20, town = "Valley of Trials" },
	{ name = "Mai'ah", kind = "class", class = "mage", faction = "Horde", mapId = 1411, x = 42.53, y = 68.97, town = "Valley of Trials" },
	{ name = "Ken'jai", kind = "class", class = "priest", faction = "Horde", mapId = 1411, x = 42.36, y = 68.81, town = "Valley of Trials" },

	{ name = "Mukdrak", kind = "profession", skill = "Engineering", faction = "Horde", mapId = 1411, x = 52.18, y = 40.80, town = "Razor Hill", teaches = 1 },
	{ name = "Pa'zula", kind = "profession", skill = "Enchanting", faction = "Horde", mapId = 1411, x = 56.69, y = 73.74, town = "Sen'jin Village", teaches = 1 },
	{ name = "Lau'Tiki", kind = "profession", skill = "Fishing", faction = "Horde", mapId = 1411, x = 53.25, y = 81.59, town = "Sen'jin Village", teaches = 2 },
	{ name = "Zor'la", kind = "profession", skill = "Herbalism", faction = "Horde", mapId = 1411, x = 42.66, y = 67.39, town = "Valley of Trials", teaches = 1 },
	{ name = "Norzsh", kind = "profession", skill = "Mining", faction = "Horde", mapId = 1411, x = 40.53, y = 68.14, town = "Valley of Trials", teaches = 1 },
	{ name = "Kagil", kind = "profession", skill = "Skinning", faction = "Horde", mapId = 1411, x = 40.78, y = 67.86, town = "Valley of Trials", teaches = 1 },
	{ name = "Chaw Stronghide", kind = "profession", skill = "Leatherworking", faction = "Horde", mapId = 1412, x = 44.94, y = 61.46, town = "Bloodhoof Village", teaches = 1 },
	{ name = "Yonn Deepcut", kind = "profession", skill = "Skinning", faction = "Horde", mapId = 1412, x = 44.97, y = 61.40, town = "Bloodhoof Village" },
	{ name = "Garan Sunstrider", kind = "profession", skill = "Herbalism", faction = "Horde", mapId = 1412, x = 44.13, y = 77.97, town = "Camp Narache", teaches = 1 },
	{ name = "Vartha Rockmane", kind = "profession", skill = "Mining", faction = "Horde", mapId = 1412, x = 44.29, y = 78.36, town = "Camp Narache", teaches = 1 },
	{ name = "Nawka Wildsong", kind = "profession", skill = "Skinning", faction = "Horde", mapId = 1412, x = 44.49, y = 76.69, town = "Camp Narache", teaches = 1 },
	{ name = "Krulmoo Fullmoon", kind = "profession", skill = "Leatherworking", faction = "Horde", mapId = 1413, x = 44.84, y = 59.46, town = "Camp Taurajo", teaches = 2 },
	{ name = "Dranh", kind = "profession", skill = "Skinning", faction = "Horde", mapId = 1413, x = 45.07, y = 59.10, town = "Camp Taurajo" },
	{ name = "Mahani", kind = "profession", skill = "Tailoring", faction = "Horde", mapId = 1413, x = 44.93, y = 59.39, town = "Camp Taurajo", teaches = 2 },
	{ name = "Tinkerwiz", kind = "profession", skill = "Engineering", faction = "Both", mapId = 1413, x = 62.67, y = 36.31, town = "Ratchet", teaches = 1 },
	{ name = "Traugh", kind = "profession", skill = "Blacksmithing", faction = "Horde", mapId = 1413, x = 51.30, y = 28.91, town = "the Crossroads", teaches = 2 },
	{ name = "Kil'hala", kind = "profession", skill = "Tailoring", faction = "Horde", mapId = 1413, x = 52.20, y = 31.70, town = "the Crossroads", teaches = 1 },
	{ name = "Angus Hammerhand", kind = "profession", skill = "Blacksmithing", faction = "Horde", mapId = 1420, x = 21.16, y = 45.72, town = "Bandarion Keep" },
	{ name = "Hilda the Breaker", kind = "class", class = "paladin", faction = "Horde", mapId = 1420, x = 21.96, y = 47.25, town = "Bandarion Keep" },
	{ name = "William Pickman", kind = "profession", skill = "Cooking", faction = "Horde", mapId = 1420, x = 61.75, y = 51.44, town = "Brill" },
	{ name = "Vance Undergloom", kind = "profession", skill = "Enchanting", faction = "Horde", mapId = 1420, x = 61.77, y = 51.56, town = "Brill", teaches = 1 },
	{ name = "Shari Stilwell", kind = "class", class = "paladin", faction = "Horde", mapId = 1420, x = 60.22, y = 52.66, town = "Brill" },
	{ name = "Florence Nightshade", kind = "profession", skill = "Herbalism", faction = "Horde", mapId = 1420, x = 32.46, y = 65.14, town = "Deathknell", teaches = 1 },
	{ name = "Walter Mason", kind = "profession", skill = "Mining", faction = "Horde", mapId = 1420, x = 32.22, y = 65.82, town = "Deathknell", teaches = 1 },
	{ name = "Aramis Hammerhand", kind = "class", class = "paladin", faction = "Horde", mapId = 1420, x = 31.10, y = 66.41, town = "Deathknell" },
	{ name = "Margaret Weaver", kind = "profession", skill = "Skinning", faction = "Horde", mapId = 1420, x = 32.60, y = 65.81, town = "Deathknell", teaches = 1 },
	{ name = "Guillaume Sorouy", kind = "profession", skill = "Blacksmithing", faction = "Horde", mapId = 1421, x = 43.20, y = 41.08, town = "the Sepulcher", teaches = 1 },
	{ name = "Johan Focht", kind = "profession", skill = "Mining", faction = "Horde", mapId = 1421, x = 43.41, y = 40.45, town = "the Sepulcher" },
	{ name = "Donald Rabonne", kind = "profession", skill = "Fishing", faction = "Alliance", mapId = 1424, x = 50.42, y = 64.21, town = "Southshore", teaches = 2 },
	{ name = "Serge Hinott", kind = "profession", skill = "Alchemy", faction = "Horde", mapId = 1424, x = 61.63, y = 19.19, town = "Tarren Mill", teaches = 2 },
	{ name = "Aranae Venomblood", kind = "profession", skill = "Herbalism", faction = "Horde", mapId = 1424, x = 61.71, y = 19.52, town = "Tarren Mill" },
	{ name = "Daryl Stack", kind = "profession", skill = "Tailoring", faction = "Horde", mapId = 1424, x = 63.75, y = 20.79, town = "Tarren Mill" },
	{ name = "Torin Treehame", kind = "class", class = "hunter", faction = "Alliance", mapId = 1425, x = 14.60, y = 43.00, town = "Aerie Peak" },
	{ name = "Drakk Stonehand", kind = "profession", skill = "Leatherworking", faction = "Alliance", mapId = 1425, x = 13.39, y = 43.49, town = "Aerie Peak", from = 4 },
	{ name = "Farseer Maret Firetend", kind = "class", class = "shaman", faction = "Alliance", mapId = 1425, x = 14.40, y = 42.60, town = "Aerie Peak" },
	{ name = "Bordolf Axegrim", kind = "class", class = "warrior", faction = "Alliance", mapId = 1425, x = 14.40, y = 43.00, town = "Aerie Peak" },
	{ name = "Katoom the Angler", kind = "profession", skill = "Fishing", faction = "Horde", mapId = 1425, x = 80.33, y = 81.54, town = "Revantusk Village" },
	{ name = "Emrys Flintbeard", kind = "profession", skill = "Herbalism", faction = "Alliance", mapId = 1426, x = 28.95, y = 66.59, town = "Anvilmar", teaches = 1 },
	{ name = "Sally Swiftwrench", kind = "profession", skill = "Mining", faction = "Alliance", mapId = 1426, x = 28.93, y = 67.72, town = "Anvilmar", teaches = 1 },
	{ name = "Teo Hammerstorm", kind = "class", class = "shaman", faction = "Alliance", mapId = 1426, x = 28.79, y = 66.18, town = "Anvilmar" },
	{ name = "Brighid Stormflayer", kind = "profession", skill = "Skinning", faction = "Alliance", mapId = 1426, x = 29.19, y = 67.73, town = "Anvilmar", teaches = 1 },
	{ name = "Bronk Guzzlegear", kind = "profession", skill = "Engineering", faction = "Alliance", mapId = 1426, x = 50.18, y = 50.38, town = "Kharanos", teaches = 1 },
	{ name = "Ingrid Dunwald", kind = "class", class = "shaman", faction = "Alliance", mapId = 1426, x = 47.58, y = 51.95, town = "Kharanos" },
	{ name = "Cook Ghilm", kind = "profession", skill = "Cooking", faction = "Alliance", mapId = 1426, x = 68.38, y = 54.49, town = "Steelgrill's Depot", teaches = 2 },
	{ name = "Kitta Firewind", kind = "profession", skill = "Enchanting", faction = "Alliance", mapId = 1429, x = 64.93, y = 70.71, town = "Eastvale Logging Camp", teaches = 3 },
	{ name = "Tomas", kind = "profession", skill = "Cooking", faction = "Alliance", mapId = 1429, x = 44.37, y = 65.99, town = "Goldshire", teaches = 2 },
	{ name = "Michelle Belle", kind = "profession", skill = "First Aid", faction = "Alliance", mapId = 1429, x = 43.39, y = 65.55, town = "Goldshire", teaches = 2 },
	{ name = "Lee Brown", kind = "profession", skill = "Fishing", faction = "Alliance", mapId = 1429, x = 47.61, y = 62.32, town = "Goldshire", teaches = 2 },
	{ name = "Josephine Carson", kind = "class", class = "hunter", faction = "Alliance", mapId = 1429, x = 41.15, y = 66.23, town = "Goldshire" },
	{ name = "Adele Fielder", kind = "profession", skill = "Leatherworking", faction = "Alliance", mapId = 1429, x = 46.38, y = 62.05, town = "Goldshire", teaches = 1 },
	{ name = "Helene Peltskinner", kind = "profession", skill = "Skinning", faction = "Alliance", mapId = 1429, x = 46.24, y = 62.24, town = "Goldshire" },
	{ name = "Nancy Songflower", kind = "profession", skill = "Herbalism", faction = "Alliance", mapId = 1429, x = 52.41, y = 43.87, town = "Northshire Abbey", teaches = 1 },
	{ name = "Tordrin Sternblade", kind = "class", class = "hunter", faction = "Alliance", mapId = 1429, x = 51.21, y = 40.80, town = "Northshire Abbey" },
	{ name = "Kelsey Fargo", kind = "profession", skill = "Mining", faction = "Alliance", mapId = 1429, x = 47.18, y = 32.16, town = "Northshire Abbey", teaches = 1 },
	{ name = "Riley Peltskinner", kind = "profession", skill = "Skinning", faction = "Alliance", mapId = 1429, x = 46.96, y = 39.92, town = "Northshire Abbey", teaches = 1 },
	{ name = "Clarise Gnarltree", kind = "profession", skill = "Blacksmithing", faction = "Alliance", mapId = 1431, x = 74.00, y = 48.55, town = "Darkshire", teaches = 2 },
	{ name = "Finbus Geargrind", kind = "profession", skill = "Engineering", faction = "Alliance", mapId = 1431, x = 77.38, y = 48.82, town = "Darkshire", teaches = 2 },
	{ name = "Matt Johnson", kind = "profession", skill = "Mining", faction = "Alliance", mapId = 1431, x = 74.05, y = 49.62, town = "Darkshire" },
	{ name = "Warg Deepwater", kind = "profession", skill = "Fishing", faction = "Alliance", mapId = 1432, x = 40.55, y = 39.70, town = "Thelsamar", teaches = 2 },
	{ name = "Crystal Boughman", kind = "profession", skill = "Cooking", faction = "Alliance", mapId = 1433, x = 17.69, y = 43.47, town = "Lakeshire", teaches = 2 },
	{ name = "Matthew Hooper", kind = "profession", skill = "Fishing", faction = "Alliance", mapId = 1433, x = 21.90, y = 51.13, town = "Lakeshire", teaches = 2 },
	{ name = "Alma Jainrose", kind = "profession", skill = "Herbalism", faction = "Alliance", mapId = 1433, x = 16.60, y = 45.77, town = "Lakeshire" },
	{ name = "Jaxin Chong", kind = "profession", skill = "Alchemy", faction = "Both", mapId = 1434, x = 28.04, y = 77.99, town = "Booty Bay", teaches = 2 },
	{ name = "Brikk Keencraft", kind = "profession", skill = "Blacksmithing", faction = "Both", mapId = 1434, x = 28.99, y = 75.56, town = "Booty Bay" },
	{ name = "Myizz Luckycatch", kind = "profession", skill = "Fishing", faction = "Both", mapId = 1434, x = 27.46, y = 77.11, town = "Booty Bay", teaches = 2 },
	{ name = "Flora Silverwind", kind = "profession", skill = "Herbalism", faction = "Both", mapId = 1434, x = 27.72, y = 77.86, town = "Booty Bay" },
	{ name = "Ian Strom", kind = "class", class = "rogue", faction = "Both", mapId = 1434, x = 26.82, y = 77.15, town = "Booty Bay" },
	{ name = "Grarnik Goodstitch", kind = "profession", skill = "Tailoring", faction = "Both", mapId = 1434, x = 28.77, y = 76.84, town = "Booty Bay", teaches = 2 },
	{ name = "Mudduk", kind = "profession", skill = "Cooking", faction = "Horde", mapId = 1434, x = 31.34, y = 27.97, town = "Grom'gol", teaches = 2 },
	{ name = "Angrun", kind = "profession", skill = "Herbalism", faction = "Horde", mapId = 1434, x = 32.25, y = 27.43, town = "Grom'gol" },
	{ name = "Kragg", kind = "class", class = "hunter", faction = "Horde", mapId = 1434, x = 31.23, y = 28.68, town = "Grom'gol" },
	{ name = "Brawn", kind = "profession", skill = "Leatherworking", faction = "Horde", mapId = 1434, x = 31.74, y = 28.90, town = "Grom'gol", teaches = 2 },
	{ name = "Rogvar", kind = "profession", skill = "Alchemy", faction = "Horde", mapId = 1435, x = 48.53, y = 55.85, town = "Stonard" },
	{ name = "Ogromm", kind = "class", class = "hunter", faction = "Horde", mapId = 1435, x = 47.26, y = 53.43, town = "Stonard" },
	{ name = "Haromm", kind = "class", class = "shaman", faction = "Horde", mapId = 1435, x = 48.19, y = 57.94, town = "Stonard" },
	{ name = "Kartosh", kind = "class", class = "warlock", faction = "Horde", mapId = 1435, x = 48.65, y = 55.64, town = "Stonard" },
	{ name = "Malosh", kind = "class", class = "warrior", faction = "Horde", mapId = 1435, x = 44.89, y = 57.62, town = "Stonard" },
	{ name = "Fremal Doohickey", kind = "profession", skill = "First Aid", faction = "Alliance", mapId = 1437, x = 10.83, y = 61.40, town = "Menethil Harbor", teaches = 2 },
	{ name = "Harold Riggs", kind = "profession", skill = "Fishing", faction = "Alliance", mapId = 1437, x = 8.08, y = 58.59, town = "Menethil Harbor", teaches = 2 },
	{ name = "Telurinon Moonshadow", kind = "profession", skill = "Herbalism", faction = "Alliance", mapId = 1437, x = 7.99, y = 55.84, town = "Menethil Harbor" },
	{ name = "Cyndra Kindwhisper", kind = "profession", skill = "Alchemy", faction = "Alliance", mapId = 1438, x = 57.64, y = 60.80, town = "Dolanaar", teaches = 1 },
	{ name = "Eleyna Duskbreeze", kind = "profession", skill = "Herbalism", faction = "Alliance", mapId = 1438, x = 59.86, y = 41.31, town = "Shadowglen", teaches = 1 },
	{ name = "Fanorran Stilloak", kind = "profession", skill = "Mining", faction = "Alliance", mapId = 1438, x = 58.16, y = 41.42, town = "Shadowglen", teaches = 1 },
	{ name = "Terunne Bearshaper", kind = "profession", skill = "Skinning", faction = "Alliance", mapId = 1438, x = 59.39, y = 38.63, town = "Shadowglen", teaches = 1 },
	{ name = "Aayndia Floralwind", kind = "profession", skill = "Leatherworking", faction = "Alliance", mapId = 1440, x = 35.98, y = 52.10, town = "Astranaar", teaches = 2 },
	{ name = "Hgarth", kind = "profession", skill = "Enchanting", faction = "Horde", mapId = 1442, x = 49.18, y = 57.18, town = "Sun Rock Retreat", teaches = 3 },
	{ name = "Lui'Mala", kind = "profession", skill = "Fishing", faction = "Horde", mapId = 1443, x = 22.70, y = 72.42, town = "Shadowprey Village", teaches = 2 },
	{ name = "Malux", kind = "profession", skill = "Skinning", faction = "Horde", mapId = 1443, x = 23.24, y = 69.72, town = "Shadowprey Village" },
	{ name = "Jannos Lighthoof", kind = "class", class = "druid", faction = "Horde", mapId = 1444, x = 75.99, y = 42.28, town = "Camp Mojache" },
	{ name = "Ruw", kind = "profession", skill = "Herbalism", faction = "Horde", mapId = 1444, x = 75.98, y = 43.33, town = "Camp Mojache" },
	{ name = "Hahrana Ironhide", kind = "profession", skill = "Leatherworking", faction = "Horde", mapId = 1444, x = 74.36, y = 43.12, town = "Camp Mojache", from = 4 },
	{ name = "Kulleg Stonehorn", kind = "profession", skill = "Skinning", faction = "Horde", mapId = 1444, x = 74.47, y = 43.04, town = "Camp Mojache" },
	{ name = "Kylanna Windwhisper", kind = "profession", skill = "Alchemy", faction = "Alliance", mapId = 1444, x = 32.62, y = 43.78, town = "Feathermoon Stronghold" },
	{ name = "Xylinnia Starshine", kind = "profession", skill = "Enchanting", faction = "Alliance", mapId = 1444, x = 31.55, y = 44.25, town = "Feathermoon Stronghold", teaches = 2 },
	{ name = "Brannock", kind = "profession", skill = "Fishing", faction = "Alliance", mapId = 1444, x = 32.25, y = 41.61, town = "Feathermoon Stronghold", teaches = 2 },
	{ name = "Alchemist Narett", kind = "profession", skill = "Alchemy", faction = "Alliance", mapId = 1445, x = 63.94, y = 47.64, town = "Theramore", teaches = 2 },
	{ name = "Brant Jasperbloom", kind = "profession", skill = "Herbalism", faction = "Alliance", mapId = 1445, x = 64.01, y = 47.53, town = "Theramore" },
	{ name = "Brother Karman", kind = "class", class = "paladin", faction = "Alliance", mapId = 1445, x = 67.40, y = 47.41, town = "Theramore" },
	{ name = "Timothy Worthington", kind = "profession", skill = "Tailoring", faction = "Alliance", mapId = 1445, x = 66.18, y = 51.81, town = "Theramore" },
	{ name = "Captain Evencane", kind = "class", class = "warrior", faction = "Alliance", mapId = 1445, x = 67.88, y = 48.41, town = "Theramore" },
	{ name = "Buzzek Bracketswing", kind = "profession", skill = "Engineering", faction = "Both", mapId = 1446, x = 52.34, y = 27.72, town = "Gadgetzan" },
	{ name = "Pikkle", kind = "profession", skill = "Mining", faction = "Both", mapId = 1446, x = 51.08, y = 28.10, town = "Gadgetzan" },
	{ name = "Tel'Athir", kind = "profession", skill = "Alchemy", faction = "Alliance", mapId = 1453, x = 55.46, y = 85.65, town = "Stormwind", teaches = 1 },
	{ name = "Dane Lindgren", kind = "profession", skill = "Blacksmithing", faction = "Alliance", mapId = 1453, x = 64.12, y = 37.02, town = "Stormwind", teaches = 1 },
	{ name = "Sheldras Moontree", kind = "class", class = "druid", faction = "Alliance", mapId = 1453, x = 35.84, y = 67.38, town = "Stormwind" },
	{ name = "Betty Quin", kind = "profession", skill = "Enchanting", faction = "Alliance", mapId = 1453, x = 53.03, y = 73.73, town = "Stormwind", teaches = 1 },
	{ name = "Sprite Jumpsprocket", kind = "profession", skill = "Engineering", faction = "Alliance", mapId = 1453, x = 61.88, y = 30.56, town = "Stormwind", teaches = 1 },
	{ name = "Randal Worth", kind = "profession", skill = "Leatherworking", faction = "Alliance", mapId = 1453, x = 72.14, y = 62.85, town = "Stormwind", teaches = 1 },
	{ name = "Sellandus", kind = "profession", skill = "Tailoring", faction = "Alliance", mapId = 1453, x = 52.17, y = 83.14, town = "Stormwind", teaches = 2 },
	{ name = "Lawrence Schneider", kind = "profession", skill = "Tailoring", faction = "Alliance", mapId = 1453, x = 53.48, y = 81.47, town = "Stormwind", teaches = 1 },
	{ name = "Whuut", kind = "profession", skill = "Alchemy", faction = "Horde", mapId = 1454, x = 55.79, y = 32.90, town = "Orgrimmar", teaches = 1 },
	{ name = "Snarl", kind = "profession", skill = "Blacksmithing", faction = "Horde", mapId = 1454, x = 79.60, y = 23.31, town = "Orgrimmar", teaches = 2 },
	{ name = "Ug'thok", kind = "profession", skill = "Blacksmithing", faction = "Horde", mapId = 1454, x = 80.77, y = 23.70, town = "Orgrimmar", teaches = 1 },
	{ name = "Godan", kind = "profession", skill = "Enchanting", faction = "Horde", mapId = 1454, x = 53.90, y = 38.67, town = "Orgrimmar", teaches = 2 },
	{ name = "Nogg", kind = "profession", skill = "Engineering", faction = "Horde", mapId = 1454, x = 75.99, y = 25.41, town = "Orgrimmar", teaches = 2 },
	{ name = "Thund", kind = "profession", skill = "Engineering", faction = "Horde", mapId = 1454, x = 75.96, y = 24.15, town = "Orgrimmar", teaches = 1 },
	{ name = "Kamari", kind = "profession", skill = "Leatherworking", faction = "Horde", mapId = 1454, x = 63.28, y = 44.75, town = "Orgrimmar", teaches = 1 },
	{ name = "Snang", kind = "profession", skill = "Tailoring", faction = "Horde", mapId = 1454, x = 62.93, y = 49.24, town = "Orgrimmar", teaches = 1 },
	{ name = "Tally Berryfizz", kind = "profession", skill = "Alchemy", faction = "Alliance", mapId = 1455, x = 66.62, y = 55.69, town = "Ironforge", teaches = 2 },
	{ name = "Vosur Brakthel", kind = "profession", skill = "Alchemy", faction = "Alliance", mapId = 1455, x = 66.33, y = 55.69, town = "Ironforge", teaches = 1 },
	{ name = "Rotgath Stonebeard", kind = "profession", skill = "Blacksmithing", faction = "Alliance", mapId = 1455, x = 52.36, y = 42.55, town = "Ironforge", teaches = 2 },
	{ name = "Groum Stonebeard", kind = "profession", skill = "Blacksmithing", faction = "Alliance", mapId = 1455, x = 52.26, y = 41.94, town = "Ironforge", teaches = 1 },
	{ name = "Bengus Deepforge", kind = "profession", skill = "Blacksmithing", faction = "Alliance", mapId = 1455, x = 52.55, y = 41.46, town = "Ironforge", teaches = 3 },
	{ name = "Daryl Riknussun", kind = "profession", skill = "Cooking", faction = "Alliance", mapId = 1455, x = 60.08, y = 36.43, town = "Ironforge", teaches = 2 },
	{ name = "Gimble Thistlefuzz", kind = "profession", skill = "Enchanting", faction = "Alliance", mapId = 1455, x = 59.77, y = 45.45, town = "Ironforge", teaches = 2 },
	{ name = "Thonys Pillarstone", kind = "profession", skill = "Enchanting", faction = "Alliance", mapId = 1455, x = 60.27, y = 45.37, town = "Ironforge", teaches = 1 },
	{ name = "Trixie Quikswitch", kind = "profession", skill = "Engineering", faction = "Alliance", mapId = 1455, x = 67.48, y = 42.91, town = "Ironforge", teaches = 2 },
	{ name = "Jemma Quikswitch", kind = "profession", skill = "Engineering", faction = "Alliance", mapId = 1455, x = 67.66, y = 44.21, town = "Ironforge", teaches = 1 },
	{ name = "Springspindle Fizzlegear", kind = "profession", skill = "Engineering", faction = "Alliance", mapId = 1455, x = 68.46, y = 43.54, town = "Ironforge", teaches = 3 },
	{ name = "Nissa Firestone", kind = "profession", skill = "First Aid", faction = "Alliance", mapId = 1455, x = 55.09, y = 58.26, town = "Ironforge", teaches = 2 },
	{ name = "Grimnur Stonebrand", kind = "profession", skill = "Fishing", faction = "Alliance", mapId = 1455, x = 48.07, y = 6.91, town = "Ironforge", teaches = 2 },
	{ name = "Reyna Stonebranch", kind = "profession", skill = "Herbalism", faction = "Alliance", mapId = 1455, x = 55.90, y = 59.13, town = "Ironforge" },
	{ name = "Fimble Finespindle", kind = "profession", skill = "Leatherworking", faction = "Alliance", mapId = 1455, x = 40.24, y = 33.68, town = "Ironforge", teaches = 2 },
	{ name = "Gretta Finespindle", kind = "profession", skill = "Leatherworking", faction = "Alliance", mapId = 1455, x = 38.81, y = 32.88, town = "Ironforge", teaches = 1 },
	{ name = "Geofram Bouldertoe", kind = "profession", skill = "Mining", faction = "Alliance", mapId = 1455, x = 50.00, y = 26.29, town = "Ironforge" },
	{ name = "Eldrun Stormbreaker", kind = "class", class = "shaman", faction = "Alliance", mapId = 1455, x = 47.10, y = 13.79, town = "Ironforge" },
	{ name = "Balthus Stoneflayer", kind = "profession", skill = "Skinning", faction = "Alliance", mapId = 1455, x = 39.86, y = 32.50, town = "Ironforge" },
	{ name = "Jormund Stonebrow", kind = "profession", skill = "Tailoring", faction = "Alliance", mapId = 1455, x = 43.15, y = 29.36, town = "Ironforge", teaches = 2 },
	{ name = "Uthrar Threx", kind = "profession", skill = "Tailoring", faction = "Alliance", mapId = 1455, x = 43.82, y = 27.86, town = "Ironforge", teaches = 1 },
	{ name = "Bena Winterhoof", kind = "profession", skill = "Alchemy", faction = "Horde", mapId = 1456, x = 46.62, y = 33.17, town = "Thunder Bluff", teaches = 1 },
	{ name = "Karn Stonehoof", kind = "profession", skill = "Blacksmithing", faction = "Horde", mapId = 1456, x = 39.38, y = 55.09, town = "Thunder Bluff", teaches = 2 },
	{ name = "Thrag Stonehoof", kind = "profession", skill = "Blacksmithing", faction = "Horde", mapId = 1456, x = 39.43, y = 56.66, town = "Thunder Bluff", teaches = 1 },
	{ name = "Teg Dawnstrider", kind = "profession", skill = "Enchanting", faction = "Horde", mapId = 1456, x = 44.91, y = 37.49, town = "Thunder Bluff", teaches = 2 },
	{ name = "Mot Dawnstrider", kind = "profession", skill = "Enchanting", faction = "Horde", mapId = 1456, x = 44.61, y = 38.50, town = "Thunder Bluff", teaches = 1 },
	{ name = "Pand Stonebinder", kind = "profession", skill = "First Aid", faction = "Horde", mapId = 1456, x = 29.69, y = 21.18, town = "Thunder Bluff", teaches = 2 },
	{ name = "Kah Mistrunner", kind = "profession", skill = "Fishing", faction = "Horde", mapId = 1456, x = 56.13, y = 46.38, town = "Thunder Bluff", teaches = 2 },
	{ name = "Komin Winterhoof", kind = "profession", skill = "Herbalism", faction = "Horde", mapId = 1456, x = 49.95, y = 40.41, town = "Thunder Bluff" },
	{ name = "Tarn", kind = "profession", skill = "Leatherworking", faction = "Horde", mapId = 1456, x = 42.32, y = 42.61, town = "Thunder Bluff", teaches = 2 },
	{ name = "Mak", kind = "profession", skill = "Leatherworking", faction = "Horde", mapId = 1456, x = 42.06, y = 43.45, town = "Thunder Bluff", teaches = 1 },
	{ name = "Una", kind = "profession", skill = "Leatherworking", faction = "Horde", mapId = 1456, x = 41.50, y = 42.57, town = "Thunder Bluff", teaches = 3, from = 3 },
	{ name = "Brek Stonehoof", kind = "profession", skill = "Mining", faction = "Horde", mapId = 1456, x = 34.37, y = 57.90, town = "Thunder Bluff" },
	{ name = "Mooranta", kind = "profession", skill = "Skinning", faction = "Horde", mapId = 1456, x = 44.44, y = 43.15, town = "Thunder Bluff" },
	{ name = "Tepa", kind = "profession", skill = "Tailoring", faction = "Horde", mapId = 1456, x = 44.52, y = 45.35, town = "Thunder Bluff", teaches = 2 },
	{ name = "Vhan", kind = "profession", skill = "Tailoring", faction = "Horde", mapId = 1456, x = 44.26, y = 44.34, town = "Thunder Bluff", teaches = 1 },
	{ name = "Sylvanna Forestmoon", kind = "profession", skill = "Alchemy", faction = "Alliance", mapId = 1457, x = 56.38, y = 24.23, town = "Darnassus", teaches = 2 },
	{ name = "Milla Fairancora", kind = "profession", skill = "Alchemy", faction = "Alliance", mapId = 1457, x = 55.39, y = 22.72, town = "Darnassus", teaches = 1 },
	{ name = "Ainethil", kind = "profession", skill = "Alchemy", faction = "Alliance", mapId = 1457, x = 54.88, y = 24.02, town = "Darnassus", teaches = 3 },
	{ name = "Alegorn", kind = "profession", skill = "Cooking", faction = "Alliance", mapId = 1457, x = 49.03, y = 21.24, town = "Darnassus", teaches = 2 },
	{ name = "Taladan", kind = "profession", skill = "Enchanting", faction = "Alliance", mapId = 1457, x = 58.40, y = 13.12, town = "Darnassus", teaches = 2 },
	{ name = "Lalina Summermoon", kind = "profession", skill = "Enchanting", faction = "Alliance", mapId = 1457, x = 58.79, y = 12.74, town = "Darnassus", teaches = 1 },
	{ name = "Dannelor", kind = "profession", skill = "First Aid", faction = "Alliance", mapId = 1457, x = 51.71, y = 12.22, town = "Darnassus", teaches = 2 },
	{ name = "Astaia", kind = "profession", skill = "Fishing", faction = "Alliance", mapId = 1457, x = 47.89, y = 56.65, town = "Darnassus", teaches = 2 },
	{ name = "Firodren Mooncaller", kind = "profession", skill = "Herbalism", faction = "Alliance", mapId = 1457, x = 47.95, y = 68.03, town = "Darnassus" },
	{ name = "Faldron", kind = "profession", skill = "Leatherworking", faction = "Alliance", mapId = 1457, x = 64.77, y = 21.82, town = "Darnassus", teaches = 2 },
	{ name = "Darianna", kind = "profession", skill = "Leatherworking", faction = "Alliance", mapId = 1457, x = 64.44, y = 20.87, town = "Darnassus", teaches = 1 },
	{ name = "Telonis", kind = "profession", skill = "Leatherworking", faction = "Alliance", mapId = 1457, x = 64.43, y = 21.54, town = "Darnassus", teaches = 3, from = 3 },
	{ name = "Eladriel", kind = "profession", skill = "Skinning", faction = "Alliance", mapId = 1457, x = 64.14, y = 22.26, town = "Darnassus" },
	{ name = "Me'lynn", kind = "profession", skill = "Tailoring", faction = "Alliance", mapId = 1457, x = 63.41, y = 22.38, town = "Darnassus", teaches = 2 },
	{ name = "Trianna", kind = "profession", skill = "Tailoring", faction = "Alliance", mapId = 1457, x = 63.55, y = 21.21, town = "Darnassus", teaches = 1 },
	{ name = "Doctor Martin Felben", kind = "profession", skill = "Alchemy", faction = "Horde", mapId = 1458, x = 46.61, y = 74.09, town = "Undercity", teaches = 1 },
	{ name = "Doctor Marsh", kind = "profession", skill = "Alchemy", faction = "Horde", mapId = 1458, x = 50.93, y = 74.56, town = "Undercity", teaches = 2 },
	{ name = "Basil Frye", kind = "profession", skill = "Blacksmithing", faction = "Horde", mapId = 1458, x = 60.17, y = 29.09, town = "Undercity", teaches = 1 },
	{ name = "Eunice Burch", kind = "profession", skill = "Cooking", faction = "Horde", mapId = 1458, x = 62.14, y = 44.91, town = "Undercity", teaches = 2 },
	{ name = "Malcomb Wynn", kind = "profession", skill = "Enchanting", faction = "Horde", mapId = 1458, x = 62.54, y = 60.35, town = "Undercity", teaches = 1 },
	{ name = "Franklin Lloyd", kind = "profession", skill = "Engineering", faction = "Horde", mapId = 1458, x = 76.12, y = 74.03, town = "Undercity", teaches = 2 },
	{ name = "Graham Van Talen", kind = "profession", skill = "Engineering", faction = "Horde", mapId = 1458, x = 75.34, y = 73.13, town = "Undercity", teaches = 1 },
	{ name = "Mary Edras", kind = "profession", skill = "First Aid", faction = "Horde", mapId = 1458, x = 73.16, y = 55.15, town = "Undercity", teaches = 2 },
	{ name = "Dan Golthas", kind = "profession", skill = "Leatherworking", faction = "Horde", mapId = 1458, x = 70.93, y = 58.41, town = "Undercity", teaches = 1 },
	{ name = "Garen Largo", kind = "class", class = "paladin", faction = "Horde", mapId = 1458, x = 47.53, y = 15.00, town = "Undercity" },
	{ name = "Killian Hagey", kind = "profession", skill = "Skinning", faction = "Horde", mapId = 1458, x = 70.16, y = 59.18, town = "Undercity" },
	{ name = "Rhiannon Davis", kind = "profession", skill = "Tailoring", faction = "Horde", mapId = 1458, x = 70.04, y = 30.56, town = "Undercity", teaches = 2 },
	{ name = "Victor Ward", kind = "profession", skill = "Tailoring", faction = "Horde", mapId = 1458, x = 70.08, y = 29.83, town = "Undercity", teaches = 1 },
	{ name = "Nyassa Swiftdraught", kind = "profession", skill = "Alchemy", faction = "Both", mapId = 2521, x = 43.69, y = 43.42, town = "Shen'dar Village" },
	{ name = "Aedi Thriceforged", kind = "profession", skill = "Blacksmithing", faction = "Both", mapId = 2521, x = 44.88, y = 44.37, town = "Shen'dar Village" },
	{ name = "Zerril Softbreeze", kind = "profession", skill = "Cooking", faction = "Both", mapId = 2521, x = 43.85, y = 43.84, town = "Shen'dar Village" },
	{ name = "Nasalanna Windsinger", kind = "profession", skill = "Enchanting", faction = "Both", mapId = 2521, x = 43.24, y = 43.15, town = "Shen'dar Village" },
	{ name = "Fenn Fairweather", kind = "profession", skill = "Fishing", faction = "Both", mapId = 2521, x = 45.02, y = 48.44, town = "Shen'dar Village" },
	{ name = "Halassa Fernbreeze", kind = "profession", skill = "Herbalism", faction = "Both", mapId = 2521, x = 42.96, y = 43.54, town = "Shen'dar Village" },
	{ name = "Indari Sunseam", kind = "profession", skill = "Leatherworking", faction = "Both", mapId = 2521, x = 44.68, y = 44.52, town = "Shen'dar Village" },
	{ name = "Messana Crestwind", kind = "profession", skill = "Mining", faction = "Both", mapId = 2521, x = 44.77, y = 44.56, town = "Shen'dar Village" },
	{ name = "Mendalass Tattermend", kind = "profession", skill = "Skinning", faction = "Both", mapId = 2521, x = 43.29, y = 43.37, town = "Shen'dar Village" },
	{ name = "Taleen Shimmerthread", kind = "profession", skill = "Tailoring", faction = "Both", mapId = 2521, x = 44.88, y = 44.18, town = "Shen'dar Village" },
	{ name = "Iaadaria Bitterwind", kind = "profession", skill = "Alchemy", faction = "Alliance", mapId = 2521, x = 66.34, y = 79.50, town = "Valanaar" },
	{ name = "Daeann Steelwind", kind = "profession", skill = "Blacksmithing", faction = "Both", mapId = 2521, x = 65.47, y = 80.28, town = "Valanaar" },
	{ name = "Nyalah Brightfire", kind = "profession", skill = "Cooking", faction = "Both", mapId = 2521, x = 60.64, y = 72.66, town = "Valanaar" },
	{ name = "Eaysaa Brightgust", kind = "profession", skill = "Enchanting", faction = "Both", mapId = 2521, x = 59.19, y = 76.40, town = "Valanaar" },
	{ name = "Baelann Swiftcurrent", kind = "profession", skill = "Fishing", faction = "Both", mapId = 2521, x = 63.27, y = 75.72, town = "Valanaar" },
	{ name = "Syriel Nightrain", kind = "profession", skill = "Herbalism", faction = "Both", mapId = 2521, x = 57.91, y = 75.47, town = "Valanaar" },
	{ name = "Emerii Tallgust", kind = "profession", skill = "Leatherworking", faction = "Both", mapId = 2521, x = 63.73, y = 80.68, town = "Valanaar" },
	{ name = "Halavuul Cragwind", kind = "profession", skill = "Mining", faction = "Both", mapId = 2521, x = 65.44, y = 80.47, town = "Valanaar" },
	{ name = "Ishlee Breezewhisper", kind = "profession", skill = "Skinning", faction = "Both", mapId = 2521, x = 59.63, y = 76.06, town = "Valanaar" },
	{ name = "Othesia Evengale", kind = "profession", skill = "Tailoring", faction = "Both", mapId = 2521, x = 64.41, y = 81.17, town = "Valanaar" },
	{ name = "Alphonse Dumas", kind = "profession", skill = "Blacksmithing", faction = "Alliance", mapId = 2548, x = 64.46, y = 82.03, town = "Farholde Keep", teaches = 1 },
	{ name = "Krix", kind = "profession", skill = "Fishing", faction = "Both", mapId = 2548, x = 79.27, y = 54.76, town = "Powderfuse Port" },
	{ name = "Grungle", kind = "profession", skill = "Mining", faction = "Both", mapId = 2548, x = 77.74, y = 51.93, town = "Powderfuse Port" },
	{ name = "Gur'dok", kind = "profession", skill = "Blacksmithing", faction = "Horde", mapId = 2548, x = 59.97, y = 46.27, town = "Rog'mar", teaches = 1 },
	{ name = "Gorg", kind = "profession", skill = "Cooking", faction = "Horde", mapId = 2548, x = 58.58, y = 44.61, town = "Rog'mar" },
}

-- Public NPC names, roles, and coordinates. Nearest pick uses world distance.
local SERVICES = {
	{ name = "Innkeeper Renee", kinds = { inn = true, food = true }, faction = "Horde", mapId = 1420, x = 61.70, y = 52.00, town = "Brill" },
	{ name = "Hamlin Atkins", kinds = { food = true }, faction = "Horde", mapId = 1420, x = 58.30, y = 50.70, town = "Brill" },
	{ name = "Joshua Kien", kinds = { food = true, ammo = true }, faction = "Horde", mapId = 1420, x = 32.30, y = 65.40, town = "Deathknell" },
	{ name = "Mrs. Winters", kinds = { ammo = true }, faction = "Horde", mapId = 1420, x = 61.10, y = 52.60, town = "Brill" },
	{ name = "Innkeeper Norman", kinds = { inn = true, food = true }, faction = "Horde", mapId = 1458, x = 67.70, y = 37.90, town = "Undercity" },
	{ name = "Eleanor Rusk", kinds = { food = true, ammo = true }, faction = "Horde", mapId = 1458, x = 69.20, y = 48.90, town = "Undercity" },
	{ name = "Tawny Grisette", kinds = { food = true }, faction = "Horde", mapId = 1458, x = 65.19, y = 49.84, town = "Undercity" },
	{ name = "Hannah Akeley", kinds = { reagent = true }, faction = "Horde", mapId = 1458, x = 82.80, y = 15.80, town = "Undercity" },
	{ name = "Thomas Mordan", kinds = { reagent = true }, faction = "Horde", mapId = 1458, x = 69.70, y = 39.00, town = "Undercity" },
	{ name = "Ezekiel Graves", kinds = { poison = true }, faction = "Horde", mapId = 1458, x = 75.20, y = 51.20, town = "Undercity" },
	{ name = "Abigail Sawyer", kinds = { ammo = true }, faction = "Horde", mapId = 1458, x = 54.70, y = 38.80, town = "Undercity" },
	{ name = "Innkeeper Bates", kinds = { inn = true, food = true }, faction = "Horde", mapId = 1421, x = 43.20, y = 41.30, town = "the Sepulcher" },
	{ name = "Gwyn Farrow", kinds = { food = true }, faction = "Horde", mapId = 1421, x = 44.00, y = 39.80, town = "the Sepulcher" },
	{ name = "Patrice Dwyer", kinds = { poison = true }, faction = "Horde", mapId = 1421, x = 42.90, y = 41.80, town = "the Sepulcher" },
	{ name = "Edwin Harly", kinds = { ammo = true }, faction = "Horde", mapId = 1421, x = 44.00, y = 39.90, town = "the Sepulcher" },
	{ name = "Nadia Vernon", kinds = { ammo = true }, faction = "Horde", mapId = 1421, x = 45.00, y = 39.30, town = "the Sepulcher" },

	{ name = "Innkeeper Grosk", kinds = { inn = true, food = true }, faction = "Horde", mapId = 1411, x = 51.50, y = 41.60, town = "Razor Hill" },
	{ name = "Grimtak", kinds = { food = true }, faction = "Horde", mapId = 1411, x = 51.10, y = 42.60, town = "Razor Hill" },
	{ name = "Zlagk", kinds = { food = true }, faction = "Horde", mapId = 1411, x = 42.60, y = 67.20, town = "Valley of Trials" },
	{ name = "Hai'zan", kinds = { food = true }, faction = "Horde", mapId = 1411, x = 55.60, y = 73.60, town = "Sen'jin Village" },
	{ name = "Duokna", kinds = { ammo = true }, faction = "Horde", mapId = 1411, x = 42.60, y = 67.30, town = "Valley of Trials" },
	{ name = "K'waii", kinds = { ammo = true }, faction = "Horde", mapId = 1411, x = 56.30, y = 73.40, town = "Sen'jin Village" },
	{ name = "Innkeeper Gryshka", kinds = { inn = true, food = true }, faction = "Horde", mapId = 1454, x = 54.10, y = 68.40, town = "Orgrimmar" },
	{ name = "Barkeep Morag", kinds = { food = true }, faction = "Horde", mapId = 1454, x = 54.60, y = 67.70, town = "Orgrimmar" },
	{ name = "Borstan", kinds = { food = true }, faction = "Horde", mapId = 1454, x = 57.20, y = 53.30, town = "Orgrimmar" },
	{ name = "Horthus", kinds = { reagent = true }, faction = "Horde", mapId = 1454, x = 45.40, y = 56.50, town = "Orgrimmar" },
	{ name = "Hagrus", kinds = { reagent = true }, faction = "Horde", mapId = 1454, x = 46.00, y = 45.70, town = "Orgrimmar" },
	{ name = "Rekkul", kinds = { poison = true }, faction = "Horde", mapId = 1454, x = 42.10, y = 49.50, town = "Orgrimmar" },
	{ name = "Kaja", kinds = { ammo = true }, faction = "Horde", mapId = 1454, x = 52.10, y = 62.10, town = "Orgrimmar" },
	{ name = "Jin'sora", kinds = { ammo = true }, faction = "Horde", mapId = 1454, x = 78.10, y = 38.50, town = "Orgrimmar" },

	{ name = "Innkeeper Boorand Plainswind", kinds = { inn = true, food = true }, faction = "Horde", mapId = 1413, x = 52.00, y = 29.90, town = "the Crossroads" },
	{ name = "Moorane Hearthgrain", kinds = { food = true }, faction = "Horde", mapId = 1413, x = 52.40, y = 30.50, town = "the Crossroads" },
	{ name = "Zargh", kinds = { food = true }, faction = "Horde", mapId = 1413, x = 52.60, y = 29.80, town = "the Crossroads" },
	{ name = "Hula'mahi", kinds = { reagent = true, poison = true }, faction = "Horde", mapId = 1413, x = 51.40, y = 30.20, town = "the Crossroads" },
	{ name = "Barg", kinds = { ammo = true }, faction = "Horde", mapId = 1413, x = 51.70, y = 29.90, town = "the Crossroads" },
	{ name = "Uthrok", kinds = { ammo = true }, faction = "Horde", mapId = 1413, x = 51.10, y = 29.10, town = "the Crossroads" },
	{ name = "Innkeeper Byula", kinds = { inn = true, food = true }, faction = "Horde", mapId = 1413, x = 45.60, y = 59.00, town = "Camp Taurajo" },
	{ name = "Gahroot", kinds = { food = true }, faction = "Horde", mapId = 1413, x = 44.70, y = 59.40, town = "Camp Taurajo" },
	{ name = "Innkeeper Wiley", kinds = { inn = true, food = true }, faction = "Both", mapId = 1413, x = 62.00, y = 39.40, town = "Ratchet" },
	{ name = "Jazzik", kinds = { food = true, ammo = true }, faction = "Both", mapId = 1413, x = 61.90, y = 38.80, town = "Ratchet" },

	{ name = "Innkeeper Jayka", kinds = { inn = true, food = true }, faction = "Horde", mapId = 1442, x = 47.50, y = 62.10, town = "Sun Rock Retreat" },
	{ name = "Krond", kinds = { food = true }, faction = "Horde", mapId = 1442, x = 46.20, y = 58.40, town = "Sun Rock Retreat" },
	{ name = "Jeeda", kinds = { reagent = true }, faction = "Horde", mapId = 1442, x = 47.60, y = 61.60, town = "Sun Rock Retreat" },
	{ name = "Borand", kinds = { ammo = true }, faction = "Horde", mapId = 1442, x = 45.40, y = 59.10, town = "Sun Rock Retreat" },

	{ name = "Moodan Sungrain", kinds = { food = true }, faction = "Horde", mapId = 1412, x = 44.30, y = 78.20, town = "Camp Narache" },
	{ name = "Kawnie Softbreeze", kinds = { ammo = true }, faction = "Horde", mapId = 1412, x = 44.80, y = 77.00, town = "Camp Narache" },
	{ name = "Innkeeper Kauth", kinds = { inn = true, food = true }, faction = "Horde", mapId = 1412, x = 45.90, y = 64.20, town = "Bloodhoof Village" },
	{ name = "Jhawna Oatwind", kinds = { food = true }, faction = "Horde", mapId = 1412, x = 46.80, y = 64.50, town = "Bloodhoof Village" },
	{ name = "Innkeeper Pala", kinds = { inn = true, food = true }, faction = "Horde", mapId = 1456, x = 45.80, y = 64.70, town = "Thunder Bluff" },
	{ name = "Fyr Mistrunner", kinds = { food = true }, faction = "Horde", mapId = 1456, x = 41.40, y = 53.20, town = "Thunder Bluff" },
	{ name = "Kuruk", kinds = { food = true, ammo = true }, faction = "Horde", mapId = 1456, x = 38.90, y = 64.70, town = "Thunder Bluff" },
	{ name = "Chepi", kinds = { reagent = true }, faction = "Horde", mapId = 1456, x = 36.40, y = 54.90, town = "Thunder Bluff" },
	{ name = "Jyn Stonehoof", kinds = { ammo = true }, faction = "Horde", mapId = 1456, x = 41.40, y = 62.40, town = "Thunder Bluff" },
	{ name = "Kuna Thunderhorn", kinds = { ammo = true }, faction = "Horde", mapId = 1456, x = 47.00, y = 45.70, town = "Thunder Bluff" },

	{ name = "Brother Danil", kinds = { ammo = true }, faction = "Alliance", mapId = 1429, x = 47.50, y = 41.60, town = "Northshire Abbey" },
	{ name = "Innkeeper Farley", kinds = { inn = true, food = true }, faction = "Alliance", mapId = 1429, x = 43.80, y = 65.80, town = "Goldshire" },
	{ name = "Toddrick", kinds = { food = true }, faction = "Alliance", mapId = 1429, x = 44.20, y = 66.00, town = "Goldshire" },
	{ name = "Brog Hamfist", kinds = { ammo = true }, faction = "Alliance", mapId = 1429, x = 44.00, y = 65.90, town = "Goldshire" },
	{ name = "Jasper Fel", kinds = { reagent = true }, faction = "Alliance", mapId = 1453, x = 80.28, y = 70.07, town = "Stormwind" },
	{ name = "Dawn Brightstar", kinds = { reagent = true }, faction = "Alliance", mapId = 1429, x = 64.90, y = 69.20, town = "Eastvale Logging Camp" },
	{ name = "Innkeeper Allison", kinds = { inn = true, food = true }, faction = "Alliance", mapId = 1453, x = 60.40, y = 75.30, town = "Stormwind" },
	{ name = "Thomas Miller", kinds = { food = true }, faction = "Alliance", mapId = 1453, x = 67.90, y = 72.20, town = "Stormwind" },
	{ name = "Thurman Mullby", kinds = { food = true, ammo = true }, faction = "Alliance", mapId = 1453, x = 64.80, y = 72.20, town = "Stormwind" },
	{ name = "Kyra Boucher", kinds = { reagent = true }, faction = "Alliance", mapId = 1453, x = 63.10, y = 74.90, town = "Stormwind" },
	{ name = "Owen Vaughn", kinds = { reagent = true }, faction = "Alliance", mapId = 1453, x = 47.40, y = 82.50, town = "Stormwind" },
	{ name = "Sloan McCoy", kinds = { poison = true }, faction = "Alliance", mapId = 1453, x = 78.60, y = 70.90, town = "Stormwind" },
	{ name = "Frederick Stover", kinds = { ammo = true }, faction = "Alliance", mapId = 1453, x = 58.30, y = 69.00, town = "Stormwind" },
	{ name = "Marda Weller", kinds = { ammo = true }, faction = "Alliance", mapId = 1453, x = 64.10, y = 68.40, town = "Stormwind" },

	{ name = "Innkeeper Heather", kinds = { inn = true, food = true }, faction = "Alliance", mapId = 1436, x = 52.90, y = 53.70, town = "Sentinel Hill" },
	{ name = "Mike Miller", kinds = { food = true }, faction = "Alliance", mapId = 1436, x = 57.80, y = 53.70, town = "Sentinel Hill" },
	{ name = "William MacGregor", kinds = { ammo = true }, faction = "Alliance", mapId = 1436, x = 57.70, y = 53.90, town = "Sentinel Hill" },
	{ name = "Innkeeper Brianna", kinds = { inn = true, food = true }, faction = "Alliance", mapId = 1433, x = 21.90, y = 44.80, town = "Lakeshire" },
	{ name = "Lindsay Ashlock", kinds = { food = true, ammo = true }, faction = "Alliance", mapId = 1433, x = 23.70, y = 47.30, town = "Lakeshire" },
	{ name = "Kimberly Hiett", kinds = { ammo = true }, faction = "Alliance", mapId = 1433, x = 22.00, y = 45.50, town = "Lakeshire" },
	{ name = "Innkeeper Trelayne", kinds = { inn = true, food = true }, faction = "Alliance", mapId = 1431, x = 73.90, y = 44.40, town = "Darkshire" },
	{ name = "Mabel Solaj", kinds = { food = true, ammo = true }, faction = "Alliance", mapId = 1431, x = 73.60, y = 45.30, town = "Darkshire" },
	{ name = "Alyssa Eva", kinds = { reagent = true }, faction = "Alliance", mapId = 1431, x = 76.30, y = 45.30, town = "Darkshire" },
	{ name = "Malissa", kinds = { poison = true }, faction = "Alliance", mapId = 1431, x = 79.40, y = 44.30, town = "Darkshire" },
	{ name = "Avette Fellwood", kinds = { ammo = true }, faction = "Alliance", mapId = 1431, x = 73.00, y = 44.40, town = "Darkshire" },

	{ name = "Dellylah", kinds = { food = true }, faction = "Alliance", mapId = 1438, x = 59.60, y = 40.70, town = "Shadowglen" },
	{ name = "Keina", kinds = { ammo = true }, faction = "Alliance", mapId = 1438, x = 59.30, y = 41.10, town = "Shadowglen" },
	{ name = "Innkeeper Keldamyr", kinds = { inn = true, food = true }, faction = "Alliance", mapId = 1438, x = 55.60, y = 59.80, town = "Dolanaar" },
	{ name = "Danlyia", kinds = { food = true }, faction = "Alliance", mapId = 1438, x = 55.40, y = 57.20, town = "Dolanaar" },
	{ name = "Aldia", kinds = { ammo = true }, faction = "Alliance", mapId = 1438, x = 55.50, y = 57.10, town = "Dolanaar" },
	{ name = "Jeena Featherbow", kinds = { ammo = true }, faction = "Alliance", mapId = 1438, x = 55.90, y = 59.20, town = "Dolanaar" },
	{ name = "Innkeeper Saelienne", kinds = { inn = true, food = true }, faction = "Alliance", mapId = 1457, x = 67.40, y = 15.60, town = "Darnassus" },
	{ name = "Dendrythis", kinds = { food = true }, faction = "Alliance", mapId = 1457, x = 33.60, y = 15.90, town = "Darnassus" },
	{ name = "Jaeana", kinds = { food = true }, faction = "Alliance", mapId = 1457, x = 64.60, y = 71.70, town = "Darnassus" },
	{ name = "Alaindia", kinds = { reagent = true }, faction = "Alliance", mapId = 1457, x = 38.99, y = 74.25, town = "Darnassus" },
	{ name = "Cyroen", kinds = { reagent = true }, faction = "Alliance", mapId = 1457, x = 33.90, y = 9.50, town = "Darnassus" },
	{ name = "Ellandrieth", kinds = { food = true, ammo = true }, faction = "Alliance", mapId = 1457, x = 64.70, y = 53.00, town = "Darnassus" },
	{ name = "Ariyell Skyshadow", kinds = { ammo = true }, faction = "Alliance", mapId = 1457, x = 58.80, y = 44.50, town = "Darnassus" },

	{ name = "Innkeeper Shaussiy", kinds = { inn = true, food = true }, faction = "Alliance", mapId = 1439, x = 37.00, y = 44.10, town = "Auberdine" },
	{ name = "Allyndia", kinds = { food = true }, faction = "Alliance", mapId = 1439, x = 37.10, y = 43.60, town = "Auberdine" },
	{ name = "Kyndri", kinds = { food = true }, faction = "Alliance", mapId = 1439, x = 36.90, y = 44.60, town = "Auberdine" },
	{ name = "Dalmond", kinds = { ammo = true }, faction = "Alliance", mapId = 1439, x = 37.40, y = 40.50, town = "Auberdine" },

	{ name = "Adlin Pridedrift", kinds = { ammo = true }, faction = "Alliance", mapId = 1426, x = 30.10, y = 71.60, town = "Anvilmar" },
	{ name = "Innkeeper Belm", kinds = { inn = true, food = true }, faction = "Alliance", mapId = 1426, x = 47.40, y = 52.50, town = "Kharanos" },
	{ name = "Kreg Bilmn", kinds = { ammo = true }, faction = "Alliance", mapId = 1426, x = 47.20, y = 52.40, town = "Kharanos" },
	{ name = "Kazan Mogosh", kinds = { food = true }, faction = "Alliance", mapId = 1426, x = 68.60, y = 54.60, town = "Steelgrill's Depot" },
	{ name = "Innkeeper Firebrew", kinds = { inn = true, food = true }, faction = "Alliance", mapId = 1455, x = 18.20, y = 51.50, town = "Ironforge" },
	{ name = "Myra Tyrngaarde", kinds = { food = true }, faction = "Alliance", mapId = 1455, x = 29.60, y = 67.40, town = "Ironforge" },
	{ name = "Bryllia Ironbrand", kinds = { food = true, ammo = true }, faction = "Alliance", mapId = 1455, x = 39.20, y = 74.50, town = "Ironforge" },
	{ name = "Barim Jurgenstaad", kinds = { reagent = true }, faction = "Alliance", mapId = 1455, x = 19.20, y = 56.10, town = "Ironforge" },
	{ name = "Ginny Longberry", kinds = { reagent = true }, faction = "Alliance", mapId = 1455, x = 31.30, y = 27.80, town = "Ironforge" },
	{ name = "Tynnus Venomsprout", kinds = { poison = true, reagent = true }, faction = "Alliance", mapId = 1455, x = 52.90, y = 13.70, town = "Ironforge" },

	{ name = "Innkeeper Hearthstove", kinds = { inn = true, food = true }, faction = "Alliance", mapId = 1432, x = 35.50, y = 48.40, town = "Thelsamar" },
	{ name = "Yanni Stoutheart", kinds = { food = true, ammo = true }, faction = "Alliance", mapId = 1432, x = 34.80, y = 48.60, town = "Thelsamar" },
	{ name = "Innkeeper Helbrek", kinds = { inn = true, food = true }, faction = "Alliance", mapId = 1437, x = 10.70, y = 61.00, town = "Menethil Harbor" },
	{ name = "Falkan Armonis", kinds = { reagent = true }, faction = "Alliance", mapId = 1437, x = 8.30, y = 56.50, town = "Menethil Harbor" },
	{ name = "Innkeeper Faralia", kinds = { inn = true, food = true }, faction = "Alliance", mapId = 1442, x = 35.80, y = 5.70, town = "Stonetalon Peak" },
	{ name = "Chylina", kinds = { food = true, ammo = true }, faction = "Alliance", mapId = 1442, x = 35.50, y = 6.20, town = "Stonetalon Peak" },
	{ name = "Innkeeper Kimlya", kinds = { inn = true, food = true }, faction = "Alliance", mapId = 1440, x = 37.00, y = 49.20, town = "Astranaar" },
	{ name = "Innkeeper Kaylisk", kinds = { inn = true, food = true }, faction = "Horde", mapId = 1440, x = 74.00, y = 60.60, town = "Splintertree Post" },
	{ name = "Innkeeper Abeqwa", kinds = { inn = true, food = true }, faction = "Horde", mapId = 1441, x = 46.10, y = 51.50, town = "Freewind Post" },
	{ name = "Starn", kinds = { ammo = true }, faction = "Horde", mapId = 1441, x = 45.00, y = 50.60, town = "Freewind Post" },
	{ name = "Innkeeper Shay", kinds = { inn = true, food = true }, faction = "Horde", mapId = 1424, x = 62.80, y = 19.00, town = "Tarren Mill" },
	{ name = "Kayren Soothallow", kinds = { food = true, ammo = true }, faction = "Horde", mapId = 1424, x = 62.60, y = 20.00, town = "Tarren Mill" },
	{ name = "Innkeeper Anderson", kinds = { inn = true, food = true }, faction = "Alliance", mapId = 1424, x = 51.20, y = 58.90, town = "Southshore" },
	{ name = "Sarah Raycroft", kinds = { food = true, ammo = true }, faction = "Alliance", mapId = 1424, x = 49.00, y = 55.20, town = "Southshore" },
	{ name = "Jaysin Lanyda", kinds = { reagent = true, poison = true }, faction = "Both", mapId = 1424, x = 50.80, y = 59.00, town = "Southshore" },
	{ name = "Innkeeper Thulbek", kinds = { inn = true, food = true }, faction = "Horde", mapId = 1434, x = 31.50, y = 29.80, town = "Grom'gol" },
	{ name = "Uthok", kinds = { food = true, ammo = true }, faction = "Horde", mapId = 1434, x = 31.60, y = 28.00, town = "Grom'gol" },
	{ name = "Corporal Bluth", kinds = { food = true, ammo = true }, faction = "Alliance", mapId = 1434, x = 38.00, y = 3.00, town = "Rebel Camp" },
	{ name = "Innkeeper Skindle", kinds = { inn = true, food = true }, faction = "Both", mapId = 1434, x = 27.00, y = 77.20, town = "Booty Bay" },
	{ name = "Haren Kanmae", kinds = { ammo = true }, faction = "Both", mapId = 1434, x = 28.20, y = 74.40, town = "Booty Bay" },
	{ name = "Sly Garrett", kinds = { poison = true }, faction = "Both", mapId = 1434, x = 28.40, y = 76.80, town = "Booty Bay" },
	{ name = "Narj Deepslice", kinds = { food = true }, faction = "Alliance", mapId = 1417, x = 45.50, y = 47.60, town = "Refuge Pointe" },
	{ name = "Innkeeper Adegwa", kinds = { inn = true, food = true }, faction = "Horde", mapId = 1417, x = 73.80, y = 32.60, town = "Hammerfall" },
	{ name = "Mu'uta", kinds = { ammo = true }, faction = "Horde", mapId = 1417, x = 72.50, y = 33.40, town = "Hammerfall" },
	{ name = "Innkeeper Janene", kinds = { inn = true, food = true }, faction = "Alliance", mapId = 1445, x = 66.60, y = 45.20, town = "Theramore" },
	{ name = "Torq Ironblast", kinds = { ammo = true }, faction = "Alliance", mapId = 1445, x = 67.50, y = 48.00, town = "Theramore" },
	{ name = "Helenia Olden", kinds = { reagent = true }, faction = "Alliance", mapId = 1445, x = 66.40, y = 51.50, town = "Theramore" },
	{ name = "Ogg'marr", kinds = { food = true }, faction = "Horde", mapId = 1445, x = 36.70, y = 30.97, town = "Brackenwall Village" },
	{ name = "Balai Lok'Wein", kinds = { reagent = true }, faction = "Horde", mapId = 1445, x = 36.50, y = 30.40, town = "Brackenwall Village" },
	{ name = "Innkeeper Shul'kar", kinds = { inn = true, food = true }, faction = "Horde", mapId = 1418, x = 2.80, y = 45.90, town = "Kargath" },
	{ name = "Grawl", kinds = { food = true }, faction = "Horde", mapId = 1418, x = 3.10, y = 45.90, town = "Kargath" },
	{ name = "Coriella Calmbreeze", kinds = { inn = true, food = true }, faction = "Both", mapId = 2521, x = 43.00, y = 43.30, town = "Shen'dar Village" },
	{ name = "Donaal Downbreeze", kinds = { inn = true, food = true }, faction = "Both", mapId = 2521, x = 62.20, y = 72.70, town = "Valanaar" },
	{ name = "Uualia Suncrest", kinds = { food = true, ammo = true }, faction = "Both", mapId = 2521, x = 42.80, y = 24.40, town = "Thendal Village" },
	{ name = "Veena Vericloud", kinds = { food = true, ammo = true }, faction = "Both", mapId = 2521, x = 44.60, y = 45.40, town = "Shen'dar Village" },
	{ name = "Antelariaa Cloudgaze", kinds = { food = true, ammo = true }, faction = "Both", mapId = 2521, x = 63.00, y = 77.80, town = "Valanaar" },
	{ name = "Innkeeper Lyshaerya", kinds = { inn = true, food = true }, faction = "Alliance", mapId = 1443, x = 66.30, y = 6.60, town = "Nijel's Point" },
	{ name = "Innkeeper Sikewa", kinds = { inn = true, food = true }, faction = "Horde", mapId = 1443, x = 24.10, y = 68.20, town = "Shadowprey Village" },
	{ name = "Adarien", kinds = { inn = true, food = true }, faction = "Both", mapId = 2652, x = 42.40, y = 69.70, town = "Shen'dralas" },
	{ name = "Innkeeper Fizzgrimble", kinds = { inn = true, food = true }, faction = "Both", mapId = 1446, x = 52.50, y = 28.00, town = "Gadgetzan" },
	{ name = "Innkeeper Shyria", kinds = { inn = true, food = true }, faction = "Alliance", mapId = 1444, x = 31.00, y = 43.50, town = "Feathermoon Stronghold" },
	{ name = "Innkeeper Greul", kinds = { inn = true, food = true }, faction = "Horde", mapId = 1444, x = 74.80, y = 45.10, town = "Camp Mojache" },
	{ name = "Innkeeper Vizzie", kinds = { inn = true, food = true }, faction = "Both", mapId = 1452, x = 61.40, y = 38.80, town = "Everlook" },
	{ name = "Caitir Flinthew", kinds = { inn = true, food = true }, faction = "Alliance", mapId = 2482, x = 15.70, y = 50.50, town = "Elderwild" },
	{ name = "Ortak Lomgok", kinds = { inn = true, food = true }, faction = "Horde", mapId = 2482, x = 12.90, y = 52.90, town = "Elderwild" },
	{ name = "Sebelia", kinds = { inn = true, food = true }, faction = "Both", mapId = 2482, x = 70.90, y = 51.50, town = "Summit of Eternity" },
	{ name = "Innkeeper Thulfram", kinds = { inn = true, food = true }, faction = "Alliance", mapId = 1425, x = 14.10, y = 41.60, town = "Aerie Peak" },
	{ name = "Lard", kinds = { inn = true, food = true }, faction = "Horde", mapId = 1425, x = 78.20, y = 81.30, town = "Revantusk Village" },
	{ name = "Innkeeper Karakul", kinds = { inn = true, food = true }, faction = "Horde", mapId = 1435, x = 45.10, y = 56.50, town = "Stonard" },
	{ name = "Barracks Master Harlan", kinds = { inn = true, food = true }, faction = "Alliance", mapId = 2548, x = 64.60, y = 84.10, town = "Farholde Keep" },
	{ name = "Innkeeper Toka", kinds = { inn = true, food = true }, faction = "Horde", mapId = 2548, x = 58.00, y = 45.10, town = "Rog'mar" },
	{ name = "Innkeeper Zizplink", kinds = { inn = true, food = true }, faction = "Both", mapId = 2548, x = 78.80, y = 54.00, town = "Powderfuse Port" },
	{ name = "Calandrath", kinds = { inn = true, food = true }, faction = "Both", mapId = 1451, x = 51.90, y = 39.20, town = "Cenarion Hold" },
	{ name = "Jessica Chambers", kinds = { inn = true, food = true }, faction = "Both", mapId = 1423, x = 71.80, y = 48.50, town = "Light's Hope Chapel" },
	{ name = "Berdun Cliffbrew", kinds = { inn = true, food = true }, faction = "Alliance", mapId = 1447, x = 12.60, y = 77.40, town = "Talrendis Point" },
	{ name = "Kurll", kinds = { food = true }, faction = "Horde", mapId = 1447, x = 21.90, y = 52.00, town = "Valormok" },
	{ name = "Gabrielle Chase", kinds = { food = true }, faction = "Alliance", mapId = 1428, x = 84.20, y = 67.80, town = "Morgan's Vigil" },
	{ name = "Gruna", kinds = { food = true }, faction = "Both", mapId = 1428, x = 65.70, y = 23.90, town = "Flame Crest" },
}

local SERVICE_KINDS = {
	reagent = true,
	poison = true,
	ammo = true,
	food = true,
	inn = true,
}

-- Public spirit healer spots. Nearest pick uses world distance.
local SPIRITS = {
	{ name = "Spirit Healer", kind = "spirit", faction = "Horde", mapId = 1420, x = 31.20, y = 64.80, town = "Deathknell" },
	{ name = "Spirit Healer", kind = "spirit", faction = "Horde", mapId = 1420, x = 56.20, y = 49.40, town = "Brill" },
	{ name = "Spirit Healer", kind = "spirit", faction = "Horde", mapId = 1420, x = 62.20, y = 68.00, town = "Ruins of Lordaeron" },
	{ name = "Spirit Healer", kind = "spirit", faction = "Alliance", mapId = 1420, x = 79.00, y = 40.80, town = "Faol's Rest" },
	{ name = "Spirit Healer", kind = "spirit", faction = "Horde", mapId = 1420, x = 82.00, y = 69.50, town = "The Bulwark" },
	{ name = "Spirit Healer", kind = "spirit", faction = "Horde", mapId = 1458, x = 67.60, y = 14.20, town = "Undercity" },
	{ name = "Spirit Healer", kind = "spirit", faction = "Horde", mapId = 1421, x = 44.20, y = 41.50, town = "the Sepulcher" },
	{ name = "Spirit Healer", kind = "spirit", faction = "Horde", mapId = 1411, x = 44.20, y = 69.40, town = "Valley of Trials" },
	{ name = "Spirit Healer", kind = "spirit", faction = "Horde", mapId = 1411, x = 53.50, y = 44.50, town = "Razor Hill" },
	{ name = "Spirit Healer", kind = "spirit", faction = "Horde", mapId = 1411, x = 57.50, y = 73.20, town = "Sen'jin Village" },
	{ name = "Spirit Healer", kind = "spirit", faction = "Horde", mapId = 1411, x = 47.00, y = 17.50, town = "Orgrimmar" },
	{ name = "Spirit Healer", kind = "spirit", faction = "Horde", mapId = 1413, x = 50.70, y = 32.50, town = "the Crossroads" },
	{ name = "Spirit Healer", kind = "spirit", faction = "Horde", mapId = 1413, x = 45.20, y = 61.00, town = "Camp Taurajo" },
	{ name = "Spirit Healer", kind = "spirit", faction = "Both", mapId = 1413, x = 60.20, y = 39.80, town = "Ratchet" },
	{ name = "Spirit Healer", kind = "spirit", faction = "Horde", mapId = 1442, x = 57.50, y = 62.00, town = "Sun Rock Retreat" },
	{ name = "Spirit Healer", kind = "spirit", faction = "Horde", mapId = 1412, x = 42.60, y = 78.00, town = "Camp Narache" },
	{ name = "Spirit Healer", kind = "spirit", faction = "Horde", mapId = 1412, x = 45.84, y = 59.48, town = "Bloodhoof Village" },
	{ name = "Spirit Healer", kind = "spirit", faction = "Horde", mapId = 1456, x = 56.60, y = 17.60, town = "Thunder Bluff" },
	{ name = "Spirit Healer", kind = "spirit", faction = "Alliance", mapId = 1429, x = 49.50, y = 43.40, town = "Northshire" },
	{ name = "Spirit Healer", kind = "spirit", faction = "Alliance", mapId = 1429, x = 39.50, y = 60.50, town = "Goldshire" },
	{ name = "Spirit Healer", kind = "spirit", faction = "Alliance", mapId = 1429, x = 83.50, y = 69.50, town = "Eastvale" },
	{ name = "Spirit Healer", kind = "spirit", faction = "Alliance", mapId = 1436, x = 51.60, y = 49.60, town = "Sentinel Hill" },
	{ name = "Spirit Healer", kind = "spirit", faction = "Alliance", mapId = 1433, x = 15.69, y = 56.56, town = "Lakeshire" },
	{ name = "Spirit Healer", kind = "spirit", faction = "Alliance", mapId = 1431, x = 20.00, y = 49.40, town = "Duskwood" },
	{ name = "Spirit Healer", kind = "spirit", faction = "Alliance", mapId = 1431, x = 75.00, y = 59.00, town = "Darkshire" },
	{ name = "Spirit Healer", kind = "spirit", faction = "Alliance", mapId = 1438, x = 58.70, y = 42.50, town = "Shadowglen" },
	{ name = "Spirit Healer", kind = "spirit", faction = "Alliance", mapId = 1438, x = 56.20, y = 63.20, town = "Dolanaar" },
	{ name = "Spirit Healer", kind = "spirit", faction = "Alliance", mapId = 1457, x = 77.20, y = 26.70, town = "Darnassus" },
	{ name = "Spirit Healer", kind = "spirit", faction = "Alliance", mapId = 1439, x = 41.80, y = 36.50, town = "Auberdine" },
	{ name = "Spirit Healer", kind = "spirit", faction = "Alliance", mapId = 1439, x = 43.50, y = 92.30, town = "Darkshore" },
	{ name = "Spirit Healer", kind = "spirit", faction = "Alliance", mapId = 1426, x = 29.50, y = 69.80, town = "Anvilmar" },
	{ name = "Spirit Healer", kind = "spirit", faction = "Alliance", mapId = 1426, x = 47.00, y = 55.00, town = "Kharanos" },
	{ name = "Spirit Healer", kind = "spirit", faction = "Alliance", mapId = 1426, x = 54.20, y = 39.00, town = "Dun Morogh" },
	{ name = "Spirit Healer", kind = "spirit", faction = "Alliance", mapId = 1432, x = 32.50, y = 46.80, town = "Thelsamar" },
	{ name = "Spirit Healer", kind = "spirit", faction = "Alliance", mapId = 1437, x = 11.50, y = 43.40, town = "Wetlands" },
	{ name = "Spirit Healer", kind = "spirit", faction = "Alliance", mapId = 1437, x = 49.50, y = 41.50, town = "Menethil Harbor" },
	{ name = "Spirit Healer", kind = "spirit", faction = "Both", mapId = 1440, x = 40.20, y = 53.00, town = "Astranaar" },
	{ name = "Spirit Healer", kind = "spirit", faction = "Both", mapId = 1440, x = 80.69, y = 58.39, town = "Splintertree Post" },
	{ name = "Spirit Healer", kind = "spirit", faction = "Alliance", mapId = 1445, x = 63.60, y = 42.40, town = "Theramore" },
	{ name = "Spirit Healer", kind = "spirit", faction = "Both", mapId = 1418, x = 8.40, y = 55.30, town = "Badlands" },
	{ name = "Spirit Healer", kind = "spirit", faction = "Both", mapId = 1443, x = 50.40, y = 62.90, town = "Desolace" },
	{ name = "Spirit Healer", kind = "spirit", faction = "Both", mapId = 1435, x = 50.30, y = 62.40, town = "Swamp of Sorrows" },
	{ name = "Spirit Healer", kind = "spirit", faction = "Both", mapId = 1425, x = 16.90, y = 44.50, town = "The Hinterlands" },
	{ name = "Spirit Healer", kind = "spirit", faction = "Both", mapId = 1446, x = 53.90, y = 28.80, town = "Tanaris" },
	{ name = "Spirit Healer", kind = "spirit", faction = "Both", mapId = 1444, x = 54.80, y = 48.00, town = "Feralas" },
	{ name = "Spirit Healer", kind = "spirit", faction = "Both", mapId = 1452, x = 61.50, y = 35.40, town = "Winterspring" },
	{ name = "Spirit Healer", kind = "spirit", faction = "Both", mapId = 1427, x = 35.50, y = 22.80, town = "Searing Gorge" },
	{ name = "Spirit Healer", kind = "spirit", faction = "Both", mapId = 1428, x = 64.10, y = 24.10, town = "Burning Steppes" },
	{ name = "Spirit Healer", kind = "spirit", faction = "Both", mapId = 1422, x = 65.80, y = 74.20, town = "Western Plaguelands" },
	{ name = "Spirit Healer", kind = "spirit", faction = "Both", mapId = 1423, x = 32.40, y = 59.40, town = "Eastern Plaguelands" },
	{ name = "Spirit Healer", kind = "spirit", faction = "Both", mapId = 1419, x = 51.10, y = 12.10, town = "Blasted Lands" },
	{ name = "Spirit Healer", kind = "spirit", faction = "Both", mapId = 1451, x = 47.20, y = 37.30, town = "Silithus" },
	{ name = "Spirit Healer", kind = "spirit", faction = "Both", mapId = 1447, x = 14.00, y = 78.60, town = "Talrendis Point" },
	{ name = "Spirit Healer", kind = "spirit", faction = "Both", mapId = 1447, x = 54.30, y = 71.50, town = "Southridge Beach" },
	{ name = "Spirit Healer", kind = "spirit", faction = "Both", mapId = 1447, x = 70.40, y = 16.10, town = "Azshara" },
}

local function playerFaction()
	local faction = Compat.Call(UnitFactionGroup, "player")
	if type(faction) == "string" and not Compat.IsSecret(faction) then
		return faction
	end
	return nil
end

local function playerClass()
	local _, classFile = Compat.Call(UnitClass, "player")
	if type(classFile) == "string" and not Compat.IsSecret(classFile) then
		return classFile:lower()
	end
	return nil
end

local function distanceTo(trainer)
	local continent1, wx1, wy1
	local mapId = Compat.PlayerMap()
	local px, py = Compat.PlayerMapPos(mapId)
	if mapId and px then
		continent1, wx1, wy1 = Compat.WorldPos(mapId, px * 100, py * 100)
	end
	local continent2, wx2, wy2 = Compat.PlaceWorldPos(trainer.mapId, trainer.x, trainer.y)
	if wx1 and wx2 and (not continent1 or not continent2 or continent1 == continent2) then
		local dx = wx2 - wx1
		local dy = wy2 - wy1
		return math.sqrt(dx * dx + dy * dy)
	end
	if mapId == trainer.mapId and px then
		local dx = (trainer.x / 100) - px
		local dy = (trainer.y / 100) - py
		return math.sqrt(dx * dx + dy * dy) * 1000
	end
	return 100000 + (trainer.mapId or 0)
end

local function factionOk(entry, faction)
	if not faction then
		return true
	end
	return entry.faction == faction or entry.faction == "Both"
end

function Trainers:Distance(entry)
	return distanceTo(entry)
end

function Trainers:Suits(entry)
	return factionOk(entry, playerFaction())
end

-- Calls for every inn of this side, until one call answers.
function Trainers:Inns(call)
	local faction = playerFaction()
	for i = 1, #SERVICES do
		local answer = SERVICES[i].kinds.inn and factionOk(SERVICES[i], faction) and call(SERVICES[i])
		if answer then
			return answer
		end
	end
	return nil
end

function Trainers:Inn(accept)
	local faction = playerFaction()
	for i = 1, #SERVICES do
		if SERVICES[i].kinds.inn and factionOk(SERVICES[i], faction) and accept(SERVICES[i]) then
			return SERVICES[i]
		end
	end
	return nil
end

-- The first villages only teach the first few levels.
local BEGINNERS = { [1429] = "Northshire Abbey", [1420] = "Deathknell", [1411] = "Valley of Trials", [1438] = "Shadowglen", [1426] = "Anvilmar", [1412] = "Camp Narache" }
local BEGINNER_LEVEL = 6
for i = 1, #LIST do
	LIST[i].beginner = BEGINNERS[LIST[i].mapId] == LIST[i].town or nil
end
local CLASS_SECONDS = 5

-- The class trainer who is reached soonest, by any way there is.
function Trainers:FindClass()
	local time, level = GetTime(), ns:PlayerLevel()
	local kept = self.classTrainer
	if kept and kept.level == level and time - kept.time < CLASS_SECONDS then
		return kept.trainer, kept.trainer and distanceTo(kept.trainer)
	end
	local faction, classFile = playerFaction(), playerClass()
	local best, bestCost
	for i = 1, #LIST do
		local trainer = LIST[i]
		if trainer.kind == "class" and trainer.class == classFile and factionOk(trainer, faction) and (level <= BEGINNER_LEVEL or not trainer.beginner) then
			local plan = ns.Trips:Plan(trainer)
			local cost = plan and plan.seconds or 100000 + distanceTo(trainer)
			if not bestCost or cost < bestCost then
				best, bestCost = trainer, cost
			end
		end
	end
	self.classTrainer = { time = time, level = level, trainer = best }
	return best, best and distanceTo(best)
end

-- A trainer only teaches up to a rank of their own. Rank 1 is Apprentice, 4 is Artisan.
function Trainers:FindNearest(kind, skill)
	local rank = kind == "profession" and skill and ns.Professions:NextRank(skill)
	return self:FindOf(kind, skill, rank)
end

-- The profession a player typed, in English or in the language of the game.
function Trainers:SkillNamed(text)
	local want = text:lower()
	if want == "gathering" then
		return "gathering"
	end
	for i = 1, #LIST do
		local skill = LIST[i].skill
		if skill and (skill:lower() == want or L[skill]:lower() == want) then
			return skill
		end
	end
	return nil
end

function Trainers:FindOf(kind, skill, rank)
	if kind == "class" then
		return self:FindClass()
	end
	local faction = playerFaction()
	local best, bestDist
	if SERVICE_KINDS[kind] then
		for i = 1, #SERVICES do
			local vendor = SERVICES[i]
			if vendor.kinds[kind] and factionOk(vendor, faction) then
				local dist = distanceTo(vendor)
				if not bestDist or dist < bestDist then
					best = vendor
					bestDist = dist
				end
			end
		end
		return best, bestDist
	end
	for i = 1, #LIST do
		local trainer = LIST[i]
		local ok = trainer.kind == kind and factionOk(trainer, faction)
		if ok and kind == "repair" then
			ok = trainer.kind == "repair"
		end
		if kind == "vendor" then
			ok = trainer.kind == "repair" and factionOk(trainer, faction)
		end
		if ok and kind == "profession" then
			local want = skill and skill:lower() or "gathering"
			if want == "gathering" then
				ok = trainer.skill == "Herbalism" or trainer.skill == "Mining" or trainer.skill == "Skinning"
			else
				ok = trainer.skill:lower() == want and (not rank or rank <= (trainer.teaches or 4) and rank >= (trainer.from or 1))
			end
		end
		if ok then
			local dist = distanceTo(trainer)
			if not bestDist or dist < bestDist then
				best = trainer
				bestDist = dist
			end
		end
	end
	if not best and rank then
		return self:FindOf(kind, skill)
	end
	return best, bestDist
end

local function considerSpirit(best, bestDist, healer)
	if not healer then
		return best, bestDist
	end
	local dist = distanceTo(healer)
	if not bestDist or dist < bestDist then
		return healer, dist
	end
	return best, bestDist
end

function Trainers:FindNearestSpirit()
	local releaseMap, releaseX, releaseY = Compat.DeathReleasePoint()
	if releaseMap and (Compat.IsDead() or Compat.IsGhost()) then
		return {
			name = L["Spirit Healer"],
			kind = "spirit",
			mapId = releaseMap,
			x = releaseX,
			y = releaseY,
			town = L["Graveyard"],
		}
	end
	local best, bestDist
	local seen = {}
	local function scanMap(mapId)
		mapId = Compat.Number(mapId)
		if not mapId or seen[mapId] then
			return
		end
		seen[mapId] = true
		local yards = Compat.Graveyards and Compat.Graveyards(mapId)
		if not yards then
			return
		end
		for i = 1, #yards do
			local row = yards[i]
			best, bestDist = considerSpirit(best, bestDist, {
				name = L["Spirit Healer"],
				kind = "spirit",
				mapId = row.mapId,
				x = row.x,
				y = row.y,
				town = row.name or L["Graveyard"],
			})
		end
	end
	local mapId = Compat.PlayerMap()
	scanMap(mapId)
	local walk = mapId
	for _ = 1, 4 do
		walk = Compat.ParentMap(walk)
		scanMap(walk)
	end
	if best then
		return best, bestDist
	end
	local faction = playerFaction()
	for i = 1, #SPIRITS do
		local healer = SPIRITS[i]
		if factionOk(healer, faction) then
			best, bestDist = considerSpirit(best, bestDist, healer)
		end
	end
	return best, bestDist
end

function Trainers:ClassSupply()
	local classFile = playerClass()
	if classFile == "rogue" then
		return "poison", L["Flash Powder"], L["Poison vendor"]
	end
	if classFile == "hunter" then
		return "ammo", L["Arrows and shot"], L["Ammo vendor"]
	end
	if classFile == "shaman" then
		return "reagent", L["Ankh"], L["Reagent vendor"]
	end
	if classFile == "mage" then
		return "reagent", L["Runes and powder"], L["Reagent vendor"]
	end
	if classFile == "priest" then
		return "reagent", L["Candles"], L["Reagent vendor"]
	end
	if classFile == "paladin" then
		return "reagent", L["Holy symbols"], L["Reagent vendor"]
	end
	if classFile == "druid" then
		return "reagent", L["Seeds and berries"], L["Reagent vendor"]
	end
	if classFile == "warlock" then
		return "reagent", L["Figurines and stones"], L["Reagent vendor"]
	end
	return nil
end

function ns:GetNavPoint()
	if self.nav then
		if self.nav.kind == "corpse" then
			local mapId, x, y = Compat.CorpsePoint()
			if mapId then
				self.nav.mapId, self.nav.x, self.nav.y = mapId, x, y
			end
		end
		return self.Trips:Point() or { mapId = self.nav.mapId, x = self.nav.x, y = self.nav.y }
	end
	local step = self.GetLiveStep and self:GetLiveStep() or (self.GetCurrentStep and self:GetCurrentStep())
	local first = self.Trips:Point()
	if first then
		return first
	end
	if step and self.IsTravelStep and self:IsTravelStep(step) then
		return self:GetTravelWaypoint(step)
	end
	return self:StepPoint(step)
end

function ns:UpdateDeathNav()
	if Compat.IsGhost() and not self:OneLife() then
		-- The errand of before waits until the player is alive.
		if self.nav and self.nav.kind ~= "corpse" and self.nav.kind ~= "spirit" then
			self.navBefore = self.nav
		end
		if self.nav and self.nav.kind == "spirit" and self.nav.manual then
			return
		end
		local mapId, x, y = Compat.CorpsePoint()
		if mapId then
			self.nav = {
				kind = "corpse",
				name = L["Your corpse"],
				town = L["Corpse"],
				mapId = mapId,
				x = x,
				y = y,
			}
			return
		end
		if not self.nav or self.nav.kind ~= "spirit" then
			local healer = Trainers:FindNearestSpirit()
			if healer then
				self.nav = {
					kind = "spirit",
					name = healer.name,
					town = healer.town,
					mapId = healer.mapId,
					x = healer.x,
					y = healer.y,
				}
			end
		end
		return
	end
	if self.nav and (self.nav.kind == "corpse" or (self.nav.kind == "spirit" and (not self.nav.manual or (self.nav.asGhost and not Compat.IsDead())))) then
		self.nav = self.navBefore
		self.navBefore = nil
	end
end

function ns:ClearTrainerNav()
	self.nav, self.navBefore = nil, nil
	self:UpdateDeathNav()
end

function ns:GuideToClassTrainer()
	local trainer = Trainers:FindNearest("class")
	if not trainer then
		self:Print(L["No class trainer is listed for this area yet."])
		return
	end
	self.nav = {
		kind = "class",
		learning = ns.Skills:Count() > 0,
		name = trainer.name,
		town = trainer.town,
		mapId = trainer.mapId,
		x = trainer.x,
		y = trainer.y,
	}
	local pending = ns.Skills and ns.Skills:Count() or 0
	local cost, exact = 0, false
	if pending > 0 then
		cost, exact = ns.Skills:TotalCost()
	end
	if cost > 0 then
		local costText = exact and ns:FormatMoney(cost) or L["about %s"]:format(ns:FormatMoney(cost))
		self:Print(L["Guiding to %s in %s. Training costs %s."]:format(trainer.name, trainer.town, costText))
	else
		self:Print(L["Guiding to %s in %s."]:format(trainer.name, trainer.town))
	end
	self:RequestRefresh()
end

function ns:GuideToProfessionTrainer(skillName)
	skillName = skillName or (ns.Professions and ns.Professions:SuggestedSkill()) or "gathering"
	local trainer = Trainers:FindNearest("profession", skillName)
	if not trainer and skillName ~= "gathering" then
		trainer = Trainers:FindNearest("profession", "gathering")
	end
	if not trainer then
		self:Print(L["No profession trainer is listed for this area yet."])
		return
	end
	self.nav = {
		kind = "profession",
		skill = (skillName ~= "gathering" and skillName) or trainer.skill,
		name = trainer.name,
		town = trainer.town,
		mapId = trainer.mapId,
		x = trainer.x,
		y = trainer.y,
	}
	local skill
	local list = ns.Professions:List()
	for i = 1, #list do
		if list[i].name == skillName then
			skill = list[i]
			break
		end
	end
	local cost, exact = ns.Professions:ProfessionTrainCost(skill)
	if cost then
		local costText = exact and ns:FormatMoney(cost) or L["about %s"]:format(ns:FormatMoney(cost))
		self:Print(L["Guiding to %s in %s. Training costs %s."]:format(trainer.name, trainer.town, costText))
	else
		self:Print(L["Guiding to %s in %s. Open the trainer for the recipe costs."]:format(trainer.name, trainer.town))
	end
	self:RequestRefresh()
end

function ns:GuideToRepair()
	local trainer = Trainers:FindNearest("repair")
	if not trainer then
		self:Print(L["No repair vendor is listed for this area yet."])
		return
	end
	self.nav = {
		kind = "repair",
		name = trainer.name,
		town = trainer.town,
		mapId = trainer.mapId,
		x = trainer.x,
		y = trainer.y,
	}
	self:Print(L["Guiding to %s in %s for repairs."]:format(trainer.name, trainer.town))
	self:RequestRefresh()
end

function ns:GuideToVendor()
	local vendor = Trainers:FindNearest("vendor")
	if not vendor then
		self:Print(L["No vendor is listed for this area yet."])
		return
	end
	self.nav = {
		kind = "vendor",
		name = vendor.name,
		town = vendor.town,
		mapId = vendor.mapId,
		x = vendor.x,
		y = vendor.y,
	}
	self:Print(L["Guiding to %s in %s to sell junk."]:format(vendor.name, vendor.town))
	self:RequestRefresh()
end

function ns:GuideToCorpse()
	local mapId, x, y = Compat.CorpsePoint()
	if not mapId then
		self:Print(L["Your corpse is not on this map yet."])
		return
	end
	self.nav = {
		kind = "corpse",
		name = L["Your corpse"],
		town = L["Corpse"],
		mapId = mapId,
		x = x,
		y = y,
	}
	self:Print(L["Guiding to your corpse."])
	self:RequestRefresh()
end

function ns:GuideToSpiritHealer()
	local healer = Trainers:FindNearestSpirit()
	if not healer then
		self:Print(L["No spirit healer is listed for this area yet."])
		return
	end
	self.nav = {
		kind = "spirit",
		manual = true,
		asGhost = Compat.IsDead() or Compat.IsGhost(),
		name = healer.name,
		town = healer.town,
		mapId = healer.mapId,
		x = healer.x,
		y = healer.y,
	}
	self:Print(L["Guiding to the spirit healer in %s."]:format(healer.town))
	self:RequestRefresh()
end

function ns:GuideToService(kind)
	local vendor = Trainers:FindNearest(kind)
	if not vendor then
		self:Print(L["No vendor is listed for this area yet."])
		return
	end
	self.nav = {
		kind = kind,
		name = vendor.name,
		town = vendor.town,
		mapId = vendor.mapId,
		x = vendor.x,
		y = vendor.y,
	}
	if kind == "inn" then
		self:Print(L["Guiding to %s in %s to set your hearth."]:format(vendor.name, vendor.town))
	else
		self:Print(L["Guiding to %s in %s."]:format(vendor.name, vendor.town))
	end
	self:RequestRefresh()
end

function ns:DescribeTrainerNav()
	if not self.nav then
		return nil
	end
	if self.nav.kind == "corpse" then
		return {
			headline = L["Return to your corpse"],
			detail = L["Run back as a ghost and reclaim it."],
		}
	end
	if self.nav.kind == "spirit" then
		return {
			headline = L["Spirit healer"],
			detail = self.nav.town,
		}
	end
	if self.nav.kind == "repair" then
		return {
			headline = L["Repair with %s"]:format(self.nav.name),
			detail = self.nav.town,
		}
	end
	if self.nav.kind == "vendor" then
		return {
			headline = L["Sell junk to %s"]:format(self.nav.name),
			detail = self.nav.town,
		}
	end
	if self.nav.kind == "recipe" then
		return {
			headline = L["Buy from %s"]:format(self.nav.name),
			detail = self.Recipes:Names(self.nav.seller) or self.nav.town,
		}
	end
	if self.nav.kind == "weapon" then
		return {
			headline = L["Learn from %s"]:format(self.nav.name),
			detail = self.Weapons:Lesson(self.nav.master) or self.nav.town,
		}
	end
	if self.nav.kind == "ride" then
		return {
			headline = L["Learn from %s"]:format(self.nav.name),
			detail = L["Riding"],
		}
	end
	if self.nav.kind == "flight" then
		return {
			headline = L["Speak with the flight master of %s"]:format(self.nav.name),
		}
	end
	if self.nav.kind == "inn" then
		return {
			headline = L["Set hearth with %s"]:format(self.nav.name),
			detail = self.nav.town,
		}
	end
	if SERVICE_KINDS[self.nav.kind] then
		return {
			headline = L["Buy from %s"]:format(self.nav.name),
			detail = self.nav.town,
		}
	end
	local costText
	if self.nav.kind == "class" then
		local pending = ns.Skills and ns.Skills:Count() or 0
		if pending > 0 then
			local cost, exact = ns.Skills:TotalCost()
			if cost > 0 then
				costText = exact and ns:FormatMoney(cost) or L["about %s"]:format(ns:FormatMoney(cost))
			end
		end
	else
		local skill
		local list = ns.Professions:List()
		for i = 1, #list do
			if list[i].name == self.nav.skill then
				skill = list[i]
				break
			end
		end
		local cost, exact = ns.Professions:ProfessionTrainCost(skill)
		if cost then
			costText = exact and ns:FormatMoney(cost) or L["about %s"]:format(ns:FormatMoney(cost))
		end
	end
	return {
		headline = L["Train with %s"]:format(self.nav.name),
		detail = costText and L["%s. Cost: %s"]:format(self.nav.town, costText) or self.nav.town,
	}
end

-- An errand to a vendor or profession trainer is over once the player was there.
local THERE = 40
local VENDOR_ERRANDS = { repair = true, vendor = true, reagent = true, poison = true, ammo = true, food = true }

local function visited(kinds)
	local nav = ns.nav
	local away = nav and kinds[nav.kind] and ns.Arrow:GetDistance({ mapId = nav.mapId, x = nav.x, y = nav.y })
	if not away or away > THERE then
		return
	end
	-- Still broken: the money was not enough, or another vendor was open.
	if nav.kind == "repair" and (Compat.LowestDurabilityPct() or 100) < 35 then
		return
	end
	ns:ClearTrainerNav()
	ns:RequestRefresh()
end

ns.Events:On("MERCHANT_CLOSED", function() visited(VENDOR_ERRANDS) end)
ns.Events:On("TRAINER_CLOSED", function() visited({ profession = true }) end)

-- Another language: towns by the names on the map.
function Trainers:Translate()
	for _, list in ipairs({ LIST, SERVICES, SPIRITS }) do
		for i = 1, #list do
			list[i].town = ns:Say(list[i].town)
		end
	end
end
