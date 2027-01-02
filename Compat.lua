-- Forever-safe API wrappers. Secret values are treated as missing.

local ADDON, ns = ...
_G.Trailstone = ns

ns.ADDON_NAME = ADDON
ns.L = ns.L or setmetatable({}, { __index = function(_, key) return key end })
ns.Compat = {}
local Compat = ns.Compat

local issecretvalue = issecretvalue
local math_huge = math.huge

function Compat.IsSecret(value)
	return issecretvalue ~= nil and issecretvalue(value) or false
end

function Compat.Number(value)
	if Compat.IsSecret(value) or type(value) ~= "number" then
		return nil
	end
	if value ~= value or value == math_huge or value == -math_huge then
		return nil
	end
	return value
end

function Compat.Call(fn, ...)
	if type(fn) ~= "function" then
		return nil
	end
	local ok, a, b, c, d, e = pcall(fn, ...)
	if not ok then
		return nil
	end
	if Compat.IsSecret(a) then
		return nil
	end
	return a, b, c, d, e
end

function Compat.XY(vec)
	if Compat.IsSecret(vec) or type(vec) ~= "table" then
		return nil
	end
	local x, y = vec.x, vec.y
	if (x == nil or y == nil) and type(vec.GetXY) == "function" then
		local ok, gx, gy = pcall(vec.GetXY, vec)
		if ok then
			x, y = gx, gy
		end
	end
	x = Compat.Number(x)
	y = Compat.Number(y)
	if not x or not y then
		return nil
	end
	return x, y
end

function Compat.PlayerMap()
	if not (C_Map and C_Map.GetBestMapForUnit) then
		return nil
	end
	return Compat.Number(Compat.Call(C_Map.GetBestMapForUnit, "player"))
end

local MAP_NAMES = {
	[1411] = "Durotar",
	[1412] = "Mulgore",
	[1413] = "The Barrens",
	[1420] = "Tirisfal Glades",
	[1421] = "Silverpine Forest",
	[1426] = "Dun Morogh",
	[1429] = "Elwynn Forest",
	[1431] = "Duskwood",
	[1433] = "Redridge Mountains",
	[1436] = "Westfall",
	[1437] = "Wetlands",
	[1438] = "Teldrassil",
	[1439] = "Darkshore",
	[1440] = "Ashenvale",
	[1453] = "Stormwind",
	[1454] = "Orgrimmar",
	[1455] = "Ironforge",
	[1456] = "Thunder Bluff",
	[1457] = "Darnassus",
	[1458] = "Undercity",
}

-- Places inside a map, by the game's own number for them.
function Compat.AreaName(areaId)
	local name = C_Map and C_Map.GetAreaInfo and Compat.Call(C_Map.GetAreaInfo, areaId)
	if Compat.IsSecret(name) or type(name) ~= "string" or name == "" then
		return nil
	end
	return name
end

function Compat.MapName(mapId)
	mapId = Compat.Number(mapId)
	if not mapId then
		return nil
	end
	if C_Map and C_Map.GetMapInfo then
		local info = Compat.Call(C_Map.GetMapInfo, mapId)
		if type(info) == "table" then
			local name = info.name
			if type(name) == "string" and name ~= "" and not Compat.IsSecret(name) then
				return name
			end
		end
	end
	return MAP_NAMES[mapId]
end

function Compat.PlayerMapPos(mapId)
	mapId = Compat.Number(mapId)
	if not mapId or not (C_Map and C_Map.GetPlayerMapPosition) then
		return nil
	end
	local pos = Compat.Call(C_Map.GetPlayerMapPosition, mapId, "player")
	return Compat.XY(pos)
end

-- One vector for every question, and the last answer kept: the arrow and the pins ask the same thing many times a second.
local probe
local last = {}

function Compat.WorldPos(mapId, x, y)
	mapId = Compat.Number(mapId)
	x = Compat.Number(x)
	y = Compat.Number(y)
	if not mapId or not x or not y then
		return nil
	end
	if not (C_Map and C_Map.GetWorldPosFromMapPos and CreateVector2D) then
		return nil
	end
	if last.mapId == mapId and last.x == x and last.y == y then
		return last.continent, last.wx, last.wy
	end
	probe = probe or CreateVector2D(0, 0)
	probe.x, probe.y = x / 100, y / 100
	local ok, continent, world = pcall(C_Map.GetWorldPosFromMapPos, mapId, probe)
	if not ok or Compat.IsSecret(continent) then
		return nil
	end
	local wx, wy = Compat.XY(world)
	if not wx then
		return nil
	end
	last.mapId, last.x, last.y = mapId, x, y
	last.continent, last.wx, last.wy = Compat.Number(continent), wx, wy
	return last.continent, wx, wy
end

-- The same for a written place. It never moves, so the game is asked once.
local places = {}

function Compat.PlaceWorldPos(mapId, x, y)
	if not mapId or not x or not y then
		return nil
	end
	local map = places[mapId]
	if not map then
		map = {}
		places[mapId] = map
	end
	-- Places have two decimals, so this key is theirs alone.
	local key = x + y / 100000 + 0.0000001
	local place = map[key]
	if not place then
		local continent, wx, wy = Compat.WorldPos(mapId, x, y)
		if not wx then
			return nil
		end
		place = { continent, wx, wy }
		map[key] = place
	end
	return place[1], place[2], place[3]
end

function Compat.MapPosFromWorld(continent, wx, wy, mapId)
	continent = Compat.Number(continent)
	wx = Compat.Number(wx)
	wy = Compat.Number(wy)
	mapId = Compat.Number(mapId)
	if not continent or not wx or not wy or not mapId then
		return nil
	end
	if not (C_Map and C_Map.GetMapPosFromWorldPos and CreateVector2D) then
		return nil
	end
	local ok, _, pos = pcall(C_Map.GetMapPosFromWorldPos, continent, CreateVector2D(wx, wy), mapId)
	if not ok then
		return nil
	end
	return Compat.XY(pos)
end

function Compat.ParentMap(mapId)
	mapId = Compat.Number(mapId)
	if not mapId or not (C_Map and C_Map.GetMapInfo) then
		return nil
	end
	local info = Compat.Call(C_Map.GetMapInfo, mapId)
	if type(info) ~= "table" or Compat.IsSecret(info) then
		return nil
	end
	return Compat.Number(info.parentMapID)
end

function Compat.MapRectOnMap(childMap, parentMap)
	childMap = Compat.Number(childMap)
	parentMap = Compat.Number(parentMap)
	if not childMap or not parentMap or not (C_Map and C_Map.GetMapRectOnMap) then
		return nil
	end
	local ok, minX, maxX, minY, maxY = pcall(C_Map.GetMapRectOnMap, childMap, parentMap)
	if not ok then
		return nil
	end
	minX = Compat.Number(minX)
	maxX = Compat.Number(maxX)
	minY = Compat.Number(minY)
	maxY = Compat.Number(maxY)
	if not minX or not maxX or not minY or not maxY then
		return nil
	end
	if maxX <= minX or maxY <= minY then
		return nil
	end
	return minX, maxX, minY, maxY
end

function Compat.TranslateMapPos(fromMap, x, y, toMap)
	fromMap = Compat.Number(fromMap)
	toMap = Compat.Number(toMap)
	x = Compat.Number(x)
	y = Compat.Number(y)
	if not fromMap or not toMap or not x or not y then
		return nil
	end
	if fromMap == toMap then
		return x, y
	end

	local nx, ny = x / 100, y / 100
	local current = fromMap
	for _ = 1, 8 do
		local parent = Compat.ParentMap(current)
		if not parent or parent == 0 then
			break
		end
		local minX, maxX, minY, maxY = Compat.MapRectOnMap(current, parent)
		if not minX then
			break
		end
		nx = minX + nx * (maxX - minX)
		ny = minY + ny * (maxY - minY)
		current = parent
		if current == toMap then
			return nx * 100, ny * 100
		end
	end

	local continent, wx, wy = Compat.WorldPos(fromMap, x, y)
	local mx, my = Compat.MapPosFromWorld(continent, wx, wy, toMap)
	if mx then
		return mx * 100, my * 100
	end
	return nil
end

local lastFacing = 0

-- When a level is gained, the game can still answer with the old one for a moment.
local announced

function Compat.NoteLevel(level)
	announced = Compat.Number(level)
end

function Compat.PlayerLevel()
	if not UnitLevel then
		return nil
	end
	local level = Compat.Number(Compat.Call(UnitLevel, "player"))
	if announced and level then
		if level < announced then
			return announced
		end
		announced = nil
	end
	return level
end

-- The experience in this level, and what the level takes. Nil when the game does not say.
function Compat.LevelXP()
	local have = UnitXP and Compat.Number(Compat.Call(UnitXP, "player"))
	local need = UnitXPMax and Compat.Number(Compat.Call(UnitXPMax, "player"))
	if have and need and need > 0 then
		return have, need
	end
	return nil
end

function Compat.IsMounted()
	local mounted = Compat.Call(IsMounted)
	return not Compat.IsSecret(mounted) and (mounted == true or mounted == 1)
end

-- How much of the current level is done, from 0 to 1.
function Compat.LevelShare()
	local have = UnitXP and Compat.Number(Compat.Call(UnitXP, "player"))
	local need = UnitXPMax and Compat.Number(Compat.Call(UnitXPMax, "player"))
	return have and need and need > 0 and have / need or 0
end

function Compat.QuestOnQuest(questId)
	questId = Compat.Number(questId)
	if not questId then
		return false
	end
	if C_QuestLog and C_QuestLog.IsOnQuest then
		return Compat.Call(C_QuestLog.IsOnQuest, questId) and true or false
	end
	return false
end

function Compat.Facing()
	if not GetPlayerFacing then
		return lastFacing
	end
	local facing = Compat.Number(Compat.Call(GetPlayerFacing))
	if facing then
		lastFacing = facing
	end
	return lastFacing
end

function Compat.QuestFlaggedCompleted(questId)
	questId = Compat.Number(questId)
	if not questId then
		return false
	end
	if C_QuestLog and C_QuestLog.IsQuestFlaggedCompleted then
		return Compat.Call(C_QuestLog.IsQuestFlaggedCompleted, questId) and true or false
	end
	if IsQuestFlaggedCompleted then
		return Compat.Call(IsQuestFlaggedCompleted, questId) and true or false
	end
	return false
end

function Compat.QuestObjectives(questId)
	questId = Compat.Number(questId)
	if not questId or not (C_QuestLog and C_QuestLog.GetQuestObjectives) then
		return nil
	end
	local objectives = Compat.Call(C_QuestLog.GetQuestObjectives, questId)
	if type(objectives) ~= "table" or Compat.IsSecret(objectives) then
		return nil
	end
	return objectives
end

function Compat.QuestTitle(questId)
	questId = Compat.Number(questId)
	if not questId then
		return nil
	end
	if C_QuestLog and C_QuestLog.GetTitleForQuestID then
		local title = Compat.Call(C_QuestLog.GetTitleForQuestID, questId)
		if type(title) == "string" and title ~= "" then
			return title
		end
	end
	return nil
end

function Compat.Money()
	if not GetMoney then
		return 0
	end
	return Compat.Number(Compat.Call(GetMoney)) or 0
end

local function addSkillLine(lines, name, rank, maxRank, skillID)
	skillID = Compat.Number(skillID)
	local hasName = not Compat.IsSecret(name) and type(name) == "string" and name ~= ""
	if not hasName and not skillID then
		return
	end
	lines[#lines + 1] = {
		name = hasName and name or "",
		rank = Compat.Number(rank) or 0,
		maxRank = Compat.Number(maxRank) or 0,
		skillID = skillID,
	}
end

local function readSkillTable(info)
	if Compat.IsSecret(info) or type(info) ~= "table" then
		return nil
	end
	if info.isHeader then
		return nil
	end
	return info
end

function Compat.SkillLines()
	local lines = {}
	local skillInfo = C_SkillInfo
	if skillInfo and skillInfo.GetNumSkillLines and skillInfo.GetSkillLineInfo then
		local count = Compat.Number(Compat.Call(skillInfo.GetNumSkillLines)) or 0
		if skillInfo.ExpandSkillHeader then
			for i = count, 1, -1 do
				local info = Compat.Call(skillInfo.GetSkillLineInfo, i)
				if type(info) == "table" and not Compat.IsSecret(info) and info.isHeader and info.isCollapsed then
					pcall(skillInfo.ExpandSkillHeader, i)
				end
			end
			count = Compat.Number(Compat.Call(skillInfo.GetNumSkillLines)) or count
		end
		for i = 1, count do
			local info = readSkillTable(Compat.Call(skillInfo.GetSkillLineInfo, i))
			if info then
				addSkillLine(lines, info.name, info.rank, info.maxRank, info.skillID)
			end
		end
		if #lines > 0 then
			return lines
		end
	end
	if not GetNumSkillLines or not GetSkillLineInfo then
		return lines
	end
	local count = Compat.Number(Compat.Call(GetNumSkillLines)) or 0
	if ExpandSkillHeader then
		for i = count, 1, -1 do
			local ok, first, isHeader, isExpanded = pcall(GetSkillLineInfo, i)
			if ok and type(first) == "table" then
				if first.isHeader and first.isCollapsed then
					pcall(ExpandSkillHeader, i)
				end
			elseif ok and isHeader and not isExpanded then
				pcall(ExpandSkillHeader, i)
			end
		end
		count = Compat.Number(Compat.Call(GetNumSkillLines)) or count
	end
	for i = 1, count do
		local ok, name, isHeader, _, rank, _, _, maxRank = pcall(GetSkillLineInfo, i)
		if ok and type(name) == "table" then
			local info = readSkillTable(name)
			if info then
				addSkillLine(lines, info.name, info.rank, info.maxRank, info.skillID)
			end
		elseif ok and not Compat.IsSecret(name) and type(name) == "string" and name ~= "" and not isHeader then
			addSkillLine(lines, name, rank, maxRank)
		end
	end
	return lines
end

function Compat.LearnedProfessions()
	local found = {}
	if not GetProfessions or not GetProfessionInfo then
		return found
	end
	local ok, prof1, prof2, archaeology, fishing, cooking = pcall(GetProfessions)
	if not ok then
		return found
	end
	local slots = { prof1, prof2, archaeology, fishing, cooking }
	for i = 1, #slots do
		local index = Compat.Number(slots[i])
		if index then
			local infoOk, name, _, rank, maxRank, _, _, skillLine = pcall(GetProfessionInfo, index)
			if infoOk then
				addSkillLine(found, name, rank, maxRank, skillLine)
			end
		end
	end
	return found
end

function Compat.SkillLineByID(skillID)
	skillID = Compat.Number(skillID)
	if not skillID or not C_SkillInfo or not C_SkillInfo.GetSkillLineInfoByID then
		return nil
	end
	local info = readSkillTable(Compat.Call(C_SkillInfo.GetSkillLineInfoByID, skillID))
	if not info then
		return nil
	end
	local rank = Compat.Number(info.rank) or 0
	local maxRank = Compat.Number(info.maxRank) or 0
	if rank <= 0 then
		return nil
	end
	return {
		name = (not Compat.IsSecret(info.name) and type(info.name) == "string" and info.name ~= "") and info.name or nil,
		rank = rank,
		maxRank = maxRank,
		skillID = Compat.Number(info.skillID) or skillID,
	}
end

function Compat.TrainerServices()
	if not GetNumTrainerServices or not GetTrainerServiceInfo then
		return nil
	end
	local count = Compat.Number(Compat.Call(GetNumTrainerServices)) or 0
	if count <= 0 then
		return nil
	end
	local total = 0
	local available = 0
	for i = 1, count do
		local _, _, category = GetTrainerServiceInfo(i)
		if category == "available" then
			available = available + 1
			if GetTrainerServiceCost then
				total = total + (Compat.Number(Compat.Call(GetTrainerServiceCost, i)) or 0)
			end
		end
	end
	return total, available
end

function Compat.FreeBagSlots()
	local getter = (C_Container and C_Container.GetContainerNumFreeSlots) or GetContainerNumFreeSlots
	if not getter then
		return nil
	end
	local free = 0
	for bag = 0, 4 do
		-- A quiver, or a bag for one kind of thing, has no room for loot.
		local count, family = Compat.Call(getter, bag)
		count = Compat.Number(count)
		if count and (Compat.Number(family) or 0) == 0 then
			free = free + count
		end
	end
	return free
end

function Compat.LowestDurabilityPct()
	if not GetInventoryItemDurability then
		return nil
	end
	local lowest
	for slot = 1, 18 do
		local current, maximum = Compat.Call(GetInventoryItemDurability, slot)
		current = Compat.Number(current)
		maximum = Compat.Number(maximum)
		if current and maximum and maximum > 0 then
			local pct = (current / maximum) * 100
			if not lowest or pct < lowest then
				lowest = pct
			end
		end
	end
	return lowest
end

function Compat.OnTaxi()
	local onTaxi = Compat.Call(UnitOnTaxi, "player")
	return onTaxi == true or onTaxi == 1
end

function Compat.QuestFailed(questId)
	return C_QuestLog and Compat.Call(C_QuestLog.IsFailed, questId) and true or false
end

-- Quests that run out, and the seconds they have left.
function Compat.QuestTimers()
	local list = {}
	local raw = C_QuestLog and Compat.Call(C_QuestLog.GetQuestTimers)
	if type(raw) ~= "table" then
		return list
	end
	for i = 1, #raw do
		local info = raw[i]
		if type(info) == "table" and not Compat.IsSecret(info) then
			local quest, seconds = Compat.Number(info.questID), Compat.Number(info.questTimer)
			if quest and seconds and seconds > 0 then
				list[#list + 1] = { quest = quest, seconds = seconds }
			end
		end
	end
	return list
end

-- The flight masters on a map, for this character's side.
function Compat.TaxiNodes(mapId)
	local list = {}
	local raw = C_TaxiMap and Compat.Call(C_TaxiMap.GetTaxiNodesForMap, mapId)
	if type(raw) ~= "table" or Compat.IsSecret(raw) then
		return list
	end
	local side = Compat.Call(UnitFactionGroup, "player")
	local sides = Enum and Enum.FlightPathFaction or { Horde = 1, Alliance = 2 }
	local other = side == "Alliance" and sides.Horde or side == "Horde" and sides.Alliance
	for i = 1, #raw do
		local info = raw[i]
		if type(info) == "table" and not Compat.IsSecret(info) then
			local x, y = Compat.XY(info.position)
			local id = Compat.Number(info.nodeID)
			if id and x and type(info.name) == "string" and not Compat.IsSecret(info.name) and info.name ~= "" and info.faction ~= other then
				list[#list + 1] = { id = id, name = info.name, mapId = mapId, x = math.floor(x * 10000 + 0.5) / 100, y = math.floor(y * 10000 + 0.5) / 100 }
			end
		end
	end
	return list
end

-- What an open flight master's map lists: a name, and whether this character has it.
function Compat.TaxiMap()
	local rows = {}
	for i = 1, Compat.Number(Compat.Call(NumTaxiNodes)) or 0 do
		local name, kind = Compat.Call(TaxiNodeName, i), Compat.Call(TaxiNodeGetType, i)
		if type(name) == "string" and not Compat.IsSecret(name) and type(kind) == "string" and not Compat.IsSecret(kind) then
			rows[#rows + 1] = { name = name, kind = kind }
		end
	end
	return rows
end

-- The goal the player clicked on the flight map.
function Compat.TaxiName(index)
	local name = Compat.Call(TaxiNodeName, index)
	return type(name) == "string" and not Compat.IsSecret(name) and name or nil
end

-- The name of the place the hearthstone leads to.
function Compat.HearthTown()
	local town = Compat.Call(GetBindLocation)
	return type(town) == "string" and town ~= "" and town or nil
end

function Compat.HearthReady()
	local countOf = C_Item and C_Item.GetItemCount or GetItemCount
	local restOf = C_Container and C_Container.GetItemCooldown or GetItemCooldown
	if not countOf or not restOf then
		return false
	end
	local count = Compat.Number(Compat.Call(countOf, 6948)) or 0
	if count < 1 then
		return false
	end
	local start, duration = Compat.Call(restOf, 6948)
	start = Compat.Number(start) or 0
	duration = Compat.Number(duration) or 0
	return start == 0 or duration == 0
end

function Compat.UnspentTalents()
	if C_SpecializationInfo and C_SpecializationInfo.GetUnspentTalentPoints then
		local points = Compat.Number(Compat.Call(C_SpecializationInfo.GetUnspentTalentPoints))
		if points then
			return points
		end
	end
	if GetUnspentTalentPoints then
		local points = Compat.Number(Compat.Call(GetUnspentTalentPoints))
		if points then
			return points
		end
	end
	if UnitCharacterPoints then
		local points = Compat.Number(Compat.Call(UnitCharacterPoints, "player"))
		if points then
			return points
		end
	end
	return 0
end

function Compat.QuestLogIndex(questId)
	questId = Compat.Number(questId)
	if not questId then
		return nil
	end
	if C_QuestLog and C_QuestLog.GetLogIndexForQuestID then
		local index = Compat.Number(Compat.Call(C_QuestLog.GetLogIndexForQuestID, questId))
		if index and index > 0 then
			return index
		end
	end
	if GetNumQuestLogEntries and GetQuestLogTitle then
		local count = Compat.Number(Compat.Call(GetNumQuestLogEntries)) or 0
		for i = 1, count do
			local _, _, _, isHeader, _, _, _, id = GetQuestLogTitle(i)
			if not isHeader and Compat.Number(id) == questId then
				return i
			end
		end
	end
	return nil
end

-- An answer from the game leads to a refresh, and a refresh may ask again. Without a pause that never ends.
local ASK_AGAIN = 60
local askedQuest, askedItem = {}, {}

local function mayAsk(asked, id)
	local now = GetTime()
	if asked[id] and now - asked[id] < ASK_AGAIN then
		return false
	end
	asked[id] = now
	return true
end

-- Other addons ask about quests too. Their answers are not news here.
function Compat.AskedAboutQuest(questId)
	questId = Compat.Number(questId)
	return not questId or askedQuest[questId] ~= nil
end

function Compat.AskedAboutItem(itemId)
	itemId = Compat.Number(itemId)
	return not itemId or askedItem[itemId] ~= nil
end

function Compat.RequestQuestData(questId)
	questId = Compat.Number(questId)
	if not questId or not mayAsk(askedQuest, questId) then
		return
	end
	if C_QuestLog and C_QuestLog.RequestLoadQuestByID then
		pcall(C_QuestLog.RequestLoadQuestByID, questId)
	end
end

local function readableString(value)
	if Compat.IsSecret(value) or type(value) ~= "string" or value == "" then
		return nil
	end
	return value
end

local function readableTexture(value)
	if Compat.IsSecret(value) or value == nil or value == "" then
		return nil
	end
	if type(value) == "number" or type(value) == "string" then
		return value
	end
	return nil
end

local function itemNameFromId(itemId)
	itemId = Compat.Number(itemId)
	if not itemId then
		return nil
	end
	if C_Item and C_Item.GetItemNameByID then
		local name = readableString(Compat.Call(C_Item.GetItemNameByID, itemId))
		if name then
			return name
		end
	end
	if C_Item and C_Item.GetItemInfo then
		local ok, name = pcall(C_Item.GetItemInfo, itemId)
		if ok then
			return readableString(name)
		end
	end
	return nil
end

local function itemIconFromId(itemId)
	itemId = Compat.Number(itemId)
	if not itemId then
		return nil
	end
	if C_Item and C_Item.GetItemIconByID then
		local icon = readableTexture(Compat.Call(C_Item.GetItemIconByID, itemId))
		if icon then
			return icon
		end
	end
	if C_Item and C_Item.GetItemInfoInstant then
		local ok, _, _, _, _, icon = pcall(C_Item.GetItemInfoInstant, itemId)
		if ok then
			return readableTexture(icon)
		end
	end
	return nil
end

local function requestItemData(itemId)
	itemId = Compat.Number(itemId)
	if not itemId or not mayAsk(askedItem, itemId) then
		return
	end
	if C_Item and C_Item.RequestLoadItemDataByID then
		pcall(C_Item.RequestLoadItemDataByID, itemId)
	end
end

function Compat.ItemName(itemId)
	local name = itemNameFromId(itemId)
	if not name then
		requestItemData(itemId)
	end
	return name
end

local function fillRewardItem(item)
	if not item then
		return nil
	end
	if item.itemId then
		item.name = readableString(item.name) or itemNameFromId(item.itemId) or item.name
		item.texture = readableTexture(item.texture) or itemIconFromId(item.itemId) or item.texture
		if not readableString(item.name) or not readableTexture(item.texture) then
			requestItemData(item.itemId)
			item.pending = true
		end
	end
	if not readableString(item.name) then
		item.name = item.name or "Reward"
	end
	if item.itemId and not item.link then
		item.link = "item:" .. item.itemId
	end
	return item
end

local function rewardFromTable(info, choice)
	if type(info) ~= "table" or Compat.IsSecret(info) then
		return nil
	end
	local name = info.name
	local itemId = Compat.Number(info.itemID or info.itemId)
	local texture = info.texture or info.icon
	if not readableString(name) and not itemId and not readableTexture(texture) then
		return nil
	end
	return fillRewardItem({
		name = name,
		texture = texture,
		count = Compat.Number(info.numItems or info.count) or 1,
		quality = Compat.Number(info.quality) or 1,
		itemId = itemId,
		choice = choice and true or false,
	})
end

local function rewardFromReturns(choice, a, b, c, d, e, f)
	local item = rewardFromTable(a, choice)
	if item then
		return item
	end
	local itemId = Compat.Number(f) or Compat.Number(e)
	if a == nil and b == nil and itemId == nil then
		return nil
	end
	return fillRewardItem({
		name = a,
		texture = b,
		count = Compat.Number(c) or 1,
		quality = Compat.Number(d) or 1,
		itemId = itemId,
		choice = choice and true or false,
	})
end

local function callReward(getter, ...)
	if type(getter) ~= "function" then
		return nil
	end
	local ok, a, b, c, d, e, f = pcall(getter, ...)
	if not ok then
		return nil
	end
	return a, b, c, d, e, f
end

local function rewardItem(index, questId, choice)
	local getter = choice and GetQuestLogChoiceInfo or GetQuestLogRewardInfo
	local item = rewardFromReturns(choice, callReward(getter, index))
		or rewardFromReturns(choice, callReward(getter, index, questId))
	if not item and C_QuestLog then
		local alt = choice and (C_QuestLog.GetQuestLogChoiceInfo or C_QuestLog.GetQuestChoiceInfo)
			or (C_QuestLog.GetQuestLogRewardInfo or C_QuestLog.GetQuestRewardInfo)
		item = rewardFromReturns(choice, callReward(alt, index, questId))
			or rewardFromReturns(choice, callReward(alt, index))
	end
	if item then
		if not item.link and GetQuestLogItemLink then
			local link = Compat.Call(GetQuestLogItemLink, choice and "choice" or "reward", index)
			if readableString(link) then
				item.link = link
			end
		end
		return item
	end
	return nil
end

local function rewardCount(choice, questId)
	local getter = choice and GetNumQuestLogChoices or GetNumQuestLogRewards
	local count = 0
	if choice then
		count = Compat.Number(Compat.Call(getter, questId, true)) or 0
		if count <= 0 then
			count = Compat.Number(Compat.Call(getter, questId)) or 0
		end
	else
		count = Compat.Number(Compat.Call(getter, questId)) or 0
	end
	if count <= 0 then
		count = Compat.Number(Compat.Call(getter)) or 0
	end
	return count
end

local function itemFromTooltip(kind, index, questId)
	if not (C_TooltipInfo and C_TooltipInfo.GetQuestLogItem) then
		return nil
	end
	local ok, data = pcall(C_TooltipInfo.GetQuestLogItem, kind, index, questId)
	if not ok or type(data) ~= "table" or Compat.IsSecret(data) then
		return nil
	end
	local itemId = Compat.Number(data.id)
	local link = readableString(data.hyperlink)
	local name
	if type(data.lines) == "table" and not Compat.IsSecret(data.lines) then
		local line = data.lines[1]
		if type(line) == "table" and not Compat.IsSecret(line) then
			name = line.leftText
		end
	end
	if not itemId and not readableString(name) and not link then
		return nil
	end
	return fillRewardItem({
		name = name,
		texture = itemId and itemIconFromId(itemId) or nil,
		count = 1,
		quality = 1,
		itemId = itemId,
		link = link,
		choice = kind == "choice",
	})
end

local function collectRewardItems(questId)
	local items = {}
	local pending = false
	local choices = rewardCount(true, questId)
	local rewards = rewardCount(false, questId)
	local choiceLimit = choices > 0 and choices or 6
	local rewardLimit = rewards > 0 and rewards or 6
	local foundChoices = 0
	for i = 1, choiceLimit do
		local item = rewardItem(i, questId, true)
		if item then
			items[#items + 1] = item
			foundChoices = foundChoices + 1
			if item.pending then
				pending = true
			end
		elseif choices > 0 then
			pending = true
		else
			break
		end
	end
	local foundRewards = 0
	for i = 1, rewardLimit do
		local item = rewardItem(i, questId, false)
		if item then
			items[#items + 1] = item
			foundRewards = foundRewards + 1
			if item.pending then
				pending = true
			end
		elseif rewards > 0 then
			pending = true
		else
			break
		end
	end
	if choices > foundChoices or rewards > foundRewards then
		pending = true
	end
	if #items == 0 then
		for i = 1, 6 do
			local choiceItem = itemFromTooltip("choice", i, questId)
			if choiceItem then
				items[#items + 1] = choiceItem
				if choiceItem.pending then
					pending = true
				end
			else
				break
			end
		end
		for i = 1, 6 do
			local reward = itemFromTooltip("reward", i, questId)
			if reward then
				items[#items + 1] = reward
				if reward.pending then
					pending = true
				end
			else
				break
			end
		end
	end
	return items, pending
end

function Compat.QuestRewards(questId)
	questId = Compat.Number(questId)
	if not questId then
		return nil
	end

	local xp, money
	if C_QuestLog and C_QuestLog.GetQuestRewardXP then
		xp = Compat.Number(Compat.Call(C_QuestLog.GetQuestRewardXP, questId))
	end
	if C_QuestLog and C_QuestLog.GetQuestRewardMoney then
		money = Compat.Number(Compat.Call(C_QuestLog.GetQuestRewardMoney, questId))
	end
	local previousQuest
	if C_QuestLog and C_QuestLog.GetSelectedQuest then
		previousQuest = Compat.Number(Compat.Call(C_QuestLog.GetSelectedQuest))
	end
	local previousIndex
	if GetQuestLogSelection then
		previousIndex = Compat.Number(Compat.Call(GetQuestLogSelection))
	end

	if C_QuestLog and C_QuestLog.SetSelectedQuest then
		pcall(C_QuestLog.SetSelectedQuest, questId)
	end
	local index = Compat.QuestLogIndex(questId)
	if index and SelectQuestLogEntry then
		pcall(SelectQuestLogEntry, index)
	end

	if xp == nil and GetQuestLogRewardXP then
		xp = Compat.Number(Compat.Call(GetQuestLogRewardXP, questId))
			or Compat.Number(Compat.Call(GetQuestLogRewardXP))
	end
	if money == nil and GetQuestLogRewardMoney then
		money = Compat.Number(Compat.Call(GetQuestLogRewardMoney, questId))
			or Compat.Number(Compat.Call(GetQuestLogRewardMoney))
	end
	if money == nil and GetQuestLogRewardMoney then
		money = Compat.Number(Compat.Call(GetQuestLogRewardMoney))
	end

	local items, itemsPending = collectRewardItems(questId)
	if previousIndex and SelectQuestLogEntry then
		pcall(SelectQuestLogEntry, previousIndex)
	elseif previousQuest and C_QuestLog and C_QuestLog.SetSelectedQuest then
		pcall(C_QuestLog.SetSelectedQuest, previousQuest)
	end

	xp = xp or 0
	money = money or 0
	local facts = ns.Dungeons and ns.Dungeons.RewardFacts and ns.Dungeons:RewardFacts(questId)
	local rep = facts and facts.rep or nil
	if facts then
		if money <= 0 and facts.money and facts.money > 0 then
			money = facts.money
		end
		if #items == 0 then
			local function addIds(list, choice)
				if type(list) ~= "table" then
					return
				end
				for i = 1, #list do
					local item = fillRewardItem({
						itemId = list[i],
						count = 1,
						choice = choice and true or false,
						quality = 2,
					})
					if item then
						items[#items + 1] = item
						if item.pending then
							itemsPending = true
						end
					end
				end
			end
			addIds(facts.choices, true)
			addIds(facts.items, false)
		end
	end
	if xp <= 0 and money <= 0 and #items == 0 and not (rep and #rep > 0) then
		return nil
	end
	return {
		xp = xp,
		money = money,
		items = items,
		rep = rep,
		itemsPending = itemsPending and true or false,
	}
end

function Compat.QuestReadyForTurnIn(questId)
	questId = Compat.Number(questId)
	if not questId then
		return false
	end
	if C_QuestLog and C_QuestLog.ReadyForTurnIn then
		return Compat.Call(C_QuestLog.ReadyForTurnIn, questId) and true or false
	end
	if C_QuestLog and C_QuestLog.IsComplete then
		return Compat.Call(C_QuestLog.IsComplete, questId) and true or false
	end
	return false
end

function Compat.PlayerClass()
	local _, classFile = Compat.Call(UnitClass, "player")
	if type(classFile) == "string" and not Compat.IsSecret(classFile) then
		return classFile:lower()
	end
	return nil
end

function Compat.PlayerRace()
	local _, raceFile = Compat.Call(UnitRace, "player")
	if type(raceFile) == "string" and not Compat.IsSecret(raceFile) then
		raceFile = raceFile:lower():gsub("%s+", "")
		if raceFile == "undead" then
			return "scourge"
		end
		return raceFile
	end
	return nil
end

local function spellBank()
	if Enum and Enum.SpellBookSpellBank and Enum.SpellBookSpellBank.Player ~= nil then
		return Enum.SpellBookSpellBank.Player
	end
	return 0
end

local function rankNumber(rank)
	if type(rank) == "number" then
		return rank
	end
	if type(rank) ~= "string" then
		return nil
	end
	return tonumber(rank:match("(%d+)"))
end

function Compat.ClearSpellBook()
	Compat._spellBook = nil
end

function Compat.KnownSpellBook()
	if Compat._spellBook then
		return Compat._spellBook
	end
	local book = { ids = {}, ranks = {} }
	if not C_SpellBook or not C_SpellBook.GetNumSpellBookSkillLines or not C_SpellBook.GetSpellBookSkillLineInfo or not C_SpellBook.GetSpellBookItemInfo then
		return book
	end
	local bank = spellBank()
	local futureType = 2
	if Enum and Enum.SpellBookItemType and Enum.SpellBookItemType.FutureSpell ~= nil then
		futureType = Enum.SpellBookItemType.FutureSpell
	end
	local tabs = Compat.Number(Compat.Call(C_SpellBook.GetNumSpellBookSkillLines)) or 0
	for tab = 1, tabs do
		local line = Compat.Call(C_SpellBook.GetSpellBookSkillLineInfo, tab)
		if type(line) == "table" and not Compat.IsSecret(line) then
			local offset = Compat.Number(line.itemIndexOffset) or 0
			local count = Compat.Number(line.numSpellBookItems) or 0
			for slot = offset + 1, offset + count do
				local info = Compat.Call(C_SpellBook.GetSpellBookItemInfo, slot, bank)
				if type(info) == "table" and not Compat.IsSecret(info) and info.itemType ~= futureType then
					local spellId = Compat.Number(info.spellID) or Compat.Number(info.actionID)
					if spellId then
						book.ids[spellId] = true
					end
					local name = (not Compat.IsSecret(info.name) and type(info.name) == "string") and info.name:lower() or nil
					if name then
						local rank = rankNumber((not Compat.IsSecret(info.subName) and type(info.subName) == "string") and info.subName or nil) or 0
						local current = book.ranks[name]
						if current == nil or rank > current then
							book.ranks[name] = rank
						end
					end
				end
			end
		end
	end
	if tabs > 0 then
		Compat._spellBook = book
	end
	return book
end

function Compat.SpellKnown(spellId)
	spellId = Compat.Number(spellId)
	if not spellId then
		return false
	end
	if C_SpellBook and C_SpellBook.IsSpellKnown then
		local known = Compat.Call(C_SpellBook.IsSpellKnown, spellId)
		if known then
			return true
		end
	end
	if C_SpellBook and C_SpellBook.IsSpellKnownOrInSpellBook then
		local known = Compat.Call(C_SpellBook.IsSpellKnownOrInSpellBook, spellId)
		if known then
			return true
		end
	end
	if IsPlayerSpell and Compat.Call(IsPlayerSpell, spellId) then
		return true
	end
	if IsSpellKnown and Compat.Call(IsSpellKnown, spellId) then
		return true
	end
	if C_SpellBook and C_SpellBook.FindSpellBookSlotForSpell then
		local slot = Compat.Call(C_SpellBook.FindSpellBookSlotForSpell, spellId, true)
		if Compat.Number(slot) then
			return true
		end
	end
	return Compat.KnownSpellBook().ids[spellId] and true or false
end

function Compat.HasSpellRank(spellId, name, rank)
	if Compat.SpellKnown(spellId) then
		return true
	end
	if type(name) ~= "string" or name == "" then
		return false
	end
	local ranks = Compat.KnownSpellBook().ranks
	local have = ranks[name:lower()]
	if have == nil then
		-- The spellbook speaks the language of the game.
		local info = Compat.SpellInfo(spellId)
		have = info and info.name and ranks[info.name:lower()]
	end
	if have == nil then
		return false
	end
	local want = rankNumber(rank)
	if not want then
		return true
	end
	if have == 0 then
		return want <= 1
	end
	return have >= want
end

function Compat.SpellInfo(spellId)
	spellId = Compat.Number(spellId)
	if not spellId then
		return nil
	end
	if C_Spell and C_Spell.GetSpellInfo then
		local info = Compat.Call(C_Spell.GetSpellInfo, spellId)
		if type(info) == "table" and not Compat.IsSecret(info) then
			local name = info.name
			local icon = info.iconID or info.originalIconID
			if Compat.IsSecret(name) then
				name = nil
			end
			if Compat.IsSecret(icon) then
				icon = nil
			end
			return {
				name = type(name) == "string" and name or nil,
				icon = Compat.Number(icon) or icon,
				spellID = Compat.Number(info.spellID) or spellId,
			}
		end
	end
	local name = C_Spell and C_Spell.GetSpellName and Compat.Call(C_Spell.GetSpellName, spellId)
	local icon = C_Spell and C_Spell.GetSpellTexture and Compat.Call(C_Spell.GetSpellTexture, spellId)
	if type(name) == "string" or icon then
		return {
			name = type(name) == "string" and name or nil,
			icon = Compat.Number(icon) or icon,
			spellID = spellId,
		}
	end
	return nil
end

function Compat.FutureSpells()
	local found = {}
	if not C_SpellBook or not C_SpellBook.GetNumSpellBookSkillLines or not C_SpellBook.GetSpellBookSkillLineInfo or not C_SpellBook.GetSpellBookItemInfo then
		return found
	end
	local bank = spellBank()
	local futureType = 2
	if Enum and Enum.SpellBookItemType and Enum.SpellBookItemType.FutureSpell ~= nil then
		futureType = Enum.SpellBookItemType.FutureSpell
	end
	local tabs = Compat.Number(Compat.Call(C_SpellBook.GetNumSpellBookSkillLines)) or 0
	for tab = 1, tabs do
		local line = Compat.Call(C_SpellBook.GetSpellBookSkillLineInfo, tab)
		if type(line) == "table" and not Compat.IsSecret(line) then
			local offset = Compat.Number(line.itemIndexOffset) or 0
			local count = Compat.Number(line.numSpellBookItems) or 0
			for slot = offset + 1, offset + count do
				local info = Compat.Call(C_SpellBook.GetSpellBookItemInfo, slot, bank)
				if type(info) == "table" and not Compat.IsSecret(info) and info.itemType == futureType then
					local spellId = Compat.Number(info.spellID) or Compat.Number(info.actionID)
					local level = 0
					if C_SpellBook.GetSpellBookItemLevelLearned then
						level = Compat.Number(Compat.Call(C_SpellBook.GetSpellBookItemLevelLearned, slot, bank)) or 0
					end
					if spellId then
						found[#found + 1] = {
							spellID = spellId,
							name = (not Compat.IsSecret(info.name) and type(info.name) == "string") and info.name or nil,
							rank = (not Compat.IsSecret(info.subName) and type(info.subName) == "string") and info.subName or nil,
							icon = Compat.IsSecret(info.iconID) and nil or info.iconID,
							level = level,
						}
					end
				end
			end
		end
	end
	return found
end

local function truthy(value)
	return value == true or value == 1
end

function Compat.TrainerType()
	if C_Trainer and C_Trainer.GetTrainerType then
		return Compat.Number(Compat.Call(C_Trainer.GetTrainerType))
	end
	if IsTradeskillTrainer and Compat.Call(IsTradeskillTrainer) then
		return 2
	end
	return nil
end

-- What the open trainer teaches now, and what waits for a higher level.
-- The second is nil when the player's own filter hides lessons: then an empty list says nothing.
function Compat.OpenTrainerServices()
	local list, later = {}, {}
	if not GetNumTrainerServices or not GetTrainerServiceInfo then
		return list
	end
	local count = Compat.Number(Compat.Call(GetNumTrainerServices)) or 0
	if count <= 0 then
		return list
	end
	if ExpandTrainerSkillLine then
		for i = count, 1, -1 do
			-- Opening an open one again would only make the game announce the list anew.
			local ok, _, _, category, expanded = pcall(GetTrainerServiceInfo, i)
			if ok and category == "header" and not expanded then
				pcall(ExpandTrainerSkillLine, i)
			end
		end
		count = Compat.Number(Compat.Call(GetNumTrainerServices)) or count
	end
	for i = 1, count do
		local ok, name, rank, category = pcall(GetTrainerServiceInfo, i)
		local named = ok and not Compat.IsSecret(name) and type(name) == "string" and name ~= ""
		if named and category == "unavailable" then
			later[#later + 1] = { name = name, rank = (not Compat.IsSecret(rank) and type(rank) == "string") and rank or "" }
		elseif named and category == "available" then
			local icon = GetTrainerServiceIcon and Compat.Call(GetTrainerServiceIcon, i)
			local cost = GetTrainerServiceCost and Compat.Number(Compat.Call(GetTrainerServiceCost, i))
			local level = GetTrainerServiceLevelReq and Compat.Number(Compat.Call(GetTrainerServiceLevelReq, i))
			list[#list + 1] = {
				name = name,
				rank = (not Compat.IsSecret(rank) and type(rank) == "string") and rank or "",
				icon = Compat.IsSecret(icon) and nil or icon,
				cost = cost,
				level = level or 0,
			}
		end
	end
	local shown = not GetTrainerServiceTypeFilter or truthy(Compat.Call(GetTrainerServiceTypeFilter, "available"))
	return list, shown and later or nil
end

local function mapPercent(pos)
	local x, y = Compat.XY(pos)
	if not x or not y then
		return nil
	end
	if x <= 1 and y <= 1 then
		x, y = x * 100, y * 100
	end
	if x <= 0 and y <= 0 then
		return nil
	end
	return x, y
end

-- Dungeons, raids, and battlegrounds.
function Compat.InInstance()
	local inside = Compat.Call(IsInInstance)
	return inside and not Compat.IsSecret(inside) or false
end

-- True on a realm where a character has one life. Nil when the game does not say.
function Compat.IsHardcoreRealm()
	if C_GameRules and C_GameRules.IsHardcoreActive then
		return truthy(Compat.Call(C_GameRules.IsHardcoreActive))
	end
	return nil
end

function Compat.QuestLevel(questId)
	questId = Compat.Number(questId)
	if questId and C_QuestLog and C_QuestLog.GetQuestDifficultyLevel then
		local level = Compat.Number(Compat.Call(C_QuestLog.GetQuestDifficultyLevel, questId))
		return level and level > 0 and level or nil
	end
	return nil
end

function Compat.IsDead()
	if truthy(Compat.Call(UnitIsDead, "player")) then
		return true
	end
	return truthy(Compat.Call(UnitIsDeadOrGhost, "player"))
end

function Compat.IsGhost()
	return truthy(Compat.Call(UnitIsGhost, "player"))
end

local function deathPosOnMap(fn, mapId)
	mapId = Compat.Number(mapId)
	if not mapId or type(fn) ~= "function" then
		return nil
	end
	local x, y = mapPercent(Compat.Call(fn, mapId))
	if not x then
		return nil
	end
	return mapId, x, y
end

local function findDeathPos(fn)
	local seen = {}
	local function consider(mapId)
		mapId = Compat.Number(mapId)
		if not mapId or seen[mapId] then
			return nil
		end
		seen[mapId] = true
		return deathPosOnMap(fn, mapId)
	end
	local mapId = Compat.PlayerMap()
	local found, x, y = consider(mapId)
	if found then
		return found, x, y
	end
	local walk = mapId
	for _ = 1, 6 do
		walk = Compat.ParentMap(walk)
		found, x, y = consider(walk)
		if found then
			return found, x, y
		end
	end
	found, x, y = consider(1414)
	if found then
		return found, x, y
	end
	return consider(1415)
end

function Compat.CorpsePoint()
	if not (C_DeathInfo and C_DeathInfo.GetCorpseMapPosition) then
		return nil
	end
	return findDeathPos(C_DeathInfo.GetCorpseMapPosition)
end

function Compat.DeathReleasePoint()
	if not (C_DeathInfo and C_DeathInfo.GetDeathReleasePosition) then
		return nil
	end
	return findDeathPos(C_DeathInfo.GetDeathReleasePosition)
end

function Compat.Graveyards(mapId)
	mapId = Compat.Number(mapId)
	if not mapId or not (C_DeathInfo and C_DeathInfo.GetGraveyardsForMap) then
		return nil
	end
	local list = Compat.Call(C_DeathInfo.GetGraveyardsForMap, mapId)
	if type(list) ~= "table" or Compat.IsSecret(list) then
		return nil
	end
	local out = {}
	for i = 1, #list do
		local row = list[i]
		if type(row) == "table" and not Compat.IsSecret(row) then
			local x, y = mapPercent(row.position)
			if x then
				local name = row.name
				if Compat.IsSecret(name) or type(name) ~= "string" or name == "" then
					name = nil
				end
				out[#out + 1] = {
					mapId = mapId,
					x = x,
					y = y,
					name = name,
				}
			end
		end
	end
	if #out == 0 then
		return nil
	end
	return out
end

local EQUIP_SLOTS = {
	INVTYPE_HEAD = { 1 },
	INVTYPE_NECK = { 2 },
	INVTYPE_SHOULDER = { 3 },
	INVTYPE_BODY = { 4 },
	INVTYPE_CHEST = { 5 },
	INVTYPE_ROBE = { 5 },
	INVTYPE_WAIST = { 6 },
	INVTYPE_LEGS = { 7 },
	INVTYPE_FEET = { 8 },
	INVTYPE_WRIST = { 9 },
	INVTYPE_HAND = { 10 },
	INVTYPE_FINGER = { 11, 12 },
	INVTYPE_TRINKET = { 13, 14 },
	INVTYPE_CLOAK = { 15 },
	INVTYPE_WEAPON = { 16, 17 },
	INVTYPE_SHIELD = { 17 },
	INVTYPE_2HWEAPON = { 16 },
	INVTYPE_WEAPONMAINHAND = { 16 },
	INVTYPE_WEAPONOFFHAND = { 17 },
	INVTYPE_HOLDABLE = { 17 },
	INVTYPE_RANGED = { 18 },
	INVTYPE_THROWN = { 18 },
	INVTYPE_RANGEDRIGHT = { 18 },
	INVTYPE_TABARD = { 19 },
}

local function itemInfoFromReturns(a, b, c, d, e, f, g, h, i, j, k)
	if type(a) == "table" and not Compat.IsSecret(a) then
		return {
			name = readableString(a.itemName or a.name),
			link = readableString(a.hyperlink or a.itemLink or a.link),
			quality = Compat.Number(a.quality or a.itemQuality),
			iLevel = Compat.Number(a.itemLevel or a.iLevel),
			minLevel = Compat.Number(a.itemMinLevel or a.minLevel),
			equipLoc = readableString(a.itemEquipLoc or a.equipLoc),
			sellPrice = Compat.Number(a.sellPrice),
			itemId = Compat.Number(a.itemID or a.itemId),
		}
	end
	if a == nil and b == nil and c == nil then
		return nil
	end
	return {
		name = readableString(a),
		link = readableString(b),
		quality = Compat.Number(c),
		iLevel = Compat.Number(d),
		minLevel = Compat.Number(e),
		equipLoc = readableString(i),
		sellPrice = Compat.Number(k),
	}
end

function Compat.ItemInfo(item)
	if item == nil or Compat.IsSecret(item) then
		return nil
	end
	local info
	if C_Item and C_Item.GetItemInfo then
		local ok, a, b, c, d, e, f, g, h, i, j, k = pcall(C_Item.GetItemInfo, item)
		if ok then
			info = itemInfoFromReturns(a, b, c, d, e, f, g, h, i, j, k)
		end
	end
	if (not info or not info.name) and GetItemInfo then
		local ok, a, b, c, d, e, f, g, h, i, j, k = pcall(GetItemInfo, item)
		if ok then
			info = itemInfoFromReturns(a, b, c, d, e, f, g, h, i, j, k) or info
		end
	end
	if not info or not info.name or not info.iLevel then
		local itemId = info and info.itemId or Compat.Number(item) or type(item) == "string" and tonumber(item:match("item:(%d+)") or "")
		if itemId then
			requestItemData(itemId)
			if info then
				info.pending = true
			end
		end
	end
	return info
end

-- Whether this character knows what a recipe teaches: true, false, or nil when the game does not say.
function Compat.RecipeKnown(itemId)
	local data = C_TooltipInfo and Compat.Call(C_TooltipInfo.GetItemByID, itemId)
	if type(data) ~= "table" or Compat.IsSecret(data) or type(data.lines) ~= "table" or type(ITEM_SPELL_KNOWN) ~= "string" then
		return nil
	end
	for i = 1, #data.lines do
		local text = type(data.lines[i]) == "table" and data.lines[i].leftText
		if Compat.IsSecret(text) then
			return nil
		end
		if text == ITEM_SPELL_KNOWN then
			return true
		end
	end
	-- A tooltip with only the name is still being loaded.
	if #data.lines < 2 then
		return nil
	end
	return false
end

-- Any food, and the buff cooked food leaves. The game says both names in the player's language.
local FOOD, WELL_FED = 433, 19705
local MOST_BUFFS = 40

local function spellName(id)
	local info = Compat.SpellInfo(id)
	return info and info.name ~= "" and info.name or nil
end

-- Whether eating this gives more experience from kills: true, false, or nil when the game does not say yet.
-- No list of foods: the description names the 5%, and the words around it tell a food from a potion.
function Compat.FoodGivesXP(itemId)
	local data = C_TooltipInfo and Compat.Call(C_TooltipInfo.GetItemByID, itemId)
	if type(data) ~= "table" or type(data.lines) ~= "table" or Compat.IsSecret(data.lines) or #data.lines < 2 then
		return nil
	end
	local wellFed, food = spellName(WELL_FED), spellName(FOOD)
	local isFood = food and Compat.Call(C_Item and C_Item.GetItemSpell or GetItemSpell, itemId) == food
	for i = 2, #data.lines do
		local text = type(data.lines[i]) == "table" and readableString(data.lines[i].leftText)
		-- Some languages put a space before the sign, often one that does not break.
		if text and text:gsub("\194\160", " "):find("%f[%d]5 ?%%") then
			if wellFed and text:lower():find(wellFed:lower(), 1, true) then
				return true
			end
			-- Other words for the buff: then the ten seconds of eating give it away.
			if isFood and text:find("%f[%d]10%f[%D]") then
				return true
			end
		end
	end
	return false
end

-- true or false, or nil when the game does not say.
function Compat.IsWellFed()
	local name = spellName(WELL_FED)
	if not name or not (C_UnitAuras and C_UnitAuras.GetAuraDataByIndex) then
		return nil
	end
	local hidden = false
	for i = 1, MOST_BUFFS do
		local ok, aura = pcall(C_UnitAuras.GetAuraDataByIndex, "player", i, "HELPFUL")
		if not ok or Compat.IsSecret(aura) then
			return nil
		end
		if type(aura) ~= "table" then
			break
		end
		if Compat.IsSecret(aura.name) then
			hidden = true
		elseif aura.name == name then
			return true
		end
	end
	if hidden then
		return nil
	end
	return false
end

local function containerSlots(bag)
	local getter = (C_Container and C_Container.GetContainerNumSlots) or GetContainerNumSlots
	return Compat.Number(Compat.Call(getter, bag)) or 0
end

local function containerItem(bag, slot)
	if C_Container and C_Container.GetContainerItemInfo then
		local info = Compat.Call(C_Container.GetContainerItemInfo, bag, slot)
		if type(info) == "table" and not Compat.IsSecret(info) then
			return {
				quality = Compat.Number(info.quality),
				count = Compat.Number(info.stackCount) or 1,
				link = readableString(info.hyperlink),
				itemId = Compat.Number(info.itemID),
				noValue = info.hasNoValue == true,
			}
		end
	end
	local getter = GetContainerItemInfo
	if not getter then
		return nil
	end
	local ok, texture, count, locked, quality, readable, lootable, link, filtered, noValue, itemId = pcall(getter, bag, slot)
	if not ok or (texture == nil and itemId == nil and link == nil) then
		return nil
	end
	return {
		quality = Compat.Number(quality),
		count = Compat.Number(count) or 1,
		link = readableString(link),
		itemId = Compat.Number(itemId),
		noValue = noValue == true,
	}
end

-- How many of each item the bags hold.
function Compat.BagCounts()
	local counts = {}
	for bag = 0, 4 do
		for slot = 1, containerSlots(bag) do
			local item = containerItem(bag, slot)
			if item and item.itemId then
				counts[item.itemId] = (counts[item.itemId] or 0) + item.count
			end
		end
	end
	return counts
end

-- Things in the bags that start a quest this character has not taken: item and quest. Empty where the game cannot tell.
function Compat.BagStarters()
	local list = {}
	local getter = C_Container and C_Container.GetContainerItemQuestInfo or GetContainerItemQuestInfo
	for bag = 0, getter and 4 or -1 do
		for slot = 1, containerSlots(bag) do
			local ok, info, quest, active = pcall(getter, bag, slot)
			if ok and type(info) == "table" and not Compat.IsSecret(info) then
				quest, active = info.questID, info.isActive
			end
			quest = ok and Compat.Number(quest)
			if quest and quest > 0 and active ~= true then
				local item = containerItem(bag, slot)
				if item and item.itemId then
					list[#list + 1] = { item = item.itemId, quest = quest }
				end
			end
		end
	end
	return list
end

-- The same for the bank, or nil while its slots cannot be seen.
function Compat.BankCounts()
	local index = Enum and Enum.BagIndex or {}
	local bags = { -1 }
	for i = 1, NUM_BANKBAGSLOTS or 7 do
		bags[#bags + 1] = (NUM_BAG_SLOTS or 4) + i
	end
	for i = 1, 9 do
		bags[#bags + 1] = index["CharacterBankTab_" .. i]
	end
	local counts, seen, slots = {}, {}, 0
	for i = 1, #bags do
		local bag = bags[i]
		local size = not seen[bag] and containerSlots(bag) or 0
		seen[bag] = true
		slots = slots + size
		for slot = 1, size do
			local item = containerItem(bag, slot)
			if item and item.itemId then
				counts[item.itemId] = (counts[item.itemId] or 0) + item.count
			end
		end
	end
	return slots > 0 and counts or nil
end

-- Gray items to sell. "keep" holds the ones a later quest wants, by item.
function Compat.JunkInBags(keep)
	local count, value = 0, 0
	for bag = 0, 4 do
		local slots = containerSlots(bag)
		for slot = 1, slots do
			local item = containerItem(bag, slot)
			if item and item.quality == 0 and not item.noValue and not (keep and item.itemId and keep[item.itemId]) then
				local info = Compat.ItemInfo(item.link or item.itemId)
				local sell = info and info.sellPrice or 0
				local stack = item.count or 1
				count = count + stack
				value = value + (sell * stack)
			end
		end
	end
	return count, value
end

function Compat.EquippedItem(slot)
	slot = Compat.Number(slot)
	if not slot then
		return nil
	end
	local link = readableString(Compat.Call(GetInventoryItemLink, "player", slot))
	if not link then
		return nil
	end
	return Compat.ItemInfo(link)
end

local ARMOR = { 1, 3, 5, 6, 7, 8, 9, 10, 15 }
local isArmor = {}
for i = 1, #ARMOR do
	isArmor[ARMOR[i]] = true
end
-- Item level says little about small steps, so only a clear one counts.
local CLEARLY_BETTER = 4

local function armorSlot(info)
	local slots = info and info.equipLoc and EQUIP_SLOTS[info.equipLoc]
	return slots and isArmor[slots[1]] and slots[1]
end

-- How far a piece beats the worn one, or nil when it does not by a clear step or this character cannot wear it.
local function armorGain(info, itemId, level)
	local canUse = C_PlayerInfo and C_PlayerInfo.CanUseItem
	local slot = armorSlot(info)
	if not canUse or not slot or not itemId or (info.minLevel or 0) > level or not truthy(Compat.Call(canUse, itemId)) then
		return nil
	end
	local worn = Compat.EquippedItem(slot)
	local gain = (info.iLevel or 0) - (worn and worn.iLevel or 0)
	if (worn and not worn.iLevel) or gain < CLEARLY_BETTER or (worn and (info.quality or 0) < (worn.quality or 0)) then
		return nil
	end
	return gain, slot, worn
end

-- The weapon each class fights with while leveling: the hand, or what it shoots with. A druid fights in a form, which has its own claws.
local FIGHTS_WITH = { warrior = 16, paladin = 16, rogue = 16, shaman = 16, hunter = 18, priest = 18, mage = 18, warlock = 18 }
local ONE_HAND = { INVTYPE_WEAPON = true, INVTYPE_WEAPONMAINHAND = true }
local DAGGER = 15
-- This much more damage is a clear step, and more of it when the new one is of a lower quality.
local HITS_HARDER, HITS_MUCH_HARDER, AT_LEAST = 1.15, 1.35, 1
local WEAPON_FIRST = 100

-- Damage per second as the game counts it, or nil.
local function weaponDamage(link)
	local getter = C_Item and C_Item.GetItemStats or GetItemStats
	local stats = getter and link and Compat.Call(getter, link)
	if type(stats) ~= "table" or Compat.IsSecret(stats) then
		return nil
	end
	local damage = Compat.Number(stats.ITEM_MOD_DAMAGE_PER_SECOND_SHORT)
	return damage and damage > 0 and damage or nil
end

local function isDagger(link)
	local getter = C_Item and C_Item.GetItemInfoInstant or GetItemInfoInstant
	if not getter or not link then
		return false
	end
	-- The kind is the seventh answer, and Call gives only five.
	local ok, _, _, _, _, _, _, kind = pcall(getter, link)
	return ok and Compat.Number(kind) == DAGGER
end

-- How much harder a weapon hits than the one in use. Only the same way of fighting is compared: one hand with one hand, two with two.
local function weaponGain(info, itemId, level)
	local class = (Compat.PlayerClass() or ""):lower()
	local slot = FIGHTS_WITH[class]
	local slots = info.equipLoc and EQUIP_SLOTS[info.equipLoc]
	local canUse = C_PlayerInfo and C_PlayerInfo.CanUseItem
	if not slot or not slots or slots[1] ~= slot or info.equipLoc == "INVTYPE_THROWN" or not canUse or not itemId
		or (info.minLevel or 0) > level or not truthy(Compat.Call(canUse, itemId)) then
		return nil
	end
	local damage = weaponDamage(info.link)
	if not damage then
		return nil
	end
	local worn = Compat.EquippedItem(slot)
	if not worn then
		-- The game may still be loading what is in the hand.
		if Compat.Call(GetInventoryItemLink, "player", slot) then
			return nil
		end
		return WEAPON_FIRST + damage, slot, nil
	end
	local now = weaponDamage(worn.link)
	if not now or (slot == 16 and (ONE_HAND[info.equipLoc] or false) ~= (ONE_HAND[worn.equipLoc] or false))
		or (class == "rogue" and isDagger(info.link) ~= isDagger(worn.link)) then
		return nil
	end
	local step = (info.quality or 0) < (worn.quality or 0) and HITS_MUCH_HARDER or HITS_HARDER
	if damage < now * step or damage - now < AT_LEAST then
		return nil
	end
	return WEAPON_FIRST + damage - now, slot, worn
end

local function gearGain(info, itemId, level)
	local gain, slot, worn = armorGain(info, itemId, level)
	if gain then
		return gain, slot, worn
	end
	return weaponGain(info, itemId, level)
end

-- Gear in the bags that the game lets this character use and that beats the worn piece by a clear step. True when it is a weapon.
function Compat.BagUpgrade()
	local level = Compat.PlayerLevel() or 1
	local best, most
	for bag = 0, 4 do
		for slot = 1, containerSlots(bag) do
			local item = containerItem(bag, slot)
			local info = item and (item.quality or 0) >= 1 and Compat.ItemInfo(item.link or item.itemId)
			local gain = info and gearGain(info, item.itemId, level)
			if gain and gain > (most or 0) then
				best, most = info.name, gain
			end
		end
	end
	return best, most ~= nil and most >= WEAPON_FIRST
end

-- The same for the rewards of a quest: the one that helps most.
function Compat.QuestRewardUpgrade(items)
	if type(items) ~= "table" then
		return nil
	end
	local level = Compat.PlayerLevel() or 1
	local best, most
	for i = 1, #items do
		local reward = items[i]
		if reward and (reward.itemId or reward.link) then
			local info = Compat.ItemInfo(reward.link or reward.itemId)
			if not info or info.pending then
				requestItemData(reward.itemId)
			else
				local itemId = reward.itemId or tonumber(tostring(reward.link):match("item:(%d+)"))
				local gain, slot, worn = gearGain(info, itemId, level)
				if gain and gain > (most or 0) then
					most = gain
					best = { name = info.name or reward.name, slot = slot, weapon = gain >= WEAPON_FIRST, empty = worn == nil, choice = reward.choice and true or false }
				end
			end
		end
	end
	return best
end
