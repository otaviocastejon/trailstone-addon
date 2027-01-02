-- People on another floor: the arrow and the card say it, and nobody is left standing at "Here".
local root = arg and arg[1] or "."
local Client = dofile(root .. "/tests/client.lua")
Client.level, Client.faction, Client.race, Client.raceFile = 12, "Horde", "Undead", "Scourge"
local ns = Client:Load(root)
ns:RegisterGuide({ id = "test", title = "Test", minLevel = 1, maxLevel = 60, text = [[
step
note Speak with the officer.
accept 990001
goto 1421 43.40 40.90
step
note Speak with the cook.
accept 990002
goto 1421 60.00 60.00
step
note Take more from the cook.
accept 990003
goto 1421 60.00 60.00
step
note Kill the bears.
kill 990002
goto 1421 60.00 60.00
]] })
Client:Fire("ADDON_LOADED", "Trailstone")
Client:Fire("PLAYER_LOGIN")
local failed = 0
local function check(name, ok, got)
	print((ok and "ok    " or "FAIL  ") .. name .. ((not ok and got ~= nil) and (" (got " .. tostring(got) .. ")") or ""))
	if not ok then failed = failed + 1 end
end
local guide = ns:EnsureParsed(ns.guidesById.test)
ns.FindSuggestedGuide = function() return guide end
ns.char.currentGuideId, ns.char.followGuideId = "test", "test"
Client.clock = 100
local function at(index, x, y, seconds)
	ns.char.currentStep = index
	Client.map, Client.x, Client.y = 1421, x / 100, y / 100
	Client.clock = Client.clock + (seconds or 0)
	ns.Arrow:Update()
	return ns.Arrow.frame.dist:GetText()
end
local function card() return ns:DescribeStep(guide.steps[ns.char.currentStep]).place end

check("the arrow says the floor", at(1, 43.4, 40.9) == "Here, downstairs", ns.Arrow.frame.dist:GetText())
check("the card says it before", at(1, 50, 50):find("yd", 1, true) and card() == "Go downstairs.", card())
check("a floor that is known is not asked about", at(1, 43.4, 40.9, 60) == "Here, downstairs" and not ns.Places.lost)
at(2, 50, 50)
check("nothing is said on the way", card() == nil, card())
check("first it is only here", at(2, 60, 60) == "Here", ns.Arrow.frame.dist:GetText())
at(2, 60, 60, 9)
check("a moment to look around", card() == nil)
check("then look on another floor", at(2, 60, 60, 2) == "Above or below?" and card() ~= nil, ns.Arrow.frame.dist:GetText())
check("gone when the player leaves", at(2, 50, 50):find("yd", 1, true) and card() == nil, card())
at(2, 60, 60)
Client:Fire("GOSSIP_SHOW")
check("not after somebody was found", at(2, 60, 60, 60) == "Here" and card() == nil, card())
at(2, 50, 50)
at(2, 60, 60)
check("nor for more work with the same one", at(3, 60, 60, 5) == "Here" and at(3, 60, 60, 60) == "Here")
at(4, 50, 50)
at(4, 60, 60)
check("nor on a hunt", at(4, 60, 60, 60) == "Here" and card() == nil)

ns.nav = { kind = "repair", name = "Smith", town = "Town", mapId = 1421, x = 43.3, y = 41.3 }
check("an errand too", at(4, 43.3, 41.3) == "Here, downstairs", ns.Arrow.frame.dist:GetText())
check("on the card", ns.Card:Describe().body == "Go downstairs.", ns.Card:Describe().body)
ns.nav = { kind = "corpse", mapId = 1421, x = 43.3, y = 41.3 }
check("not for a corpse", ns.Places:Line() == nil)
ns.nav = nil

-- Every place in the list is written the same way somewhere, or it would never be shown.
local used, seen = {}, {}
local function use(point)
	if point and point.x then used[("%d %.2f %.2f"):format(point.mapId, point.x, point.y)] = true end
end
for _, any in ipairs(ns.guides) do
	for _, step in ipairs(ns:EnsureParsed(any).steps) do use(step.gotoPoint) end
end
local text = assert(io.open(root .. "/Trainers.lua", "rb")):read("*a")
for map, x, y in text:gmatch("mapId = (%d+), x = ([%d.]+), y = ([%d.]+)") do use({ mapId = tonumber(map), x = tonumber(x), y = tonumber(y) }) end
for _, dungeon in ipairs(ns.Dungeons.list) do
	for _, quest in ipairs(dungeon.quests) do
		use(quest.start)
		use(ns.Dungeons:EndOf(quest))
	end
end
for _, place in ipairs(ns.Places.list) do
	local key = ("%d %.2f %.2f"):format(place[1], place[2], place[3])
	if not used[key] or seen[key] or not ({ up = 1, down = 1, top = 1, above = 1, peak = 1 })[place[4]] then check("a place in use, once: " .. key, false) end
	seen[key] = true
end
check("the list is not empty", #ns.Places.list > 50, #ns.Places.list)
check("no errors", #Client.errors == 0, Client.errors[1])
if failed > 0 then os.exit(1) end
