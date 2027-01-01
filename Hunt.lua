-- Hunts with several places. The arrow takes the nearest one with work left, and moves on when it runs dry.

local ADDON, ns = ...

ns.Hunt = {}
local Hunt = ns.Hunt
local Compat = ns.Compat

-- How close counts as being there, and how long to stay there with nothing gained.
local GROUND = { yards = 80, seconds = 120 }
local SINGLE = { yards = 30, seconds = 30 }
-- Leave for another place only when it is this much closer, so the arrow does not swing between two.
local CLOSER = 0.5
local LOOK_EVERY = 0.5

-- Counts for one kind of target, by the name written after its place.
local function targetDone(step, name)
	local found, done = false, true
	local entries = ns:StepQuestEntries(step)
	name = ns:Say(name):lower()
	for i = 1, #entries do
		local objectives = ns.Quest.objectives[entries[i].quest]
		for j = 1, objectives and #objectives or 0 do
			local text = objectives[j].text
			if text and text:lower():find(name, 1, true) then
				found = true
				done = done and objectives[j].finished
			end
		end
	end
	return found and done
end

local function hasWork(step, spot)
	if not spot.targets then
		return true
	end
	for i = 1, #spot.targets do
		if not targetDone(step, spot.targets[i]) then
			return true
		end
	end
	return false
end

-- The goals met at this stop. A quest done in several stops counts more than this one can give.
function ns:GoalsHere(step, lines)
	local places = step.spots or { step.gotoPoint }
	local names = {}
	for i = 1, #places do
		if not places[i].targets then
			return lines
		end
		for t = 1, #places[i].targets do
			names[#names + 1] = ns:Say(places[i].targets[t]):lower()
		end
	end
	local here = {}
	for i = 1, lines and #names > 0 and #lines or 0 do
		for n = 1, #names do
			if lines[i]:lower():find(names[n], 1, true) then
				here[#here + 1] = lines[i]
				break
			end
		end
	end
	return #here > 0 and here or lines
end

-- One place of a quest that has several, each its own step: over when what is named there is done.
-- "carry" is for things a quest does not count. They get used up, so having held them once is enough.
function ns:IsPlaceDone(step, guide)
	if not step or step.confirm then
		return false
	end
	if self:IsStepConfirmed(step, guide) then
		return true
	end
	if step.carry and self.Quest:IsOnQuest(step.quest) then
		local bags = Compat.BagCounts()
		for i = 1, #step.carry do
			if (bags[step.carry[i].item] or 0) < step.carry[i].count then
				return false
			end
		end
		self:RememberStep(step, guide)
		return true
	end
	local place = step.gotoPoint
	return place ~= nil and place.targets ~= nil and not step.spots and not hasWork(step, place)
end

-- A quest given up takes its things along, so having held them once no longer counts.
ns.Events:On("QUEST_REMOVED", function(_, questId)
	questId = Compat.Number(questId)
	for i = 1, ns.char and questId and #ns.guides or 0 do
		local guide = ns.guides[i]
		for s = 1, guide.steps and guide.text:find("\ncarry ", 1, true) and #guide.steps or 0 do
			local step = guide.steps[s]
			if step.carry and step.quest == questId and not step.confirm then
				ns:ForgetStep(step, guide)
			end
		end
	end
end)

-- The quest log says nothing when a thing it does not count is picked up.
ns.Events:On("BAG_UPDATE_DELAYED", function()
	local step, guide
	if ns.char then
		step, guide = ns:GetCurrentStep()
	end
	if step and step.carry and not ns:IsStepConfirmed(step, guide) and ns:IsPlaceDone(step, guide) then
		ns:RequestRefresh()
	end
end)

local function progress(step)
	local total = 0
	local entries = ns:StepQuestEntries(step)
	for i = 1, #entries do
		local objectives = ns.Quest.objectives[entries[i].quest]
		for j = 1, objectives and #objectives or 0 do
			total = total + (objectives[j].fulfilled or 0) + (objectives[j].finished and 1 or 0)
		end
	end
	return total
end

-- Places still worth a visit. When every place has been tried, all of them are again: things come back.
local function openSpots(state)
	local step = state.step
	local open, working = {}, {}
	for i = 1, #step.spots do
		local spot = step.spots[i]
		if hasWork(step, spot) then
			working[#working + 1] = spot
			if not state.tried[spot] then
				open[#open + 1] = spot
			end
		end
	end
	if #open > 0 then
		return open
	end
	wipe(state.tried)
	if #working > 1 and state.spot then
		state.tried[state.spot] = true
		for i = #working, 1, -1 do
			if working[i] == state.spot then
				table.remove(working, i)
			end
		end
	end
	return #working > 0 and working or step.spots
end

local function nearest(spots)
	local best, bestYards
	for i = 1, #spots do
		local yards = ns.Arrow:GetDistance(spots[i])
		if yards and (not bestYards or yards < bestYards) then
			best, bestYards = spots[i], yards
		end
	end
	return best or spots[1], bestYards
end

local function contains(list, value)
	for i = 1, #list do
		if list[i] == value then
			return true
		end
	end
	return false
end

function Hunt:Look(step, now)
	local state = self.state
	if not state or state.step ~= step then
		state = { step = step, tried = {}, stayed = 0, seen = now, progress = progress(step) }
		self.state = state
	end
	local limits = step.each and SINGLE or GROUND
	local yards = state.spot and ns.Arrow:GetDistance(state.spot)
	local there = yards and yards <= limits.yards

	local gained = progress(step)
	if gained ~= state.progress then
		-- One thing per place: whatever was here is done. Named places follow their own count.
		if step.each and there and gained > state.progress and not state.spot.targets then
			state.tried[state.spot] = true
		end
		state.progress = gained
		state.stayed = 0
	elseif there then
		state.stayed = state.stayed + math.min(now - state.seen, 1)
		if state.stayed >= limits.seconds then
			state.tried[state.spot] = true
			state.stayed = 0
		end
	end
	state.seen = now

	local open = openSpots(state)
	local best, bestYards = nearest(open)
	local keep = state.spot and contains(open, state.spot)
	if keep and (there or not yards or not bestYards or bestYards > yards * CLOSER) then
		best = state.spot
	end
	if best ~= state.spot then
		state.spot = best
		state.stayed = 0
	end
	return best
end

-- Where the arrow points for a step.
function ns:StepPoint(step)
	local passing = self:NextOnPath(step)
	if passing then
		return passing
	end
	if not step or not step.spots then
		return step and step.gotoPoint
	end
	local now = GetTime and Compat.Number(GetTime()) or 0
	local state = Hunt.state
	if state and state.step == step and state.spot and now - state.seen < LOOK_EVERY then
		return state.spot
	end
	return Hunt:Look(step, now)
end

-- The rest of the way, and the other places of the step in hand that still have work, for the world map.
function ns:OtherSpots(step)
	local list = {}
	local passing, at = self:NextOnPath(step)
	if passing then
		for i = at + 1, #step.via do
			list[#list + 1] = step.via[i]
		end
		list[#list + 1] = step.gotoPoint
		return list
	end
	if step and step.spots then
		local here = self:StepPoint(step)
		for i = 1, #step.spots do
			if step.spots[i] ~= here and hasWork(step, step.spots[i]) then
				list[#list + 1] = step.spots[i]
			end
		end
	end
	return list
end
