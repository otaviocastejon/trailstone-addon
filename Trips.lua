-- The quick way to an errand or to the next step: on foot, by a flight this character has, or with the hearthstone.

local ADDON, ns = ...

ns.Trips = {}
local Trips = ns.Trips
local Compat = ns.Compat
local L = ns.L

-- Yards per second on foot and in the air, and the seconds lost around a flight and a hearthstone.
local RUN = 7
local RIDE = 10
local AIR = 28
local BOARDING = 15
local HEARTH = 25
-- A flight must save this much. The hearthstone rests for an hour, so it must save more.
local WORTH_FLIGHT = 45
local WORTH_HEARTH = 120
-- On a route the player may meet other work along the road, so both must save more there.
local ROUTE_FLIGHT = 90
local ROUTE_HEARTH = 300
-- A route that uses the hearthstone itself this many steps ahead keeps it.
local HEARTH_AHEAD = 40
-- A flight master this close is worth a question when it is not known which paths there are.
local ASK_NEAR = 300
local KEEP_SECONDS = 2

-- Cities name the hearthstone after the quarter with the inn.
local QUARTERS = {
	["valley of strength"] = "Orgrimmar", ["trade district"] = "Stormwind", ["stormwind city"] = "Stormwind",
	["the commons"] = "Ironforge", ["the trade quarter"] = "Undercity", ["trade quarter"] = "Undercity",
	["craftsmen's terrace"] = "Darnassus", ["lower rise"] = "Thunder Bluff",
}

-- Ships, zeppelins, and the tram, one line for each pair: where to board and where that one lands.
-- Seconds are the usual wait and the ride.
local SHIPS = {
	{ kind = "zeppelin", side = "Horde", seconds = 240, a = { name = "Undercity", map = 1458, mapId = 1420, x = 60.70, y = 58.90 }, b = { name = "Orgrimmar", map = 1454, mapId = 1411, x = 50.80, y = 13.50 } },
	{ kind = "zeppelin", side = "Horde", seconds = 240, a = { name = "Undercity", map = 1458, mapId = 1420, x = 61.78, y = 59.18 }, b = { name = "Grom'gol", mapId = 1434, x = 31.54, y = 29.36 } },
	{ kind = "zeppelin", side = "Horde", seconds = 240, a = { name = "Orgrimmar", map = 1454, mapId = 1411, x = 50.70, y = 12.90 }, b = { name = "Grom'gol", mapId = 1434, x = 31.40, y = 29.90 } },
	{ kind = "boat", seconds = 240, a = { name = "Ratchet", mapId = 1413, x = 63.70, y = 38.60 }, b = { name = "Booty Bay", mapId = 1434, x = 26.10, y = 73.35 } },
	{ kind = "boat", side = "Alliance", seconds = 240, a = { name = "Auberdine", mapId = 1439, x = 32.30, y = 44.10 }, b = { name = "Menethil Harbor", mapId = 1437, x = 4.50, y = 56.70 } },
	{ kind = "boat", side = "Alliance", seconds = 240, a = { name = "Theramore Isle", mapId = 1445, x = 71.70, y = 56.70 }, b = { name = "Menethil Harbor", mapId = 1437, x = 4.70, y = 63.80 } },
	{ kind = "boat", side = "Alliance", seconds = 200, a = { name = "Auberdine", mapId = 1439, x = 33.20, y = 40.10 }, b = { name = "Rut'theran Village", mapId = 1438, x = 54.90, y = 96.80 } },
	{ kind = "tram", side = "Alliance", seconds = 120, a = { name = "Stormwind", map = 1453, mapId = 1453, x = 69.60, y = 30.30 }, b = { name = "Ironforge", map = 1455, mapId = 1455, x = 76.40, y = 51.10 } },
}
-- A crossing on the same land must save this much over the road.
local WORTH_SHIP = 120
local SHIPS_KEEP = 60

-- Teldrassil lies on the map of Kalimdor, but nobody walks there.
local function land(continent, x, y)
	return continent == 1 and x > 8500 and y > -1277 and y < 3815 and "teldrassil" or continent
end

local function plain(name)
	return name:lower():gsub("^the ", "")
end

-- Where the hearthstone leads: the spot noted when it was set, or the inn of that name.
function Trips:Home()
	local bound = Compat.HearthTown()
	if not bound then
		return nil
	end
	local noted = ns.char.home
	if noted and noted.town == bound then
		return noted
	end
	local town = QUARTERS[bound:lower()] or bound
	local inn = ns.Trainers:Inn(function(entry) return plain(entry.town) == plain(town) end)
	return inn and { town = bound, mapId = inn.mapId, x = inn.x, y = inn.y } or nil
end

local function away(x1, y1, x2, y2)
	return math.sqrt((x1 - x2) ^ 2 + (y1 - y2) ^ 2)
end

-- The nearest flight master this character has a path to, or may have one to.
local function station(continent, x, y, maybe)
	local best, bestAway
	local nodes = ns.Flights:Nodes()
	for i = 1, #nodes do
		local knows = ns.Flights:KnowsNode(nodes[i])
		if knows or (maybe and knows == nil) then
			local c, nx, ny = Compat.PlaceWorldPos(nodes[i].mapId, nodes[i].x, nodes[i].y)
			local yards = c == continent and nx and away(x, y, nx, ny)
			if yards and (not bestAway or yards < bestAway) then
				best, bestAway = nodes[i], yards
			end
		end
	end
	return best, bestAway
end

-- On foot and in the air between two flight masters.
local function airSeconds(from, to, onFoot, pace)
	local _, fx, fy = Compat.PlaceWorldPos(from.mapId, from.x, from.y)
	local _, gx, gy = Compat.PlaceWorldPos(to.mapId, to.x, to.y)
	return onFoot / pace + BOARDING + (ns.Flights:Seconds(from, to) or away(fx, fy, gx, gy) / AIR)
end

-- Over land from one place to another on the same continent.
local function travel(continent, x, y, target, worth)
	local pace = ns.Riding:Known() and RIDE or RUN
	local c, tx, ty = Compat.PlaceWorldPos(target.mapId, target.x, target.y)
	if not tx or c ~= continent then
		return nil
	end
	local plan = land(c, tx, ty) == land(continent, x, y) and { kind = "walk", seconds = away(x, y, tx, ty) / pace } or nil
	local from, toFrom = station(continent, x, y)
	local to, toTarget = station(continent, tx, ty)
	if from and from ~= to and (plan or land(c, tx, ty) == land(ns.Flights:World(to))) and land(continent, x, y) == land(ns.Flights:World(from)) then
		local seconds = airSeconds(from, to, toFrom + toTarget, pace)
		if not plan or seconds + worth < plan.seconds then
			plan = { kind = "fly", seconds = seconds, from = from, to = to }
		end
	end
	return plan
end

-- Seconds from one place to another, on foot or by a flight this character has. Nil over the sea.
function Trips:Seconds(from, to)
	local continent, x, y = Compat.PlaceWorldPos(from.mapId, from.x, from.y)
	local plan = x and travel(continent, x, y, to, ROUTE_FLIGHT)
	return plan and plan.seconds
end

-- Every crossing of this side, in both directions, with the seconds from each landing to the next dock.
-- Flights learned meanwhile count after a minute.
local function ships()
	local time, side = GetTime(), Compat.Call(UnitFactionGroup, "player")
	local list = Trips.ships
	if list and list.side == side and time - list.time < SHIPS_KEEP then
		return list
	end
	list = { side = side, time = time }
	for i = 1, #SHIPS do
		local ship = SHIPS[i]
		if not ship.side or ship.side == side then
			list[#list + 1] = { ship = ship, from = ship.a, to = ship.b, onward = {} }
			list[#list + 1] = { ship = ship, from = ship.b, to = ship.a, onward = {} }
		end
	end
	for i = 1, #list do
		local continent, x, y = Compat.PlaceWorldPos(list[i].to.mapId, list[i].to.x, list[i].to.y)
		for j = 1, x and #list or 0 do
			local leg = list[j].ship ~= list[i].ship and travel(continent, x, y, list[j].from, WORTH_FLIGHT)
			list[i].onward[j] = leg and leg.seconds or nil
		end
	end
	Trips.ships = list
	return list
end

-- The quickest way over the water: the leg to the first dock, and the ship to take there.
local function sail(continent, x, y, target, worth)
	local list = ships()
	local left = {}
	for i = 1, #list do
		local to = list[i].to
		local c, tx, ty = Compat.PlaceWorldPos(to.mapId, to.x, to.y)
		local leg = tx and travel(c, tx, ty, target, WORTH_FLIGHT)
		left[i] = leg and leg.seconds or math.huge
	end
	-- Two more ships at most: Stormwind, Ironforge, Menethil, Auberdine, Darnassus.
	for _ = 1, 3 do
		for i = 1, #list do
			for j, seconds in pairs(list[i].onward) do
				left[i] = math.min(left[i], seconds + list[j].ship.seconds + left[j])
			end
		end
	end
	local best
	for i = 1, #list do
		local leg = left[i] < math.huge and travel(continent, x, y, list[i].from, worth)
		local seconds = leg and leg.seconds + list[i].ship.seconds + left[i]
		if seconds and (not best or seconds < best.seconds) then
			best = { kind = "ship", seconds = seconds, ship = list[i], leg = leg, target = target }
		end
	end
	return best
end

-- By land, or over the water when there is no other way or it is much quicker.
-- roads: a written route names its own ships, so it is only helped when the player stands across the sea.
local function route(continent, x, y, target, worth, roads)
	local plan = travel(continent, x, y, target, worth)
	if plan and roads then
		return plan
	end
	local over = sail(continent, x, y, target, worth)
	if over and (not plan or over.seconds + WORTH_SHIP < plan.seconds) then
		return over
	end
	return plan
end

-- The way is on foot only because nobody told which paths there are: the flight master close by knows.
local function ask(plan, continent, x, y, target, worth)
	local from, toFrom = station(continent, x, y, true)
	if not from or toFrom > ASK_NEAR or ns.Flights:HasSpoken(from) then
		return plan
	end
	local _, tx, ty = Compat.PlaceWorldPos(target.mapId, target.x, target.y)
	local to, toTarget = station(continent, tx, ty, true)
	if not to or to == from then
		return plan
	end
	local pace = ns.Riding:Known() and RIDE or RUN
	if airSeconds(from, to, toFrom + toTarget, pace) + worth >= plan.seconds then
		return plan
	end
	return { kind = "ask", seconds = plan.seconds, from = from, to = to }
end

local function here()
	local mapId = Compat.PlayerMap()
	local x, y = Compat.PlayerMapPos(mapId)
	if not x then
		return nil
	end
	return Compat.WorldPos(mapId, x * 100, y * 100)
end

-- The way from where the player stands. nil when no way is known.
function Trips:Plan(target, onRoute, keepStone, roads)
	local worth = onRoute and ROUTE_FLIGHT or WORTH_FLIGHT
	local continent, x, y = here()
	if not x then
		return nil
	end
	local plan = route(continent, x, y, target, worth, roads)
	if plan and plan.kind == "ship" and plan.leg.kind == "walk" and not Compat.OnTaxi() then
		plan.leg = ask(plan.leg, continent, x, y, plan.ship.from, worth)
	elseif plan and plan.kind == "walk" and not Compat.OnTaxi() then
		plan = ask(plan, continent, x, y, target, worth)
	end
	if keepStone or Compat.OnTaxi() or not Compat.HearthReady() then
		return plan
	end
	local home = self:Home()
	local c, hx, hy
	if home then
		c, hx, hy = Compat.PlaceWorldPos(home.mapId, home.x, home.y)
	end
	local after = hx and route(c, hx, hy, target, worth, roads)
	if after and (not plan or after.seconds + HEARTH + (onRoute and ROUTE_HEARTH or WORTH_HEARTH) < plan.seconds) then
		return { kind = "hearth", seconds = after.seconds + HEARTH, home = home, after = after }
	end
	return plan
end

-- How far a place is when several would do: one on this side of the water always comes first.
function Trips:Cost(target, yards)
	local plan = self:Plan(target)
	if not plan then
		return 100000 + yards
	end
	local over = plan.kind == "ship" or plan.after and plan.after.kind == "ship"
	return plan.seconds + (over and 50000 or 0)
end

-- The place a route step leads to, when the way there is left to the player.
local function stepPlace(step)
	if not step then
		return nil
	end
	if not ns:IsTravelStep(step) then
		return ns:StepPoint(step)
	end
	if step.action == "fly" then
		-- With the path the step is the way itself. Without it the tip may already tell the road.
		return not step.nopath and ns.Flights:Knows(step.destPoint) == false and step.destPoint or nil
	end
	local origin = step.gotoPoint
	return origin and step.action ~= "hearth" and ns:GetTravelWaypoint(step) == origin and origin or nil
end

local function stoneIsWanted(step, guide)
	for i = step.index + 1, math.min(#guide.steps, step.index + HEARTH_AHEAD) do
		if guide.steps[i].action == "hearth" and ns:IsStepVisible(guide.steps[i]) then
			return true
		end
	end
	return false
end

-- Asked many times a second by the arrow, so the answer is kept for a moment.
function Trips:Current()
	local nav, step, guide = ns.nav, nil, nil
	local place = nav
	if nav then
		if nav.kind == "corpse" or nav.kind == "spirit" or nav.kind == "flight" then
			return nil
		end
	else
		if ns.Reminders:IsOff("trips") or Compat.InInstance() then
			return nil
		end
		step, guide = ns:GetLiveStep()
		place = stepPlace(step)
	end
	if not place then
		return nil
	end
	local time = GetTime()
	local last = self.last
	if last and last.place == place and time - last.time < KEEP_SECONDS then
		return last.plan
	end
	local plan = self:Plan(place, step ~= nil, step and stoneIsWanted(step, guide), step ~= nil and not guide.dungeon)
	local text = self:Say(plan)
	local changed = last and last.place == place and last.text ~= text
	self.last = { place = place, time = time, plan = plan, text = text }
	if changed then
		ns:RequestRefresh()
	end
	return plan
end

-- The words for a step, when it is the one the arrow leads to and there is a quicker way than the road.
function Trips:Way(step)
	if ns.nav or step ~= ns:GetLiveStep() then
		return nil
	end
	return self:Say(self:Current())
end

-- The flight master to go to first, or nil when the arrow leads to the place itself.
function Trips:Point()
	local plan = self:Current()
	if not plan or Compat.OnTaxi() then
		return nil
	end
	if plan.kind == "ship" then
		local dock = plan.ship.from
		if plan.leg.kind ~= "fly" and plan.leg.kind ~= "ask" then
			return dock
		end
		plan = plan.leg
	end
	if plan.kind ~= "fly" and plan.kind ~= "ask" then
		return nil
	end
	if not plan.point then
		local point = ns.Flights:OnPlayerMap(plan.from)
		plan.point = { mapId = point.mapId, x = point.x, y = point.y, flight = true }
	end
	return plan.point
end

local function portName(port)
	return port.map and Compat.MapName(port.map) or port.name
end

function Trips:Say(plan)
	if not plan or Compat.OnTaxi() then
		return nil
	end
	local name = function(node) return ns.Flights:Name(node) end
	if plan.kind == "fly" then
		return L["Fly from %s to %s."]:format(name(plan.from), name(plan.to))
	end
	if plan.kind == "ask" then
		return L["Ask the flight master of %s for a flight to %s."]:format(name(plan.from), name(plan.to))
	end
	if plan.kind == "ship" then
		local from, to, kind = plan.ship.from, plan.ship.to, plan.ship.ship.kind
		local text = (kind == "zeppelin" and L["Take the zeppelin from %s to %s."] or kind == "tram" and L["Take the Deeprun Tram from %s to %s."] or L["Take the boat from %s to %s."]):format(portName(from), portName(to))
		if plan.leg.kind ~= "walk" then
			return self:Say(plan.leg) .. " " .. text
		end
		local there = plan.target.mapId
		local name = there ~= to.mapId and there ~= to.map and Compat.MapName(there)
		return name and text .. " " .. L["Then go on to %s."]:format(name) or text
	end
	if plan.kind == "hearth" then
		if plan.after.kind == "fly" then
			return L["Use your hearthstone to %s, then fly to %s."]:format(plan.home.town, name(plan.after.to))
		end
		return L["Use your hearthstone to %s."]:format(plan.home.town)
	end
	return nil
end

ns.Events:On("HEARTHSTONE_BOUND", function()
	local mapId = Compat.PlayerMap()
	local x, y = Compat.PlayerMapPos(mapId)
	local town = Compat.HearthTown()
	if x and town and ns.char then
		ns.char.home = { town = town, mapId = mapId, x = x * 100, y = y * 100 }
		if ns.nav and ns.nav.kind == "inn" then
			ns:ClearTrainerNav()
		end
		ns:RequestRefresh()
	end
end)
