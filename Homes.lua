-- Which inn to set the hearthstone at: the one that saves the most time on what is left of the route.

local ADDON, ns = ...

ns.Homes = {}
local Homes = ns.Homes
local Compat = ns.Compat
local L = ns.L

-- The stone rests for an hour, so a few uses are as far ahead as it pays to look.
local REST = 3600
local AHEAD = 6000
-- Over the sea without a boat on the route: the way to the dock, the wait, and the crossing.
local SEA = 420
-- So many steps of the next map count too: the way there is often the longest.
local NEXT_STEPS = 40
-- Seconds at a stop: a hunt, and a word with somebody.
local HUNT, TALK = 240, 15
-- What a use costs, and what it must save. Trips.lua only offers the stone on a route for as much.
local CAST = 25
local WORTH = 300
-- An inn this much worse than the best one is still good enough when the player stands in it.
local CLOSE = 120
-- Standing at the inn, in yards.
local NEAR = 60
local SECONDS = 30

-- The places the route still leads to, one for each stop, with the time spent there.
function Homes:Stops()
	local guide = ns:GetLiveGuide()
	local index, plan = ns:GetPlanIndex()
	if not guide or not index or guide ~= ns:GetCurrentGuide() or guide.dungeon or guide.class then
		return nil
	end
	local stops, last = {}, nil
	local function add(step, route, stop)
		local point = step.destPoint or step.gotoPoint
		if not point or ns:IsStepCompleteForSync(step, route, step.index) then
			return
		end
		if stop ~= last then
			last = stop
			stops[#stops + 1] = { point = point, stay = 0, written = ns:IsTravelStep(step) }
		end
		local at = stops[#stops]
		at.stay = at.stay + ((step.action == "kill" or step.action == "collect") and HUNT or TALK)
	end
	for i = index, #plan do
		add(guide.steps[plan[i].step.index], guide, plan[i].stop)
	end
	stops.own = #stops
	local after = ns.guidesById[ns:GuideNextId(guide)]
	if after and ns:IsGuideVisible(after) then
		local steps = ns:EnsureParsed(after).steps
		for i = 1, math.min(#steps, NEXT_STEPS) do
			if ns:IsStepVisible(steps[i]) then
				local point = steps[i].destPoint or steps[i].gotoPoint
				add(steps[i], after, point and point.mapId .. " " .. point.x .. " " .. point.y)
			end
		end
	end
	return stops
end

-- When each stop is left, and how long the way to the next one takes without the stone.
local function legs(stops)
	local list, time = {}, 0
	for i = 1, #stops - 1 do
		time = time + stops[i].stay
		if time > AHEAD then
			break
		end
		local to = stops[i + 1]
		if not to.written then
			local seconds = ns.Trips:Seconds(stops[i].point, to.point) or SEA
			list[#list + 1] = { time = time, seconds = seconds, to = to.point }
			time = time + seconds
		end
	end
	return list
end

-- Seconds the stone saves with this home: the best uses that lie an hour apart.
function Homes:Saves(home, ways)
	local best = {}
	local most = 0
	for i = 1, #ways do
		local way = ways[i]
		local back = way.seconds > WORTH and ns.Trips:Seconds(home, way.to)
		local gain = back and way.seconds - back - CAST or 0
		if gain >= WORTH then
			local before = 0
			for j = 1, i - 1 do
				if best[j] and ways[j].time + REST <= way.time and best[j] > before then
					before = best[j]
				end
			end
			best[i] = before + gain
			most = math.max(most, best[i])
		end
	end
	return most
end

local function sameSpot(a, b)
	return a and b and a.mapId == b.mapId and math.abs(a.x - b.x) < 3 and math.abs(a.y - b.y) < 3
end

-- The best inn on the maps of the route, what it saves more than the home of now, and the same for every other inn.
function Homes:Best()
	local guide, generation, home = ns:GetLiveGuide(), ns.Quest.generation, ns.Trips:Home()
	local time, spot = GetTime(), home and home.mapId .. ":" .. home.x or "none"
	local kept = self.kept
	if kept and kept.guide == guide and kept.generation == generation and kept.spot == spot and time - kept.time < SECONDS then
		return kept.best, kept
	end
	local answer = { guide = guide, generation = generation, spot = spot, time = time, saves = {} }
	self.kept = answer
	local stops = self:Stops()
	if not stops or stops.own < 2 then
		return nil, answer
	end
	local maps = {}
	for i = 1, stops.own do
		maps[stops[i].point.mapId] = true
	end
	local ways = legs(stops)
	answer.now = home and self:Saves(home, ways) or 0
	ns.Trainers:Inns(function(inn)
		if maps[inn.mapId] then
			local saves = self:Saves(inn, ways)
			answer.saves[inn] = saves
			if saves > 0 and (not answer.best or saves > answer.saves[answer.best]) then
				answer.best = inn
			end
		end
	end)
	if answer.best and (sameSpot(answer.best, home) or answer.saves[answer.best] - answer.now < WORTH) then
		answer.best = nil
	end
	return answer.best, answer
end

local function minutes(seconds)
	return math.max(1, math.floor(seconds / 60 + 0.5))
end

function Homes:Gain(inn, answer)
	return minutes(answer.saves[inn] - answer.now)
end

-- Said to a player who stands in the inn, not on the way to it.
function Homes:Need()
	local mapId = Compat.PlayerMap()
	local inn = mapId and ns.Trainers:Inns(function(entry)
		if entry.mapId == mapId and ns.Trainers:Distance(entry) <= NEAR then
			return entry
		end
	end)
	if not inn or Compat.OnTaxi() or self:AsksFor(ns:GetLiveStep(), inn) then
		return nil
	end
	local best, answer = self:Best()
	if not best or not answer.saves[inn] or answer.saves[inn] < answer.saves[best] - CLOSE or answer.saves[inn] - answer.now < WORTH then
		return nil
	end
	return {
		id = "home", about = inn.name .. ns.char.currentGuideId, card = true, icon = "Interface\\Icons\\INV_Misc_Rune_01",
		text = L["Make this inn your home with %s. The hearthstone then saves about %d minutes on this route."]:format(inn.name, self:Gain(inn, answer)),
	}
end

function Homes:Go(inn)
	ns.nav = { kind = "inn", name = inn.name, town = inn.town, mapId = inn.mapId, x = inn.x, y = inn.y }
	ns:Print(L["Guiding to %s in %s to set your hearth."]:format(inn.name, inn.town))
	ns:RequestRefresh()
end

-- A step that asks for a home. The notes of the routes are English in every language.
local function wantsHome(step)
	local note = step and step.confirm and step.notes and step.notes[1]
	return note and note:find("your home", 1, true) ~= nil
end

function Homes:AsksFor(step, inn)
	return wantsHome(step) and sameSpot(step.gotoPoint, inn) or false
end

-- The home that step asks for is already set.
function Homes:IsSet(step)
	return wantsHome(step) and sameSpot(step.gotoPoint, ns.Trips:Home()) or false
end
