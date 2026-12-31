-- Which route comes next, and what to say while none is open.

local ADDON, ns = ...

local Compat = ns.Compat

-- A route already begun needs this much left before it calls the player back.
local WORTH_RETURNING = 3
-- The written road may start this many levels early. A detour may not.
local ALMOST = 2
-- This many quests opening at the next level are worth finishing the level for, once this much of it is done.
local WORTH_WAITING, ALMOST_UP = 3, 0.85
-- One shared quest does not make a route begun.
local BEGUN = 3

-- Skips and choices change what is left without touching the quest log.
function ns:RoadChanged()
	self.roadTurn = (self.roadTurn or 0) + 1
end

local function stamp()
	return ("%d %d %d %s"):format(ns.Quest.generation or 0, ns:PlayerLevel(), ns.roadTurn or 0, ns.Parser:Who())
end

-- How many steps have quest work now, and how many of the route's quests are taken or done.
function ns:RouteState(guide)
	self:EnsureParsed(guide)
	local key = stamp()
	local state = guide.state
	if state and state.key == key and state.steps == guide.steps then
		return state
	end
	state = { key = key, steps = guide.steps, open = 0, begun = 0 }
	for i = 1, #guide.steps do
		local step = guide.steps[i]
		local entries = self:StepQuestEntries(step)
		if #entries > 0 and self:IsStepVisible(step) then
			if not self:IsStepCompleteForSync(step, guide, i) then
				state.open = state.open + 1
			end
			if step.action == "accept" and self.Quest:IsAcceptedOrDone(step.quest) then
				state.begun = state.begun + 1
			end
		end
	end
	guide.state = state
	return state
end

-- The routes that lead on from this character's first one.
function ns:OwnRoad()
	local who = self.Parser:Who()
	if self.ownRoad and self.ownRoad.who == who and self.ownRoad.count == #self.guides then
		return self.ownRoad
	end
	local road = { who = who, count = #self.guides }
	for i = 1, #self.guides do
		local guide = self.guides[i]
		if (guide.minLevel or 1) <= 1 and self:IsGuideVisible(guide) then
			while guide and not road[guide.id] do
				road[guide.id] = true
				guide = self.guidesById[self:GuideNextId(guide)]
			end
			break
		end
	end
	self.ownRoad = road
	return road
end

-- By the first place on the map itself: the crossing that leads there starts on another one.
local function continentOf(guide)
	if guide.continent == nil then
		guide.continent = false
		for i = 1, #ns:EnsureParsed(guide).steps do
			local point = not ns:IsTravelStep(guide.steps[i]) and guide.steps[i].gotoPoint
			if point then
				guide.continent = Compat.PlaceWorldPos(point.mapId, point.x, point.y) or false
				break
			end
		end
	end
	return guide.continent
end

function ns:RouteFits(guide)
	return guide and self:IsGuideInLevelRange(guide) and self:PlayerLevel() >= guide.fits or false
end

-- The route this one leads to is open, and close enough to this level.
function ns:NextFits(guide)
	local after = self.guidesById[self:GuideNextId(guide)]
	return after and self:IsGuideVisible(after) and self:IsGuideInLevelRange(after) and self:PlayerLevel() + ALMOST >= after.fits or false
end

-- The next route with work for this level. One that fits wins over one that is only open,
-- the written road over a detour, and nothing sends the player to another continent off the road.
-- A side route comes only when the road has nothing for this level, wherever it is: quests are better than waiting.
function ns:ChooseRoute(from)
	local key = stamp() .. " " .. (from and from.id or "")
	local known = self.chosenRoute
	if known and known.key == key then
		return known.guide
	end
	local level = self:PlayerLevel()
	local road = self:OwnRoad()
	local nextId = from and self:GuideNextId(from)
	local best, bestScore
	local routes = self:RoutesByLevel()
	for pass = 1, 2 do
		local side = pass == 2
		for i = 1, #routes do
			local guide = routes[i]
			if guide ~= from and (guide.side or false) == side and not guide.class and not guide.dungeon and self:IsGuideVisible(guide) and self:IsGuideInLevelRange(guide) then
				local fits = self:RouteFits(guide)
				local near = road[guide.id] or (fits and (side or from and continentOf(from) and continentOf(guide) == continentOf(from)))
				local state = near and self:RouteState(guide)
				-- A detour the player has almost outgrown is not worth starting.
				if state and not (road[guide.id] or side or state.begun > 0 or level + 1 < (guide.maxLevel or 60)) then
					state = nil
				end
				if state and state.open > 0 and (side or state.begun == 0 or state.open >= WORTH_RETURNING or guide.id == nextId) then
					local score
					-- A route about to end is no longer the natural next one.
					local follows = guide.id == nextId and level < (guide.maxLevel or 60) and 500 or 0
					if fits then
						score = 1000 + guide.fits + (state.begun >= BEGUN and 6 or 0) + (road[guide.id] and 3 or 0) + follows
					elseif level + ALMOST >= guide.fits then
						-- A route that fits comes before the next one when that is still too early.
						score = 900 + guide.fits + follows / 10
					else
						score = 100 + level - guide.fits + (guide.id == nextId and 0.5 or 0)
					end
					if not best or score > bestScore then
						best, bestScore = guide, score
					end
				end
			end
		end
		if best then
			break
		end
	end
	self.chosenRoute = { key = key, guide = best }
	return best
end

-- The offer worth waiting for on this route: it opens with the next level and no other route fits, or nothing else is open.
function ns:HoldsFor(guide)
	local soonest, opening = self:FindSoonestOffer(guide)
	if not soonest then
		return nil
	end
	-- Several quests open with a level that is almost there: leaving now means coming back for them.
	if opening >= WORTH_WAITING and Compat.LevelShare() >= ALMOST_UP then
		return soonest
	end
	local other = self:ChooseRoute(guide)
	if guide.steps[soonest].opens <= self:PlayerLevel() + 1 and not self:NextFits(guide) and not self:RouteFits(other) then
		return soonest
	end
	return not other and soonest or nil
end

-- Nothing is open for this level: the route that opens next, or an empty answer at the end of the road.
function ns:Waiting()
	local guide = self:GetCurrentGuide()
	if not self.char or self.char.manualHold or not guide or guide.dungeon then
		return nil
	end
	if self:RouteState(guide).open > 0 or not self:IsGuideComplete(guide) or self:HoldsFor(guide) or self:ChooseRoute(guide) then
		return nil
	end
	local level = self:PlayerLevel()
	local road = self:OwnRoad()
	local best
	for i = 1, #self.guides do
		local other = self.guides[i]
		if road[other.id] and (other.minLevel or 1) > level and (not best or other.minLevel < best.minLevel) then
			best = other
		end
	end
	return { guide = best, level = best and best.minLevel }
end

-- The last step of a route says how to reach the next one.
local function closingStep(guide)
	local steps = ns:EnsureParsed(guide).steps
	for i = #steps, 1, -1 do
		if ns:IsStepVisible(steps[i]) then
			return steps[i]
		end
	end
end

local function mainMap(guide)
	if not guide.mainMap then
		local count, most = {}, 0
		for i = 1, #guide.steps do
			local point = guide.steps[i].gotoPoint
			if point then
				count[point.mapId] = (count[point.mapId] or 0) + 1
				if count[point.mapId] > most then
					most, guide.mainMap = count[point.mapId], point.mapId
				end
			end
		end
	end
	return guide.mainMap
end

local function directions(step)
	return step and step.confirm and #ns:StepQuestEntries(step) == 0 and step.tips[1] and ns:Say(step.tips[1]) or nil
end

-- How to get to the next map: on the closing step, and then until the player is there.
function ns:WayOn(step, guide)
	if not guide or guide.dungeon then
		return nil
	end
	if step == closingStep(guide) then
		return directions(step)
	end
	local from = self.guidesById[self.char.wayFrom]
	if not from or self:GuideNextId(from) ~= guide.id then
		return nil
	end
	local here = Compat.PlayerMap()
	if here == mainMap(guide) then
		self.char.wayFrom = nil
		return nil
	end
	local point = step.gotoPoint
	return point and here ~= point.mapId and directions(closingStep(from)) or nil
end
