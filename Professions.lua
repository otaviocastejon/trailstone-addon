-- Profession tracking, map skill targets, and training costs.

local ADDON, ns = ...

ns.Professions = {}
local Professions = ns.Professions
local Compat = ns.Compat
local L = ns.L

local PRIMARY = {
	Alchemy = true,
	Blacksmithing = true,
	Enchanting = true,
	Engineering = true,
	Herbalism = true,
	Leatherworking = true,
	Mining = true,
	Skinning = true,
	Tailoring = true,
}

local SECONDARY = {
	Cooking = true,
	["First Aid"] = true,
	Fishing = true,
}

local SKILL_NAME = {
	[171] = "Alchemy",
	[164] = "Blacksmithing",
	[333] = "Enchanting",
	[202] = "Engineering",
	[182] = "Herbalism",
	[165] = "Leatherworking",
	[186] = "Mining",
	[393] = "Skinning",
	[197] = "Tailoring",
	[185] = "Cooking",
	[129] = "First Aid",
	[356] = "Fishing",
}

local SKILL_IDS = { 171, 164, 333, 202, 182, 165, 186, 393, 197, 185, 129, 356 }

local GATHERING = {
	Herbalism = true,
	Mining = true,
	Skinning = true,
}

local ICON = {
	Alchemy = "Interface\\Icons\\Trade_Alchemy",
	Blacksmithing = "Interface\\Icons\\Trade_BlackSmithing",
	Enchanting = "Interface\\Icons\\Trade_Engraving",
	Engineering = "Interface\\Icons\\Trade_Engineering",
	Herbalism = "Interface\\Icons\\Trade_Herbalism",
	Leatherworking = "Interface\\Icons\\Trade_LeatherWorking",
	Mining = "Interface\\Icons\\Trade_Mining",
	Skinning = "Interface\\Icons\\INV_Misc_Pelt_Wolf_01",
	Tailoring = "Interface\\Icons\\Trade_Tailoring",
	Cooking = "Interface\\Icons\\INV_Misc_Food_15",
	["First Aid"] = "Interface\\Icons\\Spell_Holy_SealOfSacrifice",
	Fishing = "Interface\\Icons\\Trade_Fishing",
}

local GATHER_GUIDE = {
	Herbalism = {
		{ min = 1, max = 70, nodes = "Peacebloom, Silverleaf, Earthroot", alliance = "Elwynn Forest, Dun Morogh, Teldrassil", horde = "Tirisfal Glades, Durotar, Mulgore", note = "Stay in the starter maps until Earthroot and the early herbs stop giving skill." },
		{ min = 70, max = 115, nodes = "Mageroyal, Briarthorn, Stranglekelp", alliance = "Westfall, Loch Modan, Darkshore", horde = "Silverpine Forest, The Barrens", note = "Stranglekelp grows in the water. Keep Find Herbs on while you travel." },
		{ min = 115, max = 170, nodes = "Bruiseweed, Wild Steelbloom, Kingsblood, Liferoot", alliance = "Wetlands, Duskwood, Hillsbrad Foothills", horde = "Stonetalon Mountains, Ashenvale, Hillsbrad Foothills", note = "Move when Kingsblood and Liferoot become the reliable pickups." },
		{ min = 170, max = 205, nodes = "Fadeleaf, Goldthorn, Khadgar's Whisker", alliance = "Stranglethorn Vale, Arathi Highlands", horde = "Stranglethorn Vale, Arathi Highlands", note = "These maps carry you through Expert and into the later herbs." },
		{ min = 205, max = 250, nodes = "Firebloom, Purple Lotus, Sungrass, Blindweed, Gromsblood", alliance = "Tanaris, Searing Gorge, Felwood, The Hinterlands", horde = "Tanaris, Azshara, Felwood, The Hinterlands", note = "Wintersbite only grows in Alterac snow. Felwood is the Gromsblood map." },
		{ min = 250, max = 300, nodes = "Golden Sansam, Dreamfoil, Mountain Silversage, Plaguebloom, Icecap", alliance = "Un'Goro Crater, Winterspring, Eastern Plaguelands, Silithus", horde = "Un'Goro Crater, Winterspring, Eastern Plaguelands, Silithus", note = "Icecap is a Winterspring herb. Finish the last points on the high maps." },
	},
	Mining = {
		{ min = 1, max = 65, nodes = "Copper Vein", alliance = "Elwynn Forest, Dun Morogh, Loch Modan", horde = "Tirisfal Glades, Durotar, Mulgore", note = "Copper is enough until Tin opens at 65. A mining pick is required." },
		{ min = 65, max = 125, nodes = "Tin Vein, Silver Vein", alliance = "Westfall, Loch Modan, Darkshore, Redridge Mountains", horde = "Silverpine Forest, The Barrens, Stonetalon Mountains", note = "Silver needs 75. Keep circling the mid starter maps until Iron opens." },
		{ min = 125, max = 175, nodes = "Iron Deposit, Gold Vein", alliance = "Wetlands, Arathi Highlands, Stranglethorn Vale", horde = "Thousand Needles, Desolace, Stranglethorn Vale, Arathi Highlands", note = "Tin stops helping around 165. Chase Iron and Gold from here." },
		{ min = 175, max = 245, nodes = "Mithril Deposit, Truesilver Deposit, Dark Iron Deposit", alliance = "Tanaris, The Hinterlands, Badlands, Searing Gorge", horde = "Tanaris, Azshara, The Hinterlands, Badlands", note = "Mithril starts at 175. Dark Iron opens at 230 if you can reach those deposits." },
		{ min = 245, max = 300, nodes = "Small Thorium Vein, Rich Thorium Vein, Heavy Thorium Vein", alliance = "Un'Goro Crater, Winterspring, Burning Steppes, Silithus, Eastern Plaguelands", horde = "Un'Goro Crater, Winterspring, Burning Steppes, Silithus, Eastern Plaguelands", note = "Thorium starts at 245. Rich veins open at 275, Heavy Thorium at 300." },
	},
	Skinning = {
		{ min = 1, max = 75, nodes = "Beasts around level 1-15", alliance = "Elwynn Forest, Dun Morogh, Teldrassil", horde = "Tirisfal Glades, Durotar, Mulgore", note = "Skin every beast you kill while questing. A skinning knife is required." },
		{ min = 75, max = 125, nodes = "Beasts around level 15-25", alliance = "Westfall, Loch Modan, Darkshore", horde = "Silverpine Forest, The Barrens", note = "If skill-ups slow down, move to the next leveling map and keep skinning." },
		{ min = 125, max = 175, nodes = "Beasts around level 25-35", alliance = "Wetlands, Duskwood, Hillsbrad Foothills", horde = "Ashenvale, Hillsbrad Foothills, Thousand Needles", note = "A beast needs about five times its level in Skinning once it is past level 20." },
		{ min = 175, max = 225, nodes = "Beasts around level 35-45", alliance = "Stranglethorn Vale, Arathi Highlands, Badlands", horde = "Stranglethorn Vale, Arathi Highlands, Thousand Needles", note = "Stay with the higher beasts on these maps through Artisan." },
		{ min = 225, max = 260, nodes = "Beasts around level 45-52", alliance = "Feralas, Tanaris, The Hinterlands, Felwood", horde = "Feralas, Tanaris, The Hinterlands, Azshara", note = "Thick and rugged leather come from these maps." },
		{ min = 260, max = 300, nodes = "Beasts around level 52-60", alliance = "Un'Goro Crater, Winterspring, Silithus, Eastern Plaguelands", horde = "Un'Goro Crater, Winterspring, Silithus, Eastern Plaguelands", note = "Finish on the high maps where beasts still give skill." },
	},
}

-- In copper, at a trainer: 5 silver, 50 silver, 5 gold. Good standing makes it a little cheaper.
local RANK_COST = {
	[75] = 500,
	[150] = 5000,
	[225] = 50000,
}

local ZONE_TARGET = {
	[1429] = 50,
	[1436] = 100,
	[1433] = 140,
	[1453] = 150,
	[1420] = 50,
	[1421] = 100,
	[1458] = 125,
	[1411] = 50,
	[1454] = 125,
	[1413] = 120,
	[1438] = 50,
	[1457] = 75,
	[1439] = 100,
	[1426] = 50,
	[1455] = 75,
	[1432] = 100,
	[1412] = 50,
	[1456] = 75,
	[1431] = 140,
	[1442] = 125,
	[1440] = 150,
	[1437] = 125,
	[1441] = 150,
	[1424] = 140,
	[1434] = 175,
	[1417] = 190,
	[1445] = 210,
	[1418] = 210,
	[2521] = 50,
	[1416] = 75,
}

function ns:FormatMoney(copper)
	copper = math.floor(Compat.Number(copper) or 0)
	if copper < 0 then
		copper = 0
	end
	local gold = math.floor(copper / 10000)
	local silver = math.floor((copper % 10000) / 100)
	local copperLeft = copper % 100
	local goldIcon = "|TInterface\\MoneyFrame\\UI-GoldIcon:0|t"
	local silverIcon = "|TInterface\\MoneyFrame\\UI-SilverIcon:0|t"
	local copperIcon = "|TInterface\\MoneyFrame\\UI-CopperIcon:0|t"
	-- Empty coins say nothing.
	local parts = {}
	if gold > 0 then
		parts[#parts + 1] = gold .. goldIcon
	end
	if silver > 0 then
		parts[#parts + 1] = silver .. silverIcon
	end
	if copperLeft > 0 or #parts == 0 then
		parts[#parts + 1] = copperLeft .. copperIcon
	end
	return table.concat(parts, " ")
end

function ns:FormatXP(xp)
	xp = math.floor(Compat.Number(xp) or 0)
	if xp < 0 then
		xp = 0
	end
	return ("%d XP |TInterface\\Icons\\XP_Icon:0|t"):format(xp)
end

local function canonicalName(line)
	if not line then
		return nil
	end
	local byId = line.skillID and SKILL_NAME[line.skillID]
	if byId then
		return byId
	end
	if type(line.name) == "string" and (PRIMARY[line.name] or SECONDARY[line.name]) then
		return line.name
	end
	return nil
end

local function remember(found, seen, line)
	local name = canonicalName(line)
	if not name or seen[name] then
		if name and seen[name] then
			local current = seen[name]
			if (line.rank or 0) > current.rank then
				current.rank = line.rank or 0
			end
			if (line.maxRank or 0) > current.maxRank then
				current.maxRank = line.maxRank or 0
			end
		end
		return
	end
	local entry = {
		name = name,
		rank = line.rank or 0,
		maxRank = line.maxRank or 0,
		primary = PRIMARY[name] and true or false,
		gathering = GATHERING[name] and true or false,
	}
	seen[name] = entry
	found[#found + 1] = entry
end

function Professions:Scan()
	local found = {}
	local seen = {}
	local lines = Compat.SkillLines()
	for i = 1, #lines do
		remember(found, seen, lines[i])
	end
	local learned = Compat.LearnedProfessions and Compat.LearnedProfessions() or {}
	for i = 1, #learned do
		remember(found, seen, learned[i])
	end
	if Compat.SkillLineByID then
		for i = 1, #SKILL_IDS do
			remember(found, seen, Compat.SkillLineByID(SKILL_IDS[i]))
		end
	end
	self.list = found
	return found
end

function Professions:List()
	if not self.list or #self.list == 0 then
		self:Scan()
	end
	return self.list or {}
end

function Professions:PrimaryCount()
	local count = 0
	local list = self:List()
	for i = 1, #list do
		if list[i].primary then
			count = count + 1
		end
	end
	return count
end

function Professions:SuggestedSkill()
	local list = self:List()
	if self:PrimaryCount() == 0 then
		return "gathering"
	end
	local level = ns:PlayerLevel()
	local mapId = Compat.PlayerMap()
	local target = self:TargetForMap(mapId, level)
	for i = 1, #list do
		local skill = list[i]
		if skill.primary and (self:RankNeed(skill, level) or skill.rank + 10 < target) then
			return skill.name
		end
	end
	for i = 1, #list do
		if list[i].primary then
			return list[i].name
		end
	end
	return list[1] and list[1].name or "gathering"
end

function Professions:TargetForMap(mapId, level)
	level = level or ns:PlayerLevel()
	local zone = ZONE_TARGET[mapId] or math.min(300, math.max(1, level * 5))
	local byLevel = math.min(300, math.max(1, level * 5))
	local cap = 75
	if level >= 35 then
		cap = 300
	elseif level >= 20 then
		cap = 225
	elseif level >= 10 then
		cap = 150
	end
	return math.min(cap, math.max(zone, math.min(byLevel, cap)))
end

function Professions:RankNeed(skill, level)
	if not skill then
		return nil
	end
	level = level or ns:PlayerLevel()
	if skill.maxRank <= 75 and skill.rank >= 50 and level >= 10 then
		return "Journeyman", RANK_COST[75]
	end
	if skill.maxRank <= 150 and skill.rank >= 125 and level >= 20 then
		-- Cooking, First Aid, and Fishing go on with a book and a quest, not at the trainer.
		return "Expert", not SECONDARY[skill.name] and RANK_COST[150] or nil
	end
	if skill.maxRank <= 225 and skill.rank >= 200 and level >= 35 then
		return "Artisan", not SECONDARY[skill.name] and RANK_COST[225] or nil
	end
	return nil
end

local RANKS = { Journeyman = 2, Expert = 3, Artisan = 4 }

-- The rank to look a trainer up for: the one that opens next, or the one in hand for its recipes.
function Professions:NextRank(name)
	local list = self:List()
	for i = 1, #list do
		if list[i].name == name then
			local due = self:RankNeed(list[i])
			return due and RANKS[due] or math.max(1, math.min(4, math.ceil((list[i].maxRank or 75) / 75)))
		end
	end
	return 1
end

-- "Tailoring is ready for Journeyman", with the price when a trainer teaches it.
function Professions:ReadyText(skill, level)
	local rankName, cost = self:RankNeed(skill, level)
	if not rankName then
		return nil
	end
	if not cost then
		return L["%s is ready for %s."]:format(L[skill.name], L[rankName])
	end
	return L["%s is ready for %s. Train it for about %s."]:format(L[skill.name], L[rankName], ns:FormatMoney(cost))
end

function Professions:ProfessionTrainCost(skill)
	if ns.liveTrainCost and ns.liveTrainKind == "profession" then
		return ns.liveTrainCost, true
	end
	local _, rankCost = self:RankNeed(skill)
	if rankCost then
		return rankCost, false
	end
	if ns.cachedProfessionCost and skill and ns.cachedProfessionName == skill.name then
		return ns.cachedProfessionCost, true
	end
	return nil, false
end

function Professions:NoteTrainerWindow()
	local total, available = Compat.TrainerServices()
	if not total then
		return
	end
	ns.liveTrainCost = total
	ns.liveTrainAvailable = available
	-- The window says what it teaches: 0 is a class, 2 a profession. The errand only tells which profession.
	local teaches = Compat.TrainerType()
	local errand = ns.nav and ns.nav.kind == "profession" and ns.nav.skill
	local kind = "class"
	if teaches == 2 or (teaches == nil and errand) then
		kind = errand and "profession" or "other"
	elseif (teaches and teaches ~= 0) or (ns.nav and (ns.nav.kind == "weapon" or ns.nav.kind == "ride")) then
		kind = "other"
	end
	ns.liveTrainKind = kind
	if kind == "profession" then
		ns.cachedProfessionCost = total
		ns.cachedProfessionName = errand
	end
end

function Professions:ClearTrainerWindow()
	ns.liveTrainCost = nil
	ns.liveTrainAvailable = nil
	ns.liveTrainKind = nil
end

function Professions:Icon(name)
	return ICON[name] or "Interface\\Icons\\INV_Misc_Note_01"
end

function Professions:RankTitle(skill)
	local cap = skill and skill.maxRank or 0
	if cap >= 300 then
		return L["Artisan"]
	end
	if cap >= 225 then
		return L["Expert"]
	end
	if cap >= 150 then
		return L["Journeyman"]
	end
	return L["Apprentice"]
end

function Professions:SortedList()
	local list = self:List()
	local copy = {}
	for i = 1, #list do
		copy[i] = list[i]
	end
	table.sort(copy, function(a, b)
		local ag = a.gathering and 1 or (a.primary and 2 or 3)
		local bg = b.gathering and 1 or (b.primary and 2 or 3)
		if ag ~= bg then
			return ag < bg
		end
		return (a.name or "") < (b.name or "")
	end)
	return copy
end

function Professions:GatherGuide(name)
	return GATHER_GUIDE[name]
end

function Professions:CurrentBand(name, rank)
	local guide = GATHER_GUIDE[name]
	if not guide then
		return nil
	end
	rank = rank or 0
	for i = 1, #guide do
		if rank < guide[i].max or i == #guide then
			return guide[i], i
		end
	end
	return guide[#guide], #guide
end

function Professions:BandMaps(band)
	if not band then
		return ""
	end
	local faction = Compat.Call(UnitFactionGroup, "player")
	if faction == "Alliance" then
		return band.alliance or band.horde or ""
	end
	return band.horde or band.alliance or ""
end

-- What a profession needs now, with the button that helps.
function Professions:Need()
	local level = ns:PlayerLevel()
	local list = self:List()
	if self:PrimaryCount() == 0 then
		local skill = self:SuggestedSkill()
		return {
			id = "profession", text = L["No primary profession yet. A gathering skill pays off while you level."],
			action = skill and "profession", target = skill,
		}
	end
	for i = 1, #list do
		local skill = list[i]
		if skill.primary then
			local ready = self:ReadyText(skill, level)
			if ready then
				return {
					id = "profession", text = ready,
					action = "profession", target = skill.name,
				}
			end
		end
	end
	local target = self:TargetForMap(Compat.PlayerMap(), level)
	for i = 1, #list do
		local skill = list[i]
		if skill.primary and skill.rank + 10 < target then
			return {
				id = "pace", about = skill.name .. target, text = L["%s is %d. On this map, aim for about %d."]:format(L[skill.name], skill.rank, target),
				action = "professions", button = L["See maps"],
			}
		end
	end
	return nil
end
