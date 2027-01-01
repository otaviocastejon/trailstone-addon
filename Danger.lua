-- Creatures a traveller should know about before they see them, and maps far above the character.
-- One line on the card for a moment, each time the player comes near.

local ADDON, ns = ...

ns.Danger = { elapsed = 0, heard = {} }
local Danger = ns.Danger
local Compat = ns.Compat
local L = ns.L

local LOOK_EVERY = 2
-- The line stays this long, and comes back only after a good while away from the place.
local SAY = 40
local AGAIN = 600
-- An elite this many levels below the character is still a hard fight alone, more so with one life.
local BELOW = 2
local BELOW_ONE_LIFE = 5
-- A map this many levels above the character is no place to walk about.
local MAP_ABOVE = 5
local MAP_ABOVE_ONE_LIFE = 3
local EDGE = 1.4

-- Our own short list. Each place: level, yards around each point, the points, and the name of a single one.
-- "walks" has a long round, "rare" is not always there. Without a name it is a camp of elites.
local PLACES = {
	-- Elwynn Forest
	[1429] = {
		{ name = "Hogger", level = 11, yards = 170, 25, 93 },
		{ name = "Croaky", level = 11, yards = 160, 76, 84 },
		{ name = "Elmpaw", level = 12, yards = 190, 73, 40, 82, 84, 87, 79 },
	},
	-- Durotar
	[1411] = {
		{ name = "Halikor", level = 12, yards = 150, 43, 24, 41, 30 },
		{ name = "Aggor the Young", level = 11, yards = 120, 59, 18 },
	},
	-- Mulgore, Teldrassil, Tirisfal Glades, Zephras Isle
	[1412] = { { name = "Venture Co. Clearclutter", level = 12, yards = 150, 56, 45 } },
	[1438] = { { name = "Xethorr the Wicked", level = 12, yards = 130, 51, 42 } },
	[1420] = {
		{ name = "Riptear", level = 13, yards = 200, 82, 42, 84, 47 },
		{ name = "Whispering Horror", level = 13, yards = 150, 9, 60 },
		{ level = 30, yards = 200, 84, 33 },
	},
	[2521] = { { name = "Vulgara the Insatiable", level = 8, yards = 120, 43, 53 } },
	-- The Barrens
	[1413] = {
		{ name = "Chol'aruk", level = 20, yards = 200, 58, 27 },
		{ name = "Hirzek", level = 25, yards = 250, 43, 78, 46, 77 },
		{ level = 16, yards = 120, 46, 36 },
	},
	-- Silverpine Forest
	[1421] = {
		{ name = "Son of Arugal", level = 25, yards = 200, walks = true, 48, 35, 44, 30, 38, 15, 52, 75, 48, 20, 48, 83 },
		{ name = "Thule Ravenclaw", level = 24, yards = 130, 66, 24 },
		{ name = "Old Fire-Eye", level = 25, yards = 200, 49, 86 },
		{ name = "Sadistic Fiend", level = 19, yards = 120, 58, 45 },
	},
	-- Loch Modan
	[1432] = {
		{ name = "Ol' Sooty", level = 20, yards = 180, walks = true, 41, 66, 38, 61 },
		{ level = 19, yards = 180, 70, 21, 72, 26, 77, 17, 68, 31 },
		{ level = 37, yards = 180, 35, 92 },
	},
	-- Westfall
	[1436] = { { level = 16, yards = 130, 43, 75, 41, 79 } },
	-- Redridge Mountains
	[1433] = {
		{ level = 23, yards = 170, 61, 51, 64, 55, 60, 59 },
		{ name = "Dro'zem the Blasphemous", level = 23, yards = 150, rare = true, 28, 8 },
		{ name = "Morganth", level = 26, yards = 120, 76, 50 },
	},
	-- Duskwood
	[1431] = {
		{ name = "Stitches", level = 35, yards = 200, walks = true, 29, 32, 32, 37, 33, 45, 34, 53, 36, 60, 42, 64, 49, 66, 54, 69, 58, 66, 64, 60, 69, 60, 73, 57, 75, 51 },
		{ name = "Mor'Ladim", level = 35, yards = 170, walks = true, 16, 38, 16, 43, 20, 40 },
		{ name = "Eliza", level = 31, yards = 90, 29, 31 },
		{ name = "Stitched Patroller", level = 27, yards = 180, walks = true, 46, 65, 41, 70, 52, 68, 60, 65, 68, 60, 35, 73 },
	},
	-- Wetlands
	[1437] = {
		{ level = 30, yards = 200, 48, 17, 61, 25, 64, 30 },
		{ level = 30, yards = 180, 60, 45, 64, 46, 69, 47, 74, 47 },
		{ level = 58, yards = 200, 80, 47 },
		{ name = "Golm", level = 32, yards = 200, 67, 71 },
		{ name = "Goaz Warder", level = 32, yards = 170, 35, 51 },
	},
	-- Darkshore
	[1439] = {
		{ name = "Lady Sedorax", level = 18, yards = 120, 55, 36 },
		{ name = "Baron Marinous", level = 21, yards = 150, 60, 23 },
		{ level = 21, yards = 150, 32, 92 },
	},
	-- Stonetalon Mountains
	[1442] = {
		{ name = "Besseleth", level = 21, yards = 150, 54, 74 },
		{ name = "Primordial Anomaly", level = 25, yards = 200, 28, 66, 33, 70, 37, 71 },
	},
	-- Ashenvale
	[1440] = {
		{ level = 41, yards = 220, 84, 47, 83, 54, 85, 59, 89, 56 },
		{ level = 25, yards = 150, 15, 11 },
	},
	-- Thousand Needles
	[1441] = {
		{ name = "Rok'Alim the Pounder", level = 30, yards = 200, walks = true, 26, 42, 20, 40, 15, 32, 9, 22, 15, 21, 19, 27, 23, 31, 29, 32, 33, 42, 37, 48 },
		{ level = 39, yards = 180, 35, 43 },
	},
	-- Alterac Mountains
	[1416] = {
		{ level = 39, yards = 180, 39, 50, 39, 41, 36, 53, 41, 52 },
		{ name = "Narillasanz", level = 44, yards = 200, rare = true, 74, 65 },
	},
	-- Arathi Highlands
	[1417] = {
		{ name = "Fozruk", level = 42, yards = 200, walks = true, 65, 29, 65, 42, 57, 51, 50, 60, 40, 61, 32, 58, 26, 48, 21, 39, 27, 34, 29, 45, 38, 50, 47, 54, 54, 46, 61, 37 },
		{ level = 38, yards = 180, 28, 63, 19, 68 },
	},
	-- Desolace
	[1443] = {
		{ name = "Deepstrider Giant", level = 39, yards = 250, walks = true, 30, 9, 32, 23, 43, 39, 53, 21, 66, 32, 67, 54, 60, 72, 57, 49, 48, 31, 36, 32, 24, 47, 42, 69, 38, 79, 24, 84 },
		{ name = "Khan Hratha", level = 42, yards = 150, 30, 52 },
	},
	-- Badlands
	[1418] = { { name = "Anathemus", level = 45, yards = 250, walks = true, rare = true, 26, 73, 32, 66, 37, 57, 46, 51, 53, 53, 53, 64, 51, 74, 43, 72, 35, 64, 27, 58, 19, 60, 13, 68, 13, 77, 21, 79 } },
	-- Stranglethorn Vale
	[1434] = {
		{ level = 43, yards = 200, 50, 30, 47, 26, 53, 27 },
		{ level = 36, yards = 180, 24, 25 },
		{ level = 55, yards = 180, 52, 18 },
		{ name = "King Bangalash", level = 43, yards = 130, 38, 36 },
	},
	-- The Hinterlands, Feralas, Tanaris, Azshara
	[1425] = { { level = 51, yards = 220, 60, 80, 66, 80 } },
	[1444] = { { level = 53, yards = 200, 60, 47, 65, 36, 65, 29 } },
	[1446] = { { level = 44, yards = 180, 38, 24 } },
	[1447] = { { level = 53, yards = 180, 17, 54, 28, 50, 53, 75 } },
	-- Un'Goro Crater
	[1449] = { { name = "Devilsaur", level = 55, yards = 250, walks = true, 35, 24, 36, 37, 33, 41, 61, 27, 71, 28, 65, 35, 40, 54, 41, 63, 74, 35, 72, 50, 63, 59, 48, 58, 61, 67 } },
	-- Winterspring
	[1452] = { { name = "Brumeran", level = 58, yards = 200, walks = true, 58, 62, 62, 60, 55, 57, 54, 47 } },
}

-- The level the easier parts of a map begin at.
local MAP_LEVEL = {
	[1413] = 10, [1421] = 10, [1436] = 10, [1432] = 10, [1439] = 11, [1442] = 15, [1433] = 15, [1440] = 18, [1431] = 18,
	[1437] = 20, [1424] = 20, [1441] = 25, [1416] = 30, [1417] = 30, [1443] = 30, [1434] = 30, [1445] = 35, [1418] = 35,
	[1435] = 35, [1425] = 40, [1444] = 40, [1446] = 40, [1427] = 43, [1419] = 47, [1447] = 47, [1448] = 48, [1428] = 50,
	[1422] = 51, [1449] = 48, [1452] = 53, [1423] = 53, [1430] = 55, [1451] = 55, [2482] = 54,
}

Danger.places, Danger.mapLevels = PLACES, MAP_LEVEL

-- A step that names the creature, or asks for a group, has said it already.
local function stepSaysIt(place)
	local step = ns:GetLiveStep()
	if not step or not step.gotoPoint then
		return false
	end
	if step.group then
		return true
	end
	local text = place.name and table.concat(step.notes or {}, " ") .. " " .. table.concat(step.tips or {}, " ")
	if text and text:find(place.name, 1, true) then
		return true
	end
	local points = step.spots or { step.gotoPoint }
	for i = 1, place.name and #points or 0 do
		for _, name in ipairs(points[i].targets or {}) do
			if name == place.name then
				return true
			end
		end
	end
	return false
end

local function points(place, mapId)
	if not place.points then
		place.points = {}
		for i = 1, #place, 2 do
			place.points[#place.points + 1] = { mapId = mapId, x = place[i], y = place[i + 1] }
		end
	end
	return place.points
end

local function isNear(place, mapId, x, y)
	local list = points(place, mapId)
	local _, px, py = Compat.PlaceWorldPos(mapId, x, y)
	for i = 1, px and #list or 0 do
		local point = list[i]
		if not point.wx then
			local _, wx, wy = Compat.PlaceWorldPos(mapId, point.x, point.y)
			point.wx, point.wy = wx, wy
		end
		local yards = point.wx and math.sqrt((px - point.wx) ^ 2 + (py - point.wy) ^ 2)
		if yards and yards <= place.yards then
			return true
		end
	end
	return false
end

-- Our own routes know best when they send the character here.
local function routeComesHere(mapId)
	local step = ns:GetLiveStep()
	local from, to = step and step.gotoPoint, step and step.destPoint
	return (from and from.mapId == mapId) or (to and to.mapId == mapId) or false
end

-- Everything near right now that is worth a word.
function Danger:Find()
	local near = {}
	if not ns.char or ns.db.showAdvice == false or Compat.OnTaxi() or Compat.IsDead() or Compat.InInstance() then
		return near
	end
	local mapId = Compat.PlayerMap()
	local places, lowest = PLACES[mapId], MAP_LEVEL[mapId]
	if not places and not lowest then
		return near
	end
	local level, once = ns:PlayerLevel(), ns:OneLife()
	if places then
		local x, y = Compat.PlayerMapPos(mapId)
		local below = once and BELOW_ONE_LIFE or BELOW
		for i = 1, x and #places or 0 do
			local place = places[i]
			if place.level >= level - below and isNear(place, mapId, x * 100, y * 100) and not stepSaysIt(place) then
				near[#near + 1] = place
			end
		end
	end
	if #near == 0 and lowest and lowest >= level + (once and MAP_ABOVE_ONE_LIFE or MAP_ABOVE) and not routeComesHere(mapId) then
		self.maps = self.maps or {}
		self.maps[mapId] = self.maps[mapId] or { map = mapId, level = lowest }
		near[1] = self.maps[mapId]
	end
	return near
end

-- Said for a moment at each visit, the hardest first. Staying near keeps it from coming back.
-- One that waits behind a harder one gets its moment after it.
function Danger:Look()
	local now = GetTime()
	local near = self:Find()
	local say
	for i = 1, #near do
		local place = near[i]
		local heard = self.heard[place]
		if not heard or now - heard.near > AGAIN then
			heard = {}
			self.heard[place] = heard
		end
		heard.near = now
		if (not heard.since or now - heard.since < SAY) and (not say or place.level > say.level) then
			say = place
		end
	end
	if say then
		self.heard[say].since = self.heard[say].since or now
	end
	if say ~= self.now then
		self.now = say
		ns:RequestRefresh()
	end
end

local function text(place)
	if place.map then
		return L["Creatures here start at about level %d, and you are %d. Stay on the road."]:format(place.level, ns:PlayerLevel())
	elseif not place.name then
		return L["Careful: elites close by, about level %d."]:format(place.level)
	elseif place.rare then
		return L["Careful: %s can be near here. Elite, level %d."]:format(place.name, place.level)
	elseif place.walks then
		return L["Careful: %s walks around here. Elite, level %d."]:format(place.name, place.level)
	end
	return L["Careful: %s is close. Elite, level %d."]:format(place.name, place.level)
end

function Danger:Need()
	local place = self.now
	if not place or (InCombatLockdown and InCombatLockdown()) then
		return nil
	end
	return {
		id = "danger", about = place.map or place.name or (Compat.PlayerMap() .. "/" .. place.level), card = true, urgent = true,
		icon = "Interface\\Icons\\Ability_Creature_Cursed_02", text = text(place),
	}
end

local ticker = CreateFrame("Frame")
ticker:SetScript("OnUpdate", function(_, elapsed)
	Danger.elapsed = Danger.elapsed + elapsed
	if Danger.elapsed >= LOOK_EVERY then
		Danger.elapsed = 0
		ns.Events.Try(Danger.Look, Danger)
	end
end)
