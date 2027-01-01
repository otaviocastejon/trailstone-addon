-- The flight paths this character has, learned at each flight master, and what a flight step means without one.
-- The game lists every flight master as found, so only a flight master's own map is believed.

local ADDON, ns = ...

ns.Flights = {}
local Flights = ns.Flights
local Compat = ns.Compat
local L = ns.L

local CONTINENTS = { 1414, 1415 }
-- A written flight point and the game's own point for the same flight master are this close, in yards.
local SAME = 250
-- An unlearned flight master this close is worth a line.
local CLOSE = 150
-- A flight is worth walking back for only when it saves more than half of the way.
local FAR = 600
local HAVE = { CURRENT = true, REACHABLE = true }
local KEEP_SECONDS = 2
local ASK_AGAIN = 30
local NONE = { byId = {} }
-- The path each race begins with, by the game's own number. The game never announces that one.
local FIRST = { human = 2, dwarf = 6, gnome = 6, nightelf = 27, orc = 23, troll = 23, scourge = 11, tauren = 22 }

local function world(point)
	return Compat.PlaceWorldPos(point.mapId, point.x, point.y)
end

local function yards(a, b)
	local c1, x1, y1 = world(a)
	local c2, x2, y2 = world(b)
	if not x1 or not x2 or c1 ~= c2 then
		return nil
	end
	return math.sqrt((x1 - x2) ^ 2 + (y1 - y2) ^ 2)
end

function Flights:World(node)
	return world(node)
end

-- Every flight master for this character's side, on both continents. The game is asked until it answers.
function Flights:Nodes()
	if self.nodes then
		return self.nodes
	end
	local time = GetTime()
	if self.asked and time - self.asked < ASK_AGAIN then
		return NONE
	end
	self.asked = time
	local nodes = { byId = {} }
	for i = 1, #CONTINENTS do
		local list = Compat.TaxiNodes(CONTINENTS[i])
		for n = 1, #list do
			local node = list[n]
			if not nodes.byId[node.id] then
				nodes.byId[node.id] = node
				nodes[#nodes + 1] = node
			end
		end
	end
	if #nodes > 0 then
		self.nodes = nodes
	end
	return nodes
end

-- The flight master that stands at a written place.
function Flights:At(point)
	if not point then
		return nil
	end
	local nodes = self:Nodes()
	if #nodes == 0 then
		return nil
	end
	self.at = self.at or {}
	local found = self.at[point]
	if found == nil then
		found = false
		local best = SAME
		for i = 1, #nodes do
			local away = yards(nodes[i], point)
			if away and away <= best then
				best, found = away, nodes[i]
			end
		end
		self.at[point] = found
	end
	return found or nil
end

local function record()
	ns.char.flights = ns.char.flights or { known = {}, seen = {} }
	return ns.char.flights
end

-- true or false once a flight master on that continent has shown the map, nil before that.
function Flights:KnowsNode(node)
	if not node or not ns.char then
		return nil
	end
	local saved = record()
	if saved.known[node.id] ~= nil then
		return saved.known[node.id]
	end
	if node.id == FIRST[Compat.PlayerRace() or ""] then
		return true
	end
	local continent = world(node)
	if continent and saved.seen[continent] then
		return false
	end
	return nil
end

function Flights:Knows(point)
	return self:KnowsNode(self:At(point))
end

-- "Darkshire, Duskwood" is Darkshire.
function Flights:Name(node)
	return node.name:match("^(.-),") or node.name
end

local function playerPoint()
	local mapId = Compat.PlayerMap()
	local x, y = Compat.PlayerMapPos(mapId)
	if not x then
		return nil
	end
	return { mapId = mapId, x = math.floor(x * 10000 + 0.5) / 100, y = math.floor(y * 10000 + 0.5) / 100 }
end

-- The flight master nearest to the player, and how far.
function Flights:Nearest(wanted, except)
	local here = playerPoint()
	if not here then
		return nil
	end
	local continent, x, y = Compat.WorldPos(here.mapId, here.x, here.y)
	local best, bestAway
	local nodes = self:Nodes()
	for i = 1, #nodes do
		local node = nodes[i]
		local c, nx, ny = world(node)
		if x and nx and c == continent and node ~= except and self:KnowsNode(node) == wanted then
			local away = math.sqrt((x - nx) ^ 2 + (y - ny) ^ 2)
			if not bestAway or away < bestAway then
				best, bestAway = node, away
			end
		end
	end
	return best, bestAway
end

-- Pins are drawn on the map the player looks at, so the place is given there when it fits.
function Flights:OnPlayerMap(node)
	local continent, wx, wy = world(node)
	local mapId = Compat.PlayerMap()
	local x, y = Compat.MapPosFromWorld(continent, wx, wy, mapId)
	if x and x >= 0 and x <= 1 and y >= 0 and y <= 1 then
		return { mapId = mapId, x = math.floor(x * 10000 + 0.5) / 100, y = math.floor(y * 10000 + 0.5) / 100 }
	end
	return node
end

-- Where to go for a flight step: the road when the path is missing, the closest flight master when the step names none.
function Flights:Waypoint(step)
	local target = step.destPoint
	local node = self:At(target)
	local knows = self:KnowsNode(node)
	if knows == false then
		return target
	end
	if not knows or (step.gotoPoint and self:At(step.gotoPoint) ~= node) then
		return nil
	end
	-- The arrow asks many times a second.
	local time = GetTime()
	local last = self.last
	if last and last.step == step and time - last.time < KEEP_SECONDS then
		return last.point
	end
	local from, away = self:Nearest(true, node)
	local whole = ns.Arrow:GetDistance(target)
	local point = target
	if from and (not whole or (whole > FAR and away < whole / 2)) then
		point = self:OnPlayerMap(from)
	end
	self.last = { step = step, time = time, point = point }
	return point
end

-- What to say on a flight step when the path is missing.
function Flights:Notice(step)
	if step.action ~= "fly" then
		return nil
	end
	local node = self:At(step.destPoint)
	if self:KnowsNode(node) ~= false then
		return nil
	end
	local name = self:Name(node)
	if step.nopath and step.tips[1] then
		return L["You do not have the path to %s yet. %s"]:format(name, ns:Say(step.tips[1]))
	end
	return L["You do not have the path to %s yet. Go by road, and speak with the flight master there."]:format(name)
end

-- A flight master whose map was open since the game started has nothing more to tell.
function Flights:HasSpoken(node)
	return self.spoken and self.spoken[node.id] or false
end

function Flights:NoteSpoken()
	local here = playerPoint()
	local nodes = self:Nodes()
	for i = 1, here and #nodes or 0 do
		local away = yards(here, nodes[i])
		if away and away <= SAME then
			self.spoken = self.spoken or {}
			self.spoken[nodes[i].id] = true
		end
	end
end

-- The line for a flight master close by who has not been spoken to.
function Flights:Need(step)
	if Compat.OnTaxi() then
		return nil
	end
	local node, away = self:Nearest(false)
	local text = L["The flight master of %s is close by. Learn the path."]
	if not node or away > CLOSE then
		-- An addon that came later than the character has not seen which paths there are.
		node, away = self:Nearest(nil)
		text = L["Speak with the flight master of %s once, to use the flights you have."]
		if node and self:HasSpoken(node) then
			return nil
		end
	end
	if not node or away > CLOSE or (step and self:At(step.destPoint or step.gotoPoint) == node) then
		return nil
	end
	return {
		id = "flight", card = true, icon = "Interface\\Icons\\Ability_Mount_Wyvern_01",
		text = text:format(self:Name(node)),
		action = "flight", target = node.id,
	}
end

function Flights:Go(id)
	local node = self:Nodes().byId[id]
	if not node then
		return
	end
	local point = self:OnPlayerMap(node)
	ns.nav = { kind = "flight", name = self:Name(node), town = "", node = id, mapId = point.mapId, x = point.x, y = point.y }
	ns:Refresh()
end

function Flights:Learn(node, known)
	record().known[node.id] = known
	if known and ns.nav and ns.nav.kind == "flight" and ns.nav.node == node.id then
		ns:ClearTrainerNav()
	end
end

-- A flight master shows the map: the one list to believe.
function Flights:Read()
	local rows = Compat.TaxiMap()
	local here = playerPoint()
	local continent = here and Compat.WorldPos(here.mapId, here.x, here.y)
	if #rows == 0 or not continent or not ns.char then
		return
	end
	local kinds = {}
	for i = 1, #rows do
		if HAVE[rows[i].kind] or not kinds[rows[i].name] then
			kinds[rows[i].name] = rows[i].kind
		end
	end
	local nodes = self:Nodes()
	local matched = false
	for i = 1, #nodes do
		if world(nodes[i]) == continent and HAVE[kinds[nodes[i].name]] then
			matched = true
		end
	end
	-- Names that match nothing say nothing about the rest.
	if not matched then
		return
	end
	for i = 1, #nodes do
		local node = nodes[i]
		if world(node) == continent then
			local kind = kinds[node.name]
			if HAVE[kind] then
				self:Learn(node, true)
			elseif kind == nil or kind == "DISTANT" then
				self:Learn(node, false)
			else
				record().known[node.id] = nil
			end
		end
	end
	record().seen[continent] = true
	self.last = nil
	ns:RequestRefresh()
end

-- "New flight path discovered": it is the one the player stands at.
function Flights:Discovered()
	local missing, missingAway = self:Nearest(false)
	local unknown, unknownAway = self:Nearest(nil)
	if not missing or (unknown and unknownAway < missingAway) then
		missing, missingAway = unknown, unknownAway
	end
	if missing and missingAway <= SAME then
		self:Learn(missing, true)
		self.last = nil
		ns:RequestRefresh()
	end
end

-- The flight of now. Its time is noted at the landing, for every character, and the next time the card counts down.
local AIR = 28
local BOARD = 20
local flight
local clock = CreateFrame("Frame")
clock:Hide()

local function timesKey(from, to)
	return from.id .. ">" .. to.id
end

-- Seconds in the air between two flight masters, once flown. The way back takes about as long.
function Flights:Seconds(from, to)
	local times = ns.db and ns.db.flightTimes
	if not times then
		return nil
	end
	local there = times[timesKey(from, to)]
	return there or times[timesKey(to, from)], there == nil
end

function Flights:Depart(index)
	local name = Compat.TaxiName(index)
	local here = playerPoint()
	local continent = here and Compat.WorldPos(here.mapId, here.x, here.y)
	if not name or not continent then
		return
	end
	local from, to, best
	local nodes = self:Nodes()
	for i = 1, #nodes do
		local node = nodes[i]
		local away = yards(here, node)
		if away and away <= SAME and (not best or away < best) then
			from, best = node, away
		end
		if node.name == name and world(node) == continent then
			to = node
		end
	end
	flight = from and to and from ~= to and { from = from, to = to, asked = GetTime() } or nil
	clock:SetShown(flight ~= nil)
end

local function clockText(seconds)
	return ("%d:%02d"):format(math.floor(seconds / 60), seconds % 60)
end

function Flights:LandingText()
	if not flight or not flight.start then
		return nil
	end
	local name = self:Name(flight.to)
	local seconds, guess = self:Seconds(flight.from, flight.to)
	if not seconds then
		local straight = yards(flight.from, flight.to)
		seconds, guess = straight and straight / AIR, true
	end
	local left = seconds and seconds - (GetTime() - flight.start)
	if not left or left < 1 then
		return L["Landing in %s soon."]:format(name)
	elseif guess then
		return L["Landing in %s in about %d min."]:format(name, math.max(1, math.ceil(left / 60)))
	end
	return L["Landing in %s in %s."]:format(name, clockText(math.floor(left + 0.5)))
end

function Flights:LandingNeed()
	local text = self:LandingText()
	if text then
		return { id = "landing", about = "", card = true, quiet = true, icon = "Interface\\Icons\\Ability_Mount_Wyvern_01", text = text, key = "landing" .. flight.to.id }
	end
end

-- Only a flight that ends at its goal says how long it takes.
function Flights:Watch()
	if not flight then
		clock:Hide()
		return
	end
	local now = GetTime()
	if Compat.OnTaxi() then
		if not flight.start then
			flight.start = now
			-- Hidden for one flight only.
			ns.Reminders:Again("landing")
			ns:RequestRefresh()
		end
		ns.Card:SetTimeText(self:LandingText(), "landing")
	elseif flight.start then
		local done = flight
		flight = nil
		clock:Hide()
		local here = playerPoint()
		local away = here and yards(here, done.to)
		if away and away <= SAME and now - done.start > 5 then
			ns.db.flightTimes = ns.db.flightTimes or {}
			ns.db.flightTimes[timesKey(done.from, done.to)] = math.floor(now - done.start + 0.5)
		end
		ns:RequestRefresh()
	elseif now - flight.asked > BOARD then
		flight = nil
		clock:Hide()
	end
end

local waited = 0
clock:SetScript("OnUpdate", function(_, elapsed)
	waited = waited + elapsed
	if waited >= 1 then
		waited = 0
		ns.Events.Try(Flights.Watch, Flights)
	end
end)
if hooksecurefunc and TakeTaxiNode then
	hooksecurefunc("TakeTaxiNode", function(index)
		ns.Events.Try(Flights.Depart, Flights, index)
	end)
end

-- /trailstone flights
function Flights:Print()
	local have, missing = {}, {}
	local nodes = self:Nodes()
	for i = 1, #nodes do
		local knows = self:KnowsNode(nodes[i])
		if knows then
			have[#have + 1] = self:Name(nodes[i])
		elseif knows == false then
			missing[#missing + 1] = self:Name(nodes[i])
		end
	end
	if #have == 0 then
		ns:Print(L["No flight paths noted yet. Speak with any flight master once."])
		return
	end
	table.sort(have)
	table.sort(missing)
	ns:Print(L["Flight paths you have: %s."]:format(table.concat(have, ", ")))
	if #missing > 0 then
		ns:Print(L["Not learned yet: %d."]:format(#missing))
	end
end

ns.Events:On("TAXIMAP_OPENED", function()
	Flights:NoteSpoken()
	Flights:Read()
	-- The errand was to speak with this one, whatever the map said.
	if ns.nav and ns.nav.kind == "flight" and Flights.spoken and Flights.spoken[ns.nav.node] then
		ns:ClearTrainerNav()
	end
end)
ns.Events:On("UI_INFO_MESSAGE", function(_, _, message)
	if type(message) == "string" and not Compat.IsSecret(message) and message == ERR_NEWTAXIPATH then
		Flights:Discovered()
	end
end)
