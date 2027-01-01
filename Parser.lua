-- Original guide parser.

local ADDON, ns = ...

ns.Parser = {}
local Parser = ns.Parser
local Compat = ns.Compat

-- A step keeps the same key when a later version adds steps around it,
-- so skips and arrivals survive an update.
local function stepKey(step)
	local parts = {}
	if step.quests then
		for i = 1, #step.quests do
			parts[#parts + 1] = step.quests[i].action:sub(1, 1) .. step.quests[i].quest
		end
	elseif step.quest then
		parts[1] = "q" .. step.quest
	end
	local point = step.destPoint or step.gotoPoint
	if #parts == 0 and point then
		parts[1] = ("%s:%d:%.1f:%.1f"):format(step.action or "goto", point.mapId, point.x, point.y)
	end
	if #parts == 0 then
		parts[1] = "note:" .. (step.notes[1] or "")
	end
	if step.only then
		parts[#parts + 1] = step.only
	end
	return table.concat(parts, "+")
end

-- Steps written as "if you have it" or "skip if it is not up" must not hold the route.
local function readsOptional(step)
	for i = 1, #step.notes do
		if step.notes[i]:find("^If ") or step.notes[i]:find("[Ss]kip ") or step.notes[i]:find(" if .- offer") then
			return true
		end
	end
	for i = 1, #step.tips do
		if step.tips[i]:find("[Ss]kip ") then
			return true
		end
	end
	return false
end

local function trim(s)
	return (s:gsub("^%s+", ""):gsub("%s+$", ""))
end

-- "1436 49.00 22.00 Okra, Goretusk Snout": a place, and what is found there when the hunt has several.
local function readPlace(text)
	local mapId, x, y, names = text:match("^(%d+)%s+([%d%.]+)%s+([%d%.]+)%s*(.-)$")
	if not mapId then
		return nil
	end
	local place = { mapId = tonumber(mapId), x = tonumber(x), y = tonumber(y) }
	for name in names:gmatch("[^,]+") do
		place.targets = place.targets or {}
		place.targets[#place.targets + 1] = trim(name)
	end
	return place
end

function Parser:ReadHeader(text)
	local header = {}
	if type(text) ~= "string" then
		return header
	end
	for rawLine in (text .. "\n"):gmatch("(.-)\n") do
		local line = trim(rawLine)
		if line ~= "" and line:sub(1, 1) ~= "#" then
			local cmd, rest = line:match("^(%S+)%s*(.-)$")
			cmd = cmd and cmd:lower() or ""
			rest = rest or ""
			if cmd == "step" then
				break
			elseif cmd == "guide" and rest ~= "" then
				header.title = rest
			elseif cmd == "level" then
				local minLevel, maxLevel = rest:match("^(%d+)%s+(%d+)$")
				if minLevel then
					header.minLevel = tonumber(minLevel)
					header.maxLevel = tonumber(maxLevel)
				else
					header.minLevel = tonumber(rest:match("^(%d+)"))
				end
			elseif cmd == "fits" then
				header.fits = tonumber(rest:match("^(%d+)"))
			elseif cmd == "side" then
				header.side = true
			elseif cmd == "class" then
				header.class = true
			elseif cmd == "next" and rest ~= "" then
				header.next = rest:lower()
			elseif cmd == "nexthorde" and rest ~= "" then
				header.nextHorde = rest:lower()
			elseif cmd == "only" and rest ~= "" then
				header.only = rest
			end
		end
	end
	return header
end

function Parser:Parse(text)
	local steps = {}
	local current = nil
	local stepIndex = 0

	for rawLine in (text .. "\n"):gmatch("(.-)\n") do
		local line = trim(rawLine)
		if line ~= "" and line:sub(1, 1) ~= "#" then
			local cmd, rest = line:match("^(%S+)%s*(.-)$")
			cmd = cmd and cmd:lower() or ""
			rest = rest or ""

			if cmd == "guide" or cmd == "level" or cmd == "next" or cmd == "nexthorde" or cmd == "fits" or cmd == "side" or (cmd == "class" and not current) then
				-- Header lines are applied when the guide is registered.
			elseif cmd == "step" then
				stepIndex = stepIndex + 1
				current = {
					index = stepIndex,
					notes = {},
					tips = {},
				}
				steps[#steps + 1] = current
			elseif current then
				if cmd == "note" then
					current.notes[#current.notes + 1] = rest
				elseif cmd == "tip" then
					current.tips[#current.tips + 1] = rest
				elseif cmd == "goto" then
					current.gotoPoint = readPlace(rest) or current.gotoPoint
				elseif cmd == "also" then
					local place = readPlace(rest)
					if place and current.gotoPoint then
						current.spots = current.spots or { current.gotoPoint }
						current.spots[#current.spots + 1] = place
					end
				elseif cmd == "keep" then
					local item, count, how = rest:match("^(%d+)%s+(%d+)%s*(%a*)$")
					if item and current.quest then
						current.keep = current.keep or {}
						current.keep[#current.keep + 1] = { quest = current.quest, item = tonumber(item), count = tonumber(count), quiet = how == "quiet" }
					end
				elseif cmd == "carry" then
					local item, count = rest:match("^(%d+)%s*(%d*)$")
					if item then
						current.carry = current.carry or {}
						current.carry[#current.carry + 1] = { item = tonumber(item), count = tonumber(count) or 1 }
					end
				elseif cmd == "via" then
					local place = readPlace(rest)
					if place then
						place.passing = true
						current.via = current.via or {}
						current.via[#current.via + 1] = place
					end
				elseif cmd == "each" then
					current.each = true
				elseif cmd == "fly" or cmd == "boat" or cmd == "zeppelin" or cmd == "tram" or cmd == "hearth" then
					local mapId, x, y = rest:match("^(%d+)%s+([%d%.]+)%s+([%d%.]+)$")
					if mapId then
						current.action = cmd
						current.destPoint = {
							mapId = tonumber(mapId),
							x = tonumber(x),
							y = tonumber(y),
						}
					end
				elseif cmd == "accept" or cmd == "turnin" or cmd == "talk" or cmd == "kill" or cmd == "collect" then
					local questId = tonumber(rest:match("^(%d+)"))
					current.action = cmd
					current.quest = questId
					current.target = tonumber(rest:match("%s(%d+)$"))
					if questId then
						current.quests = current.quests or {}
						current.quests[#current.quests + 1] = {
							action = cmd,
							quest = questId,
							target = current.target,
						}
					end
				elseif cmd == "quest" then
					current.quest = tonumber(rest:match("^(%d+)"))
				elseif cmd == "opens" then
					current.opens = tonumber(rest:match("^(%d+)"))
				elseif cmd == "optional" then
					current.optional = true
					current.maybe = true
				elseif cmd == "group" then
					current.group = true
				elseif cmd == "deadly" then
					-- The quest cannot be done without dying.
					current.deadly = true
				elseif cmd == "drop" then
					-- The quest starts from this item, which a creature may drop.
					current.drop = tonumber(rest:match("^(%d+)"))
				elseif cmd == "speak" then
					-- A goal that is met by talking to somebody, so the card shows a talk and not a hunt.
					current.speak = true
				elseif cmd == "enter" then
					-- The door of a dungeon. Done once the character has been in there, or has nothing left to do there.
					current.enter = rest:match("^(%S+)")
				elseif cmd == "ready" then
					-- A hand-in that stays out of sight until the quest is done.
					current.ready = true
				elseif cmd == "held" then
					-- The route does not send anyone for this quest. Whoever took it anyway gets the way.
					current.held = true
				elseif cmd == "after" then
					current.after = current.after or {}
					for questId in rest:gmatch("%d+") do
						current.after[#current.after + 1] = tonumber(questId)
					end
				elseif cmd == "unless" then
					-- Another way to the same end: once one of these is taken, this offer is no longer wanted.
					current.unless = {}
					for questId in rest:gmatch("%d+") do
						current.unless[#current.unless + 1] = tonumber(questId)
					end
				elseif cmd == "confirm" then
					current.confirm = true
				elseif cmd == "path" then
					-- A flight path to learn: done by itself once the character has it.
					current.confirm = true
					current.path = true
				elseif cmd == "nopath" then
					-- The tip says how to go without the flight.
					current.nopath = true
				elseif cmd == "only" then
					if current.only and current.only ~= "" then
						current.only = current.only .. " " .. rest
					else
						current.only = rest
					end
				else
					current.notes[#current.notes + 1] = line
				end
			end
		end
	end

	local used = {}
	for i = 1, #steps do
		local step = steps[i]
		local key = stepKey(step)
		used[key] = (used[key] or 0) + 1
		step.key = used[key] > 1 and (key .. "#" .. used[key]) or key
		step.optional = step.optional or readsOptional(step)
	end

	return steps
end

local knownRace = {
	human = true, dwarf = true, nightelf = true, gnome = true,
	orc = true, scourge = true, undead = true, tauren = true, troll = true,
	skyborne = true,
}
local knownClass = {
	warrior = true, paladin = true, hunter = true, rogue = true,
	priest = true, shaman = true, mage = true, warlock = true,
	druid = true,
}

local function canonRace(name)
	name = type(name) == "string" and name:lower():gsub("%s+", "") or ""
	if name == "undead" then
		return "scourge"
	end
	return name
end

-- The answers for this character. A route asks the same few questions for every step, at every change.
local answers = { who = "" }

-- Side, race, and class of this character.
function Parser:Who()
	local faction = Compat.Call(UnitFactionGroup, "player")
	local _, race = Compat.Call(UnitRace, "player")
	local _, class = Compat.Call(UnitClass, "player")
	if type(faction) ~= "string" then
		faction = ""
	end
	race = canonRace(race)
	class = type(class) == "string" and class:lower():gsub("%s+", "") or ""

	return faction .. " " .. race .. " " .. class, faction, race, class
end

function Parser:MatchCondition(expr)
	if not expr or expr == "" then
		return true
	end

	local who, faction, race, class = self:Who()
	if answers.who ~= who then
		answers = { who = who }
	end
	if answers[expr] == nil then
		answers[expr] = self:ReadCondition(expr, faction, race, class)
	end
	return answers[expr]
end

function Parser:ReadCondition(expr, faction, race, class)
	local raceNeed, classNeed = false, false
	local raceOk, classOk = false, false

	for token in expr:gmatch("[^%s]+") do
		local word = token:lower()
		if word ~= "if" and word ~= "only" then
			if word == "alliance" or word == "horde" then
				if faction:lower() ~= word then
					return false
				end
			elseif knownRace[word] then
				raceNeed = true
				if canonRace(word) == race then
					raceOk = true
				end
			elseif knownClass[word] then
				classNeed = true
				if word == class then
					classOk = true
				end
			end
		end
	end

	if raceNeed and not raceOk then
		return false
	end
	if classNeed and not classOk then
		return false
	end

	return true
end
