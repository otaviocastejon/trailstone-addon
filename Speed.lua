-- What Trailstone costs, measured in the running game: /trailstone speed

local ADDON, ns = ...

ns.Speed = { since = GetTime(), slowest = 0, count = 0, total = 0 }
local Speed = ns.Speed
local Compat = ns.Compat
local L = ns.L

local ROUNDS = 20
local PARTS = {
	{ "follow", function() ns:SyncProgress("refresh") end },
	{ "window", function() ns.Viewer:Update() end },
	{ "card", function() ns.Card:Update() end },
	{ "arrow", function() ns.Arrow:Update() end },
	{ "map", function() ns.Waypoint:Update() end },
	{ "skills", function() ns.SkillsWindow:Update() end },
}

local function now()
	return debugprofilestop and Compat.Number(debugprofilestop()) or 0
end

local refresh = ns.Refresh
function ns:Refresh()
	local start = now()
	refresh(self)
	local spent = now() - start
	Speed.first = Speed.first or spent
	Speed.slowest = math.max(Speed.slowest, spent)
	Speed.count = Speed.count + 1
	Speed.total = Speed.total + spent
end

-- Average and worst of a few rounds. "fresh" forgets quest answers first, as a real quest change does.
local function measure(work, fresh)
	local total, worst = 0, 0
	for _ = 1, ROUNDS do
		if fresh then
			ns.Quest:NoteQuest()
		end
		local start = now()
		work()
		local spent = now() - start
		total, worst = total + spent, math.max(worst, spent)
	end
	return total / ROUNDS, worst
end

local function memory()
	local update = UpdateAddOnMemoryUsage or (C_AddOns and C_AddOns.UpdateAddOnMemoryUsage)
	local get = GetAddOnMemoryUsage or (C_AddOns and C_AddOns.GetAddOnMemoryUsage)
	if not update or not get then
		return nil
	end
	Compat.Call(update)
	local size = Compat.Number(Compat.Call(get, ADDON))
	return size and size / 1024
end

function Speed:Print()
	local before = memory()
	collectgarbage("collect")
	local after = memory()
	if before and after then
		ns:Print(L["Memory: %.1f MB, %.1f MB after a clean-up"]:format(before, after))
	end
	local read = 0
	for i = 1, #ns.guides do
		read = read + (ns.guides[i].steps and 1 or 0)
	end
	ns:Print(L["Routes read: %d of %d"]:format(read, #ns.guides))
	if self.count > 0 then
		ns:Print(L["Refreshes since login: %d, first %.1f ms, slowest %.1f ms, average %.1f ms"]:format(self.count, self.first, self.slowest, self.total / self.count))
	end
	local busy = {}
	for event, count in pairs(ns.Events.counts) do
		busy[#busy + 1] = { event = event, count = count }
	end
	table.sort(busy, function(a, b)
		if a.count == b.count then
			return a.event < b.event
		end
		return a.count > b.count
	end)
	for i = 1, #busy do
		busy[i] = i <= 4 and ("%s %d"):format(busy[i].event, busy[i].count) or nil
	end
	ns:Print(L["Busiest events in %d s: %s"]:format(GetTime() - self.since, table.concat(busy, ", ")))
	ns:Print(L["After a quest change: %.2f ms, worst %.2f ms"]:format(measure(function() refresh(ns) end, true)))
	ns:Print(L["Nothing changed: %.2f ms, worst %.2f ms"]:format(measure(function() refresh(ns) end)))
	local parts = {}
	for i = 1, #PARTS do
		parts[i] = ("%s %.2f"):format(PARTS[i][1], (measure(PARTS[i][2], true)))
	end
	ns:Print(L["By part, in ms: %s"]:format(table.concat(parts, ", ")))
	-- The rounds above leave litter. Cleared, the next reading shows only normal play.
	collectgarbage("collect")
end
