-- A perfect player follows every route exactly as shown. Every quest a route offers must actually be shown.
-- A quest behind "after" is only given once its prerequisites are turned in.
-- When a step cannot move (an optional quest that was never offered), the player presses Skip.
-- With "stops" the player does all the work at a stop at once, last line first.
-- Usage: lua tests/walk.lua [root] [shard] [shards] [stops]

local root = arg and arg[1] or "."
local byStop = arg and arg[4] == "stops"
local shard, shards = tonumber(arg and arg[2] or "1"), tonumber(arg and arg[3] or "1")
local Client = dofile(root .. "/tests/client.lua")
local ns = Client:Load(root)

local RACE = {
	{ "Human", "Human", "Alliance" }, { "NightElf", "NightElf", "Alliance" }, { "Dwarf", "Dwarf", "Alliance" },
	{ "Orc", "Orc", "Horde" }, { "Undead", "Scourge", "Horde" }, { "Tauren", "Tauren", "Horde" },
	{ "Skyborne", "Skyborne", "Alliance" },
	-- Class routes differ by race, so these walk them too.
	{ "Gnome", "Gnome", "Alliance" }, { "Troll", "Troll", "Horde" }, { "Skyborne", "Skyborne", "Horde" },
}

local function become(guide, faction)
	for i = 1, #RACE do
		local r = RACE[i]
		Client.race, Client.raceFile, Client.faction = r[1], r[2], r[3]
		if r[3] == faction and ns:IsGuideVisible(guide) then return true end
	end
	return false
end

-- This player finds everything a creature may drop.
local found = {}
for i = 1, #ns.guides do
	for item in ns.guides[i].text:gmatch("\ndrop (%d+)") do found[tonumber(item)] = 1 end
end
ns.Compat.BagCounts = function() return found end

Client:Fire("ADDON_LOADED", "Trailstone")
Client:Fire("PLAYER_LOGIN")
ns.db.groupQuests = "show"
-- The pass by stops draws the card at every step. This one walks the same routes and only follows.
if not byStop then ns.Card.Update = function() end end

-- A route both sides share is walked once for each side, a class route once for each race with work in it.
local function sides(guide)
	local list = {}
	if guide.class then
		Client.classFile = guide.only:match("(%a+)$"):upper()
		ns:EnsureParsed(guide)
		for i = 1, #RACE do
			Client.race, Client.raceFile, Client.faction = RACE[i][1], RACE[i][2], RACE[i][3]
			local offers = 0
			for s = 1, #guide.steps do
				if guide.steps[s].action == "accept" and ns:IsStepVisible(guide.steps[s]) then offers = offers + 1 end
			end
			if ns:IsGuideVisible(guide) and offers > 0 then list[#list + 1] = i end
		end
		return list
	end
	Client.classFile = "WARRIOR"
	for _, faction in ipairs({ "Alliance", "Horde" }) do
		if become(guide, faction) then list[#list + 1] = faction end
	end
	return list
end

local waits, closedTotal = 0, 0
local offeredTotal, shownTotal, skipTotal, stuckGuides = 0, 0, 0, 0

-- The player starts at the route's lowest level and climbs with every quest handed in.
local low, high, handed, quests = 1, 1, 0, 1
local function climb(level)
	if level > Client.level and level <= high then
		Client.level = level
		Client:Fire("PLAYER_LEVEL_UP", level)
	end
end

local function act(step)
	local entries = ns:StepQuestEntries(step)
	for i = 1, #entries do
		local id, action = entries[i].quest, entries[i].action
		if (action == "accept" or action == "talk") and not ns:IsStepLocked(step) and not ns:OpensAt(step) and not Client.done[id] and not ns.Quest:IsOnQuest(id) then
			Client:Accept(id)
		elseif action == "turnin" and ns.Quest:IsOnQuest(id) then
			Client:TurnIn(id)
			handed = handed + 1
			climb(math.floor(low + (high - low) * handed / quests))
		elseif (action == "kill" or action == "collect" or not action) and ns.Quest:IsOnQuest(id) then
			Client:Finish(id)
		end
	end
end

local function walk(guide)
	Client.done, Client.log = {}, {}
	Client.level = guide.minLevel or 1
	ns.char.confirmed, ns.char.skipped = {}, {}
	ns.char.currentGuideId, ns.char.followGuideId, ns.char.currentStep = guide.id, guide.id, 1
	ns.char.manualHold, ns.char.previewOnly = false, false
	Client.map, Client.x, Client.y = 0, 0, 0
	ns:EnsureParsed(guide)
	-- Quests from an earlier route that open a chain here are already behind this player.
	local offers = {}
	for i = 1, #guide.steps do
		for _, entry in ipairs(ns:StepQuestEntries(guide.steps[i])) do
			if entry.action == "accept" then offers[entry.quest] = true end
		end
	end
	for i = 1, #guide.steps do
		for _, id in ipairs(guide.steps[i].after or {}) do
			if not offers[id] then Client.done[id] = true end
		end
	end
	Client:Fire("QUEST_LOG_UPDATE")

	low, high, handed, quests = guide.minLevel or 1, guide.maxLevel or 60, 0, 0
	for _ in pairs(offers) do quests = quests + 1 end
	quests = math.max(1, quests)
	local shown, visits = {}, {}
	local stuck, skips = nil, 0
	for _ = 1, #guide.steps * 4 do
		if ns.char.currentGuideId ~= guide.id then break end
		local step = ns:GetCurrentStep()
		-- Nothing is open: this player goes hunting until the next level.
		if ns:OpensAt(step) then
			waits = waits + 1
			climb(Client.level + 1)
			step = ns:GetCurrentStep()
			if ns.char.currentGuideId ~= guide.id then break end
		end
		visits[step.index] = (visits[step.index] or 0) + 1
		if visits[step.index] > 6 then
			if step.index < #guide.steps then stuck = step end
			break
		-- A hunt with work left is no dead end, so nobody skips it.
		elseif visits[step.index] > 1 and step.index < #guide.steps and not ns:IsStickyHunt(step, guide) then
			skips = skips + 1
			ns:SkipCurrentStep()
			step = ns:GetCurrentStep()
			if ns.char.currentGuideId ~= guide.id then break end
		end
		shown[step.index] = true
		local point = step.destPoint or step.gotoPoint
		if point then Client.map, Client.x, Client.y = point.mapId, point.x / 100, point.y / 100 end
		if byStop then
			local index, plan = ns:GetPlanIndex()
			local work = ns:GetStopWork(plan, index)
			for i = #work, 1, -1 do act(work[i].step) end
		end
		act(step)
		if step.confirm and ns:GetCurrentStep() == step then ns:ConfirmStep() end
		Client:Fire("QUEST_LOG_UPDATE")
		-- Step away again, the way a real character leaves the spot.
		Client.x = Client.x + 0.1
		Client:Fire("QUEST_LOG_UPDATE")
	end

	-- A quest that was still closed when the next route began was not lost, and neither is what follows it.
	local closed = {}
	for _ = 1, 3 do
		for i = 1, #guide.steps do
			local step = guide.steps[i]
			local shut = ns:OpensAt(step)
			for _, id in ipairs(step.after or {}) do shut = shut or closed[id] end
			for _, entry in ipairs(shut and ns:StepQuestEntries(step) or {}) do
				if entry.action == "accept" then closed[entry.quest] = true end
			end
		end
	end
	local offered, missed = 0, {}
	local seen = {}
	for i = 1, #guide.steps do
		local step = guide.steps[i]
		if ns:IsStepVisible(step) then
			local entries = ns:StepQuestEntries(step)
			for e = 1, #entries do
				local id = entries[e].quest
				if entries[e].action == "accept" and not seen[id] then
					seen[id] = true
					offered = offered + 1
					if Client.done[id] or ns.Quest:IsOnQuest(id) then
						-- Taken.
					elseif closed[id] then
						closedTotal = closedTotal + 1
						offered = offered - 1
					else
						missed[#missed + 1] = id
					end
				end
			end
		end
	end
	return offered, missed, stuck, skips
end

for i = 1, #ns.guides do
	local guide = ns.guides[i]
	if i % shards ~= shard % shards then
		-- Another shard walks this one.
	else
		local open = sides(guide)
		if #open == 0 then print("no race can open", guide.id) end
		for _, faction in ipairs(open) do
			if guide.class then
				Client.race, Client.raceFile, Client.faction = RACE[faction][1], RACE[faction][2], RACE[faction][3]
			else
				become(guide, faction)
			end
			local offered, missed, stuck, skips = walk(guide)
			skipTotal = skipTotal + skips
			offeredTotal = offeredTotal + offered
			shownTotal = shownTotal + offered - #missed
			if stuck then stuckGuides = stuckGuides + 1 end
			if #missed > 0 or stuck then
				print(("%-30s quests %3d  lost %3d  skips %3d%s%s"):format(guide.id, offered, #missed, skips,
					stuck and ("  STUCK at " .. stuck.index .. " " .. tostring(stuck.notes[1])) or "",
					(#missed > 0 and #missed <= 8) and ("  " .. table.concat(missed, ",")) or ""))
			end
		end
	end
end
print(("moved on before %d quests opened, waited for a level %d times"):format(closedTotal, waits))
print(("TOTAL quests offered %d, shown %d, lost %d, skips %d, stuck routes %d"):format(offeredTotal, shownTotal, offeredTotal - shownTotal, skipTotal, stuckGuides))
for i = 1, math.min(5, #Client.errors) do print("ERROR", Client.errors[i]) end
if offeredTotal ~= shownTotal or stuckGuides > 0 or #Client.errors > 0 then os.exit(1) end
