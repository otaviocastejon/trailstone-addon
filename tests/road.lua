-- Usage: lua tests/road.lua [root] [race 1-10]. Without a race it runs the single cases only; test.sh runs both kinds.
-- The next route fits the level, side routes wait to be asked, and nobody is parked on a finished map.
local root = arg and arg[1] or "."
local Client = dofile(root .. "/tests/client.lua")
Client.level = 17
local ns = Client:Load(root)
-- One continent for the Eastern Kingdoms maps, another for the rest.
local EAST = {}
for _, id in ipairs({ 1416, 1417, 1418, 1419, 1420, 1421, 1422, 1423, 1424, 1425, 1426, 1427, 1428, 1429, 1430, 1431, 1432, 1433, 1434, 1435, 1436, 1437, 1453, 1455, 1458 }) do EAST[id] = true end
-- Yards north to south: Menethil, Thelsamar, Ironforge, Stormwind, eastern Elwynn, Redridge.
local SOUTH = { [1437] = 0, [1432] = 2000, [1455] = 4000, [1453] = 9000, [1429] = 12500, [1433] = 13000 }
C_Map.GetWorldPosFromMapPos = function(id, v) return EAST[id] and 0 or 1, { x = -v.y * 4000 - (SOUTH[id] or 0), y = -v.x * 4000 } end
Client:Fire("ADDON_LOADED", "Trailstone")
Client:Fire("PLAYER_LOGIN")
local failed = 0
local function check(name, ok, got)
	print((ok and "ok    " or "FAIL  ") .. name .. ((not ok and got ~= nil) and (" (got " .. tostring(got) .. ")") or ""))
	if not ok then failed = failed + 1 end
end
local function finish(id, share)
	local guide = ns:EnsureParsed(ns.guidesById[id])
	for i = 1, math.floor(#guide.steps * (share or 1)) do
		for _, entry in ipairs(ns:StepQuestEntries(guide.steps[i])) do Client.done[entry.quest] = true end
	end
end
local function fresh(level, current, reason)
	Client.level, Client.log = level, {}
	ns.char.confirmed, ns.char.skipped, ns.char.waited, ns.char.wanted, ns.char.arrived = {}, {}, nil, nil, nil
	ns.char.currentGuideId, ns.char.currentStep, ns.char.manualHold, ns.char.previewOnly = current, 1, false, false
	ns.Quest:NoteQuest()
	ns:RoadChanged()
	ns:SyncProgress(reason or "login")
	return ns.char.currentGuideId
end

local only = tonumber(arg and arg[2])
if not only then
finish("northshire-human") finish("elwynn-human") finish("westfall-alliance")
check("after a login the finished map is old news", fresh(17, "westfall-alliance") == "redridge-alliance", ns.char.currentGuideId)
check("the closing words are read once", fresh(17, "westfall-alliance", "refresh") == "westfall-alliance", ns.char.currentGuideId)
ns:ConfirmStep()
check("then the road goes on", ns.char.currentGuideId == "redridge-alliance", ns.char.currentGuideId)
finish("redridge-alliance", 0.7) finish("duskwood-alliance")
check("too low for Hillsbrad, a closer map that fits", fresh(26, "duskwood-alliance") == "wetlands-alliance" or ns.char.currentGuideId == "redridge-alliance", ns.char.currentGuideId)
check("at its level Hillsbrad is next", fresh(30, "duskwood-alliance") == "hillsbrad-alliance", ns.char.currentGuideId)

-- Loch Modan is a detour for a Human: at 13, but not at 19 when it is nearly outgrown.
Client.done = {}
finish("northshire-human") finish("elwynn-human") finish("westfall-alliance")
check("a detour for the level comes before a road too early", fresh(13, "westfall-alliance") == "lochmodan-dwarfgnome", ns.char.currentGuideId)
finish("redridge-alliance")
check("no detour that is almost outgrown", fresh(19, "redridge-alliance") == "duskwood-alliance", ns.char.currentGuideId)

-- One quest from another route is not a route begun.
Client.done = {}
local arathi = ns:EnsureParsed(ns.guidesById["stranglethorn-alliance"])
for i = 1, #arathi.steps do if arathi.steps[i].action == "accept" then Client.done[arathi.steps[i].quest] = true break end end
check("one shared quest does not call the player away", ns:RouteState(arathi).begun <= 1 and fresh(31) ~= "stranglethorn-alliance", ns.char.currentGuideId)

-- Night Elves sail to Redridge, Orcs go through Silverpine. A crossing is over for a player on the far side.
local function be(race, faction)
	Client.race, Client.raceFile, Client.faction, Client.done = race, race, faction, {}
	ns:RoadChanged()
end
local function live() local step = ns:GetLiveStep() return step and (step.action or "") .. " " .. tostring(step.gotoPoint and step.gotoPoint.mapId) end
be("NightElf", "Alliance")
finish("shadowglen-nightelf") finish("teldrassil-nightelf")
Client.map, Client.x, Client.y = 1439, 0.4, 0.4
check("no Redridge before Darkshore is done", fresh(14, "darkshore-nightelf") == "darkshore-nightelf", ns.char.currentGuideId)
finish("darkshore-nightelf")
check("after Darkshore comes Redridge", fresh(19, "darkshore-nightelf") == "redridge-alliance", ns.char.currentGuideId)
check("by boat", live() == "boat 1439", live())
Client.map = 1429
fresh(19, "redridge-alliance")
check("no boat for one already over the sea", live() ~= "boat 1439", live())
for _, at in ipairs({ { 1437, " 1437" }, { 1432, " 1432" }, { 1455, " 1455" }, { 1453, " 1453" }, { 1429, " 1433" } }) do
	Client.map = at[1]
	fresh(19, "redridge-alliance")
	check("the way to Redridge from map " .. at[1], live() == at[2], live())
end
finish("ashenvale-alliance", 0.3)
Client.map = 1440
check("one who is in Ashenvale stays there", fresh(22, "ashenvale-alliance") == "ashenvale-alliance", ns.char.currentGuideId)
be("Orc", "Horde")
finish("valley-of-trials-orc") finish("durotar-orc")
Client.map = 1411
check("after Durotar comes Silverpine", fresh(12, "durotar-orc") == "silverpine-horde", ns.char.currentGuideId)
check("by zeppelin", live() == "zeppelin 1411", live())
Client.map = 1421
fresh(12, "silverpine-horde")
check("no zeppelin for one already there", live() ~= "zeppelin 1411", live())
finish("silverpine-horde")
check("and then the Barrens", fresh(15, "silverpine-horde") == "barrens-horde", ns.char.currentGuideId)
be("Tauren", "Horde")
finish("camp-narache-tauren") finish("mulgore-tauren")
check("a Tauren goes straight to the Barrens", fresh(12, "mulgore-tauren") == "barrens-horde", ns.char.currentGuideId)
finish("barrens-horde")
check("and does not cross the sea for Silverpine", fresh(18, "barrens-horde") == "stonetalon-horde", ns.char.currentGuideId)

end
-- Every race at every level: a route that is open, never a side route, never another faction's.
local RACES = { { "Human", "Human", "Alliance" }, { "NightElf", "NightElf", "Alliance" }, { "Dwarf", "Dwarf", "Alliance" }, { "Gnome", "Gnome", "Alliance" },
	{ "Orc", "Orc", "Horde" }, { "Troll", "Troll", "Horde" }, { "Undead", "Scourge", "Horde" }, { "Tauren", "Tauren", "Horde" }, { "Skyborne", "Skyborne", "Alliance" }, { "Skyborne", "Skyborne", "Horde" } }
local side, closed, silent, parked, seen = 0, 0, 0, 0, 0
for _, race in ipairs({ RACES[only] }) do
	Client.race, Client.raceFile, Client.faction = race[1], race[2], race[3]
	for level = 1, 60 do
		Client.done = {}
		local id = fresh(level)
		local guide = ns.guidesById[id]
		seen = seen + 1
		if guide.side then side = side + 1 end
		if not ns:IsGuideVisible(guide) or not ns:IsGuideInLevelRange(guide) then closed = closed + 1 print("closed", race[1], level, id) end
		-- Everything open at this level is done: the card says when the road goes on, and where.
		for _ = 1, 40 do
			local open = ns.guidesById[ns.char.currentGuideId]
			if ns:RouteState(open).open == 0 then
				local wait = ns:Waiting()
				if wait or ns:HoldsFor(open) then break end
				for i = 1, #open.steps do
					if #ns:StepQuestEntries(open.steps[i]) == 0 then ns:RememberStep(open.steps[i], open) end
				end
				ns:SyncProgress("refresh")
			else
				for i = 1, #open.steps do
					if not ns:OpensAt(open.steps[i]) and not ns:IsStepLocked(open.steps[i]) then
						for _, entry in ipairs(ns:StepQuestEntries(open.steps[i])) do Client.done[entry.quest] = true end
					end
				end
				ns.Quest:NoteQuest()
				ns:SyncProgress("refresh")
			end
		end
		local wait, view = ns:Waiting(), ns.Card:Describe()
		local holds = ns:HoldsFor(ns:GetCurrentGuide())
		if holds then
			if not ((view.reward or view.body or ""):find("Opens at level", 1, true)) then silent = silent + 1 print("silent", race[1], level, ns.char.currentGuideId, view.text) end
		elseif not wait then
			parked = parked + 1 print("parked", race[1], level, ns.char.currentGuideId, view.text)
		elseif wait.guide and wait.level <= level then
			parked = parked + 1 print("behind", race[1], level, wait.guide.id)
		end
	end
end
if only then
check("every level has an open route", closed == 0 and seen == 60, closed)
check("side routes wait to be asked", side == 0, side)
check("with everything done, the card says what is next", parked == 0 and silent == 0, parked + silent)

else
-- Un'Goro at 49, with everything open done: three or more quests open at 50.
Client.race, Client.raceFile, Client.faction, Client.level, Client.done = "Human", "Human", "Alliance", 49, {}
Client:Fire("PLAYER_LEVEL_UP", 49)
local crater
for _, guide in ipairs(ns.guides) do if guide.id:find("ungoro") then crater = ns:EnsureParsed(guide) end end
for _, step in ipairs(crater.steps) do
	if not ns:OpensAt(step) then for _, entry in ipairs(ns:StepQuestEntries(step)) do Client.done[entry.quest] = true end end
end
for _, step in ipairs(crater.steps) do
	if ns:OpensAt(step) then for _, entry in ipairs(ns:StepQuestEntries(step)) do Client.done[entry.quest] = nil end end
end
ns.Quest:NoteQuest()
local _, opening = ns:FindSoonestOffer(crater)
check("several quests open with the next level", opening >= 3, opening)
Client.xp = 700
check("the level is far: the road goes on", ns:HoldsFor(crater) == nil)
Client.xp = 900
check("the level is near: worth the wait", ns:HoldsFor(crater) ~= nil)
Client.xp = nil
-- The road has nothing left at 58: Linken's quests come before waiting.
Client.level, Client.done = 58, {}
for _, guide in ipairs(ns.guides) do
	if not guide.side then
		for _, step in ipairs(ns:EnsureParsed(guide).steps) do
			for _, entry in ipairs(ns:StepQuestEntries(step)) do Client.done[entry.quest] = true end
		end
	end
end
Client:Fire("PLAYER_LEVEL_UP", 58)
ns.Quest:NoteQuest()
local spare = ns:ChooseRoute(ns.guidesById["silithus"])
check("a side route before waiting", spare and spare.id == "linken-story", spare and spare.id)
local first = ns:EnsureParsed(ns.guidesById["blasted"]).steps
for _, step in ipairs(first) do for _, entry in ipairs(ns:StepQuestEntries(step)) do Client.done[entry.quest] = nil end end
ns.Quest:NoteQuest()
local road = ns:ChooseRoute(ns.guidesById["silithus"])
check("the road before a side route", road and road.id == "blasted", road and road.id)
ns:LoadGuide("stonetalon-alliance")
Client.level = 59 Client:Fire("PLAYER_LEVEL_UP", 59)
check("no feast before sixty", ns.char.arrived == nil)
Client.level = 60 Client:Fire("PLAYER_LEVEL_UP", 60)
check("sixty is noticed", ns.Card:Describe().text == "Level 60. You made it.", ns.Card:Describe().text)
ns:RunAction("arrived")
check("once", ns.Card:Describe().text ~= "Level 60. You made it.")
-- Azshara follows Searing Gorge but fits from 49. The Hinterlands fit now, and would be outgrown.
Client.race, Client.raceFile, Client.faction, Client.done = "Orc", "Orc", "Horde", {}
finish("searing-horde") finish("tanaris-horde") finish("feralas-horde")
check("a route that fits comes before the next one", fresh(47, "searing-horde") == "hinterlands-horde", ns.char.currentGuideId)
end
for i = 1, #Client.errors do check("no errors", false, Client.errors[i]) end
if failed > 0 then os.exit(1) end
