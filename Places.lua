-- Where somebody stands when the flat map does not say it: upstairs, downstairs, at the top of a tower,
-- in a cave above another one, or on a mountain.
-- For everybody else the player who stands there and finds nobody is told to look on another floor.

local ADDON, ns = ...

ns.Places = {}
local Places = ns.Places
local L = ns.L

-- Seconds beside the place without speaking to anybody.
local LOST = 10

-- The place exactly as a route or a trainer line writes it. Only people whose floor two sources agree on.
local LIST = {
	{ 1411, 49.80, 40.40, "top" }, -- Furl Scornbrow
	{ 1411, 51.95, 43.50, "up" }, -- Gar'Thok
	{ 1411, 51.90, 43.50, "up" }, -- Kaplak
	{ 1413, 51.60, 30.90, "top" }, -- Darsok Swiftdagger
	{ 1413, 62.70, 36.20, "up" }, -- Gazlowe
	{ 1413, 45.30, 28.40, "up" }, -- Regthar Deathgate
	{ 1413, 46.01, 35.74, "above" }, -- Ebru
	{ 1413, 45.99, 35.66, "above" }, -- Nalpak
	{ 1413, 48.18, 32.78, "peak" }, -- Falla Sagewind
	{ 1416, 39.20, 14.40, "up" }, -- Elysa
	{ 1416, 60.00, 43.80, "up" }, -- Gol'dir
	{ 1418, 6.49, 47.20, "top" }, -- Neeka Bloodscar
	{ 1418, 6.50, 47.20, "top" }, -- Neeka Bloodscar
	{ 1418, 2.40, 46.00, "up" }, -- Jarkal Mossmeld
	{ 1418, 2.42, 46.06, "up" }, -- Jarkal Mossmeld
	{ 1419, 67.60, 19.30, "top" }, -- Ambassador Ardalan
	{ 1419, 66.90, 19.50, "up" }, -- Thadius Grimshade
	{ 1420, 61.96, 52.47, "up" }, -- Cain Firesong
	{ 1420, 61.57, 52.19, "up" }, -- Dark Cleric Beryl
	{ 1420, 61.90, 52.70, "up" }, -- Gretchen Dedmar
	{ 1420, 61.75, 52.01, "up" }, -- Marion Call
	{ 1420, 61.59, 52.40, "up" }, -- Rupert Boch
	{ 1421, 43.40, 40.90, "down" }, -- High Executor Hadrec
	{ 1421, 53.40, 12.60, "up" }, -- Quinn Yorick
	{ 1421, 43.30, 41.30, "down" }, -- Sebastian Meloche
	{ 1422, 39.50, 66.80, "up" }, -- Chromie
	{ 1422, 38.40, 54.00, "up" }, -- Janice Felstone
	{ 1426, 28.65, 66.14, "up" }, -- Alamar Grimm
	{ 1426, 47.60, 52.07, "up" }, -- Azar Stronghammer
	{ 1426, 47.50, 52.08, "up" }, -- Magis Sparkmantle
	{ 1429, 44.39, 66.24, "down" }, -- Maximillian Crowe
	{ 1429, 49.50, 41.60, "up" }, -- Brother Neals
	{ 1429, 43.87, 65.94, "up" }, -- Keryn Sylvius
	{ 1429, 43.39, 65.55, "up" }, -- Michelle Belle
	{ 1429, 43.28, 65.72, "up" }, -- Priestess Josetta
	{ 1429, 43.25, 66.19, "up" }, -- Zaldimar Wefhellt
	{ 1432, 23.20, 73.70, "up" }, -- Captain Rugelfuss
	{ 1432, 24.76, 18.40, "up" }, -- Mountaineer Stormpike
	{ 1432, 24.80, 18.40, "up" }, -- Mountaineer Stormpike
	{ 1433, 21.39, 45.35, "up" }, -- Wiley the Black
	{ 1434, 27.20, 76.90, "up" }, -- Baron Revilgaz
	{ 1434, 26.80, 76.80, "up" }, -- Deeg
	{ 1434, 27.17, 77.01, "up" }, -- Fleet Master Seahorn
	{ 1434, 27.20, 77.00, "up" }, -- Fleet Master Seahorn
	{ 1434, 27.00, 77.00, "up" }, -- Kebok
	{ 1434, 26.90, 77.20, "up" }, -- Krazek
	{ 1435, 47.80, 55.00, "up" }, -- Dispatch Commander Ruag
	{ 1435, 47.90, 55.00, "up" }, -- Dispatch Commander Ruag
	{ 1435, 47.90, 55.20, "up" }, -- Helgrum the Swift
	{ 1438, 55.57, 56.95, "top" }, -- Tallonkai Swiftroot
	{ 1438, 59.06, 39.45, "top" }, -- Tenaron Stormgrip
	{ 1438, 55.40, 92.20, "up" }, -- Daryn Lightwind
	{ 1438, 66.26, 58.52, "up" }, -- Gaerolas Talvethren
	{ 1438, 55.60, 59.80, "up" }, -- Innkeeper Keldamyr
	{ 1438, 55.62, 59.79, "up" }, -- Innkeeper Keldamyr
	{ 1438, 59.17, 40.44, "up" }, -- Shanda
	{ 1439, 39.04, 43.55, "up" }, -- Sentinel Elissa Starbreeze
	{ 1439, 36.98, 44.14, "up" }, -- Wizbang Cranktoggle
	{ 1444, 32.40, 43.80, "top" }, -- Quintis Jonespyre
	{ 1444, 32.50, 43.80, "top" }, -- Quintis Jonespyre
	{ 1444, 31.80, 45.20, "up" }, -- Ginro Hearthkindle
	{ 1445, 66.40, 49.30, "top" }, -- Archmage Tervosh
	{ 1445, 66.30, 49.00, "top" }, -- Lady Jaina Proudmoore
	{ 1445, 68.05, 48.11, "up" }, -- Adjutant Tesoran
	{ 1445, 67.90, 48.20, "up" }, -- Captain Garran Vimes
	{ 1445, 68.20, 48.60, "up" }, -- Captain Garran Vimes
	{ 1445, 68.00, 48.70, "up" }, -- Commander Samaul
	{ 1450, 56.20, 30.60, "up" }, -- Dendrite Starblaze
	{ 1450, 56.21, 30.64, "up" }, -- Dendrite Starblaze
	{ 1451, 50.80, 33.70, "top" }, -- Vish Kozus
	{ 1453, 80.06, 69.90, "down" }, -- Doc Mixilpixil
	{ 1453, 66.00, 74.10, "up" }, -- Elling Trias
	{ 1453, 59.25, 37.83, "up" }, -- Gelman Stonehand
	{ 1453, 78.31, 70.74, "up" }, -- Master Mathias Shaw
	{ 1453, 57.20, 48.10, "up" }, -- Royal Factor Bathrilor
	{ 1454, 55.50, 34.10, "up" }, -- Jes'rimon
	{ 1455, 51.50, 26.30, "down" }, -- Golnir Bouldertoe
	{ 1455, 51.96, 14.84, "down" }, -- Hulfdan Blackbeard
	{ 1455, 23.54, 8.30, "up" }, -- Muiredon Battleforge
	{ 1455, 70.77, 90.27, "up" }, -- Muren Stormpike
	{ 1455, 27.63, 12.18, "up" }, -- Tiza Battleforge
	{ 1457, 36.80, 21.70, "down" }, -- Syurna
	{ 1457, 36.99, 21.91, "down" }, -- Syurna
	{ 1457, 34.80, 9.30, "top" }, -- Arch Druid Fandral Staghelm
	{ 1457, 34.80, 9.00, "top" }, -- Arch Druid Fandral Staghelm
	{ 1457, 34.81, 9.26, "top" }, -- Arch Druid Fandral Staghelm
	{ 1457, 41.80, 85.60, "up" }, -- Gracina Spiritmight
	{ 1457, 42.00, 85.80, "up" }, -- Gracina Spiritmight
	{ 1457, 40.30, 8.80, "up" }, -- Jocaste
	{ 1457, 40.38, 8.55, "up" }, -- Jocaste
	{ 1457, 35.20, 8.00, "up" }, -- Mathrengyl Bearwalker
	{ 1457, 35.40, 8.40, "up" }, -- Mathrengyl Bearwalker
	{ 1457, 39.52, 81.20, "up" }, -- Priestess Alathea
	{ 1457, 39.00, 81.20, "up" }, -- Tyrande Whisperwind
	{ 1457, 39.10, 81.60, "up" }, -- Tyrande Whisperwind
}

local HERE = { up = "Here, upstairs", down = "Here, downstairs", top = "Here, at the top", above = "Here, above you", peak = "Here, up the mountain" }
local GO = { up = "Go upstairs.", down = "Go downstairs.", top = "Go up to the top.", above = "Go to the small cave above the entrance.", peak = "Go up the mountain, to the top." }
local PEOPLE = { accept = true, turnin = true, talk = true }

-- One number for each place on a map, since the arrow asks many times a second.
local function spot(x, y)
	return math.floor(x * 100 + 0.5) * 100000 + math.floor(y * 100 + 0.5)
end

local floors = {}
for i = 1, #LIST do
	local mapId, x, y, floor = unpack(LIST[i])
	floors[mapId] = floors[mapId] or {}
	floors[mapId][spot(x, y)] = floor
end
Places.list = LIST

function Places:Floor(point)
	local map = point and point.x and point.y and floors[point.mapId]
	return map and map[spot(point.x, point.y)] or nil
end

-- Somebody to speak to: not a hunt, a corpse, or a point on the way.
local function isPerson(point, step)
	if not point or point.passing or point.flight then
		return false
	end
	if ns.nav then
		return ns.nav.kind ~= "corpse" and ns.nav.kind ~= "spirit"
	end
	return step ~= nil and PEOPLE[step.action] == true
end

-- Called by the arrow at every look: is the player at the place, and for how long already.
function Places:Watch(point, step, near)
	local lost = false
	if not near or not isPerson(point, step) then
		self.at = nil
	else
		local now = GetTime()
		local owner, key = ns.nav or step, spot(point.x, point.y)
		if self.at ~= key or self.map ~= point.mapId then
			self.at, self.map, self.owner, self.since, self.found = key, point.mapId, owner, now, false
		elseif self.owner ~= owner then
			-- More work with somebody who was just found.
			self.owner, self.found = owner, true
		end
		lost = not self.found and now - self.since >= LOST and not self:Floor(point)
	end
	if lost ~= (self.lost or false) then
		self.lost = lost
		ns:RequestRefresh()
	end
end

-- The word under the arrow for a player at the place.
function Places:Here(point, step)
	if isPerson(point, step) then
		local floor = self:Floor(point)
		if floor then
			return L[HERE[floor]]
		end
		if self.lost then
			return L["Above or below?"]
		end
	end
	return L["Here"]
end

-- The line on the card, for a step or for the errand.
function Places:Line(step)
	local point = ns.nav or step and step.gotoPoint
	if not isPerson(point, step) then
		return nil
	end
	local floor = self:Floor(point)
	if floor then
		return L[GO[floor]]
	end
	if self.lost and self.owner == (ns.nav or step) then
		return L["Nobody here? Look upstairs, downstairs, and inside."]
	end
	return nil
end

local function found()
	if Places.at then
		Places.found = true
	end
end
for _, event in ipairs({ "GOSSIP_SHOW", "QUEST_GREETING", "QUEST_DETAIL", "QUEST_PROGRESS", "QUEST_COMPLETE", "MERCHANT_SHOW", "TRAINER_SHOW", "TAXIMAP_OPENED" }) do
	ns.Events:On(event, found)
end
