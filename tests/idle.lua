-- A character that stands still must cost nothing: an answer from the game may not lead to the same question.
local root = arg and arg[1] or "."
local Client = dofile(root .. "/tests/client.lua")
Client.level = 6
local ns = Client:Load(root)
local asked, refreshes = 0, 0
C_QuestLog.RequestLoadQuestByID = function(id)
	asked = asked + 1
	C_Timer.After(0, function() Client:Fire("QUEST_DATA_LOAD_RESULT", id, true) end)
end
-- Experience but no item: the reward that used to be asked about forever.
ns.Compat.QuestRewards = function() return { xp = 100, items = {} } end
local refresh = ns.Refresh
function ns:Refresh() refreshes = refreshes + 1 return refresh(self) end
-- One layer of timers at a time, so a loop shows as a count and not as a hang.
function Client:Flush() end
local function rounds(n)
	for _ = 1, n do
		local list = Client.timers
		Client.timers = {}
		for i = 1, #list do list[i]() end
	end
end
local failed = 0
local function check(name, ok, got)
	print((ok and "ok    " or "FAIL  ") .. name .. ((not ok and got ~= nil) and (" (got " .. tostring(got) .. ")") or ""))
	if not ok then failed = failed + 1 end
end
Client:Fire("ADDON_LOADED", "Trailstone")
Client:Fire("PLAYER_LOGIN")
rounds(20)
check("the game was asked", asked > 0)
asked, refreshes = 0, 0
rounds(100)
check("then it is left alone", asked == 0, asked)
check("and nothing refreshes", refreshes == 0, refreshes)

Client:Fire("QUEST_DATA_LOAD_RESULT", 999999, true)
rounds(5)
check("an answer to another addon is not news", refreshes == 0, refreshes)
Client:Fire("QUEST_LOG_UPDATE")
rounds(5)
check("a real quest event still refreshes", refreshes == 1, refreshes)
refreshes = 0
for i = 1, 10 do
	Client:Fire("GET_ITEM_INFO_RECEIVED", 900000 + i, true)
	Client:Fire("ITEM_DATA_LOAD_RESULT", 900000 + i, true)
	rounds(5)
end
check("an item another addon asked about is not news", refreshes == 0, refreshes)
ns.Compat.ItemInfo(900001)
ns.Compat.ItemInfo("|Hitem:900002:0|h[x]|h")
Client:Fire("GET_ITEM_INFO_RECEIVED", 900001, true)
rounds(5)
Client:Fire("GET_ITEM_INFO_RECEIVED", 900002, true)
rounds(5)
check("an item asked about here is", refreshes == 2, refreshes)

asked = 0
ns.Compat.RequestQuestData(424242)
ns.Compat.RequestQuestData(424242)
check("one question at a time", asked == 1, asked)
Client.clock = Client.clock + 61
ns.Compat.RequestQuestData(424242)
check("asked again after a minute", asked == 2, asked)
check("no errors", #Client.errors == 0, Client.errors[1])

-- The class list is compared with itself. Each spell name may be asked for only a few times, not once a pair.
local rows, spellAsks, spellInfo = #ns.ClassSpells[ns.Compat.PlayerClass()], 0, ns.Compat.SpellInfo
ns.Compat.SpellInfo = function(id) spellAsks = spellAsks + 1 return { name = "Feitiço " .. id } end
ns.Skills:Invalidate()
ns.Skills:FromCatalog()
check("the skill scan asks for each name about once", rows > 20 and spellAsks <= rows * 3, spellAsks .. " for " .. rows)
ns.Compat.SpellInfo = spellInfo

local said = {}
ns.Print = function(_, text) said[#said + 1] = text end
ns.Speed:Print()
check("/trailstone speed says it all", #said >= 5 and #Client.errors == 0, #said)
os.exit(failed == 0 and 0 or 1)
