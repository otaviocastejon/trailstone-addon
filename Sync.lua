-- Picks a leveling guide for this character and snaps to the next sensible step.

local ADDON, ns = ...

local Compat = ns.Compat
local L = ns.L

function ns:PlayerLevel()
	return Compat.PlayerLevel() or 1
end

function ns:IsGuideVisible(guide)
	if not guide then
		return false
	end
	if guide.only and not self.Parser:MatchCondition(guide.only) then
		return false
	end
	return true
end

function ns:GuideFitsNow(guide)
	if not guide then
		return false
	end
	if self:IsGuideComplete(guide) then
		return false
	end
	if self:GuideHasProgress(guide) then
		return true
	end
	return self:IsGuideInLevelRange(guide)
end

function ns:IsGuideInLevelRange(guide)
	if not guide then
		return false
	end
	local level = self:PlayerLevel()
	if guide.minLevel and level < guide.minLevel then
		return false
	end
	if guide.maxLevel and level > guide.maxLevel then
		return false
	end
	return true
end

-- Now, soon, later, or done. A route that is still ahead is not an error, so nothing here is red.
function ns:GuideLevelRole(guide)
	local level = self:PlayerLevel()
	local minLevel = guide and guide.minLevel or 1
	local maxLevel = guide and guide.maxLevel or 60
	if level > maxLevel then
		return "past"
	end
	if level >= minLevel then
		return "accent"
	end
	if level >= minLevel - 2 then
		return "warn"
	end
	return "muted"
end

function ns:GuideLevelColor(guide)
	local color = ns.Skin.colors[self:GuideLevelRole(guide)]
	return ns.Skin.Hex(color), color[1], color[2], color[3]
end

-- Where a route sits on the road. A side route, which no other route leads to, comes after the road.
local function roadPositions(guides)
	local position, reached = {}, {}
	for i = 1, #guides do
		reached[guides[i].next or ""] = true
		reached[guides[i].nextHorde or ""] = true
	end
	local function walk(id, depth)
		local guide = id and ns.guidesById[id]
		if guide and depth <= #guides and depth > (position[id] or 0) then
			position[id] = depth
			walk(guide.next, depth + 1)
			walk(guide.nextHorde, depth + 1)
		end
	end
	for i = 1, #guides do
		local guide = guides[i]
		if not reached[guide.id] then
			if (guide.minLevel or 1) <= 1 then
				walk(guide.id, 1)
			else
				position[guide.id] = position[guide.id] or #guides + 1
			end
		end
	end
	return position
end

function ns:RoutesByLevel()
	if self.routesByLevel and #self.routesByLevel == #self.guides then
		return self.routesByLevel
	end
	local list = {}
	for i = 1, #self.guides do
		list[i] = self.guides[i]
	end
	local position = roadPositions(self.guides)
	table.sort(list, function(a, b)
		if (a.minLevel or 1) ~= (b.minLevel or 1) then
			return (a.minLevel or 1) < (b.minLevel or 1)
		end
		local first, second = position[a.id] or 0, position[b.id] or 0
		if first ~= second then
			return first < second
		end
		return a.id < b.id
	end)
	self.routesByLevel = list
	return list
end

function ns:FormatGuideListLine(guide)
	local hex = self:GuideLevelColor(guide)
	local range = ("%d-%d"):format(guide.minLevel or 1, guide.maxLevel or 60)
	return ("|cff%s[%s]  %s|r"):format(hex, range, ns:GuideTitle(guide))
end

function ns:QuestHasProgress(questId)
	if not questId then
		return false
	end
	return self.Quest:IsOnQuest(questId) or self.Quest:IsDone(questId)
end

function ns:StepHasProgress(step)
	local entries = self.StepQuestEntries and self:StepQuestEntries(step) or nil
	if entries then
		for i = 1, #entries do
			if self:QuestHasProgress(entries[i].quest) then
				return true
			end
		end
		return false
	end
	return step and self:QuestHasProgress(step.quest)
end

function ns:GuideHasProgress(guide)
	self:EnsureParsed(guide)
	if not guide or not guide.steps then
		return false
	end
	for i = 1, #guide.steps do
		if self:StepHasProgress(guide.steps[i]) then
			return true
		end
	end
	return false
end

-- How far this character has moved through a route.
-- A quest counts where the route first mentions it. The turn-in of a quest already
-- in the log sits later in the list, but it says nothing about the steps in between.
-- Nor does a quest brought from another map, which this route only hands in, until that is done.
local MOVED_ON = 3

function ns:RouteProgress(guide)
	local quest = ns.Quest
	local cached = guide.progress
	if cached and cached.generation == quest.generation then
		return cached
	end
	if not guide.firstMention then
		local seen, first = {}, {}
		local loose = ns.Drops:Loose(guide)
		for i = 1, #guide.steps do
			local entries = ns:StepQuestEntries(guide.steps[i])
			for e = 1, #entries do
				local questId = entries[e].quest
				if questId and not seen[questId] and not loose[questId] then
					seen[questId] = true
					first[#first + 1] = { quest = questId, index = i, brought = entries[e].action == "turnin" }
					seen[questId] = first[#first]
				end
			end
		end
		-- A follow-up handed out at an early turn-in belongs to the quest before it, however
		-- late the route lists it. "from" is where that chain of quests began.
		for i = 1, #first do
			local mention = first[i]
			mention.from = mention.index
			local last = ns:LastAtStop(guide, mention.index)
			local at = last
			while at >= 1 and ns:LastAtStop(guide, at) == last do
				local entries = ns:StepQuestEntries(guide.steps[at])
				for e = 1, #entries do
					local source = entries[e].action == "turnin" and seen[entries[e].quest]
					if source and source.index < mention.index then
						mention.from = math.min(mention.from, source.from or source.index)
					end
				end
				at = at - 1
			end
		end
		guide.firstMention = first
	end
	local progress = { generation = quest.generation, last = 0, from = 0, doneAfter = {} }
	local doneAt = {}
	for i = 1, #guide.firstMention do
		local mention = guide.firstMention[i]
		local done = quest:IsDone(mention.quest)
		if done then
			doneAt[mention.index] = (doneAt[mention.index] or 0) + 1
		end
		local counts = done or not mention.brought and quest:IsOnQuest(mention.quest)
		if counts and mention.index > progress.last then
			progress.last = mention.index
		end
		if counts and mention.from > progress.from then
			progress.from = mention.from
		end
	end
	local count = 0
	for i = #guide.steps, 1, -1 do
		progress.doneAfter[i] = count
		count = count + (doneAt[i] or 0)
	end
	guide.progress = progress
	return progress
end

function ns:IsStepLocked(step)
	if not step or not step.after then
		return false
	end
	for i = 1, #step.after do
		if not self.Quest:IsTurnedIn(step.after[i]) then
			return true
		end
	end
	return false
end

-- The level a quest opens at, while this character is still below it.
function ns:OpensAt(step)
	if not step or not step.opens or self:PlayerLevel() >= step.opens then
		return nil
	end
	local entries = self:StepQuestEntries(step)
	for i = 1, #entries do
		if not self.Quest:IsAcceptedOrDone(entries[i].quest) then
			return step.opens
		end
	end
	return nil
end

-- Another quest took the place of this one, so nobody offers it any more. Asking for it again does not help.
function ns:IsOfferClosed(step)
	for i = 1, step.unless and #step.unless or 0 do
		if self.Quest:IsAcceptedOrDone(step.unless[i]) then
			return true
		end
	end
	return false
end

-- Why a quest this character never took should stop holding the route: "locked", "soon", "drop", "level", "past", "closed", or false.
function ns:IsOfferPassed(step, guide, index)
	if self:IsOfferClosed(step) then
		return "closed"
	end
	if self:IsStepLocked(step) then
		return "locked"
	end
	if self:OpensAt(step) then
		return "soon"
	end
	if step.drop then
		return not self.Drops:Has(step.drop) and "drop"
	end
	-- A dungeon is picked by hand, so its quests are wanted at any level and in any order.
	if guide.dungeon or self:IsStepWanted(step, guide) then
		return false
	end
	if guide.maxLevel and self:PlayerLevel() > guide.maxLevel then
		return "level"
	end
	if self:HasWaited(step, guide) or self.Setbacks:StepOwed(step) then
		return false
	end
	local progress = self:RouteProgress(guide)
	if step.optional and progress.from > self:LastAtStop(guide, index) then
		return "past"
	end
	return (progress.doneAfter[index] or 0) >= MOVED_ON and "past"
end

-- A crossing is behind a player who already stands on the far side of the sea.
function ns:IsAcross(step, mapId)
	local from, to = step.gotoPoint, step.destPoint
	if not mapId or not from or not to then
		return false
	end
	local origin = Compat.PlaceWorldPos(from.mapId, from.x, from.y)
	local far = Compat.PlaceWorldPos(to.mapId, to.x, to.y)
	return origin ~= nil and far ~= nil and origin ~= far and Compat.PlaceWorldPos(mapId, 50, 50) == far
end

local function yardsTo(continent, x, y, point)
	local where, px, py = Compat.PlaceWorldPos(point.mapId, point.x, point.y)
	return where and where == continent and math.sqrt((px - x) ^ 2 + (py - y) ^ 2) or nil
end

-- A stop on the way to another map, to learn a flight path or take the tram, is behind a player who has
-- left that map and is already closer to the next one.
function ns:IsWayBehind(step, guide, index)
	local mapId = Compat.PlayerMap()
	local stop, on = step.gotoPoint, step.action == "tram" and step.destPoint or nil
	if not mapId or not stop or stop.mapId == mapId or not (step.path or on) then
		return false
	end
	local i = index
	while not on and i < #guide.steps do
		i = i + 1
		local point = guide.steps[i].gotoPoint
		if point and point.mapId ~= stop.mapId and self:IsStepVisible(guide.steps[i]) then
			on = point
		end
	end
	if not on or on.mapId == stop.mapId then
		return false
	end
	local x, y = Compat.PlayerMapPos(mapId)
	if not x then
		return false
	end
	local continent, wx, wy = Compat.WorldPos(mapId, x * 100, y * 100)
	if not continent then
		return false
	end
	local back, ahead = yardsTo(continent, wx, wy, stop), yardsTo(continent, wx, wy, on)
	return back ~= nil and ahead ~= nil and ahead < back
end

-- The player left out the work of a quest, so there is nothing to hand in until it gets done after all.
function ns:IsWorkSkipped(questId, guide)
	local skipped = false
	for i = 1, #guide.steps do
		local step = guide.steps[i]
		local entries = self:StepQuestEntries(step)
		for e = 1, #entries do
			local action = entries[e].action
			if entries[e].quest == questId and action ~= "accept" and action ~= "talk" and action ~= "turnin" and self:IsStepVisible(step) then
				if self:IsStepSkipped(step, guide) then
					skipped = true
				elseif not self:IsPlaceDone(step, guide) then
					return false
				end
			end
		end
	end
	return skipped
end

local CROSSINGS = { boat = true, zeppelin = true }

local function continentOf(point)
	return point and (Compat.PlaceWorldPos(point.mapId, point.x, point.y)) or nil
end

-- A hearthstone can carry the player back over the sea. Then the crossing before this step is needed once more.
function ns:CrossingFor(guide, index)
	local step = guide.steps[index]
	local mapId = Compat.PlayerMap()
	-- A quest that opens at a later level is no reason to sail yet.
	if not step or not step.gotoPoint or not mapId or self:IsTravelStep(step) or self:OpensAt(step) then
		return index
	end
	local here, there = Compat.PlaceWorldPos(mapId, 50, 50), continentOf(step.gotoPoint)
	if not here or not there or here == there then
		return index
	end
	for i = index - 1, 1, -1 do
		local way = guide.steps[i]
		if CROSSINGS[way.action] and self:IsStepVisible(way) and not self:IsStepSkipped(way, guide)
			and continentOf(way.gotoPoint) == here and continentOf(way.destPoint) == there then
			self:ForgetStep(way, guide)
			return i
		end
	end
	return index
end

function ns:IsStepCompleteForSync(step, guide, index)
	if not step then
		return true
	end
	if not self:IsStepVisible(step) then
		return true
	end
	if self:IsStepSkipped(step, guide) then
		return true
	end
	if self:IsStepComplete(step, guide) then
		return true
	end
	if self:IsOfferClosed(step) then
		return true
	end
	if guide and index and self:IsWayBehind(step, guide, index) then
		return true
	end
	if self:IsTravelStep(step) then
		local mapId = Compat.PlayerMap()
		if self:IsAcross(step, mapId) then
			return true
		end
		-- Where the crossing begins it is never behind, though the route comes back to this map later.
		local boarding = step.gotoPoint and step.gotoPoint.mapId == mapId and step.destPoint and step.destPoint.mapId ~= mapId
		if mapId and not boarding and guide and guide.steps then
			for i = index + 1, #guide.steps do
				local later = guide.steps[i]
				local point = later and (later.destPoint or later.gotoPoint)
				if point and point.mapId == mapId and self:IsStepVisible(later) then
					return true
				end
			end
		end
	end

	local entries = self:StepQuestEntries(step)
	if #entries == 0 then
		return self:RouteProgress(guide).last > index
	end
	for i = 1, #entries do
		local entry = entries[i]
		if not self:QuestActionDone(entry) and not self.Quest:IsTurnedIn(entry.quest) then
			if self.Quest:IsOnQuest(entry.quest) then
				if entry.action ~= "turnin" or not guide or self.Quest:IsReadyToTurnIn(entry.quest) or not self:IsWorkSkipped(entry.quest, guide) then
					return false
				end
			end
			-- A hunt or turn-in for a quest this character does not hold has nothing to do.
			local offer = entry.action == "accept" or entry.action == "talk"
			if offer and not self:IsOfferPassed(step, guide, index) then
				return false
			end
		end
	end
	return true
end

function ns:IsGuideComplete(guide)
	self:EnsureParsed(guide)
	if not guide or not guide.steps or #guide.steps == 0 then
		return false
	end
	for i = 1, #guide.steps do
		if not self:IsStepCompleteForSync(guide.steps[i], guide, i) then
			return false
		end
	end
	return true
end

local function stepDistance(step)
	local point = step and step.gotoPoint
	if not point then
		return nil
	end
	if ns.Arrow and ns.Arrow.GetDistance then
		return ns.Arrow:GetDistance(point)
	end
	local mapId = Compat.PlayerMap()
	if not mapId then
		return nil
	end
	local px, py = Compat.PlayerMapPos(point.mapId or mapId)
	if not px then
		return nil
	end
	local continent1, wx1, wy1 = Compat.WorldPos(point.mapId or mapId, px * 100, py * 100)
	local continent2, wx2, wy2 = Compat.PlaceWorldPos(point.mapId, point.x, point.y)
	if not wx1 or not wx2 then
		return nil
	end
	if continent1 and continent2 and continent1 ~= continent2 then
		return nil
	end
	local dx = wx2 - wx1
	local dy = wy2 - wy1
	return math.sqrt(dx * dx + dy * dy)
end

function ns:FindNearestReadyTurnIn(guide)
	self:EnsureParsed(guide)
	if not guide or not guide.steps then
		return nil
	end
	local bestIndex, bestDist = nil, nil
	for i = 1, #guide.steps do
		local step = guide.steps[i]
		if step.action == "turnin" and self:IsStepVisible(step) and not self:IsStepSkipped(step, guide) then
			local ready = false
			local entries = self.StepQuestEntries and self:StepQuestEntries(step) or nil
			if entries then
				for q = 1, #entries do
					local questId = entries[q].quest
					if entries[q].action == "turnin" and questId and self.Quest:IsOnQuest(questId) and self.Quest:IsReadyToTurnIn(questId) and not self.Quest:IsTurnedIn(questId) then
						ready = true
						break
					end
				end
			elseif step.quest and self.Quest:IsOnQuest(step.quest) and self.Quest:IsReadyToTurnIn(step.quest) and not self.Quest:IsTurnedIn(step.quest) then
				ready = true
			end
			if ready then
				local dist = stepDistance(step)
				if not bestIndex then
					bestIndex = i
					bestDist = dist
				elseif dist and (not bestDist or dist < bestDist) then
					bestIndex = i
					bestDist = dist
				end
			end
		end
	end
	return bestIndex, bestDist
end

local NEARBY_TURNIN = 60

-- A hunt further off than this can wait for one that is at hand.
local FAR_HUNT, CLOSE_HUNT = 400, 200
-- Work meant for later can be too strong still.
local TOO_STRONG = 3

-- The route writes its hunts in the order of its own walk. A player who took the quests in another order can
-- stand in the middle of one hunt while the next one on the list is across the map.
function ns:FindCloserHunt(guide, index)
	local step = index and guide.steps[index]
	if not self:IsStickyHunt(step, guide) or self.Nearby.kept == step then
		return nil
	end
	local away = self.Nearby.YardsTo(step)
	if not away or away <= FAR_HUNT then
		return nil
	end
	local held = self.Nearby:Candidates(guide)
	local best, bestYards
	for i = 1, #held do
		local item = held[i]
		local later = item.step
		if item.kind == "hunt" and later.index > index and not later.group and not self:IsStepSkipped(later, guide) then
			local yards = self.Nearby.YardsTo(later)
			if yards and yards <= CLOSE_HUNT and (not best or yards < bestYards) then
				local level = Compat.QuestLevel(item.quest)
				if not level or level < self:PlayerLevel() + TOO_STRONG then
					best, bestYards = later.index, yards
				end
			end
		end
	end
	return best
end

-- The next offer this character is still too low for, when nothing else is left to do.
function ns:FindSoonestOffer(guide)
	self:EnsureParsed(guide)
	local soonest
	local opening = 0
	for i = 1, #(guide and guide.steps or {}) do
		local step = guide.steps[i]
		if self:IsStepVisible(step) and not self:IsStepSkipped(step, guide) and self:IsOfferPassed(step, guide, i) == "soon" then
			opening = opening + (step.opens == self:PlayerLevel() + 1 and 1 or 0)
			if not soonest or step.opens < guide.steps[soonest].opens then
				soonest = i
			end
		end
	end
	return soonest, opening
end

-- The first step with work left. An offer that opened behind the player is fetched
-- while the route is still on that map, or once everything else is done.
function ns:FindOrderedStep(guide)
	local owed
	for i = 1, #guide.steps do
		local step = guide.steps[i]
		if not self:IsStepCompleteForSync(step, guide, i) then
			local point = step.gotoPoint
			if self:HasWaited(step, guide) or self.Setbacks:StepOwed(step) then
				owed = owed or i
			elseif not owed then
				return i
			elseif #self:StepQuestEntries(step) > 0 then
				local from = guide.steps[owed].gotoPoint
				return from and point and from.mapId ~= point.mapId and i or owed
			end
		end
	end
	return owed
end

function ns:FindSensibleStep(guide)
	self:EnsureParsed(guide)
	if not guide or not guide.steps or #guide.steps == 0 then
		return 1
	end
	if self.char and (guide.id == self.char.currentGuideId or guide.id == self.char.followGuideId) then
		local detour = self.Nearby:DetourStep(guide)
		if detour then
			return detour
		end
		local rush = self.Setbacks:RushStep(guide)
		if rush then
			return rush
		end
		local dropped = self.Drops:StepNow(guide)
		if dropped then
			return dropped
		end
		local current = guide.steps[self.char.currentStep or 1]
		if self:IsStickyHunt(current, guide) then
			return self:FindCloserHunt(guide, current.index) or current.index
		end
	end
	local ordered = self:FindOrderedStep(guide)
	-- Keep the written order, so one finished hunt does not send the player home early.
	-- A ready turn-in wins when the route wants one anyway, or when its NPC is close by.
	local turnin, distance = self:FindNearestReadyTurnIn(guide)
	if turnin and (not ordered or guide.steps[ordered].action == "turnin" or (distance and distance <= NEARBY_TURNIN)) then
		return turnin
	end
	-- Only the closing words are left: a quest that opens soon comes before them.
	if self:RouteState(guide).open == 0 then
		return self:HoldsFor(guide) or ordered or #guide.steps
	end
	return self:FindCloserHunt(guide, ordered) or ordered or #guide.steps
end

-- One leftover quest should not keep a character on a map they have outgrown.
local OUTGROWN = 3

function ns:IsGuideOutgrown(guide)
	return guide and guide.maxLevel and self:PlayerLevel() > guide.maxLevel + OUTGROWN or false
end

function ns:FindSuggestedGuide(reason)
	-- A route that is only being read says nothing about the road.
	local current = self.char and self.guidesById[self.char.previewOnly and self.char.followGuideId or self.char.currentGuideId]
	if current and current.dungeon then
		current = self.guidesById[self.char.followGuideId]
	end
	if current and (current.dungeon or not self:IsGuideVisible(current)) then
		current = nil
	end
	-- A class trip goes on until its work is done, then the road picks up where it was left.
	if current and current.class then
		if self:RouteState(current).open > 0 then
			return current
		end
		current = self.ClassQuests:Road()
	end
	local stay = current and not self:IsGuideOutgrown(current)
	if stay then
		if self:RouteState(current).open > 0 and (self:IsGuideInLevelRange(current) or self:GuideHasProgress(current)) then
			return current
		end
		if self:HoldsFor(current) then
			return current
		end
	end
	local chosen = self:ChooseRoute(current)
	-- The closing words are read once. After a login they are old news.
	if chosen and stay and reason ~= "login" and self:RouteState(current).begun > 0 and not self:IsGuideComplete(current) then
		return current
	end
	if chosen then
		return chosen
	end
	if stay then
		return current
	end

	-- Nothing fits this level: the closest route that is still ahead, or the last one behind.
	local ahead, behind
	local road = self:OwnRoad()
	local routes = self:RoutesByLevel()
	for i = 1, #routes do
		local guide = routes[i]
		if road[guide.id] and self:IsGuideVisible(guide) then
			if (guide.minLevel or 1) > self:PlayerLevel() then
				ahead = ahead or guide
			else
				behind = guide
			end
		end
	end
	return behind or ahead or self.guides[1]
end

function ns:SyncProgress(reason)
	if not self.char then
		return
	end
	if self.char.autoSync == false and reason ~= "sync" then
		return
	end
	if self.char.manualHold and reason ~= "login" and reason ~= "sync" and reason ~= "level" then
		return
	end

	if reason == "level" and self:OnJourney() then
		return
	end

	self.Quest:Scan()

	local previousId = self.char.currentGuideId
	local followed = self.guidesById[self.char.followGuideId]
	local guide = self:FindSuggestedGuide(reason)
	if not guide then
		return
	end

	self:EnsureParsed(guide)
	if guide.id ~= previousId then
		self.char.currentGuideId = guide.id
		self.char.currentStep = 1
		local previous = self.guidesById[previousId]
		if not guide.class and not (previous and previous.class) then
			self.char.wayFrom = previousId
		end
		if previousId then
			self:Print(L["Switched to guide: %s"]:format(self:GuideTitle(guide)))
		end
	end

	self.char.currentStep = self:CrossingFor(guide, self:FindSensibleStep(guide))
	self:NoteWaiting(guide)
	self.char.manualHold = false
	self.char.previewOnly = false
	self.char.followGuideId = guide.id
	if followed and followed ~= guide and not followed.dungeon and not followed.class and not guide.class and reason ~= "login" then
		self.Crossroads:Ask()
	end

	if reason == "login" or reason == "level" or reason == "sync" then
		local nextId = self:GuideNextId(guide)
		if guide.maxLevel and self:PlayerLevel() > guide.maxLevel and self:IsGuideComplete(guide) and not (nextId and self.guidesById[nextId]) then
			self:Print(L["No later leveling guide is registered yet. Use /trailstone list."])
		end
	end
end
